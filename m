Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.158
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796614181;
	b=kNj2AT5WexIvyHGXst1HfR0SpNW003L1aBgt3G4KaR/xs85LCCY0MGLD4MBph/szyQwQ
	 qEcQ+V8Fh4k9N0fBojaRSb3ceid7qXL+mle717+uS4u9q2SPfzCH/JLpI+lLtKD9rl26D
	 bTnUnfcK1lhkYu5Ls9T/gwTNr56gA7cAV57CLnlPeQcrSsk5RuEcyuuKR7N04Eho9mfgF
	 RZlQRDaLz8BuuVWaTzr19NdS0zxEu84Q/Zt97GdOQPUXLzYeFsSFS5g7A7FxJ8Hee8/kt
	 QonLj7KH0l8m+7mrplGngIXPpD6GeHMzvxxP3C/9oRjK7ZleJznc+4XlY/7gWmHmq6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796614181;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=KW1T9AN8RdCykfHIs2Neu+nC07sIsADlvqkAqDW2ZIA=;
	b=zNb/FySWr6CNICrLacXIAszqojQiVbIUbygeWkvrnMMMQIOo0F3Z/C8+r3n9AG36JGdj
	 lBfHP/+PuDUP9susj9iaRQCjmGo0UZ7/qIiY6c3gUY2BU8yNnB4uavQqyud6Et/sYP1zv
	 uPTTG54mLZEXUfCZA8CExgHtZZ/hAmw7cqlZNpODqxPbXw1r/DvL58x81e9VVO1Kgco5S
	 03d5mopMFxpThu/Z2YJn9IdVxrN1Jbde4e4kCqtWFBdlN72v0nQSfUURh+7JktUppOQlI
	 BkOedICToa2W2VV3ZCZ9TTzriXSxe2oCaQdwcx0LmG2htcGSiwCCI7+cXtld0YFWCEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fastmail.org;
	spf=pass smtp.mailfrom=fastmail.org;
	dkim=pass header.d=fastmail.org header.i=@fastmail.org header.a=rsa-sha256 header.s=fm1 header.b=c2PWDzG1;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=iQies2sv;
	arc=none smtp.remote-ip=103.168.172.158
