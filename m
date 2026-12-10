Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.152
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796945879;
	b=wVruTVg+a2ma0RCrXUZpMoBvB7PjWWx/P7A6ohOCjBw283487jPQecKdyCixdfT/8GYS
	 7iW4T7Os6V4k3rRQKn7CUtRkKSZynisQ2gO0iCvBKRH5BEO5QBT8XVP6Rfd4vw+O6Pg4t
	 KFTFPnbeQB+FABrw//RxjWwjIzeFg4wrl4zPgHXjCeQWhjSTSfrOPouK3T00WNnRAYp2h
	 YjFBymAphT1p72slqdKreOc9S7vKTPkfBNH5n1ZK4+TcQa0bYmwhyT4Kl4qOUZykpBCB3
	 o1fUR6+pK3y+X6FaxDdZizZt/oQxd91NyMBvh0A5hepL7mkjQvu+asVjTmFdS4lcW9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796945879;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=uq2APZ4SYCky+2ZV+mcvxZfyZaL6IEB8+LyPRSEdLSI=;
	b=fOq5VPvj2ccmj64sNteIOo2g9JLMSOYJdvEcxIOB4sLtVPeQXNknBDADogRgJ+6BZvUk
	 ZCtzFXbUvyP6TGmCjyvQ40uSh4D0282nDRf+B5JY3Hp1NpulejS218wO5Z1chw4ILrEqo
	 sjwYSQH9cQKLIFT7ryi+cIcHVNMTbBktOrq3o194dqVVsLrSd+jWxAqa1RU6ytmhDQpWA
	 xYB6oHkU/e4+F9ywO+Bpbx7Q3p82bWxQbK1UsBNVxfPIdW9JcNXel8YsvBmd3fZKKInIn
	 bmI7I8vlKLpP5lKQN7f7Q2q1ViW+k2FjuoahPlpjIDsa30G/CSJZuQUHncYYgaIhmBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fastmail.org;
	spf=pass smtp.mailfrom=fastmail.org;
	dkim=pass header.d=fastmail.org header.i=@fastmail.org header.a=rsa-sha256 header.s=fm1 header.b=kX07C5WX;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=OTr92Utr;
	arc=none smtp.remote-ip=202.12.124.152
Received: from fhigh-b1-smtp.messagingengine.com (fhigh-b1-smtp.messagingengine.com [202.12.124.152])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DF69606A32E
	for <linux-cifs@vger.kernel.org>; Thu, 10 Dec 2026 23:37:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DF69606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fastmail.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fastmail.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fastmail.org header.i=@fastmail.org header.a=rsa-sha256 header.s=fm1 header.b=kX07C5WX;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=OTr92Utr
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 786487A02E3
	for <linux-cifs@vger.kernel.org>; Thu, 10 Dec 2026 18:37:56 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-06.internal (MEProxy); Thu, 10 Dec 2026 18:37:56 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fastmail.org; h=
	cc:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm1; t=1796945875; x=
	1797032275; bh=uq2APZ4SYCky+2ZV+mcvxZfyZaL6IEB8+LyPRSEdLSI=; b=k
	X07C5WXavQvQRg7tudiYrJkGBKyeYWy3bXuguu4xLkKYOrPuPqUH9d3YXX9tpO34
	Op8jIQNLroXlmhUu68tBcCerE7em4+YGEtWeTv7HMnjR/meKUPE0h6hrIdfFvzG6
	rsdOK9f/a37RAEHtrtFRvGqt8fWUatNSCfckMtPS7Y8OBQJsUYVRigp62rWBYlFn
	lrO8PPYAuB0oJUzTnjE0MgeH81ITfm0Cm2rZFRX+ERNn1man5snvPD0k3C4I8xlH
	2oICuHhi30zbfN94qSdjx1HdNT8AI7aU6wXRCYXrBFn+U70T4MQlNamtQt622sLO
	NcPh8Em7oV3O7GPcQxNGA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm1; t=1796945875; x=1797032275; bh=u
	q2APZ4SYCky+2ZV+mcvxZfyZaL6IEB8+LyPRSEdLSI=; b=OTr92Utr/HFurhXIN
	nhr/AubfyeyImdIYpDMo75vsNfDGOvHJdq0msyMdkU2ymSHkWkyCqbBobMVbTutG
	pziqGvW8d9YBhvfcrbCwP/zCCZ0x/C6m7oyUTQ9KHoO0LRaMeDuYeYdQlHFz7hDj
	qBvkZcqIDxDsXGTPdULyP8rh4ArlJXfb2glubQeNbVs0RO5hyAuxp2Wi2FqxP8UC
	TtNpKsP4vmfHx65sVDE949Qs/3qegZi3PP+sGJyT1sJTUJxR6C4r2FxusPBfrrWn
	k7Tppmz/Px+pn4bsYOgNozEZ+22bd2MqWEQQPhwq/uHr6+I2RtYfsj0fYKGi0WX3
	leaFQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=fastmail.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796945875; d=fastmail.org;
	mf=PGljYkBmYXN0bWFpbC5vcmc+;
	rt=PGxpbnV4LWNpZnNAdmdlci5rZXJuZWwub3JnPg==;
	s=fm1:rsa-sha256:gpuHY5/O1YWJAfyWVAeFEfmcc6XkFHxrG9vJEZQRsHZYMEu
	CmJj4/SEeKxHJ19l74F+DvRWfxTVMRd0FNqjwrnNNYcoIJG/OZypIIFo1wJwoiop
	dVEUNuMYiz6lIKcFW4ACFLlvrTATEFpIxFdIjmSX3COkEnsEUDMf6Cf1WiZN8G6n
	GbCt4EvDTMC+B0YV7O0sErKf/0gA7SkHPppLpUlHFHavtRUXfvagZuTM803nupnU
	EKF+p2nIA8/eARqEUTSSWMidsARmJLZzboS2ZvPuhEBwMxt6XQF310nt4jDHOL91
	fRnThjsKeP+EHSqwEVLgVV+nnjHMFPPxwgZIwYA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:95KEhqLKYoM9f4W1oN26qca4C85o2O7wLdZ0f3qemT0=:2Kh+c/iFwopNY8NjwVnAVwDOlUK/oaocDotnNO96umM=;
