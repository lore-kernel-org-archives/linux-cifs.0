Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798238147;
	b=gusi1x3BgGWaUK5UL1NsZy/xrOKlH13yAzi7jM4mQKCfu5fF6Zqeud4zpd2TLpHHGcen
	 zkYo2TPuHwW3MRLLijhY+vyV02zmZo2jogu5Kn6luXZ8XtzfusiBAqsB4nT1FDOvQxMjS
	 orOWo6ye75w6kmOd9fwcrICRNnQTMq/PdYplHD6czNuNyGUzAgcIadM6MOgG5ag5qhW3Y
	 9FbFVFbf4savTmrd5o0612iWRPCews44Aj2oK4ug8fKVlPZCg2wQXXs+t0s4m7s5xxfCZ
	 CC8uItyWN8Eye9NhM8bQ7z2qn1aj0faytk8biEsw+1lH5r5vgk6drY8l2itMuouaeSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798238147;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=0Viy0o/TuZDP1NckUE0Zb0E6p2liXtL0aVDE8sYizQM=;
	b=Puq1Z61i1QVLPFSEjFnfEanp+dnfGOhOoS2tR5oeRy0+30TR7W0lIRE+WGoShsg0rQjy
	 tdmvbba5mz6N0ceKpa5tDUgaSEN2v7QiO6gRuqwsepp/oujQnx7DNLHgrHj9l71Z/jzqg
	 68R7tA/WD6amtH1UnukuMsUr/P8jhbYir1tngwQU0xdY+laFFxocSSM49GtwD3lWBgH2V
	 TJGiEv+gXunmBpUYNLHJPpTfKrp0vpK9HbdY29rBZ8tC+VQthT61x4hZ76xDUlmx2QMoB
	 EgIo+nV4gVigH/9B2hP2zp0C4ENSey51jK6Orvl8hdS+N61DsjGTK/bu8WIU+Em+o0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XCoZT1Al;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FA3B606A31A
	for <linux-cifs@vger.kernel.org>; Fri, 25 Dec 2026 22:35:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XCoZT1Al
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 298D31F000DA;
	Fri, 25 Dec 2026 22:35:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798238147;
	bh=0Viy0o/TuZDP1NckUE0Zb0E6p2liXtL0aVDE8sYizQM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XCoZT1AlP0MSH/5V633kMHB1ot4YzZox4sO+TvzTS4WVCfeuUZZ+6+C3xVHQBPy7M
	 iWhvo52ZHDCsp1SSYZfYJB3SZvFUSPZ/91Z3721dGlOHCZcpM+tywwXZpEMXsER6XX
	 a/F9hPVSIzA5iOXasUKLDLGV4aMJkj47vaOT9SHKFdBEZzrfI3d1gFedez9wRQTLBy
	 uJ1sDU4DFmkfT/gnl/BIUGp0+vGkjwbBzzcix0wpG8EAXTx6Dv2NxESKDxcKkExpBw
	 5AhREfsty2NFz3zs3HUVZSarwhZfjawCRLMJdmFE2G9CPFeiaeoBbEuu/YYAunIr+1
	 JMIV+hmeZEo+Q==
Message-ID: <sashiko-outbox-288493@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 2/2] ksmbd: do not grant access for a deny ACE
Reply-To: sashiko-reviews@lists.linux.dev
To: "Michail Andreas Michalopoulos" <mike.michalo@gmail.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261225222027.74138-2-mike.michalo@gmail.com>
References: <20261225222027.74138-1-mike.michalo@gmail.com>
 <20261225222027.74138-2-mike.michalo@gmail.com>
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
Date: Fri, 25 Dec 2026 22:35:46 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] ksmbd: stale cf_mode in parse_dacl() undoes ACL_USER_OBJ and
  ACL_MASK
- [High] ksmbd: parse_dacl() ignores owner and group deny ACEs in
  DACL-only SDs
- [High] ksmbd: remove_posix_acl() bypasses LSM, EVM/IMA, and fsnotify
  ACL hooks
- [Medium] ksmbd: zero-mode allow ACE forces read and blocks deny ACEs
  in parse_dacl()
- [Medium] ksmbd: TOCTOU race on cur_mode in set_info_sec() can re-grant
  revoked access
--

commit 0f6eb4f4f53c112eef2fc6d0d993b36e556f3434
Author: Michail Andreas Michalopoulos <mike.michalo@gmail.com>

ksmbd: do not grant access for a deny ACE

This commit changes parse_dacl() so deny ACEs subtract their named bits
instead of granting the complement, preserving current mode bits (or others'
bits for named users) when no allow ACE is present.

> diff --git a/fs/smb/server/smbacl.c b/fs/smb/server/smbacl.c
> index 27c03dfc00fa4..418ffa4e6961e 100644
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
Can an allow ACE that maps to zero mode bits (such as allow Delete) force
read access and suppress a later deny Read ACE for the same principal?

In set_user_perms(), an allow ACE with perms =3D=3D 0 sets user->perms.allow
to 0004 and clears user->perms.deny.  A subsequent deny Read ACE for the
same user then hits the !user->perms.deny early return and is ignored,
leaving the user with read access.

