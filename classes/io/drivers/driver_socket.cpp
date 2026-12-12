 /* The smooth Class Library
  * Copyright (C) 1998-2019 Robert Kausch <robert.kausch@gmx.net>
  *
  * This library is free software; you can redistribute it and/or
  * modify it under the terms of "The Artistic License, Version 2.0".
  *
  * THIS PACKAGE IS PROVIDED "AS IS" AND WITHOUT ANY EXPRESS OR
  * IMPLIED WARRANTIES, INCLUDING, WITHOUT LIMITATION, THE IMPLIED
  * WARRANTIES OF MERCHANTIBILITY AND FITNESS FOR A PARTICULAR PURPOSE. */

/* MSVC does not define __WIN32__ before the smooth headers do.
 */
#if defined _WIN32 || defined __WIN32__
#	include <winsock2.h>
#	include <ws2tcpip.h>
#	include <wspiapi.h>
#	include <windows.h>
#else
#	if defined __sun
#		include <sys/filio.h>
#	endif

#	include <errno.h>
#	include <poll.h>
#	include <pthread.h>
#	include <signal.h>
#	include <unistd.h>
#	include <sys/ioctl.h>
#	include <sys/socket.h>
#	include <netdb.h>
#	include <netinet/in.h>
#endif

#include <smooth/io/drivers/driver_socket.h>
#include <smooth/system/system.h>
#include <smooth/threads/mutex.h>

#include "socket.h"

#include <string.h>

namespace smooth
{
	namespace IO
	{
		namespace
		{
			/* The cancel callbacks of the drivers.
			 */
			class CancelEntry
			{
				public:
					const Driver	*driver;
					Callback0<Bool>	*cancel;
					Bool		 canceled;

					CancelEntry	*next;
			};

			CancelEntry	*cancelEntries = NIL;

			/* The mutex is never deleted, so drivers can still
			 * be used and deleted while the program exits.
			 */
			Threads::Mutex &GetCancelMutex()
			{
				static Threads::Mutex	*mutex = new Threads::Mutex();

				return *mutex;
			}

			/* Find the IPv4 address of a host. With numericOnly,
			 * accept only an address in numeric form, which needs
			 * no network.
			 */
			Bool FindHost(const char *hostName, unsigned char *address, Bool numericOnly)
			{
				addrinfo	 hints;
				addrinfo	*result = NIL;

				memset(&hints, 0, sizeof(hints));

				hints.ai_family	  = AF_INET;
				hints.ai_socktype = SOCK_STREAM;
				hints.ai_flags	  = numericOnly ? AI_NUMERICHOST : 0;

				if (getaddrinfo(hostName, NIL, &hints, &result) != 0 || result == NIL) return False;

				memcpy(address, &((sockaddr_in *) result->ai_addr)->sin_addr, 4);

				freeaddrinfo(result);

				return True;
			}

			/* A name lookup on its own thread, because getaddrinfo
			 * cannot be canceled. The thread and the caller share
			 * the lookup and the last of them to finish deletes it,
			 * so the caller may stop waiting at any time.
			 *
			 * This uses a system thread, as objects of type Thread
			 * must not outlive the cleanup of smooth.
			 */
			class NameLookup
			{
				private:
					Threads::Mutex	 mutex;
					Int		 users;
					Bool		 done;

					char		 hostName[256];
					Bool		 found;
					unsigned char	 address[4];

					Void		 Resolve()
					{
						unsigned char	 result[4];
						Bool		 success = FindHost(hostName, result, False);

						mutex.Lock();

						if (success) memcpy(address, result, 4);

						found = success;
						done  = True;

						mutex.Release();
					}

#if defined __WIN32__
					static DWORD WINAPI	 Run(LPVOID data)
#else
					static void		*Run(void *data)
#endif
					{
						((NameLookup *) data)->Resolve();
						((NameLookup *) data)->Release();

						return 0;
					}
				public:
							 NameLookup(const char *iHostName)
					{
						users = 1;
						done  = False;
						found = False;

						strncpy(hostName, iHostName, sizeof(hostName) - 1);

						hostName[sizeof(hostName) - 1] = 0;
					}

