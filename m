Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798009726;
	b=U5OUlhXrEfJ2p60Bnr1jqTLqc5c8OWi01ReS6kh+C3iZLNKu91H0rkMwL4Yl3QU60mIx
	 lj9q7UwGfFKicv7VfCike2zocQxMC3P6RWmLuRE+vY7nzX8svNxKSgYWgYb0/4Zh3OkN2
	 972KLN4ZHrE6x3jiNporInxEc63tfJ2WSjUnHHiDEKrIhPray+9t88GRtcHyD591af8x+
	 cmmIL02w5KXHYPQehB8oC5VdxK22bc8bVVeCvKTqV2TQOhENsRSFQlIIp7WDcD09+5pFT
	 JWyHQ0eOd26JkMwVRYX94f7kotDuljAka7LD0QMBxkhQVVx5zn0fDj9SbErgb/Jtxkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798009726;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=+F8idKuR0PUiUUS3JUMxYmxIuKTxoO9z6Df1ncjIqmA=;
	b=QZh+lX/UikX1a0Uh98An0TwiaEBdTLmoA/SNimgqQEAVELKcX1k9AhMuSMNFveNpGhCn
	 hpZB3To8MmowVwDrWzWdT+YAL91NkhsX1s7UHh96mYDKTjQz/v8vc9bUL7uO0WCFeLvjm
	 0E8RTzdHpmRdZBsU8vUywn6WSXIraeopgwN50CB+mE+YSYqy6QQ5NCuTzQY669VxCv/Pi
	 zt4LIOWY38SJelR5e/VJm5z9vhIM1KIy5eXjLtwoSmmsyuiVjTw2tcHcbWXm4IbBbBx9Y
	 s5JM8KHxFscMF7SgK5A+ZAPfjAb+NZr3jBww0ZDRnaS4lFyy9Y3X4EuVpROFy9APjsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dmp2zRhC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 629B0606A31A
	for <linux-cifs@vger.kernel.org>; Wed, 23 Dec 2026 07:08:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dmp2zRhC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C65C21F000D9;
	Wed, 23 Dec 2026 07:08:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798009725;
	bh=+F8idKuR0PUiUUS3JUMxYmxIuKTxoO9z6Df1ncjIqmA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Dmp2zRhCCsGjnKMrXIZTvkXmRDOF9ZHrkD2BdPt2+l4qUpzJW8nN6Nkw9wQsteuo1
	 dro5AIRaiQRSqkJEf0m+jCvQSSXEZnSY9ITpCP7TOdb6PRtJIt8zM9ewcM6MLIQhWh
	 7vtnncnDLgGBOZ49EkpWi1XCMOMXK4/0dmXD9jxZf5+88zxVQDqOwDgpKGLPEleIXe
	 tkmuUEmNytHoZBt7CQjouSiNKyXvafAgfsQm4qDO46meDZORyeNODCm0RMIX06N2O8
	 UjO4HOVkSwYs+qAmrzcE1KL0aEkLPvDIKVnxyxg4gFUBsKvZXh3D8bQ5j/TFtzsrg5
	 ITdBiuHwzE0Jg==
Message-ID: <sashiko-outbox-285692@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] ksmbd: check the stored DACL for delete-on-close
 opens
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hasan Flayyih Abdullah" <fleyah33x@gmail.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261223065728.1683-1-fleyah33x@gmail.com>
References: <20261223065728.1683-1-fleyah33x@gmail.com>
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
Date: Wed, 23 Dec 2026 07:08:45 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ksmbd: smb2_open() fails delete-on-close MxAc on parent/group
  ACLs
--

commit b7865e7b5ed12808efccb0726851810d32b04909
Author: Hasan Flayyih Abdullah <fleyah33x@gmail.com>

ksmbd: check the stored DACL for delete-on-close opens

This commit removes the FILE_DELETE_ON_CLOSE_LE exclusion from the
file_present DACL check in smb2_open() so that delete-on-close opens of
existing files are checked against the stored NT DACL.

> diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
> index 7539955cc294c..7d0e4bb645f6c 100644
> --- a/fs/smb/server/smb2pdu.c
> +++ b/fs/smb/server/smb2pdu.c
> @@ -5253,7 +5253,7 @@ int smb2_open(struct ksmbd_work *work)
>  		goto err_out;
>  	}
> =20
> -	if (file_present && !(req->CreateOptions & FILE_DELETE_ON_CLOSE_LE)) {
> +	if (file_present) {
>  		rc =3D smb_check_perm_dacl(conn, &path, &daccess,
>  					 req->DesiredAccess,
>  					 sess->user->uid,

[Severity: Medium]
Can this cause legitimate delete-on-close opens with a maximal access
context (MxAc) to fail with STATUS_ACCESS_DENIED when delete permission
comes from the parent directory?

Previously, delete-on-close opens skipped this block and computed
maximal_access later via ksmbd_vfs_query_maximal_access().  Now they enter
the nested maximal_access_ctxt check, which calls smb_check_perm_dacl()
with FILE_MAXIMAL_ACCESS_LE and aborts the open on -EACCES.

When a non-owner relies on FILE_DELETE_CHILD from the parent directory on
a file whose DACL has no matching ACE, the first smb_check_perm_dacl()
grants DELETE via smb_parent_derived_rights().

For the MxAc call, requested is 0, so smb_parent_derived_rights() gets
want =3D 0 and returns 0.  That leaves allowed =3D=3D 0 and fails the
already-authorized open with -EACCES.

The same failure happens if DELETE is granted only by a Unix group SID
ACE, because smb_check_perm_dacl() skips group allow ACEs when open_max is
set.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223065728.1683=
-1-fleyah33x@gmail.com?part=3D1
