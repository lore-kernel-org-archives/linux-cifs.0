Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796832017;
	b=tYFT06Ke3qKlII97Pyd/xMI3ypMER66I9ZmLM8fzdMLMi26q9ndN06MoqvfkMUEm48Uv
	 urg/82dDBs2c6NgCUsfD/CzkaczNN+cInaMDpsIlBHUewibluhgF5fGakTbcM00pVWaJZ
	 YcMaB3OmMqU9NZxrfbkuIBxtARgtWxotYkBYCBqrfCtHFcIJDSz56Q2OawwhZgBV5UX2E
	 3FKfoWG9bztmPHow9bE5E0yDSa/L/tcdAd/lIldubaycP9EnRZvLZKC/Mcq7TQT7SsHei
	 ePOT/NGjVPxIA8zaMwetVvZMfbNbzsrMzruJGGhcosyjk5SLwWIZ2yCVhFH+E0ZnPpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796832017;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=XG6iq0T2dC3r0nY7T4MGMSF4pCvo6qpcEJAchDR0eXc=;
	b=12FPd+2dAVL82WjW83/91CjhIn3Q/7JoCTEFXxKdkbb3fCpCeAFutPN+dvjJ9I9E03dO
	 3L4ZoQoCQ0wIIdEJJ1BcfmstdfWETN+sC3lY3jV361Fj1UwPLn75df23hEcnhTioRuZzY
	 QtWO7RfJl0MfvWX51z0ZDsi5rKYyU/tQdNiOKI4uYMKlLZ8JPKlO66ncXlI568XbZu3Q7
	 mvINThnQRNzpdtbFla4q4xNY8I0QuGJ/V50Oh6Om1D4ePNfksD3YTpzViO8fPVHpzFNOz
	 4CK0PwGD2PHRPZh6FIJ76jyilqeEzXt27VVgys9yt8i9lgNzEu6t4bIOR/ek08Ru1lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="SAtx2B/V";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 999DA606A330;
	Wed,  9 Dec 2026 16:00:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SAtx2B/V
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DBD3D1F0092B;
	Wed,  9 Dec 2026 16:00:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796832017;
	bh=XG6iq0T2dC3r0nY7T4MGMSF4pCvo6qpcEJAchDR0eXc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=SAtx2B/VzAudtNlJqPoIaNnXp0wmXzXtMwu+mLjpXfpaHizu9/rlteYDj2r01gwWK
	 +nUMJPbkFWw82EbMxP66TYCIC2ithqOCZzK3eJAQCyfQP1lBmLkCW8Dz28n/oCFm9d
	 GkNud4u2t35iO3h1tn6Q8SJeSF9IKo/ektFBUXNN9LR9qKYnEyNF5AaxyMFPQ0KJMN
	 yMjMgn1IdKRA3X4U+OKWrN6ZNoGoIcz6e5W+LR0gkXx6Cb4ZT3GNdF5zTb0ARNdTOk
	 ydk81cxiPzns0esD3+ZUj/yfxzmIE9kIFFhzy0SPuUG/8kV8/iqabzzFgfPCfcAEVO
	 lGh6PO1AoFzpw==
Message-ID: <sashiko-outbox-259119@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 11/12] ntfs: support the fileattr API masks in
 ntfs_fileattr_get/set()
Reply-To: sashiko-reviews@lists.linux.dev
To: koraynilay <koray.fra@gmail.com>
Cc: ntfs@lists.linux.dev, linux-cifs@vger.kernel.org, dsterba@suse.cz, "Chuck
 Lever" <cel@kernel.org>, "Jeff Layton" <jlayton@kernel.org>, "Anna
 Schumaker" <anna@kernel.org>
In-Reply-To: <20261209143951.211723-12-koray.fra@gmail.com>
References: <20261209143951.211723-1-koray.fra@gmail.com>
 <20261209143951.211723-12-koray.fra@gmail.com>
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
Date: Wed, 09 Dec 2026 16:00:16 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ntfs: FS_IOC_SETFLAGS omitting FS_CASEFOLD_FL fails on nocase
  mounts
- [Low] ntfs: unused NTFS_LINUXFLAGS_MASK macro left in fs/ntfs/ea.h
--

commit 96deb896cf7d4178cd08d48d59db1102cf101412
Author: koraynilay <koray.fra@gmail.com>

ntfs: support the fileattr API masks in ntfs_fileattr_get/set()

This commit adds the fileattr_fsx_masks_ok() helper and converts
ntfs_fileattr_get() and ntfs_fileattr_set() to use the masked fileattr API.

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
Does enabling has_masks here break FS_IOC_SETFLAGS calls that omit
FS_CASEFOLD_FL on nocase mounts?

On a nocase mount, ntfs_fileattr_get() sets FS_XFLAG_CASEFOLD (mapped to
FS_CASEFOLD_FL in old_ma->flags), while fsx_xflags_rw_mask excludes it.
With has_masks set, vfs_fileattr_set() routes FS_IOC_SETFLAGS through
fileattr_set_to_masks():

fs/file_attr.c:fileattr_set_to_masks() {
	...
		changed =3D fa->flags ^ old_ma->flags;
		if (changed & ~xflags_to_flags(old_ma->fsx_xflags_rw_mask))
			return -EOPNOTSUPP;
	...
}

Previously, ntfs_fileattr_set() accepted omitting FS_CASEFOLD_FL as a no-op
for mount-wide case folding.  Now a direct FS_IOC_SETFLAGS ioctl without a
prior FS_IOC_GETFLAGS read-modify-write fails with -EOPNOTSUPP, and this
UAPI behavioral change is not mentioned in the commit message.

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
This removes the only remaining user of NTFS_LINUXFLAGS_MASK.  Should the
unused macro definition in fs/ntfs/ea.h be removed as well?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209143951.2117=
23-1-koray.fra@gmail.com?part=3D11
