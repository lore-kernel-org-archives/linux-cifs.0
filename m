Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.156
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798324184;
	b=ty+9+uQXq3vhXVCZzJ93a4i2hacSdBHHgIRndZdm+28wjLTCpaA8bAT1dwZcr7WGGUv4
	 lygwsDTPfr8mUXjdmSK2MDh7DgzPZ7GA/VZPycIbOAO8Xp+edy7DseMUL+3tfc4bv7+R9
	 QleebrATfq9KYM2i1VbxvR56uMPFk5UiMiA4PZ1ElqwIXGL/WhfwXGf7BDIUdueHMEWUL
	 duPsOD7yUigoWaSFpcScfiGL0HAj6zL6SsW5oernUzYd4Q8z/YLp9W9xhbEoywn6rLxnl
	 R1vZ+rOF0O+Oo+O4QdAtjrilLZF051QNuXNtB7idVwTznVapCir3m5kZIqZbYBZAMMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798324184;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=lGqgY1iMjCfz8b1txKKxWeZpsOlQvQkLgywSkuX8g0Q=;
	b=c2/DSj8bnh80T+CVKYu2ROEDM8dTlruHe02lfFrORzL4RiJbyhKB5N4GhIvy0VB+CVI2
	 4mCRYs8YJfj0urzr4Zg6dQciXfUWNbYAvnBsk1MKiYs3P9dk5Ecmyovij8owJnxlyU3ck
	 LqPpUWcmSgZHjrLlNf3s8eS7Wn1VUDM+nN+O+aj7Cox9BekEoi2+mi8spZjs6oRiSROmp
	 mIx9LlFqfgtUw4YeviA94aEFhfTulLkSMfU95uUrT9wYBRePJSx5sm6k7JtPTPjyNkP4E
	 uXH5bNQZoVjNZk3x3iGmlTB4CyZrVxDEjBFLup54K/rxTZ2Gyuh/UFtfNAyxntg3OaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fastmail.org;
	spf=pass smtp.mailfrom=fastmail.org;
	dkim=pass header.d=fastmail.org header.i=@fastmail.org header.a=rsa-sha256 header.s=fm1 header.b=WlrQWyym;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=z7NpqRgD;
	arc=none smtp.remote-ip=202.12.124.156
Received: from fhigh-b5-smtp.messagingengine.com (fhigh-b5-smtp.messagingengine.com [202.12.124.156])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01CF1606A31A
	for <linux-cifs@vger.kernel.org>; Sat, 26 Dec 2026 22:29:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01CF1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fastmail.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fastmail.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fastmail.org header.i=@fastmail.org header.a=rsa-sha256 header.s=fm1 header.b=WlrQWyym;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=z7NpqRgD
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 36D797A0106
	for <linux-cifs@vger.kernel.org>; Sat, 26 Dec 2026 17:29:42 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-01.internal (MEProxy); Sat, 26 Dec 2026 17:29:42 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fastmail.org; h=
	cc:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm1; t=1798324181; x=
	1798410581; bh=lGqgY1iMjCfz8b1txKKxWeZpsOlQvQkLgywSkuX8g0Q=; b=W
	lrQWyymOZN0k30tqoFpHHVrvO4vH3C8+yxhkXSlHuYo4/w42sts1+kYZpp5NEWtq
	hVRKKdVZ/rtmAZmiRwD/Bj8VnA4fdurpRfvsryOQsS+YISaGP8hfdnR/q/YBje3m
	OsCxbMV2Oz01HChc+OH4rWJqesdOPKvnuHUVAcQNXbP7i4/Q7o0TwUHDiuTgMA90
	+QSUSXILj6lGWIKnYI4i9pW2Jfc3Xcs1qw+vVHzUZQKgvfUJp/x637MRBdPIbon6
	d6rghTjftxvTQTnACZiNkOocGHS2sHbjyIWs9eytWQLsW4bpeS0VWexGyhAiaD+h
	M6h119LenPAgPwhl34qfA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm1; t=1798324181; x=1798410581; bh=l
	GqgY1iMjCfz8b1txKKxWeZpsOlQvQkLgywSkuX8g0Q=; b=z7NpqRgDX3BX6Ttkc
	HNtC4Aymac0+d5yTIjrGHlNASWaO05wIE3YIE2PrdPrcMnvolI2ETMCmLaugTHvo
	9Ht/cF9/Wc2u/r+O1OFBZgSTUTksuLaLh5ekS6kCCGUKBmpTZSJXByKA+WkB5Sz1
	J24GxbUijuzdpbJQjrucO749Otk1gg04xJIRyU/oYO0NqK3nKCccgLEWccO/0N0+
	d+qPyxvPjpMzjbO+eTItM48GZAGRJ90CChZA79Qts1CYEPJ911tz5h9UB7M1qlmy
	S11qNsbKOOPNjvPpZnt7rQpxH4ldjNWvAdtj1ZCXphQ+0yv9reztOsDKxvBNA3Td
	vKbAQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=fastmail.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1798324181; d=fastmail.org;
	mf=PGljYkBmYXN0bWFpbC5vcmc+;
	rt=PGxpbnV4LWNpZnNAdmdlci5rZXJuZWwub3JnPg==;
	s=fm1:rsa-sha256:faCq6Swj+2C4iEnNgC2CktqtQHLu2KAaU8nhJJuojkZix28
	hzP2XiWT43yek2ZnVcFYjSJo7K/T/3dxVn/SvQNuTiDHZtNTJrWDfQAabURbjALC
	SGATe8/dKO4vY4KxwkEONo/GynfjykT+uqg3UbKN/w9ePCXy3Hugq2TTUZRf/3sm
	L3nrAUbQdU7wZMNa1/bovNFSmpPxgJBk8hh6ICEfWD8m8Nf6EhtGeFtZmxkvnThm
	79YMWiNLuX3aBtJzqfo6LTbQBSpiYv4CDZixFYxZ57nEN77zZgSVEhPIAVy+RiX+
	5ffll92UJzh0+06iSw0kamnyNqEhcKXIT7ApnRg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:NEF6CpLHt1stvyp0oYk8fiynI8YAG/iWNj49pivqc3E=:lGqgY1iMjCfz8b1txKKxWeZpsOlQvQkLgywSkuX8g0Q=;
