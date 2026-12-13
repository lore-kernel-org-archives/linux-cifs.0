Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797180495;
	b=KdLZ7C0ecXpO0mbzvo8vLw7yK/Zy0R1ARZ0UZKG6rwJqAp/MhNPLSuuO4uJJChVg2hzB
	 XfM/8CHY21FUSzuSHPlOsvjyZtziCpP48mQgyLvADcNh2CxvQu7JF/Yc8O1LHlICLUN4C
	 s6d9bJqESgtERYn2ntWzHSUPj9mvd1EykdOWZsXfeDXqyTatsHw3hXkveGaGj0xKZahkj
	 6ukbHqwzrBB59B2Y9NP3dKhOHmus0MN8ZuZHNvPLawfenzGN3zfA0bdzEnLKwEf8l2eoQ
	 UPPrik2HriDfb0uCNwkthKTTYLRU+9ICALsYt53HUOgVWk1ylFpuGXQBFv0LAUX6PjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797180495;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=OodMtG5NUFY4yBVgkm0wRHuvu2LXAvGaQsP52T1znAY=;
	b=MBhiuTdH5SMrFyOxUH6GI5Qc7EE8sIpPdtt65wKxGFjxBZlctKeFpHEMnQkWkeChltu9
	 cRAecJjgR0qVpce2Ois4gdZRTxE8YDY3OoB0HDA407UKfeJqsDAMVqJnr9ysrChGP235h
	 A6Cugt0d0864bU3bLGDCYWsP2jlnzru6CRFtV7K/c513bRGnM7h2M8iAK3y0i59TFgbxX
	 M3tnO6IiM+0PG4h/JMXcdf0BNF+qp5IG41fLkzoN4nS3i6zU2N+OwEZjDX0oou0pT4sM1
	 nc9NcONzaeGd+CjtILb7GL2+KFr/8knZ0jmoJ4XIRPZuHFnA4xPnJkWCsGxw+n/K9Kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JvMcWMSh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AD67606A329
	for <linux-cifs@vger.kernel.org>; Sun, 13 Dec 2026 16:48:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JvMcWMSh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4104B1F01563;
	Sun, 13 Dec 2026 16:48:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797180495;
	bh=OodMtG5NUFY4yBVgkm0wRHuvu2LXAvGaQsP52T1znAY=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=JvMcWMShzBtGnZHKq/XYu1quwRJ9XxfdGGBd4HwOfV5PUqx8VRdDMYD1HHSOuMfcF
	 6Zv91W0tTyDYLEDqQG/kGMgoQ5VO1kc4WOdsraefxf8Q5/3S6HGiQLHPqpj/1YXEWk
	 cH3QU2mlJeI2TLgTKyeiIqM19Y1mEVU8KFrXsrBRis/tuay4TxeM5PAGp4ZSXQ4tV+
	 ZfLYeGRwzMqmCDymlDLOfekIjU31WKXGdGYB86y0TYsphOq30rX+C0CiKsClIlMO7b
	 boHggpHfcD8n/Z6u43jkUO/rOTD1EIOQEWSuMa8Nt/q5XSGLf814olxvieRzUJ4UQM
	 P0AHrd6t7k16g==
Message-ID: <sashiko-outbox-266986@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 00/12] smb: client: byte-range lock and strict write
 fixes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Paulo Alcantara" <pc@manguebit.org>, linux-cifs@vger.kernel.org
In-Reply-To: <20261213161520.1603884-1-pc@manguebit.org>
References: <20261213161520.1603884-1-pc@manguebit.org>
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
Date: Sun, 13 Dec 2026 16:48:14 +0000

Sashiko has finished reviewing this 12-patch series:

- Patches 1, 2, 4, 5, 7, and 9: no issues found.
- Patch 3 ("netfs: Serialise unbuffered O_APPEND writes"): 1 potential
  issue (1 Medium)
- Patch 6 ("smb: client: copy signed unbuffered writes before se..."): 2
  potential issues (1 High, 1 Low)
- Patch 8 ("smb: client: match byte-range unlocks by lock owner"): 1
  potential issue (1 Medium)
- Patch 10 ("smb: client: add byte-range locks to the list before..."):
  3 potential issues (2 Medium, 1 Low)
- Patch 11 ("smb: client: drop the byte-range lock if the VFS rej..."):
  6 potential issues (1 High, 5 Medium)
- Patch 12 ("smb: client: don't drop own exclusive lock when test..."):
  4 potential issues (1 High, 3 Medium)

Detailed reviews have been sent as separate replies to patches 3, 6, 8,
and 10-12.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213161520.1603=
884-1-pc@manguebit.org
