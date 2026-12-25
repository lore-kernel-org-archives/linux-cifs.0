Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798236448;
	b=IRgQHhzDEzi/fgQ98HX5LXbAPsk1IJ+X/jkj8FQzItoyuO/szeqFmudKqH72eoLC/lZk
	 5ORQtvWJAGAN+drf77ErhTSh97ai7FbFc3iUXFw0Dw0HoPQcMBHDLT1TBxXsLDJ1sFyGA
	 NImyO8bwLf3wZZKVaIOzf4RXKIvIkM3FWFK6VdUgxj8xQDzmm8Y3MfELq84XoQrb+OYJo
	 irADf1NfUjZh0SJ/az+oU6O7fwKZL+ovQXB/LTR7xTX4vNuoR+NiP93r4UdPzhhQNuCgd
	 yyPCJoP5xdvmXu2+5oNPoUrYD9/OoRuggJuC5uQzbrdIbuvtE8kfJgy+Ovu1BU+RMtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798236448;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=0HR3psO7vuLswnLgoDcwkGLq4r0MgMK6QsdV0aosJ4g=;
	b=29VM6KwBG0ksX1LI5zVFGjXZhGdj3p8iy1Mq2Gh/PbpnGnZisd7vE3XdxPsO75V1bbQc
	 GevbVpGbDyZ3bz1NQWbCoil7HlPQCpjj1/v06FNB78SKhLoQbldM+By1d9M2G37u50xCC
	 e1X0two5zhD7d4Y2ImAWSEzOwrhhadUoWMRjpWpucvs+HiueVtUzc6BR7qwFjP6SHJ5Oj
	 AxBGrOpunPTZd59J2wkbo6PkjgyzI6TDilq/2tnqM2BhE3oDwOA4b+VP/kh9SQlvZA1js
	 K2cVOB3QXiGlqdkBbdPdXr/J9jlx+QaboMYgeHS1x46wPTCzT4hOVluVtwUFhpkiGWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DYzayhHW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C3BF606A31A
	for <linux-cifs@vger.kernel.org>; Fri, 25 Dec 2026 22:07:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DYzayhHW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 908131F000D9;
	Fri, 25 Dec 2026 22:07:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798236447;
	bh=0HR3psO7vuLswnLgoDcwkGLq4r0MgMK6QsdV0aosJ4g=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DYzayhHWZBnxZZECfYpluAaYoMiHniu9C/fRTG/X/wRO8CA/2IKdl8cmqeDG1K0nt
	 Ce/yyY0HCAlKsCvs1diAplZ+c6Sx3ry79YkjDuNW2WayM0ymb5Fe7eRjARfwojye+y
	 QAUW4DYcmNrXX7zMq50s8Jb6pyCyMk5LcDVqccyPTuH5VrTw5gN29oArx+XSLa3Qi0
	 ncPmqvhfTiejRWIezotXAqE4wXBURv1wa4e1XNOuSR8lFCumtE7AHGGy/dPO9wAQVA
	 1dJLaK1FHArQJySVturH3VIkVRpfl2bp2PzQjDmaGLb6+Io5QR9WY8+L5aiCN4F+Vh
	 L4pC6TOmBS5eQ==
Message-ID: <sashiko-outbox-288481@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/2] ksmbd: do not grant access for a deny ACE
Reply-To: sashiko-reviews@lists.linux.dev
To: "Michail Andreas Michalopoulos" <mike.michalo@gmail.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261225215202.73604-2-mike.michalo@gmail.com>
References: <20261225215202.73604-1-mike.michalo@gmail.com>
 <20261225215202.73604-2-mike.michalo@gmail.com>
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
Date: Fri, 25 Dec 2026 22:07:27 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] ksmbd: notify_change() clobbers owner/group deny ACEs in
  set_info_sec()
- [Medium] ksmbd: DACL-only owner deny ACE bypassed via ACL_USER_OBJ in
  parse_dacl()
- [Medium] ksmbd: parse_dacl() zeroes omitted group or owner ACL bits on
  partial DACLs
- [Medium] ksmbd: allow ACE without read blocks later deny-read ACE in
  parse_dacl()
- [Medium] ksmbd: unsynchronized mode/ACL TOCTOU in set_info_sec() and
  parse_dacl()
--

commit 234823ec7486aafc7330dfbd8072037c52c7a671
Author: Michail Andreas Michalopoulos <mike.michalo@gmail.com>

ksmbd: do not grant access for a deny ACE

This commit changes parse_dacl() so deny ACEs no longer invert their
permission mask into granted bits, and instead track denied bits separately
from allowed bits for owner, group, others, and named users.

> diff --git a/fs/smb/server/smbacl.c b/fs/smb/server/smbacl.c
> index 384da7d25194a..b27fab4af0206 100644
> --- a/fs/smb/server/smbacl.c
> +++ b/fs/smb/server/smbacl.c

