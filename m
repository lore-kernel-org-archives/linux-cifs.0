Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796755539;
	b=MQ06CSiHez7R81m1Xhtf/gLxqft5b31zbrSSAXYzcLkMsYLxgOz6Dy2fd7+a1h7dO6v6
	 ehoyqApdgPgcPx19okhUw+t4u3rHv2NLVkVx5dADQc4IQrZZlaSHoh1K+U7P770Rt/BhF
	 dek1j3Em1Y704HlKh980rZ+24zYB20CUSa+Mt9F/VrqQlOnf6hmrGkCrm1oW+iCI5bqtZ
	 whDtyy/88wvoe47s0kXQNdvMi7eFyr0HCdzpqFdXJ5tvEZ79NGV7hgttrt5X98xR0K1q0
	 0ara5l+TlOW+ravXNsuelVH+gOQ9CyXoh2Nf6rupsfgx4nIJeC1aV0Tf1Mb4YoO5qWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796755539;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=INK19baOPGlax64Xnncec9ADUFEg/ry580UK8KhhhYs=;
	b=frXfdtIKF/Y3qG67jI4HZe3VMT6K3ba0D7RtgiFFqlv7lztlz4neOD80CjnKmPMG0MWo
	 +DeGxm5D1j00jnC0Giu60p9W8fYUVC99p7Dv+wt62qA3sNwEc2C6bQXtb2LxoyQJ89Jx5
	 pu/chsJw6Omaz9c36HnfV+iyIy5c1DCRHkA5Pb6cjhZfalUz/gYQze4uDk+prRRegcozy
	 6zMExCxxoY9AqNbKdwRA5ASBNRbXEvzAhNUzWulDyEWKxSpkyFw3hatalHFVOYbJaQLGA
	 /TPTPYD+BvcTW/sZw6DZ18uoYOKqgW0J2wgWmpNlgkpcZcG1vMDzrVknh2Q9tuYPS5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Zo5H/miQ";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBB34606A31D;
	Tue,  8 Dec 2026 18:45:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zo5H/miQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6230C1F0092B;
	Tue,  8 Dec 2026 18:45:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796755539;
	bh=INK19baOPGlax64Xnncec9ADUFEg/ry580UK8KhhhYs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Zo5H/miQ3BepM7Ie2nEfMqV5ytiAau7BqYi9QkJUQLq1YGEl8MvYeMajQjOPrq3a/
	 vIDqjJeuq5Jae2OHqLj4le43TCzkMB0uQh5BLchQW/EXA2zZkdqMQyawoU3rJ/FtG0
	 e2TvOVFbYZ1OCRaalGYjc2XNDrPLzZ3LBN7vkZl+rYSiOS9vhOeOcnFgoCKuiXB46S
	 hS299Q2mXcEJBmg4Xj9GF8qkIahEe2DSCUOp+zkRep2PN5vReSVmEwL3bIKxAMfgRL
	 IpmeyxHue3Qpw2Fos1uJ5DQRFplkMPo43yoZHQF1bvIjLZ1U/DaW9QCeOo8tNVqJjk
	 7TcPMJo270NLA==
Message-ID: <sashiko-outbox-257269@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 06/12] fs: add UAPI implementation of xflags masks to
 fileattr API
Reply-To: sashiko-reviews@lists.linux.dev
To: koraynilay <koray.fra@gmail.com>
Cc: ntfs@lists.linux.dev, linux-cifs@vger.kernel.org, dsterba@suse.cz, "Chuck
 Lever" <cel@kernel.org>, "Jeff Layton" <jlayton@kernel.org>, "Anna
 Schumaker" <anna@kernel.org>
In-Reply-To: <20261208174557.468649-7-koray.fra@gmail.com>
References: <20261208174557.468649-1-koray.fra@gmail.com>
 <20261208174557.468649-7-koray.fra@gmail.com>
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
Date: Tue, 08 Dec 2026 18:45:38 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] fs: deleting FILE_ATTR_SIZE_VER0 and FILE_ATTR_SIZE_LATEST
  breaks UAPI
- [Medium] fs: file_attr_to_fileattr() fails to reject upper 32 bits of
  fa_xflags_rw_mask
--

commit 3258caec1942de1bc6139d9c21662192e0edf41e
Author: koraynilay <koray.fra@gmail.com>

fs: add UAPI implementation of xflags masks to fileattr API

This commit extends struct file_attr with fa_xflags_rw_mask and
fa_xflags_ro_mask, adds the AT_FILEATTR_MASKS flag for file_getattr() and
file_setattr(), and moves the FILE_ATTR_SIZE_* macros into
include/linux/fileattr.h.

