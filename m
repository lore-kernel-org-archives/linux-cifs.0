Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798218693;
	b=Uv6IJGzeKuE/X7CbYoT+a901Gvc4rSmJCj4/o6eVHcuv8QpWJF3i4MgJcKkHfBHCpU20
	 uSs7eWVfa3ZR4QezMQWJGnn3zDE/NflBCHMvkEbCiS2QtODZGzz5iHLWGz7ajNxb1IrGG
	 gp9/MmVf0z3QaVODYMUoYVj5RJP9rPLeYdd4BeU2AH9DouAt9/UFBXS2PMlvy5jQzffEA
	 GpxFuFeHh6MiTehJh2fI3vsrHNkr8IO4K+22wza1dZvA4Uc9rxiptUlBmnw4HTHJ7pLuu
	 +ynq1+GMW9nqUjnRT9nxXJUc0ENqos9LR+zyWSW2ssx1r81s2PFf/y3VQ2GD9cUDw4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798218693;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=aPdkLL4cKXuVzk0cYhKdcKfnKZkKNiDDqiyJolENu9M=;
	b=cAGSo2ux5xqp26ln8Hsu1BjUq0UDS7NmwdGS9IEEuh0W9jmzEmFMf34FN+5+YcDcYqsf
	 Vh605HmE2i2Pd5cOHZNrl+86b1nfeR8XB7YXSFYF6GjjskwdT1oOhYCXUi6cTDIq/ttoy
	 adXJKMMwR3wpvT1pwNTMopr+0p2XmdJflsM9xWM2rttA4b+LwFRiAy3iPTkrBnNHSugxk
	 isC1czdPhfaX//LgebgtR337UEhk4DTrYJ2ZqF7UDm1/By4OYBIDNOw4IbNeiPL6Ij171
	 b2Xs3nx6PzJsBgXK2kZS8eWqtiEd0QPiwkncOvzBgcmJ4g5lqiXCxT2L2fyYEjJoi2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BNuqkOGD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88874606A31A
	for <linux-cifs@vger.kernel.org>; Fri, 25 Dec 2026 17:11:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BNuqkOGD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 19F641F000D9;
	Fri, 25 Dec 2026 17:11:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798218693;
	bh=aPdkLL4cKXuVzk0cYhKdcKfnKZkKNiDDqiyJolENu9M=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BNuqkOGDrflV6ijB/e7Je/fc+aari4rzA98auTjZDD56YIYg17zZXZRsMRIDZ50kD
	 a8gOXgJzEdlpc5ilGoQtC7qhCOd6gqaxG0WTFJuB5l64XMniWu22DAVbWc0Y7c7Heh
	 yH9GWwTo7BXFrN56HyeN3VBrDBxWe65Lo8M7Wv8KyA+wyU3f0owzsBSSySXgbHYG+k
	 ECsGJR9mvsMYtlNOxQut7XnSbRwI+XC2SHTCnT7N9U0Y6irRUz7uyT+KjwupjyF4/2
	 a5tNk9SyfXk0hOKKZHx9rEon92dSrA/8I4h2U9Ykz8Fxg3HYdKXCniCUai1WT29n2V
	 wJCXlGcN0t8Gw==
Message-ID: <sashiko-outbox-288356@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/2] ksmbd: do not grant access for a deny ACE
Reply-To: sashiko-reviews@lists.linux.dev
To: "Michail Andreas Michalopoulos" <mike.michalo@gmail.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261225165417.70173-2-mike.michalo@gmail.com>
References: <20261225165417.70173-1-mike.michalo@gmail.com>
 <20261225165417.70173-2-mike.michalo@gmail.com>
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
Date: Fri, 25 Dec 2026 17:11:32 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] ksmbd: owning_group_mode() calls get_inode_acl() instead of
  vfs_get_acl()
- [Medium] ksmbd: parse_dacl() forces read bit for owner_found even on
  deny ACEs
- [Medium] ksmbd: owning_group_mode() calls get_inode_acl() without
  FS_POSIX_ACL guard
- [Medium] ksmbd: unlocked TOCTOU race in owning_group_mode() promotes
  ACL mask
--

commit dde2347f42258cedba5770bd78fedc6163bf0c21
Author: Michail Andreas Michalopoulos <mike.michalo@gmail.com>

ksmbd: do not grant access for a deny ACE

This commit updates parse_dacl() and access_flags_to_mode() so that deny
ACEs remove permissions instead of inverting them and granting bits not
named by the ACE.  Without an allow ACE, owner, group, and others keep
their current bits minus any denied bits, and named users inherit the
permissions of others minus any denied bits.

> diff --git a/fs/smb/server/smbacl.c b/fs/smb/server/smbacl.c
> index aeb8168829f0b..642a98a8677e3 100644
> --- a/fs/smb/server/smbacl.c
> +++ b/fs/smb/server/smbacl.c

[ ... ]

