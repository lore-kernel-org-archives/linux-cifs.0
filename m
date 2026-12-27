Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798370454;
	b=kBgS8Ud/BQSHhyAXjcP1ZKdBQAuXZXrWhMNkj7p3dsmJ+2T2jLgJ+uVlMK0wcsth0ATb
	 jPY0fyLTLzcpfk2FLU3/zAiE4R/nS6g7asNoK2c3UUFVq2G363SobTom8FMUgwqNG98ja
	 Pcu05Ub2pfHCv5ANUtrD0w+ZXRmX6bXkLy6KyuPogIQoJCOMDqgsm1kQTB2WwaSxS1Hqo
	 67aGNSK8NlnS2Y6kBBx3GXUzPejoJE87P3lrpFnaMXWSr6WFpErpbTCrMg2iJa1MxzVxQ
	 H60SKyABcvlFqSOcM2JbYIrkTH+HoFcgPWST0tyaULjt2w2Dsx88zoPH5FXh2GvOyRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798370454;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=lo4a/SsVaTkWh3608JA2pliJaZuxS93TglTSpIph3GE=;
	b=zwRtiDoHmsum9fHwbtRp9PQw36mP+f4er81YWSFQxbHXnbUlMX7+qgUWd6vLzMhnzpE6
	 WXCDJpZT7hqbRv/1fyGwPp47cBZ3mtlQDZYczAWwyMHE9YkgZC+1uf05tz0GDzCmZVu0e
	 YZF/VXJMzLjGmOYNcYvhVeuFSUULZ85KyEE69NdNk3/oF/QDWVUE+WudcbhX6IivHNqDO
	 c2Qrcrx8sdumrI0G4YRvZvgz/NyyAcHJUe63V0q3lG2xpWTB4qYgTnhBv20MMop5v8jrf
	 Sucg4fIT7bvPqe7aXDEoMVVRPDSAMsjbPjsQ/umcKlazfy3UfGaTuDbH4m+bGoyyaHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WSmgr1qd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39DAA606A31A
	for <linux-cifs@vger.kernel.org>; Sun, 27 Dec 2026 11:20:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WSmgr1qd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E9A9D1F000D9;
	Sun, 27 Dec 2026 11:20:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798370454;
	bh=lo4a/SsVaTkWh3608JA2pliJaZuxS93TglTSpIph3GE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WSmgr1qdH7Pku9Bain9r45qWLvRbr4f2UqpJVS/jBTXoaEztrFTTegx8TMy515bRQ
	 swrbEHhXApRiXBR/abpJK747iDF68Pd8zqAQZcXp2XcvFJg3FoGWZweburUkFocRc0
	 qL34XEf1ZuEiAmd8Xtp2ICP6TD1QB3onAyL6sOd9wz2CXCd62+sZ11uO1oJGwL/MXr
	 UwI9Ppt2NHvFhGmj0Qhlz1B1UaD5j9a1P6x9fkQ77uUI34XsYfGi5aFhqDQQQ0nVib
	 YygiB6JwnPnL/tOGV9PYFzNV/W1kXi/VKu70xlkRFDZ81R7Rejglc3zRCiFx+4m+fw
	 waWMN8gU52xDw==
Message-ID: <sashiko-outbox-289547@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 2/2] ksmbd: do not grant access for a deny ACE
Reply-To: sashiko-reviews@lists.linux.dev
To: "Michail Andreas Michalopoulos" <mike.michalo@gmail.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261227110742.78810-2-mike.michalo@gmail.com>
References: <20261227110742.78810-1-mike.michalo@gmail.com>
 <20261227110742.78810-2-mike.michalo@gmail.com>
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
Date: Sun, 27 Dec 2026 11:20:53 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] ksmbd: parse_dacl() clobbers owner default ACL from
  named-user allow ACE
- [Medium] ksmbd: TOCTOU race between parse_sec_desc() mode/ACL read and
  commit
- [Medium] ksmbd: redundant inode_lock_shared() and vfs_get_acl() in
  parse_sec_desc()
- [Low] ksmbd: set_user_perms() introduces O(N^2) linear scan in
  parse_dacl()
--

commit 6330dec23a39a3081db9fb65dd46c0f592b67e3b
Author: Michail Andreas Michalopoulos <mike.michalo@gmail.com>

ksmbd: do not grant access for a deny ACE

This patch changes parse_dacl() so deny ACEs subtract their named bits
from later allow ACEs instead of inverting and granting the remaining
bits.  It also preserves existing mode and group ACL permissions when a
SID has only deny ACEs or no owner ACE is present.

> diff --git a/fs/smb/server/smbacl.c b/fs/smb/server/smbacl.c
> index 78ccfc48e62bf..b67cfb0d4ea7c 100644
> --- a/fs/smb/server/smbacl.c
> +++ b/fs/smb/server/smbacl.c

[ ... ]

> +/* The same for a named user. set_user_modes() sets the final bits. */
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

