Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798415501;
	b=gA5fAoIbOimJ8tt2dsawsen1YsH/sni+GW4BBIpsR33aDHr8772yzUvxY7413uRHnanl
	 +3Z6jVbF5PrljjWkzZZdqmcHgPNVA1R/xyyroYgwi5CxLw/qGM9p9CVMuzwOv0DbPcY6c
	 GPmKDAM8OTF6/UxLM6/xTDPkrNDDFDW0L7HCulwTJ/8yk+OA5fTiHE7DpvhUEsvhFzakn
	 Y2wqfnX9YuRX/iu4n2NoOKzdPvYPG0SrGYisqPwtqwAuxAm5qasj07u4f6jOJGLiiuzsw
	 aBg2zdPz/SpPSvLlV/5lmCE+RCdyt4KenqzB6h/IvKEopYwhAsFJ/eCfiHjDNMdPpfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798415501;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=IRmTvFdoGuT1seORJ8+NaQy6QbogEzF+9c/e72kwc0M=;
	b=QH6Vfw8eA6FCQfXDhHYPYZc2mcWBaWcB9U3lAFFlcRHoUss/Vpk3eVo92Aq+Qz5Q2vI/
	 bbKO7ciJuJPCXfjZBHLvFMzrqxggNwMEwavOgduC9vpDy+R4qHWST7ZBQLBn0jwvv4sSJ
	 WGTsUX+Os16SdLo5heRTtmBiBDmszKrxk/FBpGD0kTRDOYbFBk8EyAn5NPxJ3S3tWI5nz
	 BGbYUsO72OU4sEkjefdwYrnJGA6Y+F9H+/k2JxM2ElYhGbpkKcIRlTT28rNLQcVxQOHM5
	 ZkuKDjc65Wq50rXk1tktNPd/a685kUU9r3WoxCvVqZWsDX4lEcH305026a1roNKKgtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E3uhLOFO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC923606A31F
	for <linux-cifs@vger.kernel.org>; Sun, 27 Dec 2026 23:51:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E3uhLOFO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 361FA1F000DA;
	Sun, 27 Dec 2026 23:51:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798415501;
	bh=IRmTvFdoGuT1seORJ8+NaQy6QbogEzF+9c/e72kwc0M=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=E3uhLOFOZNT32ddBW0bvMQ8LRLIXuiURuEnPRcVBVbFZilm5o/ABwPDI7oxrVzVX+
	 EGhEImIMAM/ujvInGtRjfpoouBsxRia0eA4Pn7I3uFHuJfSwGVepnlOdzAppxVKtAT
	 wqlI5mmU+GdMzZUI8+clL31a0R0VhsCSmtb0WlV9w1GoxyeoCzwIEdCMlWnb+F4q0O
	 zA5wLCm91lWdbJbIlSnEaehHgy6KQpw5BfaWZMy7YYVyrak0YaZ++m51dTlnXb16gt
	 5PlxSnRprtEFCkJ3QvbpYjQF5/FgPXmQ7I6d+mvfyIFETNhzGvCuWm6dqA258mAP/D
	 8TFZvvKM8oyOQ==
Message-ID: <sashiko-outbox-289891@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ksmbd: do not copy a stream or overwrite another one on
 rename
Reply-To: sashiko-reviews@lists.linux.dev
To: "Michail Andreas Michalopoulos" <mike.michalo@gmail.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261227233516.85846-1-mike.michalo@gmail.com>
References: <20261227233516.85846-1-mike.michalo@gmail.com>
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
Date: Sun, 27 Dec 2026 23:51:40 +0000

Thank you for your contribution! Sashiko AI review found 10 potential
issues to consider:
- [High] ksmbd: unvalidated stream name length allows memory
  amplification on rename
- [Medium] ksmbd: case mismatch in ksmbd_vfs_stream_rename() removal and
  unmapped ENODATA
- [Medium] ksmbd: smb2_create_truncate() removes stream xattrs without
  m_stream_lock
