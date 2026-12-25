Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798209229;
	b=ifvzKY6Kj/AD1lK/ptp7mH3kOQRQuZk6yR4yj4oiTTYcNkeVmRVSq5oeo2CQ4mpfA+/S
	 HyQhkNxZHocF8ssz7CRBttgJJuk8qaEVmMWPwoQAkRbnyBGjNlm1zKd/gK67z3oQP2Lv0
	 cSw4+dBzkY7RxCaHpazkM/ZKWyJJhUjpLxS1w3caVmqw3ti8QAZsn5rwltJKGHBlzdqWB
	 grx04yBOkkB4Zpma+OZvDHym3O3zjjychSWi5T7dWdHAFFKNrtPVVW2Tp623WLO8SZVhr
	 NxQIX3RTODkYb0bjJ/bgT6+nSYJvyNh1K0y2zg3mjb+ZDqkYIwn11BWIN2+skPMIGXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798209229;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=W5uri1K72670y7fwAkjkIvUnGoMGpKgB9m4A15oss/M=;
	b=MuGjUBW2rHHCx0fYcgzAmjt75W2DPOz0HGV1td6nA8fZKG8LDlK8BZ7+imhdg9hGqiBq
	 BeIMfzMhInYfl3QYldlA0MswsZBNJZEEOysC5BEeH/pdQ6yueyn0ij7AyjqoMkDPsrjTn
	 E2uG3LXzwuz4jDbc9w36heMKxn3EnZyvF4O3fMSEzPbfruoBmh6oC6bGulz64zrcBISQ+
	 HNsZrlUCpWQAyJj8e6I+DsK1kVRfes2gjm8n7v0OVKqUFJAVoPaGbL+Wr/mclMsIZkSsM
	 0sPdcuV4vTCw0VIqfYA2GV10uMcUn5faOBTuJCQpLyfucR/GTthES+h+TKR3tQNPYUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="XHY/AWeX";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 560A4606A31A
	for <linux-cifs@vger.kernel.org>; Fri, 25 Dec 2026 14:33:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XHY/AWeX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1FA2C1F000D9;
	Fri, 25 Dec 2026 14:33:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798209229;
	bh=W5uri1K72670y7fwAkjkIvUnGoMGpKgB9m4A15oss/M=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=XHY/AWeXAMlKF/kMNRQsCBCTYTK04uNMX0wzG12hOuLzF+ehgvT+/4jb7cPqPMaVi
	 Pj9y8lP/5iI3ylNYZX89e5VUJaWXh25O0QuEll3hZrfLKNJs0WiNAcmhsaqjTRCZib
	 8u9Sb/cLukddUfj7Vk4J9dZWyou3f6Kw0GDZLZwBF1hNRDTl4dKGSqln5RWiXdrMUM
	 BcgnCynd6edMrM7nVH7yxOOAJClquvHipcnuZaHRnvgIa25QQNBwaU1w2uuMT9vved
	 GuAR55kcolxI/i6zbtc4kpAHNarE+/o4NfKRkdoDzKa3vgOEsbUaH0FrW6MHBm1W8V
	 weC85YuO6mxPQ==
Message-ID: <sashiko-outbox-288317@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 1/3] ksmbd: use file credentials for writes and copy
 operations
Reply-To: sashiko-reviews@lists.linux.dev
To: "Namjae Jeon" <linkinjeon@kernel.org>, linux-cifs@vger.kernel.org
In-Reply-To: <20261225141750.55994-1-linkinjeon@kernel.org>
References: <20261225141750.55994-1-linkinjeon@kernel.org>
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
Date: Fri, 25 Dec 2026 14:33:48 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] ksmbd: smb2_open() deletes existing file when vfs_fallocate()
  fails
- [Medium] ksmbd: smb2_ioctl() discards non-EDQUOT errors from
  vfs_clone_file_range()
- [Medium] ksmbd: smb2_open() leaks newly created file on
  vfs_fallocate() failure
- [Medium] ksmbd: DUPLICATE_EXTENTS forces COPY_FILE_SPLICE, bypassing
  copy offload
- [Medium] ksmbd: ksmbd_vfs_copy_range() clamps non-splice copies to 1
  MiB
--

