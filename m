Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797397127;
	b=teC2giyU4L/VNAILUrLN8PjP+aB9l8tpMU5phHJWwMjKEcpR4ykvnOtxrlEJFBKZH8SI
	 K03cIeWl9eJIP8T9ndnaNQjp/XPY+UlxMNy6X3MlAbrd4bqVm8MVn4HQjX7ReRnKo+HcH
	 ajVhdo8ow5naIMsULKOukwXH3kzBK2cWE+xu8TgeURABGfPyB/XkINPCnrBKpItmANBVT
	 TxTAprGjGl1YhbaNYOSRQr1mUS1HjR58OGADPHVAtOtG8MaFuFtRJ1qv0ihVe3WAD+Kyk
	 Dyj7xvjo3iPNRNwtiIqIEDZY5xFfcMh5k3fX0NdeEBhQc0+XcqaJtSX5WbjSHa9ZBKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797397127;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=E94R+6Lm91wYGLlSPYIpEaCF/hEpvx78edsjV+nV5HQ=;
	b=p8r9uG0Lagq11ptZDNv/MO+6fjY1S/BmX7oITXkCGqUcg9/8JWYpKiMWlh4SV6bCKWud
	 4Jo/TmroOoDaPhCmkiMCARtTKNd5TwIV8wUhltLyq2bZ6OQNgFntf+6U/pLsqvTn5jQfu
	 t060P7eu+xSUxZcxAHI+RdQAwX6N4FrShYb778rslCAHeCKcptlMlqDZ5Ufnq+t0wpFl1
	 2Mm3xAaXGOR3lKRlKwzg98R0Lub3DNKmKOQggSRCqbibSpK0nuGKaZKNRFJdhNXrnsimp
	 Tm9a8e0/+jkluQcvxNq0brAd3zNbRWC/g9U4Qa7ygkIgO1rK4nMYTZZ3BHDlwwIiYcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k5bBN153;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 440B1606A31D
	for <linux-cifs@vger.kernel.org>; Wed, 16 Dec 2026 04:58:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k5bBN153
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C47C91F00936;
	Wed, 16 Dec 2026 04:58:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797397126;
	bh=E94R+6Lm91wYGLlSPYIpEaCF/hEpvx78edsjV+nV5HQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=k5bBN153pDOkSpiGFiR6JL3uSlwxQdprYqWnCs+FTtOiSPE5F/5GQ0pouEeMntgu7
	 MqTjN/mK2FNw/SH+FDrZbZT7XrjxYOhRQO8U30864xFWU6QiNRHD1ItoaWxJz+WQiJ
	 HgxpD18y7h3KQy+C23NuMrM4M2+jfnyT0d9ToLKqSgYRfQDnZ8kqP2XXdCEIJTeynI
	 L8HDLmVNFhG8H1CLTKl23uawHGrQofFf39sWx06I6VyjG5p1cP6neXCGu7A9fiuTJv
	 vjku8nlE5O+Ta7vUqeoCv0IvEVzoeelEpamhroqceGZQ5Mow3FG7s7RrKWOZvQhBxf
	 QAyWlguHOaPww==
Message-ID: <sashiko-outbox-272118@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH RESEND 10/29] ksmbd: set namespace-qualified EAs
Reply-To: sashiko-reviews@lists.linux.dev
To: ChenXiaoSong <chen.xiaosong@linux.dev>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261216044015.4KV2HZ2Kmqt89oBkRM_RjFDK9Glh6c42ke0LXRKORdE@z>
References: <cover.1797337087.git.tanze@kylinos.cn>
 <20261216044015.4KV2HZ2Kmqt89oBkRM_RjFDK9Glh6c42ke0LXRKORdE@z>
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
Date: Wed, 16 Dec 2026 04:58:46 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Critical] ksmbd: POSIX v2 smb2_set_ea() lets unprivileged users set
  LSM xattrs
- [Medium] ksmbd: smb2_open() maps EA -EPERM to STATUS_SHARING_VIOLATION
- [Medium] ksmbd: smb2_open() ignores EA -EOPNOTSUPP and drops later EAs
- [Medium] ksmbd: smb2_set_info_file() uses work->conn instead of handle
  POSIX version
--

commit 4b90a2ea87dff3f3ddbe9621c0de6a7ae13421d6
Author: Ze Tan <tanze@kylinos.cn>

ksmbd: set namespace-qualified EAs

This commit adds namespace-qualified extended attribute handling for
POSIX v2 handles in smb2_set_ea(), validating the namespace and UTF-8
encoding, blocking ksmbd private xattrs, and deleting by exact backing
name.

> diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
> index 25700a1fd8d98..22e71b77bf4d2 100644
> --- a/fs/smb/server/smb2pdu.c
> +++ b/fs/smb/server/smb2pdu.c

[ ... ]

