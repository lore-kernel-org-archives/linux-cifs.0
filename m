Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798205023;
	b=LMFVC3sIjkuVs6CZmhiV2AHZ2YEYWO0N4CSrBjAYmrQKx6xkUy3DbhBv6Sg91beSIheY
	 NMsNHsNuHkiGR6Xb+pqm75ameOcM2Vdq9UuK8fZ9lBITKmWp+PB+oKkvJQiC3s3EsHTdg
	 4MG8WDcGZIE/Z+ZpcjpbFI6nbvT4LehnsU2W58IgSPSPG2WquViR99S0xwUIM5xfJ5ssz
	 0W3+6sip2roEXt4JwDKiXEdukdR0flLVTNT6RxeAziKXTqR4lt7lebOLAvij8FNBlFSWf
	 0bZz+ubdp7vSNEBBGxSTwL8y86tWl2TMITJB/yhEgjrpJn2dX5J+Fpv033oUNsixwIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798205023;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ekY4hjbqjaezLHJvkZbWumtn35KZcCvf8M+z7MFbGn0=;
	b=iQy0c5//DcZgIZzir29wlj3dU7snGbem4yV4VBJmvmENqvSDDMmXKigk0GOalyme7kMT
	 L5v4arbHGK+hdG7eX3eh6DfokAl5AYGr1YQJlqBeYxZaTMkj+bi/hwu+aTMhbDPtAAb6C
	 uaBAJVZLsag0z+oayHnR21+K5gfWfw+Vr5EpK8VLG3gzZ+q0jG2rq/U0Ye73ijZVhQQdt
	 q+aK2sZ7xJeIv9isAc1w8JLo9Voof+HaR3b/HPgsG25klsgaXoipKSx2P9isxOd9+A7Vr
	 feCJ/+rYScH0KHJePviLt3pVuGQ9hSzM0RimdwyNW3C5Qi2y4A6T9UY6eMGVfdx1/tA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tz6Jzqok;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AE59606A31A
	for <linux-cifs@vger.kernel.org>; Fri, 25 Dec 2026 13:23:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tz6Jzqok
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 904DF1F000DA;
	Fri, 25 Dec 2026 13:23:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798205022;
	bh=ekY4hjbqjaezLHJvkZbWumtn35KZcCvf8M+z7MFbGn0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Tz6Jzqoky4iPLNgOz4oJEPmKdR4JP39g4nv+4vLoQ3aEjR18HuH2UJyBsxAD7PnYR
	 gSdPD+sAaYcwlizi52qIp1EZGTGb1dYZD2tHoUDHP5jEQV1kDW9bolXVo4/L5TN31R
	 GAGnBjKtwZoQfAwx9AZEEmA85n035K7zCn5JJqOxqdPokYUMn/odwKQpviKxRCKfAi
	 Dqda9lIIZujDoxLjG+2ZJtArvTSeSXbZV1WFuz30k0RKtiXP9yQDGMBUXNkZEHwAmn
	 QDLCKLKQWYd62XS23Pa+mWDOCGgQeQeP02X5OkEixWks3ENZPBjyXhT4oxKdLINV4J
	 jsquhC7vyPekA==
Message-ID: <sashiko-outbox-288271@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 1/2] ksmbd: count group ACEs in DACL order for
 MAXIMUM_ALLOWED
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hasan Flayyih Abdullah" <fleyah33x@gmail.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261225130417.165342-1-fleyah33x@gmail.com>
References: <20261225130417.165342-1-fleyah33x@gmail.com>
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
Date: Fri, 25 Dec 2026 13:23:42 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] ksmbd: smb2_open() emits non-zero MaximalAccess with
  STATUS_ACCESS_DENIED
- [Low] ksmbd: smb_check_perm_dacl() omits owner rights in grp_granted
  FILE_EXECUTE
--

commit 356c42dd43377d0e40e9360f0cf54ac8d1c05853
Author: Hasan Flayyih Abdullah <fleyah33x@gmail.com>

ksmbd: count group ACEs in DACL order for MAXIMUM_ALLOWED

This commit counts Unix group ACEs in DACL order for MAXIMUM_ALLOWED
requests in smb_check_perm_dacl(), limits the resulting rights and MxAc
queries against VFS permissions in smb2_open(), and reports refused MxAc
queries via QueryStatus instead of failing the open.

> diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
> index 45d4807287756..d5af1c6aae088 100644
> --- a/fs/smb/server/smb2pdu.c
> +++ b/fs/smb/server/smb2pdu.c

[ ... ]

> @@ -5262,12 +5416,38 @@ int smb2_open(struct ksmbd_work *work)

[ ... ]

