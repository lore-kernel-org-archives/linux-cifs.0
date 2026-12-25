Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798218537;
	b=3sk+1q9Sscnm7mu7wAR/O2g6XBComnm7T/IIudq07rhbjer2NEQs+SZLQ6YxkKldtUvn
	 SzLB//uRxQcfcCFCYD72sJSDshfu93ixMsXslCBwCGYPk6Zqh/wj51PqTIr3jW7oegLkh
	 92RueJNIsaXtXCK1f2ACp4FNrhMJoaeolYx7jOpXvb7T1v0WTgHvhwmRZBhAddrggXWE1
	 SHT5We+5ofVLljVTV0m+Ljxnb2kxHVFsgk7iMyuq8m6C+ykFRqacCuVdw2VNISSMOzQhA
	 gwm4SXDBnQmCKa3Wwqw4IZFUNs1gtcMfdT4nIwVLv91DqE9LvWbAcz8QQJHQlYRLsnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798218537;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=0C2XZ8nhYccw9aafTwtzbiX/N5p/zVmhilFyirehutQ=;
	b=L3MD6Tnqehw3dtZPevUpYGVM5SejZOJQp1U4a05NRnqamk/dp+Lg+l9+tJSWs/QAhGQm
	 Tq+K7fmFFHgVe7HVyyMf4OcysO3gpfPuh4I224970LDDRghHICz4UOGv2hFSZ0/nPgcso
	 eIdoAOVtWcERP1KJ/upRpXgfgeQ2cQYLD5tKevCvZAwtNTRmtQBYokHFpWtKXMp3dGpco
	 I9Y6u4p7WVqWKyjkUhZOINkxtXLg84yGDwiMH6GuE9NykB04yrVJ4saTS8ZdKkUZQsGVM
	 cx2gx/PSmxF9lQ5UZWiVgezWJTMr0qBv/FrKDyK8rgKdrKElJR464mVp5yopvcmyBSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DIz94JpO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2060F606A31A
	for <linux-cifs@vger.kernel.org>; Fri, 25 Dec 2026 17:08:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DIz94JpO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9ABF91F000D9;
	Fri, 25 Dec 2026 17:08:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798218536;
	bh=0C2XZ8nhYccw9aafTwtzbiX/N5p/zVmhilFyirehutQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DIz94JpONVZtWFsLwZot6HyQj/EwEczh7+HaWHC9+0eTYaiUjfV2pbvbBdG+qtcQ7
	 O+6hbCEZ7GXm7NTuSMeJMriiYVFqBuAuKWnljVdey78QcNN50yUsIPRn8EIMZVH5B+
	 9ynGsG3GzWl/XreRkl7qJblD49hUsm3q7OkOhxA2hoiy58VvP96OUgRFMd9eqfYz4s
	 HnLq9W+KIcIE17DX864PzhboFcVlfgXKnYVEFSmve9tQgfMaY8/67hja0T7lz1zUj7
	 TUTHMgu7uRfSx3FgiZ6gEDDFpRigzRKhy20MeRPlI8jHLosCzs+mpGL2RYzEFwgAyT
	 gpiKDMA5AskOA==
Message-ID: <sashiko-outbox-288353@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/2] ksmbd: do not turn the ACL mask into group
 permissions
Reply-To: sashiko-reviews@lists.linux.dev
To: "Michail Andreas Michalopoulos" <mike.michalo@gmail.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261225165417.70173-1-mike.michalo@gmail.com>
References: <20261225165417.70173-1-mike.michalo@gmail.com>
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
Date: Fri, 25 Dec 2026 17:08:56 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] ksmbd: owning_group_mode() bypasses i_op->get_acl and poisons
  ACL cache
- [Medium] ksmbd: unconditional get_inode_acl() call breaks build
  without FS_POSIX_ACL
- [Medium] ksmbd: owning_group_mode() clears group bits on
  get_inode_acl() errors
- [Medium] ksmbd: unlocked mode and ACL reads in set_info_sec() allow
  ACL mask leak
- [Low] ksmbd: unlocked double read of inode->i_gid in set_info_sec()
  races chgrp
--

commit 5106f6b4f164ee78c8c1e00ca6e45493cf9c0deb
Author: Michail Andreas Michalopoulos <mike.michalo@gmail.com>

ksmbd: do not turn the ACL mask into group permissions

This commit reads the owning group's permission bits from the access POSIX
ACL before set_info_sec() removes it, fills in inode->i_gid for nameless
ACL_GROUP entries, and restores the saved group bits if no new POSIX ACL is
installed.

