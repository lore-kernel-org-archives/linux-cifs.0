Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797397065;
	b=vPXGw6R2AHLJ8/x9PUoer98jvX4hW7BieFd9NXDWz+GVwFKVjuyEwq3QC8Tzqk0Vm/sm
	 e7BuHUEQTxTr4U2ogLCyfP5v6V15MLexR6u7xL2A4ZwZ7Vnty9BdSpxuFGzKRaN1erYNi
	 hrx/dreuM/7lFe5WQCygceHkeRa0aSlCyODtYKMxC/WKxhCkcYPalBCQS3qJgjx5OirPw
	 3Z25b8GiW2p81Us5upWJUcPcqPIjxPbn5tdod2LISXTa/j62KgjfVRpawLpt7Hfz8a4Qy
	 B8I3F/ce03zNr2ZlxXVN/F4GhXAOWoZaN0F+xHrNu3d/jP8xfiE3HwjubfPbl3QJ9yQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797397065;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=HX6bYaH8/6Eg5C+NWN8BOa8BCpxRlKtc9urNFSQdZUQ=;
	b=f9jFwP5zvunFXvlcEFOn+ak9pNn4NxCIL636oRPOfw6MuRMQV5kBBCdxYB7BQRvrABg4
	 4hO6hM6ZgjKX4wx6UmpUMTVAxogrZmcEISlgCB8HS7mhPQdz/MFg1weDTyMQY2YcSZlOA
	 Sds1rm86e5R+QnQCE6Raqfac5xNSeQwI5/m46v2RF2tsH+n8FIo+5gGqzpjA/PMWcTn8p
	 e2op127+goPo+Z78bl9TZhgHd7gQWXCL8GEkSwSLUxqS2Rq84UhDdHvKiBcMRlfB7Pueu
	 SRpuNMBOYEy353qy4T+UYh976i4kxgPGWMaS2c/OvBc/HeKsReXLTamJEajMuVCFnJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pxh2Abbx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56ED0606A31D
	for <linux-cifs@vger.kernel.org>; Wed, 16 Dec 2026 04:57:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pxh2Abbx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ED6151F01570;
	Wed, 16 Dec 2026 04:57:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797397065;
	bh=HX6bYaH8/6Eg5C+NWN8BOa8BCpxRlKtc9urNFSQdZUQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Pxh2Abbx3m2FvuM2lLGx6ehxWDlE45YRhacbog35kNQCkn42GkYax2gfsmnDVI0Wv
	 y9zF106bfSbsn+W+cxNXnEJ48R9ka+WG5mnylTAcbYaC78rBAUkGAzGkk9KKf1soiR
	 YElDdg8TjNsq4kdzSV/vJXZ3jHu0lOH9ysGy/LsvYLDpKBE+lLJEDNlcZtDxTzOG4l
	 A5vlH0Z4bytu/vDmvtZF6n4Y+9jC6h7r9z8YP1O5iLPnGFNqnEg+DmmNaAggtwWQ4H
	 bDL0Fuj94Y98VQ4/FJ/y7zZ+UlSt92pSz1vnvGOX2fsJllVub8iFxrtLcLuatP3D8J
	 tg29DCDgY518A==
Message-ID: <sashiko-outbox-272116@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH RESEND 17/29] ksmbd: advertise POSIX extension v2
Reply-To: sashiko-reviews@lists.linux.dev
To: ChenXiaoSong <chen.xiaosong@linux.dev>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261216044022.F8BcjlmDKEBWRlw-62Phqsf1xpH2cDdM0pZE9qc3kvE@z>
References: <cover.1797337087.git.tanze@kylinos.cn>
 <20261216044022.F8BcjlmDKEBWRlw-62Phqsf1xpH2cDdM0pZE9qc3kvE@z>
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
Date: Wed, 16 Dec 2026 04:57:44 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Critical] ksmbd: unprivileged remote SELinux and Smack xattr bypass
  via POSIX v2 EAs
- [Medium] ksmbd: smb2_open() maps -EPERM from smb2_set_ea() to
  STATUS_SHARING_VIOLATION
- [Medium] ksmbd: smb2_open() swallows -EOPNOTSUPP from smb2_set_ea() on
  POSIX v2 CREATE
- [Medium] ksmbd: inconsistent conn->posix_ext_version across
  multichannel and reconnect
--

commit 1fb249daa2d1d8e877f933848a20122c6e7dbac8
Author: Ze Tan <tanze@kylinos.cn>

ksmbd: advertise POSIX extension v2

