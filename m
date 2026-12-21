Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797876454;
	b=jn5Y3Ew5KDTN4br0GRsZLr7d2Ed3hNJUTFdi5gqubZiKUinGEW0QEv0LD0XfZE9zU8zy
	 bkaAPiHI6lcQzv8Lm3tfnRODtT4bD+Rs2bMZqxNu6B+XtG6bbqXKi2QLYtjB587uW0DGo
	 pYokc9+nDuMvO15Q1g7NkEFbjp/jV7qtUNGRsDSHEX8e+mIWzzrVXcLKOjCaYtxCNv0x7
	 6V0f6IfbrApSeLaLjgE3BnKMBckN86luxxK2+On+plpdtHn+56njGf/1iEbl57nmVxXwn
	 KS7pwPgZuBH1dlTwSUbOsErm+ce6PFKv1q8SwVP9KBVyBQGMhjV3UH5piTSrpQorY/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797876454;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=OtCso29D0TbP7bbMkMGU+PKvr9+ubtOjvJsMrg0TWhM=;
	b=fvgraHXJVmxMufm7uDH+K6DKtsf0rS8MWXUIHpH3tDkUEWV+zBMtTiT67INX5UGGv1zQ
	 dwEAETnFpSld2pYT3ULPba7nN/+b/N1E4H6mOfa9rXCKwwgJniVNooxyzgg6p+pd5b4k6
	 rKrUQ4pagXlZbgTYREQe01N/WyMsSibVZdbQvs51PipLRsLA9Jh1+HNBRM9HdMq9Q3u8J
	 +1eZyq9dBGcAgM/we1MKAY7NuXfNwTj6Fog37tKVdNnKo0QuW3OnnB+RfpXRU1as1pkyD
	 i62lbW5QBFO1Unfh3Y6dL7PuCTO+nwZ56Bsud53p8QH6WiugAA1kMjnrPosfi1TbgqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gPGd8Wpv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C236F606E111
	for <linux-cifs@vger.kernel.org>; Mon, 21 Dec 2026 18:07:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gPGd8Wpv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4798C1F000DC;
	Mon, 21 Dec 2026 18:07:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797876454;
	bh=OtCso29D0TbP7bbMkMGU+PKvr9+ubtOjvJsMrg0TWhM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gPGd8WpveY8e/O0A+CJB4TreQuQofhCzxaZCufzA6wU7muHbshYtGVQeP3J3asPPo
	 Wuwfd/kRFP+XO8vzu+bEW+aPWnFtV1+q17P1dOPi3d2E/8oecvELJW8DZzzt0gRjpJ
	 BNQCtFXtLF3US8LrGGdJpUpi2sdGUBFqiKTjj40ENK5MYXjcVCKDP+oPVVYZI5ZxtG
	 0IIFKrrVelrh306vKALjmqA6ExjbLU45mFoUA+zP2ofuY/bmmFs9DErD/qDZSGzhm2
	 Odtj43+uRc9XEqAXg7bovGS5syEeItrAX7XmzrxHJipipdzoHiIfsJmOwwKckBBC2N
	 0DSdH5fiyVuTw==
Message-ID: <sashiko-outbox-282278@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH AUTOSEL 7.3] smb: compress: relax trailing flags in
 chained decompression
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sasha Levin" <sashal@kernel.org>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261221171316.1184659-296-sashal@kernel.org>
References: <20261221171316.1184659-1-sashal@kernel.org>
 <20261221171316.1184659-296-sashal@kernel.org>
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
Date: Mon, 21 Dec 2026 18:07:33 +0000

> From: Omkar Chandorkar <gotenksIN@aospa.co>
>=20
> [ Upstream commit ee495de59cd738892acfd13b4898c205465068e5 ]
>=20
> In SMB 3.1.1, clients such as Windows 11 send chained compressed
> write requests containing multiple payload segments (for example,
> None + Pattern_V1) when transferring zero-heavy or compressible
> files.
>=20
> According to MS-SMB2 section 2.2.42.2.1, the first payload header in
> a chained compression transform MUST have SMB2_COMPRESSION_FLAG_CHAINED
> (0x0001) set. Trailing payload headers in the chain correspond to
> subsequent payloads, where the specification defines
> SMB2_COMPRESSION_FLAG_NONE (0x0000).
>=20
> [ ... ]
>=20
> Assisted-by: OpenCode:gpt-6-astra
> Signed-off-by: Omkar Chandorkar <gotenksIN@aospa.co>
> Signed-off-by: Namjae Jeon <linkinjeon@kernel.org>
> Signed-off-by: Sasha Levin <sashal@kernel.org>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221171316.1184=
659-296-sashal@kernel.org?part=3D1
