Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797939212;
	b=Dk/7u2Y2u5lC1GkcUQeO95Fm3wcnspFc0jjpJEwKqrO+nOZH2zpyPhkXnEcORzfVgrhH
	 z/UnooElX9+jIA/ZVOIs0PCpV8FHbBaZAmUFUHStOQiN68kgyYjMgZ8dGrtQ4Gz+SkW6V
	 mEqIGxvkUHHL/PZ4RbM5t+KuuRRATxIG2gUtfqxA+r2R7a0laWSXEdI20tsKjs9vtGwN8
	 S0uyH/MT156VxkWTsBkHMeQHsF/ljaJ8sxnDFLoBJ1j/ttEB4/az1tKdH4Un0VPik+uDf
	 Nno9uYJRx7e/XMrS/sxMcbpurYJZmX7Rdk22rCHQsHW8lkA4cKpBq2Qr2TvcFO07NrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797939212;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=1iQmS8rOOQFY67SbntdO6Z+tQyoLhOqEarOiArl6CK8=;
	b=AYxCJSRQtjbXKwz0YhNHb8ZeKm3eoVYiVMeiIM4NswOwmrxenpu7p8wBYTUoF0+3iHjz
	 R/s3dgWJxperkMWDJyEupeQ1RVLbWk7AH3EsVnufvWhxn5icNUnxvSYO57u5OHrfzLWmg
	 1068d5vNcGnFdT3vHOvwoLROAySsbYkycegzo/W74q1ZQmguPURRn/Qwp91I9qus5F84r
	 O+SouMLM/ocWG71XrowJYvpnGRd7axapAcDgCHEBZXtaE1vap4O+bR/xg3f0EzOYtDxuf
	 eSRm0HQcjqcImVcGaRkzUDBjy9TYeJBjdoe3PTTINJmOMT1sA5p4wIlcCSvV+2Czt0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GPPeOdt6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB797606A337
	for <linux-cifs@vger.kernel.org>; Tue, 22 Dec 2026 11:33:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GPPeOdt6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 80C0C1F000D9;
	Tue, 22 Dec 2026 11:33:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797939211;
	bh=1iQmS8rOOQFY67SbntdO6Z+tQyoLhOqEarOiArl6CK8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GPPeOdt6wOTjBYSJ1rFWGxrstyYwO3VfmFJtX6v2ajsm2bRHO5CFUmlRLsV1ll4S9
	 hN5CchTCrXhYFe/aIh94YLOVS2vnzpYzjmhj4Xc7bwt5kSr9x7CbB7muRMAGxm95yC
	 dC3RraUl5H1lf4mgqfAjrqF+0DI0nUV51jyL57lzcq01LNIaZKk+b+50vDayRwU183
	 xVly7pUuvHisdjtKncXsoc+PO9xqgrAwef4u78NBsYyYoYtmttAikLPESMlc3wpgED
	 ++HyTLRyBbOko9MAHjl2pxYJrCi4C16tZ/t9GTlJ+hor2DHZ6jJWNndXE5flFZCYAd
	 KbLpb9Asc/LXA==
Message-ID: <sashiko-outbox-284201@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 1/2] ksmbd: count group ACEs in DACL order for
 MAXIMUM_ALLOWED
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hasan Flayyih Abdullah" <fleyah33x@gmail.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261222111538.730-1-fleyah33x@gmail.com>
References: <20261222111538.730-1-fleyah33x@gmail.com>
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
Date: Tue, 22 Dec 2026 11:33:31 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] ksmbd: redundant VFS permission checks on MAXIMUM_ALLOWED
  opens in smb2_open()
- [Medium] ksmbd: skipped group mask suppresses DENY ACEs in
  smb_check_perm_dacl()
- [Medium] ksmbd: stale granted bits cause spurious -EACCES in
  smb_check_perm_dacl()
- [Medium] ksmbd: group ACE leaks FILE_MAXIMAL_ACCESS_LE in
  smb_check_perm_dacl()
- [Low] ksmbd: unconditional obj_deny pre-scan without break in
  smb_check_perm_dacl()
--

commit 9d9fc7bd358dc055d4fba8d944c20ceacd445842
Author: Hasan Flayyih Abdullah <fleyah33x@gmail.com>

ksmbd: count group ACEs in DACL order for MAXIMUM_ALLOWED

This commit counts Unix group allow and deny ACEs in DACL order for
MAXIMUM_ALLOWED requests in smb_check_perm_dacl(), and intersects the
resulting rights in smb2_open() with ksmbd_vfs_query_maximal_access() so
VFS permission checks do not fail opens on rights granted only by the
DACL.  It also updates the POSIX ACL fallback and MxAc handling to
account for group ACEs.

> diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
> index 7539955cc294c..5868acc35d0c8 100644
> --- a/fs/smb/server/smb2pdu.c
> +++ b/fs/smb/server/smb2pdu.c

[ ... ]

> @@ -5261,12 +5263,64 @@ int smb2_open(struct ksmbd_work *work)
>  		if (rc)
>  			goto err_out;
> =20
> +		/*
> +		 * The DACL can give MAXIMUM_ALLOWED read, write, execute or
> +		 * DELETE rights that the VFS does not, for example through a
> +		 * group ACE. Drop those that were not requested explicitly, so
> +		 * that the inode_permission() checks below do not fail the open
> +		 * on them. Refuse the open if the result has no right.
> +		 */
> +		if (req->DesiredAccess & FILE_MAXIMAL_ACCESS_LE &&
> +		    !(daccess & FILE_MAXIMAL_ACCESS_LE)) {
> +			__le32 checked =3D FILE_READ_DESIRED_ACCESS_LE |
> +					 FILE_WRITE_DESIRE_ACCESS_LE |
> +					 FILE_EXECUTE_LE | FILE_DELETE_LE;
> +			__le32 asked, data, vfs_access;
> +			bool dir =3D S_ISDIR(d_inode(path.dentry)->i_mode) ||
> +				   req->CreateOptions & FILE_DIRECTORY_FILE_LE;
> +
> +			asked =3D smb_map_generic_desired_access(req->DesiredAccess);
> +			ksmbd_vfs_query_maximal_access(idmap, path.dentry,
> +						       &vfs_access);
> +			/* Reading a file needs FILE_READ_DATA or FILE_EXECUTE */
> +			if (!dir && vfs_access & FILE_READ_DATA_LE)
> +				vfs_access |=3D FILE_EXECUTE_LE;
> +			daccess &=3D vfs_access | ~checked | asked;

[Severity: Medium]
Can this avoid calling ksmbd_vfs_query_maximal_access() unconditionally
and re-running the same VFS checks below?

ksmbd_vfs_query_maximal_access() runs four inode_permission() calls and a
dget_parent()/dput() pair on every MAXIMUM_ALLOWED open of an existing
object with a stored NT ACL, even when daccess only contains
FILE_READ_ATTRIBUTES_LE | FILE_READ_CONTROL_LE or lacks write, execute,
and delete bits.

Because already_permitted stays false, the !already_permitted branch
later in smb2_open() then runs inode_permission() and a second
dget_parent()/inode_permission()/dput() on the parent directory even for
a pure MAXIMUM_ALLOWED request where all retained rights were just
checked against vfs_access.

[ ... ]

> diff --git a/fs/smb/server/smbacl.c b/fs/smb/server/smbacl.c
> index 25a7e3c5e664e..32f74be82908b 100644
> --- a/fs/smb/server/smbacl.c
> +++ b/fs/smb/server/smbacl.c

[ ... ]

> @@ -1197,6 +1196,10 @@ int smb_check_perm_dacl(struct ksmbd_conn *conn, c=
onst struct path *path,
>  		     ace->type =3D=3D ACCESS_DENIED_CALLBACK_OBJECT_ACE_TYPE) &&
>  		    !(ace->flags & INHERIT_ONLY_ACE))
>  			obj_deny =3D true;
> +	}
> +
> +	for (i =3D 0; i < sd->num_aces; i++) {
> +		ace =3D &sd->aces[i];

[Severity: Low]
Does the obj_deny pre-scan need to run when open_max is false, and can it
break on the first match?

Inside the evaluation loop, obj_deny is only read for open_max, so
explicit opens and per-entry KSMBD_SHARE_FLAG_HIDE_UNREADABLE checks in
process_query_dir_entries() traverse sd->aces[] an extra time for no
reason.  Even when open_max is true, the loop continues scanning the rest
of sd->aces[] after obj_deny is already set.

[ ... ]

> @@ -1229,26 +1232,29 @@ int smb_check_perm_dacl(struct ksmbd_conn *conn, =
const struct path *path,
>  			continue;
> =20
>  		bits =3D ace->mask;
> +		/*
> +		 * An object deny ACE, which ksmbd does not parse, could deny
> +		 * what a group grants, so MAXIMUM_ALLOWED requests that are not
> +		 * strict do not count group grants then. A later deny ACE still
> +		 * does not deny what such a grant allowed first.
> +		 */
> +		skip =3D open_max && member && obj_deny;
>  		switch (ace->type) {
>  		case ACCESS_ALLOWED_ACE_TYPE:
>  			grp_ace |=3D counted;
> -			if (counted)
> -				grp_allowed |=3D bits;
> -			/* An open's MAXIMUM_ALLOWED takes no group grants */
> -			if (open_max && member)
> -				break;
>  			if (counted)
>  				grp_granted |=3D bits;
> -			access_bits |=3D bits;
> +			if (skip)
> +				skipped |=3D bits;
> +			else
> +				access_bits |=3D bits;
>  			break;

[Severity: Medium]
Can a group allow ACE with FILE_MAXIMAL_ACCESS set in ace->mask leak
FILE_MAXIMAL_ACCESS_LE out of smb_check_perm_dacl() and bypass DACL
denials?

Unlike grp_granted, which is masked with GENERIC_ALL_FLAGS, access_bits
now receives raw group ace->mask bits (and sd_parse_ace()/parse_dacl()
preserve bit 0x02000000 verbatim).  When FILE_MAXIMAL_ACCESS_LE leaks in
*pdaccess, smb2_open() skips the VFS intersection and treats the bit as
an absent NT ACL, overwriting daccess via ksmbd_vfs_query_maximal_access()
and bypassing all deny ACEs in the DACL.

Masking access_bits with GENERIC_ALL_FLAGS, matching grp_granted, would
prevent the sentinel leak.

>  		case ACCESS_DENIED_ACE_TYPE:
>  		case ACCESS_DENIED_CALLBACK_ACE_TYPE:
>  			grp_ace |=3D counted;
>  			if (counted)
> -				grp_denied |=3D ~grp_allowed & bits;
> -			/* nor group denials */
> -			if (!(open_max && member))
> -				denied |=3D ~access_bits & bits;
> +				grp_denied |=3D ~grp_granted & bits;
> +			denied |=3D ~(access_bits | skipped) & bits;
>  			break;
>  		}
>  	}

[Severity: Medium]
Does including skipped in denied let a skipped group allow ACE neutralize
a later explicit deny ACE?

Because obj_deny is pre-scanned across the whole DACL, an object deny ACE
followed by a group allow ACE puts those bits into skipped and
grp_granted.  A subsequent deny ACE for Everyone or the user then computes
denied |=3D ~(access_bits | skipped) & bits as zero, so a later allow ACE
can grant a right that both the object deny ACE and the explicit deny ACE
denied.

Similarly, grp_granted suppresses grp_denied under obj_deny, so the POSIX
ACL fallback below can grant a denied right from the POSIX ACL entry.
Tracking obj_deny in DACL order inside the main loop without feeding
skipped into denied would avoid this.

[ ... ]

> @@ -1336,10 +1351,21 @@ int smb_check_perm_dacl(struct ksmbd_conn *conn, =
const struct path *path,
>  					 * or OWNER RIGHTS for the owner, apply
>  					 * here. The POSIX ACL entry does not
>  					 * grant an explicitly requested right
> -					 * that they deny first in DACL order.
> +					 * that they deny first in DACL order,
> +					 * nor any such right for a
> +					 * MAXIMUM_ALLOWED request that is not
> +					 * strict, which is granted what is
> +					 * left and what those ACEs grant.
>  					 */
> -					access_bits &=3D ~(grp_denied &
> -							 requested);
> +					if (open_max) {
> +						access_bits &=3D ~grp_denied;
> +						if (!obj_deny)
> +							access_bits |=3D grp_granted;
> +						granted |=3D access_bits;
> +					} else {
> +						access_bits &=3D ~(grp_denied &
> +								 requested);
> +					}
>  					posix_acl_release(posix_acls);
>  					goto check_access_bits;
>  				}

[Severity: Medium]
Can ORing into granted here leave stale bits from the DACL walk and cause
a spurious -EACCES at check_access_bits?

When a group allow ACE carries a bit outside GENERIC_ALL_FLAGS (such as
ACCESS_SYSTEM_SECURITY or FILE_MAXIMAL_ACCESS) and the POSIX ACL fallback
runs, granted still holds that bit from before the fallback while
grp_granted stripped it and mode_to_access_flags() never sets it in
access_bits, so granted & ~access_bits rejects an otherwise allowed open.

The same mismatch happens under obj_deny when an OWNER RIGHTS allow ACE
grants a right absent from the POSIX ACL entry, since skip checks member
rather than counted, or when open_max matches a non-exact OWNER RIGHTS
SID.  Recomputing granted =3D requested | access_bits here (and aligning
skip with counted) avoids leaving stale bits in granted.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222111538.730-=
1-fleyah33x@gmail.com?part=3D1