This patch updates decode_posix_ctxt() to negotiate SMB2_POSIX_VERSION_2
when offered by the client and updates build_posix_ctxt() to return the
negotiated POSIX tag.

> diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
> index 8ba7359f06880..e9f2fe7efe136 100644
> --- a/fs/smb/server/smb2pdu.c
> +++ b/fs/smb/server/smb2pdu.c

[ ... ]

> @@ -1988,10 +1993,14 @@ static __le32 decode_posix_ctxt(struct ksmbd_conn=
 *conn,
>  	for (i =3D 0; i < len; i +=3D SMB2_POSIX_TAG_LEN) {
>  		const u8 *tag =3D (const u8 *)pctx + sizeof(*pctx) + i;
> =20
> -		if (!memcmp(tag, SMB2_POSIX_TAG_V1, SMB2_POSIX_TAG_LEN)) {
> -			conn->posix_ext_version =3D SMB2_POSIX_VERSION_1;
> +		if (!memcmp(tag, SMB2_POSIX_TAG_V2, SMB2_POSIX_TAG_LEN)) {
> +			conn->posix_ext_version =3D SMB2_POSIX_VERSION_2;
>  			break;
>  		}

[Severity: Critical]
Does enabling SMB2_POSIX_VERSION_2 allow an unprivileged remote SMB user
to bypass SELinux and Smack xattr restrictions?

With namespaced EAs reachable in smb2_set_ea(), security.selinux and
security.SMACK64* pass the private and ACL xattr filters.  For non-root
users, ksmbd_ea_override_creds() only clears cred->cap_effective, keeping
init_task's LSM security blob from __ksmbd_override_fsids() while running
on PF_KTHREAD workqueue threads.

Because security_inode_setxattr() and security_inode_removexattr() skip
the capability check whenever inode_xattr_skipcap returns 1,
CAP_EMPTY_SET is bypassed for both LSMs:

- Under SELinux, selinux_inode_setxattr() authorizes relabeling against
  current_sid() (init_task's kernel_t), allowing a remote user to relabel
  files they own to contexts permitted for kernel_t.

- Under Smack, smack_privileged(CAP_MAC_ADMIN) returns true for any
  PF_KTHREAD task, allowing a remote user on a writable share to set or
  remove security.SMACK64* xattrs such as security.SMACK64EXEC.

Should smb2_set_ea() reject security.* xattrs for unprivileged users, or
restrict namespaced EA writes to allowed namespaces?

[Severity: Medium]
Can smb2_open() report STATUS_SHARING_VIOLATION instead of
STATUS_ACCESS_DENIED when a non-root POSIX v2 client creates a file with
a privileged xattr namespace such as trusted.* in SMB2_CREATE_EA_BUFFER?

After smb2_creat() creates the file on disk, smb2_set_ea() drops
capabilities via ksmbd_ea_override_creds() and gets -EPERM from
xattr_permission().  Unlike smb2_set_stream_name_xattr(), which translates
-EPERM to -EACCES, smb2_open() propagates -EPERM to err_out where it is
mapped to STATUS_SHARING_VIOLATION, leaving the newly created file behind.

[Severity: Medium]
Why does smb2_open() turn -EOPNOTSUPP from smb2_set_ea() into 0 once
namespaced POSIX v2 EAs are enabled?

An unknown namespace such as foo.bar passes pre-create validation and
fails in xattr_resolve_name() with -EOPNOTSUPP, causing smb2_set_ea() to
break out of its EA loop immediately.

Swallowing -EOPNOTSUPP makes smb2_open() return STATUS_SUCCESS while
silently dropping the unsupported attribute and every subsequent valid EA
in SMB2_CREATE_EA_BUFFER, unlike smb2_set_info() which returns
STATUS_NOT_SUPPORTED.

[Severity: Medium]
Should SMB3 multichannel binding and durable handle reconnect require
conn->posix_ext_version to match across connections?

smb2_sess_setup() checks that bound channels match cipher_type, and
ksmbd_reopen_durable_fd() rebinds durable handles to a new connection, but
neither checks conn->posix_ext_version.

Because smb2_open(), smb2_get_ea(), and smb2_set_info_file() derive
namespaced EA mode from work->conn->posix_ext_version while tree connects
and files only store boolean POSIX flags, EA wire-format semantics can
flip mid-session or after reconnect (for example, writing user.user.foo on
a v1 channel or rejecting v1 EA names with STATUS_INVALID_EA_NAME on a v2
channel).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216044006.VPVQ=
LxpsST65r7VJlvhaIw2EBxgopvfRtiy2MboG_CI@z?part=3D17