Received: from fhigh-a7-smtp.messagingengine.com (fhigh-a7-smtp.messagingengine.com [103.168.172.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F4B6606A31F
	for <linux-cifs@vger.kernel.org>; Mon,  7 Dec 2026 03:29:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F4B6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fastmail.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fastmail.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fastmail.org header.i=@fastmail.org header.a=rsa-sha256 header.s=fm1 header.b=c2PWDzG1;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=iQies2sv
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 318C3140019B
	for <linux-cifs@vger.kernel.org>; Sun,  6 Dec 2026 22:29:40 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-02.internal (MEProxy); Sun, 06 Dec 2026 22:29:40 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fastmail.org; h=
	cc:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm1; t=1796614180; x=
	1796700580; bh=KW1T9AN8RdCykfHIs2Neu+nC07sIsADlvqkAqDW2ZIA=; b=c
	2PWDzG13v8ExgTPKMLC+xsyCD7bMq16Z/DXVApicFIn1YzLJcjK0g669GJbRsQW7
	jOiAfq65VTGtb3Wtc9EvNIOrTNOq13UDzHD95kHDvTj02tT/LatnUk182fnLD+mu
	mVmaD7+WZtoj5vlNrShbvI9vt39ukthnpyr+b58/QM3zUUgqb9LYQDQz61/8ec3+
	DX/xMAbra4yM1vcsnWy2yKjCITpP7Pri9i5hS8ETCSXKWnt4N9kGbnpJYFTszaby
	nVefgXEgdkis7B+tFz0Akj8e9X1PetDzIsSux2FzP2V6YhNXlzK7fSn0hpb09Y/h
	txfJ7dw/kYufhRbEGtTmQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm1; t=1796614180; x=1796700580; bh=K
	W1T9AN8RdCykfHIs2Neu+nC07sIsADlvqkAqDW2ZIA=; b=iQies2sv33g1hMmXc
	v1CUy8idyH2kgUTTHRFZOcXzhtgldH+4gXt3HTV+cOagf9MPQs6wTQAMSoCfHMGd
	eHSzF8CzNaDlOyftqbMhQtCmA3RoxdP/Gkmyew69tkVyecWMs9sx0z7aZDp0Z2+I
	r0YYZTgEklYRTfTycKewUVY5A6GNcOglWBawae7c4B5FF58V3cOn79Ox5/VKhP1D
	ykF5y3o0x/BUHZ/p2kdnczqFgIF59xGehpO6zUKU5SoAgSJ4/5YYSzuGJwS4ByoK
	1/F0JQi57/lZgSO0ELpZvALDIXkl27AKySkCy2HFXo70VA3+bP46QM6BYRiKdKl9
	7lVPQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=fastmail.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796614180; d=fastmail.org;
	mf=PGljYkBmYXN0bWFpbC5vcmc+;
	rt=PGxpbnV4LWNpZnNAdmdlci5rZXJuZWwub3JnPg==;
	s=fm1:rsa-sha256:e3JsIn31WV6H+VKOPbKqakK/ayip779ENBQtKpY0V153RM+
	rCPzXSxjdJ4dAdjeoO5LJT8tBqv7Cn5bZrE80TmpIZMYEazm4Mjz2zcrKR24jf6p
	74pkJwn+lRQ1GFtwhDZlHS9PuGVnRrGJol2BZTTAPuPdkwaJZmL4STyXKW7lg6k+
	b42+6oA5nuvI8e7fCpLmZ3CkmktRL9mF9VKWH/8wHzBjDg0qV9iyBFX5LsBfcpl4
	XWjLQKQC2XrMZGwTeqKncAdAfVnt9pn//GXW1BEtJ0fc+dilEnQnSn7BpVbQaGer
	E3JApJIRpL48UQ60qoOteSl+d9wwD3HqD4vA/BQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:n9r+duh5whTiVLnLxnFFPC8xxJhEFI5+clPV06VAwyo=:aW3GBxfqa4JkBLd2+YP3jIz+r8fruy+11rTKbGOCdNg=;
X-ME-Sender: <xms:IygWaw_4edb6TE9HOh6bfjz-QhBGF0C6I7WndPi6dUVyh-MOpLEfgg>
    <xme:IygWa7wZFccuR-QR4SShem-zSZ3SOnMOmbpaucEV1KTUIaqDIvr0q_DcjFoaz4Wru
    3Cess_QlOVsvcdqziyiDZbetlwhFnsxRaxiI1WDwErEpC2SX-dp1zg4>
X-ME-Received: <xmr:IygWawq1iNZhuENyvjk96lZwDkYmZhXDrbyc4QeyqgzJM0NYFknxSVxwF_JpQp1J>
X-ME-Proxy-Cause: dmFkZTFolcS2OCgQCetOdrBHZy4Ph6iRpKAjPAP78Ps++9mZlZ6OPuR7ffRmcqGDeoN0Gr
    EKt+/ukyJUrjsVWhDZJiAofy1GuEFFs0wM6vMmvDCget2UL/G1QivGW8v4zh/YbNZ8XNf5
    w2kTR+FTagOtZJNTGXQ2Rpicywdzk29Yta0JkDq39IC4XUCNjXp/Lx1J9AyQ6KXLMbBvU7
    yc0C+t+7RLeYCAAM9irdRFcsVcTCp/V2kGUzYPSnMuCey0i8v8GO4SCeM3cAroZ9mRhUsu
    H/KXjspb2xtIiTdBd/6I+ZEgr1CpLJ99GCY/khcntd2hwpiU9sE9O99fJfIXK56VNcfghL
    v1Fxerx/acJ9026PVxmNWkmOg4QPzvr2zW+xN9uqgE31lPI16nOye3/j2I2WgjAYDpEI6E
    2pwQC6BXh7Mh4bhTzcRF1jvWpeh20YOes5Ks5w6zucKbIOhqAp5u629Ndbv3cqI0PDrhAK
    2StsFaGUWbGNh2dhFOHh/7viEd55DXbe3LiElBA54POLuWafbn1IclzMWQxwyQrnJUczLN
    CdEtCbExS8JLlBqkaBsxn8lvXMyvNJDq3D771uSwPtXYeWoH5GKWFeaNF8c9tFzMrXwdcY
    xcuK+z8F0k6UfT4nm+ZlWag5R2IshcOFkRoSE39rmWo70FSYLEZQQrqxHLSA
X-ME-Proxy: <xmx:IygWa8qIFpVTqf0LZVFQBeiJ06-cU8EYX1UdRK58j0Tm3nm7QMrmKA>
    <xmx:IygWawAjdpNXmP5ftGdilhNBtBQSZJHocd09tfdgMG_PK7RfDaz88Q>
    <xmx:IygWa6v3MPNmjCreSm432XQ41t2R8ZF7eP1DCEiIwsuunx4h09C-HA>
    <xmx:IygWa_LXe69j8Rf84bAkLfd3aTS9Vjgcu3YHLkBxuZcZXJbiAgJEGg>
    <xmx:JCgWay2jzJboCbdBr_1HbSUVd7biWy0CUCpfhn5esn18LImKTO9HdAz1>
Feedback-ID: ib53e4b78:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sun,
 6 Dec 2026 22:29:38 -0500 (EST)
From: Ian Bridges <icb@fastmail.org>
To: Hungyu Lin <dennylin0707@gmail.com>
Cc: linkinjeon@kernel.org,
	senozhatsky@chromium.org,
	tom@talpey.com,
	chenxiaosong@chenxiaosong.com,
	hyc.lee@gmail.com,
	lsahlber@redhat.com,
	linux-cifs@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Ian Bridges <icb@fastmail.org>
Subject: Re: [PATCH v4 2/2] ksmbd: refuse to open an append-only file for writing without O_APPEND
Date: Sun,  6 Dec 2026 21:29:34 -0600
Message-ID: <20261207032934.2517840-1-icb@fastmail.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261206155254.47001-3-dennylin0707@gmail.com>
References: <20261206155254.47001-1-dennylin0707@gmail.com> <20261206155254.47001-3-dennylin0707@gmail.com>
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

> +		daccess &= ~dropped;
> +		if (dropped && !(daccess & FILE_READ_DESIRED_ACCESS_LE))
> +			daccess &= ~FILE_EXECUTE_LE;

Take an append-only file with a stored DACL that gives the user
FILE_WRITE_DATA, FILE_APPEND_DATA, FILE_EXECUTE, and
FILE_READ_ATTRIBUTES. Without the patch, an open for MAXIMUM_ALLOWED |
FILE_EXECUTE is granted all four rights. With the patch, it is granted
only FILE_READ_ATTRIBUTES. Is the loss of FILE_EXECUTE an intended
behavioral change?

Thanks,
Ian
