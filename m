Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797418722;
	b=kj4gFi5bNQkbLb/XvOBDOxZcF7RMtde0RgayaHotjqBYOBpzPX+AW7A42Q9we9IjLaQn
	 DyjJfpiZciErD+T3X26QY/0Hf3V+UtN4XEoSgRKatYZOE0Pk4jL5hiUQ5hnu3xLYRSWZu
	 IFocWtiUcAdeFV0u/O6kuKy6tK+W98orQ/7hILHaAqn55/QCMR0TbjG4hp7vRhAomY8Zz
	 Kd4eFGF1FAzxX6uMb0IL49cyB32vE6SaCLyXcziophWXU4J7hN7vfbM4IIDS801eGij8X
	 7M90ZAMV34z7O2brhODRElCdlNYzcDRQML8Ms0B8N56pWAvqIEuX6kW3g86ComRmOIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797418722;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=WVJ6orNynwNENleem8NAa7OPD1VD6vLG5v/Sd2XrLLs=;
	b=emaNIth4qGlex8u6eFNhMEc0Yd2mStpY+tiiryaUfyjoqhTMHqAPcl62avOgG65PI7N9
	 UBQBHtoIy2rX2GMMGCuJLtdms59eHH/ZG1RGIt/w0Xt2izXYizax29N+Uj6qfP5SBjck7
	 XN9LyIYQlUMZspU3wBoRtTF7CleLPVjkULIjE+VYUdN+m0rObNa5BHARmi/ZIqVifC1dE
	 kmG4TL31bx7SH93VS6/KIn9ujJnRrjdXGq9GZfygvuD11W3mTIFCKA/5Exa3VaRTDEBe6
	 7XCv7N51nPZuFhwuh0biBOyR7VK3IO/iX2zT5B2ZfEHoDstrw5XtMPforEU4kK46CDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oMI8Yes7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3638606A322
	for <linux-cifs@vger.kernel.org>; Wed, 16 Dec 2026 10:58:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oMI8Yes7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8C3AD1F01569;
	Wed, 16 Dec 2026 10:58:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797418722;
	bh=WVJ6orNynwNENleem8NAa7OPD1VD6vLG5v/Sd2XrLLs=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=oMI8Yes7F5GbCJlJRh4H74s5iSvwCWMBmPrzJGq8vklLlrpuRzX7ObPhLtFnsfAdm
	 BCaSxV5vltPTNORSQqPWtc6FJeDSyvfrfIpIuhpBuKGg1CpVOZ31MYte1I68lPERzX
	 5EqUYlhF7RiC7BcWdWDEscLd5J9Sr7XHDwfkzGGdwtRP7NJN9pWO/pCj3d9b7jWBMn
	 XN+cRYzJdIn5vmARmmlvAKS6v8IXnIS3+8OfK+S9qGH8PqnxabkPoZ2hrAV54WWRB6
	 NzQEkluR+RQqdmc5ZGQW52wBYxZj8YjsEvFCSFQGGu6RfBlRh91xVsU1O8oL/p5yGb
	 6qB+vTDNUscyA==
Message-ID: <sashiko-outbox-272816@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 12/23] smb: smbdirect: don't let the initial rdma_cm
 handler free the cm_id
Reply-To: sashiko-reviews@lists.linux.dev
To: "Stefan Metzmacher" <metze@samba.org>, linux-cifs@vger.kernel.org
In-Reply-To: <9b6c8485da6c5bebf4baf9d9e492ec9b686e865e.1797416283.git.metze@samba.org>
References: <cover.1797416283.git.metze@samba.org>
 <9b6c8485da6c5bebf4baf9d9e492ec9b686e865e.1797416283.git.metze@samba.org>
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
Date: Wed, 16 Dec 2026 10:58:42 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] smb: smbdirect: unmarked lockless accesses to sc->status and
  sc->first_error
--

commit 0fb37a8be9d5ca99c5f287504e15bd5bab29537d
Author: Stefan Metzmacher <metze@samba.org>

smb: smbdirect: don't let the initial rdma_cm handler free the cm_id

This commit changes the initial rdma_cm event handler to keep the cm_id
and schedule socket cleanup instead of returning -ESTALE, and updates
connect, listen, and parameter setup paths to handle errors recorded by
concurrent rdma_cm events on bound sockets.

[ ... ]

