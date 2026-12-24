Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798078702;
	b=SZGfCj9oPmldFZlMvKk7kJ82iUlCSlj8WlQu26yXvwNVDfwfsg8tQm/3Fu9Satr0TLJV
	 043HHQWh+OXLCPbsLpROLwRv6JNRqrLOJBPuqW6enKkdasq5SM2awLN8gHEBZ2PSdZ8ZR
	 q07G0FBPhVw2FdzwIe7vS0uE4Iu1xD9dqzAAj1uXGui0nrp1YM5ArmCZYFSeOsxq3m60W
	 EsdKK1BArFy5IrYgLiso8Dokzbi20pC+Wcrp0W9EhL8ktP1vzmzyo1X4kBklYRwK9XErT
	 HcFoMKil/EaPPmOMhJwQ5vHx82H+tQ4x+EvKG4/3PgjEf2gEmZB+0/EXm60Rh6ZhDHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798078702;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=BvW7A00PhPFyfR/DDlF7wztJNIYaxNlbq3MaBIBykLQ=;
	b=bfP93DdeSmom2V6dsBTOrVRUTmojwhmGqIRvG8WEuxRtcwsFKBQDt7yBJM0WDBbLArPd
	 iCTzR7Ey8/4rmk6W3o7DiADplPbqUBCQZvXDEAou5w7iZs3yDDJtIZEWsixPhPFTYVTjt
	 EMRQ468goESZSXkdZZ+cttiALaaE2rZTC9QVpQifLbCU1QCEo5FuzcJC7JW+leQIKPmCV
	 CHlSasvJpZqbN66d17XD5NtLA2PulLLy58elKAt5eGaEeKGx0ddmQUIjyvZz2ZwAndTcx
	 oWj3m1khvlWoMm80CiXo5hi1I9pnuMfI4c9yJ0KuEy47JCBquzlMjZFJCuZqoVzq+Wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bw+W08w6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24679606A33D
	for <linux-cifs@vger.kernel.org>; Thu, 24 Dec 2026 02:18:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bw+W08w6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9A4481F00AC4;
	Thu, 24 Dec 2026 02:18:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798078701;
	bh=BvW7A00PhPFyfR/DDlF7wztJNIYaxNlbq3MaBIBykLQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bw+W08w6LHOsO9z5NS7JDZL8bAJIAXS9y+0jxpkkVRrArlneqvdq+A6lJTcSdux2e
	 Ijzl8UMJa4u2O/hDkM99/F/ZzkReRLN233vpI93yZCq0bBumJRZG6+zuasnAYSzOP5
	 Sg/3ciWgQqsRr/5DUEFxivsGXgfdf1uTXs0uyiUu18+mwdbGfXBxsWRGtGGCfWLAo3
	 t6eQV8LAUTa3cVuW288xiFI+SJHmkVRr5YabPNraTwxTZKV/fZyhZsZVIbCn6hayFG
	 iOCUZ4wJ7yCqXAZT4MreSili3FX062D6hoVTXaStHe7omhCmfQb/D3GRmlX7mlVDtU
	 taI/uHwr/XQ1A==
Message-ID: <sashiko-outbox-286751@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v13 1/1] ksmbd: strip NFS mode ACEs from non-POSIX SDs
 to block SUID injection
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hyeonwoo So" <sid753855@gmail.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261224020309.500-2-sid753855@gmail.com>
References: <20261221051409.1009-1-sid753855@gmail.com>
 <20261224020309.500-1-sid753855@gmail.com>
 <20261224020309.500-2-sid753855@gmail.com>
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
Date: Thu, 24 Dec 2026 02:18:21 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ksmbd: smb2_open() skips ACL inheritance when stripping
  empties create DACL
--

commit ba3afc9a13887e087e30cf3edd3e6f621eba07f1
Author: Hyeonwoo So <sid753855@gmail.com>

ksmbd: strip NFS mode ACEs from non-POSIX SDs to block SUID injection

This commit threads posix_ctxt from smb2_open() into set_info_sec() and
strips ACCESS_ALLOWED NFS mode ACEs during non-POSIX creates so they do
not set special mode bits or get persisted in security.NTACL.

> diff --git a/fs/smb/server/smbacl.c b/fs/smb/server/smbacl.c
> index 25a7e3c5e664e..033cc5157ca60 100644
> --- a/fs/smb/server/smbacl.c
> +++ b/fs/smb/server/smbacl.c

[ ... ]

> @@ -1520,7 +1556,13 @@ int set_info_sec(struct ksmbd_conn *conn, struct k=
smbd_tree_connect *tcon,
>  		newattrs.ia_mode =3D (inode->i_mode & ~0777) |
>  				   (fattr.cf_mode & 0777);
> =20
> -	ksmbd_vfs_remove_acl_xattrs(idmap, path);
> +	/*
> +	 * On CREATE, if stripping removed every ACE and the DACL is now
> +	 * absent, skip ACL removal so inherited POSIX ACLs are preserved.
> +	 * Owner and group changes still apply via notify_change() below.
> +	 */
> +	if (!(type_check && sd->dacl =3D=3D KSMBD_ACL_ABSENT))
> +		ksmbd_vfs_remove_acl_xattrs(idmap, path);
>  	rc =3D mnt_want_write(path->mnt);
>  	if (rc)
>  		goto out;

[Severity: Medium]
As reported by Namjae Jeon on v8 [1], does returning 0 here cause
smb2_open() to skip ACL inheritance when stripping empties the DACL?

When a non-POSIX create supplies an SMB2_CREATE_SD_BUFFER containing only
ACCESS_ALLOWED NFS mode ACEs, parse_dacl() strips them and marks sd->dacl
as KSMBD_ACL_ABSENT.  set_info_sec() then skips ksmbd_vfs_remove_acl_xattrs=
()
and ksmbd_vfs_set_sd_xattr(), but still returns 0.

Because smb2_open() only runs smb_inherit_dacl() and default
security.NTACL creation when smb2_create_sd_buffer() returns -ENOENT, the
new file misses parent Windows DACL inheritance and is left without a
security.NTACL xattr.

If stripping removed all ACEs and no owner or group SID was provided,
could set_info_sec() return -ENOENT so smb2_open() takes the usual
inheritance path?

[1] https://lore.kernel.org/r/CAKYAXd8FOJaw_c6RfYSto444Uj1VXUQ=3D46TFzM5-iH=
Qn3+iYqQ@mail.gmail.com

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224020309.500-=
1-sid753855@gmail.com?part=3D1
