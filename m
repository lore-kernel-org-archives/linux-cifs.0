Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798079911;
	b=vv1eyiR+XV4eLpzz4S1BI34HN6MYWPibS0SVai304dkHg99KPNsF1T+eAfsTWjhyShVJ
	 VbLg85VxMH363KLfQBEsXbm6vzHp7XiwIMt7PeX1EZlbOBYXYnLeya2XBrTNZjrnd9J6z
	 hf/Yo2oM+ZolSmm+qxpuv/PQPuU3x+E+z9+NFOJUlPFWcQLV0EonoGuVhUljz7n35ZmrM
	 OusrtCZtBze5pAOitJpBONXAUi6cGy0+28i+BF/+SIAwIeT9uTh2n0gVMcimr20t9Fmei
	 9RVGfIP39dhlzrVfvbftu31yQc5x+zr0aPx38a5t6cHAUqib+/SSQMc7E/u8rP4Y1iQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798079911;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=4jTZaEWyfvr0XHRigcX7W+2FTepZzBMmgLXWYzzXkSg=;
	b=Z2RPEFY9jJ3m+7qu3JKOyZbFenk45v92WdN9tLZ0PShZG+tIDyPkmYCh72oOb4mF8uBd
	 pLg8zmw3mXnvGho8Bw10qjphARogBbn7Z2+6ShPpPOs/WvtP5FDxFyUvd7ghz09LmbILL
	 Hm6AP4tIoTR2pv9OhC+zG7scRCd7sQ/m1uyqBSe/VGfJuxY4hys1h/yL7kZlM2NlPLXLV
	 R00HCAXgc7CklUExTc8M2H60ZvwwQmicpY3G1olxIV0FwsNCL1pcC/CnFqHb4mCNnNIcK
	 nTptddxSVWECuNdxN5q6bPukBLvcSkjo0gcg0a339O6A7kAxreDc1Rt6kU2O3JXBZLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c5ybte5p;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A34D606A31A
	for <linux-cifs@vger.kernel.org>; Thu, 24 Dec 2026 02:38:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c5ybte5p
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 01C571F000D9;
	Thu, 24 Dec 2026 02:38:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798079911;
	bh=4jTZaEWyfvr0XHRigcX7W+2FTepZzBMmgLXWYzzXkSg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=c5ybte5pvmgAgOk02bj+47oVerjBAYtXcwSPzz4kEVj+Oi6ELWrio65PU9fPIIViN
	 p85+JRDA8I6vW/8xZ+8388WZ00uFIXM05Auk+E06G0lyNIeNh62e/VbY5EN6CP0eLC
	 QcOsDCXblCluJKiB9/uGi5rVMoHtB3R5e0/GCjKHXVuFB/m/XbbUqKSyjozT4+chyv
	 ZH3r0WZmVTnsYHWZwZ2Pr4PAAvsZC4PTPhjLwLiDw+gMLUihdF/kFCzW9tCZ4p/hGZ
	 hyH2ZmHwVu0AD0eIlHljfoAljQneV89FkRAj8LVmQWlKUFaxztjb1d6RsRLUX99bx6
	 h4DAXTqx7e7Yw==
Message-ID: <sashiko-outbox-286775@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v14 1/1] ksmbd: strip NFS mode ACEs from non-POSIX SDs
 to block SUID injection
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hyeonwoo So" <sid753855@gmail.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261224022113.517-2-sid753855@gmail.com>
References: <20261221051409.1009-1-sid753855@gmail.com>
 <20261224022113.517-1-sid753855@gmail.com>
 <20261224022113.517-2-sid753855@gmail.com>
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
Date: Thu, 24 Dec 2026 02:38:30 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ksmbd: set_info_sec() skips inheritance when owner/group
  paired with NFS DACL
- [Low] ksmbd: undisclosed behavior change for CREATE SDs with
  originally absent DACL
--

commit 5fde06e78984e7da1e076fca46566f370312729d
Author: Hyeonwoo So <sid753855@gmail.com>

ksmbd: strip NFS mode ACEs from non-POSIX SDs to block SUID injection

This commit passes the actual posix_ctxt from smb2_open() into
set_info_sec() and strips ACCESS_ALLOWED sid_unix_NFS_mode ACEs from the
security descriptor on non-POSIX creates so SUID/SGID/sticky bits are not
applied or persisted in security.NTACL.

> diff --git a/fs/smb/server/smbacl.c b/fs/smb/server/smbacl.c
> index 25a7e3c5e664e..30e98324bdb40 100644
> --- a/fs/smb/server/smbacl.c
> +++ b/fs/smb/server/smbacl.c

[ ... ]

> @@ -1520,7 +1556,23 @@ int set_info_sec(struct ksmbd_conn *conn, struct k=
smbd_tree_connect *tcon,
>  		newattrs.ia_mode =3D (inode->i_mode & ~0777) |
>  				   (fattr.cf_mode & 0777);
> =20
> -	ksmbd_vfs_remove_acl_xattrs(idmap, path);
> +	/*
> +	 * On CREATE, if stripping removed every ACE and the DACL is now
> +	 * absent:
> +	 *  - If neither owner nor group was supplied, return -ENOENT so
> +	 *    smb2_open() takes the normal inheritance path.
> +	 *  - Otherwise skip ACL removal so inherited POSIX ACLs are
> +	 *    preserved; owner/group still apply via notify_change().
> +	 */
> +	if (type_check && sd->dacl =3D=3D KSMBD_ACL_ABSENT) {

[Severity: Low]
Does this branch also change behavior for CREATE security descriptors
whose DACL was originally absent, not just ones stripped of NFS mode ACEs?

When DACL_PRESENT is clear, parse_sec_desc() returns early with sd->dacl
set to KSMBD_ACL_ABSENT and INVALID_UID/INVALID_GID on both POSIX and
non-POSIX creates.

Previously set_info_sec() removed POSIX ACL xattrs and returned 0,
whereas now it skips removal and returns -ENOENT so smb2_open() runs
inheritance and stores security.NTACL.  If this behavior change is
intended, should the comment and commit message describe it?

> +		if (uid_eq(fattr.cf_uid, INVALID_UID) &&
> +		    gid_eq(fattr.cf_gid, INVALID_GID)) {
> +			rc =3D -ENOENT;
> +			goto out;
> +		}
> +	} else {
> +		ksmbd_vfs_remove_acl_xattrs(idmap, path);
> +	}

[Severity: Medium]
As reported by Namjae Jeon on v8 [1], does returning 0 here when an owner
or group SID is supplied alongside an NFS-mode-only DACL cause smb2_open()
to skip parent DACL inheritance?

When stripping removes all ACEs, sd->dacl becomes KSMBD_ACL_ABSENT so
store_sd is false.  If the client also passed a valid owner or group SID,
set_info_sec() applies it via notify_change(), skips storing
security.NTACL, and returns 0.

Because smb2_open() only runs smb_inherit_dacl(),
ksmbd_vfs_set_init_posix_acl(), and default security.NTACL creation when
smb2_create_sd_buffer() returns -ENOENT, the new file bypasses
inheritable parent Windows DACLs and is left without security.NTACL.

Returning -ENOENT after notify_change() succeeds when type_check &&
sd->dacl =3D=3D KSMBD_ACL_ABSENT (while preserving the applied owner/group
through the inheritance path) would let smb2_open() complete inheritance.

[1] https://lore.kernel.org/r/CAKYAXd8FOJaw_c6RfYSto444Uj1VXUQ=3D46TFzM5-iH=
Qn3+iYqQ@mail.gmail.com

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224022113.517-=
1-sid753855@gmail.com?part=3D1
