Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798889004;
	b=0FmEFmegbzxTrZUfjwTBdB9e72zDqJau9eNTYLCpW10G33bifSZxgfsExJl3UoWvhyOZ
	 q+h54a6+aAmmpO3ETJgMFLm1jcASW4yGGceDlFOwLnr+S+ojInw6KwTts+WVymuf9yUcK
	 TWCOD8aYnQy7TpsU8UfGl1AtCUrfgNE0lLd8kMrhaKPQhgWqMf8FR+mgxMAV3Wd/Gkn4G
	 56pKgI4hC35GqrnqOfoUgC9qa9LgDn9fD0GLpcoyMR3682huguosrGQfRBoO6/BPCkn62
	 +FVcIBb9YJCBClwxP0VnRPGC8dnw+J/mfqrpU/6TtTZa+pj/SVHIMFNDJ9Cq6WIlP1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798889004;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=lvyEpyNd3R00DXalbclMQ2VQbfPGdMcQiNFiF2kGr48=;
	b=IJThKVVgAH8TC1ew5relVk6XzUvvDwh9IOXkivhpzEXNhrO1Wv+QHtOeqgjivyJ9eLsK
	 ijF3IUjlWm2zUQeb/sN+5rUrLG3vdhZJFduD2X9BH+wAZorNBbNQbrW009cT/CL15jJsR
	 he/AHyqK1/ZixzSzKontdzZXREvXLlMYvJY8yYtTsqYWgOwNjT5ey6c0WAtcplHtvl8Rm
	 L4jQg7VVTS7WzEX23IV4i4Xu3Zg4YmdSxAAB8qEYSli3dBZKGJAwXci9yKlUh4WMotEpY
	 9nntE/8lRpqVSuZzV+ff6YzTzQuyGXQECf6jD1cMY19pSndHwu+PGrWZ7TE/Nv3u74A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UXNjoWRC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22541606A31F
	for <linux-cifs@vger.kernel.org>; Sat,  2 Jan 2027 11:23:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UXNjoWRC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9A5C11F000C4;
	Sat,  2 Jan 2027 11:23:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798889003;
	bh=lvyEpyNd3R00DXalbclMQ2VQbfPGdMcQiNFiF2kGr48=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UXNjoWRCwibjXgBANUgMrBpfiSRzAHHY5sr/iJIxP7q/5krcQtesbnshNmWZwgN0+
	 rqEPGNF3BicMjmH+neU+swGqH3nIZ9WRO7QN8A5iaPWb1LMlcCM1qMTEKtSoZl2tsJ
	 wRpYvUlPZ+sU1Z3ApiztRYjCfwogAu+0GCzyh9cysZKhc1LLvw7RrqNN9tsDpLcD15
	 qb2MEg0uDh6YHJdlswrS+ghKzd8l/Tkn3sGUwytq8Mg1g4jZ+1ukgsV6c5LmrOHwRD
	 YoJWupI3WDwwKvTYjEXfXy3SCVJAMiMozRbCBMOZn7yZ3ItzWpSBa0dzi1Dxw2n1dH
	 0SgGx6VSpfGYw==
Message-ID: <sashiko-outbox-295347@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 6.6.y 6.12.y 6.18.y] ksmbd: close the connection after
 an incomplete send
Reply-To: sashiko-reviews@lists.linux.dev
To: "Rani Hod" <rani.hod@gmail.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20270102110713.303-2-rani.hod@gmail.com>
References: <20270102110713.303-2-rani.hod@gmail.com>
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
Date: Sat, 02 Jan 2027 11:23:23 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ksmbd: ksmbd_conn_write() still allows writes after failed
  send when exiting
- [Medium] ksmbd: ksmbd_tcp_writev() aborts on partial send instead of
  retrying progress
--

commit d5179f95134276eca4ea76b67d29163b26a0b841
Author: Rani Hod <rani.hod@gmail.com>

ksmbd: close the connection after an incomplete send

This patch treats short TCP writes in ksmbd_tcp_writev() as -EAGAIN and
calls ksmbd_conn_abort() from ksmbd_conn_write() on send errors to close
the connection before another response is written.

