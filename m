Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.147
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798650712;
	b=iaiJ97R1IT5V0ARmMDMxft63dsUT3f/knLVcchYh8RmsMUB0UU6MnzKL8FvU3j97yUNy
	 qM6v3TFtwk6ASIQYksxLEph+5jI3IkTnvIGyvjDmu+jrsivfDNPLHUW4ASyn71nVxat9D
	 74A1mJyuMOgutqAXv0az0XJjoQ3RuPGDQE8KD//fssYxFV4PCHKi+yVDm9pLm9ozIEPlx
	 KpLYbw/fYy3Dl39O2/543Y+CxcowKa4ycL9N8pZAEsYGu3TRfCoQ04/9H0N92KfUt/i60
	 bH8D9G2s+Is8TAAUf7eqgeCw39BEnX5XLQxbQPfaB4t2uZE0h3q+NiEiFTm8mzPsyqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798650712;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=pcQnO4xBZv8wBzMPWUnvRVWrjqswXYQeC6tXpDJAM7o=;
	b=qMy3zQbUIHhJClkpmEfwQ/kL0k/fnw1ZyviM3mt0aUUnqsLOFsxVrUiR727yLNOtM3SB
	 G2JRUz+fMtNubyuQJ85UvrC77gywx8vyWDuv7ufVYcZ64ROeKcCVcWey2xYZqJ3lxf3Dg
	 fdmJa99pQgy91vUzn+W+gCvEcd0b103+U1TwXNmumIdA+xz0G5lND+R+0fClqV4dkIbQC
	 BCxeqbsOTiyDSs9WsHfb56e7ju68OUZuhGM0DPuiv96mA7eVVwUV39pXsAJHJ3JKqBuIw
	 vkRf0pEJuezWRGiDglczkOPXaWsEjXH59gXrcNmMhJEJHn5k/BXnRfDtEEZK7dO0WiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fastmail.org;
	spf=pass smtp.mailfrom=fastmail.org;
	dkim=pass header.d=fastmail.org header.i=@fastmail.org header.a=rsa-sha256 header.s=fm1 header.b=nVdul70R;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=uVpxNl7T;
	arc=none smtp.remote-ip=103.168.172.147
Received: from fout-a4-smtp.messagingengine.com (fout-a4-smtp.messagingengine.com [103.168.172.147])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E41E9606A31F
	for <linux-cifs@vger.kernel.org>; Wed, 30 Dec 2026 17:11:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E41E9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fastmail.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fastmail.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fastmail.org header.i=@fastmail.org header.a=rsa-sha256 header.s=fm1 header.b=nVdul70R;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=uVpxNl7T
Received: from phl-compute-09.internal (phl-compute-09.internal [10.202.2.49])
	by mailfout.phl.internal (Postfix) with ESMTP id 27FBDEC04A0
	for <linux-cifs@vger.kernel.org>; Wed, 30 Dec 2026 12:11:51 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-09.internal (MEProxy); Wed, 30 Dec 2026 12:11:51 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fastmail.org; h=
	cc:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm1; t=1798650710; x=
	1798737110; bh=pcQnO4xBZv8wBzMPWUnvRVWrjqswXYQeC6tXpDJAM7o=; b=n
	Vdul70Ru7O7789vCC3ZCM38n7Ac/6wnidbConh758+uU2Lof+4+CrsCchYzopYDG
	wYc3oFlesDvaTa6Ty/yw0RQgiSdd4W0ccSWLG93qtRuZJ/8YBsTRMllIraGUJ367
	6LIvcEPuQ8xmkofQlLy3apOxCBAFt1Mnd6xI6acHPlTGw99Qd2ngMbtFAF7vF9kZ
	VzK15bhDD3Jp4mWGrtHgz41PqmV7RlN9k/IVQpgktHrjhncmsDsdxL1B2WhHWFS6
	zTt1BOQITre+vWDQYEETiJ2RSZVfBu2lZBx3gaf2+97BOj6FPr0ctFRcyz3spCFs
	/oZb+6oPgL4eu5chG5q+Q==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm1; t=1798650710; x=1798737110; bh=p
	cQnO4xBZv8wBzMPWUnvRVWrjqswXYQeC6tXpDJAM7o=; b=uVpxNl7T3krKHgoin
	l+6gxf0nSJfKlraBq1rFC7TQpYBF0/3IRFS8kdnJEzDlLMqsd/AyvYVv+ML7mCtf
	I2BwaxlrKZ20leIyFLnowN2ukV9XpNKSYLzEXk8Jq3xPZL4gDrhMhx+bI/xaDRl3
	h9ykLC9UKAETLs6zmNzSG7uY75HMAYrvlzaaTUWakkEBYW+eMB5hQ533ocrx+eOI
	7coRpFAaxUoKRsZbVB3en0ZBmH5V8Lh787tA/7FzquHUP25HNiPT08JOl05X5YmX
	a2LIwIsRpHEPeJvtjkhIBeEDSaTUjfBhRKkpYEkMcUcscxgim42XllENTYmzFZSo
	M07NA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=fastmail.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1798650710; d=fastmail.org;
	mf=PGljYkBmYXN0bWFpbC5vcmc+;
	rt=PGxpbnV4LWNpZnNAdmdlci5rZXJuZWwub3JnPg==;
	s=fm1:rsa-sha256:mdteQ8WdLOFxmmuvnLgPnOJCtuaze3WTHuwpsQc4H0BUPa5
	xinBkJ5bOoHpFbfODBvV47zhGKHAQIKuIfcPZRFUnxms82elBl913uxda0pu+Lhf
	6xeDTL2coSmSGFCrQA5Yr+559zpcMA1SsDizUoOM6OiNY7TGkGBynnkwNi6jkfkc
	xyMDMfuycOPXX0+0+NZgNjFfIYA8NaRaDwYP9ZvXx1zSeHR6sotGO95V4mzmWaAZ
	m7N+qKmL/Vw/QZmcUDPamRLMGKNYx7k1SPQE1eGkG+eMDO5D0DmAgn00/lmuAeJ8
	DtGlZmEBL5vhp/ZGYRsQFvxbUAqI41rFXLfiZnw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:g6bYUw5lS46VajGBNBUHz9Mo/p0COPJy+lTtoPnGZqc=:pcQnO4xBZv8wBzMPWUnvRVWrjqswXYQeC6tXpDJAM7o=;