> @@ -3741,9 +3742,62 @@ static bool smb2_is_private_ea(const char *name, s=
ize_t name_len)
>  	return false;
>  }
> =20
> +static bool ksmbd_is_private_xattr(const char *name, size_t name_len)
> +{
> +	if (name_len =3D=3D XATTR_NAME_SD_LEN &&
> +	    !memcmp(name, XATTR_NAME_SD, name_len))
> +		return true;
> +
> +	if (name_len =3D=3D XATTR_NAME_DOS_ATTRIBUTE_LEN &&
> +	    !memcmp(name, XATTR_NAME_DOS_ATTRIBUTE, name_len))
> +		return true;
> +
> +	return name_len >=3D XATTR_NAME_STREAM_LEN &&
> +		!strncasecmp(name, XATTR_NAME_STREAM, XATTR_NAME_STREAM_LEN);
> +}
> +
> +static int ksmbd_validate_posix_ea_name(const char *name, size_t name_le=
n)
> +{
> +	const char *separator;
> +	size_t offset =3D 0;
> +	unicode_t codepoint;
> +	int char_len;
> +
> +	if (!name_len || name_len > XATTR_NAME_MAX ||
> +	    memchr(name, '\0', name_len))
> +		return -EINVAL;
> +
> +	separator =3D memchr(name, '.', name_len);
> +	if (!separator || separator =3D=3D name || separator =3D=3D name + name=
_len - 1)
> +		return -EINVAL;

[Severity: Critical]
Does allowing arbitrary security.* xattrs here let an unprivileged remote
SMB user bypass host LSM policy on POSIX v2 shares?

ksmbd_validate_posix_ea_name() accepts any prefix.suffix name and
ksmbd_is_private_xattr() only blocks ksmbd's own xattrs.  Clearing
cap_effective in ksmbd_ea_override_creds() is bypassed because
security_inode_setxattr() skips cap_inode_setxattr() on inode_xattr_skipcap.

On SELinux, selinux_inode_xattr_skipcap() matches security.selinux and
selinux_inode_setxattr() checks transitions using current_sid().  Because
__ksmbd_override_fsids() calls prepare_kernel_cred(&init_task), workers run
in the kernel domain, letting non-root users relabel owned files arbitraril=
y.

On Smack, smack_privileged() unconditionally returns true for PF_KTHREAD
workers, letting any non-root user with FILE_WRITE_EA set or remove
security.SMACK64* labels (such as security.SMACK64EXEC) on writable files.
Rejecting security.* (or limiting allowed namespaces) would prevent this.

[ ... ]

> @@ -5411,9 +5477,12 @@ int smb2_open(struct ksmbd_work *work)
>  		created =3D true;
>  		idmap =3D mnt_idmap(path.mnt);
>  		if (ea_ctx) {
> -			rc =3D smb2_set_ea(smb2_context_data(ea_ctx),
> +			bool namespaced =3D posix_ctxt &&
> +				conn->posix_ext_version >=3D SMB2_POSIX_VERSION_2;
> +
> +			rc =3D smb2_set_ea(work, smb2_context_data(ea_ctx),
>  					 le32_to_cpu(ea_ctx->DataLength),
> -					 &path, true);
> +					 &path, true, namespaced);
>  			if (rc =3D=3D -EOPNOTSUPP)
>  				rc =3D 0;

[Severity: Medium]
Can swallowing -EOPNOTSUPP here silently drop valid EAs during a POSIX v2
create?

With namespaced set, an unsupported namespace (such as bogus.foo) passes
ksmbd_validate_posix_ea_name() and fails in __vfs_setxattr() with
-EOPNOTSUPP.  Because smb2_set_ea() stops on the first error, clearing rc
returns STATUS_SUCCESS while silently dropping that EA and all later ones.

>  			else if (rc)

[Severity: Medium]
Does an -EPERM from smb2_set_ea() get reported as STATUS_SHARING_VIOLATION
instead of STATUS_ACCESS_DENIED?

When a non-root user creates a file with a trusted.* EA on a POSIX v2 share,
xattr_permission() returns -EPERM and smb2_open()'s error path maps -EPERM
to STATUS_SHARING_VIOLATION (seen as -EBUSY by clients).  Translating -EPERM
to -EACCES, as smb2_set_stream_name_xattr() does, avoids this.

[ ... ]

> @@ -9746,8 +9815,11 @@ static int smb2_set_info_file(struct ksmbd_work *w=
ork, struct ksmbd_file *fp,
>  		if (buf_len < sizeof(struct smb2_ea_info))
>  			return -EMSGSIZE;
> =20
> -		return smb2_set_ea((struct smb2_ea_info *)buffer,
> -				   buf_len, &fp->filp->f_path, true);
> +		return smb2_set_ea(work, (struct smb2_ea_info *)buffer,
> +				   buf_len, &fp->filp->f_path, true,
> +				   fp->is_posix_ctxt &&
> +				   work->conn->posix_ext_version >=3D
> +					SMB2_POSIX_VERSION_2);
>  	}

[Severity: Medium]
Should namespaced EA mode come from the handle rather than
work->conn->posix_ext_version?

Multichannel binding in smb2_sess_setup() and durable reconnect in
ksmbd_reopen_durable_fd() do not require conn->posix_ext_version to match
the connection that opened fp.  A SET_INFO on the same open handle sent over
a channel with a different POSIX version flips namespaced mid-handle.

That causes writes to be double-prefixed (such as user.user.foo), deletions
to silently no-op, or bare POSIX v1 names to fail with
STATUS_INVALID_EA_NAME.  Storing the negotiated POSIX version on struct
ksmbd_file at open time, or enforcing version matching on bind and
reconnect, would keep EA semantics consistent.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216044006.VPVQ=
LxpsST65r7VJlvhaIw2EBxgopvfRtiy2MboG_CI@z?part=3D10
