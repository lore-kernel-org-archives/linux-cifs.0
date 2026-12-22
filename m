Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797908950;
	b=HdKyubDYMvq3rSA5/rYiRqCJR7p1iQWIANyy+cvoG4yyg3OkhPNDtiFIyvjEYd5aupug
	 6b77hEBUap1R7OHdCAUh0j8fheNZaaO8zJD/4MbllJud7N3XW7qpA+KKHb3eh+TY0sE59
	 AhahAhZhvL+0zoprgk+iyUrjEvS7IKmEwamSiKNJMS8nHOuf7tcNou6xPjxm716UeGHGX
	 lJXMNSfzf7B7vd+Wz78d5BK1es4Hf0hJv21o0eUaIIJHg1/53EqTBvItzsydCFnrcO6PE
	 iqu6rFp/8phGY7AHWUyzdOm2gLf3ibm6QFlyUnAEh45IRea7MU4lW/e763F4P4Pniyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797908950;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ztExx7FsVE38MbJa60RKvYYFAxMDVWqdhnesTJEu/14=;
	b=yyUHS+QTXG+o0O4ZCJUKJVmHJ+We7IcS11PTdVEfaILgXmsPIFXROUpDZ7a7SVjBKwIo
	 HukD0qA1N7SN6fjWH6ACsrasHBjMjzpVuwLBPeVzFyY4H8zYeuTywaa5/YEs0I7XM06+2
	 FI2Y703Kc2kWIlJ2bpn+D1fTrvYqTlxtq/iHYoDXI4uNlYlyOoeL0PxJ/GxybNKn2XiAF
	 UtoDRYyp6+UeIHysqQ0k+gDX3GfSG0NyCyP8P2pZ53uxKJuLTyxVJjPgKrOF0yi0nf6HF
	 swMj4uBQl6z2MjOM8AJ8Q5sd19F4BctlPQw1mVauryEs5m9DVVqRATbNF0i6mSvmzBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eRjjTXIS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1624606A333
	for <linux-cifs@vger.kernel.org>; Tue, 22 Dec 2026 03:09:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eRjjTXIS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7C71E1F000D9;
	Tue, 22 Dec 2026 03:09:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797908949;
	bh=ztExx7FsVE38MbJa60RKvYYFAxMDVWqdhnesTJEu/14=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=eRjjTXISNRepDXI55XQO7JlFd3+RjEQtpfqDZ/5nPfATNzRJxGMVcl0f/isHrU8lS
	 xpsutlJGTgc/X2DkNRetRg55A5ple/hbzRqYzxov1jzvY6w6xBxnfW5szGh/hRX5s9
	 x1oGDbyUh2n0Dj7eet0JfyzeScw28XdgNvWWKMEcXan69Ho4u6y7cnJY1rtT57Gvll
	 ZaE/ZRYpHVBzfL2879QfAWZ7iR+tLPv+Dpbllgxk9wIt4/ngK66z4NIFiKXYbplwfT
	 u24Z0cXeZEGFcEkRNdARumwKPicQjdQLB4lXW1TJtfOniWJF2M8CEkNLrl0beQVRhz
	 Td3n5vpxF2qgA==
Message-ID: <sashiko-outbox-283672@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 1/1] ksmbd: ignore NFS mode ACEs on non-POSIX opens
 to block SUID injection
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hyeonwoo So" <sid753855@gmail.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261222025636.500-2-sid753855@gmail.com>
References: <20261221051409.1009-1-sid753855@gmail.com>
 <20261222025636.500-1-sid753855@gmail.com>
 <20261222025636.500-2-sid753855@gmail.com>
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
Date: Tue, 22 Dec 2026 03:09:09 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] ksmbd: set_info_sec() still persists unstripped NFS mode ACE in
  security.NTACL
- [Medium] ksmbd: gating cf_posix_mode breaks SET_INFO rejection and
  leaves dead code
--

commit a45b47dc8c776b3e80d2814a04c475b7072e7ba2
Author: Hyeonwoo So <sid753855@gmail.com>

ksmbd: ignore NFS mode ACEs on non-POSIX opens to block SUID injection

