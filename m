Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797585033;
	b=15b58PXoEyIusSSe+rr/0DQ6YwKIzS39RG6WFFEMSINQRRwWSnQL1sBmPevDfnAZKPy8
	 Bvy5cLefk4T3uAulE4fnCjQXyJirnSvszLoMYAZa7nSRH2S3PIHXWX1iJn6N6MDirIdhl
	 Xjw+sHLcHfl+zMWlYQgml/Lmwt7HE66zon+54LyRBMX53CDJWHR+0QemV91667iJi4Bqs
	 XdPbhM3a2CCtLrhPjQrCE41hdp9d/X4rHzqQBbcLF3IwcACWqERLgU3VI+6Cryn0go/ye
	 S318uhHr2XIhlYosQ4f7YXJR7TQ/STXiyWSDfxgwuPV7DdxOwR0G6nmmri3ge9lqHUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797585033;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=6aWIMqgp1M3Rnm+231NYMINp1ZNBz8HSd8ppgnys1+o=;
	b=jXLUYCcFwdmMx8GFXdclUmhtRXfc3cMaMYnbaEHfsyTfUMIGwrfgd8HjBNTIV8S/QkDE
	 RTDDptWnuKXq1cV3vebkDSbwn+TmY4dBP8hjvU7vo7Fm6GXXM2F4Z5Ot8g9LL4B1/lyn9
	 abztzsl1Y9xkSuncO6TXfFVrIu2LPv5uBFToK0yIWuItM6b5MSZo37wSGbiTlVMHPogvG
	 j5ZSvKVeTS/FmtxCIz5tdLxF+QHsrs53e2PC7mIjTbZDTm7j7DMlK4kjRv28b+bdFy0zW
	 m9SXPPSCVMoXLeCuUJUzk5QLiN6j3w2EUETt5605qwO4CpDRhwQzTfK3Z94ay0Ztwww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QDCTqxE5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E92CE606A32D
	for <linux-cifs@vger.kernel.org>; Fri, 18 Dec 2026 09:10:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QDCTqxE5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8010E1F000D9;
	Fri, 18 Dec 2026 09:10:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797585032;
	bh=6aWIMqgp1M3Rnm+231NYMINp1ZNBz8HSd8ppgnys1+o=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=QDCTqxE5pve9BWQRupHtG0FRsJou93Jple+b2RpEgGPlikFel4lAcY2FTmpHWP9AM
	 mm4PjIk60wsdAmjr9/UpshSUBwBnGPwV+4vk83Q7Y/MY5bgu6xFWlGfo0W+bLFa54t
	 Uq+nAS+ZCeZl7gogOIY+BrYGvCNHxf1XyzC1p9YiQxJQ7tdlPHI5EuPOCffjPDU4Pn
	 blm0tFC7IpY2UPQfeYkh+jbYXhP+JtvTqxZTyl+u/HALCi+Sw8iyhAY/5auf3wcZpW
	 tlwaM20hTzG1Mchll+7VgmzG22t686ai3aJsIY4DCSO+3xqasKMNnF++JqzN3mgVSC
	 xzhn4gJD0ZqrQ==
Message-ID: <sashiko-outbox-277112@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 1/3] ksmbd: use file credentials for writes and copy
 operations
Reply-To: sashiko-reviews@lists.linux.dev
To: "Namjae Jeon" <linkinjeon@kernel.org>, linux-cifs@vger.kernel.org
In-Reply-To: <20261218085542.105328-1-linkinjeon@kernel.org>
References: <20261218085542.105328-1-linkinjeon@kernel.org>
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
Date: Fri, 18 Dec 2026 09:10:32 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] ksmbd: ksmbd_vfs_copy_file_ranges() swallows EDQUOT on short
  copies
- [High] ksmbd: unbounded uncancellable copy loop in
  FSCTL_DUPLICATE_EXTENTS_TO_FILE
- [Medium] ksmbd: smb2_open() discards EDQUOT from vfs_fallocate()
--

commit f04053b5804585d30da08971a26cb98129e21cdb
Author: Namjae Jeon <linkinjeon@kernel.org>

ksmbd: use file credentials for writes and copy operations

This commit drops CAP_SYS_RESOURCE for non-root filesystem credentials,
applies open file credentials during writes and server-side copies, and
maps -EDQUOT to STATUS_QUOTA_EXCEEDED across create, write, set-info, and
copy operations.

> diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
> index da42fab68feb1..724a09bbeda9d 100644
> --- a/fs/smb/server/smb2pdu.c
> +++ b/fs/smb/server/smb2pdu.c
> @@ -6077,6 +6077,8 @@ int smb2_open(struct ksmbd_work *work)
>  			rsp->hdr.Status =3D STATUS_OBJECT_NAME_COLLISION;
>  		else if (rc =3D=3D -EMFILE)
>  			rsp->hdr.Status =3D STATUS_INSUFFICIENT_RESOURCES;
> +		else if (rc =3D=3D -EDQUOT)
> +			rsp->hdr.Status =3D STATUS_QUOTA_EXCEEDED;
>  		else if (rc =3D=3D -EINPROGRESS)
>  			rsp->hdr.Status =3D STATUS_FILE_NOT_AVAILABLE;
>  		else if (rc =3D=3D -EAGAIN)

