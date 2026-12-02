Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.150
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796253945;
	b=BEE/LOQ56ttS7itLGXZU9weC3ufjYYMe67STGO92PEibbF1bR3uM1fd6HAkzFWOEt01N
	 VowwxShdPFPndaV0Ld1xMhbPg5c3kGZYGxaxTk2lUQZdPazWfxxA+jjexF1Bey2gtr/7t
	 v0hGhKZuys/dymEra9OXu/Cw8QRz7LX3oUcRQ62l8YjLDwiptZmID3Ur2zOlMg84AnkHr
	 5d8pFhkLURJVASGJPRXEF/VEJtGqbKvfdRVYkc0/3+5Oujwd4KtQN/GWUzQo9bBDS4vK4
	 uCOcTOhOyMI+g0i18Ch0oTEFz2+lIvJO9vsnASLXbbFfc3bAEOr4etlSXRwIKRCv7NA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796253945;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=hdvSSIlGPLYUUsPN9asgSfPZc/YKKMnderKJt5oMk/A=;
	b=Vlq1BK5Wr78c0fjRQVfiv1TI3nHnkShhJ96OV2OYvJfe/QRO0D8q6qFpWhilTBf1uXmV
	 gfUYwuv+fqcVkl57g8vvmXp/eqjZOyFr9HSoj5tQODaFcHRrlDmWxAcnkK0Hyoqr0/Jh+
	 H1iGHLzFd1jt20lo90SDnX6Bn5D0S3dYqFia1qkZ62vX85QKLPkzfYe7T/2+6eFkMw6/e
	 bNw1KUEiKkxkY+ABbDNim1vUO7IDYWLHd4ZhgkoahFmrj+BqfoHHxoLosLQbyugijuChY
	 aLARQeaqyCuxGNruS62AQvOjDB5AIk0SLbCcc5bEpK/fez1465bYzwQM62pP0RU4VEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fastmail.org;
	spf=pass smtp.mailfrom=fastmail.org;
	dkim=pass header.d=fastmail.org header.i=@fastmail.org header.a=rsa-sha256 header.s=fm3 header.b=IDicjHEF;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=SJvdOb9L;
	arc=none smtp.remote-ip=202.12.124.150
Received: from fout-b7-smtp.messagingengine.com (fout-b7-smtp.messagingengine.com [202.12.124.150])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE02B606A322
	for <linux-cifs@vger.kernel.org>; Wed,  2 Dec 2026 23:25:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE02B606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fastmail.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fastmail.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fastmail.org header.i=@fastmail.org header.a=rsa-sha256 header.s=fm3 header.b=IDicjHEF;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=SJvdOb9L
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
	by mailfout.stl.internal (Postfix) with ESMTP id BC57D1D001C2
	for <linux-cifs@vger.kernel.org>; Wed,  2 Dec 2026 18:25:43 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-05.internal (MEProxy); Wed, 02 Dec 2026 18:25:43 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fastmail.org; h=
	cc:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm3; t=1796253942; x=
	1796340342; bh=hdvSSIlGPLYUUsPN9asgSfPZc/YKKMnderKJt5oMk/A=; b=I
	DicjHEFNCe369dGgTp+ll7dVOrOw+atuRYQWKNjr6p5yeoiLZJsFgVm885mAYLF3
	z3H2CXQHnHdJ3KT/6ykGjuk9qRIefXDX7nau4uTHNPINPeHR6+sJseXLGIpZQv9D
	DZqmXsN/SU+dJpJgEpJD0JKPScUAKQw5VX+4KwVNq7ovCfAJ5Lhmy7EFekFkSPWW
	u9Pb3cWNSYhRj1o6DakxIVB8u1orV9b76sylmpr1I+2xTLpBbdUAZ7lnvUnTzUxY
	qLE9toYpAl3MvsAzlRSgla3Y0JPVFI+WiuDBWF/Gz5vpWkJGBfgaYKHzdgclko1U
	RJ14ECMksXfATNA5Ga2Ng==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm3; t=1796253942; x=1796340342; bh=h
	dvSSIlGPLYUUsPN9asgSfPZc/YKKMnderKJt5oMk/A=; b=SJvdOb9LRLmkj9fji
	/gHsHqNcj0yw3nxgJCiOtZSxVvf7bKwgaE2yoauVK+gVRmBUrJ5vl2FmnYaAlW2g
	XLorTM3x0wWwjx+6M7qzTz61suUyElY8/ij+X13dvx667p9G4OvH3Ao3PGFrkwvX
	gA5Hq5PipuDk3UeZkIFoviQa31Ozv/2EYQmNa+niwcBsZ7tX/ZnaQd/5UgZqd4PX
	vrTBBT/Kjjb4ekdFx3eYCMpa8szK6TY6qnFSeNqwhXYSL/YORxP+dSRIZQsuyEv9
	/Wxg0fH0z8Ij3rQngFW1JMvCHYsfTXJ2seNbdJNAGJh2XuYl6J3/wK3P5b0yUwsr
	b7+VQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=fastmail.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796253942; d=fastmail.org;
	mf=PGljYkBmYXN0bWFpbC5vcmc+;
	rt=PGxpbnV4LWNpZnNAdmdlci5rZXJuZWwub3JnPg==;
	s=fm3:rsa-sha256:ttSKToAl5UyeR2/q6cfe70DrTKmQGJsVcYuLsnAItpbcQG+
	R8XDqxhdyI6QIyfRpzzZk0ApVGCEfjzT9ooJF+IaUNPEZZV5CMOJiFHjwgItIZwg
	pKNXQDcLxJGxxqr2uuLq5Hw4YoyTW0WLzvUdlYlOHKMo+S9VoQ75e14HanXZDf6S
	qvlf4N/f91TxwmFbLp1SuIyJobdyHHz/QbXJn2XF7QyXxXOHDw3Jd4nxDcz6UBvT
	FS2of4xjHeGYs9YttCmZkQl8e8BzK+mngGS8xpQOn8ckrVCtSw8W+wMxeqRnQfFV
	7TexMm+ej7mAleVxYXzvoq8vzyBmhBH3DuUCtaw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:tVoZLO86YCCVPYjiuKWn+8PZUvSx26PzDBIjBUxMGkc=:hdvSSIlGPLYUUsPN9asgSfPZc/YKKMnderKJt5oMk/A=;
