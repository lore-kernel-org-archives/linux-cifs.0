Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.156
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796137434;
	b=IdBVqeOdJU2UTh1Id7fXdvWPF6GO+xDjhG7Pg1z3/0FBVudxLspDJqYinFStYU4FmPQ/
	 W9m453hu27psznCapIM5k92bVKKTABM6KScYQXDQHZDVox/XoHU8qyo3HtRgtE8eMWeGQ
	 GgRD/cO8Rk57hDQxKOvXtmA1S4Gt2WSulYtwJJQ6B0dbuJIsE4nul05jLQhCJXvvZECiJ
	 TRADO/i5fT8Ws8O//+leGp/LsTt75a3ywFWdw9nAsMlwdk3IkNNPWYRwOId7TMgk3GaEN
	 exrGlcfj+u/oUC0R7gA4NBJllUbyYq0a/cbDLFmpUSY1M7qaWj80xpMZ16GmfMDqQDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796137434;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=hqSUw2KED68QImCHlz4+v8fmMBgi9hCfALcMnagUB3k=;
	b=vtOK0rpy2JglDOSZE8nBJbTIjfc1l7vmzmyVhoVw7nmjXzBxbFQlHIjUo/FG99JWvDyw
	 w72yzPC8H3VneXf5c3SSlgDN5/sYh4b93ueE0l3tQKuBc/X+7mMNhKgwoCfPm7Zdu+08c
	 2hMVzi5Itr5nttQm2jMjBAoZRYckmMMmobG+bck2VhHIlJcGYbostoxVdiXLnHoZwvdnY
	 sWblWLL8MKtI5kPkfx2guslkQk59pSNDydjxwIC7MQtzemBnuYb+YMHpmWywL2GFH3oTG
	 Sitm4RJ+LJKuu2iDlIpQlAukupBVTUd0UaS81Q7d9ZH3VRsTFtrz4qxdbr+5M381xew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fastmail.org;
	spf=pass smtp.mailfrom=fastmail.org;
	dkim=pass header.d=fastmail.org header.i=@fastmail.org header.a=rsa-sha256 header.s=fm3 header.b="Z6rs/sHt";
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=45CvDfTa;
	arc=none smtp.remote-ip=103.168.172.156
Received: from fhigh-a5-smtp.messagingengine.com (fhigh-a5-smtp.messagingengine.com [103.168.172.156])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 556B7606A320
	for <linux-cifs@vger.kernel.org>; Tue,  1 Dec 2026 15:03:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 556B7606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fastmail.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fastmail.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fastmail.org header.i=@fastmail.org header.a=rsa-sha256 header.s=fm3 header.b=Z6rs/sHt;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=45CvDfTa
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 756A5140037D
	for <linux-cifs@vger.kernel.org>; Tue,  1 Dec 2026 10:03:52 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-02.internal (MEProxy); Tue, 01 Dec 2026 10:03:52 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fastmail.org; h=
	cc:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm3; t=1796137432; x=
	1796223832; bh=hqSUw2KED68QImCHlz4+v8fmMBgi9hCfALcMnagUB3k=; b=Z
	6rs/sHt6RCRB4hWEVDxVLrwH1/OpgrfXrGjL5R9F+DyKlo246EdQtb0GlAhsN+84
	rnHhLdhcved/00sYKJDPhcWqJ0l5B6QuizyVuUTn+moODxMcWc5ZLpypDMgHu8TH
	pYI6w3TKIjJ6EYaBtdldsWA3QVaT2bqJbK46Mdp7MRyGXDRrUB3JluWMsHPLSUvP
	Z3bh/nG3qYvL0H0nlTYmvQPPbsE26qSXK36jzrJp3BzjmCVA1juk+wX1TY2RSk83
	SjfgQ92oLLce2r168SV7AOu7m1Qg7KD0L1Dj23vOKHUfGdtmDCUcJVNFaWoKlrFY
	11ZUa/Bd8qgXtT1XN9g9Q==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm3; t=1796137432; x=1796223832; bh=h
	qSUw2KED68QImCHlz4+v8fmMBgi9hCfALcMnagUB3k=; b=45CvDfTadGRbBqJl0
	3719EgK14wqI/NoMOyH974JdugJrbBbJ3SIZShLtivvpe8xpW+lyGwSwhrUZwqlX
	rJfXm5pU8fuX6v/9q7NB8a/asFa8H4jUQOwiYmUX8CbiGg0yCxd9rzmV4ZFkhW5R
	3PabjcaF9jQdPwd7WIgJXEocsP3CgXH/ZP/pzWmWNZPDZzOp3Mb3TH1qoEtVDJ2q
	EObFA5wACgbYTcSvHbG8m3k/d7AucCT690uWI8cQ1qlQSt91iQnqPU5uYh2OlLp4
	JZx6hyi8rD6S4Mumhr92R9ys5+GpfWKBYkh7Z+3JPq3B7T6/vRQL5CvdpVxgqeGA
	IPC2w==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=fastmail.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796137432; d=fastmail.org;
	mf=PGljYkBmYXN0bWFpbC5vcmc+;
	rt=PGxpbnV4LWNpZnNAdmdlci5rZXJuZWwub3JnPg==;
	s=fm3:rsa-sha256:OyI+ilgtASdn5X88PwKiwQ/zPezra3yVffTzx3Nfrdsolvr
	wZcj0giE0kDaGPcrYPI7i+gn0TencsydgHcQ5sZmrcNQljfvRt9q3C22K2cf5UH9
	mPj/MEqOYjq5CtU0psaQI4isuqSKx1IY4WwaQp8D1xDXEXgKGJdLIEw5rVOUjG8D
	a/6izXTVS3QhR//qB8os4JO1geuDqMX4thNBSEMxqpJ2279wcS2vcioiXhshL1j8
	R+Ctb6wFpWr7tWpd3m9iQMTkyczL8JRurh2n20hz/FOFq4WXYz3ZrSWOAHK5/Y45
	WQ4VWkbUWTcJ7Q6InIgvsHYoI53G3H05fdccdCg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:bLiWMu8tvL8X3ALOrKTASddWmOvP6HjbMgb1g/5i1qY=:hqSUw2KED68QImCHlz4+v8fmMBgi9hCfALcMnagUB3k=;
