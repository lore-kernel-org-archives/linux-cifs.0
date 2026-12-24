Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798081344;
	b=j7Y/PGh8kbZrI2lF5THy2jHnGHqxWPaY3ZfkQkIqkNJ6b8YrbBvTlYTR6FqZZ1zb2KNp
	 SfYgBuyETtp3HQLq+VplRSGmgNz1wH4ryE1pmszyA1eKkMfgm3GdgJdJig9vi7/89sZLX
	 L/niY9Mf4RIgpltoQKrSsK8LXf2PrKlN2CU+in4ESnE9gyI35VIsu13V2aTbTCHXdOQeA
	 cxfmzw1PGNEA82+Lo33siWbSZxiJ3ecOq5Ikil4MirIDe8adJ76MGQ1AaQ0gOpRjVF0M7
	 KA3Tf3Pi+CbBT3rmRSC2zaBCV/e5ZN1YM+N3OvLPxoGML/79o8taYXJHqGHYvY5AVOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798081344;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=JCv4TKSKnpSvb1g0Z0jXoAA7wno0QX4ElS+u6Uyg2F0=;
	b=iT9dlSeUBiCLSuPOrYlENwE/4gYfna5pebEkWVBf4h1PpxnY8G+JY7jpGsrQHvXWsoNr
	 5yeyLPtOrMBul1Ez0fuPs8BEvvMZKD/j/kMmzW7GaQWKGCIyGGWiv6F6cA1EXvNI3px9G
	 AGtkrYFpNppRJfsF3ycHOPhTLXNzI5guRlEqPsFYvwF/GXaXYLY4g05sCeoZS5QZmLMq+
	 /zBctqkKT93TnKrRJJHHkjQel4dUdHvIbdAjutPnaz59B7dj5ssQGk7zjC9KL7QieH+xp
	 r6TdcJ9UXlYJsJiTuxUROwmSwTZ2N1XGbq21nJ2iSKFmwY1h9kqe+fzPQ5deSsFEsbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bs+wmWeV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 636B8606A31A
	for <linux-cifs@vger.kernel.org>; Thu, 24 Dec 2026 03:02:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bs+wmWeV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E03721F000D9;
	Thu, 24 Dec 2026 03:02:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798081344;
	bh=JCv4TKSKnpSvb1g0Z0jXoAA7wno0QX4ElS+u6Uyg2F0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Bs+wmWeVtIFFp94U1luGcOxmiAF4oKO5CkVIogu8KyFThxPPbYjXlc+rHnqMftK3a
	 f5j/rQK5cmsSASJyLoXD5uKOu8opcMP36Cah/7abZdu6mBASri9FeB83J026iwedsl
	 yH+xNwSRhtfAhu8cLBnZ79GzDGA87iG6Yqff+PBXjqo+BfCYdsJFhzTb2xoC+ZOMWc
	 b8p/xP8WWYSumwG6jDPPqv/ca0x79WxTSadDIFnYDx6O4ky7wZL6bBSA+UUuknE39k
	 JNaGqL4hVtHAEo8mQcK8w1BEUv4hGXnJPQxb6JG/1NnQZVQuXxWXU45oKQVWq8GLKG
	 DPHuY6uHr+hhw==
Message-ID: <sashiko-outbox-286788@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v15 1/1] ksmbd: strip NFS mode ACEs from non-POSIX SDs
 to block SUID injection
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hyeonwoo So" <sid753855@gmail.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261224024457.515-2-sid753855@gmail.com>
References: <20261221051409.1009-1-sid753855@gmail.com>
 <20261224024457.515-1-sid753855@gmail.com>
 <20261224024457.515-2-sid753855@gmail.com>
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
Date: Thu, 24 Dec 2026 03:02:23 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] ksmbd: smb2_open() passes stale session UID/GID to
  smb_inherit_dacl()
- [Medium] ksmbd: absent-DACL CREATE strips S_ISGID and uses session
  UID/GID for DACL
- [Low] ksmbd: undisclosed absent-DACL CREATE behavior change and wrong
  comment
--

commit b50ee82c0797ae377c008ee3f4af917306de9466
Author: Hyeonwoo So <sid753855@gmail.com>

ksmbd: strip NFS mode ACEs from non-POSIX SDs to block SUID injection

