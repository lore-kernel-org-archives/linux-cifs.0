Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797347131;
	b=xE6RxYC37UF6UHEJZXyhXjSC8XWVTnc8WgLljAQH5U77YOjUe7cyD/1j4jCHxMPpDJBH
	 MfYNjOO8LxPvdvzkKBl1F727+/X5IQ8ExINuFZno3RWuykBoQ6MzqNSxICC5P+3/v2xRS
	 odDDwP8bBj14wvQsvNFAX1SERpurP53rwi69ZaxDpSjv2kQzsVppFHLGatJhZof9VE2JE
	 tD4eFZalqZ/h9/bKDVhsXjiBhSuUOcP0Y3Yd/W9UO8QTDp8JVMBXRumM01oHZjMup6oXw
	 hJC4y2/GHJdmzxp7BIgmr/LcYg5xUr5YkHN4UWY9k8P7nnICeS32qFgmaAsyXzskkuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797347131;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=fpJO63bADuoX24v3FESjyWiLOdWAGUhpz57S9ndiMSU=;
	b=kSq6SYlPpevB8WnqUJDj/eYaeOxRENCt+tKpQPipYwj6tHhykkDa1Qn9gnjLbOqTX96p
	 8T+1ibj6i3gvPw6KwOYWI8NjG0Gh9tLLx5/m8BjnrCeN0znweID3z/MCTzxIlwsUh3RxZ
	 JMIr4OpE9OHrrnhG0ONfh7IBV2eJKFCjF9vTl5lk7r4JWdVYT0Ya5Z9cNersqOdL9YMyn
	 99p799YXXZ6ChCFsMMZ+yeZhdXQqaaj45TUDdLdoiLVlT/4g28mlnpr1NaLM/UyEkChHh
	 xHeZq52dU3VIAv6z7dWVLS46HB+kHMTjYLBBBppBd2pp7YLeEVUN3mQDwPhTSoZIRSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mfb3H1SL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB51B606A31D;
	Tue, 15 Dec 2026 15:05:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mfb3H1SL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DD5001F01564;
	Tue, 15 Dec 2026 15:05:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797347131;
	bh=fpJO63bADuoX24v3FESjyWiLOdWAGUhpz57S9ndiMSU=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Mfb3H1SLjk70Fh9mxXAr1rbWZtZjImok4ldUzRm/8n7BUUbYx2UQ+rulb8pLUcDAS
	 AyqJxEYUmE+/EJdhMc2ZzJXh6ZSVVwm+bU4KG4lnlMuyoLKjikB7k5kwWyFUN60ChV
	 Qe2a+NaRYT8wCtLcWUbXiiOqTOxc8IrBGaE4atgid2nAX5b/RxgxxNeLGnqRKRzLYg
	 f8ywl1ot5r/ikVXVLHXIGJoOD3kuKv4EFUD+9h0AcowT2oo7T1kKlIRoLcS1nALmx3
	 Wi1aubPgt6DxAKI0T8vF2gzOGG6XjeLP+3RSKCLhyULdmbwRkQTcoteOPgUe3O5xxY
	 hHt2GY4CxinfQ==
Subject: Re: [PATCH net-next 15/15] Documentation: describe QUIC protocol
 interface in quic.rst
From: netdev-bot+sashiko@kernel.org
To: lucien.xin@gmail.com
Cc: netdev@vger.kernel.org, quic@lists.linux.dev, davem@davemloft.net,
 kuba@kernel.org, edumazet@kernel.org, pabeni@redhat.com, horms@kernel.org,
 metze@samba.org, mbuhl@openbsd.org, tfanelli@redhat.com, hepengtao@xiaomi.com,
 dreibh@simula.no, jamie.bainbridge@gmail.com, omermetekaya0@gmail.com,
 me@ys.lc, shardul.b@mpiricsoftware.com, hirochachacha@gmail.com,
 cristian.calin@simplekube.ro, marc.blanchet@viagenie.ca, geliang@kernel.org,
 linux-cifs@vger.kernel.org, pc@manguebit.org, linkinjeon@kernel.org,
 tom@talpey.com, henrique.carvalho@suse.com,
 kernel-tls-handshake@lists.linux.dev, cel@kernel.org, jlayton@kernel.org,
 steved@redhat.com, hare@suse.de, aahringo@redhat.com, dhowells@redhat.com,
 matttbe@kernel.org, mail@johnericson.me, xiyou.wangcong@gmail.com,
 alibuda@linux.alibaba.com, jbaron@akamai.com, illiliti@protonmail.com,
 sd@queasysnail.net, marcelo.leitner@gmail.com, daniel@haxx.se,
 andrew.gospodarek@broadcom.com, mef@scarletmail.rutgers.edu, paul@jakma.org,
 kuniyu@google.com, hangbin.liu@linux.dev
