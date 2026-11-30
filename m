Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.156
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796001780;
	b=uQ4/Da66hVCVNgKSUsATshJMnvnkQxiRm3dU5fdP0vcj+4UGnd0h/V1gjAfvGWq1uCIo
	 hRYDUUOzZyYmnvjW8NLulYYy8GZWKcUy7nSyUhYj8/mpS6uAkef+YKO7LYLuE7azB//e+
	 elaiSOffw2C30qvw23Wq93wDyAfoBW+b09nUvM6/7tJgdf2HixivOAd43N0JJgjoCRTlM
	 Ig7K3ECYE1BTi1I0G597FmR4uyCwO+dsLSCwzDnKAQwPUTH2X61GZnhBDSOuNdgQH556d
	 Ry3Ea/+vqwPYxXO4l85qJHSqnI5+lkk44AOmmGaAF+SizCueadgiW72JDRoXFnogrzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796001780;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=jsVKLSCEMzh0vRs1RMOu4eFMMG7NVkeJ83JtbRCo6QA=;
	b=UBl7HSge7rfUIrjwXkt4DDbU9XeM0aaF4mqohzKAtWKbCrzMlcAEP66OLaKZQr2pGiCb
	 1vRYydRMexE1EEdMMWtPjHNNxepTcHL2wIrvnUpUo4bpXyX9xMw4zwuliaa1iLxUvYgz6
	 h7i+RSxiZyK5DzwymARHhrczAh4BRJMf1IlMTSfkAJhDeSMDcvmZtFXbFSGiIxf7Qd+5l
	 aG8Tac/sQipkqvykbxbi37N9HfxE3reTnHCClpn0jzqr1GwXpUIrwMVDzgJHmqdnj+dFD
	 vKynIA2NLIXRgrWg6g+iaL/nnw+m2F59aQsvsc0tTpuWSPo69kBWCp+UvzGr4TqEYhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fastmail.org;
	spf=pass smtp.mailfrom=fastmail.org;
	dkim=pass header.d=fastmail.org header.i=@fastmail.org header.a=rsa-sha256 header.s=fm3 header.b=lZc1SePx;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=o3Ifof68;
	arc=none smtp.remote-ip=103.168.172.156
Received: from fhigh-a5-smtp.messagingengine.com (fhigh-a5-smtp.messagingengine.com [103.168.172.156])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1250606A325
	for <linux-cifs@vger.kernel.org>; Mon, 30 Nov 2026 01:22:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1250606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fastmail.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fastmail.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fastmail.org header.i=@fastmail.org header.a=rsa-sha256 header.s=fm3 header.b=lZc1SePx;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=o3Ifof68
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfhigh.phl.internal (Postfix) with ESMTP id B603F140016D
	for <linux-cifs@vger.kernel.org>; Sun, 29 Nov 2026 20:22:57 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-01.internal (MEProxy); Sun, 29 Nov 2026 20:22:57 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fastmail.org; h=
	cc:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm3; t=1796001777; x=
	1796088177; bh=jsVKLSCEMzh0vRs1RMOu4eFMMG7NVkeJ83JtbRCo6QA=; b=l
	Zc1SePxYnqHfmZK+NnwmY8b6kdVkI+Gh466eIrvlipdb5BFDJIGmGcsBG51OzQpl
	VnDmFT+acCROU+NI5BKLCYWDzW9JCY+2yFbnsHtwfEsred6+mVNGfJNvg/pbkBv6
	qJ3VylFnvTDcCfUJVQA5InYeixzd86/XjBT7AmVOT5JuzDyeylzyqBS1RszA+RPL
	r6UBb7yuAHR93GU6wKCUgQ8YlpfkqG3yJpJwsXj0i266pRLFtT0aVYlQ7D6i92Rz
	f2nT6Wnw5YnCTwhmKZXg08hyuzN5eoJ4qzNS+EoABMV0VOXHL4JgRZyCGsNLCVfF
	QApJhfzT/cbgooOUtTzoA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm3; t=1796001777; x=1796088177; bh=j
	sVKLSCEMzh0vRs1RMOu4eFMMG7NVkeJ83JtbRCo6QA=; b=o3Ifof68pPky8c1E1
	bvCmeLSCasHMv6D2uz0u+3VdnWUqtnGBn9T2kgQu+cDpCSpZS29VF7i1M0jSTVFb
	/cuEMqK0f8vil6QWUz7QDsSZiue4LFiAWfBK1oDx/4uSS6Coscw0Nsay3pSNOsm0
	0IOrJdTADA1Nu7So6U/Gu4wuYAAvu2uUO7yl9grzd01lewC0KbvbAAOBjm+LOuPv
	cTYCCyzv1AwzBakG7Bh1w1nKcJDnhDVfOW9K1euqOVgDkG6pctYji12i7I/D3ti0
	f26ccjl/3ThFF0z59jlMHKmgVTk0hcebZiFn7HKr+04NSon/fQaqrqf81jYxlc4R
	yBo8w==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=fastmail.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796001777; d=fastmail.org;
	mf=PGljYkBmYXN0bWFpbC5vcmc+;
	rt=PGxpbnV4LWNpZnNAdmdlci5rZXJuZWwub3JnPg==;
	s=fm3:rsa-sha256:G6ym44tYwOq47wkwriSkJCRhfU3tORdBPAf5DqF7OCSE2ql
	RDxGfUKJgPzFxw1gKplL+N5ApRVWtd7nswerv5wsGgUdYB7LoASnQ4hq6UADXwc1
	MUtZ1AIBG8YzAbwlT1/zMMBwhnweHjki4ZX+wb9YSV1cYNe8OFP66C1SY8OLXh3i
	MpHq5TBZ3EEo+ChqSbbBgLj3WN9uY3uBrCfFNq0Nu/7L/tfFugCsD5BPurrlLloy
	DJKmInxiAWChqxwSLzPwOsKvGUXNEjahPNy2Z6xVl/DwCidaQKvFHnE50UEljPyk
	zCNyAVBa07S4ZpYj3xhKDaydEVfVDPEDwRM385g==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:4z010m1V+nwQCt2s7jTulrv/82rNPnfex1yXuOS03WA=:jsVKLSCEMzh0vRs1RMOu4eFMMG7NVkeJ83JtbRCo6QA=;
