Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797396637;
	b=lr40Pm+x5TrTHo1B/qbZc92olPePtDy5ak1k1yZBa6hoZDcw1c9SAyW24OdY4P7cE1kL
	 ZU6Ou3gVhRnfw5ieoPU+krBBAwFNRphZXtrpwWY/j7y9E6rvIk0eXX3Emin2WT9Fqd8ZZ
	 WNm/P4FDEMzDUeGU7Zz4ugHOMtfUkRNhj/V1cMYgdGWtK2gw8dX3U5i/u8vNHcZdha0Q3
	 WPg465RgQagSP/UHogXVallyxb/A6YHhm521a0s2Bp8vulaRywNyoyi7DvegU6uUcof6c
	 JaRqg0Eoo6GMB2x9Ywfbx6fUt7m/JWOFUEYli+cgsaB1HH2i5SRteCPcGMCRmYQH1Zg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797396637;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=mEfr13OkgWlFMXLKt7yDqC45JAmcJPp1y91Hg/1RWyM=;
	b=LXTjQn4sOXQ8TtH8DNlGVffTW3X4lbVuGSI34EW422KmrjDfYJ0vXPnGRuA5rn3nOgar
	 uBy8940R83JtauvCQkeizsqlb9fRSqSR5LYJeCeQeBk/Z2zdSp4s8DOlokF2m++oBefEB
	 taGuZKBPEhqst2GeoTkTsgEeKYN/r8gAz1mIexvTCvx304IgmTuZQC8UEeCZ4fgC79msE
	 aDT25+QH63QGSGf1o20vindF+ewWHyxWTouWkFU4bOa4fjhplPTZJR3RIaUUitFNNb42j
	 HZ9WZIRmW2cXj04r8Mb7I6+HwB98W0ydcktyRyDfy/sPj+qrAfxzWqHJ6yBNbg1f/Zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CX4m5iUT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBF28606A31D
	for <linux-cifs@vger.kernel.org>; Wed, 16 Dec 2026 04:50:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CX4m5iUT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 48F8C1F00936;
	Wed, 16 Dec 2026 04:50:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797396637;
	bh=mEfr13OkgWlFMXLKt7yDqC45JAmcJPp1y91Hg/1RWyM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CX4m5iUT21J8VQz/3I6XenyGCBJGihN/jJVOIv/oxt7OO3l8sIVmqCHG4maYaT/76
	 W97YA/RDRnfTESYf+USDf+Yf7rVSstsN0ZEsuesyMC7G1LwTW3izzJS4/YVy+YOPkl
	 eMRSRh751w6/K3V17QCBcicUbVTa7mDEa4ZxxYenEEgrj79Xv4sXOeRb8M3NcYsqHx
	 LVBpU9pJ7R4p+FtXPr3o6LYdDsnQ7UcCkoRyfCalcLiaQ41GR3Qg8uwcGQuDG4eDeZ
	 KlL81Sb541ujKoVfnfaqwnd+6vrm44KSu2CnMk+6IIF4uHY7mHO/W+ipr+t59KlqdE
	 QkSwK78Y446UQ==
Message-ID: <sashiko-outbox-272100@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH RESEND 11/29] ksmbd: fetch xattr data after a
 zero-length size probe
Reply-To: sashiko-reviews@lists.linux.dev
To: ChenXiaoSong <chen.xiaosong@linux.dev>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261216044016.zwEMjke07KF6rNMNCO8Zj_-XQST20l-b11VknfYkvk8@z>
References: <cover.1797337087.git.tanze@kylinos.cn>
 <20261216044016.zwEMjke07KF6rNMNCO8Zj_-XQST20l-b11VknfYkvk8@z>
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
Date: Wed, 16 Dec 2026 04:50:36 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] ksmbd: return early on zero-length probe in ksmbd_vfs_getxattr()
- [Low] ksmbd: missing Fixes trailer for ksmbd_vfs_getxattr()
  zero-length probe fix
--

commit 066b7fa89408c72b959e54f43455cebcb50530b5
Author: Ze Tan <tanze@kylinos.cn>

> ksmbd: fetch xattr data after a zero-length size probe
>
> Pass a nonzero buffer length to the second getxattr call. A value that
> grows from zero bytes must be copied or return an error.
>
> In the backing directory, alternate between empty and nonempty
> values while a POSIX client reads user.flip on the same file.
>
>   $ touch ea-test
>   $ for i in $(seq 1000); do
>   >   setfattr -n user.flip -v "" ea-test
>   >   setfattr -n user.flip -v abc ea-test
>   > done
>
> Successful reads should return either zero bytes or exactly abc.
> A growth race may also cause the read to fail.
>
> Signed-off-by: Ze Tan <tanze@kylinos.cn>

[Severity: Low]
This fixes a bug in ksmbd_vfs_getxattr() introduced by f44158485826
("cifsd: add file operations").  Should this include:

  Fixes: f44158485826 ("cifsd: add file operations")

> diff --git a/fs/smb/server/vfs.c b/fs/smb/server/vfs.c
> index a619d4349b094..eb9358082b92a 100644
> --- a/fs/smb/server/vfs.c
> +++ b/fs/smb/server/vfs.c
> @@ -975,7 +975,7 @@ ssize_t ksmbd_vfs_getxattr(const struct mnt_idmap *id=
map,
>  		return -ENOMEM;
> =20
>  	xattr_len =3D vfs_getxattr(idmap, dentry, xattr_name,
> -				 (void *)buf, xattr_len);
> +				 buf, max_t(ssize_t, xattr_len, 1));
>  	if (xattr_len > 0)
>  		*xattr_buf =3D buf;
>  	else

[Severity: Low]
Can ksmbd_vfs_getxattr() return early when xattr_len <=3D 0 instead of
passing max_t(ssize_t, xattr_len, 1) to the second vfs_getxattr() call?

When ksmbd_vfs_xattr_len() returns 0, *xattr_buf is already NULL and there
is no payload to copy.  Returning early matches ksmbd_vfs_listxattr(),
avoids a 1-byte kmalloc() and second vfs_getxattr() on empty xattrs, and
avoids failing with -ERANGE if the value grows past 1 byte between calls.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216044006.VPVQ=
LxpsST65r7VJlvhaIw2EBxgopvfRtiy2MboG_CI@z?part=3D11