					/* Start the lookup on its own thread, or
					 * look up the name here if no thread starts.
					 */
					Void		 Start()
					{
						users = 2;

#if defined __WIN32__
						HANDLE		 thread = CreateThread(NIL, 0, &Run, this, 0, NIL);

						if (thread != NIL) { CloseHandle(thread); return; }
#else
						/* The thread must not take signals meant
						 * for other threads, like the timer
						 * signal of smooth.
						 */
						sigset_t	 allSignals;
						sigset_t	 oldSignals;

						sigfillset(&allSignals);

						pthread_sigmask(SIG_SETMASK, &allSignals, &oldSignals);

						pthread_t	 thread;
						Bool		 started = pthread_create(&thread, NIL, &Run, this) == 0;

						pthread_sigmask(SIG_SETMASK, &oldSignals, NIL);

						if (started) { pthread_detach(thread); return; }
#endif

						users = 1;

						Resolve();
					}

					/* Check if the lookup is done, and get its
					 * result.
					 */
					Bool		 IsDone(unsigned char *result, Bool &success)
					{
						mutex.Lock();

						Bool	 finished = done;

						success = found;

						if (found) memcpy(result, address, 4);

						mutex.Release();

						return finished;
					}

					Void		 Release()
					{
						mutex.Lock();

						Bool	 last = --users == 0;

						mutex.Release();

						if (last) delete this;
					}
			};

			/* Writing to a closed connection must fail, but not
			 * raise SIGPIPE. Systems with the socket option
			 * SO_NOSIGPIPE get it as well, as some of them define
			 * MSG_NOSIGNAL but ignore it in older versions.
			 */
#if defined MSG_NOSIGNAL
			const int	 sendFlags = MSG_NOSIGNAL;
#else
			const int	 sendFlags = 0;
#endif

			Void DisableSigPipe(unsigned int stream)
			{
#if defined SO_NOSIGPIPE
				int	 noSignal = 1;

				setsockopt(stream, SOL_SOCKET, SO_NOSIGPIPE, &noSignal, sizeof(noSignal));
#endif
			}

			/* Check if the last call on a socket only needs to be
			 * repeated.
			 */
			Bool MustRetry()
			{
#if defined __WIN32__
				return WSAGetLastError() == WSAEWOULDBLOCK;
#else
				return errno == EAGAIN || errno == EWOULDBLOCK || errno == EINTR;
#endif
			}

			/* Wait until a socket can be read, or written if
			 * forWriting is True, or until a connection attempt
			 * ends if connecting is True. Returns 1 if it can, 0
			 * after the timeout in seconds if it is not 0, and -1
			 * after a cancel or an error.
			 */
			Int WaitUntilReady(const Driver *driver, unsigned int stream, Bool forWriting, Bool connecting, Int timeout)
			{
				/* Count the waits of 100 ms, as the system
				 * clock can change.
				 */
				Int	 waits = 0;

				while (!Socket::IsCanceled(driver))
				{
					if (timeout > 0 && waits++ >= timeout * 10) return 0;

					/* Wait for up to 100 ms.
					 */
#if defined __WIN32__
					TIMEVAL	 tv	= { 0, 100000 };
					fd_set	 ready;
					fd_set	 failed;

					FD_ZERO(&ready);
					FD_SET(stream, &ready);

					/* Failed connection attempts are reported
					 * here. For a connected socket, this set is
					 * for urgent data instead.
					 */
					FD_ZERO(&failed);
					FD_SET(stream, &failed);

					int	 result	= select(0, forWriting ? NIL : &ready, forWriting ? &ready : NIL, connecting ? &failed : NIL, &tv);

					if (result < 0) return -1;
#else
					pollfd	 entry;

					entry.fd      = stream;
					entry.events  = forWriting ? POLLOUT : POLLIN;
					entry.revents = 0;

					int	 result	= poll(&entry, 1, 100);

					if (result < 0 && errno != EINTR) return -1;
#endif

					/* Errors end the wait as well and let the
					 * next call on the socket fail.
					 */
					if (result > 0) return 1;
				}

				return -1;
			}
		};
	};
};

