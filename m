Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.155
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796364378;
	b=rWoseZ0RKK1iLmxqAD1u17CG4BFADcwkNeZxWOxhsKHXbPH2gzAEBIuyhYZIT+4xhreq
	 /DhPB5bkEGbDlbibGWzljcIyWN4LdLfPCccotgifnfcsOy75wZ/R5y68lqYIJBwd3mbWP
	 0vAGrUbS5c1p64taKef6ZVbiya9rg9RN/RWrCCW1frfX/9/E2XiBj160w4A3obusE1osk
	 RzIMNTBrE7sbcyCTPKEa9lCS3yBD3+syGOVVqnSwqy5lO5P4rXD43H7ZYC9HBSwmRCM/B
	 Meq0DjrVFv01WZfDE9C3eUnpM8XhF2jqPLUkxcw+aDX7hkmUSsuAWfIbXlLih5tj5eA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796364378;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=dFfawiHo8swgpVjWkJ2cOaP0/DWpQI26iQIPZ6Wx7HA=;
	b=y7ZFbqaVLzw2avooYPG5lTkW/ZaRyFN5VrjYjA3fNKVqpVA8Yt1bu5heWnP4xzI3WSRm
	 Koq9VKuwbZUsSKW60I8kg8TTmjzwpurIYdsS0ST6FLXiTRbl88nvhiXDG9quXOjUckUJf
	 h0kBicsJsBfQrSR6WrMuSwsB/hn48PGfNlcz1OYWQUjQVXwIUV1wmicbEp/mYQUUDdncc
	 vpinIWomDknpAms/NZVMH98W3U716tAI9kJipaw+xN/FYY12WgaAEw92tNwrK/OGILdXV
	 OSELG4U9TcmqCbfnOsmzh6Lmrj0P1aAoXSAWToBob1bI70kU10iD5aT+erFmu59YKqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fastmail.org;
	spf=pass smtp.mailfrom=fastmail.org;
	dkim=pass header.d=fastmail.org header.i=@fastmail.org header.a=rsa-sha256 header.s=fm3 header.b=GS93hYXO;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=h3g5oy0u;
	arc=none smtp.remote-ip=103.168.172.155
Received: from fhigh-a4-smtp.messagingengine.com (fhigh-a4-smtp.messagingengine.com [103.168.172.155])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27484606A322
	for <linux-cifs@vger.kernel.org>; Fri,  4 Dec 2026 06:06:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27484606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fastmail.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fastmail.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fastmail.org header.i=@fastmail.org header.a=rsa-sha256 header.s=fm3 header.b=GS93hYXO;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=h3g5oy0u
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 83DB81400071
	for <linux-cifs@vger.kernel.org>; Fri,  4 Dec 2026 01:03:54 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-01.internal (MEProxy); Fri, 04 Dec 2026 01:03:54 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fastmail.org; h=
	cc:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm3; t=1796364234; x=
	1796450634; bh=dFfawiHo8swgpVjWkJ2cOaP0/DWpQI26iQIPZ6Wx7HA=; b=G
	S93hYXO6k4UuTSFQxsvAXer8CdcNWJ3VnMtprCKB6QPyIpzF0s+7DXNVCAiXXkrW
	f1hYAjfO5C05+NSSTIfDToeTICy29FUNYQY2xKssMYgwpbyx2VgWDVTzygy4WO+V
	juh/esBWPgAvFru6zkDphmbubblwA//6CHsPorBxgylZhzDN+2Vodbk0+3RK7gNA
	1iCqd0ST0YGQ4CojlYKj7AbaHFaeq1xWnqjYIfPll5VRaIWJUB8neO6RQSRXsXGs
	qW1OvaATrZgS4K/eiesHz96zWM0uubTBjCaX3u4fj2VsjEnuJgYowGJYg4JJBo82
	e+PW+ZgATNjGhe/6T+KIQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm3; t=1796364234; x=1796450634; bh=d
	FfawiHo8swgpVjWkJ2cOaP0/DWpQI26iQIPZ6Wx7HA=; b=h3g5oy0uGUm65y8Es
	wZ/pXLwYDx+0Owk+3EOqMVCFqvEWEwyTFepzB4ktoJdni5AuGizwGQRfmwnfKaf5
	3IHUwkSgRgSeCIv/itKzZq/X8i1e2qhp7BUDaM6UjnzPKPKnyqxg4XG9u94eEGhN
	njDTWWLLJ09aWduMWoTTViXNZuWIpBj+kdQ1+hu+u398XOWKWpaF7xWmETZaHGZE
	sYIyAk299N0Wk31iuIxnx6oKfYHaOPyw3MpI+flePcOY1rT37FQFthY058ZBf1LA
	3rSrxr5hYgof1U9lq01SEY9SfZJDNE0dsnDr+oxLNsART+EM4ZCz3mjXvzKa9CNk
	Mo7yw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=fastmail.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796364234; d=fastmail.org;
	mf=PGljYkBmYXN0bWFpbC5vcmc+;
	rt=PGxpbnV4LWNpZnNAdmdlci5rZXJuZWwub3JnPg==;
	s=fm3:rsa-sha256:M3P5uhI3liFkE3VNpV7ax66oEKdPQ0BzuT1h9xJtpOMdzWa
	WjPywMR5QhC7ltHPK9F5VRVQxiDrml0zkagCpZcUAlpqD/sOqVs4EhjcWn8sjYzV
	UnaE+hFoYPtCnfH7hfzDPj4eIsekYAfoggfcP16viliuolMMME+dtOD6vI5b9myg
	G7DRxFDEjX7chzsY7Mjt9xHrdIucFKNNqArvgRAiBPmOjm3hLc0fgM55yE+hrDDW
	VdEI407YJKdEh6w7oZCK6tv9omp/+1s6tN0WziXPk8tDkbSe03k6ZB6Mxih+q8T4
	pDrZZTwaCGpE9jxQqqvqN4/6rYXDpox0yce6vqA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:YTNsQxQXVS+PKePzkWQTH6PwG3M9rCqieA37pk3EGSs=:dFfawiHo8swgpVjWkJ2cOaP0/DWpQI26iQIPZ6Wx7HA=;
