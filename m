Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796831312;
	b=DMVS5eHYP7YecCTQbtyHOqDt/c+hdptbyQ7umZq7FjX7zlvHXW72niHXKci/H0PztmyP
	 z09yvzlUaT8LkX0syU3rV0TeBuDbfOT+myOXCoOWyeOS2vtJJ0a8JJZUWtlx41NHsTnHZ
	 15meaSohCZYN7p+DJIvJFLkdb+NUehWnu4pbU5pTcrpnVIWjJbk84hig0uBzBMvErr/oX
	 IpYue0tZZN7FTWIi3aBypu7hTpSu3jGTU+0YZ0LhxUgAXXfRh+lPFVI+RfZb04BAGyO3/
	 2dgzlzaDCnyLFom+5NYRtInaOTkFB9XiMEr53+Ya7tPBpGnTrbgtF2GG8i+EKJ1g16g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796831312;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=KuCxozPKDzWNRZac6nG8oxMbDWOvaRwr2JtLgkjR25o=;
	b=DT9gOaVpzrEuw+DI7pnFVgULtwDc/z6MeXU+SG6raNCvg6GXOHo81CkClPMEbQfLJ1tP
	 jWxpJVGjiTSw/EHjZfdtTgm7Icpav0WyOHhqLEQqf1yvYyHc6N+i+THjQGRfwjqalec2o
	 shN2VtGN6l49sKe64OFVbLbXA1wfjFkkChUzhq3S9iJ1Q1eGkQFadMrf2Fmulb47VulxW
	 TtRxm9kM7zpaTVVfF9znxmY+WJtBUqvM41UGzHrbT6JThs2PsMai4nphZfa8olKai0I2Z
	 j6t37a2OhHxbCcziIazklM6A0G3HTToMvOR/VHAzpA9tHpShzvG96SCy6cTbImAl0Hw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g6+CTpRE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2C8B606A32D;
	Wed,  9 Dec 2026 15:48:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g6+CTpRE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3755D1F00A04;
	Wed,  9 Dec 2026 15:48:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796831311;
	bh=KuCxozPKDzWNRZac6nG8oxMbDWOvaRwr2JtLgkjR25o=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=g6+CTpREDuIyXosbjMLjYNEdWraxOItCjVsXSR97HNDxXyL0QeoysISZD4U921gbf
	 7hkTerqE1w7IS/FjVyUBaiW4uF0pJArsr0O85tR7Ei6QbE+TEuZBQZPFzgCg2uBxfK
	 A7eeWXgta0KgDiKHNQKuSh77vnPZgpy5SZCQ4sBEZ8ObQrAI98lpPW+a0bDOj1cgzH
	 kw5j8Jr9ny2XZXNCyhP4GiHR7jU2a0bZiPtFjDVnCWjRVckaQAyVsN0hfGRwikhtLU
	 mS1HZznu18v7oSdnHTYd0Kk6J4ikfltW9lpejsJ08D5sjH2Ekj3TNizhxiQeo0lCNy
	 Ors5t1JsTj2mg==
Message-ID: <sashiko-outbox-259095@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 12/12] docs: add fileattr API documentation
Reply-To: sashiko-reviews@lists.linux.dev
To: koraynilay <koray.fra@gmail.com>
Cc: ntfs@lists.linux.dev, linux-cifs@vger.kernel.org, dsterba@suse.cz, "Chuck
 Lever" <cel@kernel.org>, "Jeff Layton" <jlayton@kernel.org>, "Anna
 Schumaker" <anna@kernel.org>
In-Reply-To: <20261209143951.211723-13-koray.fra@gmail.com>
References: <20261209143951.211723-1-koray.fra@gmail.com>
 <20261209143951.211723-13-koray.fra@gmail.com>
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
Date: Wed, 09 Dec 2026 15:48:30 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] docs: broken manpage role links for 2const and 2type in
  fileattr.rst
- [Low] docs: inaccurate CAP_FOWNER user namespace check in fileattr.rst
--

commit 332d060cfa6aef773dde2531839a0dbf618abf08
Author: koraynilay <koray.fra@gmail.com>

docs: add fileattr API documentation

This commit adds documentation for the fileattr API in
Documentation/filesystems/fileattr.rst, hooks it into the filesystems
index, and updates the fileattr_get/fileattr_set entries in vfs.rst.

> diff --git a/Documentation/filesystems/fileattr.rst b/Documentation/files=
ystems/fileattr.rst
> new file mode 100644
> index 0000000000000..d934a8167b8f6
> --- /dev/null
> +++ b/Documentation/filesystems/fileattr.rst
> @@ -0,0 +1,496 @@

[ ... ]

> +The fileattr API provides a modern way to query and modify file attribut=
es and
> +it should be used instead of the older ``FS_IOC_[GS]ETFLAGS``
> +(:manpage:`fs_ioc_getflags(2const)` / :manpage:`fs_ioc_setflags(2const)`=
) and
> +``FS_IOC_FS[GS]ETXATTR`` (:manpage:`ioctl_xfs_fsgetxattr(2)` /
> +:manpage:`ioctl_xfs_fssetxattr(2)`) ioctls.
> +
> +The "file attributes" that this document refers to are an overlap of the=
 ones
> +reported by :manpage:`statx(2)` in its ``stx_attributes`` field (e.g. im=
mutable
> +or append-only). Not to be confused with "Extended attributes", which are
> +the ones managed by :manpage:`getxattr(2)` and :manpage:`setxattr(2)`.
> +
> +.. note::
> +    For usage by userspace, see :manpage:`file_getattr(2)`,
> +    :manpage:`file_setattr(2)` and :manpage:`file_attr(2type)`.

[Severity: Low]
Will the :manpage: links for fs_ioc_getflags(2const),
fs_ioc_setflags(2const), and file_attr(2type) render as broken links?

Documentation/conf.py sets manpages_url to
https://man7.org/linux/man-pages/man{section}/{page}.{section}.html, so
Sphinx expands 2const and 2type into man2const/ and man2type/ paths.

On man7.org those pages live under man2/, and the ioctl constant pages
use uppercase filenames (FS_IOC_GETFLAGS.2const.html and
FS_IOC_SETFLAGS.2const.html), so these links return 404.

[ ... ]

> +Permissions
> +-----------
> +
> +- Inode ownership or ``CAP_FOWNER`` in the owning user namespace is requ=
ired.

[Severity: Low]
Is CAP_FOWNER actually checked in the owning user namespace?

vfs_fileattr_set() calls inode_owner_or_capable(), which checks
CAP_FOWNER in current_user_ns() as long as the idmap-translated inode
UID is mapped there, rather than requiring CAP_FOWNER in the owning user
namespace (sb->s_user_ns).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209143951.2117=
23-1-koray.fra@gmail.com?part=3D12