[ ... ]

> @@ -382,6 +379,70 @@ static bool smb_sid_equal(const struct smb_sid *a, c=
onst struct smb_sid *b)
>  	return a->num_subauth =3D=3D b->num_subauth && !compare_sids(a, b);
>  }
> =20
> +/*
> + * Apply an ACE to the permission bits of one class (0700, 0070 or 0007).
> + * The first allow ACE of a class sets its bits, except for those that an
> + * earlier deny ACE names. Without an allow ACE, the class keeps its cur=
rent
> + * bits, except for the denied ones.
> + */
> +static void set_class_mode(umode_t cur_mode, umode_t class, umode_t ace_=
mode,
> +			   bool deny, umode_t *mode, umode_t *allowed,
> +			   umode_t *denied)
> +{
> +	if (*allowed & class)
> +		return;
> +
> +	if (deny) {
> +		*denied |=3D ace_mode & class;
> +		ace_mode =3D cur_mode;
> +	} else {
> +		*allowed |=3D class;
> +	}
> +	*mode =3D (*mode & ~class) | (ace_mode & class & ~*denied);
> +}
> +
> +/*
> + * The same for a named user. perms.deny stays set until an allow ACE fo=
r the
> + * user is found. If there is none, set_denied_users() sets the bits.
> + */
> +static void set_user_perms(struct posix_acl_state *state, kuid_t uid,
> +			   u32 perms, bool deny)
> +{
> +	struct posix_user_ace_state *user =3D state->users->aces;
> +	int i;
> +
> +	for (i =3D 0; i < state->users->n; i++, user++) {
> +		if (uid_eq(user->uid, uid))
> +			break;
> +	}
> +
> +	if (i =3D=3D state->users->n) {
> +		user->uid =3D uid;
> +		state->users->n++;
> +	} else if (!user->perms.deny) {
> +		return;
> +	}
> +
> +	if (deny) {
> +		user->perms.deny |=3D perms;
> +	} else {
> +		user->perms.allow =3D (perms | 0004) & ~user->perms.deny;
> +		user->perms.deny =3D 0;
> +	}
> +}

[Severity: Medium]
Can an allow ACE without read block a later deny-read ACE for the same SID?

In set_class_mode(), an allow ACE such as Allow Owner: Write sets *allowed
for the whole class, so a subsequent Deny Owner: Read returns early without
recording the read bit in *denied.  parse_dacl() then forces read (0004)
onto the owner via (allowed & 0700) and ~(denied >> 6), granting read in
the default ACL despite the denial.

The same happens in set_user_perms(): an allow ACE without read adds 0004
and clears user->perms.deny, causing a later deny-read ACE for that user to
return early and leaving the user with POSIX read in both access and
default ACLs.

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

[Severity: Medium]
Is cur_mode safe from racing with concurrent mode or ACL updates?

set_info_sec() reads inode->i_mode unlocked and then calls get_group_mode(),
which takes and drops inode_lock_shared(inode).  Nothing serializes that
snapshot with parse_dacl(), set_posix_acl(), and notify_change(), so a
deny-only update can overwrite a concurrent permission change:

CPU0 (SMB2_SET_INFO: deny Everyone W)   CPU1 (chmod 0600)
set_info_sec()
  fattr.cf_mode =3D inode->i_mode (0666)
  get_group_mode()
  parse_dacl() -> 0664 from cur_mode
                                        chmod_common()
                                          inode_lock(inode)
                                          notify_change(..., 0600)
                                          inode_unlock(inode)
  inode_lock(inode)
  notify_change(..., 0664)  <-- re-grants revoked read bits
  inode_unlock(inode)

Separately, ksmbd_vfs_remove_acl_xattrs() removes the access ACL before
notify_change() runs, which on ext4, btrfs, and xfs leaves the old ACL mask
in inode->i_mode & 0070.  A concurrent get_group_mode() in that window sees
-ENODATA from vfs_get_acl() and captures the stale mask as
fattr.cf_group_mode, persisting it as owning-group permissions.

[ ... ]

> @@ -538,17 +584,34 @@ static int parse_dacl(const struct mnt_idmap *idmap,
>  		goto out;
>  	}
> =20
> +	/* The owner keeps the current bits if only deny ACEs name other users =
*/
> +	if (acl_state.users->n && !acl_state.owner.allow)
> +		acl_state.owner.allow =3D (cur_mode & 0700) >> 6;
> +
> +	default_acl_state.owner =3D acl_state.owner;

[Severity: Medium]
What happens when a DACL-only SMB2_SET_INFO contains a deny ACE for the
file owner's SID?

