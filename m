Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796976567;
	b=NCCLTv01sJ0Plz/C714ij7YpMLbZRgJLo5tvMp97rGn45NvkCwnrB9ml+uZ/wlTOHszU
	 NDUOL6xg+ubLwJXbzh1wzWPq1mCh4R1uP0Tv0itN9WxUSbmxbw6FFWQoRA6Fyv6DBclzl
	 /JBUNefB/JMVEmtn5Q5XiJ3yMWymsOSjz8UDMylh+PsPyo9IbdLI39iD4AaZubwgQvFzv
	 wSMd66YsbHVrgrQ9Lt8LZ7Si1ouOjtlRNTmiOzomfY8u1labO/R7k24PQwYXn1U4iuAGG
	 9WP1JuMoY5TGYhNOJaBM6t6VLdfgZIUtRhye7wR/oBT/hBYQNI2DCbYglm8+LlCDZRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796976567;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=t5GVhfx9fZp/4XFKG8aXGSZuQRy69bTl2hDGHFzgGnw=;
	b=s7y8XRsB7s/2GMNeDey2Vs9LP1CB3OBTb0b61EGJAWPH7bC1VHBYrn+b8/AWUJCXS2W4
	 Nnd+Xz9XC++aejRuvir3JnbTr/hLFW4KLRkPaHxFsl3ceJWzvwtHc3ZA1TtQM5N3DPIdf
	 9VvQ3PB/9vQ2AENNF69+3iC9MEyyMTAx+bsy+zUGq8gF9awPoefC5dAQNUaF8k0Puiyus
	 EBMMC20MjjCHNr8QVTSYNBZPFVgK09ZhuKLjsqqE69LgG2IY0Dnfnjb43usv4ho1Yt6os
	 a5il9ZDDsX5DyuAYHMIZlz2Rr4izTapdw4QIy+b6YKKvXMIc96ADCcR7ww+eKcdPMlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="c3xuV/oW";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF889606A31A
	for <linux-cifs@vger.kernel.org>; Fri, 11 Dec 2026 08:09:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c3xuV/oW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0F43F1F0093B;
	Fri, 11 Dec 2026 08:09:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796976567;
	bh=t5GVhfx9fZp/4XFKG8aXGSZuQRy69bTl2hDGHFzgGnw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=c3xuV/oWtOAhv0Lx3/2vxtOfF2iY3MbhL7l8Zv+1L7slOEni74+8uWF5q6zXaPBjs
	 1b7Vld9KFrqWfzijwb2UiKhYvTl6OW7vHUX+L1kB5N+EGEXucfL/8cBgOooWmoBr5G
	 fdh1Ujo1pqyePEep3kYQSizqnJurHFIjwcjYSyebQTtxjSx/IiYjM/EXlSHXvHBg0w
	 5aowfWqyqQV4/8C4e9/Z+bosOBevDpAJ22LxmNlBxWKQMWTmGw9LRyH9Uub8n5+VfG
	 Ij6uhRkKUXWHDDSSB2o3iL9D5GERPM75FD1duadXWQFm37aHo2EdvrADU2j3x1Leq3
	 8ga5H0aX2l6Mg==
Message-ID: <sashiko-outbox-262850@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/2] ksmbd: do not match Authenticated Users for
 guests asking for MAXIMUM_ALLOWED
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hasan Flayyih Abdullah" <fleyah33x@gmail.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261211075125.151-2-fleyah33x@gmail.com>
References: <20261211075125.151-1-fleyah33x@gmail.com>
 <20261211075125.151-2-fleyah33x@gmail.com>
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
Date: Fri, 11 Dec 2026 08:09:26 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] ksmbd: POSIX ACL fallback breaks non-strict MAXIMUM_ALLOWED
  group ACEs
- [High] ksmbd: MAXIMUM_ALLOWED VFS clamping in smb2_open() allows zero
  daccess
- [Medium] ksmbd: smb2_open() skips VFS clamping for directories on
  MAXIMUM_ALLOWED
--

commit 0abe0480a0974ce49d9764810c707ef718e73393
Author: Hasan Flayyih Abdullah <fleyah33x@gmail.com>

ksmbd: do not match Authenticated Users for guests asking for MAXIMUM_ALLOW=
ED

This commit drops the authusers override in smb_check_perm_dacl() so that
non-strict MAXIMUM_ALLOWED requests only match the Authenticated Users SID
for authenticated sessions, relying on the earlier patch in the series to
handle group ACEs.