Date: Tue, 15 Dec 2026 15:05:28 +0000
Message-ID: <179734712845.3136.13108138318830202379@kernel.org>
In-Reply-To: <312ad17a31ab5c9fdf19d160106993e821c4ae95.1797120240.git.lucien.xin@gmail.com>
References: <312ad17a31ab5c9fdf19d160106993e821c4ae95.1797120240.git.lucien.xin@gmail.com>
X-sashiko-severity: Low
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] docs: quic.rst falsely claims tls_*_hello_x509() block until
  completion
- [Low] docs: quic.rst references nonexistent kernel_set/getsockopt()
  APIs
- [Low] docs: quic.rst omits sock_alloc_file() required before
  tls_*_hello_x509()

--

> diff --git a/Documentation/networking/quic.rst b/Documentation/networking/quic.rst
> --- /dev/null
> +++ b/Documentation/networking/quic.rst
> @@ -0,0 +1,194 @@
> +.. SPDX-License-Identifier: GPL-2.0
> +
> +=================
> +Linux Kernel QUIC
> +=================
> +
> +Introduction
> +============
> +
> +The QUIC protocol, defined in RFC 9000, is a secure, multiplexed transport
> +built on top of UDP. It enables low-latency connection establishment,
> +stream-based communication with flow control, and supports connection
> +migration across network paths, while ensuring confidentiality, integrity,
> +and availability.
> +
> +This implementation introduces QUIC support in Linux Kernel, offering
> +several key advantages:
> +
> +- **In-Kernel QUIC Support for Subsystems**: Enables kernel subsystems
> +  such as SMB and NFS to operate over QUIC with minimal changes. Once the
> +  handshake is complete via the net/handshake APIs, data exchange proceeds
> +  over standard in-kernel transport interfaces.
> +
> +- **Standard Socket API Semantics**: Implements core socket operations
> +  (listen(), accept(), connect(), sendmsg(), recvmsg(), close(),
> +  getsockopt(), setsockopt(), getsockname(), and getpeername()),
> +  allowing user space to interact with QUIC sockets in a familiar,
> +  POSIX-compliant way.
> +
> +- **ALPN-Based Connection Dispatching**: Supports in-kernel ALPN
> +  (Application-Layer Protocol Negotiation) routing, allowing demultiplexing
> +  of QUIC connections across different user-space processes based
> +  on the ALPN identifiers.
> +
> +- **Performance Enhancements**: Handles all control messages in-kernel
> +  to reduce syscall overhead, supports sendfile() to avoid the extra
> +  user-space copy of file data, and is structured to support future
> +  enhancements such as a fully zero-copy data path and crypto hardware
> +  offloads.
> +
> +This implementation offers fundamental support for the following RFCs:
> +
> +- RFC9000 - QUIC: A UDP-Based Multiplexed and Secure Transport
> +- RFC9001 - Using TLS to Secure QUIC
> +- RFC9002 - QUIC Loss Detection and Congestion Control
> +- RFC9221 - An Unreliable Datagram Extension to QUIC
> +- RFC9287 - Greasing the QUIC Bit
> +- RFC9368 - Compatible Version Negotiation for QUIC
> +- RFC9369 - QUIC Version 2
> +
> +The socket APIs for QUIC follow the RFC draft [1]_:
> +
> +- The Sockets API Extensions for In-kernel QUIC Implementations
> +
> +Implementation
> +==============
> +
> +The central design is to implement QUIC within the kernel while delegating
> +the handshake to userspace.
> +
> +Only the processing and creation of raw TLS Handshake Messages are handled
> +in userspace, facilitated by a TLS library like GnuTLS. These messages are
> +exchanged between kernel and userspace via sendmsg() and recvmsg(), with
> +cryptographic details conveyed through control messages (cmsg).
> +
> +The entire QUIC protocol, aside from the TLS Handshake Messages processing
> +and creation, is managed in the kernel. Rather than using an Upper Layer
> +Protocol (ULP) layer, this implementation establishes a socket of type
> +IPPROTO_QUIC (similar to IPPROTO_MPTCP), operating over UDP tunnels.
> +
> +For kernel consumers, they can initiate a handshake request from the kernel
> +to userspace using the existing net/handshake netlink. The userspace
> +component, such as tlshd service [2]_, then manages the processing
> +of the QUIC handshake request.
> +
> +Handshake Architecture
> +----------------------
> +
> +::
> +
> +  ┌──────┐  ┌──────┐
> +  │ APP1 │  │ APP2 │ ...
> +  └──────┘  └──────┘
> +  ┌──────────────────────────────────────────┐
> +  │     {quic_client/server_handshake()}     │<─────────────┐
> +  └──────────────────────────────────────────┘       ┌─────────────┐
> +   {send/recvmsg()}      {set/getsockopt()}          │    tlshd    │
> +   [CMSG handshake_info] [SOCKOPT_CRYPTO_SECRET]     └─────────────┘
> +                         [SOCKOPT_TRANSPORT_PARAM_EXT]    │   ^
> +                │ ^                  │ ^                  │   │
> +  Userspace     │ │                  │ │                  │   │
> +  ──────────────│─│──────────────────│─│──────────────────│───│───────
> +  Kernel        │ │                  │ │                  │   │
> +                v │                  v │                  v   │
> +  ┌──────────────────┬───────────────────────┐       ┌─────────────┐
> +  │ protocol, timer, │ socket (IPPROTO_QUIC) │<──┐   │ handshake   │
> +  │                  ├───────────────────────┤   │   │netlink APIs │
> +  │ common, family,  │ outqueue  |  inqueue  │   │   └─────────────┘
> +  │                  ├───────────────────────┤   │      │       │
> +  │ stream, connid,  │         frame         │   │   ┌─────┐ ┌─────┐
> +  │                  ├───────────────────────┤   │   │     │ │     │
> +  │ path, pnspace,   │         packet        │   │───│ SMB │ │ NFS │...
> +  │                  ├───────────────────────┤   │   │     │ │     │
> +  │ cong, crypto     │       UDP tunnels     │   │   └─────┘ └─────┘
> +  └──────────────────┴───────────────────────┘   └──────┴───────┘
> +
> +User Data Architecture
> +----------------------
> +
> +::
> +
> +  ┌──────┐  ┌──────┐
> +  │ APP1 │  │ APP2 │ ...
> +  └──────┘  └──────┘
> +   {send/recvmsg()}   {set/getsockopt()}              {recvmsg()}
> +   [CMSG stream_info] [SOCKOPT_KEY_UPDATE]            [EVENT conn update]
> +                      [SOCKOPT_CONNECTION_MIGRATION]  [EVENT stream update]
> +                      [SOCKOPT_STREAM_OPEN/RESET/STOP]
> +                │ ^               │ ^                     ^
> +  Userspace     │ │               │ │                     │
> +  ──────────────│─│───────────────│─│─────────────────────│───────────
> +  Kernel        │ │               │ │                     │
> +                v │               v │  ┌──────────────────┘
> +  ┌──────────────────┬───────────────────────┐
> +  │ protocol, timer, │ socket (IPPROTO_QUIC) │<──┐{kernel_send/recvmsg()}
> +  │                  ├───────────────────────┤   │{kernel_set/getsockopt()}

