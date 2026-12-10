Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796900734;
	b=ms7Sqg5podASfYKAoolziD9aPFemn8vZDtDQrthcrbb1uTOl6n5WefJq84K7h8TujYus
	 z+EFBQFfyfFNLiqlmHPfXT5pz2b8VZ/Vn43m0VJDabFCaLG/ZCendkiwUxNip8hUCYZpC
	 MOoW5ZUQmA9A40RwatJ5lROg/+sVmbovXkXVToV3oPiTgIgRWVNgG8HYOrLmrmYwbFikP
	 AEPgza+MMl6YkcR8fGLqr24MMylef+stYi0iD8geJXIO4N6MIoffCAhUQhp21u4eq9xmU
	 z7fTWR6bgs50JCOFlx9UMBwjAkssNhmtPWFJ0h21HKQTIp7ysLVw6ZhmrE6/bfqk6rQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796900734;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Q2ngtNiLJd1E0qDyYfMT68q/frqRefZF3UX0tv16P8A=;
	b=CYFm/zfq1p/skOKdKIRTfHE13s0vLNs6/Ja6wfOqZW6mWZXfOVU2ea2QdyMn4G3t29bD
	 oIeU2/GVwIzCWd8/lJ6pyF5t+UDduuDH+J3Hp69xXcRyFs8g7V0NJSyZbOymPeC8R7Gh/
	 SZ2wntU77cKSkB74gl+Pksri8Of+K160m7uQzMe2YWjQg9iTt9BFsPKF1o1fh68sqjyrt
	 wSuKhN+OP8RwsJAmg8hVn3fY6uzEXV+3FC/L4xMY2O9bITU0X9yHyX8h5/llIYixHmtSm
	 YQk0FM6cvnbgG+TRTPCJlQNRvrAiT6OUgemssFfolls6+qXaD4C1QdHBR8WjdFer7xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=clrRlNAW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD033606A31A
	for <linux-cifs@vger.kernel.org>; Thu, 10 Dec 2026 11:05:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=clrRlNAW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4D6711F00936;
	Thu, 10 Dec 2026 11:05:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796900734;
	bh=Q2ngtNiLJd1E0qDyYfMT68q/frqRefZF3UX0tv16P8A=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=clrRlNAWgsJ0ciSiwEN7snSykqP6vbgPEvhTc+oLYhaQeFkCjgCQ/FvwHCtjEoWvI
	 zSP1BA1h4gCxdwIHwGIH8uO+66Ufet7f4kMOnrlZHpxTAA3+NbW0HG4QPkvvUM0x2F
	 Eq+Cq0Rp8t9s1NOfnHZytSzP2hzGoEFf4M6wTRkjugJHZ31Dd0FqnEsFWBRcx5yu+E
	 +6F2Wk+9uPjBdeQdaXH149LlTfjqHSf9EYM2rwqvdE67ucPzoWwz+qIGhoyX8BtDjh
	 Yt90yGsPMLwhdN9HtetmAMEEBMlRF+yy3RlHhZXxPqjPiPelOP6PLxqHh0+klO2pIx
	 r6vqsir4jjlAg==
Message-ID: <sashiko-outbox-260874@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 09/14] smb: smbdirect: don't let the initial rdma_cm
 handler free the cm_id
Reply-To: sashiko-reviews@lists.linux.dev
To: "Stefan Metzmacher" <metze@samba.org>, linux-cifs@vger.kernel.org
In-Reply-To: <2f2bcbe2ad017c141fd9d5f2a8493e712e92a916.1796897634.git.metze@samba.org>
References: <cover.1796897634.git.metze@samba.org>
 <2f2bcbe2ad017c141fd9d5f2a8493e712e92a916.1796897634.git.metze@samba.org>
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
Date: Thu, 10 Dec 2026 11:05:33 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] smb: smbdirect: lockless first_error race in
  smbdirect_connect_resolve_addr()
- [Low] smb: smbdirect: smbdirect_socket_listen() discards first_error
  for -EINVAL
- [Low] smb: smbdirect: expected_event data race in
  smbdirect_connect_resolve_addr()
--

commit efa073a3c1d967bff4575b927c31c1550c33534a
Author: Stefan Metzmacher <metze@samba.org>

smb: smbdirect: don't let the initial rdma_cm handler free the cm_id

This patch changes smbdirect_socket_rdma_event_handler() to keep
sc->rdma.cm_id, schedule cleanup with the event error, and return 0 so the
rdma_cm core does not destroy the cm_id on events arriving after
smbdirect_socket_bind().  It also moves status checks and event handler
replacement under rdma_lock_handler() in smbdirect_connect_setup_connection=
()
and smbdirect_socket_listen() and checks sc->first_error in
smbdirect_connect_resolve_addr() and smbdirect_socket_listen().

> diff --git a/fs/smb/smbdirect/connect.c b/fs/smb/smbdirect/connect.c
> index 98ee25c0c3341..d12ab06b6113d 100644
> --- a/fs/smb/smbdirect/connect.c
> +++ b/fs/smb/smbdirect/connect.c

[ ... ]

