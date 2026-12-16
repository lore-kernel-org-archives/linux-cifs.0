Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797397018;
	b=FZAXA0WS3kO1QOqpnJVRNc9qORL2ZToJuxHw8V3yr/jhMWEx7Z8UdLlqaXV5b1AXQw1S
	 q8VFuXRu3Kkm4TQWOJQye3wqKcEX7y1EntzZL3wRALdFGvN0V9KhXO5sxrCz3A5cit+il
	 XLlXf1OEMflNE9YZBmx7HjLT5OQbbIkrkyYkncrBozDRcYSH1NoMtiI0Qi6VqjEblYU8C
	 gMOKjdHbs1k5ZWpbpYQfXfcVU48NoMxki5a3WfnZnY15zYDeFYTao76w4wXy55ifyKWfN
	 vGdknqg9kYK8D3CGhAYwiUXNGb6N1mSxoHUCmOjFVgGSe1gvlcC+rFRZ3+5+OMhrrrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797397018;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=X6IxP8Zoniir5fR8FguBogYr/x83Nv8VKeOr/r0yYY8=;
	b=aIteDpprdkQEcctJku/ReaMhEW7vnlK8WVmS1TtLACzN7z6ZeoRUfjAtkuGPta//N/0V
	 X8wt9AzgQv5DnhhL/wFSHDKzlQ8ncLKRqVSMI2H0WYEgnxx0VCV93iXFjfCKa2SjrCstr
	 0o+tfLAFCVouQ0ZB9qU2gMgw2bLQGJ0+Em1eMm2qQa/RRdsrLAZaElmKWfiwgG4G8uZug
	 aTygfoPLqOsyR4CrRAsSMjLN5gJpBwWBcGFN+yQme/g5Hhx21Wfo3VvJqzgDFonI6XE8+
	 PwlMM0ghNiLo6Itc0E2zUwDxEQteS6n3NfycN2zNaumygG6KdbEOwPQb9nqv6+aqbOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AWQzxDni;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10DFF606A31D
	for <linux-cifs@vger.kernel.org>; Wed, 16 Dec 2026 04:56:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AWQzxDni
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9A9A91F01568;
	Wed, 16 Dec 2026 04:56:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797397017;
	bh=X6IxP8Zoniir5fR8FguBogYr/x83Nv8VKeOr/r0yYY8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=AWQzxDniji1c4DlqL8227jM4r5Wn5dE7XMnfRIOQEmLKjFiNsrEa9MA1orFQB5qaT
	 Igs03rcRxrPDNNKePmv9NTsxJ0EMStQF4xtzXA3M1G02NlU/WPbUrNACN9JQF3iSj0
	 fYCWyLB6BdXi7qafqoolvPEzfruO++wQ9++keZLdymhVsZsQvnsQyb3nUTIzyKfoCq
	 nsce8ewajC5HahSIxVgMA7TyrqEZPYptbZsr9eqMn0a10tDXthRcRbx7QyEM3huOJZ
	 FmDw84TvrfSWCD34tXH/Kcwlepz3A9sWY1cSLHK3NK7PGlvnOJz+gFOrtHSPPhyjME
	 DIcbn/0dvgKmA==
Message-ID: <sashiko-outbox-272114@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH RESEND 18/29] ksmbd: enforce SD permissions before
 modifying ACLs
Reply-To: sashiko-reviews@lists.linux.dev
To: ChenXiaoSong <chen.xiaosong@linux.dev>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261216044023.g6CilP9Rbap0Vkya3AXySpK4JFil1D8990jYpT57GPI@z>
References: <cover.1797337087.git.tanze@kylinos.cn>
 <20261216044023.g6CilP9Rbap0Vkya3AXySpK4JFil1D8990jYpT57GPI@z>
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
Date: Wed, 16 Dec 2026 04:56:57 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] ksmbd: unvalidated addition_info and full NTACL overwrite in
  set_info_sec()
