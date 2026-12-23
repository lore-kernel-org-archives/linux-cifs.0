Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797985368;
	b=5TnCNVCZdGuJ5RZ6N2UATj+VIy/PmPlzkeAUmjIW5xFLllvgmOyEVWGeT/gcybW/3Tm2
	 fM1ZLCXrOro9U+GX1uCAOvB9X9fXUEmSHTdJkSzjc8MYdqRc7rsrM0+4y4wDqOcK7bO7J
	 MYqcWzxkzq3vP3evgTfsZVEakMejdGYjhrQb++2DZ54Tqnk6c8o9L7N2Om09Vg/Q9KVEE
	 haMteysj6n4F+XgGjhNvhlqkHW8p8chJqtbN74fyEry1opZSawLjQ/3essIYYPGQdd6k2
	 kipT9HN2LNKjxEmwE8EE1VvKNmGMikAZ2lRXF3LMx8mCeal+qVBfHLfby6kyRPHzJBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797985368;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=IBFqje2Noq4Y6ael3jDnFPRKDPKMDFW7diNObSSgmkc=;
	b=WoyIrSN+rLwIv/fXHNA511Lu2m5a8fNZ5AnMaob31FY7yT2YuC6hhLSzUsb85RplyYQo
	 SoDSkoHNZJBa+jtbFUViH7BDgTmKBpb+rJSvDyIgLVESNEl6POrcDtmk1A9TOK0RFtb/r
	 fm96S5V/RzMdKYuUrrQj4q2tgysyM/yuD1GqdWQL+DoY4ycIl/k/MWh3HJoJCfsh07ycT
	 3W0HNGhkPu9ChFIz/dSf3CCDzDyRI3xehv0MRNLQXJgs6758bOqIxQv8j56dHGq7AlRbd
	 PSCsw6tcjLzP8Tl4XrsAhMEIsjNDg8nwL7CHEJxuDWHZJl85gobPO6s5dpA/YTR8Xvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l3fA+jV5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F8C6606A31A
	for <linux-cifs@vger.kernel.org>; Wed, 23 Dec 2026 00:22:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l3fA+jV5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CE6C41F000D9;
	Wed, 23 Dec 2026 00:22:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797985367;
	bh=IBFqje2Noq4Y6ael3jDnFPRKDPKMDFW7diNObSSgmkc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=l3fA+jV5Nf7GMenSTmLa70FMQT8rWA/ocGQKJUDsbzfDjmqpZBT+lAMC0jxwgEQQ5
	 Di4jRRH0gYEA/gFKE15nRpTi6Yj7YWhKuwijxBi89Wp3/LpyArgmToQHFXFFLaOmC5
	 XejmVBsSwkaAzuRLKCtWNc/agGTCJ+7GN0rEg/Y6UzmARhfW18svjOuqcCcBgmLEFs
	 SAcvqlYF6BzOephm6XouoEPlcA13qXz7jGQ22HgxKMlwF6jk3FJ8RVxc605ak7UfHp
	 9mlrVjvogWrRab73xs4Vr6PuKlTkbhToJZMZvXZBB0UmWKe9AEJyUyIaHwYFzJ40JV
	 wXkCuq+dSRMow==
Message-ID: <sashiko-outbox-285168@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] smb: client: do not create a reparse point with a
 cached handle
Reply-To: sashiko-reviews@lists.linux.dev
To: "Zong Cao" <zong.carry@gmail.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261223001128.1210834-1-zong.carry@gmail.com>
References: <20261223001128.1210834-1-zong.carry@gmail.com>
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
Date: Wed, 23 Dec 2026 00:22:47 +0000

> smb2_create_reparse_inode() calls cifs_get_writable_path() with a NULL
> inode to look up an open handle by path string, and then passes that
> handle to smb2_compound_op(), which skips the CREATE and runs
> FSCTL_SET_REPARSE_POINT and QUERY_INFO (or POSIX_QUERY_INFO) on the
> cached handle instead.
>=20
> Because the compound is a FILE_CREATE, reusing a cached handle is always
> wrong:
>=20
> - If a file was unlinked on this client while still open, its dentry is
>   unhashed but retains its name and the handle stays on tcon->openFileLis=
t.
>   Creating a symlink or special file at the same path matches the deleted
>   file's handle and sends FSCTL_SET_REPARSE_POINT to the unlinked file
>   instead of creating a new object.
>=20
> [ ... ]
> (c1a388a3cbab) with KASAN and W=3D1 -Werror but not runtime-tested.
>=20
> Fixes: 102466f303ff ("smb: client: allow creating special files via repar=
se points")
> Cc: stable@vger.kernel.org
> Signed-off-by: Zong Cao <zong.carry@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223001128.1210=
834-1-zong.carry@gmail.com?part=3D1