commit 55c40214d06e47047cf70136962ff56b85bc6edb
Author: Namjae Jeon <linkinjeon@kernel.org>

ksmbd: use file credentials for writes and copy operations

This commit drops CAP_SYS_RESOURCE for non-root fsuids and runs writes,
write-through syncs, and server-side copies under the open file's
credentials. It also propagates allocation errors from CREATE, reports
partial copy progress, and maps EDQUOT to STATUS_QUOTA_EXCEEDED.

> diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
> index da42fab68feb1..19f1dfd9b6145 100644
> --- a/fs/smb/server/smb2pdu.c
> +++ b/fs/smb/server/smb2pdu.c
> @@ -5680,14 +5680,18 @@ int smb2_open(struct ksmbd_work *work)
>  			 * stream and would otherwise pre-allocate storage on
>  			 * the base file's data instead.
>  			 */
> -			if (!ksmbd_stream_fd(fp)) {
> +			if (alloc_size && !ksmbd_stream_fd(fp)) {
>  				smb_break_all_levII_oplock(work, fp, 1);
>  				err =3D vfs_fallocate(fp->filp, FALLOC_FL_KEEP_SIZE, 0,
>  						    alloc_size);
> -				if (err < 0)
> -					ksmbd_debug(SMB,
> -						    "vfs_fallocate is failed : %d\n",
> -						    err);
> +				if (err =3D=3D -EDQUOT || err =3D=3D -ENOSPC) {
> +					rc =3D err;
> +					goto err_out1;
> +				}
> +				if (err) {
> +					alloc_size =3D 0;
> +					fp->allocation_size_set =3D false;
> +				}
>  			}
>  		}

[Severity: High]
Can this error path unlink an existing file when FILE_DELETE_ON_CLOSE_LE
is set?

smb2_open() calls ksmbd_fd_set_delete_on_close() before vfs_fallocate(),
setting S_DEL_ON_CLS on fp->f_ci. If vfs_fallocate() then fails with
-EDQUOT or -ENOSPC on an existing file, err_out2 drops fp via
ksmbd_fd_put() -> __ksmbd_inode_close().

__ksmbd_inode_close() promotes S_DEL_ON_CLS to S_DEL_PENDING and unlinks
the file even though CREATE failed and returned no handle. Moving
ksmbd_fd_set_delete_on_close() after the fallible post-open steps would
avoid this.

[Severity: Medium]
Does jumping to err_out1 here leave a newly created file orphaned on disk?

When smb2_creat() creates a new file without FILE_DELETE_ON_CLOSE_LE and
vfs_fallocate() fails with -EDQUOT or -ENOSPC, err_out2 only drops fp via
ksmbd_fd_put(). Because neither S_DEL_ON_CLS nor S_DEL_PENDING is set,
__ksmbd_inode_close() does not unlink the file.

The file remains on disk even though CREATE returned an error, so retries
with FILE_CREATE fail with STATUS_OBJECT_NAME_COLLISION and the orphaned
inode continues consuming quota.

[ ... ]

