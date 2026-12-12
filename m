Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797087867;
	b=FA+9HsPnD0fn9SBCsukK4q9X8JHriwQiP8OTzg5E+Y4b+iM4bw1fOikGVxLPsPODJbfY
	 hd8jpWTh1wWVkFxFzep0vyIi/BJYVqcothSwNaDiISlXn+fRuG35mjEl+io28dGPeuT3K
	 pz9edg2sYdW/FV4ireTvQipAAhGhUJ1JSsM++ONyz5zRAAPDpn72VxBHVEOZzOOMOUYd5
	 XmF6dBw2ycj1b6fQVBJPOv2KNnoEuJrUirDH0RK65M3CTHMGeu5ksKaK/ewdIU/N4q6Ql
	 09RPbX/7Mm9m0mt5vjcFVjeeaIH0xRqXlj9Eg1bym1GPAcS2lYj/oQSfJ2BE3Y5eFng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797087867;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=wWpBF9D4gr/1fAtDvUhJuN8iI8ISNj8n/vPbvVDuc7M=;
	b=coCmFwGpqlepWCtphPQWHjjP4Fd8g1tJECbS0lTScJUhbFzIvQW3FOl3J8sXosVObDa1
	 oup+DCfrHTlJ7yUIoR0qXb7JbCtbEqyq2fee3SypfgnoLtBL4qDo74HmQqK1DIO1eQ7VG
	 M4eJ9Rdcul/W8zSpXV3gKtCRaQlo6eZJhyAbeHoMByrdy3sjtJa7mC17a3yJaXebMLYnN
	 24VGp+B/qPb+j3AtDTY/N7AXe1N8yHaD2pTKtADXYIsEbpKRijX3SoCrcVqz/tzOGYqOS
	 /Z4+9MIH/3xoFLSHzIdHer1T3/2kiwYBhtJ6bMHL3kVY0xqDytqxVcWtj0n9Wy8MtdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ru4Hhk2C;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BE67606A31A
	for <linux-cifs@vger.kernel.org>; Sat, 12 Dec 2026 15:04:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ru4Hhk2C
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 83BF21F00936;
	Sat, 12 Dec 2026 15:04:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797087866;
	bh=wWpBF9D4gr/1fAtDvUhJuN8iI8ISNj8n/vPbvVDuc7M=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Ru4Hhk2CUqV9OTRC0mCx4UmmV8gjV11K/beQv4roDYzR+38YQbxSHUG9zkkMTEOQr
	 U4ZU02mA9mwUqvnDX6Us7KoUyV1btoHs76/GqG1GArqUrihvvbAGyUgZRwNF/tKZgy
	 aie1WijCSX3WFHkWJqgQQhP8OWur8m8JFyKqiW7maaAnzrMG6lveyjauQiwYBzZ5CA
	 xrYIxGL0EsBpmJcDshK/IWGPDOsJZDndtN9/TxRGFlqm8gtiOTcfNitHxz+xaUv7Lf
	 y7lm6Yq03OzOnuTvmw/L6PFtlwidSM+M4Gyi2zUBX0fNwHAxkxJ2j4Tegh0qyt32FA
	 aPMbZ3A9toKpw==
Message-ID: <sashiko-outbox-265696@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/4] ksmbd: enforce SMB3 session protection policy
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hang Nan" <nanx95726@gmail.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261212144119.40247-1-nanx95726@gmail.com>
References: <20261212144119.40247-1-nanx95726@gmail.com>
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
Date: Sat, 12 Dec 2026 15:04:26 +0000

Sashiko has finished reviewing this 4-patch series:

- Patch 3: no issues found.
- Patch 1 ("ksmbd: enforce mandatory encryption and keep require..."): 3
  potential issues (3 Medium)
- Patch 2 ("ksmbd: deny sessions without negotiated encryption w..."): 4
  potential issues (1 Medium, 3 Low)
- Patch 4 ("ksmbd: use the full session key for AES-256 encrypti..."): 1
  potential issue (1 Medium)

Detailed reviews have been sent as separate replies to patches 1, 2, and
4.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212144119.4024=
7-1-nanx95726@gmail.com
