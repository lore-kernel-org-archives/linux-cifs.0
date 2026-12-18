Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797595294;
	b=GWH5Oo8YEixKmWdnam/OAwx1t2sS6VCVdfLW1pz2umwNq9Ee2B+qGqbr8Wl1Ggf0LQEF
	 7TSrIxpHVR65adE1v779OO1tYusJtxndpquL+B2EwyLGA6Fbw7v16XXegdBfuU2JvmyLl
	 g9AvEVbOoDcLPme5+ffUsoU3nSiG/6vF4R3Yj1urSYN2dch4u20rN20f0qzCTtfLb73by
	 Kl0t/W5F/4Auz+TB3c5+MGph38ZQ5FE2yXl5gzq1v2B0iXxkoLmZrtuTIEoo2uoPUvbVa
	 8yaxM5tU80KhL3xSL3PIC3FcTJvaq3y5xi7d4x2gf2hw7JCd74qvzCMlurp5c0KwBVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797595294;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=r9H1qFH1ehh8OtffYkHJZ2/5mH4tS5qphtNUwO/Sogc=;
	b=CGiDAsvry7X0y6Rmajot+k1cmBJMZwGPUNNYz8OcPUyxz4UWtjsMVmbEGwjAzw9CW5CM
	 bsLZz4sn79+jO41Li9wZOSUYTB3npEUI5ZZZKrnjeGDRvHhgUzG7VM6W7q509jwD8fWHy
	 BScMmVpT5ZFREz4cp+ju+huIqbB1fyI6uZsqTScRBTQ+EmjUz5rGlWdSFI9nUfGOn4R5x
	 77hDnPuLdSdqn6WFK7hmCrKcdT+eb+Yjf1KKDvq8TVGUFsLO5IbvC6OCh/QywxViIb43n
	 8J1t8D6uGUEvWON0HYDsdtbgudfUFPik97mFG/56+oYOqqeO4KQYsRVgIFE17BJOcfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PA4hKaS3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65CBE606A32D
	for <linux-cifs@vger.kernel.org>; Fri, 18 Dec 2026 12:01:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PA4hKaS3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DD9751F000DD;
	Fri, 18 Dec 2026 12:01:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797595294;
	bh=r9H1qFH1ehh8OtffYkHJZ2/5mH4tS5qphtNUwO/Sogc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PA4hKaS3wB8/+8oPva57bRRYsmAYbx6LmBQlDR+bpkMlOG2x0faoPMq/v0eMMzcQq
	 6ez22TZ2xhoodwHvbhs9XCEf/e5oOFcXYOEMcuwEeUh6ZQud1f0ebqhvhenxIxIqVC
	 SR/WbpDcuCT+ESrodLjhc/mYEiVA1gWFTnpuK3RzdIf8D7Vy2D5GTjuyYbvRmTiBYR
	 6mtZ8MW9Ig7l3847YPsXQyJNGtE9FF0sYXHO62LZL2EcMerVygr11nnu+AsmWbpif2
	 8Y3Qa8SswFoQBJdwMOgO0er005XUK4nKXFjfr3DHjB5d2HqVCRyW9s1vIYp1NUnhn1
	 OjCQc7BqTteIg==
Message-ID: <sashiko-outbox-277532@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 6.18.y] smb: smbdirect: give back the send credit if
 waiting for a recv credit fails
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sasha Levin" <sashal@kernel.org>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261218115558.2621618-1-sashal@kernel.org>
References: <2026121623-worried-hertz-2dc1@gregkh>
 <20261218115558.2621618-1-sashal@kernel.org>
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
Date: Fri, 18 Dec 2026 12:01:33 +0000

> From: Stefan Metzmacher <metze@samba.org>
>=20
> [ Upstream commit c432ba0c7cfc60f36d26cb1740158b309b73ce0a ]
>=20
> If smbdirect_connection_send_single_iter() got the last send credit
> and has no recv credits to grant, it waits for the refill work or for
> the peer to grant new credits. If that wait failed, it jumped to
> credit_failed, which only gives back the local credit, so the send
> credit it already took was lost.
>=20
> As it was the last send credit, sc->send_io.credits.count stays at 0,
> so every following send waits until the connection is torn down,
> e.g. by the keepalive timeout.
>=20
> Jump to alloc_failed instead, which also gives back the send credit.
> [ ... ]
> Reviewed-by: Paulo Alcantara <pc@manguebit.org>
> Signed-off-by: Stefan Metzmacher <metze@samba.org>
> Signed-off-by: Namjae Jeon <linkinjeon@kernel.org>
> [ sashal: Adapted the shared SMB Direct change to separate client and ser=
ver implementations using their existing cleanup labels. ]
> Signed-off-by: Sasha Levin <sashal@kernel.org>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218115558.2621=
618-1-sashal@kernel.org?part=3D1