[Severity: Medium]
Does smb2_open() still discard -EDQUOT from vfs_fallocate() when handling
SMB2_CREATE_ALLOCATION_SIZE?

Earlier in smb2_open(), the vfs_fallocate() error is only logged via
ksmbd_debug() and ignored, unlike set_file_allocation_info() which
propagates errors other than -EOPNOTSUPP.

When pre-allocation exceeds the user's quota, smb2_open() never reaches
this STATUS_QUOTA_EXCEEDED mapping, returns STATUS_SUCCESS, and reports
the unallocated size in rsp->AllocationSize.

[ ... ]

> @@ -11823,11 +11830,13 @@ static int fsctl_copychunk(struct ksmbd_work *w=
ork,
>  		goto out;
>  	}
> =20
> +	saved_cred =3D override_creds(dst_fp->filp->f_cred);
>  	ret =3D ksmbd_vfs_copy_file_ranges(work, src_fp, dst_fp,
>  					 chunks, chunk_count,
>  					 &chunk_count_written,
>  					 &chunk_size_written,
>  					 &total_size_written);
> +	revert_creds(saved_cred);
>  	if (ret < 0) {
>  		if (ret =3D=3D -EACCES)
>  			rsp->hdr.Status =3D STATUS_ACCESS_DENIED;
> @@ -11837,6 +11846,8 @@ static int fsctl_copychunk(struct ksmbd_work *wor=
k,
>  			rsp->hdr.Status =3D STATUS_INVALID_HANDLE;
>  		else if (ret =3D=3D -EFBIG || ret =3D=3D -ENOSPC)
>  			rsp->hdr.Status =3D STATUS_DISK_FULL;
> +		else if (ret =3D=3D -EDQUOT)
> +			rsp->hdr.Status =3D STATUS_QUOTA_EXCEEDED;
>  		else if (ret =3D=3D -EINVAL)
>  			rsp->hdr.Status =3D STATUS_INVALID_PARAMETER;
>  		else if (ret =3D=3D -EISDIR)

[Severity: High]
Can ksmbd_vfs_copy_file_ranges() swallow -EDQUOT when a chunk hits the
user's quota partway through?

Unlike the new loop in FSCTL_DUPLICATE_EXTENTS_TO_FILE, the per-chunk loop
in ksmbd_vfs_copy_file_ranges() calls vfs_copy_file_range() only once and
only checks for a negative return:

fs/smb/server/vfs.c:ksmbd_vfs_copy_file_ranges() {
	...
			ret =3D vfs_copy_file_range(src_fp->filp, src_off,
					dst_fp->filp, dst_off, copy_len, 0);
			if (ret =3D=3D -EOPNOTSUPP || ret =3D=3D -EXDEV)
				ret =3D vfs_copy_file_range(src_fp->filp, src_off,
							  dst_fp->filp, dst_off,
							  copy_len,
							  COPY_FILE_SPLICE);
		}
		if (ret < 0)
			return ret;
	...
}

When vfs_copy_file_range() falls back to do_splice_direct() and hits
-EDQUOT after copying some bytes, splice_direct_to_actor() returns the
positive partial count rather than -EDQUOT.

ksmbd_vfs_copy_file_ranges() then counts the incomplete chunk in
*chunk_count_written, silently truncates the copy, and can return
STATUS_SUCCESS instead of retrying from the first uncopied byte.

[ ... ]

> @@ -12867,17 +12878,31 @@ int smb2_ioctl(struct ksmbd_work *work)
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
> +		scoped_with_creds(fp_out->filp->f_cred) {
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
> +			/* A short copy can hide a quota error after partial progress. */
> +			while (done < length) {
> +				size_t len =3D min_t(loff_t, length - done, MAX_RW_COUNT);
> +				ssize_t copied;
> +
> +				copied =3D vfs_copy_file_range(fp_in->filp, src_off + done,
> +							     fp_out->filp, dst_off + done,
> +							     len, 0);
> +				if (copied <=3D 0) {
> +					ret =3D copied ?: -EINVAL;
> +					break;
> +				}
> +				done +=3D copied;
>  			}
>  		}

[Severity: High]
Can a remote client pin a ksmbd_wq worker indefinitely and stall connection
teardown or server shutdown via this copy loop?

dup_ext->ByteCount is bounded only by the source and destination file
sizes, which an unprivileged client can extend to multi-terabyte sparse
files with FileEndOfFileInformation.

When vfs_clone_file_range() fails (for example on a non-reflink
filesystem), this loop copies the full 64-bit length with no size cap and
no check for connection teardown or KSMBD_WORK_CANCELLED, blocking
ksmbd_conn_handler_loop() and ksmbd_server_shutdown().

Also, passing flags 0 to vfs_copy_file_range() after vfs_clone_file_range()
already failed makes reflink-capable filesystems re-attempt
remap_file_range() on every iteration before falling back to splice.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218085542.1053=
28-1-linkinjeon@kernel.org?part=3D1
