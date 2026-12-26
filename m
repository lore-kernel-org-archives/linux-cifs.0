Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798246348;
	b=yPq5/Hlf/GXusxCbMKOElhOBCz4Xhzz89RnLazeuv3GRnWfM2CmAC2uNHkD07hGUR+xs
	 1kiRU+E/aHgH4koDTmT1qzhARlZK9nNIECsor9dW05qYdoOd49xOYBcY9Nmchvj0zAIPL
	 hroxn8UpYMfhEzAEJaH5eoxPgEnzCC3afTu7joRgQvi3riq+lat9VXOUkbBNPg0qw/rBj
	 +Tm/bl/kjLJdRk8ek1bL7LPIQp5MTJhdCX3L2OK/DrSVvBn1CL8PFfFyOihnKBwj4scMA
	 EUV+hntT+99XbAg/kvx8UV9GATAneu4/+NLGbkLJk8gxu1WjOCP8hIT7JogpiYIE0vQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798246348;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=693zm7vD2O3h0UPQHK56+yhQfScMlsIboEphBfWml60=;
	b=E9fdDByhyIBFhYso/phW6aydTmUozbKtvA4MMu5FZc95BgDyonarb0XYpy96Y2A4AJFp
	 V/rUAsvP6ltarG/6LalnXs+peTEmn607qTgbF30YPTxD4uGoGjmK/rrFXgTIs0IKcsdZ9
	 WPrU7vOSsMC+EEVA11URQXACB5dkt9lvbfAvKhktbbZSyGWs+puMc6s+JEu009T7y894m
	 doN28JOkprQWu6CtbsbWC0UhxsaaWNtIT79kU6Of9ybFplnT7l376/Jo3F5uP75fLWOm0
	 1Vu8hS5PYOyt4YIpz30I9RV8ZA7T8OVSlbCsNqdwOtu1z9Zs0QvAH6R9tJtE1LZFOJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eAOZWu9M;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1DC6606A324
	for <linux-cifs@vger.kernel.org>; Sat, 26 Dec 2026 00:52:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eAOZWu9M
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 655E61F000D9;
	Sat, 26 Dec 2026 00:52:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798246348;
	bh=693zm7vD2O3h0UPQHK56+yhQfScMlsIboEphBfWml60=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=eAOZWu9MAewhaWhI7NHNm6UPuPN2vqJQ7fHttMjMusHEGQdlk9X3ynO3LChs/2HNJ
	 jb0ejzp7XniXqmhAtXt2sA2uuUa0lZGQAFG/dWIECNtm1SHZKPVFj3gFExxozMaAtI
	 SG5R9qJofEnjqftZtgeSvP6eG9jXCGoh+b5Wc7GJaoz+12K7/cgQiEZgfH+2rmd7Ys
	 FEbwRqF7Mvn+aibmsky6G7KVw74iLQc8OsJf0DbX2fKy9pmC6m9AIN7SUGiSecr0i4
	 jwuvJ2NL2c2hdRBU8JQ5Dr0pO3iZgNEApNBbxUge4BvyEnM/fz2imAlyCXluYOhawx
	 /9NtFvgnSCtBw==
Message-ID: <sashiko-outbox-288573@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 1/3] ksmbd: use file credentials for writes and copy
 operations
Reply-To: sashiko-reviews@lists.linux.dev
To: "Namjae Jeon" <linkinjeon@kernel.org>, linux-cifs@vger.kernel.org
In-Reply-To: <20261226003701.96383-1-linkinjeon@kernel.org>
References: <20261226003701.96383-1-linkinjeon@kernel.org>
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
Date: Sat, 26 Dec 2026 00:52:28 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] ksmbd: smb2_open() lets durable reconnect/replay bypass
  delete-on-close checks
- [Medium] ksmbd: smb2_open() sets delete-on-close after FP_INITED
  publication
- [Medium] ksmbd: smb2_open() unlinks newly created files racing with
  concurrent opens
- [Medium] ksmbd: same-sb copies bypass 1 MiB splice cap and cancel
  checks
--

commit f7c9c7bce6afc56689a475e5cd34ab65cbe3687e
Author: Namjae Jeon <linkinjeon@kernel.org>

ksmbd: use file credentials for writes and copy operations

This commit drops CAP_SYS_RESOURCE for non-root fsuids and uses file
credentials for writes, write-through syncs, and server-side copies.  It al=
so
propagates CREATE allocation errors, unlinks newly created files on CREATE
failure, adds a cancellable copy helper, and maps EDQUOT to
STATUS_QUOTA_EXCEEDED.

> diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
> index da42fab68feb1..c5fb6632bb156 100644
> --- a/fs/smb/server/smb2pdu.c
> +++ b/fs/smb/server/smb2pdu.c

[ ... ]

