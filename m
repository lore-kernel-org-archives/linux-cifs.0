Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798236350;
	b=DX+vDP0FwSkV2G36PtgYppUcfVI/1AMj7J1YXJu1NnIC0EQsSGoD2+wbxvopRosuEzZn
	 YGAn9BIvvJLz0vHO04IPgQmFKqpYCZUqlmx3b6N32V2CGOgXiHpcDFS3Ak9R/u2Tuab2R
	 7EbIb/8ViKY/ztVgxPKgQJDOga9SzWIa2PzXgyvb0DI3M5wYkqNHXCjUJZg9tjbTxU+aa
	 PtZQvqQINZgvRB4tAndT8/KvmXGSYS85oK6NCKdp8ElH9jDcPrRtS2Bt+gQgXu8QImCjg
	 2fNH2Tk1zHxmsk4uWXlqkLXkvBTG7TjWKheF1M4flsSeQCCz+0SlKdfG0HxQUVbKMWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798236350;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=bE/yw01a7N/Ut73RnmIcut1KfemlktztPKOZUMoDHw4=;
	b=YtxfToHhwbR3xZ2+HlGnMX2CVyvMQvHtsw0hffihOHu7QP792o5ZKGMeieFcdjM5YGXo
	 RC85rprn2PI9xrzeREZW/SGlb8LiOLbXI1ITGIeg0JMCp4uVybSaaWNTzRUSYImSEN0ll
	 nufqQzyPrPe9qugEpnzVU2xEFYH3yUEBNPv7zlKAKlMaIseibeswECezXScwvM1gtRsqW
	 8KfgOg0OP12IujiLvIBHaaNl18myVF/utBAXneBSeZAwmnto9+msKEhqaDe1IEE7wYqRp
	 Wh5Z+atG4fI5vr1LlfPdp8UKRX/28YDbRAEmMQTygrljACeQxOsGvAD12BMMvZFP09Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LEfjjWhE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F01D606A31A
	for <linux-cifs@vger.kernel.org>; Fri, 25 Dec 2026 22:05:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LEfjjWhE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CA2391F000D9;
	Fri, 25 Dec 2026 22:05:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798236349;
	bh=bE/yw01a7N/Ut73RnmIcut1KfemlktztPKOZUMoDHw4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LEfjjWhEyHNVuBpFzZXn5HbuzGwOSRh8lu+gZXU1QCCvL8/Wz9iQZVJY38aL9Xef4
	 MbG6a07AhULxATfznXgwMekmDeeEjbOi+ZqUH+bm9TTav+wK7Z+JVIGPo1si/9ISXU
	 qweL6ANJcP6FNNrpqIA9vf/hMQOIJZcm2B3duCb/4eDlmxDOp5C18TRngazF2sukfA
	 BwTsh9Hg0KzrOY2CpsQJA7Tv692fJar7I7YF14u6M6zEI47a5OQevOspaKs5SoCjD3
	 +ktm/eG0k2DwDaJEjcLTPktYUinYu+dG0J/mefVlzKItnDyw+iGnXr2gtkaQ22Pv6i
	 nQIRTG1ok7BBg==
Message-ID: <sashiko-outbox-288479@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 1/2] ksmbd: do not turn the ACL mask into group
 permissions
Reply-To: sashiko-reviews@lists.linux.dev
To: "Michail Andreas Michalopoulos" <mike.michalo@gmail.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261225215202.73604-1-mike.michalo@gmail.com>
References: <20261225215202.73604-1-mike.michalo@gmail.com>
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
Date: Fri, 25 Dec 2026 22:05:49 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] ksmbd: premature ACL removal in set_info_sec() leaks mask on
  error
- [High] ksmbd: TOCTOU races across unlocked ACL/mode/gid steps in
  set_info_sec()
- [Medium] ksmbd: unchecked ACL removal failure in set_info_sec()
  clobbers mask
--

commit e2a496f3457825197bd9289e524a6d189199063e
Author: Michail Andreas Michalopoulos <mike.michalo@gmail.com>

ksmbd: do not turn the ACL mask into group permissions

This commit saves the owning group's permission bits from the existing
POSIX access ACL before removing it, fills in missing group IDs on
ACL_GROUP entries from inode->i_gid, and applies the saved group bits in
notify_change() when no new POSIX ACL is installed.

