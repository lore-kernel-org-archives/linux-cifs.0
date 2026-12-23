Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798043358;
	b=wsomtR7+2VQ0N7JB32XQaaYHUZhg5rjWdiOoDW4xNNeDBXAb9WSJfXH7YbNUye3iR13p
	 HBcIAUG0dkoQc7//0um1oMohQvqZNN3gUb/4bJAz3bpk6buvkqVC80ytsuZYZmWmlV6Hb
	 VSnxWC7HBe4htNtaplmKTjfEkNILffTjPQ7wJQMWb7DyKkIOrEKYHiWibIPaQUSUU5Tby
	 Y/G9IXww2OQAa1Qbqn2rMR3IY0U/j6PXlJGI1QPkGZg3X93oqNloXswf80dmmbEoZNHOD
	 5xviOUu0hqL/pHsbiTXeqcVaoB8pRlzTgBhr9WLf30815MBJBU0CQf4ZPUoQDl2efcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798043358;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=KQXTg1vHk16+rJsXD1yWo/5+zdOWJ1sJ+7XVAT2ac3M=;
	b=yOy0rxRlzeK/LzKIosA75fUGcGeJPAr2d3CxzoE3SWiRVxrp7IufcON4wFTdXwXLXwu1
	 GIvgEutKhcPxrv0OWPVq0Dv+ehus/OdNFhmoRVVSHucRWZRBR3Ra5+ht/b5HTM6aeCug4
	 nE/SJBH7Yar5MEUp2kJgmpa+WwA78nQgF0r+JqoZCyZcNR5n3gLMCoTj78TZ8YLZpQlh1
	 pOqIptaiRCv07uTIXrkZI2SpJ8O3GVgHVjqYUs4BvBthKRimZZejKOpyGkVVD46eM3Hzg
	 VZOuklJ7pXYqP7VnWtfLxuSBJU5dlOXet7rbOZwsK7gE8AG01AhiDU2rHSjiWZttrLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lSUxseTV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BDBE606A31A
	for <linux-cifs@vger.kernel.org>; Wed, 23 Dec 2026 16:29:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lSUxseTV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 294251F000D9;
	Wed, 23 Dec 2026 16:29:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798043358;
	bh=KQXTg1vHk16+rJsXD1yWo/5+zdOWJ1sJ+7XVAT2ac3M=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lSUxseTVFQcJtqrIPdNJ5p5vsMSBNXTpLaQMA8Op30rmySKo9eAEqKRR2P2NWJI53
	 0w1ovfgGFKxCEmOh2dkpLtlDpCiR+MKb7pv+cKZeJh8AxvfO3lJeJkzgfYQMQ3ycU5
	 e5jnwNJFYMZvW7/XcHYhCFuFr/UOLXiH53iITYp9tRbwqoLsrBSSAf3HuHpuyHQxfR
	 Kdo8Mh74S8hwwYeXvFjMplBbyukWBqRhZ9SanZDcK8yrJh0gyr9wFQ4xAxAB2cDz7z
	 2mzRx2xW/W0mAkFRyYETFazGT+uZx3VVmGD3/wCXibUrIeTWaneuhZBQS7NVwLcI8O
	 hToAqoBTFb56Q==
Message-ID: <sashiko-outbox-286404@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] smb: client: do not flush dirty pages in buffered
 cifs_prepare_read()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Zong Cao" <zong.carry@gmail.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261223161430.2826573-1-zong.carry@gmail.com>
References: <20261223161430.2826573-1-zong.carry@gmail.com>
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
Date: Wed, 23 Dec 2026 16:29:17 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] smb: client: cifs_prepare_read() skips inode refresh on
  buffered reopen
--

commit e9c44ac9f3125eef9f2d7f59d90c8e6385f58047
Author: Zong Cao <zong.carry@gmail.com>

smb: client: do not flush dirty pages in buffered cifs_prepare_read()

This commit changes cifs_prepare_read() to pass can_flush=3Dfalse to
cifs_reopen_file_retry() for buffered read origins, only allowing dirty page
flushing on NETFS_DIO_READ and NETFS_UNBUFFERED_READ.

> diff --git a/fs/smb/client/file.c b/fs/smb/client/file.c
> index 1518323515449..9a5dc062d5946 100644
> --- a/fs/smb/client/file.c
> +++ b/fs/smb/client/file.c
> @@ -636,7 +636,10 @@ static int cifs_prepare_read(struct netfs_io_subrequ=
est *subreq)
>  				     tlink_tcon(req->cfile->tlink));
> =20
>  	if (req->cfile->invalidHandle) {
> -		rc =3D cifs_reopen_file_retry(req->cfile, true, rdata);
> +		bool can_flush =3D rreq->origin =3D=3D NETFS_DIO_READ ||
> +				 rreq->origin =3D=3D NETFS_UNBUFFERED_READ;
> +
> +		rc =3D cifs_reopen_file_retry(req->cfile, can_flush, rdata);
>  		if (rc)
>  			return rc;
>  	}

[Severity: Medium]
Can passing can_flush=3Dfalse on buffered reads pin stale i_size, mtime, and
cached pages indefinitely when the reopen grants a new read lease?

When an open file without a read lease loses its handle on reconnect,
cifs_mark_open_files_invalid() leaves cinode->time non-zero.  If a remote
writer updates the file before an mmap fault reopens it, cifs_reopen_file()
skips the attribute refresh before set_fid() installs a new read lease.

With CIFS_CACHE_READ(cinode) true and cinode->time non-zero,
cifs_dentry_needs_reval() returns false past acregmax, leaving i_size and
mtime stale.  Even a forced statx(AT_STATX_FORCE_SYNC) skips pagecache and
fscache invalidation because cifs_revalidate_cache() bails on read leases.

Separating the filemap_write_and_wait() flush from the pre-set_fid()
attribute refresh in cifs_reopen_file() would avoid the folio-lock deadlock
without pinning stale metadata and cached data.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223161430.2826=
573-1-zong.carry@gmail.com?part=3D1
