Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797402320;
	b=1GXh3+oWMfS4b0OuNyti361uKo5/1R28tLnKTfBvHyyw0mki5dRS5iIMMGW3ih/0ZJhc
	 lfAvFxHlQWxKC51IdMG4BJtPI49K9VaJIcjzCfzah+z6IjppkqBh/6AUDoF2jECZ21x9M
	 t9A+BjE7uK/Fx0dYSM2oTa3G3VrDyMBrHOASP232H++kyORSWzbTd+xYWKpxWzAXHmgbu
	 Bf0DJ+O08UdL6fgrInKw7GsNKN33GvL34SDY2wZSuKlihi2TX7NBEAz8Y4/WmZy1NyXD9
	 +l9sODFTPt7sGdMc/F/Fr1D1Jn7QmFKjinvmx5WBnztKNu+65r9i3nT05dNiA5Yv23w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797402320;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=JfrUyyaNcA9LSgERbZqEqrx91xm5/EkbgW2Da6xMmPw=;
	b=NYhLY1yvo4UhOfR9rtv0AIL++7uYtDqQhSxUJODC1fFaWQw84YoM/bEN1AK2f3DGQ9bo
	 eRH+4BsKEkDk436mxgsmQQpldgaHH/FrOt7OTB+j9D3vmwUq5eIBZ1Qgvq1bLUDU+h3yY
	 5v7pRzH/oGVDWLSmAAXQ1h/HbCjr16Fn+D0/LZvQ0JyJfEcq/3VpkSaA4DwEO7t3YJRrF
	 jy7eWK+ipGDAnL4TkmiQY17W13k+RXXe1RQ4rNkt57bZU9oBfdCH+XP9UQOKbUogBiL7l
	 LKcla4BSNZfgV1nJFHCRVMuiWR47PwMHwYs9zV2NFSRwR9ZF8DYaWzhmUtWgpJ64qSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qyb1ZZ3G;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B944606A31D
	for <linux-cifs@vger.kernel.org>; Wed, 16 Dec 2026 06:25:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qyb1ZZ3G
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 798931F00936;
	Wed, 16 Dec 2026 06:25:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797402319;
	bh=JfrUyyaNcA9LSgERbZqEqrx91xm5/EkbgW2Da6xMmPw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Qyb1ZZ3GWd+TLThbJIb9HyPav/+M+Ze4eVknYX/gr+9vvyEWcwwoDw9nNn6se0PJs
	 Nk35zg0FgrO+OQYECv363c6iTcf4KVY2WZs06lHzioGE3EERAyEv4mjSpC7tH2faVo
	 KvqSPtTAre3W+Esnf8D6UbHknHrXwIrqpMWAWvtPF2EfMWjznLfwfCMcsL1EWzT0f6
	 X2HvrpJTDqIQTRwLtr1cbgZvRsyuVKT9rw6GZ7GwH4AcYigLcUMBUlW/NArzwWL9t6
	 ZDQ69oa3EWpkvV+bTuUjU9AibYEcQQcqRSpUCOTWZTwgaTWuOTt7TJA1/xrsfJA662
	 2ZdLTabbs32fw==
Message-ID: <sashiko-outbox-272302@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 3/3] smb: client: check read caching and mandatory
 locks in strict splice_read
Reply-To: sashiko-reviews@lists.linux.dev
To: "Peter Graham" <petegeeg@gmail.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261216061041.c97bfc46b831c5e3@gmail.com>
References: <20261216061041.be6eb077c79257af@gmail.com>
 <20261216061041.c97bfc46b831c5e3@gmail.com>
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
Date: Wed, 16 Dec 2026 06:25:19 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] smb: client: TOCTOU race on CIFS_CACHE_READ() in
  cifs_strict_splice_read()
--

commit 945c55bd22bebfd5df6a9bc574bb02c568f2488a
Author: Peter Graham <petegeeg@gmail.com>

smb: client: check read caching and mandatory locks in strict splice_read

This commit adds cifs_strict_splice_read() and uses it as .splice_read for
cifs_file_strict_ops and cifs_file_strict_nobrl_ops so strict-cache mounts
fall back to copy_splice_read() when read caching is unavailable and check
mandatory byte-range locks under CIFS_MOUNT_NOPOSIXBRL.

> diff --git a/fs/smb/client/file.c b/fs/smb/client/file.c
> index 3c35f2f978b07..ec2f640913e50 100644
> --- a/fs/smb/client/file.c
> +++ b/fs/smb/client/file.c
> @@ -3788,6 +3788,42 @@ cifs_strict_readv(struct kiocb *iocb, struct iov_i=
ter *to)
>  	return rc;
>  }
> =20
> +ssize_t
> +cifs_strict_splice_read(struct file *in, loff_t *ppos,
> +			struct pipe_inode_info *pipe, size_t len,
> +			unsigned int flags)
> +{
> +	struct inode *inode =3D file_inode(in);
> +	struct cifsInodeInfo *cinode =3D CIFS_I(inode);
> +	struct cifs_sb_info *cifs_sb =3D CIFS_SB(inode);
> +	ssize_t rc;
> +
> +	if (!CIFS_CACHE_READ(cinode))
> +		return copy_splice_read(in, ppos, pipe, len, flags);
> +
> +	rc =3D netfs_start_io_read(inode);
> +	if (rc < 0)
> +		return rc;
> +
> +	if (cifs_sb_flags(cifs_sb) & CIFS_MOUNT_NOPOSIXBRL) {
> +		struct cifsFileInfo *cfile =3D in->private_data;
> +		struct cifs_tcon *tcon =3D tlink_tcon(cfile->tlink);
> +
> +		down_read(&cinode->lock_sem);
> +		if (cifs_find_lock_conflict(cfile, *ppos, len,
> +					    tcon->ses->server->vals->shared_lock_type,
> +					    0, NULL, CIFS_READ_OP))
> +			rc =3D -EACCES;
> +		else
> +			rc =3D filemap_splice_read(in, ppos, pipe, len, flags);
> +		up_read(&cinode->lock_sem);
> +	} else {
> +		rc =3D filemap_splice_read(in, ppos, pipe, len, flags);
> +	}
> +	netfs_end_io_read(inode);
> +	return rc;
> +}

[Severity: Medium]
Can CIFS_CACHE_READ(cinode) become false while cifs_strict_splice_read()
blocks in netfs_start_io_read() or down_read(&cinode->lock_sem)?

CPU0                              CPU1
cifs_strict_splice_read()
  CIFS_CACHE_READ(cinode) -> true
  netfs_start_io_read(inode)
    (blocks on inode->i_rwsem)
                                  cifs_oplock_break()
                                    downgrade_oplock(...)
                                    cifs_zap_mapping(inode)
                                    oplock_response(...)
  filemap_splice_read(...)        <-- reads after read cache revoked

CIFS_CACHE_READ(cinode) is checked unlocked before sleeping and never
re-checked, so cifs_oplock_break() can revoke the read lease, zap the
mapping, and acknowledge the break while CPU0 waits.  CPU0 then runs
filemap_splice_read() against a stale i_size and repopulates page cache.

Re-checking CIFS_CACHE_READ(cinode) after acquiring inode->i_rwsem and
cinode->lock_sem, and dropping them to fall back to copy_splice_read(),
would close the blocking-wait window.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216061041.be6e=
b077c79257af@gmail.com?part=3D3