X-ME-Sender: <xms:yVcSa4SjcnrtEr4WsF0Iby8Q6fGQDTZFlyUOd8-y9TtW3ioNEVSUMw>
    <xme:yVcSa5d42U5L5pSKT-dXAKhJfCNK3Nq1jpswbU5qkz3ZpdI8vnB7kzwdh5Y_HTq4y
    CYxlaQVTSkZ0jCQUHVtHzQ07CoXUqdqgiE-8hhUTHXQE-VOAnw9inA->
X-ME-Received: <xmr:yVcSa_pc51oWHOY7OYfgI46i51im22ANzyfDf6ElIUog3XsrbfhQ29gcNxLyBe_k>
X-ME-Proxy-Cause: dmFkZTFlCsGO6jxvOwwF3fsrxiGFDZ7FrPaJbDt+I48pBJP8wOAYBEyg2utthLlzYptJTC
    cnTqxE6FFd0y5fwStbV/GcU46WXf1C/4Qd6anh+w0rHDNoEDrQ6/ML9Z20HFKvRpE3raDI
    MTbsjp/WOFeXBT1MSiMsShi3J++2z/ZPGVR2BGVf/Ecz6Dd4HIlCSKHLV9sKH2VcYYu9OI
    CEUV2ErAqtFQ+c02gXl/EHugaNuYGfFmH/XJzJVqQJY9zv4xlGwwPgwvqPgWyZNAmeuKH7
    QVchT1yDTpIC+KnJYx0GcMRm+IjD6Syo4dmGCc1lSXshqfBT6ScYPTkF2ygh+Tmq7Czri4
    0JYzC1dXKLixNU5pxLj8nEoMaMyA+9ron+OiBWyF9Sim7YMxsn04Cza6FAUddwpozeBHIW
    2zqBRys8K32WgMWBAnoLxz3MtLes8hWlO394zZnAXhLyvlzG54VELN/H7tPqHdQJXRbHw2
    2IEM5ezHmsYCrlpbAhBj/lJSd7eGDSm/P0mq4nH32zaa25KfBrqChaNGQsVPtrekC06B76
    2sBBy9o2zZ2xYBak2U6x/tqQq1gdTQsClFSxY4gADve360an2go5/sUde715bN/h2tAQ0b
    5sG/rYVOZdTSI1Dh/BPGZAq1TXJCpTGccDaq+eKR/7X5VUAhFdvv8cT9VnNg
X-ME-Proxy: <xmx:yVcSay-icPhxce_DoK8Wp0fdYQZMTjQYfeO9WcFkaJjrherqS1IBPw>
    <xmx:yVcSazcXdaWYcAYBGBOFEAxPGxdhXtGLqWWrwaQe2J_J7UF59gbYOg>
    <xmx:yVcSa0Jrmk0tT3FxvnUSR4z65tM4WG5Cmcx2f4t-7gMJxnRLtFssgQ>
    <xmx:yVcSa7ht_fGVOR-96tfWhyVwYn6uiX2_yXMnQ0wNcIAoBfA4L6S-hw>
    <xmx:ylcSa4t1fdUr4-B-4Po--NOx5_CleCcaXQEgWrygBAT5VdoWdP0Iyyhl>
Feedback-ID: ib53e4b78:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 4 Dec 2026 01:03:52 -0500 (EST)
From: Ian Bridges <icb@fastmail.org>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>,
	linux-cifs@vger.kernel.org,
	Ian Bridges <icb@fastmail.org>
Subject: Re: [PATCH v2] ksmbd: use wrap-safe durable handle deadlines
Date: Fri,  4 Dec 2026 00:03:45 -0600
Message-ID: <20261204060345.30795-1-icb@fastmail.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <CAKYAXd8EE=yR8y9pLYjDfLNXUgrkj2FNvU-qFNt+rNu59TORjw@mail.gmail.com>
References: <20261203141229.3570996-1-icb@fastmail.org> <CAKYAXd8EE=yR8y9pLYjDfLNXUgrkj2FNvU-qFNt+rNu59TORjw@mail.gmail.com>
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

Yes. The scavenger stops when every timed handle is skipped, so a
handle it skipped stays in global_ft until the next disconnect starts
it again. On a 32-bit system its deadline then looks unexpired once
jiffies is 2^31 ticks past it. The 32-bit millisecond deadline before
this patch had the same problem.

I will send a v3 series. The first patch stores the deadline as u64
and uses get_jiffies_64() with time_after64() and time_after_eq64().
The second keeps the scavenger running while a skipped handle still
waits for its timeout, so that the handle does not stay behind.
