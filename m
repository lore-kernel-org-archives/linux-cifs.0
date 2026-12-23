Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797988827;
	b=oC1YNT0DufupQNtHNETRCSugWRW8kH84FsKpLEZWIxDa34gVzCobn3aGgGAGLkqElqjX
	 VUgRBXlzYRSK90YOt91pryI3uJwJAcLiSGFPK4mifOJkzS4SJzOEaEPJbPmq0iUoHtdn6
	 +y03oU254DbLWgNNaPBpPP2gLgtnicXQQuvvJ0VgBJXtv0/dY6jwYapVnWArPzvhVn91n
	 Ywzm+R83ttqbmui1a15UtF2C9h2vyVTHP9+NYTIrbnU2492VY+WIq7LHkovbEkuSayDCt
	 s11YZJE/A2mKpcjZysslioIOSnUVhm2bI9vlu6SzVzRdq56M6F9MDofqlrX6itZ8byg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797988827;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=iUtTlIOu/jlDtC0nEJkomOI/GGyqfik+GokXwWuYlzk=;
	b=JWYYIPP6TmRtujfCQzhD2dUOqZA/+L3rpeo0m4Gzn9T+FhJ1xx/UHwDwtUe6yIEwhI58
	 2vM6nIxwPFrhV/SfPKnB5PvHIeLylmbIc6bmmhjOXGOD65s5FSs4RlsVpXcMnC4ZjqFHO
	 RNtT0X1YizWADnAXDp8u839WPlwXAfT15MddcCMnmt9PSQYt4IgUb3nKIZmblNaX3kC37
	 WJxiudVpG+HYgNYTpGl+Rwm4EACJYFK36ezIOXh/Rsy8GbpMc3p+tGUQLs2itIdGDcPyl
	 tPhwJ0sstkoP4TKa0kYSs8jZ9QmDWEURzlZ//9tK5y6XCCvj2sQOOHx4VX0UL24EkrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ItcFcLtd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBECE606A31A
	for <linux-cifs@vger.kernel.org>; Wed, 23 Dec 2026 01:20:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ItcFcLtd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8063D1F000D9;
	Wed, 23 Dec 2026 01:20:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797988827;
	bh=iUtTlIOu/jlDtC0nEJkomOI/GGyqfik+GokXwWuYlzk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ItcFcLtdfdFihuWInImd759/1XWZnKsBrvMLp5HpTXdu1vdY+VhP2KMl/Q8i+t2b5
	 FkSBibjHJat7DcG46vf9gpw1Dygoo4e6NI5f8IK4vnlGFGVheBRN57dD7k5r4iwyC5
	 2izAgWm/R45Zyi/AZ0gafIvYhoMT57CXBQ2JgymS3LsTt6l7qh/FMDBrUzcGIDfBEr
	 +XLL0MOKxlzcvk+8NWZCqBrR39B+sta5c0Sf4gdQ0XotkCLswnBnKWXsp2rXGlhCZR
	 N03GGh5VciR6eEgV6iaHsPkhwIh+pSzZCFlOABpRuOb8v6jpkyilo/tYfRgC2Big3H
	 XefvFncVJ895g==
Message-ID: <sashiko-outbox-285232@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ksmbd: require FILE_WRITE_DATA to fill holes when
 clearing sparse
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yonghun Shin" <choam2426@78researchlab.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261223010436.484-1-choam2426@78researchlab.com>
References: <20261223010436.484-1-choam2426@78researchlab.com>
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
Date: Wed, 23 Dec 2026 01:20:27 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ksmbd: late FILE_WRITE_DATA check in ksmbd_vfs_zero_holes()
  mutates f_pos
--

commit 3c0de63835fefa534acb12a2d30f97e064ff3b19
Author: Yonghun Shin <choam2426@78researchlab.com>

ksmbd: require FILE_WRITE_DATA to fill holes when clearing sparse

This commit checks that a handle has FILE_WRITE_DATA_LE access in
ksmbd_vfs_zero_holes() before writing zeroes into holes when clearing
the sparse attribute, returning -EACCES otherwise.

Link: https://lore.kernel.org/linux-cifs/20261207224833.16631-1-dennylin070=
7@gmail.com/

> diff --git a/fs/smb/server/vfs.c b/fs/smb/server/vfs.c
> index 47681d3f3be2c..e69bb48e79685 100644
> --- a/fs/smb/server/vfs.c
> +++ b/fs/smb/server/vfs.c
> @@ -1171,6 +1171,16 @@ int ksmbd_vfs_zero_holes(struct ksmbd_file *fp)
>  			goto out;
>  		}
> =20
> +		/*
> +		 * Filling a hole writes file data. FSCTL_SET_SPARSE also takes
> +		 * a handle that may only write attributes or append, so check
> +		 * for FILE_WRITE_DATA here as for the other data writes.
> +		 */
> +		if (!(fp->daccess & FILE_WRITE_DATA_LE)) {
> +			err =3D -EACCES;
> +			goto out;
> +		}
> +
>  		pos =3D hole;
>  		while (pos < data) {
>  			ssize_t written;

[Severity: Medium]
Can placing the FILE_WRITE_DATA_LE check after the SEEK_HOLE and SEEK_DATA
calls leave fp->filp->f_pos modified when FSCTL_SET_SPARSE fails with
STATUS_ACCESS_DENIED?

Filesystem llseek handlers such as ext4_llseek() persist SEEK_HOLE and
SEEK_DATA offsets in f->f_pos via vfs_setpos(), and ksmbd_vfs_zero_holes()
never restores f->f_pos.

A client with only FILE_WRITE_ATTRIBUTES_LE can then read the first hole or
data offset through get_file_position_info(), which does not check
FILE_READ_DATA_LE, bypassing the FILE_READ_DATA_LE check in
fsctl_query_allocated_ranges().

Also, kvzalloc(SZ_64K, GFP_KERNEL) runs before checking for holes or
FILE_WRITE_DATA_LE, wasting 64 KiB on unauthorized handles and dense files
and letting -ENOMEM (mapped to STATUS_INVALID_PARAMETER in smb2_ioctl())
mask -EACCES.

Checking FILE_WRITE_DATA_LE after SEEK_DATA and the data <=3D hole check al=
so
lets -EIO mask -EACCES if a concurrent writer fills the hole between the two
seeks.  Saving and restoring f->f_pos, checking FILE_WRITE_DATA_LE right
after SEEK_HOLE, and allocating zero_buf lazily would avoid these issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223010436.484-=
1-choam2426@78researchlab.com?part=3D1
