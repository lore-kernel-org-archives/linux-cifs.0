Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796760956;
	b=BVUSpjBPUThdGLU83l5kTSkzN8l3Dm2jt52G4NBmlp2iCYf/mdONQslEfg/zc9ERlNE8
	 LSqRrxOmc3pj/DIoQ8mabl6ZDpghjEbTtqmhUUUrcWzkmsDBSyKgi2laKmPtyLn0kfhS0
	 7BS7ixPBnacEOkNQYBAfeMYXqqGo5simbXsFf5Y5Fx9qQfnW+rXlMvRZkWnqzfkAvzogK
	 VO4cAIMwPXDZcFjvtS2jE+94ARTjpmvVsmpgiQwwbmeuLFhqez2OwHprAPfgFo+3cRIJ/
	 dTnIJt619wvYWPyGYXEnp7IrvvYwu0i3tnFUz9cD22jrUa7ttRpU5VGcw/GXDf0AU+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796760956;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=50/Ou0aKoId9j7jTjMUyiVVKmuX6W8SFOn0z/klzucw=;
	b=yr43fX7HsxGlHg+cvRP5g89Sf+dzjuV69CddJZcCilliCuuDAZqYPfvHnpm8oyPQmrhi
	 l9Hb/f6c0qgVdzDhjAWZ9Ce0VIU2rVTrXYPJ6fvO/CeR1cLUO9gFkyawpA2MO0Tl4GTxU
	 h71A3Pzh9kcBdoi8YxaGheTUsZrvQUpXgYGVc0v0LB/PPDzia5B3G1aokpk/HC/nTLUgj
	 rZn8CmLs+Q4Q3jUtgLokakwsO5aOQ7g/Gm4WIWR/xQ4ysH7peWQFcS6UN35aVPc5dN29S
	 nvPipUBnBEr7Sl7XT01GlGF6OOvQqqyA1tZswLVtUWI1XY2v81g/HLqPo/lshwIuwzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b3AmG9AJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B580606A31D;
	Tue,  8 Dec 2026 20:15:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b3AmG9AJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B54201F00A04;
	Tue,  8 Dec 2026 20:15:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796760956;
	bh=50/Ou0aKoId9j7jTjMUyiVVKmuX6W8SFOn0z/klzucw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=b3AmG9AJcuTR079TlOWD7je6YaRhLtZUpadnsor46FsZNvvn7Ny9QdugisGpt2pUK
	 fl59pps4TqFd7EM4hR2N4F3eu29ezwESkwo9S7s+u/7xxq6rEvr/6YY6jJZ2t72zks
	 zU6Qgu1/0bQOhzMJwVvxq0QuV+60PSG9ldd6ZZUesmnGO8ShKA9QNCzZ75ZwROHA9A
	 rPn9nHopr4m5cJDSzgzCOSEBJgQs4e7dxEtvOwNsnFeIgDKVMFfeR0rYAB8kZ4mpm+
	 vFJ6hB0s6Fyr6M6YFR/dKWYTZiZzgNhdCKB1DWXyqnauc6g36DHo0Qs8768RK7pNs0
	 AuwszypBme69Q==
Message-ID: <sashiko-outbox-257398@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 12/12] docs: add fileattr API documentation
Reply-To: sashiko-reviews@lists.linux.dev
To: koraynilay <koray.fra@gmail.com>
Cc: ntfs@lists.linux.dev, linux-cifs@vger.kernel.org, dsterba@suse.cz, "Chuck
 Lever" <cel@kernel.org>, "Jeff Layton" <jlayton@kernel.org>, "Anna
 Schumaker" <anna@kernel.org>
In-Reply-To: <20261208174557.468649-13-koray.fra@gmail.com>
References: <20261208174557.468649-1-koray.fra@gmail.com>
 <20261208174557.468649-13-koray.fra@gmail.com>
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
Date: Tue, 08 Dec 2026 20:15:55 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] fs: file_attr_to_fileattr() fails to reject upper 32 bits in
  fa_xflags_rw_mask
--

commit 61a9cbd69bafdfd2611696a43323931749b5aa6c
Author: koraynilay <koray.fra@gmail.com>

docs: add fileattr API documentation

This commit adds Documentation/filesystems/fileattr.rst describing the
fileattr API and updates Documentation/filesystems/index.rst and
Documentation/filesystems/vfs.rst to reference it.

> diff --git a/Documentation/filesystems/fileattr.rst b/Documentation/files=
ystems/fileattr.rst
> new file mode 100644
> index 0000000000000..44f1a73ff45e1
> --- /dev/null
> +++ b/Documentation/filesystems/fileattr.rst

[ ... ]

> +Error Codes
> +=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> +
> +``-EINVAL``
> +    Invalid structure size, ``AT_FILEATTR_MASKS`` passed with non-mask s=
truct,
> +    ``AT_FILEATTR_MASKS`` passed to file_setattr() with ``fa_xflags_rw_m=
ask =3D 0``,
> +    non-zero masks passed to file_setattr() without ``AT_FILEATTR_MASKS`=
`,
> +    unknown flags in ``at_flags``, unknown bits in ``fa_xflags`` or
> +    ``fa_xflags_rw_mask``, invalid inode type for the specified xflags,

[Severity: Medium]
Does file_attr_to_fileattr() actually reject unknown bits in the upper 32
bits of fa_xflags_rw_mask?

In commit "fs: add UAPI implementation of xflags masks to fileattr API",
FSX_FILEATTR_MASK has 32-bit unsigned int type (via FS_XFLAG_HASATTR =3D
0x80000000), so ~FSX_FILEATTR_MASK is evaluated in 32 bits and
zero-extended to u64:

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

Bits 32..63 of ~FSX_FILEATTR_MASK are all zero, so unknown upper bits in
fa_xflags_rw_mask pass the check and are silently truncated when assigned
to u32 fa->fsx_xflags_rw_mask, breaking forward compatibility for future
64-bit xflags.

Passing only an upper bit such as 1ULL << 32 also bypasses !rw_user_mask
and sends a zero fsx_xflags_rw_mask into vfs_fileattr_set() instead of
returning -EINVAL.  Checking rw_user_mask & ~mask using the u64 mask
variable already initialized above would validate all 64 bits.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208174557.4686=
49-1-koray.fra@gmail.com?part=3D12
