Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797179345;
	b=FxFtwJsvyL9fRErZMlS12yykUgum5LOUldseFNxuyQYRCytzoMQ8HDmM2067H61Wns1p
	 sUG52zSThVjS7bR4Qoc4DAY+7ufjoqLPi5FV+BqFRw5omqGKEw/Sq6k1pfk1VB61pDou5
	 zzBb/sAm6Uv5ZFbsy4orHtoSkgX2cCZO7xhhijIpIPU3MPNjSQwtik6DbP47CisI2UIew
	 4CPWUB4N6FuyaWh5p5UQ0Zamtcy+JbfcX8tKn7rejOk+V9oMDX1h9P8uYJQcLQ4xl9DG4
	 FaxliqWs8pgPVZ+59Jv90Bb2USO70fHulSnO/hCA8Xy8sKF1G7zT/YnKWMQ1luvtWmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797179345;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=VB91cnpMpi1+eOcpc8+6VxHgTjFspCGzTFpay3sReX4=;
	b=1r4mE0QyDd6eJLl5IirxlQlfwRLy9B/5Ns2dv/dwpFUN1nKA9YML5m+HIwLv1rmhtILV
	 1WH0x8fF9gAG2zr75/jzdrC2ioL+HZpAHqTsZxThbTiQnUGXb91BsBjpFVdMCKeZoU1VY
	 tizVzbWxfYII8hEG41rgS2nzRWMGrvQNf8+i+a2opZKFfjaQT2Et6DTpvCQ97bLOYSuTv
	 14bKR2/w1Q0mCZ6iNxR+dCiFEEQUxITsjd0Dc4hBB1miJIp9jO4/U+Okue5JZpB+1STFJ
	 DbbHdgVaXlA1eDstvNgEcThdERSCLGsqPTQMI2blyRHrYThwiov3iFlt3u3hpglNICA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SbUkznKC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92E02606A327
	for <linux-cifs@vger.kernel.org>; Sun, 13 Dec 2026 16:29:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SbUkznKC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1A8161F00936;
	Sun, 13 Dec 2026 16:29:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797179345;
	bh=VB91cnpMpi1+eOcpc8+6VxHgTjFspCGzTFpay3sReX4=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=SbUkznKCMyFT3QWBFpulyv0DK0n5y7uGJN4w3BKZkGYdWmGxrwC9v+nRLO0wNbfh/
	 GkXX7Y+/Z0TGRGBmYfUb9OfRHC7R0ryH0NG+UXbgUrv+xoU3kke6NGeSyAL8Xn8sSW
	 ov9jvqmeYu2WUlw1heVBDW4xx8zV50vtYFjf42UyXgaKrHJFByvO5j8UpMBBTGhrey
	 x611K3bVbGaN5fTHCxrlnwTg2/l4/O8ij8K02JKOMwsu5BUiIYXwyIx57aOluiOXBR
	 EO4Vua5YzSTGclV/jg9CxilQa12sQGhlhOOMyE0MSkd0u67+RZt38JFT5qQh4FdUZs
	 jSVOkC43OeURg==
Message-ID: <sashiko-outbox-266960@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 08/12] smb: client: match byte-range unlocks by lock
 owner
Reply-To: sashiko-reviews@lists.linux.dev
To: "Paulo Alcantara" <pc@manguebit.org>, linux-cifs@vger.kernel.org
In-Reply-To: <20261213161520.1603884-9-pc@manguebit.org>
References: <20261213161520.1603884-1-pc@manguebit.org>
 <20261213161520.1603884-9-pc@manguebit.org>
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
Date: Sun, 13 Dec 2026 16:29:04 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] smb: client: owner-only unlock matching conflates FL_FLOCK
  and FL_OFDLCK
--

commit 2a6bdbf28554784431eae9da60f594646e6b65e1
Author: Paulo Alcantara <pc@manguebit.org>

smb: client: match byte-range unlocks by lock owner

This commit records the VFS flc_owner in struct cifsLockInfo and matches
unlocks in cifs_unlock_range() and smb2_unlock_range() against li->owner
instead of current->tgid.

> diff --git a/fs/smb/client/file.c b/fs/smb/client/file.c
> index 12e337b3da7a9..072f593de3ed8 100644
> --- a/fs/smb/client/file.c
> +++ b/fs/smb/client/file.c

[ ... ]

> @@ -2857,7 +2859,7 @@ cifs_unlock_range(struct cifsFileInfo *cfile, struc=
t file_lock *flock,
>  			    (flock->fl_start + length) <
>  			    (li->offset + li->length))
>  				continue;
> -			if (current->tgid !=3D li->pid)
> +			if (li->owner !=3D flock->c.flc_owner)
>  				continue;
>  			if (types[i] !=3D li->type)
>  				continue;

[ ... ]

> diff --git a/fs/smb/client/smb2file.c b/fs/smb/client/smb2file.c
> index 764cfd894ad09..31a327d72d336 100644
> --- a/fs/smb/client/smb2file.c
> +++ b/fs/smb/client/smb2file.c
> @@ -329,13 +329,8 @@ smb2_unlock_range(struct cifsFileInfo *cfile, struct=
 file_lock *flock,
>  		    (flock->fl_start + length) <
>  		    (li->offset + li->length))
>  			continue;
> -		if (current->tgid !=3D li->pid)
> -			/*
> -			 * flock and OFD lock are associated with an open
> -			 * file description, not the process.
> -			 */
> -			if (!(flock->c.flc_flags & (FL_FLOCK | FL_OFDLCK)))
> -				continue;
> +		if (li->owner !=3D flock->c.flc_owner)
> +			continue;
>  		if (cinode->can_cache_brlcks) {
>  			/*
>  			 * We can cache brlock requests - simply remove a lock

[Severity: Medium]
Can matching only li->owner conflate FL_FLOCK and FL_OFDLCK locks on the
same struct file?

In fs/locks.c, both flock_make_lock() and fcntl_setlk() for OFD locks set
flc_owner to the struct file pointer, while locks_lock_inode_wait() keeps
FL_FLOCK and FL_POSIX (including FL_OFDLCK) locks on separate lists.

Because cifs stores both families together in cfile->llist->locks, calling
flock(fd, LOCK_UN) on an fd holding an OFD lock removes the OFD lock from
cfile->llist->locks and unlocks it on the SMB server.  The VFS still
considers the OFD lock held, exposing the range to conflicting remote ops.

Also comparing (li->flags & (FL_POSIX | FL_FLOCK)) against
(flock->c.flc_flags & (FL_POSIX | FL_FLOCK)) in both cifs_unlock_range()
and smb2_unlock_range() would keep the two lock families isolated while
still allowing locks_remove_file() to release both on final close.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213161520.1603=
884-1-pc@manguebit.org?part=3D8
