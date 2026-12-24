Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798149230;
	b=D2EH/Cj7iBpHBp/qFNHW/Zpm/094bTIr9oGNPS/s+ZjDNPAgYP3zFMohVSCNDOtNhSvK
	 4Yf6FnVw5UW6S95ugl1fUujhsqkb0AHEmUCdtt76J5k6SJVRhdU8j0JqMFrxRZByphNyw
	 hoA8NcLHmEtduMaDLpscAzF9Ol0Vz7RA+2trb/iEoNeBZta7/rUnjzBaoexF3Z6xJZqhY
	 nysfxmltMSB3Cll308uiwz3TjpVyhF7fgBnEutJRtxJIvMsVMHIb3YBinQrodvSGG9eqZ
	 dYxWGhlKaSBlPiFHvL+2KfJ5Hg/x+Tmxnt1Yjss+c+QjDo3gOipJKKFFlW2gWhlA4Xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798149230;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=RkYe1mClCSxUnLTNCdho9U+cC+5/wBGlCpbZezP17r0=;
	b=GugjRk5Q3dChwBWErE15upH9cCHSVGV1sVfckDju7KpZ9WSbQKv/m6YAbO/MrIP+XiVb
	 G/k0ZnxfZTMa/Tw4Sg/0IyqOWZEVxG7DxW0mba+4OqWPQRR0b0/Z8wyFoGAbJWQnJ4dje
	 tzZdhn1+p70Ktz9Ux1ik4TOhHpI7brXzCPZVUpIXGB9TI4C2OFykeLTp48jcT8P0EbHmc
	 97lPeYknEHCru8NgKf/sqol83x7SnKLCoDfi3hCyp6tzToJ9XfjTlmW1wO1uMdnr13BnY
	 TMY0qDJefCpP20w5plIKDVVQVZarx+nld/1ar7lXYqZqymNpIS0LCMgO5IfSswCPN5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nB+gSYjR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FBB8606A33D
	for <linux-cifs@vger.kernel.org>; Thu, 24 Dec 2026 21:53:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nB+gSYjR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 518121F000DA;
	Thu, 24 Dec 2026 21:53:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798149230;
	bh=RkYe1mClCSxUnLTNCdho9U+cC+5/wBGlCpbZezP17r0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nB+gSYjRs86EeoS6jNdIc/7o6YaOFaKmXkfPILwBfC7gqy18m7ihD0lhlK9a/Fl3o
	 Wzj9lTdBCf0F5ddHA5zzCGcIUvFum1eJktAB9XV7kxPAtfdkTXZpcS3NfGaYjPlFwr
	 Pnq6EZhLt+BR3xMDrHb6mIBYYEXiFhSXS3nEgxvsemUJq7+tfDAw0BgW7jZo1FU07Z
	 jItmEdMhYyFk5eePVZsNmWfOdl8QgPYIQ8sdaH+PkFejNpyff2vmUX4NkqLeAbPIou
	 zO8/loT319rFuz81dg/dTlA79sDTi7X0RCh+XNgw82cfuPZM2B8yDXVEIehWjLQgzU
	 y63GBE2DHVjBg==
Message-ID: <sashiko-outbox-287706@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ksmbd: do not grant access for a deny ACE
Reply-To: sashiko-reviews@lists.linux.dev
To: "Michail Andreas Michalopoulos" <mike.michalo@gmail.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261224212332.66960-1-mike.michalo@gmail.com>
References: <20261224212332.66960-1-mike.michalo@gmail.com>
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
Date: Thu, 24 Dec 2026 21:53:49 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] ksmbd: set_class_mode() reads ACL_MASK instead of ACL_GROUP_OBJ
  for group deny
- [Medium] ksmbd: set_denied_users() gives denied user more default ACL
  perms than others
- [Medium] ksmbd: parse_dacl() named-user ACE overwrites owner.allow
  with 0004
- [Medium] ksmbd: O(N^2) UID scan from duplicate set_user_perms() in
  parse_dacl()
--

commit 0a6d1faaeda83456ee4bab66d58ed346536dd87c
Author: Michail Andreas Michalopoulos <mike.michalo@gmail.com>

ksmbd: do not grant access for a deny ACE

This patch changes parse_dacl() so that deny ACEs mask out bits from
existing permissions or subsequent allow ACEs rather than inverting the
denied bits and granting the complement.

> diff --git a/fs/smb/server/smbacl.c b/fs/smb/server/smbacl.c
> index 25a7e3c5e664e..1e7e850f119a4 100644
> --- a/fs/smb/server/smbacl.c
> +++ b/fs/smb/server/smbacl.c

[ ... ]