- [Medium] ksmbd: get_file_stream_info() lists stream xattrs without
  m_stream_lock
- [Medium] ksmbd: per-dentry ksmbd_inode splits stream rename locking
  across hard links
- [Medium] ksmbd: high-order kcalloc() under m_stream_lock in
  ksmbd_vfs_stream_rename()
- [Low] ksmbd: unmarked stream.name swap races with ksmbd_stream_fd()
  reads
- [Low] ksmbd: missing break after open target match in
  ksmbd_vfs_stream_rename()
- [Low] ksmbd: redundant stream locking in __ksmbd_inode_close() on
  normal close
- [Low] ksmbd: false sharing between m_lock and m_stream_lock in
  ksmbd_inode
--

commit 7f57b7152abbfa40370e4c8915b565a0cfbe12eb
Author: Michail Andreas Michalopoulos <mike.michalo@gmail.com>

ksmbd: do not copy a stream or overwrite another one on rename

This commit replaces the stream rename path in smb2_rename() with
ksmbd_vfs_stream_rename() to follow MS-FSA 2.1.5.15.12.1, removing the
source xattr and updating open handles to the new stream name.  It adds
m_stream_lock and m_stream_list to struct ksmbd_inode to serialize stream
renames against other stream operations.

> diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
> index 3d4045176dbd8..eff599f00a6db 100644
> --- a/fs/smb/server/smb2pdu.c
> +++ b/fs/smb/server/smb2pdu.c

[ ... ]

> @@ -5580,7 +5589,11 @@ int smb2_open(struct ksmbd_work *work)
>  	 */
>  	down_write(&fp->f_ci->m_lock);
>  	list_add(&fp->node, &fp->f_ci->m_fp_list);
> +	if (stream_name)
> +		list_add(&fp->stream_node, &fp->f_ci->m_stream_list);
>  	up_write(&fp->f_ci->m_lock);
> +	if (stream_name)
> +		up_read(&fp->f_ci->m_stream_lock);

[Severity: Medium]
Should smb2_create_truncate() called later in smb2_open() hold
fp->f_ci->m_stream_lock around smb2_remove_smb_xattrs()?

A base-file FILE_OVERWRITE or FILE_SUPERSEDE open skips the
FILE_SHARE_WRITE check against existing stream handles, so
smb2_remove_smb_xattrs() can run concurrently with
ksmbd_vfs_stream_rename():

CPU0 (smb2_open)                  CPU1 (ksmbd_vfs_stream_rename)
smb2_create_truncate()
  vfs_truncate()
  smb2_remove_smb_xattrs()
    ksmbd_vfs_listxattr() -> S1
                                  ksmbd_vfs_setxattr(S2)
                                  ksmbd_vfs_remove_xattr(S1)
    ksmbd_vfs_remove_xattr(S1)
      <-- -ENODATA

smb2_open() then fails with STATUS_UNEXPECTED_IO_ERROR after vfs_truncate()
has already truncated the base file to zero, while leaving S2 behind.  In
the reverse ordering, ksmbd_vfs_stream_rename() fails to remove S1, rolls
back S2, and returns -ENODATA (mapped to STATUS_INVALID_INFO_CLASS).

[ ... ]

> @@ -7769,6 +7782,8 @@ static char *smb2_get_normalized_stream_name(struct=
 ksmbd_file *fp)
>  	if (!ksmbd_stream_fd(fp))
>  		return NULL;
> =20
> +	/* A rename must not come between the list and the name of fp */
> +	down_read(&fp->f_ci->m_stream_lock);
>  	xattr_list_len =3D ksmbd_vfs_listxattr(fp->filp->f_path.dentry,
>  					     &xattr_list);
>  	if (xattr_list_len <=3D 0)
> @@ -7790,6 +7805,7 @@ static char *smb2_get_normalized_stream_name(struct=
 ksmbd_file *fp)
>  		break;
>  	}
>  out:
> +	up_read(&fp->f_ci->m_stream_lock);
>  	kvfree(xattr_list);
>  	return stream_name;
>  }