X-ME-Sender: <xms:1T8wa1jEc3myFdPR_I70tSXm-wx8dpIbfHzLgM3o1U9cuyW-dUSBlg>
    <xme:1T8wa0DHun6ryYYfXidvm_m4kMgKehTaKND6fVjuFYKVXJ6-vjEpqEExwQhCfhMc9
    ah_dsHggRpc3EgYIQOSo9ejK_6fg0OkAg4vmo6VmUcJxUhUTYSFh-5iFg>
X-ME-Received: <xmr:1T8wa7vkyBtvLPYYchYzPNWMdrn_8qacNk3BCIGw_LAe9XFFDRNL9h5dBEB4IPjX>
X-ME-Proxy-Cause: dmFkZTFwg3PtGa4QTHg2CpPUyDocbOA0R9prgedc4Wok32K5sjuFmV5JN+MCctm+gUfsf8
    NabwQNqF58k/KfPJD5JVfGPjSF+8BdNPSefzoa92pWjzqtr6gmUJQuP0XRqmawHWni/eqK
    sG3fHGQ8pSu/FTBbW9HPlY3wbyJsYQHCILfQLlOaERiMhoqzDCr2+sakJab1eVLsSP5d0w
    2wvzTUibk7kngF6E6840hLvGb42ZfMte3ZNA777f226P4Fgypvs3geLi8JbtPqqZ8JOI/g
    yNwflwRvYu5HfTnT/i4VaIWiZywJPX7wCUT0JJgddNCUTNiqOH7hi5RUzVshd26aiQyeY0
    Q/17nqZkT/Jk8KUshpAhueyB0gxM7miK4cDeMOFIAeE7SCBKIF7KI/q8NwyxU1ebjmDEaU
    m4HpCUeP07HOAXpNkA0DgWYv5msYwFQuNhUNJZRp/qpHpVgbneLNdNphiudO0gFtpY8Ux1
    2t+CYc/OaMNyTH3p1jAHxH6XQN1K8jkNjUZallYm26wl7Yumbvcp0qKam6dkBXKnjz9Sdr
    faq2W1Y51jp/IWwEA3z1I2mg+UlrJIox2iQecp5vlqwePjPTeTeHlPzWR90a1Tiw3hMIX/
    cibfIw6kcuoQUApljw6rWltqnTMWJYlP7ToJkxZ3a8I68xd+7Sr/AWlrti0w
X-ME-Proxy: <xmx:1T8wa4djJTnFmc8H1u7ngytrxS6d82z1j9za0TkYpn7PdMEY_hT76g>
    <xmx:1T8waw_7jUHrWt_QwfTNC_752fD0iIRI3IWtMFcIJYXLj2zzn8tkHg>
    <xmx:1T8wa7Q_ix-RSFhxfFM5PiNiRQaRivDIyier_cCcBnPGR0sPrLVs_A>
    <xmx:1T8wa5qsk-LsFBURT8mvPUxBZ5RAjU7Yr33EFxCd6e1oqLqV_Wkjhw>
    <xmx:1T8waxFZ-Q-vuqzY0o6hnXnm0C2Z1MoIDQp3ymk5nW5iRmtzLb-gKfPo>
Feedback-ID: ib53e4b78:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sat,
 26 Dec 2026 17:29:40 -0500 (EST)
From: Ian Bridges <icb@fastmail.org>
To: Michail Andreas Michalopoulos <mike.michalo@gmail.com>
Cc: linkinjeon@kernel.org,
	senozhatsky@chromium.org,
	tom@talpey.com,
	chenxiaosong@chenxiaosong.com,
	linux-cifs@vger.kernel.org,
	stable@vger.kernel.org,
	Ian Bridges <icb@fastmail.org>
Subject: Re: [PATCH] ksmbd: clear the cancel callback under request_lock
Date: Sat, 26 Dec 2026 16:29:34 -0600
Message-ID: <20261226222934.2949939-1-icb@fastmail.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261226222022.2948575-1-icb@fastmail.org>
References: <20261224212337.66978-1-mike.michalo@gmail.com> <20261226222022.2948575-1-icb@fastmail.org>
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

On Sat, 26 Dec 2026 16:20:22 -0600, Ian Bridges wrote:
> I did not find any issues in the code of this patch, just two nits about
> the comments.

I forgot to add my tag.

Reviewed-by: Ian Bridges <icb@fastmail.org>

Thanks,
Ian