[Severity: Low]
Does this linear scan turn named-user DACL parsing in parse_dacl() from
O(N) into O(N^2)?

sd_parse_acl() accepts a 64 KB wire DACL holding up to 1,820 distinct
named-user ACEs, so a crafted SMB2 SET_INFO request runs ~1.65 million
comparisons before permission or POSIX ACL count checks.  That causes
unnecessary worker CPU burn under concurrent requests.

[ ... ]

> @@ -491,16 +544,12 @@ static int parse_dacl(const struct mnt_idmap *idmap,
>  				continue;
>  			}
> =20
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
> +			/* A deny ACE for another user is not about the owner */
> +			if (!deny)
> +				acl_state.owner.allow =3D acl_mode | 0004;
>  		}
>  	}

[Severity: Medium]
Does setting acl_state.owner.allow here bypass deny masking and clobber
the directory default ACL_USER_OBJ entry when owner_found is false?

On a DACL-only SMB2 SET_INFO request, pownersid is NULL so owner_found
stays false and owner ACEs fall into this branch.  With a deny ACE for
the owner followed by an allow ACE, set_user_perms() strips the denied
bits from the named ACL_USER entry, but this writes raw acl_mode | 0004.

Because acl_state.owner.allow is then non-zero, parse_dacl() skips the
cur_mode fallback and copies the denied bits into default_acl_state.owner,
which replace_posix_acls() installs as default:user:: on directories.

An allow ACE for an unrelated named user on a directory with no owner ACE
also overwrites default:user:: instead of preserving cur_mode.

[ ... ]

> @@ -902,6 +970,13 @@ int parse_sec_desc(const struct mnt_idmap *idmap, st=
ruct smb_ntsd *pntsd,
>  	if (pntsd_type & DACL_PROTECTED)
>  		sd->control |=3D DACL_PROTECTED;
> =20
> +	/* This depends on the group SID above */
> +	inode_lock_shared(inode);
> +	rc =3D get_group_mode(idmap, path, fattr->cf_gid, &fattr->cf_group_mode=
);
> +	inode_unlock_shared(inode);
> +	if (rc)
> +		return rc;
> +
>  	rc =3D parse_dacl(idmap, sd, owner_sid_ptr, group_sid_ptr, fattr,
>  			strip_nfs_mode);

[Severity: Medium]
Is it necessary to take inode_lock_shared() and call get_group_mode()
unconditionally here?

fattr->cf_group_mode is only consumed in parse_dacl() when a group deny
ACE appears before any group allow ACE, and set_info_sec() calls
get_group_mode() a second time under inode_lock(inode) for non-POSIX
requests.

This adds an extra inode->i_rwsem round-trip and vfs_get_acl() lookup to
every SD with a DACL, including allow-only, empty, and POSIX NFS-mode
DACLs.  On filesystems setting ACL_DONT_CACHE (such as overlayfs) or
uncached network/FUSE backends, that incurs an extra backend ACL lookup
per request.

[ ... ]

> @@ -1618,7 +1693,7 @@ int set_info_sec(struct ksmbd_conn *conn, struct ks=
mbd_tree_connect *tcon,
>  	fattr.cf_gid =3D INVALID_GID;
>  	fattr.cf_mode =3D inode->i_mode;
> =20
> -	rc =3D parse_sec_desc(idmap, pntsd, ntsd_len, &fattr, &sd,
> +	rc =3D parse_sec_desc(idmap, path, pntsd, ntsd_len, &fattr, &sd,
>  			    type_check && !posix_open);
>  	if (rc)
>  		goto out;

[Severity: Medium]
Can a concurrent chmod, chgrp, or setfacl race between reading the mode
here and committing under inode_lock(inode) in set_info_sec()?

fattr.cf_mode is read unlocked, and parse_sec_desc() drops
inode_lock_shared(inode) right after get_group_mode().  parse_dacl() then
bakes cur_mode into fattr.cf_mode, fattr.cf_acls, and fattr.cf_dacls
before set_info_sec() acquires inode_lock(inode):

CPU0                                CPU1
set_info_sec() (deny Everyone: write)
  fattr.cf_mode =3D inode->i_mode
  parse_sec_desc()
    inode_lock_shared(inode)
    get_group_mode(...)
    inode_unlock_shared(inode)
    parse_dacl() -> bakes cur_mode
                                    chmod 0600
  inode_lock(inode)
  notify_change()
  replace_posix_acls()  <-- re-grants stale read bits
  inode_unlock(inode)

The window widens if notify_change() sleeps in break_deleg_wait() and
retries at retry_deleg without re-parsing.

A concurrent chmod between reading inode->i_mode and get_group_mode() can
also mix bits from two states, and a concurrent chgrp when fattr.cf_gid
is INVALID_GID lets set_acl_group() assign the old group's derived
permissions to the new inode->i_gid.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227110742.7881=
0-1-mike.michalo@gmail.com?part=3D2