> @@ -12867,18 +12888,31 @@ int smb2_ioctl(struct ksmbd_work *work)
>  			goto dup_ext_out;
>  		}
> =20
> -		cloned =3D vfs_clone_file_range(fp_in->filp, src_off,
> -					      fp_out->filp, dst_off, length, 0);
> -		if (cloned !=3D length) {
> -			cloned =3D vfs_copy_file_range(fp_in->filp, src_off,
> -						     fp_out->filp, dst_off,
> -						     length, 0);
> -			if (cloned !=3D length) {
> -				if (cloned < 0)
> -					ret =3D cloned;
> -				else
> -					ret =3D -EINVAL;
> +		if (!length)
> +			goto dup_ext_out;
> +		scoped_with_creds(fp_out->filp->f_cred) {
> +			unsigned int copied;
> +			loff_t done;
> +
> +			done =3D vfs_clone_file_range(fp_in->filp, src_off,
> +						    fp_out->filp, dst_off, length, 0);
> +			if (done =3D=3D -EDQUOT) {
> +				ret =3D -EDQUOT;
> +				goto dup_ext_out;
> +			}
> +			if (done < 0)
> +				done =3D 0;
> +
> +			/* Bound the physical copy, not the filesystem clone. */
> +			if (length - done > ksmbd_server_side_copy_max_total_size()) {
> +				ret =3D -EOPNOTSUPP;
> +				goto dup_ext_out;
>  			}

[Severity: Medium]
Should non-EDQUOT hard errors from vfs_clone_file_range() be propagated
instead of cleared to done =3D 0?

If vfs_clone_file_range() fails with an error such as -ENOSPC, -EROFS, or
-EIO and length exceeds ksmbd_server_side_copy_max_total_size(), resetting
done to 0 turns that filesystem error into -EOPNOTSUPP
(STATUS_NOT_SUPPORTED).

For smaller ranges, it falls back to a physical splice copy that wastes
I/O and can partially overwrite destination extents before failing again.
Propagating errors other than clone-unsupported or alignment failures
(-EOPNOTSUPP, -EXDEV, -EINVAL) would avoid this.

> +			if (done < length)
> +				ret =3D ksmbd_vfs_copy_range(work, fp_in->filp, src_off + done,
> +							   fp_out->filp, dst_off + done,
> +							   length - done, COPY_FILE_SPLICE,
> +							   &copied);
>  		}

[Severity: Medium]
Why pass COPY_FILE_SPLICE unconditionally here instead of 0?

In vfs_copy_file_range(), COPY_FILE_SPLICE skips
file_out->f_op->copy_file_range() and goes straight to do_splice_direct().
On backends such as CephFS or FUSE that implement .copy_file_range without
.remap_file_range, vfs_clone_file_range() always returns -EOPNOTSUPP.

This silently disables backend copy offload for requests up to 2 GiB and
routes the data through the host page cache instead. Passing 0 would let
ksmbd_vfs_copy_range() use .copy_file_range and still fall back to
COPY_FILE_SPLICE on -EOPNOTSUPP or -EXDEV.

[ ... ]

> diff --git a/fs/smb/server/vfs.c b/fs/smb/server/vfs.c
> index 47681d3f3be2c..237c6ad7cb606 100644
> --- a/fs/smb/server/vfs.c
> +++ b/fs/smb/server/vfs.c

[ ... ]

> @@ -2178,6 +2180,33 @@ static bool ksmbd_vfs_copy_range_valid(loff_t offs=
et, size_t len)
>  	return offset >=3D 0 && (loff_t)len <=3D MAX_LFS_FILESIZE - offset;
>  }
> =20
> +int ksmbd_vfs_copy_range(struct ksmbd_work *work, struct file *src, loff=
_t src_off,
> +			 struct file *dst, loff_t dst_off, unsigned int len,
> +			 unsigned int flags, unsigned int *written)
> +{
> +	*written =3D 0;
> +	while (*written < len) {
> +		size_t count =3D min_t(size_t, len - *written, SZ_1M);
> +		ssize_t ret;
> +
> +		ret =3D ksmbd_work_status(work);
> +		if (ret)
> +			return ret;
> +		ret =3D vfs_copy_file_range(src, src_off + *written, dst, dst_off + *w=
ritten,
> +					  count, flags);
> +		if (!flags && (ret =3D=3D -EOPNOTSUPP || ret =3D=3D -EXDEV)) {
> +			flags =3D COPY_FILE_SPLICE;
> +			continue;
> +		}
> +		if (ret <=3D 0)
> +			return ret ?: -EIO;
> +
> +		/* Retry a short copy to surface errors such as EDQUOT. */
> +		*written +=3D ret;
> +	}
> +	return 0;
> +}

[Severity: Medium]
Should the SZ_1M cap only apply when COPY_FILE_SPLICE is set?

ksmbd_vfs_copy_file_ranges() calls this helper with flags =3D=3D 0 for chun=
ks
up to 2 GiB - 1. Clamping non-splice calls to 1 MiB breaks CephFS OSD
copy offload, since __ceph_copy_file_range() returns -EOPNOTSUPP whenever
len is below the 4 MiB default object_size.

It also splits Btrfs and XFS reflinks into up to 2,048 calls per chunk,
triggering btrfs_sync_file() or xfs_log_force_inode() on every 1 MiB slice
for O_SYNC handles instead of once per chunk.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225141750.5599=
4-1-linkinjeon@kernel.org?part=3D1
