Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796992037;
	b=ss5Fp6SRHXBYFV1gXLasQZsdm2GlPBu4KfFJjsL0D3uMm83TjUdJIIV+rTnd5pJIm6p3
	 bWOabi3cIghqlqnVDgroVndvCyM9i+ZoKA2F7jepVjFBCr3zZMrUDHuM5twUiuNaxemDU
	 /bHT246GHObVgR4H3+p18N7gLCkUxUGyiz8PCPTZ47zX9DWdrupfhCKSZOpxKuaZfrIP1
	 sy0VJNS8RQGWlLhXzrgoCOQlBXjWoEoya8tqUZErrqxbH111qn4gVFqF4gMTdR9M4BQA+
	 VKYUiYFkGdeXhI8Oed/pxmHi5XNiQsIA+dJSTbfZePdLTR2bgz9IYEzZBw4sLL5rAVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796992037;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=laXGKuRDZA/cfosdqXmkkjxF3EETItPX1q3mPcjQOKo=;
	b=EY/74SaS4E6Wt34DQ2qRMkBrUN7Oxh37PhFg04J4+TBdP4XQ+saP87HVv7J98ssj8X+2
	 7lRs4gqMAmxLgjUbAU5tbG6cEIT5BhEHnZocroTho8IeN+t8zBam7Df21QGsOFm9cmki2
	 L7KzQX0Rvu4gbeRtCKATJ0H8xBiqjEyH/XEn+PE+/MXWJzAHtttFo+CCTIF2odehg6eeV
	 IZY4WXpycsIeh7QzEhqrbnNmn4hFqS1MHFD7WGuFfjckgH4ndpnTV/qmCKU45a3i8z2WT
	 kuJ8DGgPDr0d5CVpX5RYImiohwrlkPm3qWh6LYUkJtrn/MvhCmaPm2n4K0kiugZvbUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mVUM3Dah;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A5AA606A31A
	for <linux-cifs@vger.kernel.org>; Fri, 11 Dec 2026 12:27:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mVUM3Dah
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C73EF1F0093B;
	Fri, 11 Dec 2026 12:27:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796992036;
	bh=laXGKuRDZA/cfosdqXmkkjxF3EETItPX1q3mPcjQOKo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mVUM3Daho6JY2dZ35y+xgiClEjs87ufGY9q8F+E5m/taAccCrW/V8O3FAk5+iL23m
	 bUf78IGNyla7twTT/sYkNOto/vbQPkkrLE9Hq9wJgMEghMfnaoYVoawAUN4Oc0LlOM
	 3LMINS/81sHa9k9C5UZ3WqVQj7G3IZqrpW5JIJXQ0qyJmmKC0plxiWwLykyrdRejY3
	 zVDmOk1Avffaz3OA6IIh9MZ3s9rsYPsPSBoqJN1OFxQqIydcN0rCW+5bLEOeIp5ZC3
	 hJvK0K8HmWFnKFjW/LXcwJS1c5xYHiilDx4J+3rA+q18E7blok4QzXNLZlRRFte+LN
	 jexf3EwaKjl/g==
Message-ID: <sashiko-outbox-263384@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 1/2] ksmbd: count group ACEs in DACL order for
 MAXIMUM_ALLOWED
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hasan Flayyih Abdullah" <fleyah33x@gmail.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261211120745.1171-1-fleyah33x@gmail.com>
References: <20261211120745.1171-1-fleyah33x@gmail.com>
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
Date: Fri, 11 Dec 2026 12:27:16 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Medium] ksmbd: VFS clamp guard in smb2_open() breaks combined
  MAXIMUM_ALLOWED opens
- [Medium] ksmbd: smb2_open() overwrites zero DACL maximal_access with
  VFS permissions
- [Medium] ksmbd: missing FILE_EXECUTE synthesis on group-only
  MAXIMUM_ALLOWED path
- [Medium] ksmbd: POSIX ACL fallback keeps group ACE bits in granted
  under obj_deny
- [Low] ksmbd: smb2_open() omits FILE_DIRECTORY_FILE_LE from
  write-access data mask
- [Low] ksmbd: redundant grp_allowed variable in smb_check_perm_dacl()
--

commit 1c4e4181e4c207597d6f3d1a68dfd100c757b369
Author: Hasan Flayyih Abdullah <fleyah33x@gmail.com>

