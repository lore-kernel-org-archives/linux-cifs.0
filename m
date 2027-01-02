Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798853667;
	b=Gt1oQzoTYhXchEdFDcl268UnxaWxfI4bvhOgoQVrDrgkW/2mkjdBzO1Lk2eRZ1YtkI5u
	 3NvdWl4lycuisDLENp1S3FamdPWsx4Z2SlrXv+uIP77MO5xipit2olijaRmIG6zVn6zla
	 rjhftTuRGu5y13BJ08NXDZvm8I+1AJ+b+aM/93qRDdC+EN3gpd+/KLECBmh1/J214EADW
	 XS/WGr980R2RPsYKlm12OAe/p2NhoUjhdp7Vmq4Pd1wyQa1m0c5efj/574HzlvI2yHDUU
	 A28UzKBFiIov0jgX3sNRpg/XiB1D7fTxvk33ocjG5ec3L2+tnytblHplclSpQfM04Pw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798853667;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=TQUlkSyE6swDcgOPkOdtk8C8WIIY2kig97vijREWrCU=;
	b=PTuUJumGMLSKtLsh7Tl715TqSv8z4CIUGxviOh4mAVmHwf423VOVP3pe/jN6TT45b0uD
	 evtLBb60uSDaoVqlk4+y4eaICyMLp2LYoLsxXlb+xOGu3C3pW/0RQewVX2UdG/ko7iD/Q
	 pHzy3Lg6KzMYR/j2NiFLBPyPSv+3f43D2P8k5OVgASm4EKUYPTvmIBgSbZQKTfCi4WleN
	 AHjtowxSc7BbN0bv2e0426ApZ8faWd5vFIMBVRow7yVu22GQ+G3FW25cQchhB3KJKE60f
	 1OWGmYnpyUqmPLihre30F1WrF2FRxt6ivFuDGS+zqZWlk3+8S0JTEvj1Se1PvAsK6Bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HKZqZeOC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BF6D606A31F
	for <linux-cifs@vger.kernel.org>; Sat,  2 Jan 2027 01:34:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HKZqZeOC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F07751F000C4;
	Sat,  2 Jan 2027 01:34:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798853667;
	bh=TQUlkSyE6swDcgOPkOdtk8C8WIIY2kig97vijREWrCU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HKZqZeOCzywIMSr8UVGvHkg/AG9sQLmwyV1a84xMVyokruLxcwLANUi2ltNSBNGMA
	 m93WVyXDg7UFyjSbpAn/vktxgmZ4/Y7HXpA7xAiH2nefWczlu/W7G2/cYYmYuS6VI4
	 0aAJLMO8huM513gR2xA10qjc2zmGMFlMfd0sHkEAvsGjppDIch/vLGx4Ehf8XRdVt4
	 LF4O2nvvfBbhuRlZ9YbVa3ZI3nzt20D8ag401lGmO+/gVzFPXUaF8k1QLT4TYu9fHk
	 9vYhA+9LxgmPHKg8+cuiGk65JYolEbQ653WOdAangd9gYZcwCcc+B+IsN1sqUvSB9N
	 QJZEeMsUXWiqg==
Message-ID: <sashiko-outbox-295124@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 6.1.y v3] ksmbd: handle encrypted compressed requests
Reply-To: sashiko-reviews@lists.linux.dev
To: "Taylor Phuong" <macncheesetay@gmail.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20270102012647.370076-4-macncheesetay@gmail.com>
References: <20270102012647.370076-4-macncheesetay@gmail.com>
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
Date: Sat, 02 Jan 2027 01:34:26 +0000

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
> [ ... ]
>   so it is handled as an SMB2 request with unchecked offsets and lengths,
>   and ksmbd reads past the request buffer.
>=20
>   An AI tool was used to help make and test this backport. ]
> Signed-off-by: Taylor Phuong <macncheesetay@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270102012647.3700=
76-4-macncheesetay@gmail.com?part=3D1
