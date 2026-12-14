Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797206797;
	b=SPNibfZ/4wIEWwA3tVnrYiNHM6n2cp5MPtwsQnQI3eo2vJ0iF2nGwtca9NmHr0n+rrHB
	 0PfbjkKsUlbIPYECVi5Iwqbgbc7+ZnGvuqyqGUZwannoa53GhxuKSSF6fiUtdGxpH1B26
	 mS/6PPXkdsWs+aW3+sI48bKsO4fSkhXzJK4bx2dDWxAdTIB6ob2Vq248vO1NLbRnVMASA
	 bhfucnY4yP0TTFyODCnnGt5dHXvfititDXXrW6aukT060KKHlUJtCYRkCdwXyG0fGQydU
	 Nb6bNlrBY1Lx39KJKUXuJ9ZgstnFL6Il+mvRPOLJpARGcHyHIhWQqQh6KQ7LLbwxyCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797206797;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=DaKTk7otwIlpyTScHasvSYo33AtjOv5I/n0TYZZbQQU=;
	b=LeOWSiWb65BC1qN79DIMi+r3GWA88J1jMuwHl5BZFh9fO3uQT6KRdpD4kvhI0dK/aLew
	 dqsJyh9tUeqVWPzErqZkzpN4TyejmAMfC01RUVwTtPGaB96DD/RuGsAGQhrInykc01x1X
	 WlGk/a2P1msZ3g+UXfeE6LBCCgGWB1KDiyKrj4KQ5L2eJeFBOUmEaS6qArFMExrCCNV/g
	 ji+KfU4kUO+Hwq6VCF8kg6DKqXGc+/WgjT7Mm7ioE1s2zqnR2DP3/XKyzMkgA37u8BrGg
	 t1lmAes3MZhnJ4POqQ6kqbjQF/zDrSz4fPXzYjmjYcNaLR2t1pQlo2DvmYok0glo5Ng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rs24c56p;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93EF4606A329
	for <linux-cifs@vger.kernel.org>; Mon, 14 Dec 2026 00:06:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rs24c56p
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 502451F00936;
	Mon, 14 Dec 2026 00:06:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797206797;
	bh=DaKTk7otwIlpyTScHasvSYo33AtjOv5I/n0TYZZbQQU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Rs24c56pFKfq6C5GC57eQK57jqpfSOw4SdU4J5pVWWIt/nKndOPs55Rn6NSJWTdRs
	 uvkAIufMbwkawYPuWJK3qaufyox3x6mcJx6l49fE1lfmletSBdTqmjSW+THA3kY1JJ
	 msAI3kMQGfjGR07SilSPpN+FvKbOdW27SV5E36i//tIcqS94tdYt96nm5zWkMz2nUd
	 aVN7+toti1iklhlw8SPKvGFovWF2qn0/MCu83+hi4TyOKPcYrtI4s5BHa1NOEoDJ+T
	 Of5hn1zoCz7J+X9FX7QKbrxyqLMeTMqQzJqt+lW8V/kMWNaQF99pKgQzKmcOhArkdE
	 TXHV4t3ZuQt+w==
Message-ID: <sashiko-outbox-267478@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next 15/15] Documentation: describe QUIC protocol
 interface in quic.rst
Reply-To: sashiko-reviews@lists.linux.dev
To: "Xin Long" <lucien.xin@gmail.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <312ad17a31ab5c9fdf19d160106993e821c4ae95.1797120240.git.lucien.xin@gmail.com>
References: <cover.1797120240.git.lucien.xin@gmail.com>
 <312ad17a31ab5c9fdf19d160106993e821c4ae95.1797120240.git.lucien.xin@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 00:06:36 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Low] docs: quic.rst references nonexistent kernel_set/getsockopt()
  APIs
- [Low] docs: quic.rst falsely claims tls_*_hello_x509() block until
  completion
- [Low] docs: quic.rst omits sock_alloc_file() required before
  tls_*_hello_x509()