S::Void S::IO::Socket::SetCancel(const Driver *driver, Callback0<Bool> *cancel)
{
	/* Remove an entry that a driver at the same address left behind,
	 * if its constructor did not finish.
	 */
	RemoveCancel(driver);

	if (cancel == NIL) return;

	CancelEntry	*entry = new CancelEntry();

	entry->driver	= driver;
	entry->cancel	= cancel;
	entry->canceled = False;

	Threads::Lock	 lock(GetCancelMutex());

	entry->next	= cancelEntries;
	cancelEntries	= entry;
}

S::Void S::IO::Socket::RemoveCancel(const Driver *driver)
{
	Threads::Lock	 lock(GetCancelMutex());

	for (CancelEntry **entry = &cancelEntries; *entry != NIL; entry = &(*entry)->next)
	{
		if ((*entry)->driver != driver) continue;

		CancelEntry	*found = *entry;

		*entry = found->next;

		delete found;

		return;
	}
}

S::Bool S::IO::Socket::HasCancel(const Driver *driver)
{
	Threads::Lock	 lock(GetCancelMutex());

	for (CancelEntry *entry = cancelEntries; entry != NIL; entry = entry->next)
	{
		if (entry->driver == driver) return True;
	}

	return False;
}

S::Bool S::IO::Socket::IsCanceled(const Driver *driver)
{
	Callback0<Bool>	*cancel = NIL;

	{
		Threads::Lock	 lock(GetCancelMutex());

		for (CancelEntry *entry = cancelEntries; entry != NIL; entry = entry->next)
		{
			if (entry->driver != driver) continue;

			if (entry->canceled) return True;

			cancel = entry->cancel;

			break;
		}
	}

	/* Call the callback without the lock, as it can take time.
	 */
	if (cancel == NIL || !cancel->Call()) return False;

	Threads::Lock	 lock(GetCancelMutex());

	for (CancelEntry *entry = cancelEntries; entry != NIL; entry = entry->next)
	{
		if (entry->driver == driver) entry->canceled = True;
	}

	return True;
}

S::Bool S::IO::Socket::FindAddress(const Driver *driver, const String &hostName, unsigned char *address)
{
	const char	*name = hostName;

	if (name == NIL || strlen(name) > 255) return False;

	if (!HasCancel(driver))		   return FindHost(name, address, False);
	if (FindHost(name, address, True)) return True;

	if (IsCanceled(driver)) return False;

	NameLookup	*lookup	  = new NameLookup(name);
	Bool		 finished = False;
	Bool		 found	  = False;

	lookup->Start();

	while (!IsCanceled(driver))
	{
		finished = lookup->IsDone(address, found);

		if (finished) break;

		System::System::Sleep(10);
	}

	lookup->Release();

	return finished && found;
}

unsigned int S::IO::Socket::Open(const Driver *driver, const String &hostName, Int port)
{
	unsigned int	 stream = socket(AF_INET, SOCK_STREAM, IPPROTO_TCP);

	if (stream == Invalid) return Invalid;

	DisableSigPipe(stream);

	sockaddr_in	 saddr;

	memset(&saddr, 0, sizeof(saddr));

	saddr.sin_family = AF_INET;
	saddr.sin_port	 = htons((short) port);

	if (!FindAddress(driver, hostName, (unsigned char *) &saddr.sin_addr)) { Close(stream); return Invalid; }

	if (!HasCancel(driver))
	{
		if (connect(stream, (sockaddr *) &saddr, sizeof(saddr)) != 0) { Close(stream); return Invalid; }

		return stream;
	}

	/* Connect without blocking, so we can check for a cancel. The
	 * socket stays non-blocking.
	 */
	if (!SetNonBlocking(stream, True)) { Close(stream); return Invalid; }

	if (connect(stream, (sockaddr *) &saddr, sizeof(saddr)) != 0)
	{
#if defined __WIN32__
		if (WSAGetLastError() != WSAEWOULDBLOCK)	{ Close(stream); return Invalid; }
#else
		if (errno != EINPROGRESS && errno != EINTR)	{ Close(stream); return Invalid; }
#endif
	}

	if (WaitUntilReady(driver, stream, True, True, 0) <= 0) { Close(stream); return Invalid; }

	/* Check if the connection was established.
	 */
	int		 error	= 0;
#if defined __WIN32__
	int		 length	= sizeof(error);
#else
	socklen_t	 length	= sizeof(error);
#endif

	if (getsockopt(stream, SOL_SOCKET, SO_ERROR, (char *) &error, &length) != 0 || error != 0) { Close(stream); return Invalid; }

	return stream;
}

