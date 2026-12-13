Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797179264;
	b=WBCIafybrlUm/lq+896FUp7J/llwJaaGa8i2o+7dvb6VYvYbwMqySbHgtz0HRD3R00mP
	 SGJLEQsf8ZY1B8Fo4DTpuCIkUPZPcMjbV+UvQRjrxiUxSvFT+JT9NPuwAZAHkj9vQlxiH
	 yQbb5U0I2ZQEzMiS8faipc8DFD3DsjrS/O6f0sfB3gucRNauQweMK5pfUm14p2igfZCHY
	 4MfIb7wMfr2SIIZ55m4y5krYhbRVPGpu6ldu/hnWje5fln2fhYw7EG1ttPq14r7z9xPSD
	 mlaYuzsZk+zfFJ9TcmnOPGdywPij110myyU0OsWgO9mB9/uJtoCmeNVzVIJBJad7g4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797179264;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=vSnDltaAwAk83NCye4Euy8W5HQuBXmECeMHCWiAFsx8=;
	b=aawqg5Fy0xl4xIQIfZPy1lHfIurCeUKGOAiKNhjNvQ6Iw5f6oRi2q27K5hujwDowlvvu
	 qPwumRraNviGfqcsCeeVR3mvcyexGxm8uUDbkAuT31OEdr6DXep5G290qSTSTFnz4FVAs
	 vRtDdahAfqP7tFut2xBPEnpvJJ9L5RJ19usX/6zDCh2wuRxqcVa5A8Lsdqw2MV9qre8jX
	 76O7D+iSkIrbdP2ZH819E83L/YbteARg0d2rgeI3tlfbDjJpwPquUfY3UUGfZN7wfAQdY
	 V70/D1BfPcXT4O5tCODvR3Gp2cXPBTAGXcJgI4LTJheB+46sm6ZBOIIm0ptLbFJQ/4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mGhv5b3B;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E90CD606A32D
	for <linux-cifs@vger.kernel.org>; Sun, 13 Dec 2026 16:27:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mGhv5b3B
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 36B021F01566;
	Sun, 13 Dec 2026 16:27:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797179263;
	bh=vSnDltaAwAk83NCye4Euy8W5HQuBXmECeMHCWiAFsx8=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=mGhv5b3Bc5zaPvrq4PBEF+PWWzQi1EYvz4lqeVdt4WrAYo9vJiM/u2Wf3UaPbj+g+
	 kNn5+eTG7+qvru1spFmNXcO5wZ7LPwQbKv/YFiK3iQ0Lj/PWA0kSTPzBaRjCuBhrSu
	 t1KaZmHga42WrV0i1HHmzQSQWRH5NaU9nbxYxgA/hj/nGealAYsEEaYESwBGYikmEQ
	 ycGmkKh/mLK0rvLJ9+sOIJ0gX/3QCnP6t2xFwoP+a6SmK0C2XbFLOTLlDS5quFEM9B
	 Q/5hM/U/p0YySqIMh4PVlWEsTB46ZBf0sPZVMCx8ZwGpRilB9HSSU/IbB27OblD5ay
	 nSkDfdPoTjekQ==
Message-ID: <sashiko-outbox-266959@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 03/12] netfs: Serialise unbuffered O_APPEND writes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Paulo Alcantara" <pc@manguebit.org>, linux-cifs@vger.kernel.org
In-Reply-To: <20261213161520.1603884-4-pc@manguebit.org>
References: <20261213161520.1603884-1-pc@manguebit.org>
 <20261213161520.1603884-4-pc@manguebit.org>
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
Date: Sun, 13 Dec 2026 16:27:42 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] netfs: IOCB_NOWAIT unbuffered O_APPEND writes block io_uring
  synchronously
--

commit 5f6c4f2635ce658ef51465dc2201ae3dd5d16ed3
Author: Paulo Alcantara <pc@manguebit.org>

netfs: Serialise unbuffered O_APPEND writes

This commit takes inode->i_rwsem exclusively for unbuffered O_APPEND writes
in netfs_unbuffered_write_iter() and forces them to complete synchronously =
in
netfs_unbuffered_write_iter_locked().

> diff --git a/fs/netfs/direct_write.c b/fs/netfs/direct_write.c
> index 6e696b55d12c2..7f808f76496be 100644
> --- a/fs/netfs/direct_write.c
> +++ b/fs/netfs/direct_write.c
> @@ -229,7 +229,7 @@ ssize_t netfs_unbuffered_write_iter_locked(struct kio=
cb *iocb, struct iov_iter *
>  	uoff_t start =3D iocb->ki_pos;
>  	uoff_t end =3D start + iov_iter_count(iter);
>  	size_t len =3D iov_iter_count(iter);
> -	bool async =3D !is_sync_kiocb(iocb);
> +	bool async =3D !is_sync_kiocb(iocb) && !(iocb->ki_flags & IOCB_APPEND);
> =20
>  	_enter("");
> =20
> @@ -344,6 +344,7 @@ ssize_t netfs_unbuffered_write_iter(struct kiocb *ioc=
b, struct iov_iter *from)
>  	ssize_t ret;
>  	uoff_t pos =3D iocb->ki_pos;
>  	uoff_t end;
> +	bool append =3D iocb->ki_flags & IOCB_APPEND;
> =20
>  	_enter("%llx,%zx,%llx", pos, iov_iter_count(from), i_size_read(inode));
> =20
> @@ -353,7 +354,10 @@ ssize_t netfs_unbuffered_write_iter(struct kiocb *io=
cb, struct iov_iter *from)
>  	trace_netfs_write_iter(iocb, from);
>  	netfs_stat(&netfs_n_wh_dio_write);
> =20
> -	ret =3D netfs_start_io_direct(inode);
> +	if (append)
> +		ret =3D netfs_start_io_direct_append(inode);
> +	else
> +		ret =3D netfs_start_io_direct(inode);
>  	if (ret < 0)
>  		return ret;
>  	ret =3D generic_write_checks(iocb, from);

[Severity: Medium]
Can an IOCB_NOWAIT unbuffered O_APPEND write now block synchronously in
io_uring submission context?

For a file opened with O_NONBLOCK | O_DIRECT | O_APPEND, io_file_get_flags()
sets REQ_F_SUPPORT_NOWAIT.  io_write() then sets IOCB_NOWAIT and calls
netfs_unbuffered_write_iter() inline, expecting -EAGAIN if the write must
block.

With this change, netfs_start_io_direct_append() sleeps on inode->i_rwsem,
and clearing async makes netfs_unbuffered_write() wait synchronously for
network I/O.  This stalls the io_uring submission thread or SQPOLL kthread
instead of punting the write to io-wq.

Returning -EAGAIN when append && (iocb->ki_flags & IOCB_NOWAIT) before
locking, as ext4_dio_write_checks() does, would let io_uring punt the write.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213161520.1603=
884-1-pc@manguebit.org?part=3D3
