Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798853693;
	b=Mt8VQ69X8J20mi/gkCYwfu4COc1B7VrjXqD306zxikUl9JodMDN0EOrjghUQ75KMcsXs
	 yUIruFKfxEbeDQsfpKgDFMYGLiYDhhvUk1Krsx65Mn6H2xc7jiV1o1XK07NXfiWWeSDFx
	 Bso6PA5tZuWwtvvBTjUJRTBGW0Ecco9e+2bYidMiW+ESFRzogmHGx+Yq/yWz0XmghcMEO
	 N+1/itM6ZF2vQ0WwaYLE4/E3y6qEmk7R/TO50LQxt2uWmPTbNk3zfEQNX7jIrqxAk3hF0
	 C9FrZ/vHhOF5yO+5CrG8EsnrhKwhtpPsV9uOIVLYEQmSUA/mw4XMUhKh5ot015OiLtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798853693;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=KyHOl2pD4tsbM2I6nrHGU0yaLItlwz3bMhfLCl6JNIk=;
	b=bxrrO3ykHvBGFs4ga7B0nwoHyukhaxmL48PMJPl+mEwH9F2oYRbGG1D/C6Mbb3FGOqgn
	 ad2n2u07q1oXzu5+yiakmO6r/q+MY22iDRc6CNJAE4ziYcceVdZ+3U60tCcx7bWXWf06I
	 +KrVZd9kfAquqsYSFjbUraQsZ5Qt+wvOg2fridtOixRhsPKxZBAsWLYuOL3e9B3Cx8vZ4
	 5wXejny0phVrNJ79yx2BW2695QsNelAPDLLoQRoRPhSkmVdQTxpnYehJUJtFHYVd7i7GH
	 alT4ifyeIIsV+4ItEOikIkqe02cMzjaiqd62p/FynU97wiYhGR8Sh4P/Siuyet745Vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HmxBtGiH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0166E606A31F
	for <linux-cifs@vger.kernel.org>; Sat,  2 Jan 2027 01:34:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HmxBtGiH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8850F1F000C4;
	Sat,  2 Jan 2027 01:34:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798853692;
	bh=KyHOl2pD4tsbM2I6nrHGU0yaLItlwz3bMhfLCl6JNIk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HmxBtGiHLAASMfPPz7jrYMYYzm/TREV955br1RzAeWG+EGT9/TKoYi31/U9ogca27
	 18zQicUwh/5hkzQqYaSMDGaqcKnsthjNXHbOqWkOk+tG6hjxNGz0eFMHsZS5RbSjwK
	 ZFZrYhnXPnKuT5Uv5Eyzzu3TdmG2NKAPJMgcJs/xSTltQ0xgi6dSP16o98Dw5r6Fwj
	 jJO8JlgWgAObAzTtd6Ip9XCRACJ8l2tDNLJTv0LkOsTk9Lw2ZfeA5ABKO6moRatQtp
	 MGV1xYOEyypkfBxrHinHj+JKWchnpI6RqpNEgO3bsaPxbudTPQ7SXuueTjrsaKp14i
	 Gj5/lX9WharRw==
Message-ID: <sashiko-outbox-295125@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 6.6.y v3] ksmbd: handle encrypted compressed requests
Reply-To: sashiko-reviews@lists.linux.dev
To: "Taylor Phuong" <macncheesetay@gmail.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20270102012647.370076-3-macncheesetay@gmail.com>
References: <20270102012647.370076-3-macncheesetay@gmail.com>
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
Date: Sat, 02 Jan 2027 01:34:52 +0000

> From: Namjae Jeon <linkinjeon@kernel.org>
>=20
> [ Upstream commit 6639b6928ba22dd6750ff3c6f6de77715cf46d50 ]
>=20
> SMB3 permits a message to be compressed before it is encrypted. After
> decrypting such a request, ksmbd must trim the AEAD tag using
> OriginalMessageSize, decompress the nested compression transform, and
> validate the resulting SMB2 PDU.
>=20
> Share the decompression helper between the connection receive path and
> the post-decryption work path so unencrypted and encrypted compressed
> requests follow the same validation.
>=20
> Fixes: a08de24c2b85 ("ksmbd: negotiate and decode SMB2 compression")
> Signed-off-by: Namjae Jeon <linkinjeon@kernel.org>
> [ Backport to 6.6.y: drop the decompression, because 6.6.y does not suppo=
rt
>   SMB2 compression. Keep struct smb2_hdr as the minimum size in
>   smb3_decrypt_req(), as a smaller payload is only valid when compressed.
>=20
>   6.6.y needs the checks without compression too:
>   ksmbd_verify_smb_message() accepts an SMB1 NEGOTIATE header without
>   validating the message. Inside an encrypted message nothing refuses it,
>   so it is handled as an SMB2 request with unchecked offsets and lengths,
>   and ksmbd reads past the request buffer.
>=20
>   An AI tool was used to help make and test this backport. ]
> Signed-off-by: Taylor Phuong <macncheesetay@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270102012647.3700=
76-3-macncheesetay@gmail.com?part=3D1
