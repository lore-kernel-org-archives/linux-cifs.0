Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796829017;
	b=VOGtFKMohrF8zEtlAIr+kk0tNGcMndUkzTGz6Wi6/dPjtt/K3XHb/zpaRWVfC39Ml2r1
	 My8N4YIiYqzD/9K5qxlQNIe0lA3n2zy2Ut1V4CrePWcqm0CGyhCDUPz8i/4NWXaBf2PFH
	 9DviZxDD/oZ9ZEFBk8kO/Jjpn0T2hiMk4pYXCf4ilVpFv+wzp3dTRHC5MFIH4pkicMbYs
	 ecRPsDrN+TYxYBgrhZBmNx5EiJ5oKqVE3DnbMRbXhflEIPPxx0zJTAdCIjHeM14Jbimnh
	 RLr2TLWqQBRir/MHSKIb3OLfsyFBGyc2z8wdo27dciCvSj4KmfvBZevw0XGWUld4TjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796829017;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=gIOXC0e21c48cQDFnIPidnJKM3ZLwKwoSM4cuX2iCPg=;
	b=k7wxX4IX5cPQ/X4X4nI3B7lh6o2xACqQZH3HUbQ606J36okmpPXPfScR8ZmaEBcpYTZr
	 a+tNdwvfPdCVDkniZpsasKfXg8vh5/Z0IFT14/SheqgHS9iqFvEsk8RFYKu48f0A1R2EY
	 dEoQnVLp1JeM21nTpQ5Qu8pL8HLbanBMe+ZdfDrt1XH/fo2E0hjYUqNeHvhdyQVltXnvp
	 I8dlJhdfYgplb0ijMSkdw+T+ADMtl5+6o5CWD5z7F9HJ9tFa5sOMSa7jsFUrUkzEYtEim
	 rVr79tLUkFTWjpjKuNLq+6Z648kHMJOjeyXYU9xttg6XBupkrCZsvFuP0tFUJr5TvfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A9ZLSPTh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64BDE606A31D;
	Wed,  9 Dec 2026 15:10:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A9ZLSPTh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C72F11F00936;
	Wed,  9 Dec 2026 15:10:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796829017;
	bh=gIOXC0e21c48cQDFnIPidnJKM3ZLwKwoSM4cuX2iCPg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=A9ZLSPThsNm+lgGo30Ggbk5M0fP7qanlmV3O91qYeE5ljsrf5tBsWfrAA1Vp0yrMM
	 Sgq4PED1m3V4TIc0DugGU8HC7Ebjpjiya8y4r2iFWOdaZ11aY9kyaYK86VM30GooA4
	 3anpA2SEKU9TlBO034zKHkRQTR3TjkeLwK9x94oFhG1iaZRiOxck4eo0aTmPV1uTYg
	 BxzjEZHaQPA7oPeYmhTajLgV9useFdaRI9mT1Wz+pX6dXyg50+zx3QwgCnmVrzdG7g
	 s68f9bYNLza78rFQIFNJf5m+6K26orQRdvbXwFHp9AlIl/VzEkp7Mdm4RF9y8zdHdg
	 Qnn633yy3Yfig==
Message-ID: <sashiko-outbox-259001@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 06/12] fs: add UAPI implementation of xflags masks to
 fileattr API
Reply-To: sashiko-reviews@lists.linux.dev
To: koraynilay <koray.fra@gmail.com>
Cc: ntfs@lists.linux.dev, linux-cifs@vger.kernel.org, dsterba@suse.cz, "Chuck
 Lever" <cel@kernel.org>, "Jeff Layton" <jlayton@kernel.org>, "Anna
 Schumaker" <anna@kernel.org>
In-Reply-To: <20261209143951.211723-7-koray.fra@gmail.com>
References: <20261209143951.211723-1-koray.fra@gmail.com>
 <20261209143951.211723-7-koray.fra@gmail.com>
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
Date: Wed, 09 Dec 2026 15:10:16 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] fs: deleting FILE_ATTR_SIZE_VER0 and FILE_ATTR_SIZE_LATEST
  breaks UAPI
--

commit 644c04c394630e4299f36080aeda35e15fec5e6e
Author: koraynilay <koray.fra@gmail.com>

fs: add UAPI implementation of xflags masks to fileattr API

This commit adds fa_xflags_rw_mask and fa_xflags_ro_mask to struct file_attr
with the AT_FILEATTR_MASKS flag for file_getattr() and file_setattr().  It
also moves the FILE_ATTR_SIZE_* macros from include/uapi/linux/fs.h to
include/linux/fileattr.h and bumps FILE_ATTR_SIZE_LATEST.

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
Does removing FILE_ATTR_SIZE_VER0 and FILE_ATTR_SIZE_LATEST from
include/uapi/linux/fs.h break userspace compilation?

Commit be7efb2d20d6 ("fs: introduce file_getattr and file_setattr syscalls")
exported both macros in include/uapi/linux/fs.h in released kernels.  Moving
them to kernel-internal include/linux/fileattr.h breaks builds of userspace
code that passes them as usize to file_getattr() or file_setattr().

Because struct file_attr grows from 24 to 40 bytes here, callers targeting
VER0 also need FILE_ATTR_SIZE_VER0 rather than sizeof(struct file_attr).
Other extensible UAPI structs keep their published *_SIZE_VER* macros in
include/uapi/linux/, such as LBMD_SIZE_VER0 in include/uapi/linux/fs.h.

FILE_ATTR_SIZE_VER0 and a backwards-compatible FILE_ATTR_SIZE_LATEST should
remain in include/uapi/linux/fs.h.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209143951.2117=
23-1-koray.fra@gmail.com?part=3D6