X-ME-Sender: <xms:0zcba958sVgwD-TeSEWXYV935v6lEKfZ_uE1t9k6MDSTDq4oOJdAIA>
    <xme:0zcba9KiN9mJ_2QiwgQNx7RphAhB48SWUgAfERjmUYlWt_8Z91YGHSHyj5zNqOP_7
    7hUf6JLufBbVnBYNAbcd8m_1-LrinPt-0BsGFkmcnraCI7ak6tHziw>
X-ME-Received: <xmr:0zcba2vb1JnCsigX4yX4hNjXNJlYahoE7iY4HqYMFuccJdB-ZGW4kmN54mX1guSN>
X-ME-Proxy-Cause: dmFkZTEj89qXqJdwbzdFmhq3Obd3qSZnqX2CDPizPB2gmYN72gqwYgA5E67tenGZC7Kl5Z
    Zxf3tmxB/8KCNGowgQlzfRfWscdn9R/vgxD7fWqjyLTbgL3lhfDXFhXqDXy9mls0/th29+
    oORfCIt6pcdt/qUHe5h3zoSrbGsM05RW8M7utaLc+Hl2TEjtCFytEJtD2RRy6osaJEC8p9
    HnTb0rZ9cLYF4dFy5uTl/MUQ2O3/yhBwfyMJsxJxfuZ4cmlVZdGtrK9qVz5nRtwqdQNdsW
    /I/+n1v65+FophpVR8F3LnCQDN0Uik6+rHPmDmBVg/pLtjeZqPAt3Be6sFjWDNirnpzlHj
    bnf7hYK85kKumISRokoelLjYsEh9t+9aC7UUqKKabppJVMFvBNh4dVflYv/MJVRuiNP1JT
    ENfJ7EaSKo49ts3I2nO21hNGu1BxsX7zM2RM8tH5TGr3GuvQ78bbhs1tJ4vzBTHIVd6r3Z
    Ot8OnaeMxMOBO9ttoXaIPA6DinyNRrOc20pNuRVpxSPhYtDA4Gf0Rd4QWs5aUcC8y5TBwa
    jljPlx01D5h0S4QPX/m239aRvE0hiZkAJY/Veq6FhfZn4spSdKhNq+sDHgvwQ8wWxr2+nC
    Gkcg/Xiz64TFe4daxxmQgVVZNe5WuYP4YrPJRM2K5L+MzUck2DJfKQUmitLQ
X-ME-Proxy: <xmx:0zcba8L8Flw-txB1OGyYFQdkBoScdptTrw4jFkJYNw_9IZtSjSCAPA>
    <xmx:0zcba_--bGPegbG3dtVaKQPuc5gAf3PnpavM3GiQ23cfhM2nEvnY6A>
    <xmx:0zcba1zMR5ATEqpfvd1OrXWWFMArNXDhMGqKdPav6r9v3Cz4M-DcaA>
    <xmx:0zcba84G15AzKd7q0u2RL9CGwSAVWzp-G_tQsU-lfUOESgak_Jrd2Q>
    <xmx:0zcbazwz8SV7wuosAQDavF7G2eCjKey76Xc3rjka6mnOR007VvWAvbdF>
Feedback-ID: ib53e4b78:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 10 Dec 2026 18:37:54 -0500 (EST)
From: Ian Bridges <icb@fastmail.org>
To: Hasan Flayyih Abdullah <fleyah33x@gmail.com>
Cc: linkinjeon@kernel.org,
	senozhatsky@chromium.org,
	tom@talpey.com,
	chenxiaosong@chenxiaosong.com,
	linux-cifs@vger.kernel.org,
	Ian Bridges <icb@fastmail.org>
Subject: Re: [PATCH] ksmbd: do not match Authenticated Users for guests asking for MAXIMUM_ALLOWED
Date: Thu, 10 Dec 2026 17:37:49 -0600
Message-ID: <20261210233749.3014516-1-icb@fastmail.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261210184233.287-1-fleyah33x@gmail.com>
References: <20261210184233.287-1-fleyah33x@gmail.com>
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

On Thu, Dec 10, 2026 at 09:42:16PM +0300, Hasan Flayyih Abdullah wrote:
>  	bool open_max = maximal && !strict;
> -	bool authusers = authenticated || open_max;
> +	bool authusers = authenticated;

Could authusers be dropped, with authenticated used directly in the
three places that read it?

I tested this on ksmbd-for-next 4f1fc2af62f with KASAN, in x86_64 KVM
guests with an ext4 share. Without the patch, guest and anonymous
sessions that ask for MAXIMUM_ALLOWED get the rights of an
Authenticated Users ACE. With the patch, they do not. Authenticated
sessions get the same access as before, and access-based enumeration
lists the same entries for every session. smbtorture gives the same
results with and without the patch.

Reviewed-by: Ian Bridges <icb@fastmail.org>
Tested-by: Ian Bridges <icb@fastmail.org>