- [Medium] ksmbd: TOCTOU races from dropping inode_lock() in
  set_info_sec()
- [Low] ksmbd: missing Fixes trailers for historical permission and
  ordering bugs
--

commit 4442749a0b06c33de9d01fcb09c184e12177047e
Author: Ze Tan <tanze@kylinos.cn>

> ksmbd: enforce SD permissions before modifying ACLs
>
> Require FILE_WRITE_OWNER_LE for OWNER_SECINFO/GROUP_SECINFO and
> FILE_WRITE_DAC_LE for DACL_SECINFO in smb2_set_info_sec(), and pass the
> full AdditionalInformation mask to set_info_sec() so only requested
> attributes (ATTR_UID, ATTR_GID, ATTR_MODE, and POSIX ACLs) are updated.
>
> Before removing or replacing on-disk POSIX ACLs, validate ownership and
> mode permissions under inode_lock() with may_setattr() and
> setattr_prepare() so unauthorized chown/chgrp/chmod attempts fail cleanly
> without altering existing ACLs.
>
> Save getfacl -p ea-test on the server. Send SET_INFO(Security)
> with DACL_SECINFO on a handle granted WRITE_OWNER only. Repeat
> with OWNER_SECINFO on a handle granted WRITE_DAC only.
>
> Expect STATUS_ACCESS_DENIED for both requests. Compare getfacl
> output and the numeric owner and group before and after the test.
>
> Signed-off-by: Ze Tan <tanze@kylinos.cn>

[Severity: Low]
This fixes the coarse access check in smb2_set_info_sec() and the ordering
bug where set_info_sec() mutated POSIX ACLs before validating setattr
permissions.  Should this include:

  Fixes: 44df157a1183 ("ksmbd: add a WRITE_DAC/WRITE_OWNER check to SMB2 SE=
T_INFO SECURITY")
  Fixes: 28a5d3de9d65 ("ksmbd: defer notify_change() call")

> diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
> index e9f2fe7efe136..42cd3b5196c59 100644
> --- a/fs/smb/server/smb2pdu.c
> +++ b/fs/smb/server/smb2pdu.c

[ ... ]

> @@ -9978,10 +9979,18 @@ static int smb2_set_info_sec(struct ksmbd_file *f=
p, int addition_info,
>  	if (!(fp->daccess & (FILE_WRITE_DAC_LE | FILE_WRITE_OWNER_LE)))
>  		return -EACCES;
> =20
> +	if ((addition_info & (OWNER_SECINFO | GROUP_SECINFO)) &&
> +	    !(fp->daccess & FILE_WRITE_OWNER_LE))
> +		return -EACCES;
> +
> +	if ((addition_info & DACL_SECINFO) &&
> +	    !(fp->daccess & FILE_WRITE_DAC_LE))
> +		return -EACCES;
> +
>  	return set_info_sec(fp->conn, fp->tcon, &fp->filp->f_path, pntsd,
>  			buf_len, false,
>  			fp->conn->dialect =3D=3D SMB311_PROT_ID && fp->is_posix_ctxt,
> -			addition_info & DACL_SECINFO);
> +			addition_info);
>  }

[Severity: High]
Can a remote client still bypass both the handle access checks and VFS
ownership checks to overwrite security.NTACL?

smb2_set_info_sec() does not reject an empty or unsupported addition_info
mask such as 0 or SACL_SECINFO.  Because set_info_sec() now gates ATTR_MODE
on dacl_requested, newattrs.ia_valid stays just ATTR_CTIME for those
requests, and neither may_setattr(), setattr_prepare(), nor notify_change()
checks inode_owner_or_capable() or IS_IMMUTABLE for ATTR_CTIME alone.

Since smb2_create_open_flags() opens FILE_WRITE_OWNER_LE or
FILE_WRITE_DAC_LE handles with MAY_READ, a non-owner on a share with
KSMBD_SHARE_FLAG_ACL_XATTR can open another user's readable file, send
addition_info =3D=3D 0, and overwrite security.NTACL (as
__ksmbd_override_fsids() retains CAP_SYS_ADMIN).

