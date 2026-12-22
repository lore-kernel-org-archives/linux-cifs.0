Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797942666;
	b=obcLNofV4RPULs76GtsKPmT5scJ1oWgJdZ3lbWysnU4buJSibpXyYytofYdkHB0jazJh
	 Z0xl1vJaD1SNXgAmwSzR7q3Z4JNKOxAmP4obE62+ZemBVeV4uefu0Py7OUtL5ckF0xfFI
	 vLeCQjjNtTuDJTKrxLTn/uXCavewId61w7eSb5C78phecRCm80TF5aJsRCJODltfr3Ndp
	 PSZ/xOnKd9bxLJH8cyPhPJM7c4Q6/rdzq11SvJBHyeqjoCLHJsrVjmZPqP9a4dGLQhtB6
	 XEW5eKLa7hLa+HDfdf0VHcKGQ18faWNS59yx1pv3BmHh/JmNpDnJ/lG/RpBbHWgptsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797942666;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=CXmjZ9yWZTWQf+e0lOGcZKUa3po22av4U5s97kp4Im4=;
	b=Ahb4heCSsiQmrPMUCO1mw1kzimcSe86HyWl+y0QdHy31p3OlNYQc8wlobBuLxnYcakzV
	 7QLc3uwh1uNjTHmxES+6AduSrPLlax9DiDXmZw3AtR9Gpyx8QG28PfWoNP8RCvKBr0Aqh
	 WwH2mMJ9mNBwziSG8Ax+jxIfCdqpsrsEcPw+4lUE98ze2qxmLau68LtcTOB278aGXxZqm
	 uD2wVtXYhwC497xqGYUw3Sg61x4V/hgW34Ct0linvqtMIcxq2puhClFN9o/hbhdeIa3j2
	 7RDO1NzkGUMhQaX8HmxtMVL6+Z/0PJ95M6qy/jyxAhPSMEgk0FGom5p3kKo9d7QPeqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H0xjYfr1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A002606A31A
	for <linux-cifs@vger.kernel.org>; Tue, 22 Dec 2026 12:31:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H0xjYfr1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A8C511F000D9;
	Tue, 22 Dec 2026 12:31:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797942665;
	bh=CXmjZ9yWZTWQf+e0lOGcZKUa3po22av4U5s97kp4Im4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=H0xjYfr1lAki/46ax740PfHxpP3r/LqByclvrr4Acv/bJTrEjWWg/7h8CdQ0ZZqyn
	 gFNubWat3V0tu8gfgmOWyl6sOEvhQyYNzK1XbyHvcqk3xIytCaOzvZMm8XKFPoup2h
	 eJQ+wJ976xgNEEGNkNBhoP3Hm76LAP335CQbtZx2fjVYOMxSNABHR5/1fIOHYhxw/O
	 nxleQcX7RMDAGftdaoDaD4XND8RmgsXv0xgKhAx2PG/uzjex6iglAdZxrD+xliyreV
	 jo/IlGoJryib96p0geCrCauNdbqMScQx3/ncu07UZwY4674zVvDad56g7T/U2LlUWZ
	 3uIki2zD6mvyA==
Message-ID: <sashiko-outbox-284257@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 1/2] ksmbd: count group ACEs in DACL order for
 MAXIMUM_ALLOWED
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hasan Flayyih Abdullah" <fleyah33x@gmail.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261222120441.229-1-fleyah33x@gmail.com>
References: <20261222120441.229-1-fleyah33x@gmail.com>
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
Date: Tue, 22 Dec 2026 12:31:05 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] ksmbd: redundant VFS permission checks on MAXIMUM_ALLOWED
  opens in smb2_open()
- [Medium] ksmbd: smb2_open() strips write access on MAXIMUM_ALLOWED
  overwrite opens
- [Medium] ksmbd: smb_check_perm_dacl() ignores group deny on owner
  fallback
--

commit b1d49850d89102650bc0b0bc2c0f4ffff2778558
Author: Hasan Flayyih Abdullah <fleyah33x@gmail.com>

ksmbd: count group ACEs in DACL order for MAXIMUM_ALLOWED

This commit counts Unix group allow and deny ACEs in DACL order for
MAXIMUM_ALLOWED requests in smb_check_perm_dacl(), and trims the resulting
rights in smb2_open() against VFS permissions so that later
inode_permission() checks do not fail opens on unrequested rights.

> diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
> index 7539955cc294c..39f65ee39ef97 100644
> --- a/fs/smb/server/smb2pdu.c
> +++ b/fs/smb/server/smb2pdu.c

[ ... ]