[Severity: Medium]
Does get_file_stream_info() also need down_read(&fp->f_ci->m_stream_lock)
around its ksmbd_vfs_listxattr() and ksmbd_vfs_xattr_len() loop?

Without the lock, a FileStreamInformation query can observe the
intermediate state of ksmbd_vfs_stream_rename():

CPU0 (get_file_stream_info)       CPU1 (ksmbd_vfs_stream_rename)
                                  ksmbd_vfs_setxattr(S2)
ksmbd_vfs_listxattr() -> S1, S2
                                  ksmbd_vfs_remove_xattr(S1)
ksmbd_vfs_xattr_len(S1) -> -ENODATA
  ssize =3D 0;  <-- bogus 0-byte S1 alongside S2

This returns duplicate stream entries or reports a bogus size of 0 bytes
for the stream whose xattr was removed mid-loop.

> diff --git a/fs/smb/server/vfs.c b/fs/smb/server/vfs.c
> index f630c459a1d18..06334996a7a66 100644
> --- a/fs/smb/server/vfs.c
> +++ b/fs/smb/server/vfs.c

[ ... ]

> @@ -522,11 +527,132 @@ int ksmbd_vfs_stream_truncate(struct ksmbd_file *f=
p, loff_t newsize)
>  	if (new_buf !=3D stream_buf)
>  		kvfree(new_buf);
>  out:
> +	up_read(&fp->f_ci->m_stream_lock);
>  	kvfree(stream_buf);
>  	revert_creds(saved_cred);
>  	return err;
>  }
> =20
> +/**
> + * ksmbd_vfs_stream_rename() - rename a named stream of a file
> + * @fp:		handle of the stream, or of the file itself
> + * @name:	xattr name of the new stream
> + * @size:	size of @name, including the terminating NUL
> + * @replace:	whether an existing empty stream may be replaced
> + *
> + * See MS-FSA 2.1.5.15.12.1. For a handle of the file itself, this only
> + * creates an empty stream, as ksmbd has always done. The caller has ove=
rridden
> + * the credentials.
> + *
> + * Return:	0 on success, otherwise error
> + */
> +int ksmbd_vfs_stream_rename(struct ksmbd_file *fp, char *name, size_t si=
ze,
> +			    bool replace)
> +{
> +	const struct mnt_idmap *idmap =3D file_mnt_idmap(fp->filp);
> +	const struct path *path =3D &fp->filp->f_path;
> +	struct ksmbd_inode *ci =3D fp->f_ci;
> +	char **names =3D NULL, *buf =3D NULL;
> +	ssize_t target_len, len =3D 0;
> +	unsigned int i, nr =3D 1;
> +	struct ksmbd_file *lfp;
> +	int err =3D 0;
> +
> +	down_write(&ci->m_stream_lock);
> +	if (ksmbd_stream_fd(fp) && !strcasecmp(name, fp->stream.name))
> +		goto out;

[Severity: Medium]
Can per-dentry ksmbd_inode entries break this locking and handle tracking
when the file has multiple hard links?

__ksmbd_inode_lookup() keys struct ksmbd_inode by dentry pointer
(ci->m_de =3D=3D de), so two hard links (for example created via
FILE_LINK_INFORMATION) get separate m_stream_lock and m_stream_list
instances even though xattrs live on the shared struct inode:

CPU0 (rename S1->S2 via link A)   CPU1 (write S1 via link B)
down_write(&ci_A->m_stream_lock)
                                  down_read(&ci_B->m_stream_lock)
                                  ksmbd_vfs_getcasexattr(S1)
ksmbd_vfs_setxattr(S2)
ksmbd_vfs_remove_xattr(S1)
                                  ksmbd_vfs_setxattr(S1)
                                    <-- resurrects S1; update lost from S2

Open handles on link B are also missed by the open-target check and keep a
stale stream.name after S1 is renamed.

[ ... ]

> +	/* The target must not be open. Count fp and other source handles. */
> +	down_read(&ci->m_lock);
> +	list_for_each_entry(lfp, &ci->m_stream_list, stream_node) {
> +		if (!strcasecmp(lfp->stream.name, name))
> +			err =3D -EINVAL;
> +		else if (lfp !=3D fp && ksmbd_stream_fd(fp) &&
> +			 !strcasecmp(lfp->stream.name, fp->stream.name))
> +			nr++;
> +	}
> +	up_read(&ci->m_lock);
> +	if (err)
> +		goto out;

[Severity: Low]
Can this loop break once err =3D -EINVAL is set?  Since err immediately
jumps to out after up_read(&ci->m_lock), continuing only walks the rest of
ci->m_stream_list under both locks to compute an unused nr.

[ ... ]

> +	/* m_stream_lock keeps out new handles, so nr names are enough */
> +	names =3D kcalloc(nr, sizeof(*names), KSMBD_DEFAULT_GFP);
> +	if (!names) {
> +		err =3D -ENOMEM;
> +		goto out;
> +	}

[Severity: Medium]
Should names use kvcalloc() and kvfree() instead of kcalloc()?

nr is bounded only by fd_limit (up to get_max_files()), so renaming a
stream with more than 4096 open handles requires a physically contiguous
allocation above PAGE_ALLOC_COSTLY_ORDER with __GFP_RETRY_MAYFAIL while
holding down_write(&ci->m_stream_lock), risking reclaim stalls and
spurious -ENOMEM under fragmentation.

> +	for (i =3D 0; i < nr; i++) {
> +		names[i] =3D kmemdup(name, size, KSMBD_DEFAULT_GFP);
> +		if (!names[i]) {
> +			err =3D -ENOMEM;
> +			goto out;
> +		}
> +	}

[Severity: High]
Can an oversized target stream name cause unbounded kernel memory
allocation here before ksmbd_vfs_setxattr() rejects it?

Neither smb2_rename() nor ksmbd_vfs_xattr_stream_name() bounds
xattr_stream_size against XATTR_NAME_MAX (255), so a single
FILE_RENAME_INFORMATION request can supply a multi-megabyte stream name.
With many open handles on the source stream, this loop allocates nr * size
bytes of non-swappable kmalloc memory with __GFP_RETRY_MAYFAIL while
holding down_write(&ci->m_stream_lock), allowing an authenticated client to
trigger OOM kills (e.g. 4096 handles with a 1 MiB name allocates ~4 GiB).
Checking xattr_stream_size > XATTR_NAME_MAX + 1 upfront avoids this.

> +	len =3D ksmbd_vfs_getcasexattr(idmap, path->dentry, fp->stream.name,
> +				     fp->stream.size, &buf);
> +	if (len < 0) {
> +		err =3D len;
> +		goto out;
> +	}
> +
> +	err =3D ksmbd_vfs_setxattr(idmap, path, name, buf, len,
> +				 target_len < 0 ? XATTR_CREATE : 0, true);
> +	if (err)
> +		goto out;
> +
> +	err =3D ksmbd_vfs_remove_xattr(idmap, path, fp->stream.name, true);

[Severity: Medium]
Can ksmbd_vfs_remove_xattr() fail with -ENODATA when fp->stream.name
differs in case from the xattr matched by ksmbd_vfs_getcasexattr()?

ksmbd_vfs_getcasexattr() matches case-insensitively without returning the
actual on-disk xattr name, whereas ksmbd_vfs_remove_xattr() removes
fp->stream.name case-sensitively.  If two handles open :foo, one sets
delete-on-close and closes (removing :foo), and a third creates :FOO, a
rename on the remaining :foo handle copies :FOO to the target and then
fails ksmbd_vfs_remove_xattr() with -ENODATA, rolling back the rename.
Because smb2_set_info() has no mapping for -ENODATA, the client receives
STATUS_INVALID_INFO_CLASS.

[ ... ]

> +	down_write(&ci->m_lock);
> +	i =3D 0;
> +	list_for_each_entry(lfp, &ci->m_stream_list, stream_node) {
> +		if (lfp =3D=3D fp ||
> +		    strcasecmp(lfp->stream.name, fp->stream.name))
> +			continue;
> +		swap(lfp->stream.name, names[i]);
> +		lfp->stream.size =3D size;
> +		i++;
> +	}
> +	/* The others were compared with the name of fp, so fp comes last */
> +	swap(fp->stream.name, names[i]);
> +	fp->stream.size =3D size;
> +	up_write(&ci->m_lock);

[Severity: Low]
Does swapping stream.name with plain stores introduce a data race with
lockless ksmbd_stream_fd() checks?

ksmbd_stream_fd() (and ksmbd_proc_file_flags()) read fp->stream.name
without holding m_stream_lock or m_lock, so mutating stream.name on live
handles causes an unmarked KCSAN data race.  Using WRITE_ONCE() here paired
with READ_ONCE() in those readers, or tracking stream handles in a separate
immutable bool, would avoid it.

> diff --git a/fs/smb/server/vfs_cache.c b/fs/smb/server/vfs_cache.c
> index 72ef420de8e8d..271f383d8a1ed 100644
> --- a/fs/smb/server/vfs_cache.c
> +++ b/fs/smb/server/vfs_cache.c

[ ... ]

> @@ -659,6 +661,12 @@ static void __ksmbd_inode_close(struct ksmbd_file *f=
p)
>  		}
>  		spin_unlock(&fp->f_lock);
> =20
> +		/*
> +		 * fp has left m_fp_list already. Keep it in m_stream_list until
> +		 * the stream is removed, so that a rename cannot move another
> +		 * stream to its name in between.
> +		 */
> +		down_read(&ci->m_stream_lock);
>  		if (remove_stream_xattr) {
>  			const struct cred *saved_cred;
> =20
> @@ -667,11 +675,15 @@ static void __ksmbd_inode_close(struct ksmbd_file *=
fp)
>  						     &filp->f_path,
>  						     fp->stream.name,
>  						     true);
> -			revert_creds(saved_cred);
>  			if (err)
>  				pr_err("remove xattr failed : %s\n",
>  				       fp->stream.name);
> +			revert_creds(saved_cred);
>  		}
> +		down_write(&ci->m_lock);
> +		list_del_init(&fp->stream_node);
> +		up_write(&ci->m_lock);
> +		up_read(&ci->m_stream_lock);
>  	}