S::Bool S::IO::Socket::SetNonBlocking(unsigned int stream, Bool nonBlocking)
{
#if defined __WIN32__
	u_long	 value = nonBlocking ? 1 : 0;

	return ioctlsocket(stream, FIONBIO, &value) == 0;
#else
	int	 value = nonBlocking ? 1 : 0;

	return ioctl(stream, FIONBIO, &value) == 0;
#endif
}

S::Bool S::IO::Socket::Close(unsigned int stream)
{
#if defined __WIN32__
	return closesocket(stream) == 0;
#else
	return close(stream) == 0;
#endif
}

S::Int S::IO::Socket::Read(const Driver *driver, unsigned int stream, UnsignedByte *data, Int dataSize, Bool nonBlocking, Int timeout)
{
	if (dataSize <= 0)	return 0;
	if (stream == Invalid)	return -1;

	if (!HasCancel(driver))
	{
		int	 bytes = recv(stream, (char *) data, dataSize, 0);

		if (bytes <= 0) return -1;
		else		return bytes;
	}

	/* The socket does not block, so wait here unless the caller
	 * asked for a non-blocking socket.
	 */
	while (!IsCanceled(driver))
	{
		int	 bytes = recv(stream, (char *) data, dataSize, 0);

		if (bytes >  0)			return bytes;
		if (bytes == 0 || !MustRetry())	return -1;
		if (nonBlocking)		return -1;

		Int	 ready = WaitUntilReady(driver, stream, False, False, timeout);

		if (ready == 0) return 0;
		if (ready <  0) return -1;
	}

	return -1;
}

S::Int S::IO::Socket::Write(const Driver *driver, unsigned int stream, const UnsignedByte *data, Int dataSize, Bool nonBlocking, Int timeout)
{
	if (dataSize <= 0)	return 0;
	if (stream == Invalid)	return -1;

	if (!HasCancel(driver)) return send(stream, (const char *) data, dataSize, sendFlags);

	/* The socket does not block, so send all bytes here unless the
	 * caller asked for a non-blocking socket.
	 */
	Int	 sent = 0;

	while (sent < dataSize)
	{
		if (IsCanceled(driver)) return -1;

		int	 bytes = send(stream, (const char *) data + sent, dataSize - sent, sendFlags);

		if (bytes >= 0) { sent += bytes; continue; }

		if (!MustRetry()) return -1;
		if (nonBlocking)  return sent > 0 ? sent : -1;

		Int	 ready = WaitUntilReady(driver, stream, True, False, timeout);

		if (ready == 0) return sent;
		if (ready <  0) return -1;
	}

	return sent;
}

S::Bool S::IO::Socket::SendAll(const Driver *driver, unsigned int stream, const UnsignedByte *data, Int dataSize)
{
	Int	 sent = 0;

	while (sent < dataSize)
	{
		Int	 bytes = Write(driver, stream, data + sent, dataSize - sent);

		if (bytes <= 0) return False;

		sent += bytes;
	}

	return True;
}

S::Bool S::IO::Socket::ReceiveAll(const Driver *driver, unsigned int stream, UnsignedByte *data, Int dataSize)
{
	Int	 received = 0;

	while (received < dataSize)
	{
		Int	 bytes = Read(driver, stream, data + received, dataSize - received);

		if (bytes <= 0) return False;

		received += bytes;
	}

	return True;
}