>  		if (maximal_access_ctxt) {
>  			maximal_access =3D FILE_MAXIMAL_ACCESS_LE;
>  			rc =3D smb_check_perm_dacl(conn, &path, &maximal_access,
>  						 0, sess->user->uid,
>  						 ksmbd_user_authenticated(sess->user),
>  						 false);
> +			if (rc =3D=3D -EACCES || (!rc && !maximal_access)) {
> +				/*
> +				 * The parent or the POSIX ACL may have granted
> +				 * this open's rights, which the query does not
> +				 * count. Report that the query failed, do not
> +				 * fail the open.
> +				 */
> +				maximal_refused =3D true;
> +				maximal_access =3D 0;
> +				rc =3D 0;
> +			}
>  			if (rc)
>  				goto err_out;

[ ... ]

> @@ -5904,7 +6093,7 @@ int smb2_open(struct ksmbd_work *work)
>  	if (maximal_access_ctxt) {
>  		struct create_context *mxac_ccontext;
> =20
> -		if (maximal_access =3D=3D 0)
> +		if (maximal_access =3D=3D 0 && !maximal_refused)
>  			ksmbd_vfs_query_maximal_access(idmap,
>  						       path.dentry,
>  						       &maximal_access);
> @@ -5914,6 +6103,9 @@ int smb2_open(struct ksmbd_work *work)
>  		create_mxac_rsp_buf(rsp->Buffer +
>  				le32_to_cpu(rsp->CreateContextsLength),
>  				le32_to_cpu(maximal_access));
> +		if (maximal_refused)
> +			((struct create_mxac_rsp *)mxac_ccontext)->QueryStatus =3D
> +				STATUS_ACCESS_DENIED;
>  		le32_add_cpu(&rsp->CreateContextsLength,
>  			     conn->vals->create_mxac_size);
>  		iov_len +=3D conn->vals->create_mxac_size;

[Severity: Low]
Can smb2_open() emit a non-zero MaximalAccess alongside
QueryStatus =3D STATUS_ACCESS_DENIED if a security descriptor is stored
concurrently?

When req->DesiredAccess includes FILE_MAXIMAL_ACCESS_LE and the file
initially has no stored NT ACL, the two unlocked smb_check_perm_dacl()
calls can race with set_info_sec():

CPU0                                  CPU1
smb2_open()
  smb_check_perm_dacl(..., &daccess)
    no SD xattr -> daccess keeps
    FILE_MAXIMAL_ACCESS_LE
                                      set_info_sec()
                                        ksmbd_vfs_set_sd_xattr()
  smb_check_perm_dacl(..., &maximal_access)
    -EACCES -> maximal_refused =3D true
  if (daccess & FILE_MAXIMAL_ACCESS_LE)
    ksmbd_vfs_query_maximal_access(...)
    maximal_access =3D daccess          <-- overwrites 0
  create_mxac_rsp_buf(..., maximal_access)
  QueryStatus =3D STATUS_ACCESS_DENIED

Because the daccess & FILE_MAXIMAL_ACCESS_LE block unconditionally sets
maximal_access =3D daccess without checking or clearing maximal_refused,
the MxAc response reports STATUS_ACCESS_DENIED with a non-zero
MaximalAccess mask instead of 0.  Guarding the maximal_access =3D daccess
assignment with !maximal_refused (or passing 0 to create_mxac_rsp_buf()
when maximal_refused is set) would keep the response consistent.

> diff --git a/fs/smb/server/smbacl.c b/fs/smb/server/smbacl.c
> index 75ad9a6148fd7..eec7d9e75ae66 100644
> --- a/fs/smb/server/smbacl.c
> +++ b/fs/smb/server/smbacl.c

[ ... ]

> @@ -1263,41 +1268,52 @@ int smb_check_perm_dacl(struct ksmbd_conn *conn, =
const struct path *path,

[ ... ]

>  	if (maximal) {
> +		access_bits &=3D GENERIC_ALL_FLAGS;
>  		if (is_owner && !owner_rights)
> -			access_bits |=3D READ_CONTROL | WRITE_DAC |
> -				FILE_READ_ATTRIBUTES | DELETE;
> +			/* A deny ACE does not take these two from the owner */
> +			implied =3D READ_CONTROL | WRITE_DAC |
> +				  ((FILE_READ_ATTRIBUTES | DELETE) & ~denied);
>  		access_bits &=3D ~denied;
> +		access_bits |=3D implied;
>  		/* An object deny ACE could deny the parent's rights */
>  		if (!open_max && obj_deny)
>  			access_bits =3D 0;
>  		if ((raw_daccess & FILE_GENERIC_EXECUTE_LE) &&
> -		    S_ISREG(d_inode(path->dentry)->i_mode) &&
> -		    (access_bits & GENERIC_READ_FLAGS) =3D=3D GENERIC_READ_FLAGS)
> -			access_bits |=3D FILE_EXECUTE;
> +		    S_ISREG(d_inode(path->dentry)->i_mode)) {
> +			if ((access_bits & GENERIC_READ_FLAGS) =3D=3D
> +			    GENERIC_READ_FLAGS && !(denied & FILE_EXECUTE))
> +				access_bits |=3D FILE_EXECUTE;
> +			if ((grp_granted & GENERIC_READ_FLAGS) =3D=3D
> +			    GENERIC_READ_FLAGS && !(grp_denied & FILE_EXECUTE))
> +				grp_granted |=3D FILE_EXECUTE;
> +		}
>  		granted =3D requested | access_bits;
>  	} else if (!obj_deny) {

[Severity: Low]
Should the grp_granted check for FILE_EXECUTE synthesis also account for
the owner's implied rights?

For an owner without an OWNER RIGHTS ACE, access_bits already includes
implied (READ_CONTROL and FILE_READ_ATTRIBUTES) when tested against
GENERIC_READ_FLAGS, whereas grp_granted is tested alone.  If a regular
file's DACL has no ACE for the owner, Everyone, or Authenticated Users
and grants FILE_READ_DATA | FILE_READ_ATTRIBUTES | FILE_READ_EA |
SYNCHRONIZE (without READ_CONTROL or FILE_EXECUTE) to the owner's Unix
group, grp_granted does not get FILE_EXECUTE.

On the no-matching-SID fallback (which combines READ_CONTROL | WRITE_DAC
with grp_granted) and the POSIX ACL fallback (which combines implied with
grp_granted), the final mask then has all of GENERIC_READ_FLAGS except
FILE_EXECUTE, causing an owner's FILE_MAXIMAL_ACCESS_LE |
FILE_GENERIC_EXECUTE_LE open to fail with -EACCES.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225130417.1653=
42-1-fleyah33x@gmail.com?part=3D1