X-ME-Sender: <xms:8c8MaxCjANfxSM19SiqV-Pn3O6Pk-AfMNv8a-ZvHgdcy9d5UfKlwDQ>
    <xme:8c8MaxzSU08qN9nLqto6NkebqnZb8gCE8f3_ht2gCXSpelYS84hqzaXGHCb3OxZg5
    wejQ9vxHB92EFixIep49KWsOoi8a9KtQf78x1lqCRl15Vpq-3wEXXLD>
X-ME-Received: <xmr:8c8Ma-15ifqFvE-lsbTFd0Tm8syLD1TjtOOj-IA3CxVjVpkgtvmwqkEnEJlFOAUX>
X-ME-Proxy-Cause: dmFkZTEDyEjMFQoKC3TnhNd6/blrdHIMfek0W/vyZolZCNWPcLBxN+bqmkTmIDkRCicomN
    Mhd5fZyO1HNMqOdEJnzZ5R5BItHiCngSkEPFZt/D0p32mgQXNGkgTKcs/YeHQCCMktRdK/
    WJ+dm1orX2S9M3FoUJC1HqSf4Jh/rpe/K0YCrja4pp3DkTUAvoosXCSK/hZZTo2SY9VT7U
    lgQyYaLJnOW9AiS6306Es1W4rhncQYdmlLKGDOJV775p61zt7ob+0OP96Y3JaU2Xe+9OVI
    dkdfycS4YofNCfTgzfDD1riv5liVGayKjsjlCPwP5/igIfXtRIpiZUiTI23jXQO8ccA+Rv
    to0Fij9iYI5fZQ6B3vwwA+xW7rkq0XZAS00eIiYSMzyq6pHwZvnbmTaFy50pgIRja//xud
    oJlwXSAJEQaUtLSWBCKNfcQGAa256GNLCeEqHdM8J8Pz7049rAOTcrvqSb1SFW7QT4WZDy
    GjGgqCQb8D5lizmSKFjJJVfEbMJKnqI+XQ28iY4N7MBBbZUMifXJvsEYLUNHMCUipSqfD4
    iXgE0jSW0ILPi12f/n/RRKfqD3XeTkw3LPkLiNG0uRnZi/VUXl+buGVB7PrFu3v0tpmjka
    EhISLWETqOfIFoAYEg+FItQ1XsEZY5yKTgOjCZgPo718iYynFi/rnI05RIkQ
X-ME-Proxy: <xmx:8c8MaxxGP6slV6Q5xlKVTAY1ST_UJv5zo4G7vFReEQqtsxW56aOGjw>
    <xmx:8c8Ma1HWcvQPK02u1tfDOGXGUBSqsAsk4syZ_4a452h59QfWcRW6UQ>
    <xmx:8c8Ma0Zma2R7jIfVabNgP-uxRzTx4I2A8NAm_1gNv3lyU_asSr7gtg>
    <xmx:8c8Ma3DL_6_Q0k2hRDFPjj2xZYE32ABU8dRKc_zD81QWBvW38NM5KQ>
    <xmx:8c8MazdhAzSSMV2L7DCawVXQUMsLKZqQIrGoca-jlgK--YBo6M6cw7uQ>
Feedback-ID: ib53e4b78:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sun,
 29 Nov 2026 20:22:56 -0500 (EST)
From: Ian Bridges <icb@fastmail.org>
To: koray.fra@gmail.com
Cc: linkinjeon@kernel.org,
	senozhatsky@chromium.org,
	tom@talpey.com,
	chenxiaosong@chenxiaosong.com,
	linux-cifs@vger.kernel.org,
	Ian Bridges <icb@fastmail.org>
Subject: Re: [PATCH v2] ksmbd: zero out file_kattr fa in __ksmbd_vfs_set_compression()
Date: Sun, 29 Nov 2026 19:22:49 -0600
Message-ID: <20261130012249.2009354-1-icb@fastmail.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261129235524.676744-1-koray.fra@gmail.com>
References: <20261129235524.676744-1-koray.fra@gmail.com>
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
