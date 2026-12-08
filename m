Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796757654;
	b=mUpu5/H0Bz97zw1C4XCWomdjUgIUlcrr+CD8jKjVSON9F03pRBVnrl+P9fqoydIcR+cY
	 1yLPMHD0EbxGS24HcbXAs+Cgq+fakL08Nbew/EXyj/HNPdLGunRObOXlzP0vbPUi5gAPF
	 QsxNeCuOMG/NjoqoMXG4bRm8jhCsvJ96s1fxgTE9GgZDrHd/dVKYNqoLwIwx2+n6VugDd
	 /ErALm262LCysZRlmwNXkc3K5pVwTnEJNo/HJKt9SgeqTGPwTQnfRYuLnHVgpzglw217J
	 Z/yT2vUSzwca6x2ZOPh0Lcu75Kdm9LtXM4dlu8bZxAt3Fr1fwONPq9rkRCnhrLsGgUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796757654;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=6b6PiHKOS7hWwS+Z7BuBscA85tCwgjCZmqNI5OIqssk=;
	b=TFMK0vGYEondG/gUqkRV2kXwuWEaLtfxVGA+jPRx8PcexrcJ5sYCv5T3mLPFbHr9LFJG
	 epzwpO5JY3ksikI9Z/asijicQVL2d2fcXf5vAPKbr0vJues++XJqufgQ8ryy1ek2Zh2GP
	 WgJVey7V74ADvI2K+VCG6rXJQBjTnkxj/LDqtdCKltmjrCpCC4oJho0EHdzceQN9HuOff
	 gYZB1LjLl72G46X4tGeMjwNJ5eCzA/8C6RKOJeuUEBYr8Uo99slP/daIbgfoN6VKYRPgW
	 DQmDzEtVaNaAsdr7y3utP4UkOdnlEePx+vpnEEVvG0BmhxPMdh7DNQj7eBBRNhaGHkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="htL/e57y";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF704606A31D;
	Tue,  8 Dec 2026 19:20:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=htL/e57y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 54A121F00A12;
	Tue,  8 Dec 2026 19:20:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796757654;
	bh=6b6PiHKOS7hWwS+Z7BuBscA85tCwgjCZmqNI5OIqssk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=htL/e57ywAyPRlQa/gI8ZRXx1AMNlZ9BDjkyIMV9kQBsr50uQi0mCLP88dP0jsVz6
	 Mm87RUBz2mPuggJpFLGeqfIUQrUYbBxzBU5swGk15c3f8qR3RjSjzIdrz5L54Gg7vb
	 S+sfGxfM8DYQ7gn1WvX5YKUh1uRvsPlotU/zsLW9M+yQ4TGQqINAvD3zXoZKlfPfBC
	 6sA0ejV/Tl2a1iPxkza9MeFi+7cJeCheDyJPpXWnwx0fS3L64rxy06J5eCh1Y2pITu
	 G95gVo1Ow9tZ+qNGx8f63EAnjIK8RW8gDW1/wy3QM1YmdSPgCioYrFM5lXtDCJPr3q
	 JzgXepFvUr7Bg==
Message-ID: <sashiko-outbox-257311@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 08/12] fs: let filesystems report fileattr masks on
 get only
Reply-To: sashiko-reviews@lists.linux.dev
To: koraynilay <koray.fra@gmail.com>
Cc: ntfs@lists.linux.dev, linux-cifs@vger.kernel.org, dsterba@suse.cz, "Chuck
 Lever" <cel@kernel.org>, "Jeff Layton" <jlayton@kernel.org>, "Anna
 Schumaker" <anna@kernel.org>
In-Reply-To: <20261208174557.468649-9-koray.fra@gmail.com>
References: <20261208174557.468649-1-koray.fra@gmail.com>
 <20261208174557.468649-9-koray.fra@gmail.com>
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
Date: Tue, 08 Dec 2026 19:20:53 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] fs: 32-bit ~FSX_FILEATTR_MASK misses upper 32 bits of
  fa_xflags_rw_mask
--

commit 58c559b7cdc5976e2a5d24fe58c3c6880a526a2c
Author: koraynilay <koray.fra@gmail.com>

fs: let filesystems report fileattr masks on get only

This commit adds a transitional get_only_masks selector to struct
file_kattr so filesystems can report xflags masks on get while still
receiving converted unmasked requests on set.

Link: https://lore.kernel.org/DN8I9NR5BOCA.2HY15ESL5G31P@gmail.com

> diff --git a/fs/file_attr.c b/fs/file_attr.c
> index 1f335dec37c59..1ae4cf0bdea8e 100644
> --- a/fs/file_attr.c
> +++ b/fs/file_attr.c
> @@ -405,7 +405,7 @@ static int fileattr_set_from_masks(struct file_kattr =
*fa,
>  static int fileattr_set_convert(struct file_kattr *fa,
>  				const struct file_kattr *old_ma)
>  {
> -	bool fs_has_masks =3D old_ma->has_masks;
> +	bool fs_has_masks =3D old_ma->has_masks && !old_ma->get_only_masks;
> =20
>  	/* Pass a masked request as-is if the filesystem supports masks. */
>  	if (fa->has_masks && fs_has_masks)

[Severity: Medium]
In file_attr_to_fileattr() (added earlier in this series in commit "fs: add
UAPI implementation of xflags masks to fileattr API"), does
~FSX_FILEATTR_MASK fail to reject unknown bits in the upper 32 bits of
fa_xflags_rw_mask?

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

FSX_FILEATTR_MASK is a 32-bit unsigned int, so ~FSX_FILEATTR_MASK is
evaluated in 32 bits and zero-extended to u64, leaving bits 32..63 clear.

If userspace calls file_setattr() with AT_FILEATTR_MASKS and sets an
unknown upper bit in fa_xflags_rw_mask alongside a valid lower bit, the
check passes and the upper bits are silently truncated on assignment to
fa->fsx_xflags_rw_mask, returning 0 instead of -EINVAL.

Using ~mask instead of ~FSX_FILEATTR_MASK (since mask is already u64
FSX_FILEATTR_MASK when use_masks is true) would check all 64 bits.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208174557.4686=
49-1-koray.fra@gmail.com?part=3D8