X-ME-Sender: <xms:1-EOa6LU-qCFkcHI-yLcrLA5hm3z17psW5Cr65_HI6ubvS2naghinw>
    <xme:1-EOa8IyF9wQh_guo0XCoZD9jkpEnCr5lsZOlOaXUXdtSUwAuuqa3OCLBTwwV87oZ
    S2sXJtniqX5dSP4gyj7ZkZvCOcZuW2yEas2bPbGA7OGJzQp6ylB-sQ>
X-ME-Received: <xmr:1-EOaxV3kby4RrHsJS0Z8kd8guS_LcBdvyY9pJ37gr6w2TY4kiL5pwCA8GZj9kvg>
X-ME-Proxy-Cause: dmFkZTE9pwN0NI7PWMUOQL3t9YA0oV/Jtx8eXX3M7ueB/qWv/JpcSZdq7Pq3L6EEBiKi7s
    mQSO9wH/y+xIIy73n8v43AHxn/z/jA9nVhzjlyhhysQ5j4e3XEgZt/FEixp0eHQrCBVpGr
    yscV96riExC97FiisgB6/HE0sP+19b9lx0XYQod1QP5UFjaXh+W3SrJ8FtV8ahEg6Wg7Am
    ZrEFyhcLL8fhgf3b6zCkKpr+dHJVC8IDUAvY7aTd23kvCjhpWzVi84PB928kdJWopZ80hc
    9tcPJwsJhkjhyTHrYjZ8sbOb922MtCGCZW/hRF0nsHEzVsqOqsnhYptQhqLBcpBsbqBLad
    BphF7+Re7tyHzugxvFgLTqKKw6lzMnA4Nf9SgTrosvSIOuLnbJB50xMJDh1x525yAVH73E
    QPtYZ5REU5Ebj5dV3SRuQ6AIpkLkXp6JSKhk9pBDWJm++jRPMM7AixikDNnt9UiTwbgNF3
    Zy6g8Xvzvgiol8yqmrNNsUlwXBbE9e0mr6AvTD6ZfaFUpnDAHfRoX2ys4Mhjwa24n4AUwG
    krMXMQO0wMjnKdYg0wFt+R0rHBCrd6zPYD/ht7C/j8NZk/sPZwUkO0HLyLL4DHXVKPp0lA
    WJHdudqEjdYOxyri9kLXEiygGdLTIJh2GDrrKWTVHYIOJ35ju9duq4dNtiAw
X-ME-Proxy: <xmx:1-EOa9mPANkJkSs9PaajN8u1e-v_fR0wqsWgfhlbZnlfMhH3IPBeeA>
    <xmx:1-EOa_mFSTOJJwd2_2WK0-5uSpdE1AgLoQZ1b90By-CkeV-F1d3miA>
    <xmx:1-EOa1ah64YJUdcOd3Ovwfcsp3RSLE2HbNrqN-1dzqhqI9UIO5rMAw>
    <xmx:1-EOa5TKrPuEIkTonJCjLPOE1VohjEMqYT2cCgFfVfOQdoD4OpENkA>
    <xmx:2OEOa5eosvLdpwNitM56Ef31Myu0vhfrEgnjQ9ub944i5w67l0JXfGHz>
Feedback-ID: ib53e4b78:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 1 Dec 2026 10:03:50 -0500 (EST)
From: Ian Bridges <icb@fastmail.org>
To: andreas@aclaesson.com
Cc: linkinjeon@kernel.org,
	senozhatsky@chromium.org,
	tom@talpey.com,
	chenxiaosong@chenxiaosong.com,
	linux-cifs@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Ian Bridges <icb@fastmail.org>
Subject: Re: [PATCH] ksmbd: refuse to write to a handle that is not open for writing
Date: Tue,  1 Dec 2026 09:03:46 -0600
Message-ID: <20261201150346.2224260-1-icb@fastmail.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261201-ksmbd-write-fmode-v1-1-2848c4e5b36b@aclaesson.com>
References: <20261201-ksmbd-write-fmode-v1-1-2848c4e5b36b@aclaesson.com>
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

I tested this on ksmbd-for-next 87ff512becd4 on x86_64 with KASAN. A
client opened a character device node and a block device node in a
share with read and write access and sent a WRITE to each. Without
the patch the warning above appeared and both WRITEs failed with
STATUS_INVALID_HANDLE. With the patch both failed with
STATUS_ACCESS_DENIED and no warning appeared. A WRITE to a FIFO and
to a regular file still succeeded. smbtorture gives the same results
as on the base, and KASAN reported nothing.

Reviewed-by: Ian Bridges <icb@fastmail.org>
Tested-by: Ian Bridges <icb@fastmail.org>
