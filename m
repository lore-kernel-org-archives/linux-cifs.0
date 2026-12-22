Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797950904;
	b=fZzeujpvxO4qRKrjEfJcH1yZ/EWAmZxhYX7ebawMZ+Ds61rWu8+Ji3rVDEitJM470mqK
	 ITO9WnzsEJ9BvCVyFKP4oQZR5P1330nGBhIYe/nTgZCcYzCRqza4tU055Ka+3wIzMrDAM
	 fjllTuwtbekypGVA16E0EvCg96JFQp4UA8wbAheeG7Low+iAzspgTHRa4ZejtWtmgx8iF
	 1xLjI/hBUpRUu3gittmFXBFTTv3/jNZbe4p++VHebeMA0Ow9NVyyDftGBVKMnpOF02wD3
	 ieUxcZU5mbLnvmcxMPSShtL1bwQyRGkOYRchbJDEdKN+/tNnyE/vQOVoHFw5xXyWPHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797950904;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=g6ZLKOedZMMppPo3SLzLTIRhFa/+MEyGJsZc1hbpJLI=;
	b=mo06KwFmFkWBduX68XFd16cb6eqjO6rXgOn/OTcsIzCoAr/56aETmiCvijSBUDPuKiyR
	 xNpEkvVfWHjEBWkhH7jGxw4ScWzz0ZP0dDkVdS0crhsdWH7dbNBlZdov9j0pvLtcL2dTC
	 AFmEnEPIdHa0cD+rkuJlKsP8JPz3NFi/Gh8h0jLlI+2r+YJQpXwWl+pVOpIrN9A5IKcen
	 bYRgOfPS9BX8KNPPGCMNpeHWNzaykcw3UDwi78liPyv0jd+lFv7EFwZfZk1uSULsOlp7Q
	 zSMxg6mzsBulMFo+JzcfjJgD04Zamug/HESuANh7WcQWUJ3O+0Q8bCogajC/mEz1Ptg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JUazL30D;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 063DA606A31A
	for <linux-cifs@vger.kernel.org>; Tue, 22 Dec 2026 14:48:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JUazL30D
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AA2851F000D9;
	Tue, 22 Dec 2026 14:48:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797950903;
	bh=g6ZLKOedZMMppPo3SLzLTIRhFa/+MEyGJsZc1hbpJLI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JUazL30DHALRI5sl/2UB3CHSsI1Q4t5RZuY/MOStS5vHvDmREj9C60U7jbCHICGU1
	 oYPRaUrDkg0n45I/mYTMMww2/XeEHO09VqNXbY9GOSKWUxNH/DpG7gU1bWjOVTGUI0
	 COimIOZCW4Xsc6DqdORO8BGVAB+f21A6MeSsUMdtMLWFJB91JvpfMLvJoQA3NN3CVQ
	 JwAT1rTMTQvleKVTH5YiFsEaf6tWWepnuxsaNZm/+CYzlWVlaU6ABvCApEFhtNBrxA
	 oHD3TpDqrlsbEEhNBUF7Zq6Dp+MDwhvuvrKvuo+2kCMReG9egDYVIostGnWjS5teD0
	 5dFohlCudCxAQ==
Message-ID: <sashiko-outbox-284486@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 1/1] ksmbd: strip NFS mode ACEs from non-POSIX SDs
 to block SUID injection
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hyeonwoo So" <sid753855@gmail.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261222143048.508-2-sid753855@gmail.com>
References: <20261221051409.1009-1-sid753855@gmail.com>
 <20261222143048.508-1-sid753855@gmail.com>
 <20261222143048.508-2-sid753855@gmail.com>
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
Date: Tue, 22 Dec 2026 14:48:23 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] ksmbd: missing parse_sec_desc() prototype update in smbacl.h
  breaks build
- [High] ksmbd: missing smb2pdu.c changes leave strip_nfs_mode dead and
  SUID unfixed
- [Medium] ksmbd: parse_dacl() absent-DACL fallback wipes inherited
  POSIX ACLs
--

commit f9baa18aeec87dbc79d9050e019122b2b607be6e
Author: Hyeonwoo So <sid753855@gmail.com>

ksmbd: strip NFS mode ACEs from non-POSIX SDs to block SUID injection

This commit adds a strip_nfs_mode flag to parse_sec_desc() and
parse_dacl() to ignore and strip ACCESS_ALLOWED NFS mode ACEs from
security descriptors on non-POSIX creates.

> diff --git a/fs/smb/server/smbacl.c b/fs/smb/server/smbacl.c
> index 25a7e3c5e664e..277bf5a11ac14 100644
> --- a/fs/smb/server/smbacl.c
> +++ b/fs/smb/server/smbacl.c

