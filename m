Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796976600;
	b=LOLxie0Q4ruirfgHWeyVxuNkRZTfDJAXQAcegrRPHHXOtUYdfhCLZTG0Mm0Qiwyao+L5
	 Pd1N8kTC93v+WSNu8t3Hg45O2ZFMmMCYA0dtfsEZuEvuJrSnH2Z9Ket6eRGFsdk+CaiHK
	 6KeEe+KHa3SveilPhsElVfO6FlrsXOlWfzj6cmxLVmJPOyfjkNqshEE5i5lldwH4i/PeC
	 lanCwfXkh2BZEDVWsP03NvL+LbDarQnGxztuZhUSkDKfVYGYqnRJp84wTKAEFYdY06HpN
	 Ou6kFsGYolEDq2mO6A+KFjoPcqvjTofrx7U9FK8aArGNlLpZkLW4Vi6Xx27E3tCiBZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796976600;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=DYquP6pDaRtCcYZB7sfait4XGHSFQMThBFYcQ61PRNk=;
	b=AQ8S4A6aTnWI/idzELK4Ja+0h1kUecvAMD51XfjQiTAqD1Vy0C4DW4oGHNtysBdH22G1
	 1HvPKmx2emViUlAbJIxchY+QldKC/lKMXluqIzchkKQhYT9hOuEBdyZuICalGGdyhVuT4
	 VCbG3J+P6yIiU6SaDG99DXRjGSEKZ8JVfNWCOOI4mHuxyzFLy+ebrYtiUwPQdFNw1Fss+
	 ZrgIFZUipP3KfUQb0L/nOly1yNW0ZK65x7L7KSF3S5ZOHLrtDK1+A66wlSg0l6wyy1XCd
	 2cHqc2njgwsWFntNsBTozb2W4Fe/38cvP3Qh5HI/0MipBgbVIQfp1KYqDy1+NP5aCKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IpMVOr1X;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1631F606A325
	for <linux-cifs@vger.kernel.org>; Fri, 11 Dec 2026 08:09:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IpMVOr1X
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9A3A11F00A04;
	Fri, 11 Dec 2026 08:09:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796976599;
	bh=DYquP6pDaRtCcYZB7sfait4XGHSFQMThBFYcQ61PRNk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=IpMVOr1Xd+9FK/6z+C+o9ekD7pPzk8p3PuzlnTk7rlBdNNc9VGu4s+ESEcbPxmA67
	 nrcprycXEhRpzXVdcwpbCxlX+iQIR2y70sUcd6vTR7rPtkpy6hHdU4oYF3W7N5qgne
	 ltYbJsb47HgVTYz7gVsf+53LQIWGgDsl7jBJ29OXHj9fqKWBM3UfcZVWZotVW87GNN
	 6VmyYBKho6CW2voSmSqi1BEeErdPCYISFfux3LQ2fa9Kx8T7iTsLoBxrh/wiCU9twO
	 LN+p8akuntglyBpX92pmI8yrtQEP7+VocQFD/hxDdNac1p8IR5xtPjo1J8HkGknGzH
	 x5Td6sJC7NFtQ==
Message-ID: <sashiko-outbox-262851@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/2] ksmbd: count group ACEs in DACL order for
 MAXIMUM_ALLOWED
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hasan Flayyih Abdullah" <fleyah33x@gmail.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261211075125.151-1-fleyah33x@gmail.com>
References: <20261211075125.151-1-fleyah33x@gmail.com>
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
Date: Fri, 11 Dec 2026 08:09:59 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] ksmbd: smb2_open() skips VFS access clamp for directories on
  MAXIMUM_ALLOWED
- [High] ksmbd: smb2_open() can trim MAXIMUM_ALLOWED daccess to zero and
  skip VFS check
- [High] ksmbd: stale strict guard on POSIX ACL fallback in
  smb_check_perm_dacl()
- [Medium] ksmbd: incomplete MAXIMUM_ALLOWED masking in smb2_open()
  fails opens
--

commit 9300d49345dd60281d4b84800480c8259cd00086
Author: Hasan Flayyih Abdullah <fleyah33x@gmail.com>

ksmbd: count group ACEs in DACL order for MAXIMUM_ALLOWED

This patch updates smb_check_perm_dacl() to count Unix group allow and deny
ACEs in DACL order for MAXIMUM_ALLOWED requests, and trims VFS-denied read,
write, and delete rights from the resulting daccess in smb2_open().

> diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
> index 876b15ac990a9..516d19349a151 100644
> --- a/fs/smb/server/smb2pdu.c
> +++ b/fs/smb/server/smb2pdu.c
> @@ -5261,6 +5261,26 @@ int smb2_open(struct ksmbd_work *work)
>  		if (rc)
>  			goto err_out;
> =20
> +		/*
> +		 * The DACL can give MAXIMUM_ALLOWED read, write or delete
> +		 * rights that the VFS does not, for example through a group
> +		 * ACE. Drop the ones not requested explicitly, so that the
> +		 * inode_permission() checks below do not fail the open on them.
> +		 */
> +		if (req->DesiredAccess & FILE_MAXIMAL_ACCESS_LE &&
> +		    !(daccess & FILE_MAXIMAL_ACCESS_LE) &&
> +		    !S_ISDIR(d_inode(path.dentry)->i_mode)) {

[Severity: High]
Does the !S_ISDIR() guard regress MAXIMUM_ALLOWED opens on directories?

Now that smb_check_perm_dacl() counts group ACEs for MAXIMUM_ALLOWED, a gro=
up
ACE granting GENERIC_ALL or DELETE on a directory sets FILE_DELETE_LE in
daccess.  smb2_create_open_flags() only strips write access on a local copy,
leaving FILE_DELETE_LE set for the parent inode_permission() check below.

Opening a readable directory under a non-writable parent (such as a 0755
root-owned parent) with MAXIMUM_ALLOWED then fails with -EACCES.
ksmbd_vfs_query_maximal_access() already handles directories, so dropping
!S_ISDIR() should avoid this regression.

> +			__le32 vfs_access, asked;
> +
> +			asked =3D smb_map_generic_desired_access(req->DesiredAccess);
> +			ksmbd_vfs_query_maximal_access(idmap, path.dentry,
> +						       &vfs_access);
> +			daccess &=3D vfs_access | asked |
> +				   ~(FILE_READ_DESIRED_ACCESS_LE |
> +				     FILE_WRITE_DESIRE_ACCESS_LE |
> +				     FILE_DELETE_LE);
> +		}

[Severity: High]
Can this mask reduce daccess to 0 and bypass inode_permission()?

If a regular file's DACL grants only a right inside this mask that the VFS
denies (for example, FILE_READ_DATA on a mode 0600 file owned by another
user), trimming daccess clears every bit without returning -EACCES.

smb2_create_open_flags() then maps daccess =3D=3D 0 to O_RDONLY, smb2_open()
skips inode_permission() since daccess & ~(FILE_READ_ATTRIBUTES_LE |
FILE_READ_CONTROL_LE) is zero, and dentry_open() opens the file.  The client
gets STATUS_SUCCESS with a live handle, leaking metadata and holding locks.

[Severity: Medium]
Can unmasked rights left in daccess cause MAXIMUM_ALLOWED opens to fail on
files that previously opened?

On a mode 0600 file owned by another user whose DACL grants Everyone
FILE_READ_ATTRIBUTES and the caller's group GENERIC_READ_FLAGS,
smb_check_perm_dacl() previously skipped the group ACE and returned only
FILE_READ_ATTRIBUTES_LE, so smb2_open() skipped inode_permission().

Now the group ACE adds FILE_SYNCHRONIZE_LE (always set by
ksmbd_vfs_query_maximal_access()) and other bits outside this mask.  With
already_permitted still false, smb2_create_open_flags() selects O_RDONLY
with MAY_OPEN | MAY_READ instead of O_PATH, and inode_permission() fails.

> diff --git a/fs/smb/server/smbacl.c b/fs/smb/server/smbacl.c
> index 25a7e3c5e664e..53e99233b1174 100644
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
>  			access_bits |=3D bits;
>  			break;
>  		case ACCESS_DENIED_ACE_TYPE:
> @@ -1246,9 +1242,7 @@ int smb_check_perm_dacl(struct ksmbd_conn *conn, co=
nst struct path *path,
>  			grp_ace |=3D counted;
>  			if (counted)
>  				grp_denied |=3D ~grp_allowed & bits;
> -			/* nor group denials */
> -			if (!(open_max && member))
> -				denied |=3D ~access_bits & bits;
> +			denied |=3D ~access_bits & bits;
>  			break;
>  		}
>  	}

[Severity: High]
Does the POSIX ACL fallback guard below still need to be updated now that
non-strict MAXIMUM_ALLOWED requests accumulate group ACEs into access_bits
and granted?

The fallback check still requires strict (!(strict && maximal && grp_ace &&
!obj_deny)).  When a DACL grants access only via a group GENERIC_ALL_FLAGS
ACE and the inode has a matching POSIX ACL entry (such as ACL_GROUP with
gid =3D=3D uid), a non-strict MAXIMUM_ALLOWED open still enters the fallbac=
k.

There, mode_to_access_flags() overwrites access_bits without setting
FILE_DELETE_CHILD, so granted & ~access_bits fails the open with -EACCES
even when both ACLs permit access.

Conversely, if the DACL has only a group deny ACE (granted =3D=3D 0) with a
matching POSIX ACL entry, granted & ~access_bits is zero and
smb_check_perm_dacl() returns 0 with *pdaccess =3D 0 instead of -EACCES.

Also, when obj_deny is true on a non-strict MAXIMUM_ALLOWED call,
access_bits is not cleared, so dropping strict while keeping !obj_deny would
still enter the fallback with granted populated from group ACEs.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211075125.151-=
1-fleyah33x@gmail.com?part=3D1