X-ME-Sender: <xms:9qgQa3xq45CuQo-kHWr0Iifo0JKIBF_2x7C8cdi0HzqL17tcQbh2Mg>
    <xme:9qgQa5TcuCmo_ojWjE-P1sAhmuB0bThis1F0nki1ybBzpJNLcIf-OuNiBWFwEqeEe
    xRom7MmCiHE4CTLzV-e5wJlWx-iy3ogYaty5ZJvitGdLxnm69isMik>
X-ME-Received: <xmr:9qgQa39xkbLcftkRY_qPOLEtt8-aBmCUItJcyDvisxXcw-rgA3N0BJ-aQm1KgTXp>
X-ME-Proxy-Cause: dmFkZTGNl1cOQc9lAt9rRKuPjQn5q8Mz5gderN5qkbrJi+muktH1feXKWOvTGmwIvlLwcP
    ORHMx+9mkCFRiGSdQtcaquWA0Hd9VRQL7s03/XYa7V0ZYvFZvKVufxqKwHJOxLOUNmzPUA
    9Q6dkLy3+SFbGtilOumbE30gjh3+5FPoV6z8wnSqD7lO4zuMmHcUtzULKv+Nc4LSoBqJKT
    hd9LrDhX9ABvEvLeTQxpbmVaoxSq03pOMuiz8PGV75R4lDRCZ8y82GnL08jqCMBElmg8pL
    fs6VCom7mstZ8GU7IbaGVwL0sQ0WG6bilDXTr81AFVe9FYV5E5hUJMyxMPFUHy+i2hj4Qe
    qcKgsHjFLY5SFObdp2IJ0RS+P5dUbYr7lwA8R9Jp133fOwTr00MZ+MV3OTm8AzeeIzlTU/
    epBgRgmhznXTQsJqR+oh6zdGp+OTCGXTMXNMQBln3U12KLurr1cWh2ie+UPpuKHfFo8ohq
    n+CsLeaKiVzDAYjSuRFRubfSTV3w5VRRhgqwRcm5tvUVJ3WST5uw1/GaM9k0ewWfDIDeUS
    tDAVLmk2+guSRg8KtnvNZVff4E3sLWXMw/ItXbM9ztDR09yr/RWeH+QOCqxMP94+3Y2gCh
    062siUKPHXUDk//MUF3ux65QVL/eymb7R+/VbkX/y6BgOsUkZ2D2d1Bos+Fw
X-ME-Proxy: <xmx:9qgQa_tqsVeMb8DZtFK9ZKHBdZ-4Ewt1DzfdAaW9k6ulrEq3yuLPFA>
    <xmx:9qgQa3Nfz4jiFbY70udffMaSk2zX7nfk8WbCwRAWn2WAhq8xJ5ljsQ>
    <xmx:9qgQa0jWxHqXMmexKzXc9XL6dC5xbg7IKr6fR5ppDEHe_xP5XsWfYg>
    <xmx:9qgQa57B0Z-IwA_FScEp4bLZdEetqIlQ7BjeTa72LR8kFzJPz4BXSQ>
    <xmx:9qgQa-Fq0lqbDS5I20-l8xrmoINqJn9gGCTMFZk8MpX45klWMQrCNblG>
Feedback-ID: ib53e4b78:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 2 Dec 2026 18:25:41 -0500 (EST)
From: Ian Bridges <icb@fastmail.org>
To: andreas@aclaesson.com
Cc: linkinjeon@kernel.org,
	senozhatsky@chromium.org,
	tom@talpey.com,
	chenxiaosong@chenxiaosong.com,
	linux-cifs@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Ian Bridges <icb@fastmail.org>
Subject: Re: [PATCH v2] ksmbd: build a response when the connection state stops a request
Date: Wed,  2 Dec 2026 17:25:35 -0600
Message-ID: <20261202232535.2582601-1-icb@fastmail.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261202-ksmbd-conn-state-rsp-v2-1-055ed29234dd@aclaesson.com>
References: <20261202-ksmbd-conn-state-rsp-v2-1-055ed29234dd@aclaesson.com>
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

I tested this on ksmbd-for-next 030c481c019b on x86_64 with KASAN,
with the same probes as for v1. A signed compound of a blocked LOCK and
a NEGOTIATE was stopped by a SESSION_SETUP with the PreviousSessionId
of its session. Without the patch the warning appeared and the LOCK
response carried a wrong status and a signature that did not verify.
With the patch no warning appeared. The LOCK response was signed and
verified, and an unsigned STATUS_CONNECTION_DISCONNECTED response
followed it. The same held when the stopped NEGOTIATE had a forged
signature, and when it had a CreditCharge of 65535. With the second
NEGOTIATE trigger no warning appeared either. smbtorture gives the same
results as on the base, and KASAN reported nothing.

Reviewed-by: Ian Bridges <icb@fastmail.org>
Tested-by: Ian Bridges <icb@fastmail.org>
