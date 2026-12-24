Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798087146;
	b=NcBWUN7ZaISo62AQZjnzwVahl8/kDo/HOE5PA8jQErUmnf2sc78lyhdMm7diprCXV8Ey
	 FFCVFpgRdkDlB0n3sW8D2X9OIt2T7IiLdJ/Y4s6gnx+wNkwr81K9xBxMKxtcc6dpu9wd9
	 Tqvg5MjE+7nSU7rKXmVnamHBePxO2m7B05YQJopMtdH/EMmpAw83WgrPm8UdK1o/Ss1IW
	 XaSy2/ihkT6la8cV5cS1Jfy6U/yAzzVvE6rj4rU/D3oT+qaktSFjx6b4Rcy9nL7FgWE2u
	 MmNLVe1X2w38V063QVSFhGLAKbbVGu6xXvDh1rLu1m4DHUb+ZADMymxLxtPDT/YD8PA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798087146;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=kAJbtIgRb2ko7XMYPCuvTC1o6apkKG5H9nRgZDAPl0o=;
	b=eWnuUfcCUGgOt3lxNEILQ3WUK2+M7aciRgmjUbOUcLchwsqFx2U3kLYZ5k0Ra8XAPqy3
	 mqBiUEe3K9bNu9rE9dVSW/zVlau5YLNAXXXJJTBACrz8W+frmuTJk0A0HjyaLGGChE28N
	 5lnRaFBJFGlS2acUlruKsR3WVDZXUm1KuIqbW16lqNl4ldY12kSI3oiP3a7SxdtsadzJH
	 XVPylR3lapG7+83x/dFE46QTYizCH2TI/A1YCs7KX41gGLAQcOZS1+VaqHlHZE8SbOeJl
	 XMB0xn7mjj2ieGDCqWF5v168JCsu3sHpTfYjFjJkEDjH04hptM8xduw85cZr+izIVBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Opm+v90m;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6263606A31A
	for <linux-cifs@vger.kernel.org>; Thu, 24 Dec 2026 04:39:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Opm+v90m
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4A9DD1F000D9;
	Thu, 24 Dec 2026 04:39:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798087145;
	bh=kAJbtIgRb2ko7XMYPCuvTC1o6apkKG5H9nRgZDAPl0o=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Opm+v90mfUZdTxJr+EzSvk13K09bPygjWtApZznSYRnkcUcHLw3nVvUAExfw9EGE2
	 O3QpsHyZt8CUV4ijQzbrTSPJvGk1xvLSV/twwR+P3W3bfqCgsBILtkyObgb/QvoWMp
	 MX/ytX/uJXYk8iKYD7FdqPxEFEXF2OPzkA0c4uEUMIdtRiNsBUcj9rp5UKBrYSL8UY
	 yvEjjImhslpHqurL8h0ZJteOMS6O8L/32Mf5d7P5QQhr/s8A4W6/Lscp+kGLRMg5qH
	 bfgQKmfuDbgaaFLA7pMzXXYhuZqTsXHFtOr3pcP17aeuQDwSoV04cWSLk90QV5XL5H
	 jtuC0P8x3jeBg==
Message-ID: <sashiko-outbox-286868@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v19 1/1] ksmbd: strip NFS mode ACEs from non-POSIX SDs
 to block SUID injection
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hyeonwoo So" <sid753855@gmail.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261224042127.500-2-sid753855@gmail.com>
References: <20261221051409.1009-1-sid753855@gmail.com>
 <20261224042127.500-1-sid753855@gmail.com>
 <20261224042127.500-2-sid753855@gmail.com>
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
Date: Thu, 24 Dec 2026 04:39:04 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] ksmbd: smb2_open() passes kuid_t/kgid_t structs to
  smb_inherit_dacl()
--

commit c09cfae96831332895536429bf56519e280f6253
Author: Hyeonwoo So <sid753855@gmail.com>

ksmbd: strip NFS mode ACEs from non-POSIX SDs to block SUID injection

This commit threads posix_ctxt through smb2_create_sd_buffer() so
non-POSIX creates strip ACCESS_ALLOWED NFS mode ACEs instead of applying
or storing them, and updates smb2_open() to pass the idmapped inode owner
and group to smb_inherit_dacl().

> diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
> index 54c955c401852..fd13ae2f1c923 100644
> --- a/fs/smb/server/smb2pdu.c
> +++ b/fs/smb/server/smb2pdu.c

[ ... ]

> @@ -5480,15 +5481,20 @@ int smb2_open(struct ksmbd_work *work)
>  		if (posix_acl_rc)
>  			ksmbd_debug(SMB, "inherit posix acl failed : %d\n", posix_acl_rc);
> =20
> -		rc =3D smb2_create_sd_buffer(work, req, &path);
> +		rc =3D smb2_create_sd_buffer(work, req, &path, posix_ctxt);
>  		if (rc && rc !=3D -ENOENT)
>  			goto err_out;
> =20
>  		if (rc =3D=3D -ENOENT) {
>  			if (test_share_config_flag(work->tcon->share_conf,
>  						   KSMBD_SHARE_FLAG_ACL_XATTR)) {
> -				rc =3D smb_inherit_dacl(conn, &path, sess->user->uid,
> -						      sess->user->gid);
> +				struct inode *inode =3D d_inode(path.dentry);
> +				kuid_t uid =3D vfsuid_into_kuid(
> +						i_uid_into_vfsuid(idmap, inode));
> +				kgid_t gid =3D vfsgid_into_kgid(
> +						i_gid_into_vfsgid(idmap, inode));
> +
> +				rc =3D smb_inherit_dacl(conn, &path, uid, gid);

[Severity: High]
Does this fail to compile because smb_inherit_dacl() takes unsigned int
uid and gid rather than kuid_t and kgid_t?

kuid_t and kgid_t are struct types, so passing them directly breaks
building ksmbd; they need to be converted with from_kuid(&init_user_ns,
uid) and from_kgid(&init_user_ns, gid).  The local inode variable also
shadows the identical inode already declared in the enclosing if (created)
block.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224042127.500-=
1-sid753855@gmail.com?part=3D1
