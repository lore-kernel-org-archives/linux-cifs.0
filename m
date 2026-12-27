Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798370628;
	b=dK+NOQo8NzHlT5ORPfLP7NYGeqqD4dA87bf7MUMNJXeKLuU/unRPBqYIocKBX9AxI+F0
	 /GJHTzLTyPROf35e3VsmF2g4C/FyDmk0F/xNqDEvOs6DW9LYUQsa+ua/LiCx9KqXj1/te
	 fZYJKBm4728tcEAYCJt6MHXWQcyDe1Gi9TDsPaQjfVrc14cxJjKaM5m/qo0xjaVwu4jeh
	 srS0RUyOQe6KnEW8p6ER/dAGc0cLaQgsiCEDVl+JGTH5OCmQFlqNJYEqUgVrw7FZ9LoAT
	 LfLM36sUhXAXirxE9b6+h09/2lRERBBXbwlOv46/z81Psna2coNm7lLXJ+OBV7Lh/lQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798370628;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=kxky3y6hz00L3C3vAXAtr27zi3b7fXT/3e1QsT+kSJA=;
	b=Sjn1ZVmz4uE8oBZTpzjuISGS/uhHfg4iMB9iTHog+oB9UyhsZjd9+rapi3fX1Nf+ifM5
	 RpQwGxedz6BakJ4ZYOIyUx+stbPXB38wxpqp7HBdfnPSmxPwDusvD0Em5ZolgrWQH9KzU
	 5ZLuqiA7NdoBKDbFoGWncmuBU5ioe24hehbUWmQ2L97FV16A/AN4cAVNgpVcVrGqpeMyV
	 g82Um2LyMWyVF3PkUBikRP6Qa4lBGbx+5JOycGxef49i8byomJvCZ9LRvlVW0bEOmfkTF
	 lgpPd3pSq7TOv7NXe3MPg0+taN+gOy5TIeRk3I+7TdmR01zk56P2ajwSs2ZrQC3YFcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BySvfr+Q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 575CE606A31F
	for <linux-cifs@vger.kernel.org>; Sun, 27 Dec 2026 11:23:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BySvfr+Q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EA3371F000D9;
	Sun, 27 Dec 2026 11:23:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798370628;
	bh=kxky3y6hz00L3C3vAXAtr27zi3b7fXT/3e1QsT+kSJA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BySvfr+QkSzLKEbqgSFjcxOXU+3U90qi/1v6OAMGuPc4pLAbBFaZuHqXEuMoa/rsv
	 ehZoGy5f8pjSsOHcqPsnNnn/QQ7+1oRkVj3HayrCoFIksby9TAxk1wPN6ySFHCDTLi
	 L4UKqPVy17mB4Nff+zUuPos34QCoao1YcrbeiyEDLN5wbZRN+es4VDkXWcXv9itnu2
	 Fx9hVAHPQUL6Z4gexYP1l8ChKIWjwtvCVt58SfGX35nWMLPFhtRP32PbSWiHmuUdCb
	 1PszJKfdMnJkIi+Zj0dgdIpNouJB2FpA16CP9YSVPmUAEMDFzAnJ/qTx60wpFqDiUI
	 EkSqeC9bYdjKg==
Message-ID: <sashiko-outbox-289549@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 1/2] ksmbd: do not turn the ACL mask into group
 permissions
Reply-To: sashiko-reviews@lists.linux.dev
To: "Michail Andreas Michalopoulos" <mike.michalo@gmail.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261227110742.78810-1-mike.michalo@gmail.com>
References: <20261227110742.78810-1-mike.michalo@gmail.com>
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
Date: Sun, 27 Dec 2026 11:23:47 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] ksmbd: direct set_posix_acl() removal bypasses EVM, IMA, and
  BPF LSM hooks
- [Medium] ksmbd: redundant ACL transactions and double notify_change()
  in set_info_sec()
--

commit bf4bc2e118110d42e928892a451c7182a137b888
Author: Michail Andreas Michalopoulos <mike.michalo@gmail.com>

ksmbd: do not turn the ACL mask into group permissions

