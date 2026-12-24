Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798076162;
	b=xYepR+P74+X1/n9Rw4OXd0U1mg2/CgRdcL+fw8nrhAsDKSiSnkPXYH4KwVQFzWQSlDNm
	 jxwnOMpegEnslqeRqpwQX9ImRceWJbDnYRNBh/KK1rUjCmqOFzA5GAJuXlko0htLXHYmD
	 Ca/nEb9eL1EKycdvxsqgegiDG4KAZP0Jqr3bPn+PVWKcteuYD1sZMSTpo/GFH8cYZ6xB8
	 etwlf2OPvAn/IAacaxk2MucdnRj6KUIlGH27AbJiT+NvAiz0nL1mWlffUNi+sY3nTEChO
	 AKHEywmBuvD5YNrFxLPfwrKGP5IdURbP1r1P9K1o8WDyicXjKHER6KswmwVsR1jaPuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798076162;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=FIuT3MK0CltKwFEQAfxsDdQNLFivsnlt3mnrRMUt/GQ=;
	b=uPZOMLSzvP7TDyuONPwrFLFMz+sTWhX8d2KZR5ONioSgfJhyTIBaf7mgrqowWjpc09ry
	 rT6BpETvToLe2Q/1vXJehldHqAHxX3cOfEzMUwqDjSjATTZUrgkV6sAIKnPAu9tKsoZDS
	 NFGauhLtqBgvNyhEvaU5x1318uBBg/CQeXPq8CldyjreywwPhTl+bi7xy0USBjUsLbWVI
	 mwdew6ykdmjYmMpZ2gzTd5LuBctFKfNqU6BWWvZxT5Ho99zo9yj56QZ3v/d98srC9udPn
	 0x9YHnFNhuKRUlH2M091cJSc0+gGE8Rd1OnbZOYyEMB9Bw7g2sdIeGb4dImFtMGO8eQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SJVIuCq7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABB8A606A69E
	for <linux-cifs@vger.kernel.org>; Thu, 24 Dec 2026 01:36:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SJVIuCq7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 302C81F000D9;
	Thu, 24 Dec 2026 01:36:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798076162;
	bh=FIuT3MK0CltKwFEQAfxsDdQNLFivsnlt3mnrRMUt/GQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=SJVIuCq7Ev3kliUBj3oZ46Na6vIrJfUhms79rAlWvGGf5PTBjJL9kZYnlgAaUQZsI
	 ZjgKHKwNDUnsEaMkQ0HghpXO/v5pQfDWOT1tql8SLrpFVspOA/joWwqCtlt26NYqW9
	 lR5WoURIlx7pjqjmv48AbxKTNSic3fRAG/qgaZ182pXy9UyxXeEaCasuADNle5YnDG
	 kvAZFVYyEcVIDvIrfZbCGaxK/6CI+bDChinUnWy4MMgTfzkJ4nxMS4htaXIdTw8fPT
	 hmxVf5vZB4LqkkAb2ht0kXpHKSNALp7x3x7Hl7JaGXWNbA+MTlPhQPqpbN6J7B7sgr
	 KOI60cBNWJDBQ==
Message-ID: <sashiko-outbox-286718@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 1/2] ksmbd: do not move the file position when
 clearing sparse
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yonghun Shin" <choam2426@78researchlab.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261224012020.792-2-choam2426@78researchlab.com>
References: <20261224012020.792-1-choam2426@78researchlab.com>
 <20261224012020.792-2-choam2426@78researchlab.com>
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
Date: Thu, 24 Dec 2026 01:36:01 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] ksmbd: dentry_open() runs before override_creds() in
  ksmbd_vfs_zero_holes()
- [Medium] ksmbd: O_RDONLY dentry_open() in ksmbd_vfs_zero_holes()
  regresses opens
- [Medium] ksmbd: dentry_open() in ksmbd_vfs_zero_holes() triggers
  fanotify perm hooks
- [Medium] ksmbd: per-request dentry_open() and deferred fput() in
  ksmbd_vfs_zero_holes()
- [Medium] ksmbd: O_RDONLY reopen in ksmbd_vfs_zero_holes() fails on
  O_WRONLY handles
--

commit e500b74cbc950aed45a42489424c17584bca42e1
Author: Yonghun Shin <choam2426@78researchlab.com>

ksmbd: do not move the file position when clearing sparse

This commit changes ksmbd_vfs_zero_holes() to open a separate read-only
struct file via dentry_open() for SEEK_HOLE and SEEK_DATA lookups so that
clearing the sparse attribute does not modify f_pos on the client handle.

> diff --git a/fs/smb/server/vfs.c b/fs/smb/server/vfs.c
> index 47681d3f3be2c..3d59366862924 100644
> --- a/fs/smb/server/vfs.c
> +++ b/fs/smb/server/vfs.c

[ ... ]