[Severity: Low]
There is no kernel_setsockopt() or kernel_getsockopt() in the tree
any more; they were removed years ago. Listing them next to
kernel_sendmsg() and kernel_recvmsg() will send kernel users looking
for an API that doesn't exist.

As far as I can see, in-kernel users are expected to use
quic_do_setsockopt() and quic_do_getsockopt() for QUIC options.
They are declared in include/linux/quic.h and exported from
net/quic/socket.c.

Should the diagram name those instead? Or is there some other path
kernel consumers are meant to use for things like key update and
connection migration?

> +  │ common, family,  │ outqueue  |  inqueue  │   │{kernel_recvmsg()}
> +  │                  ├───────────────────────┤   │
> +  │ stream, connid,  │         frame         │   │   ┌─────┐ ┌─────┐
> +  │                  ├───────────────────────┤   │   │     │ │     │
> +  │ path, pnspace,   │         packet        │   │───│ SMB │ │ NFS │...
> +  │                  ├───────────────────────┤   │   │     │ │     │
> +  │ cong, crypto     │       UDP tunnels     │   │   └─────┘ └─────┘
> +  └──────────────────┴───────────────────────┘   └──────┴───────┘
> +
> +Interface
> +=========
> +
> +This implementation supports a mapping of QUIC into sockets APIs. Similar
> +to TCP and SCTP, a typical Server and Client use the following system call
> +sequence to communicate:
> +
> +::
> +
> +    Client                             Server
> +  ──────────────────────────────────────────────────────────────────────
> +  sockfd = socket(IPPROTO_QUIC)      listenfd = socket(IPPROTO_QUIC)
> +  bind(sockfd)                       bind(listenfd)
> +                                     listen(listenfd)
> +  connect(sockfd)
> +  quic_client_handshake(sockfd)
> +                                     sockfd = accept(listenfd)
> +                                     quic_server_handshake(sockfd, cert)
> +
> +  sendmsg(sockfd)                    recvmsg(sockfd)
> +  close(sockfd)                      close(sockfd)
> +                                     close(listenfd)
> +
> +Please note that quic_client_handshake() and quic_server_handshake()
> +functions are currently sourced from libquic [3]_. These functions are
> +responsible for receiving and processing the raw TLS handshake messages
> +until the completion of the handshake process.
> +
> +For utilization by kernel consumers, it is essential to have tlshd
> +service [2]_ installed and running in userspace. This service receives
> +and manages kernel handshake requests for kernel sockets. In the kernel,
> +the APIs closely resemble those used in userspace:
> +
> +::
> +
> +    Client                             Server
> +  ────────────────────────────────────────────────────────────────────────
> +  __sock_create(IPPROTO_QUIC, &sock)  __sock_create(IPPROTO_QUIC, &sock)
> +  kernel_bind(sock)                   kernel_bind(sock)
> +                                      kernel_listen(sock)
> +  kernel_connect(sock)
> +  tls_client_hello_x509(args:{sock})
> +                                      kernel_accept(sock, &newsock)
> +                                      tls_server_hello_x509(args:{newsock})
> +
> +  kernel_sendmsg(sock)                kernel_recvmsg(newsock)
> +  sock_release(sock)                  sock_release(newsock)
> +                                      sock_release(sock)
> +
> +Please be aware that tls_client_hello_x509() and tls_server_hello_x509()
> +are APIs from net/handshake/. They are used to dispatch the handshake
> +request to the userspace tlshd service and subsequently block until the
> +handshake process is completed.
> +
> +The QUIC module is currently labeled as "EXPERIMENTAL".
> +
> +.. [1] https://datatracker.ietf.org/doc/html/draft-lxin-quic-socket-apis
> +.. [2] https://github.com/oracle/ktls-utils
> +.. [3] https://github.com/lxin/quic