In set_class_mode(), *allowed |=3D class marks the entire 3-bit class as
finalized on the first allow ACE regardless of which bits it granted.  An
allow owner Delete (or Write) ACE followed by deny owner Read returns early
without recording 0400 in *denied, and parse_dacl() then forces read via
acl_mode |=3D 0004 & ~(denied >> 6); similarly, an earlier allow Everyone
Delete ACE suppresses a later allow Everyone Read ACE.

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
Can a concurrent chmod or setfacl race with the unlocked cur_mode snapshot
and cause a deny-only ACE to re-grant revoked permissions?

set_info_sec() snapshots fattr.cf_mode and fattr.cf_group_mode under
inode_lock_shared(inode) and drops the lock before parse_sec_desc() ->
parse_dacl() computes deny-only permissions from cur_mode.  When
set_info_sec() later takes inode_lock(inode), it does not re-evaluate mode,
fattr.cf_acls, or fattr.cf_dacls:

CPU0                                  CPU1
set_info_sec() (deny Everyone Write)
  inode_lock_shared(inode)
  snapshot cur_mode =3D 0666
  inode_unlock_shared(inode)
                                      chmod(0600)
                                        inode_lock(inode)
                                        i_mode =3D 0600
                                        inode_unlock(inode)
  parse_dacl()
    cur_mode 0666 -> others r--
  inode_lock(inode)
  notify_change() / replace_posix_acls()
    applies stale mode/ACL            <-- re-grants revoked read
  inode_unlock(inode)

The stale cur_mode causes a deny-only ACE to restore read access that CPU1
already revoked.

[ ... ]

> @@ -538,17 +584,34 @@ static int parse_dacl(const struct mnt_idmap *idmap,
>  		goto out;
>  	}
> =20
> +	/* The owner keeps the current bits if only deny ACEs name other users =
*/
> +	if (acl_state.users->n && !acl_state.owner.allow)
> +		acl_state.owner.allow =3D (cur_mode & 0700) >> 6;

[Severity: High]
Does parse_dacl() ignore owner and group deny ACEs when a client sends a
DACL-only security descriptor?

When an SMB2_SET_INFO request omits the owner and group SIDs,
parse_sec_desc() leaves pownersid and pgrpsid NULL.  A deny ACE naming the
file owner SID then misses the pownersid check and falls into the named-user
else branch, recording an ACL_USER entry while leaving acl_state.owner.allow
unset.  This check then restores the owner's full pre-existing cur_mode bits
into ACL_USER_OBJ; because acl_permission_check() and posix_acl_permission()
decide owner access solely from i_mode >> 6 and ACL_USER_OBJ without
consulting ACL_USER, the owner deny ACE has no effect.

Likewise, with pgrpsid NULL, a deny ACE naming the owning Unix group SID
falls into the else branch, fails sid_to_id() with SIDOWNER, and is silently
dropped, leaving the owning group unrestricted.

[ ... ]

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

[Severity: High]
Does leaving the owner and group bits of fattr->cf_mode stale undo
ACL_USER_OBJ and ACL_MASK when replace_posix_acls() runs?

parse_dacl() updates fattr->cf_mode only in the others_found branch, not for
owner_found or group_found.  In set_info_sec(), mode is built from the stale
fattr.cf_mode & 0777, and replace_posix_acls() calls notify_change() with
that mode right after set_posix_acl().  That invokes posix_acl_chmod() ->
__posix_acl_chmod_masq(), overwriting ACL_USER_OBJ and ACL_MASK from the
stale mode.

As a result, an owner deny ACE on a 0600 file has ACL_USER_OBJ and
i_mode >> 6 immediately reverted to rw-, leaving the owner with full access.
On a 0606 file, a named-user deny Write ACE has ACL_MASK overwritten to 0;
acl_permission_check() then sees (mode & S_IRWXG) =3D=3D 0, skips check_acl=
(),
and falls through to the rw- other bits, granting the denied user write
access (and on a 0600 file, newly granted group and user ACL entries are
masked to zero).  On filesystems without POSIX ACL support, owner and group
deny ACEs never update i_mode at all.

[Severity: High]
Does remove_posix_acl(), introduced in commit "ksmbd: do not turn the ACL
mask into group permissions", bypass LSM, EVM/IMA, and fsnotify ACL-removal
hooks?

fs/smb/server/smbacl.c:remove_posix_acl() {
	int rc =3D set_posix_acl(idmap, dentry, type, NULL);

	return rc =3D=3D -ENODATA || rc =3D=3D -EOPNOTSUPP ? 0 : rc;
}

Unlike vfs_remove_acl(), calling set_posix_acl(..., NULL) directly skips
security_inode_remove_acl(), security_inode_post_remove_acl(),
fsnotify_xattr(), and delegation-break retries.  Because set_info_sec() runs
notify_change() before replace_posix_acls(), removing the POSIX ACL without
security_inode_post_remove_acl() leaves security.evm stale after ACL removal
and bypasses LSM ACL-removal checks.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225222027.7413=
8-1-mike.michalo@gmail.com?part=3D2