This commit reorders set_info_sec() so it updates the mode with the
owning group's effective permissions before removing and replacing POSIX
ACLs under a single inode_lock(), replacing ksmbd_vfs_remove_acl_xattrs()
with direct set_posix_acl() calls.

> diff --git a/fs/smb/server/smbacl.c b/fs/smb/server/smbacl.c
> index 75ad9a6148fd7..78ccfc48e62bf 100644
> --- a/fs/smb/server/smbacl.c
> +++ b/fs/smb/server/smbacl.c

[ ... ]

> @@ -1490,6 +1527,75 @@ static unsigned int smb_parent_derived_rights(stru=
ct ksmbd_conn *conn,

[ ... ]

> +static int remove_posix_acl(const struct mnt_idmap *idmap,
> +			    struct dentry *dentry, int type)
> +{
> +	int rc =3D set_posix_acl(idmap, dentry, type, NULL);
> +
> +	return rc =3D=3D -ENODATA || rc =3D=3D -EOPNOTSUPP ? 0 : rc;
> +}

[Severity: High]
Does calling set_posix_acl(..., NULL) directly bypass EVM, IMA, and BPF
LSM hooks that vfs_remove_acl() previously ran?

evm_inode_setattr() allows a no-op setattr on an INTEGRITY_PASS_IMMUTABLE
file, whereas evm_inode_remove_acl() rejects POSIX ACL removal with
-EPERM.  An SMB2_SET_INFO request that leaves uid, gid, and i_mode
unchanged can therefore strip POSIX ACLs on an EVM immutable file.

Omitting security_inode_post_remove_acl() also leaves security.evm stale
on HMAC-protected files after ACL removal, and bypasses
ima_inode_remove_acl(), BPF LSM inode_remove_acl hooks, is_bad_inode(),
and fsnotify_xattr().

> +static int replace_posix_acls(const struct mnt_idmap *idmap,
> +			      const struct path *path, struct smb_fattr *fattr,
> +			      umode_t mode)
> +{

[ ... ]

> +	rc =3D remove_posix_acl(idmap, dentry, ACL_TYPE_ACCESS);
> +	if (!rc && S_ISDIR(inode->i_mode))
> +		rc =3D remove_posix_acl(idmap, dentry, ACL_TYPE_DEFAULT);
> +	if (rc || !fattr->cf_dacls)
> +		return rc;

[ ... ]

> +	rc =3D set_posix_acl(idmap, dentry, ACL_TYPE_ACCESS, fattr->cf_acls);
> +	if (rc) {
> +		ksmbd_debug(SMB,
> +			    "Set posix acl(ACL_TYPE_ACCESS) failed, rc : %d\n",
> +			    rc);
> +		return 0;
> +	}
> +
> +	/* With the new ACL, the group bits of the mode are its mask */
> +	return notify_change(idmap, dentry, &attr, NULL);
> +}

[ ... ]

> @@ -1583,40 +1692,39 @@ int set_info_sec(struct ksmbd_conn *conn, struct =
ksmbd_tree_connect *tcon,

[ ... ]

> +	if (!rc)
> +		rc =3D notify_change(idmap, path->dentry, &newattrs,
> +				   &delegated_inode);
> +	if (!rc)
> +		rc =3D replace_posix_acls(idmap, path, &fattr, mode);
>  	inode_unlock(inode);

[Severity: Medium]
Can this sequence trigger redundant filesystem transactions and ACL
rewrites on every set_info_sec() call under exclusive inode_lock()?

Calling notify_change() with ATTR_MODE while the old POSIX ACL is still
attached makes ext4, btrfs, and XFS rewrite that ACL via
posix_acl_chmod() right before replace_posix_acls() deletes it.

replace_posix_acls() also calls remove_posix_acl() unconditionally even
when no POSIX ACL exists, starting a journal or metadata transaction on
ext4, btrfs, and XFS for each removal even though get_group_mode() already
probed the access ACL.

When fattr->cf_dacls is set, replace_posix_acls() then runs a second
notify_change() with ATTR_MODE after set_posix_acl(), adding another
setattr transaction and posix_acl_chmod() rewrite per file during bulk
creation or recursive ACL updates.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227110742.7881=
0-1-mike.michalo@gmail.com?part=3D1
