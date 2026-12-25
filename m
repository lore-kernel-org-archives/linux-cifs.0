Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798238336;
	b=c1at+NTH8N3QCd79T1ePDdVunykqJZQoN+48eKfscxAuOJXzGp1zeYu0qo4Fw/TjK/nt
	 X84UamMtB46K7C6hMPWlICcoM0texJ2OxzbC7+HIxAJvVKuy4DTrE9Z/funI1CqXan5tD
	 lBtGSa2200hRPYNYJmeCe5gfIDEmDAJ6LxkpKVfSp239lctYwX4dXnHAzKpniFHTrWIxa
	 g92HhIEc42NvF6hn0N7qVLIOLjMUSZAL2B9GS+6RuzJQymG+0oMHc1rTbO/Puv5Vjs+f4
	 Ns/vjRXbdRBqqAvHZ1SBt54nv0D5wthXpiWnJ2O0ainSKEAxUFO0kyNA5+h2FK9tWAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798238336;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Jnxt3DoFZ3umMPEkqJ3lBf49g2vixy47BlMOU6OVaDk=;
	b=i3RoA+724uelIhVEp+VXRh8a5HmDByzz8JvI/DbNfTLqQm+r3b84W84CTJ7ZM4bZc+tn
	 j7Xw33nBbcIQNl3hCZHeVnxmcy/+ds1ZIXIdJKhRkMi6QRe8AOM0Shr+Epcu6KfHVhPVc
	 QQcDDQMEQz/dqYpmG2G3yKCWR6FLu2Y/JvDpe09TsNzuSvy6iJ37w9DWJBRCM0XeMAAoe
	 Oah3994cEVfx46FL3O4tbpzdtPWe0zPjSfm3EvX9qhV9SN/wTWDx/Cvu0UowNYCPUIuFM
	 z6qS8r2zKP4Lv4uKFHDBGMLd7SYGm4REW3zV3GnrzNVST+DhGbZzrUAa5B18EM7F6Ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YbUDtx5s;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67EBE606A31A
	for <linux-cifs@vger.kernel.org>; Fri, 25 Dec 2026 22:38:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YbUDtx5s
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E18A51F000D9;
	Fri, 25 Dec 2026 22:38:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798238336;
	bh=Jnxt3DoFZ3umMPEkqJ3lBf49g2vixy47BlMOU6OVaDk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YbUDtx5sLmvXWiFjoKEfOBgbVFp7nHhv1VkZFlMDIY9xyYD+SdJSqLV6CS3Cx4QqN
	 FLn7r04CFQEuvIqs/gOf+wMtT4JmfLSHYSQUzmY8Kl8n8HRWaD7aVzgBgm8EbIJWGx
	 IWK8TqpH4K182RNM5tPwisdCyVUIRtbYlU04liMRxMVnqUuqvNOiZpXAvhiu/QZNee
	 H/4RHVXF69eO1dO1H3qVH/ZqrqF6P4QBvI4TQ4QuoOQ9HnssMWN3C+n5ZNZDAlb5GK
	 SmxyMxxEEwbURBee9JWJzV52TwLE2AZl+FPVb688Zj/uptURfsGT35YGnD2EuZZ/Sy
	 fTS/cDuH1QWEg==
Message-ID: <sashiko-outbox-288497@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 1/2] ksmbd: do not turn the ACL mask into group
 permissions
Reply-To: sashiko-reviews@lists.linux.dev
To: "Michail Andreas Michalopoulos" <mike.michalo@gmail.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261225222027.74138-1-mike.michalo@gmail.com>
References: <20261225222027.74138-1-mike.michalo@gmail.com>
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
Date: Fri, 25 Dec 2026 22:38:55 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] ksmbd: set_info_sec() mutates ACL mask and mode without
  rollback on error
- [Medium] ksmbd: set_info_sec() amplifies metadata transactions under
  inode_lock()
- [Medium] ksmbd: remove_posix_acl() bypasses LSM, EVM/IMA, and fsnotify
  hooks
--

commit 71ab1180634aa7a301edfbddc55732e0a2920935
Author: Michail Andreas Michalopoulos <mike.michalo@gmail.com>

