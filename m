Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798013591;
	b=1lbd+kaRbQBjAVgTagUwqn5rcZu3ZiRh/My2KKf742RuxGaPOKXqjSbyyZtOqhR1NUhK
	 TF6dXKV44gq+O4lmeD/NexQwVJZ6HnBjTUl/jOfGS9lnH5PYAJ2qL2OwYg3LXQE2RNTR+
	 koFOuDnZWAiUUWJqRHARrwk+QCZ9oujiUGsqNDBs4QZedI2E+YObtS5ib/9vBn6nS5+/r
	 SiBx0F8H9XxYFMztxNH6rBaCBT++4xXOnLiUjPtjSB20i67CuiV9dc5H+uD3bOB/rSWAv
	 b1PZli/U9EgkrOIwClYpIlzOocTIZoro2IXOA7wUqFgm5lGsgrdmPfDuzu4vvzEDOwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798013591;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=mHasXhGuPQFTg0ebDtTRTyOfTy3rrE0ppGID2wX7ZYA=;
	b=BGCfjPeFlZ0zkf4G3RKKIbIh6CfCnWHCAAtoixxYd8fPHlmoX6UFo5ruQKh6KKwkOx9r
	 6gMZC3d/OOXwUmlu3wtWd1ncCcw4ypswX9Gy434h0ZeXd5V0fnmfvwQJaso5QyZ18q9OM
	 zYFb5DwsrZLyMMi9wYD+zMJJ3LI3hB93ziV2gwfbEtMB6rTYx8UVDxx3FoJGGOAHSi0Zn
	 lVV9StFc0IS6yOURJYtyVYCxYLeIXXd26AsN8iKDKQUtS75LWn68rSCGlH2GAZfLF1drv
	 Q93DEXtHb+IrpAvgP9dddYzgugfSc2m56cAbxJbQ+s4wIaexiaKjMcNCsrhLitvtLLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cf4VhQKe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06252606A681
	for <linux-cifs@vger.kernel.org>; Wed, 23 Dec 2026 08:13:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cf4VhQKe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 832B61F000D9;
	Wed, 23 Dec 2026 08:13:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798013590;
	bh=mHasXhGuPQFTg0ebDtTRTyOfTy3rrE0ppGID2wX7ZYA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cf4VhQKer2L8TUCd//fuInOJD6M0k4VInVQ9wlBnfTZRsI3V4LZE80GfMQ2/LdxC1
	 twwhw85GE1KbkhgtUzqeNQ+bn7yueGygp2LsTUxEoK+yZ5mNn9qwiK3EYgdc2pm6yl
	 YxLJd1zu58cZOtEBZ1mLP0lM4qKZqoflO0knjM94fkmTUxu4ahHntK6ycnFMZ3ak6X
	 5xbMq9DSHEA+Sc12wNp1l8+RuKAArDsZwRH7CdS3vIcojwufRzWq6a72r6PXBTWeRb
	 b2gzA2o2opBfnFQQXEGRTkp1JtBIClKCG5SBQU5YNLW68UpF41zqP0T1d962VcXYxa
	 3dK3ouzGw1/IQ==
Message-ID: <sashiko-outbox-285777@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/2] ksmbd: keep the file position when clearing
 sparse
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yonghun Shin" <choam2426@78researchlab.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261223080136.18925-2-choam2426@78researchlab.com>
References: <20261223080136.18925-1-choam2426@78researchlab.com>
 <20261223080136.18925-2-choam2426@78researchlab.com>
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
Date: Wed, 23 Dec 2026 08:13:10 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ksmbd: unlocked f_pos save/restore in ksmbd_vfs_zero_holes()
  races and leaks
--

commit fb12fa84155b63d86c19ac25e2b652b85fc9cab6
Author: Yonghun Shin <choam2426@78researchlab.com>

ksmbd: keep the file position when clearing sparse

This commit saves and restores f->f_pos around the vfs_llseek() hole
lookups in ksmbd_vfs_zero_holes() so clearing the sparse attribute does
not leave CurrentByteOffset pointing at the file size or a hole offset.

> diff --git a/fs/smb/server/vfs.c b/fs/smb/server/vfs.c
> index 47681d3f3be2c..36363aa3dbb00 100644
> --- a/fs/smb/server/vfs.c
> +++ b/fs/smb/server/vfs.c
> @@ -1125,7 +1125,7 @@ int ksmbd_vfs_zero_holes(struct ksmbd_file *fp)
>  {
>  	struct file *f =3D fp->filp;
>  	const struct cred *saved_cred;
> -	loff_t size, pos =3D 0;
> +	loff_t size, pos =3D 0, saved_pos;
>  	char *zero_buf;
>  	int err;
> =20
> @@ -1137,6 +1137,9 @@ int ksmbd_vfs_zero_holes(struct ksmbd_file *fp)
>  	if (!size)
>  		return 0;
> =20
> +	/* f_pos is the CurrentByteOffset that clients query and set. */
> +	saved_pos =3D f->f_pos;
> +
>  	/*
>  	 * FALLOC_FL_ZERO_RANGE may leave unwritten extents, which SEEK_DATA
>  	 * reports as holes. Write zeroes into each hole so that clearing the
> @@ -1190,6 +1193,7 @@ int ksmbd_vfs_zero_holes(struct ksmbd_file *fp)
>  	err =3D file_write_and_wait(f);
>  out:
>  	revert_creds(saved_cred);
> +	f->f_pos =3D saved_pos;
>  	kvfree(zero_buf);
>  	return err;
>  }

[Severity: Medium]
Can saving and restoring f->f_pos unlocked in ksmbd_vfs_zero_holes() still
leak hole offsets and clobber concurrent position updates?

queue_ksmbd_work() dispatches SMB2 requests concurrently onto ksmbd_wq,
so parallel operations on one handle share fp->filp->f_pos.  vfs_llseek()
updates f->f_pos via vfs_setpos() without f->f_pos_lock, exposing
intermediate hole and data offsets while ksmbd_vfs_zero_holes() runs:

CPU0                              CPU1
ksmbd_vfs_zero_holes()
  saved_pos =3D f->f_pos
  vfs_llseek(f, pos, SEEK_HOLE)
    f->f_pos =3D hole
                                  get_file_position_info()
                                    read fp->filp->f_pos  <-- leaks hole
  ...
  f->f_pos =3D saved_pos

Because get_file_position_info() reads f->f_pos without checking
FILE_READ_DATA_LE, a FILE_WRITE_ATTRIBUTES-only handle can still observe
hole offsets that fsctl_query_allocated_ranges() refuses.

Two overlapping FSCTL_SET_SPARSE(0) calls on the same handle can also
interleave so the second snapshots the first's SEEK_HOLE offset and
restores it last, permanently leaving that hole offset in f->f_pos.

Restoring saved_pos unconditionally at out: after hole zero-filling and
file_write_and_wait() is also a regression that silently overwrites
completed concurrent CurrentByteOffset updates from ksmbd_vfs_read(),
ksmbd_vfs_write(), and set_file_position_info().

In addition, plain unlocked 64-bit reads and writes on shared f->f_pos
race with vfs_setpos() and other handlers, causing KCSAN data races and
torn 64-bit values on 32-bit architectures.

Storing SMB CurrentByteOffset in a dedicated synchronized field on
struct ksmbd_file (similar to fp->stream.pos) while serializing
vfs_llseek() with f->f_pos_lock would avoid exposing seek offsets and
prevent clobbering concurrent updates.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223080136.1892=
5-1-choam2426@78researchlab.com?part=3D1