[ ... ]

> @@ -499,7 +502,34 @@ static int parse_dacl(const struct mnt_idmap *idmap,
>  				((acl_mode & 0700) >> 6) | 0004;
>  		}
>  	}
> -	if (fattr->cf_posix_mode) {
> +	/*
> +	 * On non-POSIX creates, strip NFS mode ACEs from sd so
> +	 * ksmbd_sd_encode() does not persist them in security.NTACL.
> +	 * Only ACCESS_ALLOWED ACEs with exactly 3 sub-authorities are
> +	 * stripped; ACCESS_DENIED NFS mode ACEs used by modefromsid
> +	 * clients are left intact.  When stripping removes all ACEs,
> +	 * mark the DACL absent so set_info_sec() skips storing it.
> +	 */
> +	if (strip_nfs_mode && fattr->cf_posix_mode) {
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
> +		if (!j) {
> +			fattr->cf_posix_mode =3D false;
> +			sd->dacl =3D KSMBD_ACL_ABSENT;
> +		}
> +	}

[Severity: Medium]
As reported by Namjae Jeon on v8 [1], does marking sd->dacl absent here
still wipe inherited POSIX and NTACL permissions on newly created files?

When a non-POSIX create sends an SD_BUFFER containing only ACCESS_ALLOWED
NFS mode ACEs, parse_dacl() strips every ACE and returns 0 with cf_acls
and cf_dacls NULL.  set_info_sec() then skips storing security.NTACL, but
still calls ksmbd_vfs_remove_acl_xattrs() without installing replacements.

That removes the default POSIX ACLs just inherited by
ksmbd_vfs_inherit_posix_acl() in smb2_open(), and because set_info_sec()
returns 0 instead of -ENOENT, smb2_open() also skips smb_inherit_dacl().

If the stripped mode ACE was the only information in the SD, returning
-ENOENT before removing ACL xattrs lets smb2_open() take the usual
inheritance path; when owner or group is also set, skipping
ksmbd_vfs_remove_acl_xattrs() preserves the inherited POSIX ACLs.

[ ... ]

> @@ -772,7 +802,8 @@ static void set_mode_dacl(const struct mnt_idmap *idm=
ap,
> =20
>  /* Convert CIFS ACL to POSIX form */
>  int parse_sec_desc(const struct mnt_idmap *idmap, struct smb_ntsd *pntsd,
> -		   int acl_len, struct smb_fattr *fattr, struct ksmbd_sd **psd)
> +		   int acl_len, struct smb_fattr *fattr, struct ksmbd_sd **psd,
> +		   bool strip_nfs_mode)

[Severity: High]
Does adding strip_nfs_mode here break the build against smbacl.h?

fs/smb/server/smbacl.h still declares parse_sec_desc() with five
parameters, causing a conflicting types error when compiling smbacl.c.
Since parse_sec_desc() has no callers outside smbacl.c, the prototype can
either be updated in smbacl.h or removed and the function made static.

[ ... ]

> @@ -1478,7 +1510,8 @@ int set_info_sec(struct ksmbd_conn *conn, struct ks=
mbd_tree_connect *tcon,
>  	fattr.cf_gid =3D INVALID_GID;
>  	fattr.cf_mode =3D inode->i_mode;
> =20
> -	rc =3D parse_sec_desc(idmap, pntsd, ntsd_len, &fattr, &sd);
> +	rc =3D parse_sec_desc(idmap, pntsd, ntsd_len, &fattr, &sd,
> +			    type_check && !posix_open);
>  	if (rc)
>  		goto out;
>  	if (fattr.cf_posix_mode && !dacl_requested) {
> @@ -1486,8 +1519,11 @@ int set_info_sec(struct ksmbd_conn *conn, struct k=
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

[Severity: High]
Can type_check && !posix_open ever be true without the smb2pdu.c changes?

The commit message says posix_ctxt is threaded from smb2_open() through
smb2_create_sd_buffer() into set_info_sec(), but fs/smb/server/smb2pdu.c
is untouched.  smb2_create_sd_buffer() still passes posix_open=3Dtrue, and
the only other caller, smb2_set_info_sec(), passes type_check=3Dfalse.

As a result, the new strip_nfs_mode logic in parse_dacl() and the
type_check branch in set_info_sec() are dead code, and non-POSIX creates
can still inject SUID/SGID/sticky bits and persist NFS mode ACEs in
security.NTACL.

[1] https://lore.kernel.org/r/CAKYAXd8FOJaw_c6RfYSto444Uj1VXUQ=3D46TFzM5-iH=
Qn3+iYqQ@mail.gmail.com

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222143048.508-=
1-sid753855@gmail.com?part=3D1
