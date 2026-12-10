Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796881377;
	b=CFR1Z6vDYLitNMDzpDhqcCmsVkEEIZxHb9HoZ9oBDBJ41XCEOGpSx9srMy2wc5kFPZ35
	 v+KJT4nnZRNWbx4pLLKnJHGcecVxspbvYNzaUcSmoKpUqWhXf8U7wja0JRej+YBaqdpLS
	 +esCO98TACf2TNYyemosi/7BEgEM4rAlXNV5mSeKVxWcN5c8ehO0seR16XaKDA1OxhPwI
	 MIZ9s9zWLUmXs/Zm3Rz3JPoIAfXNQghIx+Jd4ZoA5pGUHlTO/DI+gTNsDzjdCK0m8+Ij1
	 e8hwQWeQcZ/h2i0Hl+FfPDFGCQAwQeYR28C8mSek1WHR8qE5ELnju/S4YIEdSY5pqpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796881377;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=L7ypRAYfdfNxVVrzVN5UuGTNJLEmpB3+5hgBZ9t97V0=;
	b=mYB0XjWeLmj8sUjnJinA5VN83EfdfSCS2kcphDCv+x+QINSXyN3iJKeMa5opuXqVDRFN
	 jYxVOPT5b3MH6jkD+KnPSq3vHmDWEwzv1BV1lVnIAwl00FpqTR1gLsby5z94bt49bQP64
	 lI3wMuMoCB7+J4R3FuueAw3kFE9KlZWhmjyJkop6g2nLFGanetUQ02mSnw4sKnJsXoLAu
	 gw9WqoBpuWlZeylKzXIk9q0dt/nJwCJDv9FrOBrIEnjw88576tHoW+alRqxl7QUlTgQtg
	 oSEMP9YA40anYGr9B0qahAWuN1RlFzBzpPHzttgwobKwxom+a4/Wbk1yJ1a5ncnlLWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W5LF4HJy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 606A6606A31A
	for <linux-cifs@vger.kernel.org>; Thu, 10 Dec 2026 05:42:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W5LF4HJy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D52A31F00A10;
	Thu, 10 Dec 2026 05:42:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796881376;
	bh=L7ypRAYfdfNxVVrzVN5UuGTNJLEmpB3+5hgBZ9t97V0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=W5LF4HJypB1lpLNEBgOViF8Q7FInk/5bxsE0iACIpoEoAimokhaF4TS+DY1llha94
	 gacpEIGG0cNLX1WRiDWCrLX4y8Rm6GDeGZ/ZlN6mep/vXSVtrb8j4L+kTI0mm4qyLq
	 zfnShUJuL8GpYBzr53+1FuFR4nsMKlngknUBbeHrp9TDUVJ0kRa2GiCAPs4haSM9gd
	 5WSwb/i6jf0auEiv81evPyLSdL6m0OkeIZ4YCYH8MjwTCK9RCEviwxing2t0KheKrA
	 xHw7epscyaMwoIIGH/fsUVEakrLJcCO893jlpgdTqOH80eplQVFTPDnRVwJ07WD1Vy
	 tDlGdoFV9Zu0g==
Message-ID: <sashiko-outbox-260269@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ksmbd: check rights for requested security fields
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shawn Shao" <shawnq1@163.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261210052933.439708-1-shawnq1@163.com>
References: <20261210052933.439708-1-shawnq1@163.com>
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
Date: Thu, 10 Dec 2026 05:42:56 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] ksmbd: smb_check_set_sec_access() breaks cifs.ko chmod/chown
  and owner updates
- [High] ksmbd: WRITE_OWNER-only handle still wipes ACLs via
  set_info_sec()
- [Medium] ksmbd: smb_check_set_sec_access() ignores unsupported SECINFO
  flags
--

commit 87539411b751e62aa001cf3560c5d2c229885c5f
Author: Shawn Shao <shawnq1@163.com>

ksmbd: check rights for requested security fields

This commit replaces the combined FILE_WRITE_DAC_LE | FILE_WRITE_OWNER_LE
check in smb2_set_info_sec() with smb_check_set_sec_access(), which checks
handle rights against both addition_info and the fields present in the
supplied security descriptor.

> diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
> index a5601d170d232..ee5ce83cf16de 100644
> --- a/fs/smb/server/smb2pdu.c
> +++ b/fs/smb/server/smb2pdu.c
> @@ -9257,11 +9257,14 @@ static int smb2_set_info_sec(struct ksmbd_file *f=
p, int addition_info,
>  			     char *buffer, int buf_len)
>  {
>  	struct smb_ntsd *pntsd =3D (struct smb_ntsd *)buffer;
> +	int rc;
> =20
>  	fp->saccess |=3D FILE_SHARE_DELETE_LE;
> =20
> -	if (!(fp->daccess & (FILE_WRITE_DAC_LE | FILE_WRITE_OWNER_LE)))
> -		return -EACCES;
> +	rc =3D smb_check_set_sec_access(fp->daccess, addition_info, pntsd,
> +				      buf_len);
> +	if (rc)
> +		return rc;
> =20
>  	return set_info_sec(fp->conn, fp->tcon, &fp->filp->f_path, pntsd,
>  			buf_len, false, true,

[Severity: High]
Can a handle holding only FILE_WRITE_OWNER_LE still wipe the file's POSIX
ACLs and Windows DACL through this path?

If a client sends OWNER_SECINFO with a 20-byte smb_ntsd that has
dacloffset =3D=3D 0 and DACL_PRESENT clear, smb_check_set_sec_access() only
requires FILE_WRITE_OWNER_LE and returns 0.  parse_sec_desc() then returns
0 early without parsing the descriptor.

set_info_sec() unconditionally calls ksmbd_vfs_remove_acl_xattrs(), and
because smb2_set_info_sec() passes type_check =3D false, it also skips its
DACL_PRESENT guard and overwrites security.NTACL with the DACL-less
descriptor on KSMBD_SHARE_FLAG_ACL_XATTR shares.

On later opens, smb_check_perm_dacl() sees !dacl_offset and returns 0,
bypassing Windows DACL enforcement and granting unrestricted access.

> diff --git a/fs/smb/server/smbacl.c b/fs/smb/server/smbacl.c
> index 6b5f22d6280c1..f1af205fe7d99 100644
> --- a/fs/smb/server/smbacl.c
> +++ b/fs/smb/server/smbacl.c
> @@ -1860,6 +1860,43 @@ int smb_check_perm_dacl(struct ksmbd_conn *conn, c=
onst struct path *path,
>  }
>  EXPORT_SYMBOL_IF_KUNIT(smb_check_perm_dacl);
> =20
> +int smb_check_set_sec_access(__le32 daccess, int addition_info,
> +			     const struct smb_ntsd *pntsd, int ntsd_len)
> +{
> +	const int dacl_info =3D DACL_SECINFO | PROTECTED_DACL_SECINFO |
> +		UNPROTECTED_DACL_SECINFO;
> +	const int owner_info =3D OWNER_SECINFO | GROUP_SECINFO;
> +	bool need_write_dac, need_write_owner;
> +	unsigned int dacl_offset, owner_offset, group_offset;
> +	int sd_type;
> +
> +	if (!pntsd || ntsd_len < (int)sizeof(*pntsd))
> +		return -EINVAL;
> +
> +	need_write_dac =3D addition_info & dacl_info;
> +	need_write_owner =3D addition_info & owner_info;
> +	sd_type =3D le16_to_cpu(pntsd->type);
> +	dacl_offset =3D le32_to_cpu(pntsd->dacloffset);
> +	owner_offset =3D le32_to_cpu(pntsd->osidoffset);
> +	group_offset =3D le32_to_cpu(pntsd->gsidoffset);
> +
> +	/* The descriptor parser may consume fields irrespective of these flags=
. */
> +	need_write_dac |=3D dacl_offset || (sd_type & DACL_PRESENT);
> +	need_write_owner |=3D owner_offset || group_offset;

[Severity: High]
Does forcing handle rights for unrequested descriptor fields break Linux
cifs.ko chmod and chown?

For chmod, cifs.ko (build_sec_desc() -> copy_sec_desc() -> set_smb2_acl())
populates non-zero osidoffset and gsidoffset while requesting only
CIFS_ACL_DACL on a WRITE_DAC-only handle.  Because those offsets are
non-zero, this demands FILE_WRITE_OWNER_LE and rejects chmod with -EACCES.

The same regression hits WRITE_OWNER-only chown/chgrp when dacloffset and
DACL_PRESENT remain set.  A FILE_WRITE_OWNER_LE-only handle also cannot
change ownership at all: setting DACL_PRESENT fails here with -EACCES, and
clearing it makes parse_sec_desc() return early without reading the SIDs.

Checking handle rights against addition_info and having parse_sec_desc()
and set_info_sec() update only the requested sections would avoid breaking
these requests.

> +
> +	if (!need_write_dac && !need_write_owner)
> +		return -EACCES;

[Severity: Medium]
Should unsupported addition_info flags be rejected here instead of being
ignored when combined with supported flags or turning into -EACCES?

Unlike smb2_get_info_sec(), which rejects bits outside the supported
OWNER/GROUP/DACL flags with STATUS_NOT_SUPPORTED, this function ignores
extra flags such as SACL_SECINFO or LABEL_SECINFO when paired with a
supported flag.

For example, DACL_SECINFO | LABEL_SECINFO succeeds without
FILE_WRITE_OWNER_LE, and set_info_sec() stores the raw client pntsd
(including sacloffset and unsanitized type bits such as SACL_PRESENT) in
security.NTACL, which build_sec_desc() later ORs into query responses.

When only unsupported flags are passed, falling through to -EACCES also
returns STATUS_ACCESS_DENIED instead of STATUS_NOT_SUPPORTED.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210052933.4397=
08-1-shawnq1@163.com?part=3D1
