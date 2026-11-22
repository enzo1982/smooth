# libcurl

set(sources
	altsvc.c
	asyn-ares.c
	asyn-thread.c
	base64.c
	bufq.c
	bufref.c
	c-hyper.c
	cf-h1-proxy.c
	cf-h2-proxy.c
	cf-haproxy.c
	cf-https-connect.c
	cf-socket.c
	cfilters.c
	conncache.c
	connect.c
	content_encoding.c
	cookie.c
	curl_addrinfo.c
	curl_des.c
	curl_endian.c
	curl_fnmatch.c
	curl_get_line.c
	curl_gethostname.c
	curl_gssapi.c
	curl_memrchr.c
	curl_multibyte.c
	curl_ntlm_core.c
	curl_range.c
	curl_rtmp.c
	curl_sasl.c
	curl_sha512_256.c
	curl_sspi.c
	curl_threads.c
	curl_trc.c
	cw-out.c
	dict.c
	doh.c
	dynbuf.c
	dynhds.c
	easy.c
	easygetopt.c
	easyoptions.c
	escape.c
	file.c
	fileinfo.c
	fopen.c
	formdata.c
	ftp.c
	ftplistparser.c
	getenv.c
	getinfo.c
	gopher.c
	hash.c
	headers.c
	hmac.c
	hostasyn.c
	hostip.c
	hostip4.c
	hostip6.c
	hostsyn.c
	hsts.c
	http.c
	http_aws_sigv4.c
	http_chunks.c
	http_digest.c
	http_negotiate.c
	http_ntlm.c
	http_proxy.c
	http1.c
	http2.c
	idn.c
	if2ip.c
	imap.c
	inet_ntop.c
	inet_pton.c
	krb5.c
	ldap.c
	llist.c
	md4.c
	md5.c
	memdebug.c
	mime.c
	mprintf.c
	mqtt.c
	multi.c
	netrc.c
	nonblock.c
	noproxy.c
	openldap.c
	parsedate.c
	pingpong.c
	pop3.c
	progress.c
	psl.c
	rand.c
	rename.c
	request.c
	rtsp.c
	select.c
	sendf.c
	setopt.c
	sha256.c
	share.c
	slist.c
	smb.c
	smtp.c
	socks.c
	socks_gssapi.c
	socks_sspi.c
	speedcheck.c
	socketpair.c
	splay.c
	strcase.c
	strdup.c
	strerror.c
	strtok.c
	strtoofft.c
	telnet.c
	tftp.c
	timediff.c
	timeval.c
	transfer.c
	url.c
	urlapi.c
	version.c
	warnless.c
	ws.c)

if(WIN32)
	list(APPEND sources
		system_win32.c
		version_win32.c)
elseif(APPLE)
	list(APPEND sources
		macos.c)
endif()

list(APPEND sources
	vauth/cleartext.c
	vauth/cram.c
	vauth/digest.c
	vauth/digest_sspi.c
	vauth/gsasl.c
	vauth/krb5_gssapi.c
	vauth/krb5_sspi.c
	vauth/ntlm.c
	vauth/ntlm_sspi.c
	vauth/oauth2.c
	vauth/spnego_gssapi.c
	vauth/spnego_sspi.c
	vauth/vauth.c
	vquic/curl_msh3.c
	vquic/curl_ngtcp2.c
	vquic/curl_osslq.c
	vquic/curl_quiche.c
	vquic/vquic.c
	vquic/vquic-tls.c
	vssh/curl_path.c
	vssh/libssh.c
	vssh/libssh2.c
	vssh/wolfssh.c
	vtls/bearssl.c
	vtls/cipher_suite.c
	vtls/gtls.c
	vtls/hostcheck.c
	vtls/keylog.c
	vtls/mbedtls.c
	vtls/mbedtls_threadlock.c
	vtls/openssl.c
	vtls/rustls.c
	vtls/vtls.c
	vtls/wolfssl.c
	vtls/x509asn1.c)

if(WIN32)
	list(APPEND sources
		vtls/schannel.c
		vtls/schannel_verify.c)
elseif(APPLE)
	list(APPEND sources
		vtls/sectransp.c)
endif()

smooth_add_bundled_library(libcurl ${sources})

target_include_directories(libcurl PRIVATE ${CMAKE_CURRENT_SOURCE_DIR} ${SMOOTH_SUPPORT_DIR})
target_compile_definitions(libcurl PRIVATE BUILDING_LIBCURL CURL_STATICLIB)

if(WIN32)
	target_compile_definitions(libcurl PRIVATE USE_SCHANNEL USE_WINDOWS_SSPI)

	if(NOT MSVC)
		target_compile_definitions(libcurl PRIVATE HAVE_MINGW_ORIGINAL)
	endif()
elseif(APPLE)
	target_compile_definitions(libcurl PRIVATE USE_SECTRANSP)
endif()
