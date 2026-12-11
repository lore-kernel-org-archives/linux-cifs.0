Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797008743;
	b=FZUe/GGg1kdC2t2XuiiJn2ITSB2r/TqYyi5D+GbBPu6A1h4zbNnwal56E1i0jzzrMzRV
	 dT0AHSQtEAFgEG5b3pKhzJUSpVlwUkyjkvmOdKnLWX2Fkvivrt9qhtcb/4c4MQQs3N7/F
	 86iPv7N1CPgoWLc/SPNrNHqWf+GAQbArkKhQg8H6LkhtugeVAAM6de4xlcWRzjZf/uwFT
	 1NvPBp6znSgp2TnsY0Wo0YOVrMCWY87cNJKjgfBOvLE1Kc4sUAE8vuW/9ph2Yc2U1OV3i
	 1QaAOBZE/ESHlQoid27jwkArZXxi9sqh0gxTBZhD2MbGOHyZ4+uW7TXIdRuwoNAdw5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797008743;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=xgvxaJdA2+cdvjZqN/axFA5eVkVd2JvHfnN1E9g8o/k=;
	b=1eVsoGdDUFFgDHcBL09TgbzTR/CGnvD2GKcgjlznzuqza6POcz2Ect3ly0avGCTpvnaS
	 z/HSSH2lvewljjx47PBHsLampZ6/ZFpkNd89ULVeaRcV5qsi6DLSWnmC/MOF2rFv8viS+
	 nTh+mGG7DG8wghipMoBOjLljP7NQEGVuY0EBUY0RC+ByLSP0fIb+IhDHS8PIkAiAVPOls
	 vOXQ2t7QSAreaEAo3cBM8oJeGwWIRgFg7jW7dykX9KwKtd8HT+4U42CWtg2Cvo7EwIEfK
	 uOUDfupXX5Gag4TtFIAI+nkWHgMT9qLT3uGKMaB7NQMXKMK4a4uHNcCfF6ZDrc+yHfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BpnLVbxy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 847DD606A698
	for <linux-cifs@vger.kernel.org>; Fri, 11 Dec 2026 17:05:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BpnLVbxy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C58C21F01562;
	Fri, 11 Dec 2026 17:05:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797008742;
	bh=xgvxaJdA2+cdvjZqN/axFA5eVkVd2JvHfnN1E9g8o/k=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BpnLVbxyz+6S5kSDVSrc0ZSnpHgMVjoTSj1Cq9vXQws9oTNORBxX8DuV69w56aKSK
	 Hr7mmBWO2JqVvI5o+iowUL1tCLm8if5JF4eLxEDiECg6Yc7leBSgnbJ6JEG2qRXdqb
	 GarFLB+R5yxMlyYHH41nVypR4qW7GEjezUy9dcxmCZJaqh+p24qB6dT+UWZvvEtPLP
	 SLWcx+poOe9AInyLMITxP0BWwG1XIZh4MDEKQb0QAKf+GJBQPe4HxD8hetIGFAzOTx
	 IKF2CwIngpQ02q6hrJmIvnQHTMeZ5uuosEsi3TwqZKgySDoezYrWjJgVWg9G8Csrn0
	 tQcF0wBMuhItA==
Message-ID: <sashiko-outbox-264064@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] ksmbd: check rights for requested security fields
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shawn Shao" <shawnq1@163.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261211164654.1822822-1-shawnq1@163.com>
References: <20261210052933.439708-1-shawnq1@163.com>
 <20261210233251.3014277-1-icb@fastmail.org>
 <20261211164654.1822822-1-shawnq1@163.com>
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
Date: Fri, 11 Dec 2026 17:05:42 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] ksmbd: owner/group-only set_info_sec() invalidates
  security.NTACL hash
- [High] ksmbd: zeroing SID offsets in set_info_sec() breaks
  smb_inherit_dacl()
- [Medium] ksmbd: set_info_sec() sets ATTR_MODE from unlocked i_mode on
  owner updates
