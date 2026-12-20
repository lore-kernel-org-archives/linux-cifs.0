Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797756872;
	b=HiGOmQdG4vS+x/PTK15kzfYg5qF02Qrwc+CnY7yTBmsmOnXtZwZTQ4ntQItmmXYPAZEV
	 cT1cX/YrGwTPV0N4CBc9p/PUhOEGgqHsT+T4pZ/Xsi61syjpKW2ihAuYpWj9WBppKLnQ/
	 XFdlfnFdP2gT1OT3KcCMULKlYYKYwTFol5jcwdVNgQOSwjl8FvYvxKzZBiHPRlV9DaTBy
	 zb+JUuMOh3CHe+RkDUL8hdYP2IkmPqVkSSwFOl+cGOjxyW4iVYkyRRuQ1iJetnPCLqej4
	 XUBwqPdpSIYzPN1bkXdZaFYbL6Zfp5GdyEaGGpj7YgqVqR83yWlvfQjy53W1tAErJag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797756872;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=VOByRmcJY48AvHXSvgGIBlV6UHyEphbSUauXhmUp17c=;
	b=TIauhvMYX3Rzqe7TZeOZcuHwMFH4mX5e6phKNyNfJQWE6ySzeglIRi7lrxoI7sDC6Xoe
	 eskr6r3d4/FOJlMfdrTQYmDoENBcem3eod1xRxbPK6pjBs6X3YGqEbSQkxX6SN5UzUb+x
	 aaLV0gCG8ISKPRY9e6CUtf2WK/WJLW2V5ceCR68qY0SsShNBATIx2eFnPecTG0VQuMCPv
	 ngVWFT283HvHUnNOo+rGj73uvYVCckKomB2+8x/q22wGQEbhZk52iOoaQ+/9dOakP+8Rp
	 tU8hZzj66J9Hfo6K/9VxDxSLmRhVTaqJxB8nLYpJtGQzUJatUTk06O4USSfKL6wABIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="H/1QZfxw";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 372B3606A31A
	for <linux-cifs@vger.kernel.org>; Sun, 20 Dec 2026 08:54:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H/1QZfxw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A17661F000D9;
	Sun, 20 Dec 2026 08:54:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797756871;
	bh=VOByRmcJY48AvHXSvgGIBlV6UHyEphbSUauXhmUp17c=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=H/1QZfxwt8K5BqfC/kNnQwJr7X0UdYgU0e3tPLr+7uoqtzhqzQbhsAhnbfN4Emt6A
	 8EhYC0n9qGhmoh/wYO0mbyflBRCopVt9faj1Kzd4gnWzVxmsz0J7t5jeZwO4h8cPfX
	 qmiVjSjEsmhEpfSFLIx338IxFK45HoQGMDN0ssWzb03TA76tR9gOC4Iof33WPZo+gl
	 hIIJQtnD9EPUpMbrQ5RCUZ3zogmiXJMtw0RZLoR+xibu4Ed48PRxVYyDTdGQtPrhLZ
	 eq78mROcgdQDiDTWLoT93+1RtTQKlTyY9rQ8J22bsU44hFUAgVYG59ske4a3LtL2NP
	 P1ClHPDXN2pKg==
Message-ID: <sashiko-outbox-280171@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v2 2/2] smb/client: resume cached directory scans
 without serializing readers
Reply-To: sashiko-reviews@lists.linux.dev
To: ChenXiaoSong <chenxiaosong@chenxiaosong.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261220084241.817091-3-chenxiaosong@chenxiaosong.com>
References: <20261220084241.817091-1-chenxiaosong@chenxiaosong.com>
 <20261220084241.817091-3-chenxiaosong@chenxiaosong.com>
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
Date: Sun, 20 Dec 2026 08:54:31 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] smb/client: avoid direct GFP_NOFS in index_cached_dirents()
--

commit 29f7a8df43804ce44b9b0708e4c12873466157df
Author: ChenXiaoSong <chenxiaosong@kylinos.cn>

smb/client: resume cached directory scans without serializing readers

This commit adds a sparse index over cached directory entries and drops
de_mutex before emitting entries so concurrent readers can scan a
completed directory cache in parallel.

> diff --git a/fs/smb/client/readdir.c b/fs/smb/client/readdir.c
> index 91b977131e822..9c5f048c02eb5 100644
> --- a/fs/smb/client/readdir.c
> +++ b/fs/smb/client/readdir.c
> @@ -871,13 +871,84 @@ find_cifs_entry(const unsigned int xid, struct cifs=
_tcon *tcon, loff_t pos,
>  	return rc;
>  }
> =20
> -static bool emit_cached_dirents(struct cached_dirents *cde,
> +#define CIFS_DIRENT_INDEX_STRIDE 64
> +
> +/* Index the last entry of each full block before publishing the list. */
> +static void index_cached_dirents(struct cached_fid *cfid)
> +{
> +	struct cached_dirents *cde =3D &cfid->dirents;
> +	unsigned long nr =3D cde->entries_count / CIFS_DIRENT_INDEX_STRIDE;
> +	struct cached_dirent *dirent;
> +	unsigned long i =3D 0;
> +	size_t bytes;
> +
> +	if (cde->entries_count <=3D CIFS_DIRENT_INDEX_STRIDE)
> +		return;
> +
> +	/* The list remains usable if the optional index cannot be allocated. */
> +	cde->index =3D kvmalloc_objs(*cde->index, nr, GFP_NOFS | __GFP_NOWARN);
> +	if (!cde->index)
> +		return;

[Severity: Low]
Should this avoid passing GFP_NOFS directly to kvmalloc_objs()?

vmalloc internal page-table allocations ignore a direct GFP_NOFS flag
unless scoped memalloc_nofs_save() is active.  If reclaim recursion into
cfid->dirents.de_mutex must be avoided, wrapping GFP_KERNEL | __GFP_NOWARN
in memalloc_nofs_save()/memalloc_nofs_restore() (as cifs_server_lock()
does) is preferred; otherwise plain GFP_KERNEL | __GFP_NOWARN can be used.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220084241.8170=
91-1-chenxiaosong@chenxiaosong.com?part=3D2