> @@ -382,6 +379,70 @@ static bool smb_sid_equal(const struct smb_sid *a, c=
onst struct smb_sid *b)
>  	return a->num_subauth =3D=3D b->num_subauth && !compare_sids(a, b);
>  }
>
> +/*
> + * Apply an ACE to the permission bits of one class (0700, 0070 or 0007).
> + * The first allow ACE of a class sets its bits, except for those that an
> + * earlier deny ACE names. Without an allow ACE, the class keeps its cur=
rent
> + * bits, except for the denied ones.
> + */
> +static void set_class_mode(const struct smb_fattr *fattr, umode_t class,
> +			   umode_t ace_mode, bool deny, umode_t *mode,
> +			   umode_t *allowed, umode_t *denied)
> +{
> +	if (*allowed & class)
> +		return;
> +
> +	if (deny) {
> +		*denied |=3D ace_mode & class;
> +		ace_mode =3D fattr->cf_mode;
> +	} else {
> +		*allowed |=3D class;
> +	}
> +	*mode =3D (*mode & ~class) | (ace_mode & class & ~*denied);
> +}

[Severity: High]
When class is 0070, can copying fattr->cf_mode on a deny ACE elevate
owning-group permissions from ACL_MASK?

set_info_sec() initializes fattr.cf_mode from inode->i_mode, where the
group bits hold ACL_MASK rather than ACL_GROUP_OBJ whenever an extended
POSIX ACL is present (which ksmbd itself creates with mask rwx for any
named-user ACE).

On a 0600 file with ACL_GROUP_OBJ =3D --- and ACL_MASK =3D rwx, a DACL with
only a group deny ACE such as Deny group: Delete copies ACL_MASK into
mode.  parse_dacl() then writes those bits to ACL_GROUP_OBJ and
ACL_GROUP(cf_gid), granting group members access because of a deny ACE.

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
Can this linear scan over state->users->aces introduce an O(N^2) CPU
regression in parse_dacl()?

sd_parse_acl() accepts DACLs up to 65535 bytes, which can hold up to 1820
distinct named-user ACEs in a single SMB2_SET_INFO request.

Because parse_dacl() calls set_user_perms() twice per ACE for both
acl_state and default_acl_state (which receive identical entries, with
default_acl_state unused on regular files), one request can run over
3.3 million loop iterations in kernel worker context without cond_resched().

[ ... ]

> @@ -487,16 +536,16 @@ static int parse_dacl(const struct mnt_idmap *idmap,
>  				continue;
>  			}
>
> -			acl_state.owner.allow =3D ((acl_mode & 0700) >> 6) | 0004;
> -			acl_state.users->aces[acl_state.users->n].uid =3D
> -				temp_fattr.cf_uid;
> -			acl_state.users->aces[acl_state.users->n++].perms.allow =3D
> -				((acl_mode & 0700) >> 6) | 0004;
> -			default_acl_state.owner.allow =3D ((acl_mode & 0700) >> 6) | 0004;
> -			default_acl_state.users->aces[default_acl_state.users->n].uid =3D
> -				temp_fattr.cf_uid;
> -			default_acl_state.users->aces[default_acl_state.users->n++].perms.all=
ow =3D
> -				((acl_mode & 0700) >> 6) | 0004;
> +			acl_mode &=3D 0007;
> +			set_user_perms(&acl_state, temp_fattr.cf_uid, acl_mode,
> +				       deny);
> +			set_user_perms(&default_acl_state, temp_fattr.cf_uid,
> +				       acl_mode, deny);
> +			/* A deny ACE for another user is not about the owner */
> +			if (deny)
> +				acl_mode =3D (fattr->cf_mode & 0700) >> 6;
> +			acl_state.owner.allow =3D acl_mode | 0004;
> +			default_acl_state.owner.allow =3D acl_mode | 0004;

[Severity: Medium]
Can setting default_acl_state.owner.allow to acl_mode | 0004 here grant
owner read permission from a deny ACE for another user?

When a client sends a DACL-only security descriptor (so pownersid is NULL
and owner_found stays false) with a deny ACE for another user on a 0000
or 0200 directory, ORing 0004 into default_acl_state.owner.allow persists
owner read in ACL_TYPE_DEFAULT, which notify_change() does not overwrite.

With multiple named-user ACEs and no owner ACE, each later ACE also
overwrites default_acl_state.owner.allow, so a later deny ACE clobbers an
earlier allow ACE and a later allow ACE for a denied or duplicate user
writes its raw unmasked bits.

[ ... ]

> @@ -504,6 +553,10 @@ static int parse_dacl(const struct mnt_idmap *idmap,
>  		goto out;
>  	}
>
> +	acl_mode =3D others_found ? mode : fattr->cf_mode;
> +	set_denied_users(&acl_state, acl_mode & 0007);
> +	set_denied_users(&default_acl_state, acl_mode & 0007);
> +
>  	if (owner_found) {
>  		/* The owner must be set to at least read-only. */
>  		acl_state.owner.allow =3D ((mode & 0700) >> 6) | 0004;

[Severity: Medium]
Can set_denied_users() give a denied named user more default ACL
permissions than ACL_OTHER when others_found is false?

On a 0755 directory, setting a DACL with only a named-user deny ACE such
as Deny UserB: Write populates UserB in default_acl_state from
fattr->cf_mode & 0007 (giving r-x), while default_acl_state.group.allow
and default_acl_state.other.allow stay 0.

set_info_sec() then installs fattr.cf_dacls as ACL_TYPE_DEFAULT, which
notify_change() does not update, so new files and subdirectories grant
the denied user r-x while denying group and other users.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224212332.6696=
0-1-mike.michalo@gmail.com?part=3D1
