Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798039539;
	b=3qlrhyz370Aia9K7KnMbIb1FNBilb0Ox2L9DAplqKhtnch7a+1U6ltkKf6SRUguFbXXD
	 M4OVznM0oqhdPSZTmbhts36s5SuGxs6dQgT1HswGODTlcnkN6/l8mJPnUudaAJ3wtBM9o
	 KuGMi5rsPqr9uOA8vV0Pxe+gJwUK8eLGK9o6Z1jZhL2MhVjcR+PrAIYmesPLYyzeFvAcQ
	 7RelKMfcYwdnqHajx9JxZkWdEEyqMjzqApcwaLRgQkQ0RHAbLrMqOKemfNztWvKVtIaC0
	 6EXrkQr6h/5oUysHnBpx0viCgEXdFSd705Ir2ceruFuFSo9V4gVGlbu3dvba0rFpd/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798039539;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=WH83uvYeG/V8aS3Phty5a9Uyyl2uME5w4V9Y7mjgdWE=;
	b=Vi4rrsXlig23x7RVK+Hw95yhPb8M0tCUCrUZYbvxNDHSyr47m/aE3dYJJGSz8a1HadYg
	 jnUS3AHWIBL61Ljjq1PgttPG41fgHkKPbY+D097IXpRbxikIwbj7Zbd9d0T46FZnGFu09
	 IAmt5M+lgOyVAcoc0qrUtnajFPlYPdd36HaNOQI/MDqEpgk6Cum9+YWkkZsnAniHLP7ZY
	 75fV1D5IpCsBgISTmKH/22E6DuLVgLOkQQ3gFfj4JJeAWmsdvccth4brSfxp84bNwI3aJ
	 DGodAhoUIFUuHcHQ/GiRB0jbo/0m7Iy9WNIK0OAG+38nj3divtGctyDPlT3jmNwJ8yA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZR4VQLe0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4108606A333
	for <linux-cifs@vger.kernel.org>; Wed, 23 Dec 2026 15:25:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZR4VQLe0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4D3D41F000D9;
	Wed, 23 Dec 2026 15:25:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798039539;
	bh=WH83uvYeG/V8aS3Phty5a9Uyyl2uME5w4V9Y7mjgdWE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZR4VQLe0TS3F88w04Nx6W7mz5S6hD9meWxRrHS+FJAIergRr5qTY5CFtk6O3WCMtJ
	 q3LQOLwUrSviko4t9J5MlwVDrtBNqHORUR53UlaBgMaTe/4EYqYZZEu9Lh2ugdjYTi
	 wASxr75NlOjfNyiicW09G43yCcq7g3TqYYlfJ1MCAvroaYR3DyG9VsifTDv3tmmiNL
	 /PWbO50meFijZwDktNcYYEerD9PU0l6RuTadsSciYMWwXIbYo+2CbLayw29gBg9zMt
	 yaYJrCVKTgBAZqWeZY5Ixgpa91kO2jDFJ8f8b1d7pPrAD9PehtEJ9/bbQW8dZu/a+8
	 yIGmN78W7aplA==
Message-ID: <sashiko-outbox-286339@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 1/2] ksmbd: count group ACEs in DACL order for
 MAXIMUM_ALLOWED
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hasan Flayyih Abdullah" <fleyah33x@gmail.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261223150423.1323-1-fleyah33x@gmail.com>
References: <20261223150423.1323-1-fleyah33x@gmail.com>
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
Date: Wed, 23 Dec 2026 15:25:38 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ksmbd: passing daccess as asked leaks VFS-denied rights in
  MxAc query
- [Low] ksmbd: zero-access overwrite hits inode_permission() before
  -EACCES
--

commit 087a8fc9963b7a58cc2740bd84cbb2875fe9fe46
Author: Hasan Flayyih Abdullah <fleyah33x@gmail.com>

ksmbd: count group ACEs in DACL order for MAXIMUM_ALLOWED