> diff --git a/fs/smb/server/smbacl.c b/fs/smb/server/smbacl.c
> index 75ad9a6148fd7..aeb8168829f0b 100644
> --- a/fs/smb/server/smbacl.c
> +++ b/fs/smb/server/smbacl.c
> @@ -1490,6 +1490,41 @@ static unsigned int smb_parent_derived_rights(stru=
ct ksmbd_conn *conn,

[ ... ]

> +static umode_t owning_group_mode(struct inode *inode)
> +{
> +	umode_t mode =3D inode->i_mode & 0070;
> +	struct posix_acl_entry *pa, *pe;
> +	struct posix_acl *acl;
> +
> +	acl =3D get_inode_acl(inode, ACL_TYPE_ACCESS);

[Severity: Medium]
Does this break the build when CONFIG_FS_POSIX_ACL is disabled?

CONFIG_SMB_SERVER neither depends on nor selects FS_POSIX_ACL, and
get_inode_acl() has no stub when CONFIG_FS_POSIX_ACL=3Dn because
fs/posix_acl.o is not built.  Linking ksmbd in that configuration will fail
with an undefined reference to get_inode_acl.

> +	if (!acl)
> +		return mode;

[Severity: High]
Can calling get_inode_acl() here bypass i_op->get_acl and poison the VFS
inode ACL cache?

get_inode_acl() calls __get_acl() with a NULL dentry, so on filesystems
that implement i_op->get_acl without i_op->get_inode_acl (such as ntfs3 or
ecryptfs), __get_acl() skips i_op->get_acl, caches NULL via
set_cached_acl(inode, type, NULL), and returns NULL:

fs/posix_acl.c:__get_acl() {
	...
	if (dentry && inode->i_op->get_acl) {
		acl =3D inode->i_op->get_acl(idmap, dentry, type);
	} else if (inode->i_op->get_inode_acl) {
		acl =3D inode->i_op->get_inode_acl(inode, type, false);
	} else {
		set_cached_acl(inode, type, NULL);
		return NULL;
	}
	...
}

As a result, owning_group_mode() returns the POSIX ACL mask bits, and
subsequent VFS permission checks ignore the real on-disk POSIX ACL until
inode eviction.  Because set_info_sec() also calls owning_group_mode()
before parse_sec_desc(), even a malformed or rejected security descriptor
request poisons inode->i_acl.

Using vfs_get_acl(idmap, path->dentry, XATTR_NAME_POSIX_ACL_ACCESS) after
parse_sec_desc() avoids both the cache poisoning and the
!CONFIG_FS_POSIX_ACL build failure.

> +	if (IS_ERR(acl))
> +		return 0;

[Severity: Medium]
Should IS_ERR(acl) really return 0 and clear the owning group's permissions?

Filesystems that set SB_POSIXACL can return ERR_PTR(-EOPNOTSUPP) (for
example NFSv3 when the server lacks ACL support) or transient errors such as
-ENOMEM or -EIO (for example FUSE).  Returning 0 here causes set_info_sec()
to silently strip all owning-group permission bits via notify_change() when
no new POSIX ACL is installed, instead of preserving mode on -EOPNOTSUPP
(as ksmbd_acls_fattr() does) and propagating real errors.

[ ... ]

> @@ -1598,8 +1634,13 @@ int set_info_sec(struct ksmbd_conn *conn, struct k=
smbd_tree_connect *tcon,
> =20
>  	/* Update posix acls */
>  	if (IS_ENABLED(CONFIG_FS_POSIX_ACL) && fattr.cf_dacls) {
> +		/* An SD without a group SID does not change the group */
> +		set_acl_group(fattr.cf_acls, inode->i_gid);
> +		set_acl_group(fattr.cf_dacls, inode->i_gid);

[Severity: Low]
Can this unlocked double read of inode->i_gid race with a concurrent chgrp
or chown?

Without inode_lock(inode) (or at least a single READ_ONCE()), a concurrent
setattr_copy() can update inode->i_gid between the two calls so
fattr.cf_acls and fattr.cf_dacls on a directory receive different gids, or
set_posix_acl() installs an ACL_GROUP entry for the old group.

[ ... ]

> @@ -1614,6 +1655,11 @@ int set_info_sec(struct ksmbd_conn *conn, struct k=
smbd_tree_connect *tcon,
>  		}
>  	}
> =20
> +	/* The old ACL is gone. Without a new one, its mask must not stay. */
> +	if (!acl_set && !fattr.cf_posix_mode)
> +		newattrs.ia_mode =3D (newattrs.ia_mode & ~0070) |
> +				   fattr.cf_group_mode;
> +
>  	inode_lock(inode);
>  	rc =3D notify_change(idmap, path->dentry, &newattrs, NULL);
>  	inode_unlock(inode);

[Severity: Medium]
Can concurrent set_info_sec() calls or ACL removals still turn the old
POSIX ACL mask into owning-group permissions?

Because smb2_set_info() holds no inode lock and set_info_sec() only takes
inode_lock(inode) for notify_change(), ksmbd_vfs_remove_acl_xattrs() leaves
a window where inode->i_acl is NULL while inode->i_mode still holds the old
mask bits (for example, ext4_set_acl() does not update i_mode when acl is
NULL):

CPU0                              CPU1
set_info_sec()
  ...
  ksmbd_vfs_remove_acl_xattrs()
    vfs_remove_acl()
      inode->i_acl =3D NULL
      /* i_mode still has mask */
                                  set_info_sec()
                                    owning_group_mode()
                                      mode =3D inode->i_mode & 0070
                                      get_inode_acl() -> NULL
                                      returns mask bits
  ...                               ...
                                    notify_change()  <-- mask becomes
                                                         group perms

The same leak happens if an ACL is removed between reading inode->i_mode
and calling get_inode_acl() inside owning_group_mode(), or after
set_posix_acl() sets acl_set =3D true and before notify_change() runs, which
skips the !acl_set fixup and applies the stale mask in newattrs.ia_mode.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225165417.7017=
3-1-mike.michalo@gmail.com?part=3D1
