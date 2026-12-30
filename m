Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.147
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798653591;
	b=FVUpIaWk2GQnBOuE3JTDqRakjCJnyWmEFL2VNlvVMA35TJxyUY8eIGuPgnzY6fjOUPbm
	 4IXObl46WC2dS/5taMmOjAcIboJpL/ywh7QGdquu6PGop3QSv1Qz6FPlHOqeLHrcuHsy+
	 NK1eASU9lFdlIUHQaGMcYZA4zjSwH9U2F3Fw8ppM+fNrYpxWPgRMAY+2ch+U+oV5FiJKZ
	 sMbXdGN2tNwkL/O2ZVG9Awefv8GdphThCpQt+g8NllMbsMmexEPywdOPUupdJNVMAjmNE
	 bnkv0DiyNhsymfBgnA0wZ3aUOoY+B6fgriDoj9DUKhzLoZaLJjPm87ctLl/YG/BYeJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798653591;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=sQUip7OcjA4KoUwFmJGXz511eVz0iXMNK8Fs7c6jGLs=;
	b=f4dOp8qyFbWHiBFTHUWC84AV2iJaLTKYqgjQqS5YfaNKJZ5AjUGUWfIzyxDyF6ZRNH/j
	 uuJYgTZX2RQHdngCwOBMXPccECFUxzL7PrphdrDB7F/DoUugIicH7BnXNWxsCszjxFxw8
	 XRIYACE5ua0YCzQZEHpmvUGqGLFJnxcUH2S6pebZewWAGFgOATHxy58BR2r8nE6y9Xsqd
	 dEnwPFMlbWux8KicezH4uTL25g6Cy9xgCCQ7bu+ijFmp5lG/FrVyx5fJVudSYSRen3x6I
	 IBVPyW3bFI/crtrhpTXgT9HbSWjaIOMPUovnNnwrmkQy60ffCqU5UlbeRuh7SGeJ1qA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fastmail.org;
	spf=pass smtp.mailfrom=fastmail.org;
	dkim=pass header.d=fastmail.org header.i=@fastmail.org header.a=rsa-sha256 header.s=fm1 header.b="Z/0noYLT";
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=279bEnbu;
	arc=none smtp.remote-ip=103.168.172.147
Received: from fout-a4-smtp.messagingengine.com (fout-a4-smtp.messagingengine.com [103.168.172.147])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CEEF606A683
	for <linux-cifs@vger.kernel.org>; Wed, 30 Dec 2026 17:59:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3CEEF606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fastmail.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fastmail.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fastmail.org header.i=@fastmail.org header.a=rsa-sha256 header.s=fm1 header.b=Z/0noYLT;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=279bEnbu
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfout.phl.internal (Postfix) with ESMTP id 72299EC0476
	for <linux-cifs@vger.kernel.org>; Wed, 30 Dec 2026 12:59:45 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-02.internal (MEProxy); Wed, 30 Dec 2026 12:59:45 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fastmail.org; h=
	cc:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm1; t=1798653585; x=
	1798739985; bh=sQUip7OcjA4KoUwFmJGXz511eVz0iXMNK8Fs7c6jGLs=; b=Z
	/0noYLTIFsRGiJzwo1sn5GLVaRfygAjNRFLPJ88Y9xzxtVe702CEetN39YdShovS
	I1zzgXiGri3JuWbHY7+4DSQf3giOhYPbOG+gV4HXXfWUfd0WBt49mCLr6/ViyZTI
	L6cux66bCDgNrWmj/fuOIh91J64cbMMQfKCIT0terC2hU5hS7EQf5BgDbU0zYjRo
	ETR0xeM2tSMO3ajN3ugHEzWgtwglKq/dC8a0pgnCZA6cikspqa9mclgJliJ4WPwP
	ieDPP601L7DmKBc61adHGU4D0s4/ToLFkVkaMWujsPRPynPG7Yrv+ZyduvLSEN9y
	hj6b4XiyCTYDCh20mGkEA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm1; t=1798653585; x=1798739985; bh=s
	QUip7OcjA4KoUwFmJGXz511eVz0iXMNK8Fs7c6jGLs=; b=279bEnbuV9Sq67LqV
	++fdYCbne+IDe7stS84NHtlVXOLOiHY/pSI83hWn19PW6S2GzCSiH0ZTLPVNydq4
	76QBJjbsN77tZsGLYumc2G0d7cWC9cJAAA7RDrClxq/rY32Kb4IWYo4fQj8d9YAg
	o5htLipq1FlvZSsns0Fnsgli0lk00iTHHHcx8t2W+6wnLYh1sJJ3Ck7QSLCH/qn+
	URPFf6k33iNgyuYlMmPJM9pwsG+AJY2viRQmsIMCLsmHr8s9iwbc4s6AyTJWV5BR
	gWhDi+CSX0gSB8xbWSZvFsm3P+OpwRNd5UcnJaG8KwIKBHc07sqhDduDZygKlgXY
	YIcWQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=fastmail.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1798653585; d=fastmail.org;
	mf=PGljYkBmYXN0bWFpbC5vcmc+;
	rt=PGxpbnV4LWNpZnNAdmdlci5rZXJuZWwub3JnPg==;
	s=fm1:rsa-sha256:LjrtOgCXxDCi8ZI4hh9xk/8Y3cKnxxgTBDTOL83Zdu1EcOR
	4NB0HwbNzMoBZvgW+ctrhv5E18MWGtswdEQ0GWHyuCFuhUQOb9dVsKwN4vd7AdXW
	IYo8vztKxycR3we54fqQi6l/Rtt45lf4Oj0z/hkbvLx17Xh94eK17KQt1AcBmEU8
	rmIAxtHn2yiTsswrNIxrt4dlKA0gRQ+EpPaGSQes/GkJiL1jGb2Ce9R91vjIQ/pF
	OFn01FC6wnILblBfq29Ae4yM0Qk5t4lW4e845zNU7ZyJXluUxcDS1cZpAbOki6lw
	ba1dYoe3jcmyyP8JA/nuHH77NzPvO9kMZUnhGwA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:qq5JPYWBU3ikMCJbS0eiKUhdUFoRXrVgoedcwVGhkcc=:sQUip7OcjA4KoUwFmJGXz511eVz0iXMNK8Fs7c6jGLs=;