This commit counts allow and deny ACEs for the caller's Unix groups in DACL
order for MAXIMUM_ALLOWED opens and MxAc queries in ksmbd.  It adds
smb2_limit_max_access() to drop VFS-refused rights from the DACL result so
group grants do not fail the open or leak into the MxAc response.

> diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
> index 7539955cc294c..df6ebabf4dc7b 100644
> --- a/fs/smb/server/smb2pdu.c
> +++ b/fs/smb/server/smb2pdu.c
> @@ -3466,6 +3466,155 @@ static int smb2_create_open_flags(bool file_prese=
nt, __le32 access,

[ ... ]

> +static int smb2_limit_max_access(const struct mnt_idmap *idmap,
> +				 struct dentry *dentry, __le32 asked,
> +				 __le32 coptions, bool overwrite,
> +				 __le32 *daccess, bool *exec_read)
> +{

[ ... ]

> +	if (!(access & ~basic) && !need)
> +		goto out;

[ ... ]

> +	if (need || extra & FILE_WRITE_DESIRE_ACCESS_LE) {
> +		rc =3D inode_permission(idmap, inode, MAY_OPEN | MAY_WRITE);
> +		if (rc && need)
> +			return rc;

[Severity: Low]
Can a zero-access overwrite return the wrong error status here instead of
STATUS_ACCESS_DENIED?

When smb_check_perm_dacl() returns 0 with *pdaccess cleared (for example
due to a group deny-all ACE), an overwrite open enters this function with
access =3D=3D 0 and need =3D=3D MAY_WRITE.  Because need is non-zero, execu=
tion
skips the jump to out and calls inode_permission() with MAY_WRITE.

On an immutable inode or a read-only filesystem, inode_permission() returns
-EPERM or -EROFS, which smb2_open() maps to STATUS_SHARING_VIOLATION or
STATUS_UNEXPECTED_IO_ERROR instead of STATUS_ACCESS_DENIED.  Checking
!access before the need check would avoid the VFS call and return -EACCES.

[ ... ]

> @@ -5277,9 +5453,18 @@ int smb2_open(struct ksmbd_work *work)
>  			 * FILE_MAXIMAL_ACCESS_LE request sentinel instead of
>  			 * a real access mask.
>  			 */
> -			if (maximal_access =3D=3D FILE_MAXIMAL_ACCESS_LE)
> +			if (maximal_access =3D=3D FILE_MAXIMAL_ACCESS_LE) {
>  				ksmbd_vfs_query_maximal_access(idmap, path.dentry,
>  							       &maximal_access);
> +			} else if (!maximal_refused &&
> +				   smb2_limit_max_access(idmap, path.dentry,
> +							 daccess,
> +							 req->CreateOptions,
> +							 false, &maximal_access,
> +							 NULL)) {
> +				maximal_refused =3D true;
> +				maximal_access =3D 0;
> +			}

[Severity: Medium]
As reported by Namjae Jeon on v9 [1], does passing daccess as the asked
argument here still allow VFS-denied rights to leak into the MxAc response?

smb2_limit_max_access() excludes bits in asked from extra and keeps them
when inode_permission() fails.  Opening a mode 0555 directory whose DACL
grants FILE_ALL_ACCESS with FILE_WRITE_DATA_LE succeeds, yet leaves the
VFS-denied write bits in maximal_access.

FILE_EXECUTE_LE on a non-executable directory or write-only file can leak
the same way when in daccess, and split read/write POSIX ACLs make the
result depend on DesiredAccess.  Passing 0 as asked would limit
maximal_access strictly to what the VFS permits.

[1] https://lore.kernel.org/r/CAKYAXd9dxG3VnOw6vwPmy1vE5GY67P6nbcRmM-PQuQi_=
Ba75ZQ@mail.gmail.com

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223150423.1323=
-1-fleyah33x@gmail.com?part=3D1
