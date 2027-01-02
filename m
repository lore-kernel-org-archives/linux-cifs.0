Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798853647;
	b=NZTGVJ5b3AYcPGaAa/L9UcQA+1s5PRTR6kX8v2Iz0fzlFzKpSmoRS3pf0sT7PiTAMfvZ
	 J78qzEzN7TRY44ASI3lcDfi2xhhoBUT31bwSu16jKamecpsr3N5W/gt54HUg4TDd2pJ1a
	 3d+zUiKkRh75MKV465su1IMNr7fJU3jxJDwco0jVPdEfWBMu6P1fYLNm5WI8BI8fco4St
	 84wb1AMzGSlT8hWtzaK74HBszEvao+GILKVPy/TcH4X3gJl9/SjN6SVApbixNx2dlUkV3
	 PfYfaGlLmFM0YV5fKS8yoHTcbWiUbapgMHIT1xsA4oY3qVUHiHFo3YwLk2BDB2Y5UyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798853647;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=5K8gwWRBu8/dc4l9dhJFIuZ1GXJmF2cxVx6Ve9ibNQ8=;
	b=bKu3saesAbIZmQRIPn5iNgwdW5adrTphPh1Vu6uSTj/0d5sKKtR22AmAwA+CpYcMloKj
	 OXwHqETgWsco7hFcln7zZGKj0DC3lsHbkAqB/njMRMiAVEMy4tz3VeTLIror28coH7N2E
	 Q5krsm+jyOuDpctACJotYPspB59RUAeb7VcgKMLi0n6uX4QXZKlXaZD3EHRT9hoxpqChE
	 sQdIB6/xE4pT3ydw1ftOiE5bIv2+W1z/mWTPKrt5uJjQf9lo+hCuuuz0KiM44Q7syVvE0
	 63O/+IYMMJHv6ImddTxDe1wypW1c6XuilXvPJcpNRop22RzIFB6oUtHt0AbZ255tEOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XJ3PkXsR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA18C606A31F
	for <linux-cifs@vger.kernel.org>; Sat,  2 Jan 2027 01:34:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XJ3PkXsR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6824F1F000C4;
	Sat,  2 Jan 2027 01:34:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798853646;
	bh=5K8gwWRBu8/dc4l9dhJFIuZ1GXJmF2cxVx6Ve9ibNQ8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XJ3PkXsR3Tlw/iMdbnLEWCIHxkIt9dhJn5zbiHSZS2fTnFlihHtOSLrD6wo0+GDr5
	 He3pqW02NUWN6AYec6Dyg63Ta0vOClpFuaoFqpZd0TnnDbxznuBH10ZrYWLTH6z5iJ
	 kJGVQSMyy6bsDgXX0ZN5byzSxXm3Riql1mQfqUsUtgMQzqDBVZJro1j1Y/x+RLfk40
	 6A/fTj7HeELkYx+XEcV1rI8IdMVi7vAdnlyRm2AI/Mxr3PMbAvwzpuPt7IZsYd01s3
	 rgl++6FSmTwfKWqHDXyaF4YUhMEXuz+ubOM+bhgKWAMU+jBaSOqJI1WKBDyFpiUJaP
	 3zVE82MHlLMaQ==
Message-ID: <sashiko-outbox-295123@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 6.12.y v3] ksmbd: handle encrypted compressed requests
Reply-To: sashiko-reviews@lists.linux.dev
To: "Taylor Phuong" <macncheesetay@gmail.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20270102012647.370076-2-macncheesetay@gmail.com>
References: <20270102012647.370076-2-macncheesetay@gmail.com>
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
Date: Sat, 02 Jan 2027 01:34:04 +0000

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
> [ Backport to 6.12.y: drop the decompression, because 6.12.y does not
>   support SMB2 compression. Keep struct smb2_hdr as the minimum size in
>   smb3_decrypt_req(), as a smaller payload is only valid when compressed.
>=20
>   6.12.y needs the checks without compression too:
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
76-2-macncheesetay@gmail.com?part=3D1
