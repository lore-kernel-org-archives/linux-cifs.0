Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797397085;
	b=1NICm5Kiwn7kqgVCgPvAO9x3imAjfgsBBIS9IUnbnID/oeamG09CWhKX3nlENt+qBisf
	 UeylC0BdCV/CkHdvIuUJepTExJlXg2in8waezh15rs4XjtKGg88hzRMxY9eZmHB7C4zBi
	 NbzOlxOCPpZ704xt6apFuOnpd6gY2vo0qWYPzuEAl6NjcrL6kbtorjICT4VU3rG/K0q8D
	 Scm6u+Bv+eyqxfdzIidYWqdZQrLOTEi6JgGvXRm53IXEyC92Bz/ZgcQacwytWFWpb4fVq
	 N2zQXbYC3aTpZQj/AaH0fXuya+gs+mQeQlbGhG+9LdBmAkYu7V3p2gXETvQnyJWKNPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797397085;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ESb2Bb0qjL4qMDOw3mFV7MMuFIV36kc75PL+EYQQpQA=;
	b=BxAPQrN4H8z+GO/II7PO1VDqQCiIdSQx3jP0Oa+JF8Hgh8OUx3Lkkp3Cc5scoFIqyM4G
	 7rwVaQz2z6OV02YB95OvDAd/gfKwPw8iZzeeWquw42HP/3V4GMpyUK11s9E037dTB75vn
	 Ku2JwGqyEil07MjYRedxH/0mMKQCDpjsIAscGpLLZP5koK2sxyn6Ildv8Ep8fkl722sCF
	 bFdHtESVwXr3NuLs2tCxNMyVZUPGUnftErwJ8shtOB4vB4PV3l3f29293jbZqjqHj0SJc
	 EzQda8o6j7jPnynadONN8HfLDrBE175D6vHJTGzXCkAviUt1t6pFnuMdS8VSYHDeuIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Bu/X6kje";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B86C7606A33A
	for <linux-cifs@vger.kernel.org>; Wed, 16 Dec 2026 04:58:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bu/X6kje
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8061B1F01569;
	Wed, 16 Dec 2026 04:58:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797397085;
	bh=ESb2Bb0qjL4qMDOw3mFV7MMuFIV36kc75PL+EYQQpQA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Bu/X6kjeOLPHlLib4srw/InqoK0VGHmhuxsLz60cAuauWcTeh84utDNsOf7/ySIPl
	 PwN/eEjOXTUqbtLtrRfWpp+SzvHcsyzHK3spiDOjSTFjKF20uRqkUwZsxyuXQWqzWb
	 SiBZPu175jmi+zTt8bQzSVqCiSr3SF2EXMzR+DThcMHsb9gpbWAdjQwY4ZtzcuyCfN
	 B//7IX9L6Q9RC5pUSRMMjmhoYCYaOh+M3gAczKyXXdJ9iwnJ/32UpNgmkC1bs5JHpO
	 DlFZDkjkM61LL3/e7vbky84VFLbEwBQM21YUQnjc2Hkdosy6r2+aOmsPRyyN41Qmks
	 xIAr2GBT5YvzQ==
Message-ID: <sashiko-outbox-272117@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH RESEND 19/29] ksmbd: support Unix well-known SIDs in
 sid_to_id()
Reply-To: sashiko-reviews@lists.linux.dev
To: ChenXiaoSong <chen.xiaosong@linux.dev>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261216044024.WVrVf69Skpp4lbCrH5bxviMX7tued89unqkTUxSTGgM@z>
References: <cover.1797337087.git.tanze@kylinos.cn>
 <20261216044024.WVrVf69Skpp4lbCrH5bxviMX7tued89unqkTUxSTGgM@z>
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
Date: Wed, 16 Dec 2026 04:58:05 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] ksmbd: smb_check_perm_dacl() ignores newly supported Unix SIDs
- [High] ksmbd: set_info_sec() strips security.NTACL on non-DACL
  SET_INFO
- [Medium] ksmbd: ace_is_for_entry() misses Unix SIDs, causing duplicate
  ACEs
- [Low] ksmbd: missing Fixes trailer for commit fbe0bb2b75eb
--

commit d328b27f97b05f63bc9d37a8aabf024e96789a16
Author: Ze Tan <tanze@kylinos.cn>

> ksmbd: support Unix well-known SIDs in sid_to_id()
>
> Commit fbe0bb2b75eb ("ksmbd: validate SID namespace before mapping IDs")
> restricted sid_to_id() owner lookups to server_conf.domain_sid and group
> lookups to S-1-22-2-<gid>. This rejects MS NFS/Apple well-known Unix SIDs
> sent by clients using idsfromsid (S-1-5-88-1-<uid>, S-1-5-88-2-<gid>) as
> well as S-1-22-1-<uid> emitted by ksmbd itself, silently dropping
> ownership updates.
>
> Add sid_has_prefix() to accept server_conf.domain_sid, S-1-22-1-<uid>,
> and S-1-5-88-1-<uid> for owner SIDs, and S-1-22-2-<gid> and
> S-1-5-88-2-<gid> for group SIDs while preserving strict prefix and
> subauthority count validation.
>
> With the full series, use a root SMB account on a share mounted
> with vers=3D3.1.1,posix,idsfromsid. Run as local root.
>
>   $ touch ea-test
>   $ chown 1001:1002 ea-test
>
> Run stat -c '%u:%g' ea-test on the server and expect 1001:1002.
>
> Signed-off-by: Ze Tan <tanze@kylinos.cn>

