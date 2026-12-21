Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797882635;
	b=ueJ6ObFAvknEprIQA10VKrAya7nuqdFd2kZ/WNo6iXTrnSjgDQ6N/14YYfiRb4NrI3aY
	 aNzG8jtM7+gRuaAzafEDeKXAyn9HQIz2zAkwbuwnDb7ooUrNZtXX1m+yq1NIs9PMWxgB4
	 b5y4/bsXsYmNX5q6CUrSNjWcJunv6ujLo5DnC6K3rvaVywZAmv8lC203ojHkaGKy0pBZm
	 xZIEKLZRHFNCvZYZ+ggKvUU/1UEDqCB/Dn+XTYC5SPYfd+dzX0iFrVyQbmcMT7MuKAPzi
	 VLWNrQyfaMTzbr4k/FcJAoSFLvYDyV4FwWBkV3k9N/14CdTfNhkNsq2dL53f1L/xs6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797882635;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=HlW+FZ10wWvLjxJiTefuZ8x4QvD8komiQwVHF3IL0fI=;
	b=eHbWiyQLqTeJtf4dIx63nbE4kBcMYN+K4ovEOl2qKby6+hMZJt6dhHRxap57/XT4lOLQ
	 EJd15V/M7IYP8vTqzkHLe1LRXmTHOwZNXEVIrb8Li1lDkBEEiRz5hDPPH9kPasNqiCcGa
	 SdyGhSP+cq/L7hR/s12OcZTA4eaxSydG8dm6wSbS/kGBnbluefvWMUujJbOE5sgYlTYuA
	 pNcpfGOhoN/RqM52BZuqi8zwDKXLONya+GXVeO8AGC/Tvxl8tkSVk8e1JOo7gV/WvwNfG
	 IDSPaxjG4p8xpxPeBl1tK5RlRuJ08xKRkuk9L6Ur3wGJAvKgXvpLqCPkwLBEW23UWpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DY0IPmp5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B2AA606A31A
	for <linux-cifs@vger.kernel.org>; Mon, 21 Dec 2026 19:50:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DY0IPmp5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C96181F000D9;
	Mon, 21 Dec 2026 19:50:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797882634;
	bh=HlW+FZ10wWvLjxJiTefuZ8x4QvD8komiQwVHF3IL0fI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DY0IPmp5chCLEI09L8BHLob2V4W+2RAU/aNcERje1tLLDpxWuvlKU3w5qOPtAFWbd
	 xLfQNyiV2uBL3Db+kjSmdpahsFUzOgGTqnULNEXvQ7mHQM8ZQsDIK7KSc/oUIKencf
	 uxYrkGkFPMmIqeAWbkLwnPdcYKoKWAyD+Gm6QPeHenrmPAtKYfxr8QEF+niE8/njcq
	 DdYeh95eSnaw7lPJc3kY6pn04eOWoBRdqba8pHyZzJOuodnewawCJu+dmIiD5seFk4
	 WGOh5+9D7WxRTtaxXJlvf8leEqNC28ExOSCYmNZILs2Bgq9OHxuDl2VZAKdYBj3jNP
	 5jTbFcrcJFAnA==
Message-ID: <sashiko-outbox-283043@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH AUTOSEL 7.3] smb/server: support compound fid in notify
 requests
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sasha Levin" <sashal@kernel.org>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261221171316.1184659-1013-sashal@kernel.org>
References: <20261221171316.1184659-1-sashal@kernel.org>
 <20261221171316.1184659-1013-sashal@kernel.org>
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
Date: Mon, 21 Dec 2026 19:50:34 +0000

> From: ChenXiaoSong <chenxiaosong@kylinos.cn>
>=20
> [ Upstream commit 6a382d59995175136639bf502fd53050e45d5400 ]
>=20
> A Windows client can send a compound request containing:
>=20
>   Create Request, File: <share>; Notify Request
>=20
> The Notify Request uses FFFF...FFFF as the compound FID.
>=20
> Signed-off-by: ChenXiaoSong <chenxiaosong@kylinos.cn>
> Signed-off-by: Namjae Jeon <linkinjeon@kernel.org>
> Signed-off-by: Sasha Levin <sashal@kernel.org>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221171316.1184=
659-1013-sashal@kernel.org?part=3D1