- [Medium] ksmbd: unconditional posix_acl_alloc() in smbacl_kunit.c
  breaks link
- [Low] ksmbd: partial posix_acl_alloc() failure leaks in smbacl_kunit.c
--

commit e336c8f67a3284d34a76ff3a99cf23d6282e0439
Author: Shawn Shao <shawnq1@163.com>

ksmbd: check rights for requested security fields

This commit validates SMB2 SET_INFO SECURITY handle rights against
AdditionalInformation and filters out unrequested owner, group, and DACL
updates when applying the security descriptor.

[ ... ]

> diff --git a/fs/smb/server/smbacl.c b/fs/smb/server/smbacl.c
> index 6b5f22d6280c1..472c5034f256c 100644
> --- a/fs/smb/server/smbacl.c
> +++ b/fs/smb/server/smbacl.c

[ ... ]

> @@ -1917,10 +1971,7 @@ int set_info_sec(struct ksmbd_conn *conn, struct k=
smbd_tree_connect *tcon,
>  	rc =3D parse_sec_desc(idmap, pntsd, ntsd_len, &fattr);
>  	if (rc)
>  		goto out;
> -	if (fattr.cf_posix_mode && !dacl_requested) {
> -		fattr.cf_posix_mode =3D false;
> -		fattr.cf_mode =3D inode->i_mode;
> -	}
> +	smb_filter_set_sec_info(&fattr, addition_info, inode->i_mode);
>  	if (fattr.cf_posix_mode && !posix_open) {
>  		rc =3D -EOPNOTSUPP;
>  		goto out;
> @@ -1943,7 +1994,8 @@ int set_info_sec(struct ksmbd_conn *conn, struct ks=
mbd_tree_connect *tcon,
>  		newattrs.ia_mode =3D (inode->i_mode & ~0777) |
>  				   (fattr.cf_mode & 0777);
> =20
> -	ksmbd_vfs_remove_acl_xattrs(idmap, path);
> +	if (dacl_requested)
> +		ksmbd_vfs_remove_acl_xattrs(idmap, path);

[Severity: Medium]
Can an owner-only or group-only update still overwrite a concurrent mode
change here?

When dacl_requested is false, set_info_sec() samples inode->i_mode
without inode_lock(inode) and still unconditionally sets ATTR_MODE in
newattrs.ia_valid before calling notify_change():

CPU0 (owner/group update)         CPU1 (chmod / DACL update)
set_info_sec()
  smb_filter_set_sec_info(...,
    inode->i_mode)
  newattrs.ia_mode =3D ...
                                  inode_lock(inode)
                                  notify_change(..., new_mode)
                                  inode_unlock(inode)
  inode_lock(inode)
  notify_change(..., &newattrs)   <-- reverts mode to stale i_mode
  inode_unlock(inode)

Even without a race, passing ATTR_MODE causes the filesystem's setattr
path to run posix_acl_chmod() on the retained POSIX ACL.  It also
triggers setattr_prepare()'s owner/CAP_FOWNER check and S_ISGID
stripping, and makes notify_change() reject symlinks with -EOPNOTSUPP.

Setting ATTR_MODE only when dacl_requested is true, and masking
inode->i_mode under inode_lock(inode), would avoid these issues.

[ ... ]

> @@ -1972,8 +2024,13 @@ int set_info_sec(struct ksmbd_conn *conn, struct k=
smbd_tree_connect *tcon,
>  	if (type_check && !(le16_to_cpu(pntsd->type) & DACL_PRESENT))
>  		goto out;
> =20
> -	if (test_share_config_flag(tcon->share_conf, KSMBD_SHARE_FLAG_ACL_XATTR=
)) {
> +	if (dacl_requested &&
> +	    test_share_config_flag(tcon->share_conf, KSMBD_SHARE_FLAG_ACL_XATTR=
)) {

[Severity: High]
Does skipping the security.NTACL update when dacl_requested is false
invalidate the stored xattr hash on owner or group changes?

When OWNER_SECINFO or GROUP_SECINFO updates inode->i_uid or inode->i_gid
via notify_change(), the stored acl.posix_acl_hash still reflects the
old UID and GID from ndr_encode_posix_acl().  Every later
ksmbd_vfs_get_sd_xattr() then fails the hash check with -EINVAL.

In smb_check_perm_dacl(), that -EINVAL causes an early return of 0,
silently bypassing stored Windows DACL enforcement.  Preserving the
stored DACL across owner/group-only updates requires reading the valid
security.NTACL before notify_change() and re-storing it afterward.

>  		/* Update WinACL in xattr */
> +		if (!(addition_info & OWNER_SECINFO))
> +			pntsd->osidoffset =3D 0;
> +		if (!(addition_info & GROUP_SECINFO))
> +			pntsd->gsidoffset =3D 0;
>  		ksmbd_vfs_remove_sd_xattrs(idmap, path);
>  		ksmbd_vfs_set_sd_xattr(conn, idmap, path, pntsd, ntsd_len,
>  				get_write);

[Severity: High]
Will zeroing osidoffset and gsidoffset in place without relocating the
DACL break smb_inherit_dacl() for child files?

On a standard self-relative descriptor where the owner and group SIDs
precede the DACL, a DACL-only update leaves dacloffset pointing past the
omitted SID bytes.

When a child is created in that directory, smb_inherit_dacl() sizes
pntsd_alloc_size without the zeroed SIDs but copies
parent_pntsd->dacloffset verbatim.  The bounds check then fails with
-EINVAL, and smb2_open() silently drops inherited Windows ACEs.

In addition, ksmbd_vfs_set_sd_xattr() unconditionally adds
NDR_NTSD_OFFSETOF to osidoffset and gsidoffset even when they are zero,
storing non-zero offsets for the omitted SIDs in the xattr.

[ ... ]

> diff --git a/fs/smb/server/tests/smbacl_kunit.c b/fs/smb/server/tests/smb=
acl_kunit.c
> index bf28439a76967..214cff53d9b87 100644
> --- a/fs/smb/server/tests/smbacl_kunit.c
> +++ b/fs/smb/server/tests/smbacl_kunit.c

[ ... ]

> +static void ksmbd_smb_filter_set_sec_info_test(struct kunit *test)
> +{
> +	struct smb_fattr fattr =3D {
> +		.cf_uid =3D GLOBAL_ROOT_UID,
> +		.cf_gid =3D GLOBAL_ROOT_GID,
> +		.cf_mode =3D 0600,
> +		.cf_posix_mode =3D true,
> +		.cf_acls =3D posix_acl_alloc(0, GFP_KERNEL),
> +		.cf_dacls =3D posix_acl_alloc(0, GFP_KERNEL),
> +	};

[Severity: Medium]
Does this unconditional posix_acl_alloc() call break linking when
CONFIG_FS_POSIX_ACL is disabled?

posix_acl_alloc() is only built when CONFIG_FS_POSIX_ACL=3Dy and has no
stub otherwise, while CONFIG_SMB_SERVER_KUNIT_TESTS does not depend on
or select FS_POSIX_ACL.  The same applies to the second pair of
posix_acl_alloc() calls later in this test.

> +
> +	KUNIT_ASSERT_NOT_NULL(test, fattr.cf_acls);
> +	KUNIT_ASSERT_NOT_NULL(test, fattr.cf_dacls);

[Severity: Low]
Can this leak one of the struct posix_acl allocations if the other
posix_acl_alloc() returns NULL?

Both pointers are allocated before either KUNIT_ASSERT_NOT_NULL() runs,
and an assertion failure aborts the test without releasing the sibling
allocation.  The second pair of allocations later in this function has
the same pattern.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211164654.1822=
822-1-shawnq1@163.com?part=3D1