> diff --git a/fs/smb/server/smbacl.c b/fs/smb/server/smbacl.c
> index 75ad9a6148fd7..384da7d25194a 100644
> --- a/fs/smb/server/smbacl.c
> +++ b/fs/smb/server/smbacl.c
> @@ -1490,6 +1490,47 @@ static unsigned int smb_parent_derived_rights(stru=
ct ksmbd_conn *conn,
>  	return rights & want;
>  }
> =20
> +/*
> + * The permission bits of the owning group. With a POSIX ACL, the group =
bits of
> + * i_mode are the mask, which can have more bits than the group's own en=
try.
> + */
> +static int get_group_mode(const struct mnt_idmap *idmap,
> +			  const struct path *path, umode_t *mode)
> +{
> +	struct inode *inode =3D d_inode(path->dentry);
> +	struct posix_acl_entry *pa, *pe;
> +	struct posix_acl *acl;
> +
> +	/* i_mode and the ACL have to belong together */
> +	inode_lock_shared(inode);
> +	*mode =3D inode->i_mode & 0070;
> +	acl =3D vfs_get_acl(idmap, path->dentry, XATTR_NAME_POSIX_ACL_ACCESS);
> +	inode_unlock_shared(inode);
> +	if (IS_ERR(acl)) {
> +		if (acl =3D=3D ERR_PTR(-ENODATA) || acl =3D=3D ERR_PTR(-EOPNOTSUPP))
> +			return 0;
> +		return PTR_ERR(acl);
> +	}
> +
> +	FOREACH_ACL_ENTRY(pa, acl, pe) {
> +		if (pa->e_tag =3D=3D ACL_GROUP_OBJ)
> +			*mode &=3D pa->e_perm << 3;
> +	}
> +	posix_acl_release(acl);
> +	return 0;
> +}

[Severity: High]
Can dropping inode_lock_shared() in get_group_mode() allow concurrent
set_info_sec() calls to turn the old ACL mask into group permissions?

ksmbd_vfs_remove_acl_xattrs() removes system.posix_acl_access while leaving
the old mask bits in inode->i_mode & 0070, and then releases the inode lock
before notify_change() runs.  On a file with i_mode 0670 and a POSIX ACL
with group::--- and mask::rwx, two concurrent SMB2_SET_INFO requests can
interleave like this:

CPU0                                    CPU1
set_info_sec()
  get_group_mode() -> 000
  ksmbd_vfs_remove_acl_xattrs()
    (ACL removed, i_mode still 0670)
                                        set_info_sec()
                                          get_group_mode()
                                            i_mode & 0070 -> 070
                                            vfs_get_acl() -> -ENODATA
                                            returns cf_group_mode =3D 070
  notify_change() -> i_mode =3D 0600
                                          notify_change()
                                            i_mode =3D 0670  <-- mask leaked

CPU1 sees no ACL and preserves the old 070 mask bits as cf_group_mode, then
writes 0670 after CPU0 finishes, permanently leaving the file ACL-less with
group::rwx.

In addition, any concurrent open() by an owning-group member between
ksmbd_vfs_remove_acl_xattrs() and notify_change() sees no ACL and i_mode
0670, transiently widening access to the old mask.

A concurrent chmod() or setfacl() tightening group permissions after
get_group_mode() unlocks can also be overwritten by the stale
cf_group_mode, and reading inode->i_gid without inode_lock() before
set_acl_group() can stamp a stale gid if chgrp() runs concurrently.

[ ... ]

> @@ -1614,6 +1665,11 @@ int set_info_sec(struct ksmbd_conn *conn, struct k=
smbd_tree_connect *tcon,
>  		}
>  	}
> =20
> +	/* The old ACL is gone. Without a new one, its mask must not stay. */
> +	if (!acl_set && !fattr.cf_posix_mode)
> +		newattrs.ia_mode =3D (newattrs.ia_mode & ~0070) |
> +				   fattr.cf_group_mode;

[Severity: Medium]
What happens if ksmbd_vfs_remove_acl_xattrs() fails to remove the existing
POSIX ACL?

set_info_sec() ignores its return value, and ksmbd_vfs_remove_acl_xattrs()
returns 0 without removing any ACL if ksmbd_vfs_listxattr() fails (for
example with -ENOMEM or -ERANGE on concurrent xattr growth).  If the old
ACL survives and no new ACL is installed, replacing the 0070 bits of
newattrs.ia_mode with fattr.cf_group_mode causes notify_change() ->
posix_acl_chmod() -> __posix_acl_chmod_masq() to overwrite the surviving
ACL's ACL_MASK, stripping effective permissions from all named ACL_USER and
ACL_GROUP entries.

> +
>  	inode_lock(inode);
>  	rc =3D notify_change(idmap, path->dentry, &newattrs, NULL);
>  	inode_unlock(inode);

[Severity: High]
Does removing the POSIX ACL before notify_change() permanently leak the old
ACL mask into group permissions when notify_change() fails?

ksmbd_vfs_remove_acl_xattrs() calls set_posix_acl() with a NULL acl, which
deletes system.posix_acl_access without updating inode->i_mode on
filesystems such as ext4, btrfs, and xfs.  An unprivileged file owner can
send an SD with an empty DACL and an unauthorized owner or non-member group
SID: vfs_remove_acl() succeeds because the caller owns the file, and
notify_change() then fails with -EPERM in setattr_prepare().

set_info_sec() returns without updating i_mode or restoring the ACL,
permanently leaving a file that had group::--- and mask::rwx with no POSIX
ACL and group::rwx.  The same occurs if mnt_want_write() fails after
ksmbd_vfs_remove_acl_xattrs().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225215202.7360=
4-1-mike.michalo@gmail.com?part=3D1
