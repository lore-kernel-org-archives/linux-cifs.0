Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796758924;
	b=WaZvvVQln40H+REDg+YQ0jQvf1X9sb9H72uxDW4ymhu+Sy/W+pepbfbYXCXTJmp/5g/T
	 QkZ7BGUMSWUtm+JyTzKP0C4zff2E2C5lIRNPazid1shkLTZLf2z3sgk+e/A/qXDZv3jSq
	 pyg2AtlBpfV5TG5RRIsE/uAiSVGesKEVuzIrVHjbmgsiGnEkQzoyhe/rP8fNUj26hT418
	 ai/6TB4ZO0J6eOORgPYiwj7bQpe9CAbsEfodBTbWajVQbshso5ZeBOPNf2+O/s2imu85l
	 +Fr5mlw+Mfa7MHZysGepO5eND34eABaVjM7YxeSOEwmc8Zr751UZfjMy+7LymGwK2oQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796758924;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=5/ItN4jkbve1XgTH/4I4nJ/PEO6KGKg53eMXL+UJvzM=;
	b=dZ84ZSRHK4rwr6Lnwbg7MTz6EFixra+ggjIuM4g5GA6DhYqpCt4yPMUNgNufuiOOF24S
	 7yag7doWM6JRFLU6HNSy/oSaxNWoKDo9jbJoQcsJCfFcNJA0BZzOKkEuSWXuB1TLo9VaK
	 tLR3CpeJXms0I3wz/0xlcmXWptGDd8pJLEoia86j40MATI4YBQUQJbBTrR6WOwJIhed78
	 N5K3ohz8uGcbXcMF/iGyXepjZx84QZqXg5MYU3MyFkbsB9CdoIfMVi8Hz2TzcRKQ3vHDO
	 b2KS4ROhU2Nm8kJL8M9e3xXrFsd6hW5ASfSOyqHcNp/j22r04+DHl6rLS9eBSZAfEtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nI8HjAR1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D66B606A31D;
	Tue,  8 Dec 2026 19:42:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nI8HjAR1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E1C8D1F00A04;
	Tue,  8 Dec 2026 19:42:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796758924;
	bh=5/ItN4jkbve1XgTH/4I4nJ/PEO6KGKg53eMXL+UJvzM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nI8HjAR1PuWjcT4igjAWn7rYo5Ivgail+4LDMloA8ly/9/Ul4EmOLov/SGkMpM0EW
	 F+jYSyhd+sXux5Zh9229qY8wCtqiBQdoSg5I3Vftto81prKtmsRrOEMvvQ20nSmNEo
	 Jeq+Gq943KJDW/2wwCHO5RxiAG92M93Bx57vJ1JmhvEmY2QwQmeKsSWYR1Ln/9T9gu
	 CusASdfrdWJHyQl0Gxx1w9va4fSeqlnWYuYhouveBmvQFCfllhQeugGGrd/Ize09Ww
	 amjBcD7Rt9WFpPL9tLSvWcC2nD375yDbiIdL47mNPp9NaD1KieskcF7Wds+eoOBCIt
	 1Nx/dGsw0rLFg==
Message-ID: <sashiko-outbox-257346@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 09/12] fs: advertise COMPR/ENCRYPT xflags in
 file_getattr()
Reply-To: sashiko-reviews@lists.linux.dev
To: koraynilay <koray.fra@gmail.com>
Cc: ntfs@lists.linux.dev, linux-cifs@vger.kernel.org, dsterba@suse.cz, "Chuck
 Lever" <cel@kernel.org>, "Jeff Layton" <jlayton@kernel.org>, "Anna
 Schumaker" <anna@kernel.org>
In-Reply-To: <20261208174557.468649-10-koray.fra@gmail.com>
References: <20261208174557.468649-1-koray.fra@gmail.com>
 <20261208174557.468649-10-koray.fra@gmail.com>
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
Date: Tue, 08 Dec 2026 19:42:03 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] fs: FS_XFLAG_ENCRYPT reported on non-fscrypt NTFS contradicts
  docs
--

commit 0c5bbda1e02fc2e39b48f8c0f6e8288072376018
Author: koraynilay <koray.fra@gmail.com>

fs: advertise COMPR/ENCRYPT xflags in file_getattr()

This commit introduces FS_XFLAG_COMPR and FS_XFLAG_ENCRYPT and maps them
in fileattr_fill_flags() and fileattr_fill_xflags() so file_getattr() and
FS_IOC_FSGETXATTR report them, while updating ntfs_fileattr_set() and
cifs_fileattr_get() accordingly.

Link: https://lore.kernel.org/20261122000856.536902-1-koray.fra@gmail.com/

> diff --git a/include/uapi/linux/fs.h b/include/uapi/linux/fs.h
> index 337bb00b0e64e..54d970dd30dc5 100644
> --- a/include/uapi/linux/fs.h
> +++ b/include/uapi/linux/fs.h
> @@ -295,6 +295,8 @@ struct file_attr {
>  #define FS_XFLAG_CASEFOLD	0x00040000	/* case-insensitive lookups */
>  #define FS_XFLAG_CASENONPRESERVING 0x00080000	/* case not preserved */
>  #define FS_XFLAG_PROJID		0x00100000	/* project ID */
> +#define FS_XFLAG_COMPR		0x00200000	/* Compress file */
> +#define FS_XFLAG_ENCRYPT	0x00400000	/* Encrypted file */
> =20
>  #define FS_XFLAG_HASATTR	0x80000000	/* no DIFLAG for this	*/

[Severity: Low]
As reported by Eric Biggers on v3 [1], does FS_XFLAG_ENCRYPT have a
filesystem-specific meaning rather than being limited to fscrypt?

fileattr_fill_flags() translates FS_ENCRYPT_FL into FS_XFLAG_ENCRYPT for
all filesystems, so ntfs and ntfs3 report it for native NTFS encryption,
which is unrelated to fscrypt.  However, commit "docs: add fileattr API
documentation" still documents it strictly as an fscrypt flag.

If FS_XFLAG_ENCRYPT is meant to cover filesystem-specific encryption, the
documentation should say so.

[1] https://lore.kernel.org/r/20261207213003.GF1010416@google.com

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208174557.4686=
49-1-koray.fra@gmail.com?part=3D9
