Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796928953;
	b=Yo14BezBfOcyNCbD5SUiR8cHUHiokZAGsqKUH7PHpzHD7/+IfspKkT2rk4Zox2EFr1XZ
	 DZZd+A0kHfNwZsZdsLOQoUMN6ev0AS05AqKnVEvG5vtagRodT6MwAWOobSj/fBZVHV/R2
	 H3tDPBTkw1bqSou+yOL1Qu98NF9BwcjJuL6FK1EEwYGsLA368ZOl5ZxqbsmxK3kiIACVN
	 D/QJQUlKjEAa+fbmWivyuYfOGfHJvW7fL4N88zRizuKEx45bey3clGRBchg+dS8X9mOC+
	 mwmIC7tfRpi5NeHHxKcqj20QfpOYwbEZsOuF/4Tg6k4DkzCtFiVdqDIWv0riJ/SZVoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796928953;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=4154jC2uzQHEwnPp6jIsQbFt2K5gEMrLAMSyV1/eSBk=;
	b=Aa4ykohifcoNc6SSPU72nJiLty/UOvNOkjD9mebw0VEhI9LiSkE0XV98aTwAhs8ra+XC
	 +v7S86auTKoJeW0KlAAtu7p6GACKg4owo7tykCBVSKpevc40t+aAu90yk/9io7ClFRPQP
	 kJF3XRbB8svxZzQfzgD8RTNYE+pe2L+/D9uvp++t85Ds4aPVOc4kKvJlePc+ZjkMWHLbX
	 GiEuv6oQNDBYMtxT2nj9mCniafJNDA7lHDZgAbpKabhpBEAgCpT0k04Y+Yv47o9ktkXVk
	 J2y5zzpQEhM2Ykui7bH8NC/RRaYHhsqBv5XGBcSHXPorcTQZ6delrUpAhE9ZEeTj2LQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eywQnTyk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 480FE606A325
	for <linux-cifs@vger.kernel.org>; Thu, 10 Dec 2026 18:55:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eywQnTyk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D966A1F0092B;
	Thu, 10 Dec 2026 18:55:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796928953;
	bh=4154jC2uzQHEwnPp6jIsQbFt2K5gEMrLAMSyV1/eSBk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=eywQnTykvroB8aXiYt04TMnCk5d51qoo7HQFJSwfKRJUVPbu0FuhW2pQyqrxEOAM8
	 rY+2lDrlGhxPj4ZORb1uFdGApGbVx32xMwz7BZkyCFwDLsuPCPyu+RS3LJqf78XDNj
	 ywUxjql9N9vq6E5ezfNNXOUcH2jL+LvatfVn6S9ytctH9bH3SiZibipcGGL3TVEGet
	 32hQr6e969yiF0/LKM1ITlzShvhl8v65FF10Npkb+BPlUfwDwQRJg3kZkt0rjRGpeo
	 10SCcvKeMf2R0nCScleWzowcc1NJsSMklVFifgSkreJ8+WFJhdew5JEybMOIYLcWSr
	 f9PiIcj2ZiJKg==
Message-ID: <sashiko-outbox-261881@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ksmbd: do not match Authenticated Users for guests
 asking for MAXIMUM_ALLOWED
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hasan Flayyih Abdullah" <fleyah33x@gmail.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261210184233.287-1-fleyah33x@gmail.com>
References: <20261210184233.287-1-fleyah33x@gmail.com>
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
Date: Thu, 10 Dec 2026 18:55:52 +0000

> smb_check_perm_dacl() matches the Authenticated Users SID for every
> session when an open asks for MAXIMUM_ALLOWED:
>=20
> 	bool authusers =3D authenticated || open_max;
>=20
> Commit 20bed0d6ff62 ("ksmbd: evaluate the DACL in order for explicit
> access requests") stopped guest and anonymous sessions from matching
> Authenticated Users, because guests could read files granted only to
> Authenticated Users. That holds for explicit requests only. A guest that
> puts MAXIMUM_ALLOWED in DesiredAccess still gets the rights of an
> Authenticated Users ACE.
>=20
> With a share that has "guest ok =3D yes" and "map to guest =3D bad user",
> and a file whose DACL is owner full access plus S-1-5-11
> FILE_GENERIC_READ, set by the owner over SMB:
>=20
>   guest, DesiredAccess FILE_READ_DATA  -> STATUS_ACCESS_DENIED
>   guest, DesiredAccess MAXIMUM_ALLOWED -> open succeeds, READ returns
>                                           the file content
>   guest, MAXIMUM_ALLOWED on a file with
>   only the owner ACE                   -> STATUS_ACCESS_DENIED
>=20
> Match Authenticated Users only for authenticated sessions, whatever the
> request.
>=20
> Fixes: cc2f133e80eb ("ksmbd: fix maximum allowed access checks")
> Signed-off-by: Hasan Flayyih Abdullah <fleyah33x@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210184233.287-=
1-fleyah33x@gmail.com?part=3D1
