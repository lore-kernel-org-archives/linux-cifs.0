Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797913995;
	b=qSRt6klEhDQNdGl+/hbkJD0QFztk0SyLM3IS7qP1WMxE3fLaQDVYDAh8HV9fRbBX6wF/
	 PhzCrpNN3aSDTG12wmnVGozRxtlrJcHeYCHqMODlud0un+2CBC7oUIqVni/VCALM+fMpi
	 YOYbpgQXYJfInAs5OHZSiGIhD1OyJJz5T4CRk4yYyG5zRS8dAEPsEpPC36iXdIdfxuV4d
	 rgcjTjihpOj1H6nLwEZJScU5nQQo0KloYVTLO2/VSgbmRXKNILS+Nn0QAL8sU1vvVnBFE
	 9gvjkV9kU5A85oFUpya2/Ih3RnZCN1uC2kiIduIqgTm8ndZzyXNjDRCo6A5+62sXt0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797913995;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=wi42LN3w0k9w6zdfrnAM3DpmFEoJW/U32aPshKT+YT0=;
	b=xDo3N6yeI1vIpWxR8vUM5Z/nDgGZF0iH2HV+sDza4qKOtYXiXQpQJzzSYVvahEeSEYzm
	 EaqXNyXDQfptxVWa9nJ1kUvCW3W+9mAZ4rnNLB2kxAtNwCEshRO+WVT9tm+ZCAQrc6of/
	 +9Y+G8bUkTg9SSQTeCibYl66bk8cjdDnEoeNpnhXAkr4TAU6g9lGZIwDcc+HgtYiEJAzE
	 I9y3YDBJ5yulwo5PL4rO6PR2B1GxeWUBwvhnGJWg3zmxN1hL5W8fJ/JCX2I6e7q8qckv7
	 9wMHeik0I7K4XKl2zf+ejcgL50rii7oFhwt9rWzwibtgc06dJJbiitM8yHH2Zj1IbNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HbmYyvN5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89054606A31A
	for <linux-cifs@vger.kernel.org>; Tue, 22 Dec 2026 04:33:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HbmYyvN5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 39DF71F000D9;
	Tue, 22 Dec 2026 04:33:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797913995;
	bh=wi42LN3w0k9w6zdfrnAM3DpmFEoJW/U32aPshKT+YT0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HbmYyvN5nb3oIglhk0Gmh0nwS669xtayQNsS3o26fm/bTx+TKiBPtZBrAaLVGerMd
	 aF3sKj+i8CQ3VmqT9ZCD+CqBUPhUcaKcdmMX2tR7K/7Im8owt9CrD+R6TvB4/8zxGD
	 bBd5QEgAyh6v3SKHnOW+YJIT3vqpbdsr6LHaGi8F2sWEoVFWnVNQwYt8gDN9URif6l
	 X7e4uJt5ijrPbni/uKHRcmroDj5vJ44WP83XPEbpus38LNvfJ7mDUA8Z5J0g6vHD//
	 Em072viLY46S1pUl5qHMdbaH4DQZ2MxG3ljqkNPGTAABkUoxCHzKzAvzIQfVTPg0mD
	 tW6K2eZ894RTg==
Message-ID: <sashiko-outbox-283764@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 1/1] ksmbd: strip NFS mode ACEs from non-POSIX SDs to
 block SUID injection
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hyeonwoo So" <sid753855@gmail.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261222041916.900-2-sid753855@gmail.com>
References: <20261221051409.1009-1-sid753855@gmail.com>
 <20261222041916.900-1-sid753855@gmail.com>
 <20261222041916.900-2-sid753855@gmail.com>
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
Date: Tue, 22 Dec 2026 04:33:14 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] ksmbd: NFS-mode-only SD_BUFFER wipes POSIX ACLs and skips
  inheritance
- [Medium] ksmbd: non-POSIX SET_INFO without DACL_SECINFO persists
  stripped SD
- [Medium] ksmbd: parse_dacl() misses num_subauth > 3 and other NFS mode
  ACE types
--

commit dcdeb6d937342e961d3030b87915c99fce5ba877
Author: Hyeonwoo So <sid753855@gmail.com>

ksmbd: strip NFS mode ACEs from non-POSIX SDs to block SUID injection

This commit threads posix_ctxt from smb2_open() into set_info_sec() and
parse_dacl(), ignores ACCESS_ALLOWED sid_unix_NFS_mode ACEs on non-POSIX
creates, and strips them from sd->aces[] before encoding security.NTACL.