> @@ -5261,12 +5263,68 @@ int smb2_open(struct ksmbd_work *work)
>  		if (rc)
>  			goto err_out;
> =20
> +		/*
> +		 * The DACL can give MAXIMUM_ALLOWED read, write, execute or
> +		 * DELETE rights that the VFS does not, for example through a
> +		 * group ACE. Drop those that were not requested explicitly, so
> +		 * that the inode_permission() checks below do not fail the open
> +		 * on them. FILE_READ_ATTRIBUTES and READ_CONTROL are not
> +		 * checked against the VFS. Refuse the open if the result has
> +		 * no right.
> +		 */
> +		if (req->DesiredAccess & FILE_MAXIMAL_ACCESS_LE &&
> +		    !(daccess & FILE_MAXIMAL_ACCESS_LE) &&
> +		    (!daccess || daccess & ~(FILE_READ_ATTRIBUTES_LE |
> +					     FILE_READ_CONTROL_LE))) {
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

[Severity: Medium]
Can this avoid the redundant VFS permission checks on every MAXIMUM_ALLOWED
open?

ksmbd_vfs_query_maximal_access() runs four inode_permission() calls plus a
dget_parent()/dput() cycle even when daccess is 0, when daccess has no write
or delete bits, or on regular files where the MAY_EXEC probe is immediately
overridden by FILE_READ_DATA_LE.

already_permitted also remains false even when asked retains no extra rights
beyond vfs_access, so smb2_open() repeats inode_permission() and the parent
lookup later on the same open.  On shares with stored NT ACLs, this increas=
es
the VFS checks from 1-2 to 5-6 per open and adds parent lockref contention.

> +			daccess &=3D vfs_access | ~checked | asked;

[Severity: Medium]
Does stripping FILE_WRITE_DESIRE_ACCESS_LE here break overwrite and superse=
de
permission enforcement on VFS-read-only files?

When a file's DACL grants write access but the VFS does not, stripping write
bits from daccess leaves smb2_create_open_flags() setting O_RDONLY | O_TRUNC
with may_flags set to MAY_OPEN | MAY_READ for FILE_OVERWRITE_LE,
FILE_OVERWRITE_IF_LE, and FILE_SUPERSEDE_LE.

inode_permission() then passes, so on a regular file smb2_open() opens the
file and breaks other clients' oplocks and leases via smb_break_all_oplock()
before smb2_create_truncate() -> vfs_truncate() fails with -EACCES.

On an existing named stream, smb2_set_stream_name_xattr() succeeds on the
read-only lookup and need_truncate is false, so smb2_open() returns success
without write permission or truncation.

Could this keep write access when overwrite is set, or require MAY_WRITE in
smb2_create_open_flags() whenever O_TRUNC is set?

[ ... ]

> diff --git a/fs/smb/server/smbacl.c b/fs/smb/server/smbacl.c
> index 25a7e3c5e664e..2de44a58f276b 100644
> --- a/fs/smb/server/smbacl.c
> +++ b/fs/smb/server/smbacl.c

[ ... ]

> @@ -1228,27 +1233,30 @@ int smb_check_perm_dacl(struct ksmbd_conn *conn, =
const struct path *path,

[ ... ]

>  		case ACCESS_DENIED_ACE_TYPE:
>  		case ACCESS_DENIED_CALLBACK_ACE_TYPE:
>  			grp_ace |=3D counted;
>  			if (counted)
> -				grp_denied |=3D ~grp_allowed & bits;
> -			/* nor group denials */
> -			if (!(open_max && member))
> -				denied |=3D ~access_bits & bits;
> +				grp_denied |=3D ~grp_granted & bits;
> +			denied |=3D ~access_bits & bits;
>  			break;
>  		}
>  	}
> @@ -1257,16 +1265,22 @@ int smb_check_perm_dacl(struct ksmbd_conn *conn, =
const struct path *path,
>  	grp_granted &=3D GENERIC_ALL_FLAGS & ~grp_denied;
>  	if (maximal) {
>  		if (is_owner && !owner_rights)
> -			access_bits |=3D READ_CONTROL | WRITE_DAC |
> -				FILE_READ_ATTRIBUTES | DELETE;
> +			implied =3D (READ_CONTROL | WRITE_DAC |
> +				   FILE_READ_ATTRIBUTES | DELETE) & ~denied;
>  		access_bits &=3D ~denied;
> +		access_bits |=3D implied;

[Severity: Medium]
Should the !found && !others_ace owner fallback also respect group deny ACE=
s?

Counting group deny ACEs in denied for open_max masks the owner's implied
READ_CONTROL and WRITE_DAC on the found, others_ace, and POSIX ACL paths.
Because Unix group ACEs set none of found, others_ace, or or_ace, a DACL wi=
th
only a deny ACE for the owner's group still falls through to:

fs/smb/server/smbacl.c:smb_check_perm_dacl() {
    ...
			if (is_owner && !or_ace)
				allowed =3D READ_CONTROL | WRITE_DAC;
    ...
}

Since allowed is not masked by ~denied there, a group deny ACE does not lim=
it
the owner's READ_CONTROL and WRITE_DAC on that fallback.  Adding an Everyone
allow ACE or a matching POSIX ACL entry then flips the owner's
MAXIMUM_ALLOWED open from succeeding to failing with -EACCES (and MxAc to 0=
).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222120441.229-=
1-fleyah33x@gmail.com?part=3D1
