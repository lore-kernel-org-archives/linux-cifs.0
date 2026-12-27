Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.154
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798332401;
	b=WjQXdYku/r99cZ5zUVYrNNS19QNrppwTFnIQW7mWz+UlO8SxHYUGEWI7n15aif9uefMU
	 ZHf1OkRGx/X78lm3FY/KGJmcwMoAIjmhVRHYfw7eDyPfN6CCRAAniFFLIfoXvY11HRCoo
	 WMd1RzSaReYRmA2xFr8ZWOHwZVrGqTF2NNTuNQEDoZfvMda0I4Vc/oGVQt2qVmK2oSCNv
	 0GJ/YNTQKeDLkWU8T3Gxria50zSQpSZN1hBx6OwuSNVJfc4M1ITjnXDbdKB1Dtfysbazr
	 HsWNove30WWJA7ALvNAORqN3cSIEVlaifu+Mm+shB8tFUj4aZtcbsyqYPKqQox9veWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798332401;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=z946V/DeMSl/y6rJp5hXWXlN9PpjAY/t92KV6HX+OzI=;
	b=oDCMsOEAsWKv9qyXnAop3vdaW8m1+aZcZuHYSD4ZsnW4rVJWPMYFDFmH6/bn2G9T3VSD
	 pveBzqNRxcdRlSFCZktKUdC+Ne1gmPlGXIRDUx/96w7GUh0QibF5SwfHCZEvB2JuexCZJ
	 vqcc8UgQ4Pv20RDmQXV0nHwTo90xiKnukjb0nhm1GtnYsiHl7SB5jgFxqvdc2Wt9bWUHq
	 rUxd6MLXA79mZyDjjY/+SfhtpkHwP4e5gbZmEOhFPp4/iqBHjunzli+sQ+isYelUfoPlj
	 s1AyxK1mKCT+oZxojqIoE+/IkXkeXnUBqRMiIHEeLu4Hj3py4CklDsnTPpyzj2DWIKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fastmail.org;
	spf=pass smtp.mailfrom=fastmail.org;
	dkim=pass header.d=fastmail.org header.i=@fastmail.org header.a=rsa-sha256 header.s=fm1 header.b=pDfCyxlG;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=NV+OjdIk;
	arc=none smtp.remote-ip=202.12.124.154
Received: from fhigh-b3-smtp.messagingengine.com (fhigh-b3-smtp.messagingengine.com [202.12.124.154])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7804606A31A
	for <linux-cifs@vger.kernel.org>; Sun, 27 Dec 2026 00:46:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7804606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fastmail.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fastmail.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fastmail.org header.i=@fastmail.org header.a=rsa-sha256 header.s=fm1 header.b=pDfCyxlG;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=NV+OjdIk
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 42C4C7A00F6
	for <linux-cifs@vger.kernel.org>; Sat, 26 Dec 2026 19:46:40 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-01.internal (MEProxy); Sat, 26 Dec 2026 19:46:40 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fastmail.org; h=
	cc:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm1; t=1798332399; x=
	1798418799; bh=z946V/DeMSl/y6rJp5hXWXlN9PpjAY/t92KV6HX+OzI=; b=p
	DfCyxlGA+B+KRqDC3r04BD9dRvuzZrbzPjJDoWl5IgRZTCky1KrjxDATxlUk43u+
	KjFK8MzEtvwBkUgxcfprHT84K3uRHUMehZ7hAuO8H6l8cAihzIpASioG8pQzg4EN
	zcbd2gtJz2WiA5M7SedhGk3qkljCgwyBs655q0hBhe7Et3+arrxEBAEISd5ZOTZe
	2l0WUGlq2in+fT/3m5zwdffFhf6xkCpDkRHRQZzVmvX6yVV4bpTDqnSolGnRS040
	9kkoQivT3C3S+DbCjVJJaaiAPJisVkMXTr89zSIqFZutBZMnjffYG5D6HAHALd1L
	jVB467wCnna7AIlpsIudg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm1; t=1798332399; x=1798418799; bh=z
	946V/DeMSl/y6rJp5hXWXlN9PpjAY/t92KV6HX+OzI=; b=NV+OjdIk8kN5kGJMC
	Vyk/iup2M/Mw3dCQIhbLYLF/yUmh7iQSdiBpEFL42enon3MWJIaz6UFfmFh3Ekh9
	H7ISG9i/n3uxsZA5ofiRzeBctAzKuaNRqtWEuDXZu6LLS6Deq4NFCf0PNQhvzfC0
	tkxNGPvWK2mMr3Ul5YQeJCariFLI9WoTnPrmkMz/eWxREoOFf0FHJ0B9LVxhGNMn
	yjA9+H1s7LOE2aQu9SxyfjIYbcjC6wi97ERKuv/1P86AJt3KSdPjGB1cwDnSzBSD
	RbIBSCgLkqfQBA8txwhOsQY7e+Qb0I1BJzBOP9WYzEbGG74gHTuAlYuu4JIFx3HY
	IElew==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=fastmail.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1798332399; d=fastmail.org;
	mf=PGljYkBmYXN0bWFpbC5vcmc+;
	rt=PGxpbnV4LWNpZnNAdmdlci5rZXJuZWwub3JnPg==;
	s=fm1:rsa-sha256:PWHrAYe0eyIqOBVTmb/WFVhqIamLOXkISEY3z485/x3rjRo
	lgccl3NFilAmi8Dn7Q7/vF9O0dTDUPGt4rBfWDIgSSOMXXQ85Yf0NsMLqg40pyMj
	RlWxv6aMr4WsYgjvUpnyDgVgpm3NbJ/Fxn5gFA7uUQ/NZlbd/QI1FvAX63ps8I6U
	U1oBMkvegeoO2OptBcE4Vb+8YbXj5KZqky6BT7fYV3rzQDSHOMqGmtjK/ACVbNtT
	QidzimCgVF6E6PnwvBeEUBcppEzsJXa4HtWMtysB3vEBQlulFwbRFaheoqnnXxRt
	p59Hu4gpySgP9SIvTCASvjVTat2EECwJh36q2Dg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:b9TqEEBwho8p15eg+7lsP7KQmXgUfgZof/04zTBF6Jc=:z946V/DeMSl/y6rJp5hXWXlN9PpjAY/t92KV6HX+OzI=;
