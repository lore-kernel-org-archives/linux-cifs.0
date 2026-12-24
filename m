Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798084167;
	b=ivzz//to4SniNLlk1uXA4GBSdsQFkPHaVEZEJt1A4xiR053Xmp2a+swvRLIanI/oLmzl
	 i2Q4ME7pPyD+WTF9M2cGjc5ji4RqSY/k2k0lpfJViqkEDl8qUyDM5of2ypwPqBJqvxRcj
	 oQpjyRK0v+GSQgGvP+PoSmPlM/8unwrOTi1zqIe4vnl7f3uFSDthcYJV32dlwJQuaLaGP
	 0FuGcNMtQ5z/1Peh/tn0d6X1FOnEQ/IElGBArjuHMnAfvIsEm432x/TqDl+9gZfrH5QhN
	 GOYNDw6MIz1uJirtmUjHQ/bHKldR6GunFkJQx3PoosfFmYoq7e4eaWMCyveFwdIvXwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798084167;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=jJW+uC6nI+df1Gw5ClNoeJs9VNBGYfuMVF+RpcxpGdg=;
	b=npE+iZMELQ5lz4dd1UUl2qW0gx8f5lzlqOyGDtBqrqtWvyXRpWSGHwEdJff+xk5FF5nE
	 aUasdEzTZGpKp4pEWDrEjukeLkz7XEMO6SHTa/MnhlDVj2Us8B9IH5N5Zf2fJF7Mjlg17
	 xHOOTxlbvqWYV3OVKxgiSk6z8Zk8Pw9imQd+XzpTsEt7kZi8/uuP2LrGYrGOOIOHhTP24
	 SM8jF9DrYPQC7PkAdVHAuS0mjtO61xRE1tf4HpHT4Wf3LEV6C0d95tKUAMdAXc1KeyCKi
	 BnOgZiZC8iO8hbpGKIcY33ibWJ5jx1EgyWeX39Un8r+P2yDlUhkqXowEM46lIfiC/Sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GAOGBv+T;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42A08606A31A
	for <linux-cifs@vger.kernel.org>; Thu, 24 Dec 2026 03:49:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GAOGBv+T
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C2B981F000D9;
	Thu, 24 Dec 2026 03:49:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798084166;
	bh=jJW+uC6nI+df1Gw5ClNoeJs9VNBGYfuMVF+RpcxpGdg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GAOGBv+TGdbTZwjhmUQP2QiXi1N6kmTxumflAfrQP5jfKLif45C1/pRgCUpK5SNcw
	 y4psPgdbmUgcvY+zZSyaSdFVmz5BGU0208msKFuSE19NyE24h+7yPXWVYfcy2R/8Vq
	 KSamk1TdmoMqsC1eiMQFtQqpNqGoi1AUHTujMLyuQ7dFwOKDyimE5dl3s2V02WeZiS
	 khT5kIak6Eq7vDS58fzq3H3RTobcOkXt74TACWgb3vr9n+pLf0Kl8Eg/dP452fyTPv
	 ZJFsNBUX+gNigh5ceeXrNaJbP25MFtZ8IsyAaKUZXNFPvMcW2MeXZOAVBod/Z/6u2O
	 4KlHzoAhWmG4w==
Message-ID: <sashiko-outbox-286835@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v17 1/1] ksmbd: strip NFS mode ACEs from non-POSIX SDs
 to block SUID injection
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hyeonwoo So" <sid753855@gmail.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261224033440.507-2-sid753855@gmail.com>
References: <20261221051409.1009-1-sid753855@gmail.com>
 <20261224033440.507-1-sid753855@gmail.com>
 <20261224033440.507-2-sid753855@gmail.com>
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
Date: Thu, 24 Dec 2026 03:49:26 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] ksmbd: smb2_open() passes stale session UID/GID to
  smb_inherit_dacl()
- [Medium] ksmbd: stripping NFS-mode-only CREATE DACL drops
  DACL_PROTECTED
- [Low] ksmbd: absent-DACL CREATE ignores owner/group and omits behavior
  changes
--

commit 9a73d8b2f8132d9691d8907c116b5040a0102b6f
Author: Hyeonwoo So <sid753855@gmail.com>

ksmbd: strip NFS mode ACEs from non-POSIX SDs to block SUID injection

