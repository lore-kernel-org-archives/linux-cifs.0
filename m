Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.123
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797383146;
	b=uPar2OEostANU0YSoQ4Vq3umrHvsC7qbux8ksuRiUTQ6cQh/XRZvpiti0s7z9hevvyKE
	 0EH9apPVMPeUVdJT9OU9jLjBk0KK4sKPe9D8owsk30gQWQ7ewCpTA6yXqMQB/KJ5l82qY
	 Gyq0OTmk/dXV+06YtE8NB2+kTxU2QPvzJtzw2h5/MmJw8LvhufO9C4mQD8ow4V0bUzSsw
	 DeBwhGcsXwb1n5MMJzHo+EEz7/HN8Gt48y22sYg/CTk38VjEOK+a4ThI2p7yU907lFb80
	 c61X0pAbUpVikzgbuBZsaQRW4dLmyRXeaENUigFg9bjCDiXgOrdZz8hiQ7hYyWHFpgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797383146;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=T0+y2n2lkqDBfksfaDUhQ8gT4dSR7pTp6PL+YD4eees=;
	b=054BivrhlmMEY5JdY/JqCh4n+mjA+VHTxlL6jUyPVl2pFQsglkZiWcZZbFxpXWAOWiDI
	 MmJIiIVkRdgjxaCbiVlmmtJlUoABhTiq+A4bQiWiKq6mJ4cMuACf2O0Cayj7bwNIf2O7Q
	 xtgHptrkJa5UklwctuOfrcLXuiXlCE9fV37m5ZEXhFlHhUeZ9l5bNR/2mE4gyA7O2bqFn
	 9vkRfwjm+ltqU7yIns797wjL9cBEk3zvwM0E4kEiE/mB30JigZIYcsuqfcG3eRcBbMywr
	 nlj3XUsQpvr3Qq/4//+hcR0FTjhLBNwkbFQdGsUvkEINs2TNinx6fdAVA6PMMU8b+VQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=EW7CkM2q;
	arc=none smtp.remote-ip=95.215.58.123
Received: from mta1.migadu.com (out-123.mta1.migadu.com [95.215.58.123])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85B87606A321
	for <linux-cifs@vger.kernel.org>; Wed, 16 Dec 2026 01:05:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85B87606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=EW7CkM2q
X-Envelope-To: linux-cifs@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=auAwAVtKW0SVPbUt5YgM1xeoxYoQkPmds338hP927xE=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797383143; v=1; x=1797987943;
 b=EW7CkM2q3Si5pjLa19A8rTb5+PMEDilLiQyfp4mnAgQU21Q1/Xu8G6BRs3dta0wqOBScJ6Kh
 jFgA5+KIiuhhUBBgIvetbguIAqJXmuy0A+6EfDstlOmE6v+4OaNuvKR8Ppo5mTRochv7NvaTC/u
 XyADx/2i5brjC0wdZTCj6Yxw=
X-Envelope-To: linux-cifs@vger.kernel.org
Received: by mta12.migadu.com with ESMTPS id 48115cd350c3572a;
	Wed, 16 Dec 2026 01:05:42 +0000
X-Mizu-Trace-ID: 48115cd350c3572a
X-Migadu-Flow: FLOW_OUT
Date: Wed, 16 Dec 2026 09:05:15 +0800
From: Hangbin Liu <hangbin.liu@linux.dev>
To: netdev-bot+sashiko@kernel.org
Cc: lucien.xin@gmail.com, netdev@vger.kernel.org, quic@lists.linux.dev,
	davem@davemloft.net, kuba@kernel.org, edumazet@kernel.org,
	pabeni@redhat.com, horms@kernel.org, metze@samba.org,
	mbuhl@openbsd.org, tfanelli@redhat.com, hepengtao@xiaomi.com,
	dreibh@simula.no, jamie.bainbridge@gmail.com,
	omermetekaya0@gmail.com, me@ys.lc, shardul.b@mpiricsoftware.com,
	hirochachacha@gmail.com, cristian.calin@simplekube.ro,
	marc.blanchet@viagenie.ca, geliang@kernel.org,
	linux-cifs@vger.kernel.org, pc@manguebit.org, linkinjeon@kernel.org,
	tom@talpey.com, henrique.carvalho@suse.com,
	kernel-tls-handshake@lists.linux.dev, cel@kernel.org,
	jlayton@kernel.org, steved@redhat.com, hare@suse.de,
	aahringo@redhat.com, dhowells@redhat.com, matttbe@kernel.org,
	mail@johnericson.me, xiyou.wangcong@gmail.com,
	alibuda@linux.alibaba.com, jbaron@akamai.com,
	illiliti@protonmail.com, sd@queasysnail.net,
	marcelo.leitner@gmail.com, daniel@haxx.se,
	andrew.gospodarek@broadcom.com, mef@scarletmail.rutgers.edu,
	paul@jakma.org, kuniyu@google.com
