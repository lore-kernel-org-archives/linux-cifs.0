Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798853732;
	b=o/Uj6ikt3U3eIa8WuBxFDun4DNeTWAz6L9ikvc+2HPGNjy/AxvMgoQAizHQBai+zpUAw
	 S72CYNdysEAC6a9qByKYyGrNI9DzamzjOxuSC8D9FE73y0cQhFYG+j8nsEYxc/n+wiL1U
	 iPa1YiNxkbD6qV5jykuEIqGhfJuxnKryXlpjfC7COMb1hoAXUzd9kf1EtxY+t+1Lx7pQ6
	 FqhxNCUOhUIAoZASi8MLtRDoYTxMKCTtWTYTaE8chcDQPw7G/KY1GcazHF3yXbMK9A+Nr
	 sE31u3HU0cIsGcHbMYJXqpBiNzsXupOYCicli/d5D4g0/ytNzmqxGt0nzAknRs8+mgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798853732;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=OmJiyKYqgRcm+nGqdqnRx/Y9VAPrFh9h8CDomALVaxo=;
	b=mCxO0veD1F7zB9+57mDl3QRsdod5/txDOk9etDzIpJe4b7u79okfQD1Cgi5dWOr5fBfu
	 r48yFa4M3ZQep3tsFOoT7tsIEY8GKIePwKaTLJu0kVS/Ul+dteW2URHPvxtqpYSt/gBQ3
	 Wvk3E7DDFV+BqC+tCYuOmHEEaLzVQsYoSQpgbBEmz27EjWRsq9uWt4b3mK0NGGI1WTdGc
	 yys4Rth+3KR4X+OwmC6FkGUfE0bez+QcTZ8IW5j2OJsBxQeiuwEdOrqR2ug1qOXTW+na1
	 OIe9vjV2w5FWCZnO+HTcClVxLNrWChXirax0LIpfFdMqMnNfJrcTe9CKbev797JyjpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QL3Ji2Sz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF916606A684
	for <linux-cifs@vger.kernel.org>; Sat,  2 Jan 2027 01:35:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QL3Ji2Sz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 56F701F000CA;
	Sat,  2 Jan 2027 01:35:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798853732;
	bh=OmJiyKYqgRcm+nGqdqnRx/Y9VAPrFh9h8CDomALVaxo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QL3Ji2SzAVrCB7voLEiYyPrjnaGBTdselpFhpm4HnjOFXPkoPVPdC5R9NJB3pgYry
	 H0ohpOGRhc03F0AHG4/4b5yNBymx/deCX8StDOYNX7En/TYNbNoGxo1oevdkBl2n3P
	 1gsp9EY2gmDE5YhDXSFp/g786V+QlqwiIHNid1Z2AsuZWtKQ97tpS7ujSMTqYIgLmM
	 ZW32MUCQ7qfwaANQLgXx2XjpHoQmS5fBi+h6o5DRWwVa20hPg2e0ZlD1qmXOq5oAaB
	 +4adjItmloI2gqpnyGERGfu10EOn7CPz02lMfVpl/OTmoFOkiBH9D53WlI51EkUzYX
	 yAMIAedniN28g==
Message-ID: <sashiko-outbox-295126@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 6.18.y v3] ksmbd: handle encrypted compressed requests
Reply-To: sashiko-reviews@lists.linux.dev
To: "Taylor Phuong" <macncheesetay@gmail.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20270102012647.370076-1-macncheesetay@gmail.com>
References: <20270102012647.370076-1-macncheesetay@gmail.com>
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
Date: Sat, 02 Jan 2027 01:35:31 +0000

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
> [ Backport to 6.18.y: drop the decompression, because 6.18.y does not
>   support SMB2 compression. Keep struct smb2_hdr as the minimum size in
>   smb3_decrypt_req(), as a smaller payload is only valid when compressed.
>=20
>   6.18.y needs the checks without compression too:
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
76-1-macncheesetay@gmail.com?part=3D1
