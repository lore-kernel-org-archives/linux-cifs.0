Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798481499;
	b=yAC1hRvzDr2n6PV/55Uyvzs4S1OtkWoJ9vTux+r5OgZ+YUHFdSVVRjl84YSXDwf6pjAb
	 Uwk5TycOtY7y5D7uj4DQ+uHg+C0qzqDek2spDupFy9kZrcZnekI3mootAU3fS9rmW/Jqm
	 7mKi1/2Of22/o3/pWeIqcFA8X4a1g87/1ccJUlXO3dbzHrlzf/Lek9VMKkR1rMASXDn8O
	 OictFwe+bS0k+M5EwAvu9lp26zW14ab/R3thilduk0AGBwUkOw29PeRFXWfkNUBQjhaXe
	 tWfel7A5l5sLtSQkr10NGsk/u7MHMvaah543RqrzKfI1UFr6ABzHAWjoc4LMwA05oNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798481499;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=BC30LEwWii/iG2oa7CrsdHWTsNbfI8KM8dSHS+I6IUg=;
	b=WnztirFBO1C7h114/ShaLvj4EsDEzAFOS0rXjQeXBoohM4DwpMxDP/1MYbyuMRNliQad
	 6NSYboErxOCoXt4rNnIp5JqT2hmknXjiB5P1VumIjBVrDatA/HCjg8/cAoW09gDPZe3Ke
	 LAtprnSy76FtTy2LymjpE5ZTZX8RxSrIaKpG4B/4kte9FmI5Ke/JI2Bb834h7i88iuMda
	 yn82+z5/Putj5cpna9xoKshSKh18S16zC9FOlE1P3LpD1v3UsRtACY2zbb2J4NyzSwcJu
	 AdFsXYRPeEwp8SKLSe3G7TIVN1uKgtgoiVkCxu2dMJR2yOb1IplbgZnKOD1OAQWMWAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DZLaPQUu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A311606A31F
	for <linux-cifs@vger.kernel.org>; Mon, 28 Dec 2026 18:11:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DZLaPQUu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 64B6A1F000D9;
	Mon, 28 Dec 2026 18:11:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798481499;
	bh=BC30LEwWii/iG2oa7CrsdHWTsNbfI8KM8dSHS+I6IUg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DZLaPQUuRCcEGF8eQLgmT07FofFejF/wNFeH7jPkPKTN7xTAhcBgUyTWO5AmjYW3F
	 ZyezwPjZAyLK6g8cY5fFrU5Jsq6upY9qzeQF6tY2vBlEVvCk+GWE4T4i4L0z3mcavq
	 HPy7p7oRbthjCvtpJLQwSmUllr3jOai6LT2VFsH8ipNX+QDYYKvIbSKJcPIQvD9Dcc
	 atZM7iXj6rYik7Aajkv39PJfsTzokml5FU8dw8awq8GSJMoLr/Wc0hcGTlxs5tvoZ9
	 E96Rx1sgeCfenoc6CWw3kh+uFmDkLGlVfegG30a+AIUmAkGEgvjImeHUj86vUN8H78
	 pHwcgAnSTKMyg==
Message-ID: <sashiko-outbox-290706@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/3] smb: client: require ownership to set security
 descriptor xattrs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Vladislav Lesnichenko" <lesnichenko.study@gmail.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261228175908.462730-2-lesnichenko.study@gmail.com>
References: <20261228175908.462730-1-lesnichenko.study@gmail.com>
 <20261228175908.462730-2-lesnichenko.study@gmail.com>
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
Date: Mon, 28 Dec 2026 18:11:39 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Critical] smb: client: userns bypass of CAP_CHOWN check in
  cifs_xattr_set()
- [Medium] smb: client: cifs_xattr_set() over-restricts
  XATTR_CIFS_NTSD_OWNER
--

commit 03775eeb88dba3bd9f405f1322f06b703727d175
Author: Vladislav Lesnichenko <lesnichenko.study@gmail.com>

smb: client: require ownership to set security descriptor xattrs

This commit adds permission checks to cifs_xattr_set() for the security
descriptor xattrs when noperm is not set, requiring file ownership or
CAP_FOWNER, and CAP_CHOWN when owner and group are included.

> diff --git a/fs/smb/client/xattr.c b/fs/smb/client/xattr.c
> index a1048f2355d94..899a44dbf6fba 100644
> --- a/fs/smb/client/xattr.c
> +++ b/fs/smb/client/xattr.c
> @@ -170,6 +170,21 @@ static int cifs_xattr_set(const struct xattr_handler=
 *handler,
> =20
>  		if (!value)
>  			goto out;
> +		/*
> +		 * The VFS leaves the permission check for system.* to the
> +		 * filesystem, and without multiuser the server only sees the
> +		 * account of the mount. Require what chmod() requires, and
> +		 * CAP_CHOWN if the owner and group are set as well.
> +		 */
> +		if (!(cifs_sb_flags(cifs_sb) & CIFS_MOUNT_NO_PERM)) {
> +			rc =3D -EPERM;
> +			if (!inode_owner_or_capable(idmap, inode))
> +				goto out;

[Severity: Medium]
Should inode_owner_or_capable() be skipped for XATTR_CIFS_NTSD_OWNER?

XATTR_CIFS_NTSD_OWNER (system.smb3_ntsd_owner) only sets CIFS_ACL_OWNER
and CIFS_ACL_GROUP without modifying the DACL or SACL.  Requiring
ownership or CAP_FOWNER here rejects a non-owner holding CAP_CHOWN
without CAP_FOWNER with -EPERM, unlike chown_ok() for chown().

> +			if (handler->flags !=3D XATTR_CIFS_ACL &&
> +			    handler->flags !=3D XATTR_CIFS_NTSD_SACL &&
> +			    !capable_wrt_inode_uidgid(idmap, inode, CAP_CHOWN))
> +				goto out;

[Severity: Critical]
Can an unprivileged user bypass this CAP_CHOWN check from a child user
namespace?

capable_wrt_inode_uidgid() only checks CAP_CHOWN in current_user_ns()
and that the inode's current uid/gid are mapped there.  Unlike chown(),
cifs_xattr_set() forwards the raw smb_ntsd blob straight to set_acl(),
and sid_to_id() maps the new Owner/Group SIDs directly into init_user_ns.

An unprivileged owner of a file can use unshare(CLONE_NEWUSER) mapping
their own uid/gid, pass this check, and write a UID 0 Owner SID.  Under
modefromsid without nosuid, pairing that with a sid_unix_NFS_mode ACE
for S_ISUID makes the file setuid-root on revalidation.

Checking ns_capable(sb->s_user_ns, CAP_CHOWN) or capable(CAP_CHOWN)
instead would prevent this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228175908.4627=
30-1-lesnichenko.study@gmail.com?part=3D1