Subject: Re: [PATCH net-next 15/15] Documentation: describe QUIC protocol
 interface in quic.rst
Message-ID: <ayHjy5dVUO-ItdSp@fedora>
References: <312ad17a31ab5c9fdf19d160106993e821c4ae95.1797120240.git.lucien.xin@gmail.com>
 <179734712845.3136.13108138318830202379@kernel.org>
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <179734712845.3136.13108138318830202379@kernel.org>

On Tue, Dec 15, 2026 at 03:05:28PM +0000, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found more severe
> issue(s) in other patches of this series. This mail is only an FYI, in case
> you want to address the nit picks below when you respin.
> 
> Low priority / nit picks for your consideration:
> 
> - [Low] docs: quic.rst falsely claims tls_*_hello_x509() block until
>   completion
> - [Low] docs: quic.rst references nonexistent kernel_set/getsockopt()
>   APIs
> - [Low] docs: quic.rst omits sock_alloc_file() required before
>   tls_*_hello_x509()
> 
> --
> 
> > diff --git a/Documentation/networking/quic.rst b/Documentation/networking/quic.rst
> > --- /dev/null
> > +++ b/Documentation/networking/quic.rst
> > @@ -0,0 +1,194 @@
...
> > +Handshake Architecture
> > +----------------------
> > +
> > +::
> > +
> > +  ┌──────┐  ┌──────┐
> > +  │ APP1 │  │ APP2 │ ...
> > +  └──────┘  └──────┘
> > +  ┌──────────────────────────────────────────┐
> > +  │     {quic_client/server_handshake()}     │<─────────────┐
> > +  └──────────────────────────────────────────┘       ┌─────────────┐
> > +   {send/recvmsg()}      {set/getsockopt()}          │    tlshd    │
> > +   [CMSG handshake_info] [SOCKOPT_CRYPTO_SECRET]     └─────────────┘
> > +                         [SOCKOPT_TRANSPORT_PARAM_EXT]    │   ^
> > +                │ ^                  │ ^                  │   │
> > +  Userspace     │ │                  │ │                  │   │
> > +  ──────────────│─│──────────────────│─│──────────────────│───│───────
> > +  Kernel        │ │                  │ │                  │   │
> > +                v │                  v │                  v   │
> > +  ┌──────────────────┬───────────────────────┐       ┌─────────────┐
> > +  │ protocol, timer, │ socket (IPPROTO_QUIC) │<──┐   │ handshake   │
> > +  │                  ├───────────────────────┤   │   │netlink APIs │
> > +  │ common, family,  │ outqueue  |  inqueue  │   │   └─────────────┘
> > +  │                  ├───────────────────────┤   │      │       │
> > +  │ stream, connid,  │         frame         │   │   ┌─────┐ ┌─────┐
> > +  │                  ├───────────────────────┤   │   │     │ │     │
> > +  │ path, pnspace,   │         packet        │   │───│ SMB │ │ NFS │...
> > +  │                  ├───────────────────────┤   │   │     │ │     │
> > +  │ cong, crypto     │       UDP tunnels     │   │   └─────┘ └─────┘
> > +  └──────────────────┴───────────────────────┘   └──────┴───────┘
> > +
> > +User Data Architecture
> > +----------------------
> > +
> > +::
> > +
> > +  ┌──────┐  ┌──────┐
> > +  │ APP1 │  │ APP2 │ ...
> > +  └──────┘  └──────┘
> > +   {send/recvmsg()}   {set/getsockopt()}              {recvmsg()}
> > +   [CMSG stream_info] [SOCKOPT_KEY_UPDATE]            [EVENT conn update]
> > +                      [SOCKOPT_CONNECTION_MIGRATION]  [EVENT stream update]
> > +                      [SOCKOPT_STREAM_OPEN/RESET/STOP]
> > +                │ ^               │ ^                     ^
> > +  Userspace     │ │               │ │                     │
> > +  ──────────────│─│───────────────│─│─────────────────────│───────────
> > +  Kernel        │ │               │ │                     │
> > +                v │               v │  ┌──────────────────┘
> > +  ┌──────────────────┬───────────────────────┐
> > +  │ protocol, timer, │ socket (IPPROTO_QUIC) │<──┐{kernel_send/recvmsg()}
> > +  │                  ├───────────────────────┤   │{kernel_set/getsockopt()}
> 
> [Severity: Low]
> There is no kernel_setsockopt() or kernel_getsockopt() in the tree
> any more; they were removed years ago. Listing them next to
> kernel_sendmsg() and kernel_recvmsg() will send kernel users looking
> for an API that doesn't exist.
> 
> As far as I can see, in-kernel users are expected to use
> quic_do_setsockopt() and quic_do_getsockopt() for QUIC options.
> They are declared in include/linux/quic.h and exported from
> net/quic/socket.c.
> 
> Should the diagram name those instead? Or is there some other path
> kernel consumers are meant to use for things like key update and
> connection migration?