> @@ -393,9 +454,10 @@ static int parse_dacl(const struct mnt_idmap *idmap,
>  	struct ksmbd_ace *ace;
>  	struct posix_acl_entry *cf_pace, *cf_pdace;
>  	struct posix_acl_state acl_state, default_acl_state;
> -	umode_t mode =3D 0, acl_mode;
> +	umode_t mode =3D 0, acl_mode, allowed =3D 0, denied =3D 0;
>  	bool owner_found =3D false, group_found =3D false, others_found =3D fal=
se;
> -	bool nfs_mode_found =3D false;
> +	bool nfs_mode_found =3D false, deny;
> +	umode_t cur_mode =3D (fattr->cf_mode & ~0070) | fattr->cf_group_mode;

[Severity: High]
Can owning_group_mode() miss the POSIX ACL and poison the inode ACL cache on
filesystems that only implement i_op->get_acl?

owning_group_mode() (added in commit "ksmbd: do not turn the ACL mask into
group permissions") calls get_inode_acl(inode, ACL_TYPE_ACCESS), which pass=
es
a NULL dentry to __get_acl().  On backing filesystems that implement
i_op->get_acl without i_op->get_inode_acl, such as ntfs3 and ecryptfs,
__get_acl() skips i_op->get_acl when the inode ACL is uncached, caches NULL
via set_cached_acl(), and returns NULL.

owning_group_mode() then returns inode->i_mode & 0070, leaking the POSIX ACL
mask into owning-group permissions via fattr->cf_group_mode.  Because
owning_group_mode() runs before parse_sec_desc(), even a rejected
SMB2_SET_INFO request leaves a negative NULL ACL cached on the inode until
eviction, causing later VFS checks to ignore the on-disk POSIX ACL.

set_info_sec() already has idmap and path->dentry, so querying the ACL with
vfs_get_acl() instead would avoid this.

[Severity: Medium]
Does owning_group_mode() break the build when CONFIG_FS_POSIX_ACL is
disabled?

owning_group_mode() calls get_inode_acl() without an
IS_ENABLED(CONFIG_FS_POSIX_ACL) guard, unlike the other call sites in ksmbd.
Because CONFIG_SMB_SERVER neither depends on nor selects FS_POSIX_ACL, and
get_inode_acl() has no stub when posix_acl.o is not built, configurations
with CONFIG_SMB_SERVER=3Dy/m and CONFIG_FS_POSIX_ACL=3Dn fail at link/modpo=
st
time with an undefined reference to get_inode_acl.

[Severity: Medium]
Can an unlocked race in owning_group_mode() still promote a stale POSIX ACL
mask into owning-group permissions?

set_info_sec() snapshots inode->i_mode and calls owning_group_mode() without
holding inode_lock(inode), while ksmbd_vfs_remove_acl_xattrs() drops
inode_lock(inode) before notify_change() updates i_mode.  On filesystems su=
ch
as ext4 and btrfs, removing the access ACL clears i_acl without modifying
i_mode, so two concurrent SMB2_SET_INFO calls on a file with group::--- and
mask::rwx (i_mode 0670) can interleave as follows:

CPU0                              CPU1
set_info_sec()
  ksmbd_vfs_remove_acl_xattrs()
    /* i_acl =3D NULL, i_mode 0670 */
                                  set_info_sec()
                                    owning_group_mode()
                                      get_inode_acl() -> NULL
                                      returns i_mode & 0070  <-- stale mask
                                    parse_dacl()
                                      /* installs 0070 as group perms */
  notify_change()

A similar window exists inside owning_group_mode() itself if a concurrent
setfacl -b and chmod run between reading inode->i_mode and calling
get_inode_acl().

[ ... ]

> @@ -439,37 +506,18 @@ static int parse_dacl(const struct mnt_idmap *idmap,
>  			}
>  			fattr->cf_posix_mode =3D true;
>  		} else if (pownersid && smb_sid_equal(ace->sid, pownersid)) {
> -			acl_mode =3D access_flags_to_mode(fattr,
> -							cpu_to_le32(ace->mask),
> -							ace->type);
> -			acl_mode &=3D 0700;
> -
> -			if (!owner_found) {
> -				mode &=3D ~(0700);
> -				mode |=3D acl_mode;
> -			}
> +			set_class_mode(cur_mode, 0700, acl_mode, deny, &mode,
> +				       &allowed, &denied);
>  			owner_found =3D true;

[ ... ]

> @@ -538,6 +584,19 @@ static int parse_dacl(const struct mnt_idmap *idmap,
>  		goto out;
>  	}
> =20
> +	/* The owner keeps the current bits if only deny ACEs name other users =
*/
> +	if (acl_state.users->n && !acl_state.owner.allow)
> +		acl_state.owner.allow =3D (cur_mode & 0700) >> 6;
> +
> +	default_acl_state.owner =3D acl_state.owner;
> +	memcpy(default_acl_state.users, acl_state.users,
> +	       struct_size(acl_state.users, aces, acl_state.users->n));
> +
> +	/* Without an ACE for Everyone, the default ACL gives others nothing */
> +	acl_mode =3D others_found ? mode : cur_mode;
> +	set_denied_users(&acl_state, acl_mode & 0007);
> +	set_denied_users(&default_acl_state, mode & 0007);
> +
>  	if (owner_found) {
>  		/* The owner must be set to at least read-only. */
>  		acl_state.owner.allow =3D ((mode & 0700) >> 6) | 0004;

[Severity: Medium]
Does the owner_found block undo an owner read denial and grant read on
deny-only owner ACEs?

owner_found is set even when only deny ACEs match pownersid, and the block
unconditionally ORs 0004 into both access and default ACL owner entries
without checking allowed or denied (unlike set_user_perms(), which masks off
denied bits with & ~user->perms.deny).

As a result, denying the owner Read on a 0600 file or directory is undone,
and a deny-only owner ACE on a 0000 or 0200 directory grants read in the
owner's ACL_USER entry and persists user::r-- and user:<owner>:r-- in
ACL_TYPE_DEFAULT for newly created children.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225165417.7017=
3-1-mike.michalo@gmail.com?part=3D2