ksmbd: count group ACEs in DACL order for MAXIMUM_ALLOWED

This commit counts Unix group allow and deny ACEs in DACL order for
MAXIMUM_ALLOWED checks in smb_check_perm_dacl(), and clamps VFS-refused
rights in smb2_open() so subsequent inode_permission() checks do not fail
the open.  It also lets group ACEs take precedence over the POSIX ACL
fallback for all MAXIMUM_ALLOWED requests.

> diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
> index 876b15ac990a9..1bc1e8b3ca4b8 100644
> --- a/fs/smb/server/smb2pdu.c
> +++ b/fs/smb/server/smb2pdu.c
> @@ -5261,6 +5261,47 @@ int smb2_open(struct ksmbd_work *work)
>  		if (rc)
>  			goto err_out;
> =20

[ ... ]

> +		if (req->DesiredAccess & FILE_MAXIMAL_ACCESS_LE &&
> +		    !(daccess & FILE_MAXIMAL_ACCESS_LE)) {
> +			__le32 checked =3D FILE_READ_DESIRED_ACCESS_LE |
> +					 FILE_WRITE_DESIRE_ACCESS_LE |
> +					 FILE_EXECUTE_LE | FILE_DELETE_LE;
> +			__le32 asked, data, vfs_access;
> +
> +			asked =3D smb_map_generic_desired_access(req->DesiredAccess);
> +			ksmbd_vfs_query_maximal_access(idmap, path.dentry,
> +						       &vfs_access);
> +			if (!(asked & checked & ~vfs_access)) {
> +				daccess &=3D vfs_access | ~checked;

[Severity: Medium]
Can this all-or-nothing guard regress combined MAXIMUM_ALLOWED opens when
asked contains a bit that ksmbd_vfs_query_maximal_access() omits but
inode_permission() does not check?

On a mode 0644 file with Everyone read and a group GENERIC_ALL ACE, an open
with FILE_MAXIMAL_ACCESS_LE | FILE_GENERIC_EXECUTE_LE has FILE_EXECUTE_LE
missing from vfs_access even though smb2_create_open_flags() never sets
MAY_EXEC.

Skipping the clamp leaves unrequested group write and FILE_DELETE_LE bits in
daccess, so inode_permission() now fails with -EACCES.  The same happens on
a non-writable directory opened with FILE_MAXIMAL_ACCESS_LE |
FILE_WRITE_DATA_LE, where write bits are discarded but FILE_DELETE_LE is no=
t.

Masking with vfs_access | ~checked | asked instead preserves explicitly
requested bits while still dropping unrequested group-ACE rights.

[ ... ]

> +				data =3D FILE_READ_DESIRED_ACCESS_LE;
> +				if (!S_ISDIR(d_inode(path.dentry)->i_mode))
> +					data |=3D FILE_WRITE_DESIRE_ACCESS_LE;
> +				if (!(daccess & data) &&
> +				    !(vfs_access & FILE_READ_DATA_LE))
> +					daccess &=3D FILE_READ_ATTRIBUTES_LE |
> +						   FILE_READ_CONTROL_LE | asked;

[Severity: Low]
Should this condition also exclude req->CreateOptions &
FILE_DIRECTORY_FILE_LE to match smb2_create_open_flags()?

smb2_create_open_flags() strips FILE_WRITE_DESIRE_ACCESS_LE when either
FILE_DIRECTORY_FILE_LE or S_ISDIR() is set, falling back to MAY_READ.  A
named-stream FILE_CREATE_LE open with FILE_DIRECTORY_FILE_LE on a mode 0222
file with Everyone READ_CONTROL and group write now fails with -EACCES.

[ ... ]

> diff --git a/fs/smb/server/smbacl.c b/fs/smb/server/smbacl.c
> index 25a7e3c5e664e..d8218159456d7 100644
> --- a/fs/smb/server/smbacl.c
> +++ b/fs/smb/server/smbacl.c

[ ... ]

> @@ -1232,13 +1231,10 @@ int smb_check_perm_dacl(struct ksmbd_conn *conn, =
const struct path *path,
>  		switch (ace->type) {
>  		case ACCESS_ALLOWED_ACE_TYPE:
>  			grp_ace |=3D counted;
> -			if (counted)
> +			if (counted) {
>  				grp_allowed |=3D bits;
> -			/* An open's MAXIMUM_ALLOWED takes no group grants */
> -			if (open_max && member)
> -				break;
> -			if (counted)
>  				grp_granted |=3D bits;
> +			}

[Severity: Low]
With the early break removed, grp_allowed and grp_granted accumulate the
exact same bits and grp_allowed is only read in grp_denied |=3D ~grp_allowe=
d &
bits.  Can grp_allowed be dropped and grp_granted used directly?

>  			access_bits |=3D bits;
>  			break;

[Severity: Medium]
Does the group-only MAXIMUM_ALLOWED path miss the FILE_EXECUTE synthesis
that access_bits gets for FILE_GENERIC_EXECUTE_LE on regular files?

After the ACE loop, smb_check_perm_dacl() adds FILE_EXECUTE to access_bits
when raw_daccess has FILE_GENERIC_EXECUTE_LE and GENERIC_READ_FLAGS are
granted, but not to grp_granted.

When no user, NFS mode, Everyone, or Authenticated Users ACE matches,
allowed is built from grp_granted alone, so FILE_MAXIMAL_ACCESS_LE |
FILE_GENERIC_EXECUTE_LE fails with -EACCES on a group-only DACL granting
GENERIC_READ_FLAGS.

>  		case ACCESS_DENIED_ACE_TYPE:
>  		case ACCESS_DENIED_CALLBACK_ACE_TYPE:
>  			grp_ace |=3D counted;
>  			if (counted)
>  				grp_denied |=3D ~grp_allowed & bits;
> -			/* nor group denials */
> -			if (!(open_max && member))
> -				denied |=3D ~access_bits & bits;
> +			denied |=3D ~access_bits & bits;
>  			break;

[Severity: Medium]
When a group deny ACE cancels all granted bits during an MxAc query, does
smb2_open() overwrite the resulting zero maximal_access with full VFS
permissions?

With a group deny-all ACE followed by an Everyone read ACE on a mode 0666
file, an open for FILE_READ_ATTRIBUTES_LE with an MxAc context passes the
primary check, and the MxAc smb_check_perm_dacl() call now sets
maximal_access to 0 and returns 0 via check_access_bits.

Later in smb2_open(), if (maximal_access =3D=3D 0) treats 0 as unset and ca=
lls
ksmbd_vfs_query_maximal_access(), reporting full VFS read/write/delete
rights to the client instead of zero.

[ ... ]

> @@ -1303,13 +1297,13 @@ int smb_check_perm_dacl(struct ksmbd_conn *conn, =
const struct path *path,
>  		posix_acls =3D get_inode_acl(d_inode(path->dentry), ACL_TYPE_ACCESS);
>  		/*
>  		 * An Authenticated Users ACE keeps the POSIX ACL from deciding,
> -		 * also for sessions that it does not match. For a strict
> +		 * also for sessions that it does not match. For a
>  		 * MAXIMUM_ALLOWED request, ACEs for the caller's groups or
>  		 * OWNER RIGHTS decide before the POSIX ACL, unless the DACL has
>  		 * an object deny ACE, which ksmbd does not parse.
>  		 */
>  		if (!IS_ERR_OR_NULL(posix_acls) && !found && !others_ace &&
> -		    !au_ace && !(strict && maximal && grp_ace && !obj_deny)) {
> +		    !au_ace && !(maximal && grp_ace && !obj_deny)) {

[Severity: Medium]
When a DACL has both a non-inherit-only object deny ACE and a matching group
allow ACE alongside a POSIX ACL entry, does this fallback leave group ACE
bits in granted?

Because only if (!open_max && obj_deny) clears access_bits after the ACE
loop, non-strict MAXIMUM_ALLOWED keeps the group allow bits in granted while
entering the POSIX ACL fallback due to obj_deny.  mode_to_access_flags()
then overwrites access_bits, leaving granted populated from the group ACE.

At check_access_bits, granted & ~access_bits either fails with -EACCES if
the group ACE includes a bit mode_to_access_flags() never sets (such as
FILE_DELETE_CHILD in GENERIC_ALL_FLAGS), or succeeds and grants the group
ACE rights despite obj_deny being true.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211120745.1171=
-1-fleyah33x@gmail.com?part=3D1
