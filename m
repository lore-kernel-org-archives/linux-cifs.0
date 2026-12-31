Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798680227;
	b=oCss7KylwsV6qdFf0Ee3hYSTnbwX+HGw93n7zTM/cACbuEagjmyx2sBsmIN2d2qPBTdP
	 ekMj1XRsNlwqG7BNOZBYAbwYshvv1hZ0zRtGnftSQo81chJ6DzxWdShIDrulnSzqyrGUP
	 xf22ns3dmFM1ZX3M+0fj7/8PMlm5w8vBv5vs3kzsGZ4zsqayaI55w5xFiIRAAo+QNG2FK
	 4pj/46RywMWV8Vpqx43/lWoW0BTcMhdxb0SUb+z6i1p3HQPyZty4hqeoF58DQjKVTrK03
	 Q+y5f4+ZIo1rs9JppTYGBhqkijekh7d/saxw/6XOGhiF1lWiOmvtIhxNtTjru9Vz9vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798680227;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=TH8mCR2CPZwNDEZpsrgJsaMYKH/IfpIcRcCsexZLjZ8=;
	b=wJWEvXUbJvOkAYqCmPjSMNjzZnvW0XYzj/iWpSSQ4VNporjuKTNV1IoEGC1KzVprR/oc
	 9PB39RQtHjDvM++T0Oen9Kai9NqAu6FDYXStZoeMx0loqEBPUM8PTrGU9nEXgw//cYwWu
	 QPnOwjtIu3xXjAfVZwkR0SGGcnSPjdZcyLoceSkU90lbvjjN9u3VYmKRFLcsEsQvHspk6
	 5xrwBMFhuRrE9zxgwJIk7x6BW5n1fbtvUul6hU53EQGbAHU46dIqWFzqR/Nl+Z4SrrkDS
	 ufKwx9eNuOzPQ8fCn3WPuSaNW6Zu/dziHW42+RirAmTL3CUeKm7DnaYU7eJY0nVTkgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NMNebqFW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6CD0606A31F
	for <linux-cifs@vger.kernel.org>; Thu, 31 Dec 2026 01:23:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NMNebqFW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 14FF81F000DA;
	Thu, 31 Dec 2026 01:23:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798680226;
	bh=TH8mCR2CPZwNDEZpsrgJsaMYKH/IfpIcRcCsexZLjZ8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NMNebqFWviBzFyDBEOeexn9KCcfOaeOkPyHx7LjdT8z9RkpTpAzIE5T9YI+rl/kED
	 m/AqKP2LPWCmhGuugTSimG2/HmXPmYUKD6Xhwdk1G29PvDvNP5/m60qvKLMzEnbpbZ
	 cyPW5Bb6s76YDLabmTW6Yrq++XAym6jO4M9cUpoK/qJ7mVNh2/srO84WONBOivwuj2
	 G8IagjTBzSO2b7Jlekm1E0Dcx+mMh20LMHK8yPZLH/y5KZawBTzZV7rXmEj7+VcRw+
	 qRwGdBL5y32fOqvsnJbZwVRC8fzVlsK0KJbEquZ9U1jXAZDfiQXEXYqOVczGafbv10
	 uWdWVdI9kyd2w==
Message-ID: <sashiko-outbox-293466@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] ksmbd: honour write-through for a named stream
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Bridges" <icb@fastmail.org>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261231011117.993384-1-icb@fastmail.org>
References: <20261231011117.993384-1-icb@fastmail.org>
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
Date: Thu, 31 Dec 2026 01:23:45 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ksmbd: unratelimited pr_err() on stream fsync failure in
  ksmbd_vfs_write()
- [Medium] ksmbd: vfs_fsync_range() called with inclusive [0, 0] range
  for stream sync
--

commit ca58496c0dfc641c95acc6bdd0b9834d16663b86
Author: Ian Bridges <icb@fastmail.org>

ksmbd: honour write-through for a named stream

This patch calls vfs_fsync_range() after writing to a named stream when
write-through is requested and the write is non-empty, logging and
returning any sync error.

> diff --git a/fs/smb/server/vfs.c b/fs/smb/server/vfs.c
> index 30958acdc55b9..ccc9e28d61098 100644
> --- a/fs/smb/server/vfs.c
> +++ b/fs/smb/server/vfs.c
> @@ -597,8 +597,16 @@ int ksmbd_vfs_write(struct ksmbd_work *work, struct =
ksmbd_file *fp,
> =20
>  	if (ksmbd_stream_fd(fp)) {
>  		err =3D ksmbd_vfs_stream_write(fp, buf, pos, count);
> -		if (!err)
> -			*written =3D count;
> +		if (err)
> +			goto out;
> +		*written =3D count;
> +		/* A stream is an xattr, so only sync the metadata of the file */
> +		if (sync && count) {
> +			err =3D vfs_fsync_range(filp, 0, 0, 0);

[Severity: Medium]
Does vfs_fsync_range(filp, 0, 0, 0) actually avoid syncing base-file data?

The end argument to vfs_fsync_range() is inclusive, so (0, 0) covers byte 0
of the base file rather than an empty range.  Filesystems like ext4 and xfs
pass (start, end) to file_write_and_wait_range(), which only skips writeback
when lend < lstart, so folio 0 of the base file is flushed when dirty.

Because ext4_sync_file() and xfs_file_fsync() return immediately when
file_write_and_wait_range() fails, a writeback error on folio 0 or a prior
unreported error in mapping->wb_err aborts ->fsync() before syncing
metadata, leaving the stream xattr unsynced and failing the stream write.

On btrfs, btrfs_sync_file() ignores the range and flushes the entire base
file under exclusive inode and mmap locks.

> +			if (err < 0)
> +				pr_err("fsync failed for filename =3D %pD, err =3D %d\n",
> +				       filp, err);

[Severity: Medium]
Can a remote SMB2 client flood the kernel log via this unratelimited
pr_err()?

A client sets sync via SMB2_WRITEFLAG_WRITE_THROUGH on each SMB2_WRITE.  On
a directory stream over a filesystem that supports user xattrs without
directory ->fsync (such as orangefs), vfs_fsync_range() returns -EINVAL on
every write, flooding the log and stalling slow consoles.

Using pr_err_ratelimited() here would prevent that.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231011117.9933=
84-1-icb@fastmail.org?part=3D1
