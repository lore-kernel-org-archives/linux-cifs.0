Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797396706;
	b=FCQ0Zukhih5tqFJnxeB5FxnEJrZpKiorc7TmVqwfNMvc7U+ebi6JpNDwhPfsOi+XGq9Z
	 jVjhUFcACjvpDr6wjndrxiqqQhENZUeTL4N61xbK+/XxygWyH4HMFlKZJat+1vgb+7Jq8
	 b4TSp7QVuJ8A5NWHUjn4GydpDLqhawEfJVdfZ1CzPiN8Wnu4zocdlN/JsrOliJVOnEyox
	 AyB8lAvcASo1nizcwsx1/27h2kMAYvp9ad91KsKdlWGfJOdA5p80MGSAKo4tsfGvD0kX6
	 GZtnGC9Pnb+oCVcmk8WwOdh6wsafW1U1/3BdF+jya//MCJThXEcO/Q1/DhCXaQA/zhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797396706;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=EshyA/iwbNprtyEhc/xeAX8BwATfdWsJJEQbVmUmUCs=;
	b=XzdeAWRjl8p9zBIOEMzgbKJXuizESrFBOqoBpkhAZEijQFDs9DDf5SITYjs41ExoXATU
	 H4qAvL8hIdrCtQmq6hxcDiL1RKWXkz896TN36cgrcL0gdzdE+BBk6MqMdbhsUmO9/Aw8c
	 k9c+Qnu8NDew342kbSYzUQFbmmJLckVOzFXWG2rQZJkXxqURZ6eGl+ttm30JvpB/tPmzt
	 wZQq2t9cZopkMy6vG0epNKa2oW6U7pWnBDdVqR8rqJ/EsYztnmcxxFBgYpyTo+QCWTuum
	 kRERy8aUq60Dvoy0x85IwfPnqzqlkcGLSggd1E+lepis7tEQNkgVVwo2OGcMTuJX2ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vxxf0AdN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B9C9606A31D
	for <linux-cifs@vger.kernel.org>; Wed, 16 Dec 2026 04:51:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vxxf0AdN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 173B91F00936;
	Wed, 16 Dec 2026 04:51:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797396706;
	bh=EshyA/iwbNprtyEhc/xeAX8BwATfdWsJJEQbVmUmUCs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Vxxf0AdNxLl8zl5nSyqWWUwE1OjVrv3tHZV12wgeeAIdX2OeSHjGH6rR3EwhA28wf
	 MgKmwUUQ59efo738lf8GuwejifIKLquN7suiyxV+BvrIELnvDdpe6UouW2M0/1fiIn
	 WHJ7lN8GfGv2gCoUAKY2rDFvHeL2R8nxppoxCaPQogIJ2c3sw7Q2Ff1i8so+qy1Dtc
	 r6lSEZsQoSJkfn5VyKrwC12j8hpn3KbmDjRlhmc1j8vG/J4XnxBCPtXst0iWVuJYF9
	 cfQzTJX1Ryi97DNPr4+mUzz3Q0is7nVafuq7Q/gG+hYmnRC5CjV0pHHhx1kTbpQxxk
	 abXFZ7kG8B1Vg==
Message-ID: <sashiko-outbox-272106@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH RESEND 12/29] ksmbd: restrict credentials for EA
 queries
Reply-To: sashiko-reviews@lists.linux.dev
To: ChenXiaoSong <chen.xiaosong@linux.dev>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261216044017.Tju59t8NS34fLzs4jBwfDeC-CPicu7G8mtDXVQaEeEs@z>
References: <cover.1797337087.git.tanze@kylinos.cn>
 <20261216044017.Tju59t8NS34fLzs4jBwfDeC-CPicu7G8mtDXVQaEeEs@z>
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
Date: Wed, 16 Dec 2026 04:51:45 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ksmbd: smb2_get_ea() declares __free() as NULL and mixes with
  goto cleanup
--

commit f39e4f4cc80ded7d77c1aa9b297841b37cde3505
Author: Ze Tan <tanze@kylinos.cn>

ksmbd: restrict credentials for EA queries

This commit applies the SMB user credential override to smb2_get_ea()
before listing and reading extended attributes.

> diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
> index 22e71b77bf4d2..973d225f80834 100644
> --- a/fs/smb/server/smb2pdu.c
> +++ b/fs/smb/server/smb2pdu.c
> @@ -7512,6 +7512,7 @@ static int smb2_get_ea(struct ksmbd_work *work, str=
uct ksmbd_file *fp,
>  		       struct smb2_query_info_req *req,
>  		       struct smb2_query_info_rsp *rsp, void *rsp_org)
>  {
> +	const struct cred *saved __free(ksmbd_ea_creds) =3D NULL;
>  	struct smb2_ea_info *eainfo, *prev_eainfo;
>  	char *name, *ptr, *xattr_list =3D NULL, *buf;
>  	int rc, name_len, value_len, xattr_list_len, idx;
> @@ -7555,6 +7556,10 @@ static int smb2_get_ea(struct ksmbd_work *work, st=
ruct ksmbd_file *fp,
>  	if (buf_free_len < 0)
>  		return -EINVAL;
> =20
> +	saved =3D ksmbd_ea_override_creds();
> +	if (IS_ERR(saved))
> +		return PTR_ERR(saved);
> +
>  	rc =3D ksmbd_vfs_listxattr(path->dentry, &xattr_list);
>  	if (rc < 0) {
>  		rsp->hdr.Status =3D STATUS_INVALID_HANDLE;

[Severity: Low]
Could smb2_get_ea() avoid declaring saved with __free(ksmbd_ea_creds) =3D N=
ULL
at the top of the function and mixing __free() with the existing goto clean=
up
for xattr_list?

All exits before ksmbd_ea_override_creds() are plain returns and all gotos
come after it, so defining saved in one statement there gives the right
scope.  Converting xattr_list to __free(kvfree) as well, or reverting creds
at the out label, would avoid mixing the two cleanup styles.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216044006.VPVQ=
LxpsST65r7VJlvhaIw2EBxgopvfRtiy2MboG_CI@z?part=3D12