In addition, set_info_sec() encodes and writes the entire client-supplied
sd to security.NTACL without filtering by addition_info or merging with the
existing xattr, so a FILE_WRITE_OWNER_LE-only handle can replace the stored
DACL and a FILE_WRITE_DAC_LE-only handle can replace stored owner/group
SIDs.

Finally, a compliant OWNER_SECINFO-only request without a DACL overwrites
security.NTACL with a KSMBD_ACL_ABSENT descriptor, causing
smb_check_perm_dacl() to return 0 and grant all access.

> diff --git a/fs/smb/server/smbacl.c b/fs/smb/server/smbacl.c
> index 25a7e3c5e664e..58a72e72b2655 100644
> --- a/fs/smb/server/smbacl.c
> +++ b/fs/smb/server/smbacl.c

[ ... ]

> @@ -1503,30 +1503,48 @@ int set_info_sec(struct ksmbd_conn *conn, struct =
ksmbd_tree_connect *tcon,
>  			goto out;
>  	}
> =20
> -	newattrs.ia_valid =3D ATTR_CTIME;
> -	if (!uid_eq(fattr.cf_uid, INVALID_UID)) {
> +	if ((addition_info & OWNER_SECINFO) &&
> +	    !uid_eq(fattr.cf_uid, INVALID_UID)) {
>  		newattrs.ia_valid |=3D ATTR_UID;
>  		newattrs.ia_uid =3D fattr.cf_uid;
>  	}
> -	if (!gid_eq(fattr.cf_gid, INVALID_GID)) {
> +	if ((addition_info & GROUP_SECINFO) &&
> +	    !gid_eq(fattr.cf_gid, INVALID_GID)) {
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
> +	if (dacl_requested) {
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
> +	 * Validate ownership and mode permissions before mutating any POSIX
> +	 * ACLs on disk so an unauthorized request fails cleanly.
> +	 */
> +	inode_lock(inode);
> +	rc =3D may_setattr(idmap, inode, newattrs.ia_valid);
> +	if (!rc)
> +		rc =3D setattr_prepare(idmap, path->dentry, &newattrs);
> +	inode_unlock(inode);
> +	if (rc)
> +		goto out;
> +
> +	if (dacl_requested)
> +		ksmbd_vfs_remove_acl_xattrs(idmap, path);
> +
>  	rc =3D mnt_want_write(path->mnt);
>  	if (rc)
>  		goto out;

[Severity: Medium]
Does dropping inode_lock(inode) right after setattr_prepare() leave a
TOCTOU window before ACL mutation and notify_change()?

CPU0                              CPU1
set_info_sec()
  inode_lock(inode)
  may_setattr() / setattr_prepare()
  inode_unlock(inode)
                                  vfs_fileattr_set()  /* chattr +i */
                                    inode_lock(inode)
                                    set S_IMMUTABLE
                                    inode_unlock(inode)
  ksmbd_vfs_remove_acl_xattrs()   /* ignores error */
  set_posix_acl()                 <-- mutates ACL/mode on immutable inode
  inode_lock(inode)
  notify_change()                 /* fails with -EPERM */

Because set_posix_acl() does not check IS_IMMUTABLE or IS_APPEND, a
concurrent chattr +i or +a lets set_posix_acl() modify POSIX ACLs and
inode->i_mode on an immutable or append-only inode before notify_change()
rejects the update.  Similarly, a concurrent chown or read-only remount
before mnt_want_write() leaves existing POSIX ACLs stripped before failure.

Also, newattrs.ia_mode snapshots inode->i_mode outside inode_lock(inode),
so a concurrent write() or truncate() that clears S_ISUID/S_ISGID before
notify_change() can have those bits restored from the stale snapshot.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216044006.VPVQ=
LxpsST65r7VJlvhaIw2EBxgopvfRtiy2MboG_CI@z?part=3D18