X-ME-Sender: <xms:Vjs1a02ETeXXVVZzinhtkNo0XT6Oao_wzBrW8A-2BMBfBQAWi0qOXw>
    <xme:Vjs1a4byx-dbV9w54jum-hQI2g-mJUmwIhT76dS1cZ0HesaUD5fS_jyZIwm17RANw
    mDCOPIhmHb6W8rlYMDvb3JzmpE8kg-o-jHWwNorD9pKtTjxVfeabuSD>
X-ME-Received: <xmr:Vjs1a0J2BII3pJ0eeGRZ08NQIB8yU1VMOfpO4aCiICYMpAA7I4_G2zrZ0keZMNBV>
X-ME-Proxy-Cause: dmFkZTEcBge113qcnf54MS7ALM3+OzknQ4+F1qqnN6v1pp3We0sR4ywXOS5rsbx6/zUuJV
    jdZncqe8ytFDkGcZULbOKRy+iwyYmy+vB5aYc5tNm+0Q+By2/VU7TTt38f1Y+Xqfaz9xpq
    KSamV8jpd/g/Q1XXQU+fxIM2p6N833Ajal6rOqqa+gY3MiIznpRhW3BqaHYPkvp8+ExC11
    AjWQ1nP0Rc5rOh9S5YF8aBueFWyj18X/eFkCK1MGZ+Q6pfFvRn0FrsiBh9NiPd053Dl3zV
    YU7a/6Oy0gfRIOu51pXJ0Va9oUpZFq9OePI4vuKlJjVG1Tv8lPSH+0FOhcta0Pphs16EfV
    Op+kVvZzDVwh1yM3Nbt9YaFwvbdRQoGh4EQjdcrNrLOJyRFezGl63Axq7vwXjiBdXc2OUk
    WJqR6Qfa5afoLHW1JovFXd0i1TgUli+ltrceaT5NKwAfS8D4d0YGPbMrjheu39W0UjzCr4
    gqFLGFKM6m3iJDE8CYE9GuYsJCNIi9XtmBDdHIFcsMJdStNLSqOD7w5FjDPSg0hWIQWph/
    ic/wVK7ETqayHKrpOkaaMTDwa1jwmmAXjvVVN6SLow5ofjYA0ZHbv5c37RPZvPdG+FFcs5
    7V3N4oJtn65MjlF0Tm/PobwuVvdH5tM6dgDK1oMM0Ha86wofqtOc1gMjNaMQ
X-ME-Proxy: <xmx:Vjs1a_HELS6oMSHiAYa1joGI3mfH5K-gNclcB8LfycV4gB2RXdy2oA>
    <xmx:Vjs1azvXoWKqhrOilgtust5zCQQ5IDNbgdDOE5agDNonTnAtmNC9VA>
    <xmx:Vjs1a2uqefmVvzQZ5mFqQEqD8UN9NiKaDtUXdpI9Yt9ixPNYSmRebg>
    <xmx:Vjs1a5CN0VedZ9y2jqLfNQaneYfegmlcMgsys9vwOxzQ8ZAPKe9Mkw>
    <xmx:Vjs1a4RmCYyPjs6OWbRXULTp9MHWjD5xmpF7Ew6rkBagEV91oJXaMe7Q>
Feedback-ID: ib53e4b78:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 30 Dec 2026 12:11:50 -0500 (EST)
From: Ian Bridges <icb@fastmail.org>
To: sashiko-reviews@lists.linux.dev
Cc: Namjae Jeon <linkinjeon@kernel.org>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>,
	linux-cifs@vger.kernel.org
Subject: Re: [PATCH] ksmbd: do not extend a named stream by a write of no data
Date: Wed, 30 Dec 2026 11:11:33 -0600
Message-ID: <20261230171133.803466-1-icb@fastmail.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <sashiko-outbox-293087@kernel.org>
References: <sashiko-outbox-293087@kernel.org>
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

> Does ksmbd_vfs_stream_write() still reject zero-length writes at offsets >=
> XATTR_SIZE_MAX?

The finding is correct. I'll send a v2 shortly, as the change is so small.

Ian
