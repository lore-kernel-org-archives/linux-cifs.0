Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797397147;
	b=L1D+8dL1gdcU17dZ2+AiF033vE+WzVa5lsTTQjChQe8MwSnK3T8cwDtM4iW/jK5FkrN6
	 LcXU4tVGlXbvT7EKSiMCMz0CPKMI1Gngw5MogKSyyVBBD+GYy726lK0P5Qgb4AQ+14YxU
	 07zJPGY+FgJDU2pTma7QjOjN/bbvyG9mZieKjalFHTnUvkTNlJYHuP8qM5SCkiqNLnNVY
	 Utstz0cnJDhSF+zpgu6g+aOWBp3TB0wsDHXjHsbAg7OCrkpKAlaoP8S1Jgr5Br1eNAkmC
	 rXicjeEjrIZJBT2eUQA9B44MPHEW8crlbrRmD/CP3LXcn3TJUy8JyfvAA+5U0gAxFcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797397147;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=VQBiMw/en/2wScoPOGVtpzfZMUePk+KyABeSdplqQDQ=;
	b=v9tFU6V+5Z9PuRYDoBql/M/LOukVTQMwZZ6uDa9I4UHHh1T1WmCbBfUd/obuos1FJPec
	 BuyZ19Cp1p4wn2u84005eEeNBLYbPSdAJdSJlSgRzzXzwV/JdpD7/3FbUSu9SBvhHxlp0
	 8N4aSwyk3ypq7RvFB9xwhStcY6xaCcqnbMEichYL9CGtFjWlsFCD9vRTpJpLLfs4IK+J8
	 jzkFed97ur0hqoaHsTyoOQADatvyzf8pJWwsG0Wnrwqn4KXlSeRD5v2M/CCDjOMTQapwO
	 5iM8puk5nZ8Oz0APL/TCb7CUFfnW+CFm6KyP8TgALlgZ/OisSYtJt9k0bdux8xF4cgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lS38A0E2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94CEF606A31D
	for <linux-cifs@vger.kernel.org>; Wed, 16 Dec 2026 04:59:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lS38A0E2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5E1F71F00936;
	Wed, 16 Dec 2026 04:59:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797397147;
	bh=VQBiMw/en/2wScoPOGVtpzfZMUePk+KyABeSdplqQDQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lS38A0E2vGTo83y0192WYhAK5ba5DhcXpsfAv/hpDbDAREtVVCyY6ZBfesRAfRFaY
	 lnNOXR6zyPHZgXsV20qtBxBxkbvpBt7sEdLmuYe7ULDEZmW7YDftvYx22rBZRSkWdG
	 8Nq0pyg1UYlM9pnear/qtHWdI7slamBGPZWyyWyTYaLunwSblsryHe12yk8ci4fR7Q
	 6mzrpjI+MXdm/ncBCkJzaIgX4rXYpGlyhhBr3d/RFqeZu5opfb60JGgCR9regLQ3eT
	 5BMDW+v8+xMgKN5byQxb/YrF1g0MDmNDhKfTBsjNWH/fHDqA/FVVJxtJX/ub7tMFpa
	 JrgInCrpqaz2g==
Message-ID: <sashiko-outbox-272119@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH RESEND 09/29] ksmbd: restrict credentials for EA
 mutations
Reply-To: sashiko-reviews@lists.linux.dev
To: ChenXiaoSong <chen.xiaosong@linux.dev>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261216044014.p25oFbe_LIPP4OuJVW0zcu-zxiOjm0IL3x314m7ddL4@z>
References: <cover.1797337087.git.tanze@kylinos.cn>
 <20261216044014.p25oFbe_LIPP4OuJVW0zcu-zxiOjm0IL3x314m7ddL4@z>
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
Date: Wed, 16 Dec 2026 04:59:07 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ksmbd: smb2_open() maps -EPERM from smb2_set_ea() to
  STATUS_SHARING_VIOLATION
