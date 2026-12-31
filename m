Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798729331;
	b=YSokvUR3wHfIajj7WEDCO45E+LYBRLgfvZhNPMrMobKZKsitSnQw67WaG8sLVCtUKDZL
	 H8pNaUu3OnlCPpBgGCDIwgj/Xjt0RKNzJ9AY3iBw6j3p2A3+5wpfaZQ4RTqcMNUFhwidA
	 B7JT/4M9wFBby6URmFlwUYJCPil6tfvdxfR6CN5y17Bv8TTgZ7FhRk3tMZQjswd/fsyJM
	 cVi1A9DToGjlLCM+3q28Op3ycNkuEPgkC775fbS8YvjhTUeNZOE7nkz0YzrUhsydjszzG
	 CuuPiQ9B/VPQyTIRv8kejkIMMsgOOwDsFt2qcMfqepCMXBOXVOD/ostLV+QpXU73Now==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798729331;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=TqdkYBh/dehqV7QOWo7aH7R/0F4W4zmZUtEEnw3ntNw=;
	b=mi1P2faY1fZoLUnDnS5hLZ2B9t5YS9GCzak/tx9j4CZ36XTg2QZGVndBPlXHzOePeyfX
	 DY/c/+dzRR/YjUguA3RoczR0f6ZMI6H2L+4Ec2k21HHZ/o2EtOIJtgivGfNhowt2EwdnS
	 sTuyzMHgIRdq6mQm3yNgEATHsH0Mz1rl1b2f63BJ7R3UiNfbclTds9/6o4UsJGAihL4fl
	 bCFSGvJuX7UvMWbrqRKgl8sMO0BQAIh6l/X6UXVpiSIXe3KyZcm+2XkQwDHdDzBof5kLc
	 7M5NLqNDo8Myv+hvKt8QUXn/xwvkQIVkQ1wrI0/A5pRzcptOMk8uui2Kxz6jDc/9Ijg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RcAQM4nd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 152EF606A31F
	for <linux-cifs@vger.kernel.org>; Thu, 31 Dec 2026 15:02:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RcAQM4nd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8B6C41F000DD;
	Thu, 31 Dec 2026 15:02:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798729330;
	bh=TqdkYBh/dehqV7QOWo7aH7R/0F4W4zmZUtEEnw3ntNw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RcAQM4ndR57tjuiYgMBQmM475w22AceyiwYiOfrYOV6eUchR/MJhLExK0RhGf/T3H
	 caKT1rEJNx/kQ2c5USxruZte73ppVHqgfGu8YeoaPaSnNB5KUXWWPAFS2ePkDcdUUv
	 vQrxawUpteIql/ngHtU7odrTVo4Z0ukDV/3/Gpq7aHErXXuzI+AbQObAp3vQia2V7K
	 jB4JwNEaA2DCgwnLm7dwjlrL8Dnvg0jOu5TipifUJOwnJMk3BWxafvWCGOIV7yUGhM
	 sERQHDlureZl8EklACsEOCHpdssAbqtDRe2g3QkZUIic9SvjJr6Sf/8NwGPQ9UCgYO
	 0oHMsGfYbK11w==
Message-ID: <sashiko-outbox-294039@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/3] smb: client: clear setuid and setgid on FICLONE
Reply-To: sashiko-reviews@lists.linux.dev
To: "Vladislav Lesnichenko" <lesnichenko.study@gmail.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261231144350.1122267-3-lesnichenko.study@gmail.com>
References: <20261231144350.1122267-1-lesnichenko.study@gmail.com>
 <20261231144350.1122267-3-lesnichenko.study@gmail.com>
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
Date: Thu, 31 Dec 2026 15:02:10 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] smb: client: cifs_remap_file_range() skips reval before
  file_modified()
--

commit f0b011a0e6f1d86f284ba3cf5a0bd358df2c6010
Author: Vladislav Lesnichenko <lesnichenko.study@gmail.com>

smb: client: clear setuid and setgid on FICLONE

This commit calls file_modified() in cifs_remap_file_range() before taking
the invalidate lock when the share supports cloning, and marks target inode
attributes stale on errors from that point on.

> diff --git a/fs/smb/client/cifsfs.c b/fs/smb/client/cifsfs.c
> index d1c12eab3df0b..b2f074d63d9d0 100644
> --- a/fs/smb/client/cifsfs.c
> +++ b/fs/smb/client/cifsfs.c
> @@ -1521,22 +1522,40 @@ static loff_t cifs_remap_file_range(struct file *=
src_file, loff_t off,

[ ... ]

> +	can_clone =3D target_tcon->ses->server->ops->duplicate_extents &&
> +		    (le32_to_cpu(target_tcon->fsAttrInfo.Attributes) &
> +		     FILE_SUPPORTS_BLOCK_REFCOUNTING);
> +	if (can_clone) {
> +		rc =3D file_modified(dst_file);
> +		if (rc) {
> +			target_cifsi->time =3D 0;
> +			goto unlock_inodes;
>  		}
>  	}

[Severity: High]
Should cifs_remap_file_range() revalidate target_inode before calling
file_modified(dst_file)?

file_modified() -> dentry_needs_remove_privs() checks only the cached
target_inode->i_mode via setattr_should_drop_suidgid(), even when
target_cifsi->time is 0 or expired.

An unprivileged user with a writable fd to a setuid/setgid file can bypass
this by calling lseek(dst_fd, 0, SEEK_END) before FICLONE.  cifs_llseek()
sets time =3D 0 and calls cifs_revalidate_file_attr() -> cifs_get_file_info=
(),
replacing target_inode->i_mode with the mount default file_mode.

file_modified() then sees no S_ISUID/S_ISGID bits, skips cifs_setattr(), and
overwrites the file while leaving those bits intact on the server.  When the
inode is later revalidated, the setuid/setgid bits return on the attacker's
contents, allowing local privilege escalation.

Calling cifs_revalidate_dentry_attr(file_dentry(dst_file)) before
file_modified(dst_file) would refresh target_inode->i_mode first.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231144350.1122=
267-1-lesnichenko.study@gmail.com?part=3D2
