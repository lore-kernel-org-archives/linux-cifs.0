Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796796638;
	b=v3OD6nOQAwwmtx7QTFthh6jnOtC/QnfePMyvAfd3C1H6sNbtrlX6LmKcYrLLg/QKBxb9
	 Dw0zUGTIrWnHT7ogJ6/PluSJ/0FrJ9gyyntaZj4nklmCJSB7+kfyHAk4hs6P2OOWFAG3S
	 taGkWx90XtYKgvXAY/gTYqDb/i4XmD0yYFqG3MqILiGnVDJgySYO7wgPA3v9BYlrjLd78
	 w9UJVE3VDfqhYyVR8AJEcCgBGTCO4aTU71uOokej1jVqftAe7epxBKr7DvecZGOSRc6nM
	 4QYCmH245EXJbS+WklrPSyfRQYGu/b1rXJ2iFw0JsIBnNStZE+WGr3TkCRaHUJ3w2kA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796796638;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=pXNaER6YMEkX/uyqBauWgzgppguUhFB5WPc2wc5xvfg=;
	b=EqRLmjQ8JCIT5o9oapChn7oP/Ockamq/ycECt2nKVeu4kl1mTgT8Em4Pitv36ZPaPUZ2
	 rMLmwBTcavyM8y5HZh4XnNjiV2eUZcKPmQOttjJz+kwusSJWezQfQFX1fWl93J0AlTuZe
	 DrPq20VJMXtDRUjBDHvwY9e9ODzh29A0hK0fYWWyPwS8TtJ3ECht8mnzzvtKexV1KkiRO
	 0XM6mc4Y0uT04Cx+A3CR66otM1+0C5mhtNlLaHS2nXNJBjJYdqECEdMAZgm9bNKFpKPGP
	 DS7RUTKucDVkGofn3grg/htCGOhVUG1IgvzQ6FkDqRWILcoDbXTQgXCY5FP4ytJuFbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JJHcahys;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44D22606A320
	for <linux-cifs@vger.kernel.org>; Wed,  9 Dec 2026 06:10:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JJHcahys
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BC4681F00936;
	Wed,  9 Dec 2026 06:10:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796796637;
	bh=pXNaER6YMEkX/uyqBauWgzgppguUhFB5WPc2wc5xvfg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JJHcahyssbBkRqDFOkGwEiuOBZS6lulgNNNrZSo6+34IbnXlbHW5RgWqtUcuLl36Y
	 ATxeeyxwb5+8oEdwfwVjr97EBaXD95sjPKGfxWQnguz3mNJyiBgQ1+wH1Oy56/fU3f
	 UKXp8DJ1SR2SnCb7rpm63Lgeacbv3TVGyhgejJPdQw2/ahLbnnyX8+WiPYHQxll7vq
	 FJGHFXjAwoE6h8Yj1xIOPIlU+oS/TsYI7uuCI0vffpzGKwsb+Ejs9eaUQvfCKWjK2X
	 UV2YTQOHuzXfR5xzuQLdcSeclWJJXyd6QjLfqzjkcA4uRpeEIe+sDSwP1lAbCWznqR
	 p4acyinrL6FdQ==
Message-ID: <sashiko-outbox-258098@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] smb: client: apply traditional oplock breaks on SMB3
 connections
Reply-To: sashiko-reviews@lists.linux.dev
To: "Peter Graham" <petegeeg@gmail.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261209054415.83c7b6001126a819@gmail.com>
References: <20261209054415.83c7b6001126a819@gmail.com>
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
Date: Wed, 09 Dec 2026 06:10:37 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] smb: client: smb3_downgrade_oplock() sets lease_granted on
  oplock breaks
--

commit 8cec07cf3477c35e81f73d3efb6542af8532cad0
Author: Peter Graham <petegeeg@gmail.com>

smb: client: apply traditional oplock breaks on SMB3 connections

This commit updates smb3_downgrade_oplock() to apply oplock breaks with
epoch 0 unconditionally without overwriting cinode->epoch.

> diff --git a/fs/smb/client/smb2ops.c b/fs/smb/client/smb2ops.c
> index 8783738a31ada..95b865f4a54af 100644
> --- a/fs/smb/client/smb2ops.c
> +++ b/fs/smb/client/smb2ops.c
> @@ -4476,9 +4476,11 @@ smb3_downgrade_oplock(struct TCP_Server_Info *serv=
er,
>  	__u16 old_epoch =3D cinode->epoch;
>  	unsigned int new_state;
> =20
> -	if (epoch > old_epoch) {
> +	/* Traditional (non-lease) oplock breaks carry no epoch (0). */
> +	if (!epoch || epoch > old_epoch) {
>  		smb21_set_oplock_level(cinode, oplock, 0, NULL);
> -		cinode->epoch =3D epoch;
> +		if (epoch)
> +			cinode->epoch =3D epoch;
>  	}
> =20
>  	new_state =3D cinode->oplock;

[Severity: Medium]
Does calling smb21_set_oplock_level() here flip cinode->lease_granted to
true on traditional oplock breaks?

smb21_set_oplock_level() sets cinode->lease_granted =3D true and only calls
smb2_set_oplock_level() if SMB2_OPLOCK_LEVEL_EXCLUSIVE is set.  Breaking a
Batch or Exclusive oplock to SMB2_OPLOCK_LEVEL_II or SMB2_OPLOCK_LEVEL_NONE
misses that check and leaves cinode->lease_granted true without leasing.

Later opens in smb2_compound_op() or smb2_query_mf_symlink() then request
SMB2_OPLOCK_LEVEL_LEASE (0xFF) with no lease create context when
SMB2_GLOBAL_CAP_LEASING is absent.  Strict servers then fail
smb2_query_mf_symlink() with -EINVAL, and ksmbd skips oplock handling.

Calling smb2_set_oplock_level() instead of smb21_set_oplock_level() when
!(server->capabilities & SMB2_GLOBAL_CAP_LEASING) or !cinode->lease_granted
would keep cinode->lease_granted false for traditional oplock breaks.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209054415.83c7=
b6001126a819@gmail.com?part=3D1
