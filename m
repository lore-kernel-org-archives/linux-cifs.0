Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797915218;
	b=okrXwUmVTZKKHC8xhP9Vjzs1qkANb6Z4pe08q2iQHEy/nywiyll989f20vHp6HmD5G10
	 b9f/YKwcZunMs9bf6JwH67/hBZEl2qEpoWBWDboniVkkkkI422LuW8N+A8nbrVAaLPVpN
	 GDJlPGqrfyZHM8DoJHQtjqWB8k1OAx6PKq1WXdL/Hmc0fD46N3aTdhS0zzzThgQfsDHYg
	 HOeULfJcyaH4ItNfwf5FfeTeonG/IHGRIbg7neHBek45+XubQCxQb06jJBlVNA4G5L2q1
	 dH/SM+ouZmIbdVhEn3svjxFVVTKzeA/PpXaDTSW/QfViAFXBj+0eYRZXpK+uVO//1ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797915218;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=7z9tO5s0wFS4fY3PHI2h6G11UFZeMdK1K4jAa9pJSHA=;
	b=ROX54GJjt9cONgFj83hLxPMOExGWI1H5HM/YADmozp6D1zHEL9z8BIT7KapPk10zmiEL
	 umZJO13WBxdJwsNwonk95Ra3Kx67xwx7+7tx3vgapvaaB1t2iBXL6LFlQQAzETEN4qC+/
	 eeXep/NxTVWFAs1v4G5ieaFUlALSXkFR3D36NlyMhx+6htV2B2LEt6RR8P7qJIKoOTWik
	 16kp9Eo08Xg1nff+qfcB3rx15pbiWLJM4jLpA8lUn/CFqyKi8CqJPttEt/1/qPLSxSHhN
	 YpcreCr9D9iGnPfHDKAWtaj84r7u0r1iUUWT3M1uOIILgp8fxHqdr+ZYxxZFFN9q8Iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EQENmhBK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4718606A31A
	for <linux-cifs@vger.kernel.org>; Tue, 22 Dec 2026 04:53:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EQENmhBK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 41DE81F000D9;
	Tue, 22 Dec 2026 04:53:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797915218;
	bh=7z9tO5s0wFS4fY3PHI2h6G11UFZeMdK1K4jAa9pJSHA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=EQENmhBKSJpKfI9NiI014r675Rl5UjFuoRZ4SxnVs2y39JE8cvzKHdry5SYp3gXYZ
	 PB9ZtcmiPOl5oIqXSq9P07QrFU2Rsz5gIw2CGkxBS08AcgwWaHKex0TjcvxE9tunr4
	 gsZhXc7pMWN9UbPt6C0xTcsSoUvvlEaABO2PeIVzzhIFHQ0Oi7OcPPKqrXj4WULzuW
	 iQoXiPPI1z5eFIaZnfShaqDDyeFEQdARrYV63jrNWQIwEygo8L63sbR7SxYxeHelJ+
	 A2AvF/fke5bYUYXh+NzEhvZdclIVo9MmBKXk1QNInzXDgsQD6+wI9dQ0sc0p1vHdEO
	 GJdltujanAQlw==
Message-ID: <sashiko-outbox-283769@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 1/1] ksmbd: strip NFS mode ACEs from non-POSIX SDs to
 block SUID injection
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hyeonwoo So" <sid753855@gmail.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261222043850.2458-2-sid753855@gmail.com>
References: <20261221051409.1009-1-sid753855@gmail.com>
 <20261222043850.2458-1-sid753855@gmail.com>
 <20261222043850.2458-2-sid753855@gmail.com>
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
Date: Tue, 22 Dec 2026 04:53:37 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] ksmbd: setting KSMBD_ACL_ABSENT in parse_dacl() wipes ACLs
  and alters NTACL
- [Medium] ksmbd: non-POSIX SMB2_SET_INFO without DACL_SECINFO bypasses
  EOPNOTSUPP
- [Medium] ksmbd: parse_dacl() NFS mode ACE strip bypassed by extra
  subauths or ACE types
--

commit be8820279f11a0193856f2656a3b9d3621615d2c
Author: Hyeonwoo So <sid753855@gmail.com>

ksmbd: strip NFS mode ACEs from non-POSIX SDs to block SUID injection

This commit threads posix_ctxt from smb2_open() into parse_sec_desc() and
parse_dacl() so non-POSIX creates ignore and strip ACCESS_ALLOWED
sid_unix_NFS_mode ACEs instead of applying their mode bits or storing them
in security.NTACL.  On the create path in set_info_sec(), it clears
cf_posix_mode instead of returning -EOPNOTSUPP.

> diff --git a/fs/smb/server/smbacl.c b/fs/smb/server/smbacl.c
> index 25a7e3c5e664e..cc91c081821fa 100644
> --- a/fs/smb/server/smbacl.c
> +++ b/fs/smb/server/smbacl.c

[ ... ]

