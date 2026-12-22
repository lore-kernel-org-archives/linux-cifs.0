Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797946402;
	b=BSfdp0ExYNmM7YM83EYk6c+tdH8RxMkbD1cJSkwgVtk9kncAPU+xsBPWNEx03x2pMU3o
	 IRsCfK15vJAQ6Pzl2ALt1oAueTw1stlMVm2myNOQBYYUJXbImq1oFtz/rof/tsCM4YIXh
	 LYshLEur7xyjbGTIWZQOzbypTG5SEZkAqxO4QmyOFG5HfIwawvwvV2LIXSNNG127BoQCq
	 mYebZYtqlCBzrbff+uPDz/RfUf3xBDo+sqr59GNtEptB6FF5Rg8Qflwsh58R0HYkQZRmd
	 1MLxN1WPBMAgqihfClUOnN91C8C/2WLSYzmonUiAodwYHDGVbAONJ8/CHBX85TWWETw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797946402;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=VvIMOnpUM3VxGXFmEl9wDDOzXs67ax1iGMDA0NwpeZA=;
	b=fMk+XZ1REIKMP/omfnJLE32ZCe6AqKWxAiziXxANItSql0Y16MBQ9mxOc6urX7aPzD/u
	 3JGaLOd1EBwNFcAs6wXFQW20KO2or+6j6uQG19+tAqKMlcdrWwkTeeHoPQnoN+K/1upH4
	 wiq3QmnQ0kAg+gT6JlWbX75Iok0oSazHgu4N3Bay13WTMbtiwpObO1AjdlwuAzWT+aCDZ
	 Qy+cohWsHooYxFNtOwx9Sb5Ryz0/6UKdmV4S8GVrcNTulP8Qe70FlzRHeidLcS/8I1P2g
	 A1J1PTP5iezrf2tzwvUQ59YTV7f4xaQ+o4jD3YVCKrfLJca4vQu3ZHIkVczGp6BW3YQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HNxajZVj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3865D606A31A
	for <linux-cifs@vger.kernel.org>; Tue, 22 Dec 2026 13:33:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HNxajZVj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AFD901F000D9;
	Tue, 22 Dec 2026 13:33:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797946401;
	bh=VvIMOnpUM3VxGXFmEl9wDDOzXs67ax1iGMDA0NwpeZA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HNxajZVjmYri6SYapV5vpeBzOd/t1pJfiYEQ8MvBFbFSvxTco4tbvuKUFrNRX2fuB
	 B9/BonuNoKyZNkditA8kqY7zsd6sCE6P9deVESC33su4AmhecI6U1TS0LLXuEfSgBC
	 fSnGWQdVir6oZimKlkwxwMAlRe3Wj/IHeVAYNyH9cs/BkfBJmy7iLddflA29TuwNlo
	 CQkjNV32ZjJVAK7fonhq7NyX/Jo0PGOSAInF453zDBGPMv1hAC/aJ680Wz5iU4UrUq
	 SfQaIDakYHosQY4MjMYg2YTZ3QYpiZ0R0qFH11gIbOVpnWjvqBIIA7rs8UehmosADD
	 cN3eXOUa+phzw==
Message-ID: <sashiko-outbox-284397@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 1/2] ksmbd: count group ACEs in DACL order for
 MAXIMUM_ALLOWED
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hasan Flayyih Abdullah" <fleyah33x@gmail.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261222131647.1441-1-fleyah33x@gmail.com>
References: <20261222131647.1441-1-fleyah33x@gmail.com>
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
Date: Tue, 22 Dec 2026 13:33:21 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] ksmbd: smb_check_perm_dacl() leaves raw generic bits in
  access_bits
- [Medium] ksmbd: smb2_open() fails to enforce VFS write on
  MAXIMUM_ALLOWED overwrites
- [Medium] ksmbd: smb2_limit_max_access() fails opens on split POSIX ACL
  group entries
