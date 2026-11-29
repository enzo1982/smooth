# libcurl

set(sources
	altsvc.c
	asyn-ares.c
	asyn-base.c
	asyn-thrdd.c
	bufq.c
	bufref.c
	cf-h1-proxy.c
	cf-h2-proxy.c
	cf-haproxy.c
	cf-https-connect.c
	cf-ip-happy.c
	cf-socket.c
	cfilters.c
	conncache.c
	connect.c
	content_encoding.c
	cookie.c
	cshutdn.c
	curl_addrinfo.c
	curl_endian.c
	curl_fnmatch.c
	curl_fopen.c
	curl_get_line.c
	curl_gethostname.c
	curl_gssapi.c
	curl_memrchr.c
	curl_ntlm_core.c
	curl_range.c
	curl_rtmp.c
	curl_sasl.c
	curl_sha512_256.c
	curl_share.c
	curl_sspi.c
	curl_threads.c
	curl_trc.c
	cw-out.c
	cw-pause.c
	dict.c
	doh.c
	dynhds.c
	easy.c
	easygetopt.c
	easyoptions.c
	escape.c
	fake_addrinfo.c
	file.c
	fileinfo.c
	formdata.c
	ftp.c
	ftplistparser.c
	getenv.c
	getinfo.c
	gopher.c
	hash.c
	headers.c
	hmac.c
	hostip.c
	hostip4.c
	hostip6.c
	hsts.c
	http.c
	http1.c
	http2.c
	http_aws_sigv4.c
	http_chunks.c
	http_digest.c
	http_negotiate.c
	http_ntlm.c
	http_proxy.c
	httpsrr.c
	idn.c
	if2ip.c
	imap.c
	ldap.c
	llist.c
	md4.c
	md5.c
	memdebug.c
	mime.c
	mprintf.c
	mqtt.c
	multi.c
	multi_ev.c
	multi_ntfy.c
	netrc.c
	noproxy.c
	openldap.c
	parsedate.c
	pingpong.c
	pop3.c
	progress.c
	psl.c
	rand.c
	ratelimit.c
	request.c
	rtsp.c
	select.c
	sendf.c
	setopt.c
	sha256.c
	slist.c
	smb.c
	smtp.c
	socketpair.c
	socks.c
	socks_gssapi.c
	socks_sspi.c
	splay.c
	strcase.c
	strdup.c
	strequal.c
	strerror.c
	telnet.c
	tftp.c
	transfer.c
	uint-bset.c
	uint-hash.c
	uint-spbset.c
	uint-table.c
	url.c
	urlapi.c
	version.c
	ws.c)

if(WIN32)
	list(APPEND sources
		system_win32.c)
elseif(APPLE)
	list(APPEND sources
		macos.c)
endif()

list(APPEND sources
	curlx/base64.c
	curlx/dynbuf.c
	curlx/fopen.c
	curlx/inet_ntop.c
	curlx/inet_pton.c
	curlx/multibyte.c
	curlx/nonblock.c
	curlx/strcopy.c
	curlx/strerr.c
	curlx/strparse.c
	curlx/timediff.c
	curlx/timeval.c
	curlx/wait.c
	curlx/warnless.c
	curlx/winapi.c)

if(WIN32)
	list(APPEND sources
		curlx/version_win32.c)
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
	vquic/curl_ngtcp2.c
	vquic/curl_osslq.c
	vquic/curl_quiche.c
	vquic/vquic.c
	vquic/vquic-tls.c
	vssh/libssh.c
	vssh/libssh2.c
	vssh/vssh.c
	vtls/cipher_suite.c
	vtls/gtls.c
	vtls/hostcheck.c
	vtls/keylog.c
	vtls/mbedtls.c
	vtls/openssl.c
	vtls/rustls.c
	vtls/vtls.c
	vtls/vtls_scache.c
	vtls/vtls_spack.c
	vtls/wolfssl.c
	vtls/x509asn1.c)

if(WIN32)
	list(APPEND sources
		vtls/schannel.c
		vtls/schannel_verify.c)
elseif(APPLE)
	list(APPEND sources
		vtls/apple.c)
endif()

smooth_add_bundled_library(libcurl ${sources})

target_include_directories(libcurl PRIVATE ${CMAKE_CURRENT_SOURCE_DIR} ${SMOOTH_SUPPORT_DIR})
target_compile_definitions(libcurl PRIVATE BUILDING_LIBCURL CURL_STATICLIB)

if(WIN32)
	target_compile_definitions(libcurl PRIVATE USE_SCHANNEL USE_WINDOWS_SSPI)
endif()