Without OWNER_SECINFO, sd->owner is NULL and parse_sec_desc() passes
pownersid =3D NULL to parse_dacl().  The owner's deny ACE then falls into t=
he
named-user branch, recording an ACL_USER entry in acl_state.users while
leaving acl_state.owner.allow at 0.

This fallback then sets ACL_USER_OBJ (and default_acl_state.owner.allow) to
the full pre-deny cur_mode owner bits.  Because posix_acl_permission()
matches ACL_USER_OBJ before ACL_USER for the inode owner, the owner's deny
ACE is bypassed.

[Severity: Medium]
Does parse_dacl() preserve omitted group or owner bits when building a
POSIX ACL from a partial DACL?

init_acl_state() zeroes acl_state and default_acl_state, and only
owner.allow is restored from cur_mode when acl_state.users->n is non-zero.
If a DACL has only a named-user or owner deny ACE and no group ACE,
group.allow remains 0 and installs ACL_GROUP_OBJ as ---; because ACL_MASK
is present, notify_change() -> __posix_acl_chmod_masq() updates ACL_MASK
instead of ACL_GROUP_OBJ, permanently revoking the owning group's access.

Similarly, if a directory DACL has only a group ACE (owner_found is false
and acl_state.users->n is 0), default_acl_state.owner.allow remains 0,
installing default:user::--- and stripping owner permissions from newly
created children.

> +	memcpy(default_acl_state.users, acl_state.users,
> +	       struct_size(acl_state.users, aces, acl_state.users->n));
> +
> +	/* Without an ACE for Everyone, the default ACL gives others nothing */
> +	acl_mode =3D others_found ? mode : cur_mode;
> +	set_denied_users(&acl_state, acl_mode & 0007);
> +	set_denied_users(&default_acl_state, mode & 0007);
> +
>  	if (owner_found) {
> -		/* The owner must be set to at least read-only. */
> -		acl_state.owner.allow =3D ((mode & 0700) >> 6) | 0004;
> +		acl_mode =3D (mode & 0700) >> 6;
> +		/* An allow ACE gives at least read, unless a deny ACE names it */
> +		if (allowed & 0700)
> +			acl_mode |=3D 0004 & ~(denied >> 6);
> +
> +		acl_state.owner.allow =3D acl_mode;
>  		acl_state.users->aces[acl_state.users->n].uid =3D fattr->cf_uid;
>  		acl_state.users->aces[acl_state.users->n++].perms.allow =3D
> -			((mode & 0700) >> 6) | 0004;
> -		default_acl_state.owner.allow =3D ((mode & 0700) >> 6) | 0004;
> +			acl_mode;
> +		default_acl_state.owner.allow =3D acl_mode;
>  		default_acl_state.users->aces[default_acl_state.users->n].uid =3D
>  			fattr->cf_uid;
>  		default_acl_state.users->aces[default_acl_state.users->n++].perms.allo=
w =3D
> -			((mode & 0700) >> 6) | 0004;
> +			acl_mode;
>  	}
> =20
>  	if (group_found) {

[Severity: High]
Does notify_change() in set_info_sec() clobber the owner and group
permissions computed here?

parse_dacl() writes the restricted owner and group bits into acl_state and
sets acl_state.mask.allow =3D 0x07, but never updates the 0700 or 0070 bits
of fattr->cf_mode.  set_info_sec() then passes that stale fattr.cf_mode to
notify_change() after set_posix_acl() has already installed fattr.cf_acls:

fs/smb/server/smbacl.c:set_info_sec() {
	...
	newattrs.ia_valid |=3D ATTR_MODE;
	...
		newattrs.ia_mode =3D (inode->i_mode & ~0777) |
				   (fattr.cf_mode & 0777);
	...
		rc =3D set_posix_acl(idmap, path->dentry,
				   ACL_TYPE_ACCESS, fattr.cf_acls);
	...
	if (!acl_set && !fattr.cf_posix_mode)
		newattrs.ia_mode =3D (newattrs.ia_mode & ~0070) |
				   fattr.cf_group_mode;

	inode_lock(inode);
	rc =3D notify_change(idmap, path->dentry, &newattrs, NULL);
	...
}

On POSIX-ACL filesystems, notify_change() runs posix_acl_chmod() ->
__posix_acl_chmod_masq(), which overwrites ACL_USER_OBJ with the stale
owner bits and clobbers ACL_MASK with the stale group/mask bits.  Because
posix_acl_permission() checks ACL_USER_OBJ before ACL_USER, owner deny ACEs
are defeated, and a narrow prior group/mask (such as 0600) revokes
effective permissions of named users and groups.

When POSIX ACLs are not set (!acl_set), set_info_sec() also restores the
pre-deny fattr.cf_group_mode, so neither owner nor group deny ACEs take
effect on inode->i_mode.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225215202.7360=
4-1-mike.michalo@gmail.com?part=3D2