> @@ -499,7 +502,31 @@ static int parse_dacl(const struct mnt_idmap *idmap,
>  				((acl_mode & 0700) >> 6) | 0004;
>  		}
>  	}
> -	if (fattr->cf_posix_mode) {
> +	/*
> +	 * On non-POSIX creates, strip NFS mode ACEs from sd so
> +	 * ksmbd_sd_encode() does not persist them in security.NTACL.
> +	 * Only ACCESS_ALLOWED ACEs with exactly 3 sub-authorities are
> +	 * stripped; ACCESS_DENIED NFS mode ACEs used by modefromsid
> +	 * clients are left intact.
> +	 */
> +	if (!posix_open && fattr->cf_posix_mode) {
> +		unsigned int j =3D 0;
> +
> +		for (i =3D 0; i < sd->num_aces; i++) {
> +			if (sd->aces[i].type =3D=3D ACCESS_ALLOWED &&
> +			    sd->aces[i].sid->num_subauth =3D=3D 3 &&
> +			    !compare_sids(sd->aces[i].sid,
> +					  &sid_unix_NFS_mode))
> +				continue;
> +			if (j !=3D i)
> +				sd->aces[j] =3D sd->aces[i];
> +			j++;
> +		}

[Severity: Medium]
Can a non-POSIX client bypass this filter by sending a sid_unix_NFS_mode
ACE with four or more sub-authorities or a different plain ACE type?

Both the cf_posix_mode check earlier in parse_dacl() and this stripping
loop only match ACCESS_ALLOWED ACEs with num_subauth =3D=3D 3.  An
ACCESS_ALLOWED ACE carrying S-1-5-88-3-04755-0 (num_subauth =3D=3D 4) or
another plain ACE type accepted by ksmbd_sd_decode(), such as
ACCESS_ALLOWED_CALLBACK_ACE_TYPE, leaves cf_posix_mode false, bypasses
stripping on create and -EOPNOTSUPP on SMB2_SET_INFO, and is stored
verbatim in security.NTACL.

On SMB2_QUERY_INFO, build_sec_desc() returns those ACEs verbatim, where
cifs.ko modefromsid matches num_subauth >=3D 3 regardless of ACE type and
applies sub_auth[2] & 07777, and smb_inherit_dacl() propagates them to
children.  Persisted num_subauth >=3D 4 ACCESS_ALLOWED ACEs also match the
prefix-only compare_sids(&sid_unix_NFS_mode, ace->sid) check in
smb_check_perm_dacl().

> +		sd->num_aces =3D j;
> +		if (!j)
> +			sd->dacl =3D KSMBD_ACL_ABSENT;
> +	}

[Severity: Medium]
Does setting sd->dacl to KSMBD_ACL_ABSENT when all ACEs are stripped wipe
inherited POSIX ACLs and skip parent security.NTACL inheritance on create?

When a non-POSIX SMB2_CREATE supplies an SMB2_CREATE_SD_BUFFER whose DACL
contains only ACCESS_ALLOWED sid_unix_NFS_mode ACEs, stripping them leaves
sd->dacl as KSMBD_ACL_ABSENT with cf_acls and cf_dacls NULL.  In
set_info_sec(), store_sd then becomes false because type_check is true,
yet ksmbd_vfs_remove_acl_xattrs() still deletes the POSIX ACLs inherited
by smb2_open() from the parent directory.

Because smb2_create_sd_buffer() returns 0 instead of -ENOENT, smb2_open()
also skips smb_inherit_dacl() and default ACL/SD creation, leaving the new
file without inherited POSIX ACLs or a security.NTACL.

[ ... ]

> @@ -1478,7 +1507,7 @@ int set_info_sec(struct ksmbd_conn *conn, struct ks=
mbd_tree_connect *tcon,
>  	fattr.cf_gid =3D INVALID_GID;
>  	fattr.cf_mode =3D inode->i_mode;
> =20
> -	rc =3D parse_sec_desc(idmap, pntsd, ntsd_len, &fattr, &sd);
> +	rc =3D parse_sec_desc(idmap, pntsd, ntsd_len, &fattr, &sd, posix_open);
>  	if (rc)
>  		goto out;
>  	if (fattr.cf_posix_mode && !dacl_requested) {
> @@ -1486,8 +1515,11 @@ int set_info_sec(struct ksmbd_conn *conn, struct k=
smbd_tree_connect *tcon,
>  		fattr.cf_mode =3D inode->i_mode;
>  	}
>  	if (fattr.cf_posix_mode && !posix_open) {
> -		rc =3D -EOPNOTSUPP;
> -		goto out;
> +		if (!type_check) {
> +			rc =3D -EOPNOTSUPP;
> +			goto out;
> +		}
> +		fattr.cf_posix_mode =3D false;
>  	}

[Severity: Medium]
On a non-POSIX SMB2_SET_INFO request that omits DACL_SECINFO, does
clearing fattr.cf_posix_mode before the !posix_open check bypass
-EOPNOTSUPP after parse_dacl() has already mutated sd and built POSIX
ACLs?

If a non-POSIX client sends SMB2_SET_INFO with only OWNER_SECINFO and a
wire DACL containing an ACCESS_ALLOWED sid_unix_NFS_mode ACE, parse_dacl()
strips the ACE and, when no ACEs remain, sets sd->dacl =3D KSMBD_ACL_ABSENT
while leaving DACL_AUTO_INHERITED and DACL_PROTECTED in sd->control.
Because !dacl_requested clears fattr.cf_posix_mode first, the !type_check
return of -EOPNOTSUPP is skipped, store_sd stays true, existing POSIX ACLs
are removed, and the DACL-absent SD is written to security.NTACL, where
smb_check_perm_dacl() treats sd->dacl !=3D KSMBD_ACL_PRESENT as allow-all.

If Windows ACEs follow the NFS mode ACE in that same request, parse_dacl()
no longer returns early and populates fattr.cf_acls and fattr.cf_dacls, so
set_info_sec() applies unrequested POSIX ACLs via set_posix_acl().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222043850.2458=
-1-sid753855@gmail.com?part=3D1