> diff --git a/fs/smb/server/smbacl.c b/fs/smb/server/smbacl.c
> index 53e99233b1174..93fd4d5692651 100644
> --- a/fs/smb/server/smbacl.c
> +++ b/fs/smb/server/smbacl.c
> @@ -1131,12 +1131,12 @@ int smb_check_perm_dacl(struct ksmbd_conn *conn, =
const struct path *path,
>  	bool is_owner, owner_rights =3D false;
>  	bool maximal =3D *pdaccess & FILE_MAXIMAL_ACCESS_LE;
>  	/*
> -	 * MAXIMUM_ALLOWED requests that are not strict match every session
> -	 * against Authenticated Users. Strict ones match SIDs as explicit
> -	 * requests do.
> +	 * MAXIMUM_ALLOWED requests that are not strict count every ACE that
> +	 * applies to the caller. Strict ones match SIDs exactly, as explicit
> +	 * requests do. Authenticated Users applies only to authenticated
> +	 * sessions, also for MAXIMUM_ALLOWED.
>  	 */
>  	bool open_max =3D maximal && !strict;
> -	bool authusers =3D authenticated || open_max;
>  	vfsuid_t vfsuid;

[Severity: High]
Can the VFS clamping added to smb2_open() in commit "ksmbd: count group ACEs
in DACL order for MAXIMUM_ALLOWED" reduce daccess to 0 without rejecting the
open?

fs/smb/server/smb2pdu.c:smb2_open() {
    ...
	if (req->DesiredAccess & FILE_MAXIMAL_ACCESS_LE &&
	    !(daccess & FILE_MAXIMAL_ACCESS_LE) &&
	    !S_ISDIR(d_inode(path.dentry)->i_mode)) {
		__le32 vfs_access, asked;

		asked =3D smb_map_generic_desired_access(req->DesiredAccess);
		ksmbd_vfs_query_maximal_access(idmap, path.dentry,
					       &vfs_access);
		daccess &=3D vfs_access | asked |
			   ~(FILE_READ_DESIRED_ACCESS_LE |
			     FILE_WRITE_DESIRE_ACCESS_LE |
			     FILE_DELETE_LE);
	}
    ...
}

When a regular file's DACL grants only a right the VFS denies (for example,
FILE_DELETE on a 0666 file in a 0555 parent directory) and the client asks
only for FILE_MAXIMAL_ACCESS_LE, that mask clears daccess to 0.

smb2_create_open_flags() then maps daccess =3D=3D 0 to O_RDONLY,
inode_permission() is skipped, and the open succeeds with fp->daccess =3D=
=3D 0.
With an overwrite or supersede disposition on a VFS-writable file,
smb2_open() reaches smb2_create_truncate() despite zero effective rights.

Returning -EACCES when daccess becomes 0 after clamping avoids this.

[Severity: Medium]
Should the same VFS clamping in smb2_open() also apply to directories rather
than skipping them with !S_ISDIR(d_inode(path.dentry)->i_mode)?

Because directories still run the later inode_permission() checks in
smb2_open(), an unclamped FILE_DELETE_LE from a matching group ACE on a
readable subdirectory inside a non-writable parent fails the open with
-EACCES on parent_inode.

This is a regression for directories that previously opened via an Everyone
read ACE when group ACEs were ignored for open_max.

[ ... ]

> @@ -1286,7 +1286,7 @@ int smb_check_perm_dacl(struct ksmbd_conn *conn, co=
nst struct path *path,
>  		    !(ace->flags & INHERIT_ONLY_ACE))
>  			or_ace =3D true;
>  		if (!compare_sids(&sid_everyone, ace->sid) ||
> -		    (authusers &&
> +		    (authenticated &&
>  		     !compare_sids(&sid_authusers, ace->sid)))
>  			others_ace =3D ace;
>  		if (!compare_sids(&sid_authusers, ace->sid))

[Severity: High]
Does the CONFIG_FS_POSIX_ACL fallback in smb_check_perm_dacl() break
non-strict MAXIMUM_ALLOWED requests that rely on group ACEs?

fs/smb/server/smbacl.c:smb_check_perm_dacl() {
    ...
	if (!IS_ERR_OR_NULL(posix_acls) && !found && !others_ace &&
	    !au_ace && !(strict && maximal && grp_ace && !obj_deny)) {
    ...
		mode_to_access_flags(pa_entry->e_perm,
				     0777,
				     &access_bits);
    ...
		goto check_access_bits;
	}
    ...
}

Commit "ksmbd: count group ACEs in DACL order for MAXIMUM_ALLOWED" now coun=
ts
group ACEs into access_bits and granted for non-strict MAXIMUM_ALLOWED, but
the guard above still checks strict &&, so smb2_open() and MxAc queries sti=
ll
enter the POSIX ACL fallback when grp_ace is true.

When the inode has a matching POSIX ACL_USER or ACL_GROUP entry (such as a
user-private group or nobody:nogroup where id =3D=3D uid), mode_to_access_f=
lags()
overwrites access_bits with POSIX-mapped flags lacking FILE_DELETE_CHILD or
broader group rights, so check_access_bits fails the open with -EACCES.

Conversely, if a group deny ACE denied all rights (granted =3D=3D 0),
check_access_bits returns 0 with *pdaccess =3D 0 instead of -EACCES.  Dropp=
ing
strict && from that guard aligns non-strict MAXIMUM_ALLOWED with strict
MAXIMUM_ALLOWED.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211075125.151-=
1-fleyah33x@gmail.com?part=3D2
