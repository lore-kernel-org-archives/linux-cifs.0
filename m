Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797601154;
	b=kTrt2/b6uC+1vrOaVuovmrVn1+jICw26U6ZnMdZx0o6MYlJ/t0ajhqkTPaUve47TiQeu
	 zQttMhbbq6gJCuR1LSgVegNhtxbGc96Ar04hZYlQBuNj7ifuEqPnJjzEAsq5A6N4yk7QE
	 kZcrn9WtQQfA2o66IhmVzU7zvjja2RFgk+C0ME6Ca7wCO98tnCQnWh3VWhKZhax464G//
	 g5ETxt+irkayhe+UkQ71LR6UwsQA2XHcuQ4Fgn1RQ2hub6GuCMGBdSUHnUtKx0vi+G3mN
	 YXHDnI/qIkiLFZewxe/EDogcIkywHrmSo5ux+dGwx/Cq3ThXa2NmaEwOD6/qHVo572w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797601154;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ekr2kIfZyh4QNTnxwf8X6b1GrTxdTjwf0TtB2AQdDoE=;
	b=Fp9Gg4nVcbc14exjVZgSlJiOVaUIB+8/EeXRXbx8iyFRoz7Kigk2DPe9i8VFIq1U31O9
	 /Gnwj42bMkqH1p4LuO5344n5mxjXkglTJdzR1ShydfwOZd5uDsSQejOd/qxiZkIHwv0QF
	 afGR7MTKPZvCD9I2KFU3wj5t73RmTeKPZ99cuDpuPYGpx76Cb8pP4cDL1vpfv4Pokh3ns
	 01sK6ZF3/Y2g8enNf+9hMZLEvRHguR5M0y2qKYNTFXkZFfYw9iWsDeNqnfVd4i4Rxqb1x
	 TqMhc2HDp331PXAjVbPfnb1dyU9iw8UuEEZbC2gX2qEqXWKXPMQUBACZJm0lcDiH3tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GJjrvotp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4986C606A337
	for <linux-cifs@vger.kernel.org>; Fri, 18 Dec 2026 13:39:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GJjrvotp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D28F71F000E4;
	Fri, 18 Dec 2026 13:39:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797601153;
	bh=ekr2kIfZyh4QNTnxwf8X6b1GrTxdTjwf0TtB2AQdDoE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GJjrvotplGLd1KtjlIdJLaMDwkH/tJWJYDELEd0LsWPKce953bFbe0BFCDWGY1Zkp
	 kHFXI9RjhagHRyN2YAownrLHUeqvBoYv7d0lNUb6oM+CObFLLBGPz4s9OdCBnrjIy9
	 bouBnb9T4gUif0r5fEUfixEzwdFUhVcfq97gE45UXubTOYPK50c+CU1w9RRMDKJZlf
	 PfGL4e6oNIGbGWAwct8kIXu7chKY3zE/I6N8K6997eTaxS2/EanQOfQWFAiwZt17An
	 v20FYU155SOfZEFrzCQKWjKxv0tT6m+vNi9qMzKmv9JHT02xR/iBPoc+QIXJnYBzng
	 P8WUHVlVtnM9A==
Message-ID: <sashiko-outbox-277804@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 6.1.y] smb: client: use a counter for the nonce of
 encrypted messages
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sasha Levin" <sashal@kernel.org>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261218131918.2880362-1-sashal@kernel.org>
References: <2026121651-gargle-moneyless-4220@gregkh>
 <20261218131918.2880362-1-sashal@kernel.org>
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
Date: Fri, 18 Dec 2026 13:39:13 +0000

> From: Stefan Metzmacher <metze@samba.org>
>=20
> [ Upstream commit 00f21240b7d35885ecc74437232e56523e04ad3f ]
>=20
> The nonce of an encrypted message must not be used for any other
> encrypted message within the session (MS-SMB2 3.1.4.3).
> fill_transform_hdr() filled it with random bytes, which only makes a
> collision unlikely: with 11 random bytes for AES-CCM and 12 for AES-GCM
> the probability of a collision after n messages is about n^2 / 2^89 or
> n^2 / 2^97. But with AES-CCM and AES-GCM a reused nonce reveals the XOR
> of the two plaintexts and, for AES-GCM, the authentication key, which
> allows forging messages.
>=20
> Like Samba, use a 64-bit counter of the session for the first 8 bytes
> of the nonce, followed by random bits chosen when the session is
> [ ... ]
> Signed-off-by: Stefan Metzmacher <metze@samba.org>
> Reviewed-by: Namjae Jeon <linkinjeon@kernel.org>
> Signed-off-by: Paulo Alcantara <pc@manguebit.org>
> [ sashal: Inlined the upstream nonce-generation helper into fill_transfor=
m_hdr(). ]
> Signed-off-by: Sasha Levin <sashal@kernel.org>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218131918.2880=
362-1-sashal@kernel.org?part=3D1