ksmbd: do not turn the ACL mask into group permissions

This commit changes set_info_sec() to read the owning group's effective
permissions, update the mode before removing existing POSIX ACLs via
set_posix_acl(), and perform the mode and ACL updates under one inode lock.

> diff --git a/fs/smb/server/smbacl.c b/fs/smb/server/smbacl.c
> index 75ad9a6148fd7..27c03dfc00fa4 100644
> --- a/fs/smb/server/smbacl.c
> +++ b/fs/smb/server/smbacl.c
> @@ -1490,6 +1490,103 @@ static unsigned int smb_parent_derived_rights(str=
uct ksmbd_conn *conn,

[ ... ]

> +static int remove_posix_acl(const struct mnt_idmap *idmap,
> +			    struct dentry *dentry, int type)
> +{
> +	int rc =3D set_posix_acl(idmap, dentry, type, NULL);
> +
> +	return rc =3D=3D -ENODATA || rc =3D=3D -EOPNOTSUPP ? 0 : rc;
> +}

[Severity: Medium]
Does calling set_posix_acl(..., NULL) directly here bypass the LSM, EVM/IMA,
and fsnotify hooks that vfs_remove_acl() previously ran?

On an inode with an EVM portable immutable signature, evm_inode_remove_acl()
rejects ACL removal with -EPERM, but the preceding notify_change() passes
evm_inode_setattr() when uid, gid, and mode are unchanged.  An SMB client
owning the file can thus strip its POSIX ACLs via SMB2_SET_INFO.

Skipping security_inode_remove_acl() also misses ima_inode_remove_acl(),
leaving IMA appraisal and measurement flags stale, and omits fsnotify_xattr=
()
after removal when no new access ACL is installed.

[ ... ]

> @@ -1585,37 +1688,29 @@ int set_info_sec(struct ksmbd_conn *conn, struct =
ksmbd_tree_connect *tcon,

[ ... ]

>  	inode_lock(inode);
> -	rc =3D notify_change(idmap, path->dentry, &newattrs, NULL);
> +	if (!fattr.cf_posix_mode) {
> +		rc =3D get_group_mode(idmap, path, &fattr.cf_group_mode);
> +		newattrs.ia_mode =3D (mode & ~0070) | fattr.cf_group_mode;
> +	}
> +	if (!rc)
> +		rc =3D notify_change(idmap, path->dentry, &newattrs, NULL);
> +	if (!rc)
> +		rc =3D replace_posix_acls(idmap, path, &fattr, mode);
>  	inode_unlock(inode);

[Severity: Medium]
Can a failure in replace_posix_acls() leave the existing POSIX ACL mask
permanently shrunk on disk?

Because notify_change() runs with ATTR_MODE while the old access ACL is sti=
ll
attached, posix_acl_chmod() persists its ACL_MASK shrunk to cf_group_mode.
If remove_posix_acl() then fails (e.g. -ENOSPC or -EIO), set_info_sec() exi=
ts
without rollback, revoking named-entry access in the old ACL.

Similarly, if set_posix_acl() installs the new access ACL in
replace_posix_acls() and the trailing notify_change() fails, the new ACL
stays active (with cleared owner bits if the DACL lacked an owner ACE) while
security.NTACL is not updated.

[Severity: Medium]
Won't this sequence add several redundant journaled transactions while hold=
ing
exclusive inode_lock(inode)?

Calling notify_change() with ATTR_MODE before remove_posix_acl() triggers
posix_acl_chmod() to rewrite the old ACL right before deleting it.  When a =
new
ACL is installed, the trailing notify_change() in replace_posix_acls() caus=
es
a second setattr and posix_acl_chmod() write.

In addition, remove_posix_acl() calls set_posix_acl(..., NULL) unconditiona=
lly
even when no ACL exists, which still starts a journal transaction on ext4,
btrfs, and XFS.  On directories, holding exclusive inode->i_rwsem across all
of these writes serializes concurrent lookups, readdir, and file creations.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225222027.7413=
8-1-mike.michalo@gmail.com?part=3D1