X-ME-Sender: <xms:kEY1a75aOp9flcNbQDL7OYDcVKWdauGY0ipbOQD9Fho0cL4t8GH2gg>
    <xme:kEY1a6PGdIjbVD78hSSx8RbDJn6otkfF_3TUB8010Db1YX7c9fYCkWCLFx2b7q6ru
    PG8vrUgLF_EoZS5EUbMA8ZFIT__pYL4BuaILERhXrZEwQD-B_T5YxE>
X-ME-Received: <xmr:kEY1a5vU6OK5OVv-gc6dVPMAYjRXyrDhh3vHwC3lcycSkb-VT6QmO4XNdY6OcRnh>
X-ME-Proxy-Cause: dmFkZTGEkj6fKpMB2JmxFBEuDdug8p0UBst2Zgt6fgz7n2I4pCT4euBdM1piD0292yGvsS
    pTRZ40kCwGNGU/QCyY37AbemI9isGY6zudsnDgM0OYDJsIlJ0SPrfYM/EXeq1fYmXSlv8Q
    OVIqxbsviZMo80SdY5b4IYro5cxFRrAZIrsvKuJxeYNFiXoc1xJzVnGjJgpW14XMRn/lQG
    bheW7pizeEV5hXhX0U9MrMF5eHybFc6QiOAB+lvy3WMA6+jYS/gE0aOsxLXC6ao/YmZ1qL
    kye3SwYqg1tY6RzP+17K2671wfnACCSq7P4++ZXFjeGY6TKdAk9nP2xmgVvo1OEmfsWkI3
    jtpuq735VEdkU9UFd1QglevOeqLOViwD397aOvjOhf5/U9o+d/x8qHAIKZoupgDvwWOd0L
    BDZeQmhraYe3OxJRVmOOkBVOjWnrYUJeVoZZd3ylpGk/BDPHZb5nZgS2iXAjMKyOYMO8FN
    OpynULRA10pD0iwPf/BeynXrDwcreElKEcreYy9o07e6r2bj5pmcnN0B/OBVxZWU2h5rDs
    +OJSS+Upr+hgiPw39T7FlqAYG5cZdyozphZHsuF7xHbhu+d1NP4N+PCebP/jw8OZxsUVlk
    kme68mmFX4HrO9IhfelDkSJ0bQ9ZmRJRfTLANVXab+akJB7AcBN28DV9AinA
X-ME-Proxy: <xmx:kEY1a9bmOcSJQyVxbB6vdujYwMGhQ2DLbWQfVxcPUbY6Rrcc_q9PWA>
    <xmx:kEY1a7wDXAGxPNxpM9EU__eBxPBagnVvPFsyKONKfBvfc04mRsWx7g>
    <xmx:kEY1a1iDprel3qVldjn2VLJjIElxdBu_VoZsWR1uAnH5B4glnAnOFQ>
    <xmx:kEY1a3nYShy0Tga9B34FHpc2yEh5gBarqycpujsCwplM77O-OBI9bg>
    <xmx:kUY1a8XSKs2AuJlPk_wTthHgfl85Sahj9GdEWeN19gnOlCMwDZWvZ-Ge>
Feedback-ID: ib53e4b78:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 30 Dec 2026 12:59:43 -0500 (EST)
From: Ian Bridges <icb@fastmail.org>
To: sashiko-reviews@lists.linux.dev
Cc: Namjae Jeon <linkinjeon@kernel.org>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>,
	linux-cifs@vger.kernel.org
Subject: Re: [PATCH] ksmbd: report whether a named stream was created
Date: Wed, 30 Dec 2026 11:59:37 -0600
Message-ID: <20261230175937.869878-1-icb@fastmail.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <sashiko-outbox-293124@kernel.org>
References: <sashiko-outbox-293124@kernel.org>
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

> Can file_info still stay FILE_CREATED when a concurrent open wins creation of
> the named stream?

The finding is correct. I'll send a v2 shortly.

Ian