[Severity: Low]
Does a normal stream close need to take m_stream_lock and a second
down_write(&ci->m_lock) when remove_stream_xattr is false?

Checking fp->stream_del_pending before the earlier down_write(&ci->m_lock)
would allow unlinking fp->stream_node directly inside that lock when no
xattr removal is needed, avoiding extra exclusive m_lock contention and
stalling non-deleting closes behind a concurrent stream rename.

> diff --git a/fs/smb/server/vfs_cache.h b/fs/smb/server/vfs_cache.h
> index 8566fadad0121..4c76b9cecfa5b 100644
> --- a/fs/smb/server/vfs_cache.h
> +++ b/fs/smb/server/vfs_cache.h
> @@ -68,6 +68,11 @@ struct stream {
> =20
>  struct ksmbd_inode {
>  	struct rw_semaphore		m_lock;
> +	/*
> +	 * A stream rename holds it for write to move the data and to change
> +	 * stream.name of the open handles. Taken before m_lock.
> +	 */
> +	struct rw_semaphore		m_stream_lock;

[Severity: Low]
Does placing m_stream_lock right after m_lock cause cacheline false sharing
on cacheline 0 of struct ksmbd_inode?

On 64-bit SMP builds, both rw_semaphores are 32 bytes and share the first
64-byte cacheline, so concurrent stream I/O (dirtying m_stream_lock.count)
and base-file open, close, or oplock operations (dirtying m_lock) bounce
the same cacheline.  Moving m_stream_lock to the end of struct ksmbd_inode
avoids this at no extra memory cost.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227233516.8584=
6-1-mike.michalo@gmail.com?part=3D1
