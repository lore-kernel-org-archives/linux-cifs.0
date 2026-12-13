Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797196755;
	b=SiDfxLFWPv9nhr5ByLcpnhVpNeRL0lZkHsnuKd1KWK59IbX/Phe9W1cUVGTHumH/Z5l+
	 8tyAwiNRXzUE5dA03FJhhxWew/bSZRuPQegjjl8FTEVsD8qsUZbNPLISJi6EvgtsbyYW1
	 FqrETBDNrxg3SAh0RLP4VGmws3KPjYvqLe44YtvsH3Ni5UZnVpB7IiO7hwGnMiZR3L9/L
	 BgPx4f+QjTqd4mfPYLBlHsK/LrsDkdtZOXWATBofKGem3cp59m/9z7AQHoWuxIi3wsGXS
	 tgOio5aD12ZCX4uj37sd9XSJG86cW+MOJwLHdSqTR3NUrtsYzHR/CSmoSUYt+NgcOmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797196755;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=xWI2LSnuSfpT7Hg52fzrppOr8LUTgIFuXOJMn/CB9zU=;
	b=zrmZE0PyWl5uXLDrCQmpWX1IohioVxl9Un+8k9kz7Bjjnz/3+ekCdd3iwNP+i9OQWDXx
	 whQYgG2Ije0RDyHi+kO50cjFJF7+pTfuEvZwQLzSzGVt7SHdPtQDCS4Y3egOSJzhKFblK
	 sfJcQz60zuPP71p82Cfcxxw03Z7CDyNNa1fgI5hgRuepsAQ2ZGi2RBL+pAqEZh91l7Pjb
	 Z3fNgVSNq1sp+UNwWY+2lH9AqNf34Dw7PnkVDjI2oh3Bqp2VapdbmKrwgKtJTtXcFUs+O
	 yBTKDPk9Xp2Y++5GsiTC8CUyMZPOdH4dVVkbrdJe6VfF2GKV7zgXsPvfqON9BW1kxOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=naDC5JVe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CB44606A31D
	for <linux-cifs@vger.kernel.org>; Sun, 13 Dec 2026 21:19:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=naDC5JVe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 281A71F00936;
	Sun, 13 Dec 2026 21:19:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797196755;
	bh=xWI2LSnuSfpT7Hg52fzrppOr8LUTgIFuXOJMn/CB9zU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=naDC5JVevx/jxoBIuFenUsactFYQsxijou6qvRw2os00gH9IicPqCdK34oI4mjqOw
	 HxzOS7V5T4nM9EdIJEgMb7snp0rBBrEJnRT0N371GpBA/6ZyHKznnL8Z7ZwAmhDS/2
	 n0hPF88VWI/HMF5wAYji0c9ALg7F1xEbsv+HO1NvemAsGCyhfAjP8UgmOZBYxHNlaE
	 akKnjmepw8A3FzWZHJo/RvXfQ3n4B4+Z8qqTAsuWAm8kgroVQJGfQeh2aoTOj3d709
	 v9liHX9WXUDG3UGnK9UywNsBUceZE0rCz9uW9xF8eJXbQM9dUenlfZfZdJGmBlSm8F
	 48UToW9b7XPUQ==
Message-ID: <sashiko-outbox-267267@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 3/3] smb: client: check read caching and mandatory
 locks in strict splice_read
Reply-To: sashiko-reviews@lists.linux.dev
To: "Peter Graham" <petegeeg@gmail.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261213210826.393215f323a91427@gmail.com>
References: <20261213210826.8512c0d642c0a504@gmail.com>
 <20261213210826.393215f323a91427@gmail.com>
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
Date: Sun, 13 Dec 2026 21:19:14 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] smb: client: cifs_strict_splice_read() passes 8 args to
  cifs_find_lock_conflict()
--

commit 030fef19526f3bcef73aaa053cd5305720d6c9bd
Author: Peter Graham <petegeeg@gmail.com>

smb: client: check read caching and mandatory locks in strict splice_read

This commit adds cifs_strict_splice_read() and wires it up as .splice_read
for cifs_file_strict_ops and cifs_file_strict_nobrl_ops so that splice reads
on strict-cache mounts fall back to copy_splice_read() when reads are not
cached and check for mandatory byte-range lock conflicts otherwise.

> diff --git a/fs/smb/client/file.c b/fs/smb/client/file.c
> index 9cbedb9b6795f..bf0c3c4a41351 100644
> --- a/fs/smb/client/file.c
> +++ b/fs/smb/client/file.c
> @@ -3794,6 +3794,42 @@ cifs_strict_readv(struct kiocb *iocb, struct iov_i=
ter *to)
>  	return rc;
>  }
> =20
> +ssize_t
> +cifs_strict_splice_read(struct file *in, loff_t *ppos,
> +			struct pipe_inode_info *pipe, size_t len,
> +			unsigned int flags)
> +{
[ ... ]
> +	if (cifs_sb_flags(cifs_sb) & CIFS_MOUNT_NOPOSIXBRL) {
> +		struct cifsFileInfo *cfile =3D in->private_data;
> +		struct cifs_tcon *tcon =3D tlink_tcon(cfile->tlink);
> +
> +		down_read(&cinode->lock_sem);
> +		if (cifs_find_lock_conflict(cfile, *ppos, len,
> +					    tcon->ses->server->vals->shared_lock_type,
> +					    0, NULL, NULL, CIFS_READ_OP))

[Severity: High]
Does this call to cifs_find_lock_conflict() break the build?  It passes eig=
ht
arguments with an extra NULL before CIFS_READ_OP, whereas
cifs_find_lock_conflict() only takes seven parameters (unlike
cifs_find_fid_lock_conflict()).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213210826.8512=
c0d642c0a504@gmail.com?part=3D3
