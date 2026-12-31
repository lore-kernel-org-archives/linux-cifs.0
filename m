Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.149
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798683104;
	b=22m07Nbm38suj0dL5nNP9l+94+CpGQnOdYL7xfpiLV+aBIFX2o5fj+ii/vGik6IMkJHw
	 3U/ipLbmjNmws6HY2s9LDURACGCfdbRzwCnV7beFnSZGJQYL/IP42t0Ju7U02MN8nDVXC
	 pfCh6iUahQBeVG9VPuQ8641QxTr0hYtrIGpqSToRGPLHX54k0mY5sbDF6I4cShZxZiua1
	 /CnmZIThNgdCsX7ZnY6cHDPju34YUTYysIMppbZ1SKgu4fal2OOK86lWaiDQgr0HX9jyu
	 x0ukmV8xPXQKQp4yrerAUj8vEXgh1WWCbIXgXZIebB4DMkfsC0Om9PuXezEOoaFgusA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798683104;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=FqQqNuRCfROIvm4Xs0tzZIJjHSmtSP/FdtLXDdg71HY=;
	b=eLQd5E5LpQ4z9qH316fqZMT6NVl+h7dqK5NjOIhbla3CRvNm4baRoltwne97sFTMvsFO
	 rGAd/pAkLNxoY8IVX38HhgYZldANg0TAQsAR0nR0xgKRh8rHlofFKHrljLysUDpEv7L6/
	 CjblHyU4O20U8UUUnHkqWW+2ToODnLjR82QBmXKNXO1pWrJaU+IxW12CPzHPHuyrtMuK3
	 e+Jq2g+lf3DvkNC6VLwx9rYio+kAIZYNhozPEbzQEvwCPW8LTemlcV1MZzU+I1pRgcHxU
	 I97wjs3TzavMJiFhrgwLs0tHiLo6nDVA1Wyw7+/PXDd/hd+pUU2UReHwmpLwz+HhJAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fastmail.org;
	spf=pass smtp.mailfrom=fastmail.org;
	dkim=pass header.d=fastmail.org header.i=@fastmail.org header.a=rsa-sha256 header.s=fm1 header.b=MslkZA0T;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=qOTrELDI;
	arc=none smtp.remote-ip=202.12.124.149
Received: from fout-b6-smtp.messagingengine.com (fout-b6-smtp.messagingengine.com [202.12.124.149])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A866606A683
	for <linux-cifs@vger.kernel.org>; Thu, 31 Dec 2026 02:11:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A866606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fastmail.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fastmail.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fastmail.org header.i=@fastmail.org header.a=rsa-sha256 header.s=fm1 header.b=MslkZA0T;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=qOTrELDI
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfout.stl.internal (Postfix) with ESMTP id 20CFA1D00134
	for <linux-cifs@vger.kernel.org>; Wed, 30 Dec 2026 21:11:43 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-02.internal (MEProxy); Wed, 30 Dec 2026 21:11:43 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fastmail.org; h=
	cc:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm1; t=1798683102; x=
	1798769502; bh=FqQqNuRCfROIvm4Xs0tzZIJjHSmtSP/FdtLXDdg71HY=; b=M
	slkZA0TxGe9LtD2keTuJvDX6cr+xG4bbbw+UMeZAuw5WwZjpIQPecUS2t+Rf6bz9
	19H83TA6yDuffIT/GhRsLUd3goD2I5pAPcARoR2/VygwPNjq4SjE60ZObO9x8Mc6
	FDCAov/23NMH3fWY7JN0fheF6juVDaPL6t+cw9Dzewfy6VgotzBemDuycBbmdSQf
	Y3SU0jjAyPqUWVoSD0KdNi/J2nGa3wahffHH5WHQhE1Fixc0w5oA1tAA61Kz9lTC
	Pu1c60Xpu9ajHuMcUuhJ3fQd6IqEtrK15SDjewgNHTO3CUV1MOcp857vOGzGawT3
	o0qYo7+walu0r1P01/d0g==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm1; t=1798683102; x=1798769502; bh=F
	qQqNuRCfROIvm4Xs0tzZIJjHSmtSP/FdtLXDdg71HY=; b=qOTrELDIyLO5jHq9d
	1vLlD9nfoKS1RGcJvAG80wGwqiAnJJ8H+oOhj8PjgQbDziI8XxXWFwd+VM7CjAX2
	5gsajWVJKtL3YKINanbL3Y9jm/5/vO6TOQ/o7BSea/Ul1IXUGdUiuWXaw+Y31Oob
	bSwIlZ99RIobpiWIpTsYqxjq1kCtJBthOar+E23UwRIvhY+IwS5AQ5rUK/x6ZYCN
	2tqWPQ6M4VyZjbfaQMywdgluAbkvHzKit9ynNZ5wR6BbXQO69qhxHsfNb+Gweli/
	s06LjzGwDzDpGsy4kkCa2ebvrNzR6WNRJ5bLNZRQAS5s2TYy2Dpa+uDcE+0KxeP9
	zwJ3g==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=fastmail.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1798683102; d=fastmail.org;
	mf=PGljYkBmYXN0bWFpbC5vcmc+;
	rt=PGxpbnV4LWNpZnNAdmdlci5rZXJuZWwub3JnPg==;
	s=fm1:rsa-sha256:f5looNOrtwG04WM5ETuARx8v2NvRHpdmQRfykugxSQgxyHr
	T/nHuTjLFTt1UkpJCSzm8rY1NTb5FQB9dN+tSiE7uW1ax0lWIinXLwsyRPiguFs+
	AkLMCw+PvH9Q1CQTlaQ4kObKJPc+CeNXKG/UNWehMkYqY+feUCoP+bJ87Y0mYOS1
	7n4h4QYFEISskEx/6n6qbN8filyZlFZoRHBBxV4SGdq7BFCIVuE9+t25yONpwj/k
	XyXVPaNiKZt632P02AqZhGTC5nAerYWYj7zB3oXpkBH3qBI3ZRQ2Kdwom0lf5YdV
	rkyXHnYmxhgNWZW/QLI1RPiv0qQHDKcuWS1P+RQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:x3qdwUAgn6DdmHoqGgvWEnu40vR9HpOvnC+KgFE0Rfo=:hhOI7lr5VXGU7u23TFFvAyJn2VN5itnDolLSxXIPyRI=;