> diff --git a/fs/smb/server/smbacl.c b/fs/smb/server/smbacl.c
> index 25a7e3c5e664e..cc91c081821fa 100644
> --- a/fs/smb/server/smbacl.c
> +++ b/fs/smb/server/smbacl.c

[ ... ]

> @@ -431,10 +432,12 @@ static int parse_dacl(const struct mnt_idmap *idmap,
>  		if (ace->type =3D=3D ACCESS_ALLOWED &&
>  		    ace->sid->num_subauth =3D=3D 3 &&
>  		    !(compare_sids(ace->sid, &sid_unix_NFS_mode))) {
> -			fattr->cf_mode =3D
> -				le32_to_cpu(ace->sid->sub_auth[2]);
> +			if (posix_open) {
> +				fattr->cf_mode =3D
> +					le32_to_cpu(ace->sid->sub_auth[2]);
> +				nfs_mode_found =3D true;
> +			}
>  			fattr->cf_posix_mode =3D true;
> -			nfs_mode_found =3D true;

[Severity: Medium]
Can a non-POSIX client still persist sid_unix_NFS_mode ACEs in security.NTA=
CL
using num_subauth > 3 or another plain ACE type?

Both this check and the compaction pass below match only ACCESS_ALLOWED ACEs
with num_subauth =3D=3D 3.  ksmbd_sd_decode() accepts num_subauth up to 15 =
and
other plain ACE types (such as ACCESS_ALLOWED_CALLBACK_ACE_TYPE or
SYSTEM_AUDIT_ACE_TYPE), so an ACE like S-1-5-88-3-04755-0 bypasses both
stripping on SMB2_CREATE and -EOPNOTSUPP on SMB2_SET_INFO.

Persisted ACEs of this form are propagated to children by smb_inherit_dacl()
and honored by cifs.ko modefromsid mounts (which check num_subauth >=3D 3
without filtering ACE type) to set SUID/SGID/sticky bits.  An unstripped
ACCESS_ALLOWED ACE with num_subauth >=3D 4 also still matches
compare_sids(&sid_unix_NFS_mode, ace->sid) in smb_check_perm_dacl().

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
> +		sd->num_aces =3D j;
> +		if (!j)
> +			sd->dacl =3D KSMBD_ACL_ABSENT;
> +	}
> +	if (nfs_mode_found) {
>  		ret =3D 0;
>  		goto out;
>  	}

[Severity: Medium]
When a non-POSIX create sends an SD_BUFFER containing only NFS mode ACEs,
does setting sd->dacl to KSMBD_ACL_ABSENT wipe inherited POSIX ACLs and
skip inheritance?

With j =3D=3D 0, sd->dacl becomes KSMBD_ACL_ABSENT and fattr->cf_acls and
fattr->cf_dacls remain NULL.  In set_info_sec(), store_sd becomes false
because type_check is true, yet ksmbd_vfs_remove_acl_xattrs() still deletes
the filesystem-inherited POSIX ACLs and set_info_sec() returns 0.

Back in smb2_open(), smb_inherit_dacl(), ksmbd_vfs_set_init_posix_acl(),
and fallback SD generation only run when smb2_create_sd_buffer() returns
-ENOENT.  Returning 0 skips all of them, leaving the new file with neither
POSIX ACLs nor a security.NTACL xattr.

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
Can a non-POSIX SMB2_SET_INFO without DACL_SECINFO bypass the -EOPNOTSUPP
check and overwrite security.NTACL with a DACL-absent SD?

When smb2_set_info_sec() calls set_info_sec() with type_check=3Dfalse,
posix_open=3Dfalse, and dacl_requested=3Dfalse (such as OWNER_SECINFO),
parse_dacl() still runs the stripping pass and falls past if (nfs_mode_foun=
d).
Because fattr.cf_posix_mode is cleared on !dacl_requested before the
!posix_open check, -EOPNOTSUPP is skipped.

If the DACL held only NFS mode ACEs, sd->dacl is set to KSMBD_ACL_ABSENT
while stale DACL_PROTECTED/DACL_AUTO_INHERITED bits remain in sd->control.
With type_check=3Dfalse, store_sd stays true and writes that SD to
security.NTACL, causing smb_check_perm_dacl() to skip Windows DACL checks
and build_sec_desc() to report a NULL DACL (full access to Everyone).

If Windows ACEs follow the NFS mode ACE, falling through parse_dacl() also
populates fattr.cf_acls and fattr.cf_dacls and applies them via
set_posix_acl() even though DACL_SECINFO was not requested.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222041916.900-=
1-sid753855@gmail.com?part=3D1
