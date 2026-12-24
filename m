Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798082671;
	b=1siAE4elpBV+YQyTcfrvidyKaWxwDdJWCJULz1rC/FTueUwSxlpqyu+emSYgkCXsLWuk
	 +DHLAhFLBQp5MpnYoQHwXWPCKNHbWnKLGNdhFGgKGpelGAU5ZgJYcP5vfAoeLnoHGGJCk
	 LJ7zNTb5xFNllF7IRJgHP4Jx/5CzFEk8BusvTvKiRQmeViwIAkag0+6IIauXRkyx+T5Kn
	 f0g2Dtr3gcSv4lRxJXQL4XUnsC/Uj4tSO3U1X/KJj8dblZrfqC53t9I0ArPs08zCExjad
	 DYjnuSA/LDKrXfxF3wBXrHhnZuuhfOJf0GXnl152EX7XQJ3ydIEarx7ktmLVkGOZX6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798082671;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=NGG0Q0tHbP3CBnNMcmtyLMPK3PfCBm/dmQiSyk41qow=;
	b=ppM9GpodeXKk4iUZ7RHlPHExt+d+ORR9r+jcdjyMg+vNzjwqEamsvHFsFou1OI99cXrt
	 nXlDWASRu7DCp3ZLEn60z3wRS1qcPQLjHa4O6Hhf5MKNAQEeLXqBkKXex+cyBM86dWv1s
	 BS25oLfDJa6tzKagjnukw1wXys8GetsJtUR5bxThBBeQPTvKQh1CQhQE1OHCbvyBDA6Mr
	 iAvcJFp39isz6lWBE6CfxzMXkgu1KJxH+NdJ4rSdBPwofUZ6IhUWfF89WjTJk7ANVmEzB
	 IY9gxt61zdP3IOcelilwzDKi0VKnYAkUf/bhEPRS+tMDhI2oZeaK0+IJI56UHLm9tfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oiF6X4Se;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AE65606A333
	for <linux-cifs@vger.kernel.org>; Thu, 24 Dec 2026 03:24:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oiF6X4Se
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D94731F000DA;
	Thu, 24 Dec 2026 03:24:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798082671;
	bh=NGG0Q0tHbP3CBnNMcmtyLMPK3PfCBm/dmQiSyk41qow=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=oiF6X4SeUS1FeDFKx8humTfRdIE9DbT5f1DIjxB4/u9SqKZ5swyj8wcV9CEG70snL
	 uyU+AoJ9jsFXQL4mVr8fsTCLYAvYnKWjCj/kFdEH1HBhsdF8PL+grHpKp0XOqdqJq5
	 FevhP6MAInG6AJIQHd9Qa1I4RFlUeCVg8ud+waPuHlLfnQASLi4f9lS/Q8Xz2KNe1O
	 cJC/XVuAcxOl0HaxJ3GrAR3JHrD2G89+NKtM2eSsH8rznqw1av0lBse+bWW5IwVtp9
	 WvP47zVzqG7LGCbKFXc8qZ3O6XAuRdcOuRYRVzG1bnGUOypIaYqI8KppFAwvDrd2Zh
	 jFR6UoG/SXdIg==
Message-ID: <sashiko-outbox-286797@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v16 1/1] ksmbd: strip NFS mode ACEs from non-POSIX SDs
 to block SUID injection
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hyeonwoo So" <sid753855@gmail.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261224030954.506-2-sid753855@gmail.com>
References: <20261221051409.1009-1-sid753855@gmail.com>
 <20261224030954.506-1-sid753855@gmail.com>
 <20261224030954.506-2-sid753855@gmail.com>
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
Date: Thu, 24 Dec 2026 03:24:30 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ksmbd: smb2_open() passes stale session UID/GID to
  smb_inherit_dacl()
- [Low] ksmbd: absent-DACL CREATE ignores owner/group and has
  undisclosed changes
--

commit 26d104ff6d97ebad61d635eaa9569ad7ca2b69e6
Author: Hyeonwoo So <sid753855@gmail.com>

ksmbd: strip NFS mode ACEs from non-POSIX SDs to block SUID injection

This commit threads posix_ctxt from smb2_open() into parse_dacl() so that
non-POSIX CREATE requests strip ACCESS_ALLOWED NFS mode ACEs instead of
applying their mode bits or storing them in security.NTACL.  When stripping
leaves the DACL empty, set_info_sec() skips mode changes and ACL removal
and returns -ENOENT so smb2_open() runs DACL inheritance.

