Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796760384;
	b=rg3SOZjmNpjqfqAaObxtOcuiS3NgdbC9uGau2Z68Y3HWTev9NiZTK1w7CiC+EARiXAm2
	 vylfASbK6gUVIoFmNjxfvaZhkw8MrFuRpjgc5cb8O8OHqH6AOHkYRVBJgdSYEFxoxqISE
	 +6X6ruMQMDDQ3tzyTw7Cl023U58n2mWGZfe6lJaHD4/j3KK7uicokwaLXjABFoJIGDYXB
	 8lFkltCQaF2qetTFAv5LzGimha3Gync/qcNnNFCAYXVgX7nT0JQIweabA2VzD+cdOJwVM
	 /+izZh/76VoLrOf9m+c2H6lNnwacxVW187KOGyra1ST6fAFYUCqbRbaF7H6HjGKHIzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796760384;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=kAB6ZuZRp5g/4OVDnRQ/KipsjKKHdOWyDcbzsQTWM60=;
	b=NgmIffD7lV7yYdoLUbA4KKP3DClgo4zBY+l3sjLl0tBokNen7iSKWnwDLao+3768XfG3
	 YsXgL/pOEw9gd7Dm3YX6iHD3ND68x07NTnsqCEYmky396ArVRI/pHVe+vvl02d4nqMj3B
	 nD6+4warCv1xNVE7WHMS0nOOth/+nhAHDqlxm+Ydg0z10jFDf+O4WgGJ83KZVQaQ/5seB
	 VF7qOH1Ejsx4teF73rhzyhepmEKx9l6mXyTzPCL5DaM477VpMSUeesdVo5qg/AR61FAVZ
	 mGgV3TGW7MuZWTUfx5+4yRVc/hJD2stlVdUlWVf2B3RTdGvIB6CgKU45azpuji0ks6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="S1UHv/9J";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 828BD606A31D;
	Tue,  8 Dec 2026 20:06:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S1UHv/9J
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0210F1F00936;
	Tue,  8 Dec 2026 20:06:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796760384;
	bh=kAB6ZuZRp5g/4OVDnRQ/KipsjKKHdOWyDcbzsQTWM60=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=S1UHv/9Jf3KCZEyThh5+e+oQJELgeEzMX24OMrCojuXoBYLv9i/pSNEnJXgUEFVVw
	 q24ASCp3tqSESN9YBUcm+NK9bj8UXqE8n8dKj25/42rAd4CQcKu0mDcQbQJanG3TUF
	 qB2etyKKzqFSYbeJB4a4Z5OXSsIXE/AkAraVaKLLTE/con81MSVdSqqDoGfuAMYiGz
	 XgdnFjQ0b+4rcYc2PmT/a/dHIfP4+Uz7Bg7wwNvlblIWR6mlEJ4W3XR9jtzwBznc8J
	 QkBZtS+Gf8uqiTtj90FUWpYnQZntDmIACpmZIWjzXrf6K1N2lCytT6CS4Yxjwhxtyo
	 hxr4VekiziaFw==
Message-ID: <sashiko-outbox-257382@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 11/12] ntfs: support the fileattr API masks in
 ntfs_fileattr_get/set()
Reply-To: sashiko-reviews@lists.linux.dev
To: koraynilay <koray.fra@gmail.com>
Cc: ntfs@lists.linux.dev, linux-cifs@vger.kernel.org, dsterba@suse.cz, "Chuck
 Lever" <cel@kernel.org>, "Jeff Layton" <jlayton@kernel.org>, "Anna
 Schumaker" <anna@kernel.org>
In-Reply-To: <20261208174557.468649-12-koray.fra@gmail.com>
References: <20261208174557.468649-1-koray.fra@gmail.com>
 <20261208174557.468649-12-koray.fra@gmail.com>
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
Date: Tue, 08 Dec 2026 20:06:23 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ntfs: FS_IOC_SETFLAGS omitting FS_CASEFOLD_FL fails on nocase
  mounts
- [Low] ntfs: unused NTFS_LINUXFLAGS_MASK macro left in fs/ntfs/ea.h
--

commit 12afa82e037195fe0442eabe53209aa3a1130a5b
Author: koraynilay <koray.fra@gmail.com>

ntfs: support the fileattr API masks in ntfs_fileattr_get/set()

This commit adds fileattr mask support to ntfs_fileattr_get() and
ntfs_fileattr_set() and introduces the fileattr_fsx_masks_ok() helper.

> diff --git a/fs/ntfs/file.c b/fs/ntfs/file.c
> index 68e66e7912ca3..f20fa46c0d61c 100644
> --- a/fs/ntfs/file.c
> +++ b/fs/ntfs/file.c
> @@ -185,6 +185,9 @@ int ntfs_fileattr_get(struct dentry *dentry, struct f=
ile_kattr *fa)
>  		xflags |=3D FS_XFLAG_CASEFOLD;
> =20
>  	fileattr_fill_xflags(fa, xflags);
> +	fa->fsx_xflags_ro_mask =3D NTFS_RO_XFLAGS;
> +	fa->fsx_xflags_rw_mask =3D NTFS_RW_XFLAGS;
> +	fa->has_masks =3D true;
>  	return 0;
>  }

[Severity: Medium]
Does setting has_masks here break FS_IOC_SETFLAGS calls that omit
FS_CASEFOLD_FL on nocase mounts?

On a nocase mount, ntfs_fileattr_get() reports FS_XFLAG_CASEFOLD, which
sets FS_CASEFOLD_FL in old_ma->flags, while fsx_xflags_rw_mask excludes
FS_XFLAG_CASEFOLD.  With has_masks set, vfs_fileattr_set() routes
FS_IOC_SETFLAGS through fileattr_set_to_masks():

fs/file_attr.c:fileattr_set_to_masks() {
	...
	changed =3D fa->flags ^ old_ma->flags;
	if (changed & ~xflags_to_flags(old_ma->fsx_xflags_rw_mask))
		return -EOPNOTSUPP;
	...
}

Previously, ntfs_fileattr_set() only checked FS_XFLAG_COMPR and
FS_XFLAG_ENCRYPT for equality and accepted omitting FS_CASEFOLD_FL as a
no-op.  Calls such as chattr =3Di now fail with -EOPNOTSUPP, and this UAPI
behavior change is not mentioned in the commit message.

> @@ -212,65 +215,67 @@ int ntfs_fileattr_set(const struct mnt_idmap *idmap=
, struct dentry *dentry,
>  {
>  	struct inode *vi =3D d_inode(dentry);
>  	struct ntfs_inode *ni =3D NTFS_I(vi);
> -	u32 allowed =3D NTFS_RW_XFLAGS;
> -	u32 readonly =3D 0;
> -	u32 linuxflags =3D ni->linuxflags & ~NTFS_LINUXFLAGS_MASK;
> -	unsigned int new_fl =3D 0;
> -	bool forced_immutable;
> +	u32 linuxflags =3D ni->linuxflags;

[Severity: Low]
Can NTFS_LINUXFLAGS_MASK in fs/ntfs/ea.h be removed as well?  This was
its only remaining user in the tree.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208174557.4686=
49-1-koray.fra@gmail.com?part=3D11