[Severity: Low]
This fixes a regression introduced by commit fbe0bb2b75eb ("ksmbd: validate
SID namespace before mapping IDs").  Should this include:

  Fixes: fbe0bb2b75eb ("ksmbd: validate SID namespace before mapping IDs")

> diff --git a/fs/smb/server/smbacl.c b/fs/smb/server/smbacl.c
> index 58a72e72b2655..2d06cafbc878b 100644
> --- a/fs/smb/server/smbacl.c
> +++ b/fs/smb/server/smbacl.c

[ ... ]

> @@ -276,10 +282,13 @@ static int sid_to_id(const struct mnt_idmap *idmap,
>  		kuid_t uid;
>  		uid_t id;
> =20
> -		/* Only the server domain RID has a local uid representation. */
> -		sid_prefix =3D &server_conf.domain_sid;
> -		if (psid->num_subauth !=3D sid_prefix->num_subauth + 1 ||
> -		    compare_sids(psid, sid_prefix))
> +		/*
> +		 * Local uids are represented by the server domain RID,
> +		 * S-1-22-1-<uid>, or MS NFS/Apple style S-1-5-88-1-<uid>.
> +		 */
> +		if (!sid_has_prefix(psid, &server_conf.domain_sid) &&
> +		    !sid_has_prefix(psid, &sid_unix_users) &&
> +		    !sid_has_prefix(psid, &sid_unix_NFS_users))
>  			return -EINVAL;
> =20
>  		id =3D le32_to_cpu(psid->sub_auth[psid->num_subauth - 1]);
> @@ -293,10 +302,12 @@ static int sid_to_id(const struct mnt_idmap *idmap,
>  		kgid_t gid;
>  		gid_t id;
> =20
> -		/* Local gids are represented by S-1-22-2-<gid>. */
> -		sid_prefix =3D &sid_unix_groups;
> -		if (psid->num_subauth !=3D sid_prefix->num_subauth + 1 ||
> -		    compare_sids(psid, sid_prefix))
> +		/*
> +		 * Local gids are represented by S-1-22-2-<gid> or
> +		 * MS NFS/Apple style S-1-5-88-2-<gid>.
> +		 */
> +		if (!sid_has_prefix(psid, &sid_unix_groups) &&
> +		    !sid_has_prefix(psid, &sid_unix_NFS_groups))
>  			return -EINVAL;
> =20
>  		id =3D le32_to_cpu(psid->sub_auth[psid->num_subauth - 1]);

[Severity: High]
Does smb_check_perm_dacl() still ignore the Unix SIDs newly accepted here?

smb_check_perm_dacl() only compares ace->sid against a single canonical user
SID (server_conf.domain_sid + uid, or S-1-22-1-0 for root), and
smb_sid_in_group() only matches S-1-22-2-<gid>.  Both skip S-1-5-88-1-<uid>,
S-1-5-88-2-<gid>, and non-root S-1-22-1-<uid>.

When a client mounted with idsfromsid runs chown 1001:1002, it writes
S-1-5-88-1-1001 and S-1-5-88-2-1002 ACEs alongside Everyone (S-1-1-0) into
security.NTACL.  On a later open, smb_check_perm_dacl() skips the owner and
group ACEs, matches only Everyone (suppressing the POSIX ACL fallback), and
denies the owner write access with -EACCES.

This also allows bypassing ACCESS_DENIED ACEs for those SIDs.  Because
parse_dacl() now maps them via sid_to_id(), an ACCESS_DENIED ACE for
S-1-5-88-1-<uid> or non-root S-1-22-1-<uid> causes parse_dacl() to create a
POSIX ACL_USER entry granting at least read permission, which
smb_check_perm_dacl() then grants via its POSIX ACL fallback or an Everyone
allow ACE.

[Severity: Medium]
Can ace_is_for_entry() miss these Unix SIDs and cause duplicate ACEs on
security descriptor queries?

After parse_dacl() translates S-1-5-88-1-<uid>, S-1-5-88-2-<gid>, or
non-root S-1-22-1-<uid> ACEs into POSIX ACL entries and set_info_sec()
stores the original DACL in security.NTACL, set_posix_acl_entries_dacl()
checks stored ACEs against a single canonical SID via ace_is_for_entry().

Because ace_is_for_entry() does not recognize those Unix SID aliases, it
returns false and set_posix_acl_entries_dacl() appends duplicate
ACCESS_ALLOWED ACEs (including FILE_DELETE_LE | FILE_DELETE_CHILD_LE for
ACL_USER entries) on every SMB2_O_INFO_SECURITY query.

[Severity: High]
Can a non-owner holding only FILE_WRITE_OWNER_LE strip security.NTACL on a
non-DACL SET_INFO request?

In smb2_set_info_sec(), FILE_WRITE_DAC_LE is only checked when DACL_SECINFO
is set, and set_info_sec() is called with type_check =3D false.  If a client
sends a non-DACL SET_INFO with a DACL-absent security descriptor,
parse_sec_desc() leaves fattr.cf_uid and fattr.cf_gid invalid.

Because commit "ksmbd: enforce SD permissions before modifying ACLs" only
sets ATTR_MODE when dacl_requested is true, newattrs.ia_valid has only
ATTR_CTIME, so may_setattr(), setattr_prepare(), and notify_change() pass
for a non-owner.

set_info_sec() still sets store_sd =3D true because type_check is false, th=
en
removes security.NTACL and writes the DACL-absent SD; this succeeds for
non-root SMB users because __ksmbd_override_fsids() keeps CAP_SYS_ADMIN.
Later opens then hit sd->dacl !=3D KSMBD_ACL_PRESENT in smb_check_perm_dacl=
()
and bypass Windows DACL enforcement.  Should store_sd require
dacl_requested (or skip updating security.NTACL when DACL_SECINFO is not
set)?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216044006.VPVQ=
LxpsST65r7VJlvhaIw2EBxgopvfRtiy2MboG_CI@z?part=3D19