This commit threads posix_ctxt from smb2_open() into set_info_sec() and
parse_dacl(), and strips ACCESS_ALLOWED NFS mode ACEs on non-POSIX creates.
When stripping removes all ACEs, it marks the DACL absent, skips removing
inherited POSIX ACLs, and returns -ENOENT so smb2_open() runs DACL
inheritance.

> diff --git a/fs/smb/server/smbacl.c b/fs/smb/server/smbacl.c
> index 25a7e3c5e664e..c92d0f379b5a0 100644
> --- a/fs/smb/server/smbacl.c
> +++ b/fs/smb/server/smbacl.c

[ ... ]

> @@ -1520,7 +1556,15 @@ int set_info_sec(struct ksmbd_conn *conn, struct k=
smbd_tree_connect *tcon,
>  		newattrs.ia_mode =3D (inode->i_mode & ~0777) |
>  				   (fattr.cf_mode & 0777);

[Severity: Medium]
Can setting ATTR_MODE unconditionally in newattrs.ia_valid strip an inherit=
ed
S_ISGID bit when type_check && sd->dacl =3D=3D KSMBD_ACL_ABSENT?

On a non-POSIX create in a foreign-group setgid parent directory,
__ksmbd_override_fsids() drops CAP_FSETID for non-root users, so
notify_change() -> setattr_copy() clears S_ISGID whenever ATTR_MODE is set.

In addition, when stripping removes all NFS mode ACEs after a client sets
owner or group, returning -ENOENT causes smb_inherit_dacl() to expand
CREATOR_OWNER/CREATOR_GROUP with sess->user->uid and sess->user->gid and to
encode parent_pntsd->owner and parent_pntsd->group into security.NTACL.

Leaving ATTR_MODE unset when type_check && sd->dacl =3D=3D KSMBD_ACL_ABSENT
would preserve S_ISGID.

> -	ksmbd_vfs_remove_acl_xattrs(idmap, path);
> +	/*
> +	 * On CREATE, if the DACL is absent (either originally or because
> +	 * stripping removed every NFS mode ACE), skip ACL removal so
> +	 * inherited POSIX ACLs are preserved.  Owner and group changes
> +	 * still apply via notify_change() below; -ENOENT is returned
> +	 * after that so smb2_open() runs DACL inheritance.
> +	 */
> +	if (!(type_check && sd->dacl =3D=3D KSMBD_ACL_ABSENT))
> +		ksmbd_vfs_remove_acl_xattrs(idmap, path);

[Severity: Low]
Is this comment accurate for an originally absent DACL?

When DACL_PRESENT is clear, parse_sec_desc() returns early before parsing
sd->owner and sd->group, so fattr.cf_uid and fattr.cf_gid stay invalid and
notify_change() does not apply owner or group changes.

Also, the commit message does not mention that skipping
ksmbd_vfs_remove_acl_xattrs() and returning -ENOENT to run DACL inheritance
now applies to CREATE SDs with an originally absent DACL on both POSIX and
non-POSIX opens.

[ ... ]

> @@ -1563,6 +1607,14 @@ int set_info_sec(struct ksmbd_conn *conn, struct k=
smbd_tree_connect *tcon,
>  			rc =3D 0;
>  	}
> =20
> +	/*
> +	 * Return -ENOENT so smb2_open() runs smb_inherit_dacl() and
> +	 * creates security.NTACL.  Owner and group applied by
> +	 * notify_change() above are preserved on the inode.
> +	 */
> +	if (type_check && sd->dacl =3D=3D KSMBD_ACL_ABSENT)
> +		rc =3D -ENOENT;

[Severity: Medium]
Does returning -ENOENT here cause smb2_open() to pass stale session IDs to
smb_inherit_dacl()?

When a non-POSIX create sets a new owner or group alongside a DACL of only
NFS mode ACEs, notify_change() updates the inode before returning -ENOENT.

smb2_open() still calls smb_inherit_dacl() with sess->user->uid and
sess->user->gid, so inherited CREATOR_OWNER and CREATOR_GROUP ACEs are
granted to the wrong principal in security.NTACL.

Passing the inode's updated UID and GID to smb_inherit_dacl() would keep the
inherited DACL consistent with the inode ownership.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224024457.515-=
1-sid753855@gmail.com?part=3D1