--

commit a9e15c74c58ab8ddd5bc4d0349568893655adeda
Author: Hasan Flayyih Abdullah <fleyah33x@gmail.com>

ksmbd: count group ACEs in DACL order for MAXIMUM_ALLOWED

This patch counts Unix group allow and deny ACEs in DACL order for
MAXIMUM_ALLOWED requests in smb_check_perm_dacl(), and adds
smb2_limit_max_access() in smb2_open() to trim unrequested rights that
the VFS refuses.

> diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
> index 7539955cc294c..1803d3282326c 100644
> --- a/fs/smb/server/smb2pdu.c
> +++ b/fs/smb/server/smb2pdu.c
> @@ -3466,6 +3466,108 @@ static int smb2_create_open_flags(bool file_prese=
nt, __le32 access,

[ ... ]

> +	if (extra & FILE_WRITE_DESIRE_ACCESS_LE) {
> +		if (inode_permission(idmap, inode, MAY_OPEN | MAY_WRITE))
> +			access &=3D ~FILE_WRITE_DESIRE_ACCESS_LE | asked;
> +		else
> +			ok |=3D MAY_WRITE;
> +	}

[ ... ]

> +	if (access & ~basic) {
> +		smb2_create_open_flags(true, access, FILE_OPEN_LE, &may,
> +				       coptions, inode->i_mode);
> +		/*
> +		 * Two POSIX ACL entries can allow read and write separately
> +		 * but not together.
> +		 */
> +		if (!is_power_of_2(may & ~MAY_OPEN) || !(may & ok)) {
> +			rc =3D inode_permission(idmap, inode, may);
> +			if (rc)
> +				return rc;
> +		}
> +	}

[Severity: Medium]
Can this final inode_permission() check fail legitimate MAXIMUM_ALLOWED
opens when split POSIX ACL group entries allow read and write separately?

Consider a file where one of the caller's groups has r-- and another has
-w- in the POSIX ACL (mask rw-), and the DACL grants Everyone
FILE_READ_DATA and the second group FILE_WRITE_DATA.  Because the
separate MAY_WRITE and MAY_READ checks above both succeed, neither
unrequested right is stripped from access, so the combined
MAY_READ | MAY_WRITE check here fails with -EACCES.

Before this patch, the open ignored the group write ACE and succeeded
read-only.  When the combined check fails, dropping an unrequested right
from extra instead of returning immediately would let the open proceed.

[ ... ]

> @@ -5261,12 +5365,38 @@ int smb2_open(struct ksmbd_work *work)
>  		if (rc)
>  			goto err_out;
> =20
> +		/* Limit the result to what the VFS allows or was requested */
> +		if (req->DesiredAccess & FILE_MAXIMAL_ACCESS_LE &&
> +		    !(daccess & FILE_MAXIMAL_ACCESS_LE)) {
> +			__le32 asked;
> +
> +			asked =3D smb_map_generic_desired_access(req->DesiredAccess);
> +			/* An overwrite writes, so the VFS must allow that */
> +			if (overwrite)
> +				asked |=3D FILE_WRITE_DATA_LE;
> +			rc =3D smb2_limit_max_access(idmap, path.dentry, asked,
> +						   req->CreateOptions,
> +						   &daccess);
> +			if (rc)
> +				goto err_out;
> +			already_permitted =3D true;
> +		}

[Severity: Medium]
Does setting asked |=3D FILE_WRITE_DATA_LE enforce MAY_WRITE when the DACL
does not grant FILE_WRITE_DATA_LE?

smb2_limit_max_access() only uses asked to retain bits already present in
access; it never adds bits from asked or forces a MAY_WRITE check when
FILE_WRITE_DATA_LE is absent.  If a DACL grants FILE_READ_DATA_LE plus
another FILE_WRITE_DESIRE_ACCESS_LE bit such as FILE_APPEND_DATA_LE (or
FILE_DELETE_LE for FILE_SUPERSEDE_LE) without FILE_WRITE_DATA_LE on a
file the VFS will not let the caller write, smb2_limit_max_access()
strips the other write bits and returns 0 on MAY_READ alone.

Because already_permitted is then set to true, smb2_open() skips the
later inode_permission() check, opens the file, and breaks other clients'
oplocks before vfs_truncate() fails late; for an existing named stream,
smb2_set_stream_name_xattr() returns 0 and the overwrite open succeeds.
Checking MAY_OPEN | MAY_WRITE directly when overwrite is true would avoid
this gap.

[ ... ]

> diff --git a/fs/smb/server/smbacl.c b/fs/smb/server/smbacl.c
> index 25a7e3c5e664e..2746cf079d8a4 100644
> --- a/fs/smb/server/smbacl.c
> +++ b/fs/smb/server/smbacl.c

[ ... ]

> @@ -1228,27 +1233,30 @@ int smb_check_perm_dacl(struct ksmbd_conn *conn, =
const struct path *path,
>  		    !smb_sid_is_owner_rights(ace->sid))
>  			continue;
> =20
> -		bits =3D ace->mask;
> +		/*
> +		 * MAXIMUM_ALLOWED is not a right. Left in *pdaccess, it tells
> +		 * the caller that the object has no DACL.
> +		 */
> +		bits =3D ace->mask & ~MAXIMUM_ALLOWED;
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
> +			/*
> +			 * An object deny ACE, which ksmbd does not parse, could
> +			 * deny what a group grants, so MAXIMUM_ALLOWED requests
> +			 * that are not strict do not count group grants then.
> +			 */
> +			if (!(open_max && member && obj_deny))
> +				access_bits |=3D bits;
>  			break;

[ ... ]

> @@ -1257,16 +1265,23 @@ int smb_check_perm_dacl(struct ksmbd_conn *conn, =
const struct path *path,
>  	grp_granted &=3D GENERIC_ALL_FLAGS & ~grp_denied;
>  	if (maximal) {
>  		if (is_owner && !owner_rights)
> -			access_bits |=3D READ_CONTROL | WRITE_DAC |
> -				FILE_READ_ATTRIBUTES | DELETE;
> +			/* A deny ACE does not take these two from the owner */
> +			implied =3D READ_CONTROL | WRITE_DAC |
> +				  ((FILE_READ_ATTRIBUTES | DELETE) & ~denied);
>  		access_bits &=3D ~denied;
> +		access_bits |=3D implied;

[Severity: High]
Can unmasked generic bits in ace->mask survive specific-right DENY ACEs
now that group ALLOW ACEs feed into access_bits?

grp_granted is masked with GENERIC_ALL_FLAGS, but access_bits only strips
MAXIMUM_ALLOWED, and sd_parse_ace() preserves raw generic bits in stored
ACE masks.  If a DACL denies a group GENERIC_ALL_FLAGS, then allows that
group FILE_GENERIC_WRITE, and also has a matching Everyone ACE,
FILE_GENERIC_WRITE survives access_bits &=3D ~denied into *pdaccess.

On a MAXIMUM_ALLOWED open with FILE_OVERWRITE where the VFS allows write,
smb2_limit_max_access() and smb2_create_open_flags() match
FILE_GENERIC_WRITE_LE via FILE_WRITE_DESIRE_ACCESS_LE and open the file
with O_TRUNC, truncating it despite the explicit deny of FILE_WRITE_DATA.
Surviving FILE_GENERIC_READ_LE also satisfies the FSCTL_SRV_COPYCHUNK
check in smb2_ioctl().  Masking access_bits to GENERIC_ALL_FLAGS in the
maximal path, as grp_granted does, would prevent raw generic bits from
bypassing denials or leaking into MxAc responses.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222131647.1441=
-1-fleyah33x@gmail.com?part=3D1