Maybe remove the "_" and change it to kernel set/getsockopt().

> > +
> > +Please note that quic_client_handshake() and quic_server_handshake()
> > +functions are currently sourced from libquic [3]_. These functions are
> > +responsible for receiving and processing the raw TLS handshake messages
> > +until the completion of the handshake process.
> > +
> > +For utilization by kernel consumers, it is essential to have tlshd
> > +service [2]_ installed and running in userspace. This service receives
> > +and manages kernel handshake requests for kernel sockets. In the kernel,
> > +the APIs closely resemble those used in userspace:

Not sure if "The high level APIs ..." could stop Sashiko's complain.

Reviewed-by: Hangbin Liu <liuhangbin@kylinos.cn>


> > +
> > +::
> > +
> > +    Client                             Server
> > +  ────────────────────────────────────────────────────────────────────────
> > +  __sock_create(IPPROTO_QUIC, &sock)  __sock_create(IPPROTO_QUIC, &sock)
> > +  kernel_bind(sock)                   kernel_bind(sock)
> > +                                      kernel_listen(sock)
> > +  kernel_connect(sock)
> > +  tls_client_hello_x509(args:{sock})
> > +                                      kernel_accept(sock, &newsock)
> > +                                      tls_server_hello_x509(args:{newsock})
> > +
> > +  kernel_sendmsg(sock)                kernel_recvmsg(newsock)
> > +  sock_release(sock)                  sock_release(newsock)
> > +                                      sock_release(sock)
> > +
> > +Please be aware that tls_client_hello_x509() and tls_server_hello_x509()
> > +are APIs from net/handshake/. They are used to dispatch the handshake
> > +request to the userspace tlshd service and subsequently block until the
> > +handshake process is completed.
> > +
> > +The QUIC module is currently labeled as "EXPERIMENTAL".
> > +
> > +.. [1] https://datatracker.ietf.org/doc/html/draft-lxin-quic-socket-apis
> > +.. [2] https://github.com/oracle/ktls-utils
> > +.. [3] https://github.com/lxin/quic
> 
> [Severity: Low]
> The kernel sequence here can't work as written. Both
> tls_client_hello_x509() and tls_server_hello_x509() end up in
> handshake_req_submit(), which returns -EINVAL when sock->file is
> NULL.
> 
> Neither __sock_create() nor kernel_accept() attaches a file.
> kernel_accept() allocates newsock with sock_create_lite(), so it has
> no file either. A consumer following this diagram gets -EINVAL from
> both hello calls. tls-handshake.rst already says the consumer has to
> call sock_alloc_file() before submitting the handshake.
> 
> That also changes teardown. Once sock_alloc_file() has bound a file
> to the socket, __sock_release() only clears sock->file and the
> socket lifetime belongs to the file. The release should then be
> fput() on the file rather than a bare sock_release().
> 
> Could you add the sock_alloc_file() step before the two hello calls
> and update the matching release lines? The listening socket never
> goes through net/handshake, so presumably sock_release() is still
> right for that one.
> 
> [Severity: Low]
> This sentence doesn't match how net/handshake works. Both
> tls_client_hello_x509() and tls_server_hello_x509() build a
> handshake_req and return handshake_req_submit() directly.
> handshake_req_submit() queues the request, sends the netlink
> notification to tlshd and returns 0 right away.
> 
> A 0 return only means the request was enqueued. Completion is
> reported later through the ta_done callback in tls_handshake_args.
> The kernel-doc in net/handshake/tlshd.c and
> Documentation/networking/tls-handshake.rst both describe it that way.
> 
> I understand the call sequence diagram above is meant to be high
> level, but this prose explicitly says the calls block. A kernel
> consumer reading it could go straight to kernel_sendmsg() or
> kernel_recvmsg() once the call returns, before tlshd has finished
> the handshake and installed any keys.
> 
> Could this say instead that the call dispatches the request? It
> should also say the caller has to wait for ->ta_done, for example
> on a completion as the existing in-tree consumers do, before doing
> any I/O on the socket.
> 
> -- 
> Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/cover.1797120240.git.lucien.xin%40gmail.com