--

commit 7f92a82df19003e0f467b668864c4a4efb7987db
Author: Xin Long <lucien.xin@gmail.com>

Documentation: describe QUIC protocol interface in quic.rst

This commit adds Documentation/networking/quic.rst describing the
in-kernel QUIC implementation, architecture, and userspace and kernel
socket interfaces, and registers it in Documentation/networking/index.rst
and MAINTAINERS.

> diff --git a/Documentation/networking/quic.rst b/Documentation/networking=
/quic.rst
> new file mode 100644
> index 0000000000000..eff8276988745
> --- /dev/null
> +++ b/Documentation/networking/quic.rst
> @@ -0,0 +1,194 @@

[ ... ]

> +  =E2=94=8C=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=
=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=
=E2=94=80=E2=94=80=E2=94=80=E2=94=AC=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=
=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=
=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=
=E2=94=80=E2=94=80=E2=94=90
> +  =E2=94=82 protocol, timer, =E2=94=82 socket (IPPROTO_QUIC) =E2=94=82<=
=E2=94=80=E2=94=80=E2=94=90{kernel_send/recvmsg()}
> +  =E2=94=82                  =E2=94=9C=E2=94=80=E2=94=80=E2=94=80=E2=94=
=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=
=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=
=94=80=E2=94=80=E2=94=80=E2=94=A4   =E2=94=82{kernel_set/getsockopt()}
> +  =E2=94=82 common, family,  =E2=94=82 outqueue  |  inqueue  =E2=94=82  =
 =E2=94=82{kernel_recvmsg()}

[Severity: Low]
Should this diagram reference quic_do_setsockopt() and
quic_do_getsockopt() instead of kernel_set/getsockopt()?

Neither kernel_setsockopt() nor kernel_getsockopt() exists in the kernel.
In-kernel QUIC consumers use quic_do_setsockopt() and
quic_do_getsockopt() declared in include/linux/quic.h.

[ ... ]

> +    Client                             Server
> +  =E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=
=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=
=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=
=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=
=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=
=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=
=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=
=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=
=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80=E2=94=80
> +  __sock_create(IPPROTO_QUIC, &sock)  __sock_create(IPPROTO_QUIC, &sock)
> +  kernel_bind(sock)                   kernel_bind(sock)
> +                                      kernel_listen(sock)
> +  kernel_connect(sock)
> +  tls_client_hello_x509(args:{sock})
> +                                      kernel_accept(sock, &newsock)
> +                                      tls_server_hello_x509(args:{newsoc=
k})
> +
> +  kernel_sendmsg(sock)                kernel_recvmsg(newsock)
> +  sock_release(sock)                  sock_release(newsock)
> +                                      sock_release(sock)

[Severity: Low]
Does this kernel example need sock_alloc_file() before the handshake
calls, and fput() for teardown?

Neither __sock_create() nor kernel_accept() populates sock->file, so
passing sock or newsock directly to tls_client_hello_x509() or
tls_server_hello_x509() fails with -EINVAL in handshake_req_submit().

Once sock_alloc_file() attaches a struct file, __sock_release() skips
iput() when sock->file is non-NULL, so releasing the socket requires
fput() instead of bare sock_release().

> +
> +Please be aware that tls_client_hello_x509() and tls_server_hello_x509()
> +are APIs from net/handshake/. They are used to dispatch the handshake
> +request to the userspace tlshd service and subsequently block until the
> +handshake process is completed.

[Severity: Low]
Is it accurate to say that tls_client_hello_x509() and
tls_server_hello_x509() block until the handshake completes?

Both functions call handshake_req_submit(), which enqueues the request,
notifies userspace, and returns 0 immediately without waiting.  Callers
must wait asynchronously for the ta_done callback before starting I/O, or
they can race with tlshd before keys are installed.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797120240.gi=
t.lucien.xin@gmail.com?part=3D15