X-ME-Sender: <xms:7l8wa6UV_GUmJ6swIoxjhHJ7ag6rd5ehmPKrCfdmaS0Dg1chesDpmg>
    <xme:7l8wa415sfAIuVfBPG0scqFLMbgLoD0fSzczfixU_b07gNNVnliXwnsWIZDahu06y
    9vG0FNMeJiKv2VuwQ35741TkIfH4mGGM0J2swRa7eS4wCSvXqgZIEXE>
X-ME-Received: <xmr:7l8wawpLBS7HYew4_dbEUvf9ejcnz4KuCxmUFLp4DFcOe3VOTBxSwFRRjB9LIyft>
X-ME-Proxy-Cause: dmFkZTGdKLJJkfgplm0b7+ZVDTPHKKLZks+vcnJ5Il8kYxc+ynAX0YCkB6qMlxsRIiH+Ki
    Ai4dGV/4+SzCzqlaBI1I178d8qi4gLzUj6kOeSkMlOaOix3nORwrzMvUV8sgpl6oLm4jMx
    hHk5rCiqbC3fkUDXJ15mlPUsszgY+uKaAcIHtD0yGJw9aXBlFLDREwjbbLUZGeyd6+UYHl
    9vXSp4L5A0IjZgjdyUHW7ObnOYArHhVbWIaY0koPNwG2/wf0qY2A1bjTK1CVmme8ztIYlh
    kcW/A8LMCvNvgnWYmvAJK7u574HMvzE6q8Q37F9SaXC40R4Dv+Y5mbR6W+ZrDDMSUpRzSZ
    8GDnkc/oUWn9nb9VsYBHvebD44SLbXy/AlNynxnDD29boUh7KAZCwJSUQAI8A3if/3Y5gK
    FChX8mn5IQGOJMnYuiTml/hr6aTaiG4KaWgShsX7M9Caf7x9pp4FDWYFIiK2DxKiogCtr8
    m++/j6G0y1sF9/yDQ4I6mgEojItz6BbWldJU4BCDfo4/3vzhttnzQOtk8ih8616ShGeSZr
    Q2NrnEDBLmqaqTi/BANQMMDHu4TlacYKTEd9A8Zc2jya7oiN1Z8MSAVSoczob71psv+LWN
    NbKSa5Z5SyC/dQEFJ929hfCw5+UrKhvzdgkKd95KLXM88ORWa0yMCdFe5R6Q
X-ME-Proxy: <xmx:7l8wa3Vdk8GbHyZoVkeUd_NmyXaaoAz0HXQqDfY0lx6BHs3IUrPVew>
    <xmx:7l8waza9Rrf7OtuvXk7ujuJU66MZYzgQL0hXd-MKVTDq3EN42ZtCqw>
    <xmx:7l8wa8dzMitqS0oxi3qX3Vq8i8yA53BgBmkThN3MI8iOVMvjuBKStA>
    <xmx:7l8wa11xznmy9QqGOXDcb6eliIWYjn_Y9M8V7UpLSLggyGW1lDVKTA>
    <xmx:718wa2iluF4xSVVTMGLNdL9NqAV4UUpD4NLHuflctZIfyvteBC2CFE1K>
Feedback-ID: ib53e4b78:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sat,
 26 Dec 2026 19:46:37 -0500 (EST)
From: Ian Bridges <icb@fastmail.org>
To: Hasan Flayyih Abdullah <fleyah33x@gmail.com>
Cc: Namjae Jeon <linkinjeon@kernel.org>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>,
	linux-cifs@vger.kernel.org,
	Ian Bridges <icb@fastmail.org>
Subject: Re: [PATCH v2] ksmbd: check the DACL for the access an overwrite needs
Date: Sat, 26 Dec 2026 18:46:33 -0600
Message-ID: <20261227004633.3172863-1-icb@fastmail.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261222122317.2692-1-fleyah33x@gmail.com>
References: <20261222122317.2692-1-fleyah33x@gmail.com>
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

Reviewed-by: Ian Bridges <icb@fastmail.org>

Thanks,
Ian