[Severity: Low]
The kernel sequence here can't work as written. Both
tls_client_hello_x509() and tls_server_hello_x509() end up in
handshake_req_submit(), which returns -EINVAL when sock->file is
NULL.

Neither __sock_create() nor kernel_accept() attaches a file.
kernel_accept() allocates newsock with sock_create_lite(), so it has
no file either. A consumer following this diagram gets -EINVAL from
both hello calls. tls-handshake.rst already says the consumer has to
call sock_alloc_file() before submitting the handshake.

That also changes teardown. Once sock_alloc_file() has bound a file
to the socket, __sock_release() only clears sock->file and the
socket lifetime belongs to the file. The release should then be
fput() on the file rather than a bare sock_release().

Could you add the sock_alloc_file() step before the two hello calls
and update the matching release lines? The listening socket never
goes through net/handshake, so presumably sock_release() is still
right for that one.

[Severity: Low]
This sentence doesn't match how net/handshake works. Both
tls_client_hello_x509() and tls_server_hello_x509() build a
handshake_req and return handshake_req_submit() directly.
handshake_req_submit() queues the request, sends the netlink
notification to tlshd and returns 0 right away.

A 0 return only means the request was enqueued. Completion is
reported later through the ta_done callback in tls_handshake_args.
The kernel-doc in net/handshake/tlshd.c and
Documentation/networking/tls-handshake.rst both describe it that way.

I understand the call sequence diagram above is meant to be high
level, but this prose explicitly says the calls block. A kernel
consumer reading it could go straight to kernel_sendmsg() or
kernel_recvmsg() once the call returns, before tlshd has finished
the handshake and installed any keys.

Could this say instead that the call dispatches the request? It
should also say the caller has to wait for ->ta_done, for example
on a completion as the existing in-tree consumers do, before doing
any I/O on the socket.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/cover.1797120240.git.lucien.xin%40gmail.com
