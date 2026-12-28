Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798481469;
	b=WGdYbT0HtmsR4/1IuB989rdIg5H5WN+uZn7/+7q0fu7OlXjyTgiPXCG9ggoBZ3i/ym62
	 /kuN6+PkEI3DXxE+GTx8JSz1BO8BK80SO46aayRz0syLsohdLaHGcNgjIpqy1Ffplkjwv
	 eumNVyiKdkjvq1NBk+CQzH6XUumWj40/szGScu9XCVOwg5/S/SPTlXlt96qXed9ZWDu2U
	 kS486WU08pCoi9it6+ukOdMIDimPE3CdH6So4kZK8JW9BsBI2BS7MqAgxmkiNID+3ZPGl
	 HxzfhU2UKyQFeTpGYuQJouUwA0FTEFqKT4lcPc2+RK2nGlJjwfDNCPbHYt/ws3WJmoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798481469;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=TeMb0uzM61Yr06ZmTtZfiYFHt5duzYBd0QM1eLL5+5c=;
	b=VFZKQdW55olrM8gXyGwD40EELu2sPV62TdoANY4aZ7mIb1qYVFcLPONTYZ5oZ/b9yaBc
	 oR50GRkK80DuW4XxF9TjLV4yjxPuOM2+ufSvlyOiZGGXMsuUaSzPoYwZbo2Lr7RzdB6AN
	 KFSujcmrOm684e75oCrCILoPSCj+t3OR574BZ844ygIisNr9tbxy8eLCr2xwzsrRw2y6W
	 loaUAK1OOX/+/Lpkj0IqTvZM1NG9NliNBx+NE+5QQ2Ty7b++TY6l0HHVocf1XH85A+IhX
	 z9wixzCYYc6pweDtr9E6tbG/ZuGBHyVYBgVdHcCuXlgZZR+ySkQNvYuuO4VbQeAiY6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UwWwJUQ7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EB98606A31F
	for <linux-cifs@vger.kernel.org>; Mon, 28 Dec 2026 18:11:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UwWwJUQ7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C13301F000DB;
	Mon, 28 Dec 2026 18:11:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798481468;
	bh=TeMb0uzM61Yr06ZmTtZfiYFHt5duzYBd0QM1eLL5+5c=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UwWwJUQ7Gz4mknjmVKQStmwhqBcQ/3E0C6lRstbZ6vBvDM3MNbIsrcuph5M5eCXQ1
	 ObECKCFI/RzPyjnBHi7c91s+IR7oqA9gEIUFFn0YngnoXi67KMPvXpD4RUABsoFx6w
	 rNQyd/aOJKfj5ml1I0MjdUbcWUSVU1IkPbKLTiQoFfGYgGSww8lu27jMNLoMirAzoK
	 3k6ltAkBF/HFJ9BowVpSnjAO7RaAz84yC/DDgBRXTH8yq5QuofAgHIVgdego8HT6z4
	 tlyX+qPDg+o7VLYItrEFlwx0qO7g5JHOEXNvulmobtrXTxkM2f/BUckiZb0FNVT7eF
	 pU0YxL4N21bfg==
Message-ID: <sashiko-outbox-290705@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/3] smb: client: clear setuid and setgid on FICLONE
Reply-To: sashiko-reviews@lists.linux.dev
To: "Vladislav Lesnichenko" <lesnichenko.study@gmail.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261228175908.462730-3-lesnichenko.study@gmail.com>
References: <20261228175908.462730-1-lesnichenko.study@gmail.com>
 <20261228175908.462730-3-lesnichenko.study@gmail.com>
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
Date: Mon, 28 Dec 2026 18:11:08 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] cifs: cifs_remap_file_range() calls file_modified() before
  clone checks
--

commit e9bcd4cc67adaa0e6e7eed283e04006d3d9a2897
Author: Vladislav Lesnichenko <lesnichenko.study@gmail.com>

smb: client: clear setuid and setgid on FICLONE

This commit adds a file_modified() call to cifs_remap_file_range() before
taking target_inode's invalidate lock so that setuid and setgid bits are
cleared and timestamps updated when cloning into a file.

> diff --git a/fs/smb/client/cifsfs.c b/fs/smb/client/cifsfs.c
> index d1c12eab3df0b..3e49f91179b56 100644
> --- a/fs/smb/client/cifsfs.c
> +++ b/fs/smb/client/cifsfs.c
> @@ -1521,22 +1521,32 @@ static loff_t cifs_remap_file_range(struct file *=
src_file, loff_t off,
>  	 * server could even support copy of range where source =3D target
>  	 */
>  	lock_two_nondirectories(target_inode, src_inode);
> -	filemap_invalidate_lock(target_inode->i_mapping);
> =20
>  	if (len =3D=3D 0) {
>  		loff_t src_size =3D i_size_read(src_inode);
> =20
>  		if (off > src_size) {
>  			rc =3D -EINVAL;
> -			goto unlock;
> +			goto unlock_inodes;
>  		}
>  		len =3D src_size - off;
>  		if (!len) {
>  			rc =3D 0;
> -			goto unlock;
> +			goto unlock_inodes;
>  		}
>  	}
> =20
> +	/*
> +	 * Not under the invalidate lock: this can make the server break our own
> +	 * lease, and the break may have to invalidate the mapping. It also has=
 to
> +	 * come before dirty folios are discarded, as it can fail.
> +	 */
> +	rc =3D file_modified(dst_file);
> +	if (rc)
> +		goto unlock_inodes;
> +
> +	filemap_invalidate_lock(target_inode->i_mapping);

[Severity: Medium]
Can this strip setuid/setgid bits and update timestamps on dst_file when the
clone fails with -EOPNOTSUPP or -EINVAL?

file_modified(dst_file) runs before checking ops->duplicate_extents,
FILE_SUPPORTS_BLOCK_REFCOUNTING in smb2_duplicate_extents(), or invalid
non-zero ranges.  On shares without block refcounting (or SMB1/SMB2.0/SMB2.1
mounts), a rejected clone still mutates dst_file metadata on the server.

Checking clone support and range validity before file_modified(), as
cifs_file_copychunk_range() does for ops->copychunk_range, would avoid this.

Also, if filemap_write_and_wait_range(), cifs_precopy_set_eof(), or
cifs_flush_folio() fails after file_modified(), jumping to unlock skips
CIFS_I(target_inode)->time =3D 0 and leaves the locally updated timestamps
cached on target_inode.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228175908.4627=
30-1-lesnichenko.study@gmail.com?part=3D2