This commit passes the actual posix_ctxt flag from smb2_open() through
smb2_create_sd_buffer() and set_info_sec() into parse_sec_desc() and
parse_dacl(), and skips sid_unix_NFS_mode ACEs in parse_dacl() when
posix_open is false.

> diff --git a/fs/smb/server/smbacl.c b/fs/smb/server/smbacl.c
> index 25a7e3c5e664e..e99a42235e279 100644
> --- a/fs/smb/server/smbacl.c
> +++ b/fs/smb/server/smbacl.c

[ ... ]

> @@ -431,10 +432,12 @@ static int parse_dacl(const struct mnt_idmap *idmap,
>  		if (ace->type =3D=3D ACCESS_ALLOWED &&
>  		    ace->sid->num_subauth =3D=3D 3 &&
>  		    !(compare_sids(ace->sid, &sid_unix_NFS_mode))) {
> -			fattr->cf_mode =3D
> -				le32_to_cpu(ace->sid->sub_auth[2]);
> -			fattr->cf_posix_mode =3D true;
> -			nfs_mode_found =3D true;
> +			if (posix_open) {
> +				fattr->cf_mode =3D
> +					le32_to_cpu(ace->sid->sub_auth[2]);
> +				fattr->cf_posix_mode =3D true;
> +				nfs_mode_found =3D true;
> +			}
>  		} else if (pownersid && smb_sid_equal(ace->sid, pownersid)) {

[Severity: High]
Does skipping sid_unix_NFS_mode here still leave the ACE in sd->aces[] and
persist it into security.NTACL?

set_info_sec() encodes sd via ksmbd_sd_encode() and writes it to
security.NTACL.  Contrary to the commit message, the stored ACE is not
inert: build_sec_desc() -> set_ntacl_dacl() returns it verbatim on
SMB2_QUERY_INFO without consulting the server inode mode.

A Linux cifs client mounted with modefromsid reads sub_auth[2] directly from
that ACE in fs/smb/client/cifsacl.c:parse_dacl() and applies the
SUID/SGID/sticky bits.  If the ACE is stored on a directory with inheritance
flags, smb_inherit_dacl() also propagates it to newly created children.

To block non-POSIX clients from injecting NFS mode ACEs into security.NTACL,
either reject SDs containing them or strip/mask them from sd before
ksmbd_sd_encode().

[ ... ]

> @@ -1478,7 +1483,7 @@ int set_info_sec(struct ksmbd_conn *conn, struct ks=
mbd_tree_connect *tcon,
>  	fattr.cf_gid =3D INVALID_GID;
>  	fattr.cf_mode =3D inode->i_mode;
> =20
> -	rc =3D parse_sec_desc(idmap, pntsd, ntsd_len, &fattr, &sd);
> +	rc =3D parse_sec_desc(idmap, pntsd, ntsd_len, &fattr, &sd, posix_open);
>  	if (rc)
>  		goto out;
>  	if (fattr.cf_posix_mode && !dacl_requested) {

[Severity: Medium]
Can gating fattr->cf_posix_mode on posix_open in parse_dacl() turn the
non-POSIX rejection check right below into dead code?

parse_dacl() is the only place that sets fattr->cf_posix_mode to true, so
when posix_open is false, fattr.cf_posix_mode is always false after
parse_sec_desc() returns:

fs/smb/server/smbacl.c:set_info_sec() {
	...
	if (fattr.cf_posix_mode && !posix_open) {
		rc =3D -EOPNOTSUPP;
		goto out;
	}
	...
}

This regresses non-POSIX SMB2_SET_INFO security updates with DACL_SECINFO
from commit cb19d0ef4513 ("ksmbd: apply POSIX mode ACEs in security
updates").  Instead of returning -EOPNOTSUPP (STATUS_INVALID_INFO_CLASS), an
ACCESS_ALLOWED sid_unix_NFS_mode ACE now silently succeeds.

When no Windows ACEs are present in that DACL, set_info_sec() also removes
existing POSIX ACL xattrs via ksmbd_vfs_remove_acl_xattrs() without
installing replacements and writes the client SD into security.NTACL.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222025636.500-=
1-sid753855@gmail.com?part=3D1
