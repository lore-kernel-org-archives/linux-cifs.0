Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797396869;
	b=n8uxaehDvxL1lfekm+JraSAt/oS/5WnFvhCjTpFKQi9DEubPUWCxQ4qCNV8OS2tbBSVI
	 cDiHzGpXvEq+16IWd+WwLeTeK8saaGUimfS36pg/Gnux6Fb7Lgc66gQASonZzAONMcWXv
	 lB2c0+nn+vIQzk17LNKoKCEwzzmxXupXToZGNv7Ugk85vNVzQg4CPW8ULeKn1/1A8OWin
	 Smg4HE1kt7iaopRXeIlEJpaW7yz9JU6IFqYozLh/QZsYRCupC/7Sh/bAk9XKyZ9YHh5Zf
	 ffJUzPkz0DhsrSPHKs625dgdenceMTn9YwDQx8Pbz+N/FRhATohTf8CUB67wheLxWhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797396869;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=jGH6NCH6MT13NcoF/9Uq4set+cf0jEdd3dPTM5yudM0=;
	b=bGmmzgTNSixUrwZIMy05M3zo+DOp1y+zxvWJEMH8zvXa61UX999oO0c3CH20s414CYAA
	 zOGa/Eedkukk97jq97mf1UxwUuUv4WIc8F5kMLsfjQmgBodaIRIIVi3dNXcpyHxOODJH6
	 XpSPOH7QWdROxKoDjpedqBdSJlHmMEkPmS0ikrDeVID4M5BG1fOUdMQwTpq/BqhKSUWsQ
	 0HGwSzVdxdsFESBURQQJOZup0Q5o1WND94lIqoZrFZM8Xpvi4Sty8nmlTknux5MMAEmsR
	 K7SzMONCxyjiQBRK5W9g6ekOyTyYqKnPsfMSJy5HB9MpHqNT6f4DeYOJo4P9uLcAbig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TYtIO8SQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4D86606A31D
	for <linux-cifs@vger.kernel.org>; Wed, 16 Dec 2026 04:54:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TYtIO8SQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6D9851F00936;
	Wed, 16 Dec 2026 04:54:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797396869;
	bh=jGH6NCH6MT13NcoF/9Uq4set+cf0jEdd3dPTM5yudM0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TYtIO8SQ5qKoBKrMr0lhoxCWaH8vsyFk5U759TiMftXr18NlQRB888fboPqQJDIsP
	 c4Ew0h8ZygX5jvWfh1yDsjQ+CeP40/+vvVIQDqsD8sfa1orI2K/tbdtwXO+jzMIFBK
	 5BmeSaTci1VNdztaMzwaty+afqaWcSRkq/Q+klKCgwyWA88IjPwu+/tN0NhDkyCP17
	 nWXgWsMdhYtDnlOV6H+40Flh3nOj5dZ0Z6cKZvNQyppZ4pICpt5qikjIGtR7LCG7La
	 rXY795m9/ENrN+/naKNMb5mXYIwX2wmnsJyoNQkJR3JVCUwNwo+dWpCIBDJ9Bs7lIL
	 +3Rd6KDxtLeZw==
Message-ID: <sashiko-outbox-272111@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH RESEND 15/29] ksmbd: exclude ACL xattrs from SMB2 EA
 queries and sets
Reply-To: sashiko-reviews@lists.linux.dev
To: ChenXiaoSong <chen.xiaosong@linux.dev>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261216044020.NS7eQIYcDyi0jWIfWU4YqjlMzRxuYujx0FWz-XaZxOU@z>
References: <cover.1797337087.git.tanze@kylinos.cn>
 <20261216044020.NS7eQIYcDyi0jWIfWU4YqjlMzRxuYujx0FWz-XaZxOU@z>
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
Date: Wed, 16 Dec 2026 04:54:29 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] ksmbd: ksmbd_is_acl_xattr() denylist misses non-POSIX
  filesystem ACL xattrs
--

commit 404d135de4ea093fd6e510e35e1501390f8c1ef6
Author: Ze Tan <tanze@kylinos.cn>

ksmbd: exclude ACL xattrs from SMB2 EA queries and sets

This commit adds ksmbd_is_acl_xattr() to reject POSIX and XFS ACL xattr
names in SMB2 EA queries and sets and omit them from EA enumeration.

> diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
> index a7714971c5b21..ea189f60bec48 100644
> --- a/fs/smb/server/smb2pdu.c
> +++ b/fs/smb/server/smb2pdu.c
> @@ -3756,6 +3756,24 @@ static bool ksmbd_is_private_xattr(const char *nam=
e, size_t name_len)
>  		!strncasecmp(name, XATTR_NAME_STREAM, XATTR_NAME_STREAM_LEN);
>  }
> =20
> +static bool ksmbd_is_acl_xattr(const char *name, size_t name_len)
> +{
> +	if (name_len =3D=3D XATTR_NAME_POSIX_ACL_ACCESS_LEN &&
> +	    !memcmp(name, XATTR_NAME_POSIX_ACL_ACCESS, name_len))
> +		return true;
> +
> +	if (name_len =3D=3D XATTR_NAME_POSIX_ACL_DEFAULT_LEN &&
> +	    !memcmp(name, XATTR_NAME_POSIX_ACL_DEFAULT, name_len))
> +		return true;
> +
> +	if (name_len =3D=3D XATTR_NAME_XFS_ACL_FILE_LEN &&
> +	    !memcmp(name, XATTR_NAME_XFS_ACL_FILE, name_len))
> +		return true;
> +
> +	return name_len =3D=3D XATTR_NAME_XFS_ACL_DEFAULT_LEN &&
> +		!memcmp(name, XATTR_NAME_XFS_ACL_DEFAULT, name_len);
> +}
> +

[Severity: High]
Does this four-name denylist let non-POSIX filesystem ACL and
security-descriptor xattrs through smb2_set_ea() and smb2_get_ea()?

On an ntfs3-backed share, a POSIX v2 client can write system.ntfs_security
with only FILE_WRITE_EA access, bypassing FILE_WRITE_DAC checks.

xattr_permission() in fs/xattr.c returns 0 for all system.* xattrs, and
ntfs_setxattr() updates std->security_id without owner or capability checks,
so an unprivileged remote client can overwrite a file's on-disk security
descriptor.

NFSv4 ACL xattrs (system.nfs4_acl, system.nfs4_dacl, system.nfs4_sacl) also
bypass ksmbd_is_acl_xattr(), staying visible in EA enumeration and
accessible with only FILE_READ_EA or FILE_WRITE_EA.

Excluding the entire system.* namespace alongside the XFS trusted.SGI_ACL_*
names, or restricting namespaced EAs to an explicit safe allowlist, would
keep filesystem-internal ACL xattrs out of the EA path.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216044006.VPVQ=
LxpsST65r7VJlvhaIw2EBxgopvfRtiy2MboG_CI@z?part=3D15
