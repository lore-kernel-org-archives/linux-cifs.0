Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796937299;
	b=5brNvM+RniJe9Y6HauLbJt63/rSjEDpd5S63TMNCKldFLr1Y3OxAfp7wtrFVZO3WZRmm
	 LCHlMACLa+V8EIsRi7BLpG4yOwfRtQva7rO/QT/YPSDl2f4X23OYC/Z4yLb4WVnFptOtU
	 ZWqN95OWVXSOfI+HBICs8buv3yimHIiZizluUemVqYuIzeyatvfGgzDCPEAjdty4dD8AX
	 Ky9CF45rkNGjWEs5RG9vS1m8bN2mUrLIn3oB/iGwkyorBQVeQ8777euKd6tKIHh0i5raY
	 QXFnIZjV3kZzlhxKMg0KnuSaVJBPvM2FFWswkIY4SKlP9f9tJU+6ftm958nA6xcc3IQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796937299;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=FsbadxeZqtWWfjELGQ0qRlgMQ+t3rkDj8l8Wuy5hyqU=;
	b=CVEqwaLBHhH9ZCXcVh7FgcniPIYyyUU5Kd/zCcTzR+ZEORXgTAMZntIMLvoH0xiioAg2
	 u/nDGD4SB/LF1jzEdroO1TPMyjygOWGXItzmVP4nHtp7qsZoLeMOMtOclmN2tP3yk8D1T
	 e4S3kTwLKs+z6Zj16+SuYp7G2E1jwrC9+aEA1L3htkEqYKev9ujuUHLmI666gHQub/o9o
	 4dx96+V4OlGA/XClssVNW2M5FoyOUslRVAKlpYofIcdvAvPa8mvSML+8esVpb4vsqRDg5
	 QZO9bAt1Kvsr+spolGgLEsKmtC4EoUHZOjk0SrJojlMPhudV1kyTA6Cr4TfTh+79gpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="j3PPK//j";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A2F8606A31D
	for <linux-cifs@vger.kernel.org>; Thu, 10 Dec 2026 21:14:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j3PPK//j
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 908D41F0092B;
	Thu, 10 Dec 2026 21:14:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796937298;
	bh=FsbadxeZqtWWfjELGQ0qRlgMQ+t3rkDj8l8Wuy5hyqU=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=j3PPK//jtIVXzbap/ZUqqJrBDEspJTi0bMdIeDVDR6JKjTyuEhyNmX/7QzAARrDT7
	 NYCcrdVSL39Ljw21ErfVxiGBpjzuPnRdz4wnBOQnowojSN/84e9sV/ELC7qOqTp+/Q
	 2QGU1UC/xC9ah2PCHSK1xgm/CSpqkRcLkYaq+oomeAP9bZr/Tl/5gWE5UF8Zgfijbr
	 Sh2JTqHkGhlAblTZJHYKilTkp2kTDVsmOhSljre0v+oyDyoiOi/X/kaCblgkSo58OH
	 ca+sD5A97d0P9IY+jw9bVKD15YKfT0Tcp89VK6R1PKQDwn3lKrBlB5AdBNpOKV2/DX
	 S3QAbF2rQUp5Q==
Message-ID: <sashiko-outbox-262079@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/5] smb: client: byte-range lock and strict write
 fixes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Paulo Alcantara" <pc@manguebit.org>, linux-cifs@vger.kernel.org
In-Reply-To: <20261210205204.811155-1-pc@manguebit.org>
References: <20261210205204.811155-1-pc@manguebit.org>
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
Date: Thu, 10 Dec 2026 21:14:58 +0000

Sashiko has finished reviewing this 5-patch series:

- Patches 2, 3, and 5: no issues found.
- Patch 1 ("smb: client: send non-cached strict writes directly..."): 4
  potential issues (2 High, 2 Medium)
- Patch 4 ("smb: client: drop the byte-range lock if the VFS rej..."): 4
  potential issues (4 Medium)

Detailed reviews have been sent as separate replies to patches 1 and 4.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210205204.8111=
55-1-pc@manguebit.org