X-ME-Sender: <xms:3bk1azsyqu7h75eaDP3j5x-aMVspGYsAxqiUY_wOTSUxG-Dbk0vvhA>
    <xme:3bk1a9zU6eOHyc05GBX6zWZq4wByAPIfj-tIUduXFaAzx3POJ8yDEm4hJRV1PBMFb
    aJKr6nZucaaK-Qmitr5vn9-xWGVvycesra6oB0BI6X4CsQWOZIosfK4>
X-ME-Received: <xmr:3bk1a-AYE4k2Js_8mfNd5b3iXF8j8gLZfWq-JynCN7tPu_TuDKRWtj21efsizD81>
X-ME-Proxy-Cause: dmFkZTGc4QmcPz1eQKIntP/oz5v9YLgqMZfr1iNZO3wT2EoTmvNs2a9sDIZeg9y77NWIN5
    /kkxd9Jo24GyFY9+3khstEl4SKQgEzHWaRsTxmVExtQ2Lf+LDy4C7f0W3mlC3mGyR0N3EQ
    V1LvJWEA6RlcOCznA56xf3vUVWQw5AghFu9Ejfhnuyc6iIyW2p0sbwo8Xg/aceRHjpNdh0
    Wqq4508IUNHfepEIaaFpCTBxPi5F7ENI1aIOA596abliL1S5Ds+JhZFo6j1G9+ThmZU0hZ
    TWkqs13DfYih1lSvoom0mTybmqX4WiRr7J4h82HLkpefp7DbkYB9Yr8BuQwugkDclYXauG
    a/6M6KxGoCvuUtGIDYSxjNtWWu6LiF12CHaF75yrcc/1SS6iRWoCxuJ4wLj4rfUDqQD/WP
    ldg4HUazj2HT+jzhkKwtYe0SOTnz2gIYdJUC99XUrVhsvYzE893gsLh7pmyKMbkjNCyNjv
    IHE8z9/X3T8yWa4H1DlkGl7DgPWrbEghu0yUmH3inyycQtIS3jPETqgzuneq+dSfpSxOLO
    efKsFeU0ydt17NX5IDq/OnLLRZfPWPhQTMUXyEosL/EDbWndj0HRdlzPbkOeydiz0mV1iu
    wTR1ha3zpSsfsGBo82tfHrNe1i8YPjYho/TR1kP7awlbpha2EiSP/Sl89hbQ
X-ME-Proxy: <xmx:3bk1azf2KkMH3g5OEofq1s1iSaZOPkQLMLoogGi1JzmFmBRJxkEG4Q>
    <xmx:3bk1awm2PO1tqCHJ8n2hbaR13iJgO5OpkVpxBTUzipxkCZ4fojGMaQ>
    <xmx:3bk1ayGcfyuPZKC2DTgOcze3-2q8m1tICk8E7vbP_HzhaEYlti63nw>
    <xmx:3bk1aw78SqMHbwy-680dz9Pcp_oz0hK1Ef3GlN7FpBXbnh58NV2wdw>
    <xmx:3rk1a9LRlZY9cu3NL2dpFeczrZRJNE4IQ0vng3SR0o73sKSaxOjMAXZY>
Feedback-ID: ib53e4b78:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 30 Dec 2026 21:11:40 -0500 (EST)
From: Ian Bridges <icb@fastmail.org>
To: sashiko-reviews@lists.linux.dev,
	Namjae Jeon <linkinjeon@kernel.org>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>,
	linux-cifs@vger.kernel.org
Subject: Re: [PATCH v2] ksmbd: honour write-through for a named stream
Date: Wed, 30 Dec 2026 20:11:35 -0600
Message-ID: <20261231021135.1333864-1-icb@fastmail.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <sashiko-outbox-293466@kernel.org>
References: <sashiko-outbox-293466@kernel.org>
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

> - [Medium] ksmbd: unratelimited pr_err() on stream fsync failure in
>   ksmbd_vfs_write()
> - [Medium] ksmbd: vfs_fsync_range() called with inclusive [0, 0] range
>   for stream sync

Both findings are correct. I'll send a v3 shortly.

Thanks,
Ian
