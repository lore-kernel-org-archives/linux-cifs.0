Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798729372;
	b=DV++tBjHJdfZDuNSJ3lnmI2JkpXBZUV0NWrl1t7qa/dN19Afw36BUjS4aIux44tbDWEo
	 /gpZKGp4ucbOqodyB5EvXZoHJkeWvgAXzRTL7g/qmWFq9i4Amwx6Mx9boo8GckbcA4ZoG
	 eFxKxlsDbFAx5MlEiU6fw8iZelOYNmAP3EkP5YbFsjaeaLRs1GkJPUdepwE/sNS3FXUlD
	 tSHiSyooWkbAbyILQYO/+v9Q9h3OM+OEM2UJYq/JyP8ODggFc8BkRaQsjFkFZHeJFw5SP
	 6szGUtJTU94SQow4lP0SkH4I00xlUv52nEp6esXi7lhvauBCuNTlSUNwU9diAw1Ktww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798729372;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ZUuyf8pjLKQRo0MIgykvtQtHMtPYj+DYw7fq+dMFYzY=;
	b=n11DUewCqMfGaJandEHgEUDD2DZYKh5FVw9Qmc4STr/gTkSazWUBpmmubhg34g9r7eRw
	 cPr1J/kXx5B7XwFqesMJoCGsOPyeO5YAg2xjfMfKbO4X0cwKcR3sbcHt+MdYzxbABYez9
	 STf0ZksQP7B3NjbXpR0iQybAe+rZ7vHtXBr8nuzrMxhKtC5VeLLfFw1ZsKxmuKIRuFyct
	 qCYERjhdGABLoWXBChdNDMn2iw4UPBlMhyH/f4LnibCIyewQeCZOK5H9zFYzuGtiVWYqH
	 v9BToztgqe6U5biTqFdTXJ7GboG1LjTBDi1s8Y60TwWNvF6hMHl/UgnA+wRbAzm22mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=berJuzAZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D7D8606A31F
	for <linux-cifs@vger.kernel.org>; Thu, 31 Dec 2026 15:02:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=berJuzAZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 552501F000DB;
	Thu, 31 Dec 2026 15:02:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798729372;
	bh=ZUuyf8pjLKQRo0MIgykvtQtHMtPYj+DYw7fq+dMFYzY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=berJuzAZsp9JomWYgfXrBzlqe4mKAXWvb+uzDvU+Py2gXccLkkjMflgtN1qvsvwVB
	 IfqRtIPtkTVOg+hu42yoxHPB1HFBcKdEyDSD2AcRgPlwBb5zusmuPo5wnpmslEay/A
	 /oCnI3q0/5K15tdcTk4tOMyTNcG2+lzTuDvNxZopHyArjsBNW4YyJ+pONs6YB2ANcm
	 O66mlpeKQyohxH2eKKAyjhnvCDklFtHXLnzIfC1PCgEs50cZH/RRtvsQHI1JlXseSg
	 zgwPdHsMJe3KV8lnwXiyPTwhcv1ZpmkfjGUDnN1CxX09zX735bKSe5oWBMUmU+MO2y
	 4GArVQtX/D+qQ==
Message-ID: <sashiko-outbox-294041@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/3] smb: client: require ownership to set security
 descriptor xattrs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Vladislav Lesnichenko" <lesnichenko.study@gmail.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261231144350.1122267-2-lesnichenko.study@gmail.com>
References: <20261231144350.1122267-1-lesnichenko.study@gmail.com>
 <20261231144350.1122267-2-lesnichenko.study@gmail.com>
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
Date: Thu, 31 Dec 2026 15:02:51 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] smb: client: stale inode uid/gid used in cifs_xattr_set()
  permission checks
- [High] smb: client: cifs_xattr_set() ownership check bypassed via
  symlinks/junctions
--

commit 4120d11d0a153754a5be49ff26a2602444230f8d
Author: Vladislav Lesnichenko <lesnichenko.study@gmail.com>

smb: client: require ownership to set security descriptor xattrs