> diff --git a/fs/smb/server/connection.c b/fs/smb/server/connection.c
> index 1b1e609206c0f..13c396e4a001a 100644
> --- a/fs/smb/server/connection.c
> +++ b/fs/smb/server/connection.c
> @@ -372,6 +372,12 @@ int ksmbd_conn_write(struct ksmbd_work *work)
>  			get_rfc1002_len(work->iov[0].iov_base) + 4,
>  			work->need_invalidate_rkey,
>  			work->remote_key);
> +	/*
> +	 * A part of the message may already be in the socket. The client would
> +	 * take anything sent after it for the rest of that message.
> +	 */
> +	if (sent < 0)
> +		ksmbd_conn_abort(conn);
>  	ksmbd_conn_unlock(conn);

[Severity: Medium]
Can ksmbd_conn_write() still send another response after a partial write
when the connection is already exiting or releasing?

ksmbd_conn_abort() only calls conn->transport->ops->shutdown() when
neither KSMBD_SESS_EXITING nor KSMBD_SESS_RELEASING is already set, and
ksmbd_conn_write() does not check those states before calling writev().

If ksmbd_conn_handler_loop() exits its read loop (for example, on a
client half-close), it sets KSMBD_SESS_RELEASING without shutting down
the transport and waits for in-flight workers to drain:

ksmbd_conn_handler_loop()               ksmbd_conn_write()
ksmbd_conn_set_releasing(conn)
wait_event(conn->r_count_q, ...)
                                        worker 1: writev() -> -EAGAIN
                                        worker 1: ksmbd_conn_abort(conn)
                                          releasing set, skips shutdown
                                        worker 1: ksmbd_conn_unlock(conn)
                                        worker 2: writev()  <-- appends to
                                                                partial msg

The second worker then writes into the still-open socket right after the
partial response, leaving the SMB stream desynchronized for the client.
Checking ksmbd_conn_exiting(conn) || ksmbd_conn_releasing(conn) under
conn->srv_mutex before calling writev() would prevent this.

[ ... ]

> diff --git a/fs/smb/server/transport_tcp.c b/fs/smb/server/transport_tcp.c
> index 8d12b26c94b33..2663f59436811 100644
> --- a/fs/smb/server/transport_tcp.c
> +++ b/fs/smb/server/transport_tcp.c
> @@ -463,8 +463,12 @@ static int ksmbd_tcp_writev(struct ksmbd_transport *=
t, struct kvec *iov,
> =20
>  {
>  	struct msghdr smb_msg =3D {.msg_flags =3D MSG_NOSIGNAL};
> +	int ret;
> +
> +	ret =3D kernel_sendmsg(TCP_TRANS(t)->sock, &smb_msg, iov, nvecs, size);
> =20
> -	return kernel_sendmsg(TCP_TRANS(t)->sock, &smb_msg, iov, nvecs, size);
> +	/* A timeout in the middle of the message is only seen from its length =
*/
> +	return ret >=3D 0 && ret !=3D size ? -EAGAIN : ret;
>  }

[Severity: Medium]
Can turning any partial kernel_sendmsg() return into -EAGAIN disconnect
healthy clients on slow links?

In tcp_sendmsg_locked(), sk_sndtimeo (KSMBD_TCP_SEND_TIMEOUT, 5 seconds)
is a cumulative budget for the entire kernel_sendmsg() call:
sk_stream_wait_memory() decrements the remaining timeout across waits and
never resets it when bytes are copied.

With SMB3's default 4 MiB max_read_size (SMB3_DEFAULT_IOSIZE), a client
on a healthy link slower than about 6.4 Mbps cannot drain a full response
in 5 seconds even while steadily reading data.

kernel_sendmsg() then returns a positive partial length, which this check
turns into -EAGAIN and ksmbd_conn_write() uses to abort the connection,
trapping the client in reconnect loops on large reads.

Initializing smb_msg.msg_iter with iov_iter_kvec() and looping
sock_sendmsg() while msg_data_left(&smb_msg) > 0 and ret > 0 would only
abort when a send actually stalls for 5 seconds with zero progress or
hits a socket error.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270102110713.303-=
2-rani.hod@gmail.com?part=3D1
