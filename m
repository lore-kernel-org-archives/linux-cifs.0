Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797906603;
	b=QxdwE/C2rBcOPy8J3l99PjlIr7tXWiyfLsKR97+OJbuN8TYJ1tvUbyvACm/t56md8HgI
	 rQIHLTQUnBZlxahMyr+fgjeM955+DyXvP/ACegbghZ34qlv7VS/2XXSjsLjTF2E8ksXbv
	 SQAA9DVaKRYrCF8fOqellfPpongx3nkcx1W+VDrjhVWwaAnEBWnzG4T+rd7vPZrwaSm2z
	 uHlvZDnz352WD20Su5HqALtNyqosNWVxOtdK3xVcyCAkLkU0Tvxj5fdgRrZmTF2QZep11
	 jkyStfai3PQdjxGTw6Ilk3MhDK/RJUePTP1u+xFYe645qyiGPXocKswN02fBjC4o4OA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797906603;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=dxsS53Bakjv/Zbqx5XUu1d2hbyDUdAT/LAWs8+bq9UY=;
	b=IHjw1pzsq0TyFlmnalOTsdCA9jULLoFOD15nHEqxrKYc3Lyhfux9YhZwnnwWR/96zle5
	 28ToHFOnoIZNlEI1lW0iOXbXGq6BD7vRVpRgnBmFa/4JiCy6nGn+qv2f9/K94L0lXgEMl
	 D1jzpKVD1pQ/6gXBAOINWq1YDVUjuOon6b8MEnz3eF703fuaEkxFBiOis4sNnVBuTQG0u
	 +P+QUaPkvqmY5b/b5k05Su2BB9d0joFxoLDDhz+T3mkzEF+a23UVs4rY6ulKyYndptIdv
	 r0yX2LvrpBwc8ccPRgMiyBOCE85UEdAcXoQ/8jjxVi9/S4G0vfSAawqNMaV1DOwZmEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MXmc7A70;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F40EF606A31A
	for <linux-cifs@vger.kernel.org>; Tue, 22 Dec 2026 02:30:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MXmc7A70
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6DAFF1F000D9;
	Tue, 22 Dec 2026 02:30:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797906602;
	bh=dxsS53Bakjv/Zbqx5XUu1d2hbyDUdAT/LAWs8+bq9UY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MXmc7A70+LW/x7APw0KYiywZ4JKBX+XLibyjkwT00kOAz17CI8uT2YXF8xY/3WW9E
	 /LkwiZmi0bTYi7pAVGGdrcMqb3JhtdFn8fSxx2ReUHnSSvSpSGg77dc53teCTgwd5P
	 H9RKDnOWvTm81GnfgXLjR7Z9IpthPcGmDFreJEn4Wig2bxU9FE3GNdRCM9iQI+GnWF
	 iF2XXc8voT3/KTzjERnr49rupxbtEw9xW7NjBhQx+ArPqL49ShRDbKB5S+2ZtLgWtQ
	 g1HYbWgOJKbXXjTp9yywAxkqk3Nf8JHkB0DV+yVJMXLLp3A01WSJcxLmkzoK/4/Y2g
	 eujtIy9NpSh1w==
Message-ID: <sashiko-outbox-283626@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/2] ksmbd: mask SUID/SGID bits instead of rejecting
 non-POSIX SD updates
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hyeonwoo So" <sid753855@gmail.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261222021926.503-3-sid753855@gmail.com>
References: <20261221051409.1009-1-sid753855@gmail.com>
 <20261222021926.503-1-sid753855@gmail.com>
 <20261222021926.503-3-sid753855@gmail.com>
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
Date: Tue, 22 Dec 2026 02:30:01 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] ksmbd: set_info_sec() persists unmasked NFS mode ACE in
  security.NTACL
- [Medium] ksmbd: unconditional set_info_sec() fallback breaks non-POSIX
  SET_INFO
