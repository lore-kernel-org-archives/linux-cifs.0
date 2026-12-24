Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798101308;
	b=eND0b2u51y7khoMFCvqZVUYesj0ncJ/BLNsscf0K9IGuAcbFWcxfmu+EoZEti3xSBwtd
	 WuWe9wKvteCwPS5MeB6B6OcwjQ3wgaDe3rYhPy9u9kYlEL//4jipeaFGIk4nGAn/L+Xk7
	 d4c9HIabbiVXvbe03hTd6dvVvK9aSsupiddHl3CFbOYFLrPZn5TWFB47j7nGueJUjH04K
	 LWp7eCLgncgYuVYcayWKwSFN6HaoTkYAj0ncexchqz7UEBsZu7Stn7c79HHeG4wsuOpW7
	 ORE/zdVXk6mXA4oQDJYheo1sVcLAQEwruDSsSyXAvKW30CRIeEkRQNBl4ImlKX/5SwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798101308;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=tYzbx9kS7Cqm3GSgJ0p1Kj/Y+owZ6gHOqzwlMKfwxXY=;
	b=zzRp6RFc7pV/gcmmbMwYP60u/HBZbGyQ8zMeTh56uQCF8Db59gD/QOLQj60lt1Mzfz9B
	 ue4toWs+l6VXcj8UKT3NasD4XWp6DlyqhrCzkml1KPrASPj6S47TNaDMXSjBy7AO81pEL
	 SuMQgo0VAT0gwVh7SdbXSRuUNzvg2wfEKwnjVWNzWEAZcYS00oqtpGGuV1ypViYQCDI6n
	 opCE2XZ2xzV97AzLUm6UwapqMHe+A5fz2ZbiFSSu/K9Rj2ibeOE960ROlMBlRCImpxwco
	 o9TNEFtpgl/EuZHQSnZQNuwXZWl67GUPy5Swu4C5Y7gxXjB1O60TYoUQl2Jtiy2RAOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kLQw45bs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A9FA606A31A
	for <linux-cifs@vger.kernel.org>; Thu, 24 Dec 2026 08:35:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kLQw45bs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 053571F000D9;
	Thu, 24 Dec 2026 08:35:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798101308;
	bh=tYzbx9kS7Cqm3GSgJ0p1Kj/Y+owZ6gHOqzwlMKfwxXY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kLQw45bs4ZW+UDoIkjjawYHbUPCVH1vPyIiO19X8jS+Vtwnx3InGsqkYFXg05I+wk
	 AEc8z7uxoYC28BbGMbxqLYNOae+fmWqkAaMt7ObsAQFpQdAkSzTJZd51ohWYSWATQc
	 PpXSIC7gPkTDCxh7wEKB0fKU+XKlufDYUM3UYP5cbB21QA6wLoxhRUluzSemgkXKMH
	 AJxJDjLxAZ7iw0w8SUPN7s37sGe9hZoEyIl+VqOCq6QBpbOfcQlfDzUceH78oTXfKp
	 2adwi+1BmPvfAFjz27zDRRyhRCwe3I+gY4haR+I856+Rsz7saCGgJjBkEwdOf/7/UK
	 a+UZGVooPFDOg==
Message-ID: <sashiko-outbox-287069@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] smb: client: fix ESTALE for open files that are reparse
 points
Reply-To: sashiko-reviews@lists.linux.dev
To: "Danish Khateeb" <danishkhateeb03@gmail.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261224081919.360041-1-danishkhateeb03@gmail.com>
References: <20261224081919.360041-1-danishkhateeb03@gmail.com>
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
Date: Thu, 24 Dec 2026 08:35:07 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] smb: client: race and lost update of reparse_tag in
  cifs_get_file_info()
--

commit 305d3f95b9cff89d1214e988e4bb54583dcb8ded
Author: Danish Khateeb <danishkhateeb03@gmail.com>

smb: client: fix ESTALE for open files that are reparse points

This commit sets data.reparse.tag to IO_REPARSE_TAG_INTERNAL when
cifs_get_file_info() has no symlink target, and copies the inode's existing
reparse_tag into fattr.cf_cifstag before calling cifs_fattr_to_inode().

> diff --git a/fs/smb/client/inode.c b/fs/smb/client/inode.c
> index 2027f951d0257..bca968f3de656 100644
> --- a/fs/smb/client/inode.c
> +++ b/fs/smb/client/inode.c

[ ... ]

> @@ -1052,6 +1055,7 @@ cifs_get_file_info(struct file *filp)
>  	 * revalidation.
>  	 */
>  	fattr.cf_uniqueid =3D CIFS_I(inode)->uniqueid;
> +	fattr.cf_cifstag =3D CIFS_I(inode)->reparse_tag;
>  	fattr.cf_flags |=3D CIFS_FATTR_NEED_REVAL;
>  	/* if filetype is different, return error */
>  	rc =3D cifs_fattr_to_inode(inode, &fattr, false);

[Severity: Medium]
Can this unlocked read of CIFS_I(inode)->reparse_tag race with concurrent
revalidation and overwrite a newer tag?

cifs_llseek() reaches cifs_get_file_info() without holding inode->i_lock,
while concurrent path-based revalidation updates cifs_i->reparse_tag inside
cifs_fattr_to_inode() under inode->i_lock:

CPU0                                CPU1
cifs_llseek()
  ...
  cifs_get_file_info()
    cf_cifstag =3D reparse_tag (old)
                                    cifs_revalidate_dentry_attr()
                                      ...
                                      cifs_fattr_to_inode()
                                        spin_lock(&inode->i_lock)
                                        cifs_i->reparse_tag =3D new
                                        spin_unlock(&inode->i_lock)
    cifs_fattr_to_inode()
      cifs_revalidate_cache()
      spin_lock(&inode->i_lock)
      cifs_i->reparse_tag =3D old     <-- overwrites new tag

Besides being a data race on cifs_i->reparse_tag, this loses the updated tag
so the next readdir sees a mismatch in reparse_inode_match() and invalidates
the open file's dentry.

Skipping the reparse_tag assignment inside cifs_fattr_to_inode() under
inode->i_lock via a CIFS_FATTR_* flag would avoid both the data race and the
lost update.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224081919.3600=
41-1-danishkhateeb03@gmail.com?part=3D1