S::IO::DriverSocket::DriverSocket(const String &hostName, Int port) : Driver()
{
	Connect(hostName, port, NIL);
}

S::IO::DriverSocket::DriverSocket(const String &hostName, Int port, Callback0<Bool> *cancel) : Driver()
{
	Connect(hostName, port, cancel);
}

S::IO::DriverSocket::DriverSocket(unsigned int iStream) : Driver()
{
	size	    = -1;

	stream	    = iStream;
	closeStream = False;
	timeout	    = 0;

	Socket::SetCancel(this, NIL);

	DisableSigPipe(stream);

	SetMode(MODE_SOCKET_BLOCKING);
}

S::IO::DriverSocket::~DriverSocket()
{
	Close();

	Socket::RemoveCancel(this);
}

S::Void S::IO::DriverSocket::Connect(const String &hostName, Int port, Callback0<Bool> *cancel)
{
	closeStream = False;

	stream	    = Socket::Invalid;
	size	    = -1;

	mode	    = MODE_SOCKET_BLOCKING;
	timeout	    = 0;

	Socket::SetCancel(this, cancel);

	if (hostName.Length() > 255) { lastError = IO_ERROR_BADPARAM; return; }

	/* Connect to server.
	 */
	stream = Socket::Open(this, hostName, port);

	if (stream == Socket::Invalid) { lastError = IO_ERROR_UNEXPECTED; return; }

	closeStream = True;
}

S::Int S::IO::DriverSocket::ReadData(UnsignedByte *data, Int dataSize)
{
	if (dataSize <= 0) return 0;

	if (Socket::HasCancel(this)) return Socket::Read(this, stream, data, dataSize, mode == MODE_SOCKET_NONBLOCKING, mode == MODE_SOCKET_BLOCKING ? timeout : 0);

	if (mode == MODE_SOCKET_BLOCKING && timeout != 0)
	{
#if defined __WIN32__
		TIMEVAL	 tv = {timeout, 0};
		FD_SET	 sock;

		FD_ZERO(&sock);
		FD_SET(stream, &sock);

		if (select(0, &sock, 0, 0, &tv) != 1) return 0;
#endif
	}

	return Socket::Read(this, stream, data, dataSize);
}

S::Int S::IO::DriverSocket::WriteData(const UnsignedByte *data, Int dataSize)
{
	if (dataSize <= 0) return 0;

	if (Socket::HasCancel(this)) return Socket::Write(this, stream, data, dataSize, mode == MODE_SOCKET_NONBLOCKING, mode == MODE_SOCKET_BLOCKING ? timeout : 0);

	if (mode == MODE_SOCKET_BLOCKING && timeout != 0)
	{
#if defined __WIN32__
		TIMEVAL	 tv = { timeout, 0 };
		FD_SET	 sock;

		FD_ZERO(&sock);
		FD_SET(stream, &sock);

		if (select(0, 0, &sock, 0, &tv) != 1) return 0;
#endif
	}

	return Socket::Write(this, stream, data, dataSize);
}

S::Bool S::IO::DriverSocket::Close()
{
	if (!closeStream || !Socket::Close(stream)) return False;

	closeStream = False;

	stream	    = Socket::Invalid;

	return True;
}

/* Drivers with a cancel callback keep their system socket non-blocking
 * and only remember the mode, as ReadData and WriteData wait for them.
 */
S::Bool S::IO::DriverSocket::SetMode(Int nm)
{
	switch (nm)
	{
		default:
			return False;

		case MODE_SOCKET_BLOCKING:
		case MODE_SOCKET_NONBLOCKING:
			mode = nm;

			break;
	}

	if (stream == Socket::Invalid) return False;
	if (Socket::HasCancel(this))   return True;

	return Socket::SetNonBlocking(stream, mode == MODE_SOCKET_NONBLOCKING);
}

S::Bool S::IO::DriverSocket::SetTimeout(Int nt)
{
	if (mode != MODE_SOCKET_BLOCKING) return False;
	if (nt < 0)			  return False;

	timeout = nt;

	return True;
}
