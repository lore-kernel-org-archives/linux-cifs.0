Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796756596;
	b=wGibqZYUeXpXJNd4tcuaOqQ6b/VbZZ52oGoXMiBILkhbUdhs0b6Qk9Pi1Ob9z67/giTD
	 9YpPTyRQiENMwwehH80EPseADnMzZ+uVAi3oOr6OyoieD+x0zBhqWvqhyhrZ5Iyl419fG
	 6mdjvtFnHhSfTQHFjCralqpoo26ELowNSbbJYKoJO9bINayY1t4wjtBh4+DvBm99eqnCj
	 ZQj0WcW+mZdA5InQRaf3HHXRzGO6xWEVSmodzDAxxEnSCw+1GRDTiI0EkYUY5diE5ZSsA
	 c+nMtIQweWiBwXZzFBn/Cj/0PptDYL960zY0u/7RLiQiEpm9mLHcRaPEb3r2UzPU9sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796756596;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=a8oW4Qt89KyrvxMv8j2zDqyRby4X2thQQNOIoW/J+kw=;
	b=vqgJHJapDXd5rVFPi9fx8bdAjO1SbdWC7tq62rdNZPsgbXi3oj8yonuov6su/Owe1u/5
	 eWXr5C3mwcAGcBy3rhD0ljETypFjKGz3oabXopPtTlzSSu9L/+OOgJ6wL/XCLe95phADX
	 2bfjKfo0IZQOmPHHBfYlD7j+GDpcdfof711QeMCtm3Mi5g2nqELFur/u4l4/uWs0REF7X
	 90k8GLCTkBgajZmHgaNPh/wUP8t/sFDQ2pAUkhkSgJQ5wRBkaEJJKeccyMfgHuYhp+30W
	 vz2Nzy/oy3cmU8z9pLKc6LLNcycXqmx3Qw4tBIxMVfwO1U0sSDBFCyqWjaejJeV6g2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ITZc1rVH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9ED1F606A33E;
	Tue,  8 Dec 2026 19:03:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ITZc1rVH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F17B91F0092B;
	Tue,  8 Dec 2026 19:03:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796756596;
	bh=a8oW4Qt89KyrvxMv8j2zDqyRby4X2thQQNOIoW/J+kw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ITZc1rVHmm5TZKOESIKq0A6uxvKcyQ8j5aHWsMqDKU8ojUUAQHsz6PJPJCr5PDGsu
	 myEK7YBH9sXJRmwkRXgvtYKdbYw7dnRsHWTgi+b2EPe1eIj6Zm3MkL5IZbmLCA5FHF
	 hlPTSgmDYjlwdMOKs/wOtaCWkYJdfqKQoUC3u4a4DMEiJ/53VHilkZwiQyXrR/gMxp
	 xqNq4jxFkHeOEvCw7PupupDlRd4GEiL5ZFxpElKHtsaT+7BDiY3pDiWPVu4bgxfpfn
	 pxkDp1vsak5zqsfEOV0vRQiycgU94lwNzW2PCb/TH7o2pADQ0Gt6pUAfM2daGFbo3B
	 lNIGQFEPzOPrQ==
Message-ID: <sashiko-outbox-257297@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 07/12] fs: add missing FS_XFLAG_PROJID xflag
Reply-To: sashiko-reviews@lists.linux.dev
To: koraynilay <koray.fra@gmail.com>
Cc: ntfs@lists.linux.dev, linux-cifs@vger.kernel.org, dsterba@suse.cz, "Chuck
 Lever" <cel@kernel.org>, "Jeff Layton" <jlayton@kernel.org>, "Anna
 Schumaker" <anna@kernel.org>
In-Reply-To: <20261208174557.468649-8-koray.fra@gmail.com>
References: <20261208174557.468649-1-koray.fra@gmail.com>
 <20261208174557.468649-8-koray.fra@gmail.com>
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
Date: Tue, 08 Dec 2026 19:03:15 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] fs: ~FSX_FILEATTR_MASK misses upper rw_mask bits in
  file_attr_to_fileattr()
--

commit 673d7e630bca767c049a371853d723dbe5f9b189
Author: koraynilay <koray.fra@gmail.com>

fs: add missing FS_XFLAG_PROJID xflag

This commit adds FS_XFLAG_PROJID to the UAPI header and wires it into
FSX_FILEATTR_MASK, FSX_FSXATTR_SET_MASK, and the fileattr conversion
helpers so file_getattr() and file_setattr() with AT_FILEATTR_MASKS can
handle project IDs via masks.

> diff --git a/include/linux/fileattr.h b/include/linux/fileattr.h
> index 164d8273d5a50..8dcabbb294fa9 100644
> --- a/include/linux/fileattr.h
> +++ b/include/linux/fileattr.h
> @@ -52,13 +52,19 @@

[ ... ]

>  /* All xflags supported by VER1+ file_[gs]etattr() with AT_FILEATTR_MASK=
S */
>  #define FSX_FILEATTR_MASK \
> -	(FSX_FSXATTR_MASK)
> +	(FSX_FSXATTR_MASK | FS_XFLAG_PROJID)

[Severity: Medium]
Does ~FSX_FILEATTR_MASK leave the upper 32 bits of fa_xflags_rw_mask
unvalidated in file_attr_to_fileattr()?

FSX_FILEATTR_MASK evaluates to a 32-bit unsigned int (inherited from
FS_XFLAG_HASATTR, 0x80000000).  In file_attr_to_fileattr(), negating it
before promotion to u64 zero-extends the mask, leaving bits 32..63 clear:

fs/file_attr.c:file_attr_to_fileattr() {
	...
	u64 mask =3D use_masks ? FSX_FILEATTR_MASK : FSX_FSXATTR_MASK;
	u64 rw_user_mask =3D fattr->fa_xflags_rw_mask;
	...
	if (!rw_user_mask || rw_user_mask & ~FSX_FILEATTR_MASK)
		return -EINVAL;
	...
	fa->fsx_xflags_rw_mask =3D rw_user_mask;
	...
}

A file_setattr() call with AT_FILEATTR_MASKS passing an unknown bit in
bits 32..63 alongside a valid lower flag (such as (1ULL << 32) |
FS_XFLAG_PROJID) bypasses the check and is silently truncated to u32
instead of returning -EINVAL.

This breaks forward compatibility for future 64-bit xflags.  Checking
rw_user_mask & ~mask (as already done for fattr->fa_xflags) or widening
FSX_FILEATTR_MASK to u64 would validate all 64 bits.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208174557.4686=
49-1-koray.fra@gmail.com?part=3D7