- [Low] ksmbd: inaccurate Fixes tag and bisect break with preceding
  series patch
--

commit baf58eb01a55b14883daa2cb4a72901ddbbdee04
Author: Hyeonwoo So <sid753855@gmail.com>

> ksmbd: mask SUID/SGID bits instead of rejecting non-POSIX SD updates
>
> When a non-POSIX create request carries an SD_BUFFER with NFS mode
> ACEs, set_info_sec() returns -EOPNOTSUPP because cf_posix_mode is
> set but posix_open is false. Since smb2_creat() already created the
> inode before smb2_create_sd_buffer() runs, this leaves an orphaned
> file with default permissions and no DACL xattr on disk.
>
> Instead of rejecting the request, clear cf_posix_mode and mask the
> mode to 0777 (stripping SUID/SGID/sticky), which allows the create
> to complete normally while still preventing privilege escalation
> through the special bits.
>
> Cc: stable@vger.kernel.org
> Fixes: cb19d0ef4513 ("ksmbd: apply POSIX mode ACEs in security updates")
> Signed-off-by: Hyeonwoo So <sid753855@gmail.com>

[Severity: Low]
Does the Fixes tag point to the right commit?  In cb19d0ef4513 ("ksmbd:
apply POSIX mode ACEs in security updates"), smb2_create_sd_buffer()
hardcoded posix_open =3D true, so non-POSIX creates could not hit the
-EOPNOTSUPP path.

That failure came from commit "ksmbd: restrict POSIX mode ACEs to actual
POSIX open contexts" earlier in this series.  Splitting the two patches
leaves a bisect regression at that commit and risks a stable backport
without it; squashing them together would avoid both.

> diff --git a/fs/smb/server/smbacl.c b/fs/smb/server/smbacl.c
> index 25a7e3c5e664e..3e0a2f99ef4fd 100644
> --- a/fs/smb/server/smbacl.c
> +++ b/fs/smb/server/smbacl.c
> @@ -1486,8 +1486,8 @@ int set_info_sec(struct ksmbd_conn *conn, struct ks=
mbd_tree_connect *tcon,
>  		fattr.cf_mode =3D inode->i_mode;
>  	}
>  	if (fattr.cf_posix_mode && !posix_open) {
> -		rc =3D -EOPNOTSUPP;
> -		goto out;
> +		fattr.cf_posix_mode =3D false;
> +		fattr.cf_mode &=3D 0777;
>  	}
> =20
>  	/*

[Severity: High]
Does this still persist the unmasked SUID/SGID/sticky bits in
security.NTACL?

Masking fattr.cf_mode only strips the special bits from the local inode
mode, while sd still holds the original sid_unix_NFS_mode ACE when
ksmbd_sd_encode() and ksmbd_vfs_set_sd_xattr() store it on disk.

Later queries return that ACE verbatim through set_ntacl_dacl(), so a
Linux cifs client mounted with modefromsid applies sub_auth[2] & 07777
directly to its inode.  Masking sub_auth[2] in sd before encoding would
keep security.NTACL in sync with the inode mode.

[Severity: Medium]
Should this fallback be restricted to type_check (create) so non-POSIX
SMB2_SET_INFO keeps returning -EOPNOTSUPP?

set_info_sec() is also called from smb2_set_info_sec() with type_check
false, where cb19d0ef4513 ("ksmbd: apply POSIX mode ACEs in security
updates") intentionally required a POSIX open for NFS mode ACE changes.

Because parse_dacl() returns early once cf_posix_mode is set, falling
through on non-POSIX SMB2_SET_INFO wipes existing POSIX ACL xattrs via
ksmbd_vfs_remove_acl_xattrs() and leaves existing special bits on the
inode while storing the new mode in security.NTACL.

Separately, fattr.cf_mode &=3D 0777 is redundant with the else branch
below, which already masks fattr.cf_mode with 0777.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222021926.503-=
1-sid753855@gmail.com?part=3D2