This commit threads the POSIX create context from smb2_open() into
set_info_sec() and parse_dacl() so that non-POSIX creates ignore and strip
ACCESS_ALLOWED NFS mode ACEs instead of applying their special mode bits or
storing them in security.NTACL.  When stripping leaves no ACEs, it marks the
DACL absent and has set_info_sec() apply only owner/group and return -ENOENT
for inheritance.

> diff --git a/fs/smb/server/smbacl.c b/fs/smb/server/smbacl.c
> index 25a7e3c5e664e..b9e3a2777fa07 100644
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
Does setting sd->dacl to KSMBD_ACL_ABSENT drop DACL_PROTECTED when the
client sent DACL_PRESENT | DACL_PROTECTED with only ACCESS_ALLOWED NFS mode
ACEs?

Because parse_dacl() marks the DACL absent without checking sd->control,
set_info_sec() discards sd, keeps inherited POSIX ACLs, and returns -ENOENT.
smb2_open() then calls smb_inherit_dacl(), which copies inheritable parent
ACEs into security.NTACL without DACL_PROTECTED instead of blocking
inheritance.

[ ... ]

> @@ -1503,6 +1539,39 @@ int set_info_sec(struct ksmbd_conn *conn, struct k=
smbd_tree_connect *tcon,
>  			goto out;
>  	}
> =20
> +	/*
> +	 * On CREATE, if the DACL is absent (either originally or because
> +	 * stripping removed every NFS mode ACE), apply only the
> +	 * client-supplied owner/group and return -ENOENT so smb2_open()
> +	 * takes the normal inheritance path.  Skip ACL removal and mode
> +	 * changes so inherited POSIX ACLs and S_ISGID are preserved.
> +	 */
> +	if (type_check && sd->dacl =3D=3D KSMBD_ACL_ABSENT) {

[Severity: Low]
Will this actually apply client-supplied owner or group SIDs when the DACL
was originally absent?

When DACL_PRESENT is clear, parse_sec_desc() returns 0 as soon as it sees
sd->dacl =3D=3D KSMBD_ACL_ABSENT, before sid_to_id() translates sd->owner a=
nd
sd->group into fattr.cf_uid and fattr.cf_gid.  Both remain invalid, so
notify_change() is skipped for originally absent DACLs, contradicting the
comment.

This branch also changes create behavior for all originally absent DACLs on
both POSIX and non-POSIX opens by skipping ksmbd_vfs_remove_acl_xattrs() and
ATTR_MODE and returning -ENOENT to trigger inheritance, which the commit
message does not mention.

> +		newattrs.ia_valid =3D ATTR_CTIME;
> +		if (!uid_eq(fattr.cf_uid, INVALID_UID)) {
> +			newattrs.ia_valid |=3D ATTR_UID;
> +			newattrs.ia_uid =3D fattr.cf_uid;
> +		}
> +		if (!gid_eq(fattr.cf_gid, INVALID_GID)) {
> +			newattrs.ia_valid |=3D ATTR_GID;
> +			newattrs.ia_gid =3D fattr.cf_gid;
> +		}
> +		if (newattrs.ia_valid & ~ATTR_CTIME) {
> +			rc =3D mnt_want_write(path->mnt);
> +			if (rc)
> +				goto out;
> +			inode_lock(inode);
> +			rc =3D notify_change(idmap, path->dentry,
> +					   &newattrs, NULL);
> +			inode_unlock(inode);
> +			mnt_drop_write(path->mnt);
> +			if (rc)
> +				goto out;
> +		}
> +		rc =3D -ENOENT;
> +		goto out;
> +	}

[Severity: Medium]
After notify_change() updates the inode's owner or group, does returning
-ENOENT cause smb2_open() to pass stale session IDs to smb_inherit_dacl()?

fs/smb/server/smb2pdu.c:smb2_open() {
    ...
		if (rc =3D=3D -ENOENT) {
			if (test_share_config_flag(work->tcon->share_conf,
						   KSMBD_SHARE_FLAG_ACL_XATTR)) {
				rc =3D smb_inherit_dacl(conn, &path, sess->user->uid,
						      sess->user->gid);
			}
    ...
}

When a non-POSIX create supplies an Owner or Group SID alongside only
ACCESS_ALLOWED NFS mode ACEs, smb_inherit_dacl() expands inheritable
CREATOR_OWNER and CREATOR_GROUP ACEs using sess->user->uid and
sess->user->gid rather than the newly applied inode ownership.  Passing the
updated inode uid and gid to smb_inherit_dacl() would keep the inherited
ACEs consistent with the inode.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224033440.507-=
1-sid753855@gmail.com?part=3D1