This commit adds client-side permission checks to cifs_xattr_set() for
setting SMB security descriptor xattrs on mounts without noperm, and
clears the owner, group, and SACL fields when setting only the DACL.

> diff --git a/fs/smb/client/xattr.c b/fs/smb/client/xattr.c
> index a1048f2355d94..1e6900f310318 100644
> --- a/fs/smb/client/xattr.c
> +++ b/fs/smb/client/xattr.c
> @@ -167,14 +167,61 @@ static int cifs_xattr_set(const struct xattr_handle=
r *handler,
>  	case XATTR_CIFS_NTSD:
>  	case XATTR_CIFS_NTSD_FULL: {
>  		struct smb_ntsd *pacl;
> +		unsigned int sbflags =3D cifs_sb_flags(cifs_sb);
> =20
>  		if (!value)
>  			goto out;
> +		/*
> +		 * The VFS leaves the permission check for system.* to the
> +		 * filesystem, and without multiuser the server only sees the
> +		 * account of the mount.
> +		 */
> +		if (!(sbflags & CIFS_MOUNT_NO_PERM)) {
> +			/* The DACL can hold S_ISGID */
> +			bool sgid =3D (sbflags & CIFS_MOUNT_MODE_FROM_SID) ||
> +				    pTcon->posix_extensions;
> +			vfsgid_t vfsgid =3D i_gid_into_vfsgid(idmap, inode);
> +
> +			rc =3D -EPERM;
> +			if (handler->flags !=3D XATTR_CIFS_ACL) {
> +				/*
> +				 * These names can set the owner and group.
> +				 * Their SIDs aren't translated from the user
> +				 * namespace of the caller, and unlike chown()
> +				 * this doesn't clear setuid and setgid. The
> +				 * SACL name is included, as some servers
> +				 * apply all that is in the descriptor.
> +				 */
> +				if (!capable(CAP_CHOWN) ||
> +				    !capable(CAP_FOWNER) ||
> +				    !capable(CAP_FSETID))
> +					goto out;
> +			} else if (!inode_owner_or_capable(idmap, inode) ||
> +				   (sgid && !in_group_or_capable(idmap, inode,
> +								 vfsgid))) {
> +				goto out;
> +			}
> +		}

[Severity: High]
Can these checks evaluate stale inode->i_uid and inode->i_gid values when
called via fsetxattr()?

Path-based setxattr() triggers cifs_d_revalidate() during lookup, but
fsetxattr() goes through file_setxattr() -> do_setxattr() without
revalidating the dentry.  Changing ownership via system.smb3_ntsd_owner
only sets CIFS_I(inode)->time =3D 0 and leaves i_uid and i_gid stale.

A former owner holding an open file descriptor can keep passing
inode_owner_or_capable() and overwrite the file's DACL, granting
themselves access to another user's file or setting S_ISUID under
modefromsid or posix.

Calling cifs_revalidate_dentry_attr(dentry) before the permission check,
as cifs_attrib_get() does, would refresh the cached attributes.

[ ... ]

>  			if (pTcon->ses->server->ops->set_acl) {
>  				int aclflags =3D 0;

[Severity: High]
Does ops->set_acl() apply the DACL to the target of a symlink or NTFS
junction while cifs_xattr_set() only checked ownership of the link inode?

Unlike get_smb2_acl_by_path(), neither set_smb2_acl() nor set_cifs_acl()
passes OPEN_REPARSE_POINT in create_options.  An unprivileged user can
call setxattr() on an NTFS junction whose fake inode gets linux_uid and
S_AUTOMOUNT in cifs_create_junction_fattr(), or lsetxattr() on a symlink.

The client check passes on the symlink or junction inode, while the
server follows it and overwrites the DACL of another user's target file
or directory.

Passing OPEN_REPARSE_POINT in set_smb2_acl() and set_cifs_acl(), or
rejecting symlink and automount inodes in cifs_xattr_set(), would close
this bypass.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231144350.1122=
267-1-lesnichenko.study@gmail.com?part=3D1