> diff --git a/fs/smb/smbdirect/connect.c b/fs/smb/smbdirect/connect.c
> index 98ee25c0c3341..e7db80587e8d1 100644
> --- a/fs/smb/smbdirect/connect.c
> +++ b/fs/smb/smbdirect/connect.c
> @@ -29,11 +29,14 @@ int smbdirect_connect(struct smbdirect_socket *sc, co=
nst struct sockaddr *dst)
>  	};
>  	int ret;
> =20
> +	/*
> +	 * E.g. the initial rdma_cm handler recorded a device removal
> +	 * after smbdirect_socket_bind(). The status is only checked by
> +	 * smbdirect_connect_setup_connection() under the handler lock,
> +	 * as the initial handler may change it at any time before.
> +	 */
>  	if (sc->first_error)
> -		return -ENOTCONN;
> -
> -	if (sc->status !=3D SMBDIRECT_SOCKET_CREATED)
> -		return -EALREADY;
> +		return sc->first_error;

[ ... ]

> diff --git a/fs/smb/smbdirect/listen.c b/fs/smb/smbdirect/listen.c
> index 30b730540e5f8..435ba09d8f544 100644
> --- a/fs/smb/smbdirect/listen.c
> +++ b/fs/smb/smbdirect/listen.c

[ ... ]

> @@ -181,6 +194,14 @@ int smbdirect_socket_listen(struct smbdirect_socket =
*sc, int backlog)
>  			"listening on addr: %pISpsfc\n",
>  			&sc->rdma.cm_id->route.addr.src_addr);
> =20
> +	/*
> +	 * An event after the handler was replaced, e.g. an address
> +	 * change of a bound listener, may already have torn it down,
> +	 * while rdma_listen() still succeeded.
> +	 */
> +	if (READ_ONCE(sc->first_error))
> +		return sc->first_error;

[ ... ]

> diff --git a/fs/smb/smbdirect/socket.c b/fs/smb/smbdirect/socket.c
> index 2a21eeebe466f..cf893436579dd 100644
> --- a/fs/smb/smbdirect/socket.c
> +++ b/fs/smb/smbdirect/socket.c

[ ... ]

> @@ -154,14 +190,19 @@ int smbdirect_socket_set_initial_parameters(struct =
smbdirect_socket *sc,
>  					    const struct smbdirect_socket_parameters *sp)
>  {
>  	/*
> -	 * This is only allowed before connect or accept
> +	 * This is only allowed before connect or accept, it's not a
> +	 * warning, as the initial rdma_cm handler changes the status of
> +	 * a bound socket, e.g. for a device removal, then return the
> +	 * error it recorded.
>  	 */
> -	WARN_ONCE(sc->status !=3D SMBDIRECT_SOCKET_CREATED,
> -		  "status=3D%s first_error=3D%1pe",
> -		  smbdirect_socket_status_string(sc->status),
> -		  SMBDIRECT_DEBUG_ERR_PTR(sc->first_error));
> -	if (sc->status !=3D SMBDIRECT_SOCKET_CREATED)
> -		return -EINVAL;
> +	if (sc->status !=3D SMBDIRECT_SOCKET_CREATED) {
> +		/*
> +		 * first_error is set before the status, pairs with the
> +		 * smp_wmb() in __smbdirect_socket_schedule_cleanup().
> +		 */
> +		smp_rmb();
> +		return READ_ONCE(sc->first_error) ?: -EINVAL;
> +	}

[Severity: Low]
Should these lockless accesses to sc->status and sc->first_error use
READ_ONCE() and WRITE_ONCE()?

After smbdirect_socket_bind(), a device removal or address change runs
smbdirect_socket_rdma_event_handler() ->
__smbdirect_socket_schedule_cleanup(), which updates sc->first_error
with WRITE_ONCE() and sc->status after smp_wmb().

Without matching annotations, these concurrent accesses trigger KCSAN
data-race reports and allow the compiler to reload or reorder loads
across the barrier pair:

- smbdirect_socket_set_initial_parameters() and
  smbdirect_socket_set_kernel_settings() read sc->status without
  READ_ONCE() before smp_rmb(), while
  __smbdirect_socket_schedule_cleanup() writes sc->status with plain
  stores instead of WRITE_ONCE().

- smbdirect_connect() reads sc->first_error without READ_ONCE() on both
  the check and the return.

- smbdirect_socket_listen() checks READ_ONCE(sc->first_error) but reloads
  sc->first_error with a plain read on the return instead of caching it
  in a local variable.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797416283.gi=
t.metze@samba.org?part=3D12