> diff --git a/fs/file_attr.c b/fs/file_attr.c
> index c6eab118db4ec..68416bb900d51 100644
> --- a/fs/file_attr.c
> +++ b/fs/file_attr.c

[ ... ]

> @@ -167,15 +170,49 @@ EXPORT_SYMBOL(copy_fsxattr_to_user);
>  static int file_attr_to_fileattr(const struct file_attr *fattr,
>  				 struct file_kattr *fa)
>  {
> -	__u64 mask =3D FSX_FSXATTR_MASK;
> +	bool use_masks =3D fa->use_masks && fa->has_masks;
> +	u64 mask =3D use_masks ? FSX_FILEATTR_MASK : FSX_FSXATTR_MASK;
> +	u64 rw_user_mask =3D fattr->fa_xflags_rw_mask;
> =20
>  	if (fattr->fa_xflags & ~mask)
>  		return -EINVAL;
> =20
> -	fileattr_fill_xflags(fa, fattr->fa_xflags & ~FSX_RDONLY_MASK);
> -	fa->fsx_extsize =3D fattr->fa_extsize;
> -	fa->fsx_projid =3D fattr->fa_projid;
> -	fa->fsx_cowextsize =3D fattr->fa_cowextsize;
> +	if (!use_masks) {
> +		fileattr_fill_xflags(fa, fattr->fa_xflags & ~FSX_RDONLY_MASK);
> +		fa->fsx_extsize =3D fattr->fa_extsize;
> +		fa->fsx_projid =3D fattr->fa_projid;
> +		fa->fsx_cowextsize =3D fattr->fa_cowextsize;
> +		return 0;
> +	}
> +
> +	if (!rw_user_mask || rw_user_mask & ~FSX_FILEATTR_MASK)
> +		return -EINVAL;
> +
> +	/*
> +	 * Pass xflags clamped to the rw_mask, so the rest of the code can
> +	 * assume that if a flag is not in fsx_xflags, it isn't being changed.
> +	 */
> +	fileattr_fill_xflags(fa, fattr->fa_xflags & rw_user_mask);
> +	fa->fsx_xflags_rw_mask =3D rw_user_mask;

[Severity: Medium]
Can unknown flags in the upper 32 bits of fa_xflags_rw_mask bypass this
validation check?

FSX_FILEATTR_MASK inherits the 32-bit unsigned int type of FS_XFLAG_HASATTR
(0x80000000), so ~FSX_FILEATTR_MASK is evaluated as 32-bit unsigned int and
zero-extended to u64, leaving bits 32..63 clear.

A file_setattr() call with AT_FILEATTR_MASKS and a mask such as
(1ULL << 32) | FS_XFLAG_NOATIME therefore succeeds while silently dropping
bit 32 on assignment to u32 fa->fsx_xflags_rw_mask, breaking forward
compatibility for future 64-bit xflags.

Using ~mask (already u64) validates all 64 bits.

[ ... ]

> diff --git a/include/uapi/linux/fs.h b/include/uapi/linux/fs.h
> index a13c7b32a1bd0..d402db1a2254f 100644
> --- a/include/uapi/linux/fs.h
> +++ b/include/uapi/linux/fs.h

[ ... ]

> @@ -238,11 +263,10 @@ struct file_attr {
>  	__u32 fa_nextents;	/* nextents field value (get)   */
>  	__u32 fa_projid;	/* project identifier (get/set) */
>  	__u32 fa_cowextsize;	/* CoW extsize field value (get/set) */
> +	__u64 fa_xflags_rw_mask;/* supported writable xflags (get) / flags to s=
et (set) */
> +	__u64 fa_xflags_ro_mask;/* supported read-only xflags (get) */
>  };
> =20
> -#define FILE_ATTR_SIZE_VER0 24
> -#define FILE_ATTR_SIZE_LATEST FILE_ATTR_SIZE_VER0
> -
>  /*
>   * Flags for the fsx_xflags field
>   */

[Severity: High]
Does removing FILE_ATTR_SIZE_VER0 and FILE_ATTR_SIZE_LATEST from this UAPI
header break compilation of existing userspace callers?

Both macros were published in include/uapi/linux/fs.h by commit be7efb2d20d6
("fs: introduce file_getattr and file_setattr syscalls").  Userspace code
passing either macro as usize to file_getattr() or file_setattr() will fail
to build against updated headers.

Now that sizeof(struct file_attr) grows from 24 to 40 bytes, callers wanting
the VER0 layout also depend on FILE_ATTR_SIZE_VER0 staying in UAPI alongside
a backwards-compatible FILE_ATTR_SIZE_LATEST.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208174557.4686=
49-1-koray.fra@gmail.com?part=3D6