- [Medium] ksmbd: ksmbd_ea_override_creds() leaves cred->euid as root
--

commit 84659dad1c43ad4421a6d21e049d3b1435c9a5cd
Author: Ze Tan <tanze@kylinos.cn>

ksmbd: restrict credentials for EA mutations

This commit adds ksmbd_ea_override_creds() to drop effective capabilities
for non-root SMB users in smb2_set_ea() and restores the saved credentials
on exit.

> diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
> index 7bcf1640d9c3d..25700a1fd8d98 100644
> --- a/fs/smb/server/smb2pdu.c
> +++ b/fs/smb/server/smb2pdu.c
> @@ -3769,6 +3769,28 @@ static int ksmbd_map_xattr_to_ea_name(const char *=
name, size_t name_len,
>  	return 1;
>  }
> =20
> +static const struct cred *ksmbd_ea_override_creds(void)
> +{
> +	struct cred *cred;
> +
> +	if (uid_eq(current_fsuid(), GLOBAL_ROOT_UID))
> +		return NULL;
> +
> +	cred =3D prepare_creds();
> +	if (!cred)
> +		return ERR_PTR(-ENOMEM);
> +	cred->cap_effective =3D CAP_EMPTY_SET;
> +	return override_creds(cred);
> +}

[Severity: Medium]
Can leaving cred->euid as GLOBAL_ROOT_UID here allow a non-root SMB user to
bypass CAP_SYS_ADMIN checks on security.* xattrs?

__ksmbd_override_fsids() starts from prepare_kernel_cred(&init_task) and
only updates fsuid and fsgid, leaving uid, euid, and suid as
GLOBAL_ROOT_UID in init_user_ns.

On a share backed by a filesystem mounted in a child user namespace owned
by host root (such as tmpfs or overlayfs), cap_inode_setxattr() checks
ns_capable(sb->s_user_ns, CAP_SYS_ADMIN).  cap_capable_helper() succeeds
when ns->owner matches cred->euid, ignoring cred->cap_effective.

With commit "ksmbd: set namespace-qualified EAs" and commit "ksmbd:
advertise POSIX extension v2", a non-root SMB client can then set or remove
security.* xattrs other than security.NTACL and security.capability.
Copying fsuid/fsgid into uid/euid/suid and gid/egid/sgid would prevent this.

[ ... ]

> @@ -3782,11 +3804,16 @@ static int ksmbd_map_xattr_to_ea_name(const char =
*name, size_t name_len,
>  static int smb2_set_ea(struct smb2_ea_info *eabuf, unsigned int buf_len,
>  		       const struct path *path, bool get_write)
>  {
> +	const struct cred *saved __free(ksmbd_ea_creds) =3D NULL;
>  	const struct mnt_idmap *idmap =3D mnt_idmap(path->mnt);
>  	char *attr_name =3D NULL, *value;
>  	int rc =3D 0, attr_name_len;
>  	unsigned int next;
> =20
> +	saved =3D ksmbd_ea_override_creds();
> +	if (IS_ERR(saved))
> +		return PTR_ERR(saved);

[Severity: Medium]
Does returning -EPERM from smb2_set_ea() cause smb2_open() to report
STATUS_SHARING_VIOLATION instead of STATUS_ACCESS_DENIED?

With cred->cap_effective cleared, xattr_permission() rejects unauthorized
EA writes with -EPERM.  When smb2_open() calls smb2_set_ea() for an
SMB2_CREATE_EA_BUFFER context, err_out maps -EPERM to
STATUS_SHARING_VIOLATION (yielding -ETXTBSY on Linux clients).

The sibling helper smb2_set_stream_name_xattr() translates -EPERM to
-EACCES for this reason; doing the same in smb2_set_ea() or its smb2_open()
caller would return the expected status.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216044006.VPVQ=
LxpsST65r7VJlvhaIw2EBxgopvfRtiy2MboG_CI@z?part=3D9