> @@ -1137,20 +1138,34 @@ int ksmbd_vfs_zero_holes(struct ksmbd_file *fp)
>  	if (!size)
>  		return 0;
> =20
> +	/*
> +	 * vfs_llseek() moves f_pos, which is the CurrentByteOffset that
> +	 * clients query and set, so look up the holes through a file of
> +	 * our own. Without FMODE_LSEEK, vfs_llseek() would fail anyway.
> +	 */
> +	if (!(f->f_mode & FMODE_LSEEK))
> +		return -ESPIPE;
> +	seek_filp =3D dentry_open(&f->f_path, O_RDONLY | O_LARGEFILE,
> +				f->f_cred);
> +	if (IS_ERR(seek_filp))
> +		return PTR_ERR(seek_filp);

[Severity: Medium]
Can reopening the file with dentry_open() regress clearing sparse on
already-open handles?

Previously ksmbd_vfs_zero_holes() called vfs_llseek() directly on fp->filp.
On an unlinked or replaced NFSv4 file, nfs4_file_open() calls d_drop() and
returns -EOPENSTALE, which dentry_open() does not retry.  On FUSE without
FOPEN_KEEP_CACHE, fuse_open() also invalidates the page cache with
invalidate_inode_pages2(), and do_dentry_open() runs break_lease() without
O_NONBLOCK and charges global nr_files.

Storing regular-file CurrentByteOffset on struct ksmbd_file (as streams
already do with fp->stream.pos) would avoid reopening the file here and in
ksmbd_vfs_query_allocated_ranges().

[Severity: Medium]
Will this O_RDONLY dentry_open() fail with -EACCES on valid O_WRONLY
handles?

When an SMB client opens a write-only file with FILE_WRITE_DATA_LE and no
read access, smb2_create_open_flags() opens fp->filp with O_WRONLY and
checks only MAY_OPEN | MAY_WRITE.  Reopening the path with O_RDONLY runs
security_file_open() (for example selinux_file_open() checking FILE__READ)
and f_op->open() on backends like NFSv4, FUSE, CIFS, 9p, and overlayfs,
failing FSCTL_SET_SPARSE(0) with STATUS_ACCESS_DENIED where vfs_llseek()
on fp->filp previously succeeded.

[Severity: Medium]
Should this use dentry_open_nonotify() instead of dentry_open()?

Without FMODE_NONOTIFY, do_dentry_open() calls
fsnotify_open_perm_and_set_mode(), which dispatches FAN_OPEN_PERM events on
watched shares.  A userspace fanotify monitor can stall the ksmbd worker or
deny the internal open with -EPERM, which smb2_ioctl() turns into
STATUS_INVALID_PARAMETER, in addition to emitting spurious IN_OPEN and
IN_CLOSE_NOWRITE events.

> =20
>  	/*
>  	 * FALLOC_FL_ZERO_RANGE may leave unwritten extents, which SEEK_DATA
>  	 * reports as holes. Write zeroes into each hole so that clearing the
>  	 * sparse attribute leaves the file fully allocated.
>  	 */
>  	zero_buf =3D kvzalloc(SZ_64K, GFP_KERNEL);
> -	if (!zero_buf)
> +	if (!zero_buf) {
> +		fput(seek_filp);
>  		return -ENOMEM;
> +	}
> =20
>  	saved_cred =3D override_creds(f->f_cred);

[Severity: High]
Does dentry_open() run under the ksmbd kworker's root credentials here
because override_creds(f->f_cred) is called afterwards?

Neither smb2_ioctl() nor fsctl_set_sparse() overrides credentials before
calling ksmbd_vfs_zero_holes().  While dentry_open() stores f->f_cred on
seek_filp, filesystem f_op->open() callbacks that inspect current_fsuid()
and current_fsgid() (such as FUSE fuse_fill_creds(), 9p v9fs_fid_lookup(),
and multiuser CIFS cifs_sb_tlink()) will authenticate or select the backend
open as UID 0 instead of the SMB user.

Moving override_creds(f->f_cred) ahead of dentry_open() would match
smb2_open().

[ ... ]

> @@ -1190,6 +1205,7 @@ int ksmbd_vfs_zero_holes(struct ksmbd_file *fp)
>  	err =3D file_write_and_wait(f);
>  out:
>  	revert_creds(saved_cred);
> +	fput(seek_filp);
>  	kvfree(zero_buf);
>  	return err;
>  }

[Severity: Medium]
Does opening and closing seek_filp on every non-empty FSCTL_SET_SPARSE(0)
request push teardown onto the global delayed_fput_list?

ksmbd ioctl handlers run in PF_KTHREAD workqueue workers, so
__fput_deferred() skips task_work_add() and queues every seek_filp onto the
single global delayed_fput_list for one jiffy.  A client sending repeated
FSCTL_SET_SPARSE(0) requests on a FILE_WRITE_ATTRIBUTES-only handle (where
FILE_ATTRIBUTE_SPARSE_FILE_LE stays set on error) or toggling sparse on a
dense file can contend on delayed_fput_list, serialize teardown on one
worker, and add transient nr_files pressure and backend open/close RPCs.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224012020.792-=
1-choam2426@78researchlab.com?part=3D1
