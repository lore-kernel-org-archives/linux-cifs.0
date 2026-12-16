Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797397547;
	b=gOGxtJig9W/Zcf/vKsHnkp/VF0I3NXKqESHkOWNxikNkMJMsjxsY3/g0xwPkAvQVD0Is
	 4B1PTKMMFMBmDJgcvv/4bp28t1l8qGKb9hWMvaCpq/orRW1WIMMiat2NTkdMyqjoKOMv+
	 yt4aBM/+GTxH13+cMhhDMoHQ10d/ldL4qf3UTbrMCJHGhFlvx/tUj6w/nvuC2byjNo3sW
	 7VKB0ernJRrJMY6PYU97A3LeRcKD7IyaNbAp7xWfuzB0Rvw+9h6GNnel62WkBkJ42v4MM
	 ZSE/NyeyyxWRPvuu/PZmM+vMXXzK/iEMFlkVHSnHfOVQ0UQw9M75L2/sOHDc5PSFhyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797397547;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=wrVrURs1gt0yDeCbq7cI3CHxq65WY9mDAFerlGZa4DA=;
	b=bivqbNGHq0bmQA/v+/kyhKnP5uNPYVGYlwVU5sAawXcjBft5jE9whQC8h9H6phwILDB/
	 Pj8XLiaoW6heDGJ9lCvJmiRUAn7fuJ+/r6Kn3/5GJbFzwCLvUL6vCprcFLuI3Tfoedqf7
	 0yS08JsEFLtzUA44l+bWXTpe2IS1Nhu0sZfa/Pdu8GD6D2DOXQItN0Fg752fpO0AheCId
	 dy4JXwZZIySCk2fDmE/IaZ9wmLp2PwaGHrjgQiGL6oq2WFJ6XCWD9rzTSH7v7TUWdT632
	 GhUAQsi3S6O1b7R/kNTHIAxPzoRG3e5KCQvGL67Zf1XHqWRol86OX7vd2SHlzIKy30Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EYasiK5c;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20092606A31D
	for <linux-cifs@vger.kernel.org>; Wed, 16 Dec 2026 05:05:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EYasiK5c
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 954E21F00936;
	Wed, 16 Dec 2026 05:05:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797397546;
	bh=wrVrURs1gt0yDeCbq7cI3CHxq65WY9mDAFerlGZa4DA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=EYasiK5c/TaGxB26YscdWY1ykAnH/a4MhCax4/CwgQgIEqvC1SWcIzoYfxg+C1jvF
	 w/0o1lRbZVDv9gOgqthFntB7iMXRBIQR+W1v8VHfAPD5MclWJ7ZVFwTx0t1NXxm4Vh
	 ZLE7ypBUgv1rfJvDZmfnai63/81AaBQUSFGVrd1eenWBaJTJTkAw3ZefHC/GO+9Pht
	 tiygx93HEj10NL+caW6QQKpmla7UlzzdaQhoaA2v787t3YqE0lAsgMIFaITvMkfMzV
	 Fp6qBOH4KsG+zcTLBssdM5DPLUkTtaca2ol/SyyuRn5VwGOTdS3vlpf1wEV7rPo6oH
	 Lf78ddMtBCgwQ==
Message-ID: <sashiko-outbox-272132@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH RESEND 27/29] smb: client: parse namespace-qualified
 EAs
Reply-To: sashiko-reviews@lists.linux.dev
To: ChenXiaoSong <chen.xiaosong@linux.dev>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261216044032.lgILZCk-d3QXIIKLQRVWZAnTal2axuYDaoJt4Od1dK0@z>
References: <cover.1797337087.git.tanze@kylinos.cn>
 <20261216044032.lgILZCk-d3QXIIKLQRVWZAnTal2axuYDaoJt4Od1dK0@z>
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
Date: Wed, 16 Dec 2026 05:05:46 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] smb: client: missing permission checks for system.* xattrs
- [Low] smb: client: unmarked read of posix_ext_version in
  smb2_query_eas()