> @@ -64,17 +67,27 @@ EXPORT_SYMBOL_GPL(smbdirect_connect);
> =20
>  static int smbdirect_connect_setup_connection(struct smbdirect_socket *s=
c)
>  {
> +	int ret =3D 0;
> +
> +	/*
> +	 * The initial handler runs under the handler lock, it may have
> +	 * recorded an error and changed the status, so check both and
> +	 * replace it under the same lock, nothing reaches it after that.
> +	 */
>  	rdma_lock_handler(sc->rdma.cm_id);
> -	sc->rdma.cm_id->event_handler =3D smbdirect_connect_rdma_event_handler;
> +	if (sc->first_error) {
> +		ret =3D sc->first_error;
> +	} else if (sc->status !=3D SMBDIRECT_SOCKET_CREATED) {
> +		ret =3D -EALREADY;
> +	} else if (!smbdirect_socket_set_status(sc, SMBDIRECT_SOCKET_CREATED,
> +						SMBDIRECT_SOCKET_RESOLVE_ADDR_NEEDED)) {
> +		ret =3D sc->first_error;
> +	} else {
> +		sc->rdma.cm_id->event_handler =3D smbdirect_connect_rdma_event_handler;
> +	}
>  	rdma_unlock_handler(sc->rdma.cm_id);

[Severity: Low]
Can installing smbdirect_connect_rdma_event_handler() without updating
sc->rdma.expected_event under rdma_lock_handler() cause a data race on
sc->rdma.expected_event?

On a bound socket, an RDMA_CM_EVENT_DEVICE_REMOVAL event can invoke
smbdirect_connect_rdma_event_handler() right after rdma_unlock_handler(),
reading sc->rdma.expected_event while smbdirect_connect_resolve_addr()
writes RDMA_CM_EVENT_ADDR_RESOLVED without the handler lock.

Setting sc->rdma.expected_event under rdma_lock_handler() here, as
smbdirect_socket_listen() does, would prevent the data race.

[ ... ]

> @@ -100,6 +118,12 @@ static int smbdirect_connect_resolve_addr(struct smb=
direct_socket *sc,
>  	ret =3D rdma_resolve_addr(sc->rdma.cm_id, src_addr, dst_addr,
>  				sp->resolve_addr_timeout_msec);
>  	if (ret) {
> +		/*
> +		 * A recorded event, e.g. a device removal, is the
> +		 * reason rdma_resolve_addr() failed, return its error.
> +		 */
> +		if (READ_ONCE(sc->first_error))
> +			ret =3D sc->first_error;
>  		smbdirect_log_rdma_event(sc, SMBDIRECT_LOG_ERR,
>  			"rdma_resolve_addr() failed %1pe\n",
>  			SMBDIRECT_DEBUG_ERR_PTR(ret));

[Severity: Medium]
Can this lockless READ_ONCE(sc->first_error) still miss a concurrent device
removal and return -EINVAL instead of -ENETDOWN?

cma_send_device_removal_put() sets id_priv->state to RDMA_CM_DEVICE_REMOVAL
under id_priv->handler_mutex before calling the event handler, while
rdma_resolve_addr() checks id_priv->state under id_priv->lock without taking
handler_mutex:

CPU0                              CPU1
                                  cma_send_device_removal_put()
                                    mutex_lock(&id_priv->handler_mutex)
                                    id_priv->state =3D RDMA_CM_DEVICE_REMOV=
AL
rdma_resolve_addr()
  resolve_prepare_src() -> -EINVAL
READ_ONCE(sc->first_error) =3D=3D 0   cma_cm_event_handler()
  <-- returns -EINVAL               smbdirect_connect_rdma_event_handler()
                                      cancel_delayed_work_sync(...)
                                      smbdirect_socket_schedule_cleanup_lvl=
()
                                        sc->first_error =3D -ENETDOWN

Because smbdirect_connect_rdma_event_handler() runs cancel_delayed_work_syn=
c()
and logs before setting sc->first_error, smbdirect_connect_resolve_addr() c=
an
observe 0 and propagate -EINVAL instead of -ENETDOWN, causing a soft mount =
to
misclassify the local device removal and wait for the next reconnect attemp=
t.

Taking rdma_lock_handler(sc->rdma.cm_id) before checking sc->first_error on
the rdma_resolve_addr() failure path would serialize with
cma_send_device_removal_put().

> diff --git a/fs/smb/smbdirect/listen.c b/fs/smb/smbdirect/listen.c
> index 30b730540e5f8..29c3c948d8318 100644
> --- a/fs/smb/smbdirect/listen.c
> +++ b/fs/smb/smbdirect/listen.c
> @@ -111,11 +111,23 @@ int smbdirect_socket_listen(struct smbdirect_socket=
 *sc, int backlog)
>  			"try to listen on addr: %pISpsfc\n",
>  			&sc->rdma.cm_id->route.addr.src_addr);
> =20
> +	/*
> +	 * The initial rdma_cm handler runs under the handler lock, it may
> +	 * have recorded an error and changed the status since the checks
> +	 * above, e.g. for a device removal after smbdirect_socket_bind(),
> +	 * so check again and replace it under the same lock.
> +	 */
> +	rdma_lock_handler(sc->rdma.cm_id);
> +	if (sc->first_error || sc->status !=3D SMBDIRECT_SOCKET_CREATED) {
> +		rdma_unlock_handler(sc->rdma.cm_id);
> +		return -EINVAL;
> +	}

[Severity: Low]
Should this return sc->first_error when it is set instead of -EINVAL?

If the initial handler recorded -ENETDOWN or -ENETUNREACH after
smbdirect_socket_bind(), both this check and the earlier sc->first_error
check at the top of smbdirect_socket_listen() discard it and return -EINVAL,
unlike smbdirect_connect_setup_connection() and the later sc->first_error
checks in this function.

On the rdma_listen() failure path, a concurrent device removal can also make
rdma_listen() return -EINVAL before smbdirect_listen_rdma_event_handler()
sets sc->first_error.  Without rdma_lock_handler() and a sc->first_error
check there, smbdirect_socket_listen() can record and return -EINVAL instea=
d.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796897634.gi=
t.metze@samba.org?part=3D9