> diff --git a/fs/smb/server/smbacl.c b/fs/smb/server/smbacl.c
> index 25a7e3c5e664e..e1b170141bc1e 100644
> --- a/fs/smb/server/smbacl.c
> +++ b/fs/smb/server/smbacl.c

[ ... ]

> @@ -1512,15 +1548,26 @@ int set_info_sec(struct ksmbd_conn *conn, struct =
ksmbd_tree_connect *tcon,
>  		newattrs.ia_valid |=3D ATTR_GID;
>  		newattrs.ia_gid =3D fattr.cf_gid;
>  	}
> -	newattrs.ia_valid |=3D ATTR_MODE;
> -	if (fattr.cf_posix_mode)
> -		newattrs.ia_mode =3D (inode->i_mode & ~07777) |
> -				   (fattr.cf_mode & 07777);
> -	else
> -		newattrs.ia_mode =3D (inode->i_mode & ~0777) |
> -				   (fattr.cf_mode & 0777);
> -
> -	ksmbd_vfs_remove_acl_xattrs(idmap, path);
> +	if (!(type_check && sd->dacl =3D=3D KSMBD_ACL_ABSENT)) {
> +		newattrs.ia_valid |=3D ATTR_MODE;
> +		if (fattr.cf_posix_mode)
> +			newattrs.ia_mode =3D (inode->i_mode & ~07777) |
> +					   (fattr.cf_mode & 07777);
> +		else
> +			newattrs.ia_mode =3D (inode->i_mode & ~0777) |
> +					   (fattr.cf_mode & 0777);
> +	}
> +
> +	/*
> +	 * On CREATE, if the DACL is absent (either originally or because
> +	 * stripping removed every NFS mode ACE), skip ACL removal and
> +	 * mode changes so inherited POSIX ACLs and S_ISGID are preserved.
> +	 * Any client-supplied owner or group still applies via
> +	 * notify_change() below; -ENOENT is returned after that so
> +	 * smb2_open() runs DACL inheritance.
> +	 */
> +	if (!(type_check && sd->dacl =3D=3D KSMBD_ACL_ABSENT))
> +		ksmbd_vfs_remove_acl_xattrs(idmap, path);

[Severity: Low]
Does client-supplied owner or group actually apply when the DACL was
originally absent?

parse_sec_desc() returns early when sd->dacl =3D=3D KSMBD_ACL_ABSENT, before
sid_to_id() maps sd->owner and sd->group into fattr->cf_uid and
fattr->cf_gid.  As a result, notify_change() only applies owner and group
when a present DACL was stripped to empty, not when DACL_PRESENT was
clear.

Also, guarding ATTR_MODE, ksmbd_vfs_remove_acl_xattrs(), and the -ENOENT
fallback on sd->dacl =3D=3D KSMBD_ACL_ABSENT changes CREATE behavior for
originally absent DACLs on both POSIX and non-POSIX opens, which is not
mentioned in the commit message.

[ ... ]

> @@ -1563,6 +1610,14 @@ int set_info_sec(struct ksmbd_conn *conn, struct k=
smbd_tree_connect *tcon,
>  			rc =3D 0;
>  	}
> =20
> +	/*
> +	 * Return -ENOENT so smb2_open() runs smb_inherit_dacl() and
> +	 * creates security.NTACL.  Any owner or group applied by
> +	 * notify_change() above is preserved on the inode.
> +	 */
> +	if (type_check && sd->dacl =3D=3D KSMBD_ACL_ABSENT)
> +		rc =3D -ENOENT;

[Severity: Medium]
Can returning -ENOENT here cause smb_inherit_dacl() to expand inherited
CREATOR_OWNER and CREATOR_GROUP ACEs for the wrong owner or group?

On a non-POSIX CREATE whose SD sets a different owner or group alongside
a DACL of only ACCESS_ALLOWED NFS mode ACEs, notify_change() updates the
inode before set_info_sec() returns -ENOENT.  smb2_open() then handles
-ENOENT by calling smb_inherit_dacl(conn, &path, sess->user->uid,
sess->user->gid), passing the session's UID and primary GID rather than
the inode's new UID and GID.

Inherited CREATOR_OWNER and CREATOR_GROUP ACEs stored in security.NTACL
are then granted to the session user or primary group instead of the
file's actual owner or group.  Passing the inode's mapped UID and GID to
smb_inherit_dacl() would keep the inherited DACL consistent with the
inode.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224030954.506-=
1-sid753855@gmail.com?part=3D1