--

commit 29676b5552d0df556b75aeff10c64fb36a455837
Author: Ze Tan <tanze@kylinos.cn>

smb: client: parse namespace-qualified EAs

This commit updates SMB2 EA response parsing on POSIX v2 mounts to
preserve namespace-qualified EA names, validate them with
cifs_valid_posix_ea_name(), and filter trusted.* names from listxattr
results for unprivileged callers.

> diff --git a/fs/smb/client/smb2ops.c b/fs/smb/client/smb2ops.c
> index bb6dbda8396e9..3a4bb971c9fa9 100644
> --- a/fs/smb/client/smb2ops.c
> +++ b/fs/smb/client/smb2ops.c

[ ... ]

> @@ -1221,7 +1236,10 @@ smb2_query_eas(const unsigned int xid, struct cifs=
_tcon *tcon,
>  	info =3D (struct smb2_file_full_ea_info *)(
>  			le16_to_cpu(rsp->OutputBufferOffset) + (char *)rsp);
>  	rc =3D move_smb2_ea_to_cifs(ea_data, buf_size, info,
> -			le32_to_cpu(rsp->OutputBufferLength), ea_name);
> +			le32_to_cpu(rsp->OutputBufferLength), ea_name,
> +			tcon->posix_extensions &&
> +			tcon->ses->server->posix_ext_version >=3D
> +				SMB2_POSIX_VERSION_2);

[Severity: Low]
Should this read tcon->ses->server->posix_ext_version with READ_ONCE()?

SMB2_negotiate() writes WRITE_ONCE(server->posix_ext_version,
posix_version) on every successful reconnect without a lock shared with
smb2_query_eas(), so a concurrent reconnect causes a KCSAN data race
here.  Other lockless readers such as assemble_neg_contexts() pair with
that store using READ_ONCE().

[ ... ]

> diff --git a/fs/smb/client/xattr.c b/fs/smb/client/xattr.c
> index daacc90ce5b0b..dd2289169b823 100644
> --- a/fs/smb/client/xattr.c
> +++ b/fs/smb/client/xattr.c
> @@ -40,7 +40,7 @@ enum { XATTR_USER, XATTR_CIFS_ACL, XATTR_ACL_ACCESS, XA=
TTR_ACL_DEFAULT,
>  	XATTR_CIFS_NTSD_SACL, XATTR_CIFS_NTSD_OWNER,
>  	XATTR_CIFS_NTSD, XATTR_CIFS_NTSD_FULL, XATTR_OS2, XATTR_POSIX };
> =20
> -static bool cifs_valid_posix_ea_name(const char *name, size_t name_len)
> +bool cifs_valid_posix_ea_name(const char *name, size_t name_len)
>  {
>  	const char *separator;
>  	size_t offset =3D 0;

[Severity: High]
Can an unprivileged local user read or modify arbitrary system.* xattrs
on files they do not own?

cifs_valid_posix_ea_name() accepts arbitrary system.* names, and the
catch-all cifs_posix_xattr_handler (added in commit "smb: client: send
namespace-qualified EAs") forwards them in cifs_xattr_get() and
cifs_xattr_set() without any permission or capability check.

In the VFS, xattr_permission() returns 0 immediately for system.* and
leaves authorization to the filesystem handler, while
cap_inode_setxattr() and cap_inode_removexattr() only require
CAP_SYS_ADMIN for security.*.

On a POSIX v2 mount using privileged SMB credentials, an unprivileged
user can therefore get, set, or remove non-POSIX-ACL system.*
attributes (such as system.nfs4_acl or system.ntfs_security) on
root-owned files and update their ctime.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216044006.VPVQ=
LxpsST65r7VJlvhaIw2EBxgopvfRtiy2MboG_CI@z?part=3D27