> @@ -6048,6 +6047,10 @@ int smb2_open(struct ksmbd_work *work)
>  		if (!rc)
>  			rc =3D ksmbd_iov_pin_rsp(work, (void *)rsp, iov_len);
>  	}
> +	if (!rc && req->CreateOptions & FILE_DELETE_ON_CLOSE_LE) {
> +		smb_break_all_levII_oplock_for_delete(work, fp);
> +		ksmbd_fd_set_delete_on_close(fp, file_info);
> +	}
>  	if (rc) {
>  		if (rc =3D=3D -EINVAL)
>  			rsp->hdr.Status =3D STATUS_INVALID_PARAMETER;

[Severity: High]
Does moving this FILE_DELETE_ON_CLOSE_LE block past err_out2 let durable
handle reconnect and replay requests bypass delete-on-close authorization?

Both dh_info.replay and dh_info.reconnected jump directly to reconnected_fp
and fall through to err_out2, skipping all delete-on-close checks (FILE_DEL=
ETE
desired access, writable-share enforcement, share-root protection,
FILE_ATTRIBUTE_READONLY_LE, and NTACL checks).  Neither
parse_durable_handle_context() nor smb2_check_durable_oplock() validates
req->CreateOptions.

A remote SMB3 client replaying or reconnecting a durable handle with
FILE_DELETE_ON_CLOSE_LE set can therefore arm S_DEL_ON_CLS on fp->f_ci and
cause __ksmbd_inode_close() to unlink the file, stream, or empty share root=
 on
close, even on a read-only share or without DELETE access.

[Severity: Medium]
Can running smb_break_all_levII_oplock_for_delete() and
ksmbd_fd_set_delete_on_close() after ksmbd_update_fstate(..., FP_INITED) ra=
ce
with concurrent teardown or durable disconnect?

When another open on the same inode holds a lease,
smb_break_all_levII_oplock_for_delete() sleeps in oplock_break() waiting for
the lease break acknowledgement, leaving a multi-second window where fp is
already published as FP_INITED without S_DEL_ON_CLS set:

CPU0 (smb2_open)                  CPU1 (smb2_tree_disconnect)
ksmbd_update_fstate(..., FP_INITED)
ksmbd_iov_pin_rsp(...)
smb_break_all_levII_oplock_for_delete()
  oplock_break() -> waits for ack
                                  ksmbd_close_tree_conn_fds()
                                    fp->f_state =3D FP_CLOSED
                                    idr_remove(ft->idr, id)
ksmbd_fd_set_delete_on_close(fp)  <-- sets S_DEL_ON_CLS on closed fp
return 0 (STATUS_SUCCESS)         <-- returns dead FileId to client

A concurrent session logoff can also preserve fp as a disconnected durable
handle via session_fd_check() before S_DEL_ON_CLS is set, causing a subsequ=
ent
delete-on-close open's ksmbd_close_disconnected_durable_delete_on_close() to
miss it and fail with STATUS_ACCESS_DENIED.

[ ... ]

> @@ -6085,6 +6092,8 @@ int smb2_open(struct ksmbd_work *work)
>  			rsp->hdr.Status =3D STATUS_UNEXPECTED_IO_ERROR;
> =20
>  		if (fp && !dh_info.replay) {
> +			if (created)
> +				ksmbd_vfs_unlink(fp->filp);
>  			if (work->request_open =3D=3D fp) {
>  				ksmbd_close_fd(work, fp->volatile_id);
>  				smb2_complete_request_open(work);

[Severity: Medium]
Can this unconditional ksmbd_vfs_unlink() remove a newly created file that
another client has already opened or renamed?

smb2_creat() exposes the dentry in the parent directory well before later
fallible steps such as vfs_fallocate() or ksmbd_update_fstate():

CPU0 (smb2_open #1)               CPU1 (smb2_open #2)
smb2_creat() -> dentry visible
                                  smb2_open() -> opens same dentry
                                  returns STATUS_SUCCESS, writes data
vfs_fallocate() -> -ENOSPC
if (created)
  ksmbd_vfs_unlink(fp->filp)      <-- unlinks active file

Unlike __ksmbd_inode_close(), which only unlinks when dropping the last
ci->m_count reference, this unlinks fp->filp->f_path.dentry without holding
ci->m_lock or checking ci->m_count, causing data loss for the concurrent
client (and unlinking the renamed target if it was renamed).

[ ... ]

> diff --git a/fs/smb/server/vfs.c b/fs/smb/server/vfs.c
> index 47681d3f3be2c..8566f598c7f76 100644
> --- a/fs/smb/server/vfs.c
> +++ b/fs/smb/server/vfs.c

[ ... ]

> @@ -2178,6 +2180,36 @@ static bool ksmbd_vfs_copy_range_valid(loff_t offs=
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
> +		size_t count =3D len - *written;
> +		ssize_t ret;
> +
> +		if (flags & COPY_FILE_SPLICE)
> +			count =3D min_t(size_t, count, SZ_1M);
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
Do same-superblock copies bypass the SZ_1M splice cap and ksmbd_work_status=
()
cancellation checks here?

Both callers (ksmbd_vfs_copy_file_ranges() and FSCTL_DUPLICATE_EXTENTS_TO_F=
ILE
in smb2_ioctl()) pass flags =3D 0 with len up to (2U << 30) - 1.  On local
filesystems without f_op->copy_file_range (such as ext4, f2fs, or tmpfs) or
when remap_file_range() returns <=3D 0, vfs_copy_file_range() does not retu=
rn
-EOPNOTSUPP or -EXDEV:

fs/read_write.c:vfs_copy_file_range() {
	...
	} else if (!splice && file_in->f_op->remap_file_range && samesb) {
		ret =3D file_in->f_op->remap_file_range(file_in, pos_in,
				file_out, pos_out, len, REMAP_FILE_CAN_SHORTEN);
		/* fallback to splice */
		if (ret <=3D 0)
			splice =3D true;
	} else if (samesb) {
		/* Fallback to splice for same sb copy for backward compat */
		splice =3D true;
	}
	...
}

Instead, it falls through directly to do_splice_direct() for the full length
(up to MAX_RW_COUNT), pinning a ksmbd worker in an uncancellable copy that
stalls SMB2 CANCEL and can cause ksmbd_conn_wait_idle_sess() to time out on
teardown.  In FSCTL_DUPLICATE_EXTENTS_TO_FILE, passing flags =3D 0 after
vfs_clone_file_range() already failed also invokes remap_file_range() a sec=
ond
time.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226003701.9638=
3-1-linkinjeon@kernel.org?part=3D1
