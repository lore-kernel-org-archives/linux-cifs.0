Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798594693;
	b=ACibNzdYc3RTiXykMyfx7SrpIG0jSekp7xgPGWdBdYUVqS6ZVeSfDVSbYtb+lvpFyatM
	 z1Do2gp3Uksz74ynv1naCqF1lEobSwU9KlqFwrTH4utKEe31FPT2Xs23k+HUPCuUGFrvN
	 giDGzGMKGC2fkSJWgXtLkcg2l4u+Qt72FM8yLSK6eOED3R5JvYhj95LUWKn40YG8ALZo+
	 BhMtVjT0mTMyGQ64lqVxVMqq2YV43EmrFBYa4dIlsS/1bb9fs0Udj6snNQNoPS8XuRY8O
	 SEKUQrXB7YpLA6UI3BAd0uqefURgzXRju2U/if+YtaOYwR8hmTTmc99bBMAMD5xDSbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798594693;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=4O6KL9GjQRJOyncoLPURDhXJvkX3KHliNdEfncdaNsA=;
	b=MjWnzCiw6z4GakmIIINpabALahpMWO3WthB+FZUZrobGrWl+A6Hdn4z35MmgB51jcBZd
	 4OQOlTA9YVWzo3i6r2Pxe+LLtP8kP03mrm0/V1eo7uSbS0QI2Zq+tPGUWHaBvUtuop1Xx
	 +TcFchWjNapYHdULjfP/VvDZRQegxCcHahm4/dXhxphpa8ft5bRBg5S6p+ts3JmxGP94r
	 RgeAL/oW0EpWgM/PR7l62e2DMH0P8DjwS6uEIxlBnoazmKYIlFcKCqMHpFBEuKXbpzyWS
	 NKzAKYG70WuBAKh2v3fw7U4Xu+m4lF7fsBDDbnKjBnRsW7SJgRYyI+STpB5ifA3agtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=emdT517L;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED909606A31F
	for <linux-cifs@vger.kernel.org>; Wed, 30 Dec 2026 01:38:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=emdT517L
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6F2211F000DA;
	Wed, 30 Dec 2026 01:38:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798594692;
	bh=4O6KL9GjQRJOyncoLPURDhXJvkX3KHliNdEfncdaNsA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=emdT517Lr3+ptC+Yh0MSrlO6gRhV0GNLkZho+7JGZz2P30S10IXJceXqUahG3EBcI
	 aCTXk+z0CMCjxRDp7fImTf09TbPu5owbr62hDhfeIPp3zDbU96TEFdgPt4MJnGC1ke
	 1qrrQZmn255numrd0aNLWHLcH05zOfNQr/FSLb1HoLAYIqGneZ67XzaAlr1uckUI2e
	 FeoNWg6v6rUPoizi5IbjsUaZg//WwIJU2Yt6HDUJudJ+yuf41Ac3HBvfjuSSzI1+HL
	 s1US/dLH7wbztVkfgzuidl2i7akC2qewnZzmQ72nlNRsaBnH3s8R5bB/GbV68/gX9E
	 v0LANxuEUeZXQ==
Message-ID: <sashiko-outbox-292229@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ksmbd: make write-through opens sync their writes again
Reply-To: sashiko-reviews@lists.linux.dev
To: "Miroslav Cimerman" <mc@raidlab.org>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261230012945.2467333-1-mc@raidlab.org>
References: <20261230012945.2467333-1-mc@raidlab.org>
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
Date: Wed, 30 Dec 2026 01:38:10 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ksmbd: double vfs_fsync_range() in ksmbd_vfs_write() on
  write-through
- [Medium] ksmbd: per-64 KiB fsync storm in ksmbd_vfs_zero_data() /
  zero_holes
--

commit 2255f47a76ed28ff5f6b0975a40e912371ea5786
Author: Miroslav Cimerman <mc@raidlab.org>

ksmbd: make write-through opens sync their writes again

This commit updates filp->f_iocb_flags under filp->f_lock after setting
O_SYNC in ksmbd_vfs_set_fadvise() for FILE_WRITE_THROUGH_LE opens.

> diff --git a/fs/smb/server/vfs.c b/fs/smb/server/vfs.c
> index bd2a63fecfa98..6c08d1282cb36 100644
> --- a/fs/smb/server/vfs.c
> +++ b/fs/smb/server/vfs.c
> @@ -1051,7 +1051,10 @@ void ksmbd_vfs_set_fadvise(struct file *filp, __le=
32 option)
>  		return;
> =20
>  	if (option & FILE_WRITE_THROUGH_LE) {
> +		spin_lock(&filp->f_lock);
>  		filp->f_flags |=3D O_SYNC;
> +		filp->f_iocb_flags =3D iocb_flags(filp);
> +		spin_unlock(&filp->f_lock);

[Severity: Medium]
Does caching IOCB_SYNC in filp->f_iocb_flags cause a double
vfs_fsync_range() in ksmbd_vfs_write() when SMB2_WRITEFLAG_WRITE_THROUGH
is set?

With IOCB_SYNC set, kernel_write() already runs generic_write_sync() ->
vfs_fsync_range(), and ksmbd_vfs_write() then unconditionally calls
vfs_fsync_range() again when sync is true.

On ext4 and XFS, that second call is not a no-op and issues another
blkdev_issue_flush(), roughly doubling write latency.  Skipping the
explicit vfs_fsync_range() in ksmbd_vfs_write() when IOCB_SYNC is already
set would avoid the duplicate flush.

[Severity: Medium]
Will ksmbd_vfs_zero_data() and ksmbd_vfs_zero_holes() now trigger a
synchronous disk flush on every 64 KiB chunk for FILE_WRITE_THROUGH_LE
handles?

Both functions zero ranges by calling kernel_write() in a SZ_64K loop,
reached via FSCTL_SET_ZERO_DATA on non-sparse files and FSCTL_SET_SPARSE
when clearing the sparse attribute.

With IOCB_SYNC cached in filp->f_iocb_flags, every 64 KiB iteration now
runs vfs_fsync_range() and flushes the disk (16,384 flushes per GiB)
instead of syncing once after the loop.  This stalls ksmbd workers and
risks client timeouts.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230012945.2467=
333-1-mc@raidlab.org?part=3D1
