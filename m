Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.153
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798157382;
	b=NfAZW2ozstXNeJ8d9925/vG3hjV0N8X4b9Anf86YgtIjvzFdAdm74RJuVERD/pIkf3RK
	 HrvhcCNlXDPs7/3T2jdpoBKS8wUIcAutkTPbGdnZko2DCQnWPQ+MquQPpMs0BOBfYByiW
	 vzQCmM5iAypxwncjVWiw2OKZUQF5/VicibAKTpuvvUNRNlT2Fg2rsP70X/I2XQbEUyeH6
	 tOwSHM1uI+ryrYD0xtsg/6cfZZ0YWLBYAeHGpdJm2asvEGwAUxXwIlFEj2eC3P3R/LoOB
	 R/ywvVZBO8aGHPwvtt1Y/DZMuKPkIMBi8Bj2sN6zg/iWA3eetOaB0N1LrQlvqkwtoYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798157382;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=jsVKLSCEMzh0vRs1RMOu4eFMMG7NVkeJ83JtbRCo6QA=;
	b=JElP59xcT823G38vLur/ueDCIK+T5gvLHH8z6ouGc6nYSr8Fd86RUhtqs27cqgZFtRx+
	 0EOPT+HXkuYRYXspq+vbS05cd+0WpEN6g85zd4eh+wORU2sgEjwx2MniYO71n1RPngiUN
	 xGSWjWPDLYYkCDigYfF5vaEqcIE0Qdz+e5dhaTeL8DA8LSMM0iN3GiIisH0GPVymJoUC8
	 doZJ4vjEwXcAhye7W20yVN8efk1OlWgzRZJpCX2JAonx0ZUWAxZYBBXwiVAHv8ZJ+Jm9v
	 GBTK+2BKDw1CD8PMEG2Zg5iLB0RQYklJJyNTEIaxqAvGrhlbSUleJ2gJQnJl/m4Rb3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fastmail.org;
	spf=pass smtp.mailfrom=fastmail.org;
	dkim=pass header.d=fastmail.org header.i=@fastmail.org header.a=rsa-sha256 header.s=fm1 header.b=FogPP+Ig;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=OQKxef8s;
	arc=none smtp.remote-ip=103.168.172.153
Received: from fhigh-a2-smtp.messagingengine.com (fhigh-a2-smtp.messagingengine.com [103.168.172.153])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58521606A33E
	for <linux-cifs@vger.kernel.org>; Fri, 25 Dec 2026 00:09:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58521606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fastmail.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fastmail.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fastmail.org header.i=@fastmail.org header.a=rsa-sha256 header.s=fm1 header.b=FogPP+Ig;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=OQKxef8s
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 8F2DF140028D
	for <linux-cifs@vger.kernel.org>; Thu, 24 Dec 2026 19:09:39 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-05.internal (MEProxy); Thu, 24 Dec 2026 19:09:39 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fastmail.org; h=
	cc:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm1; t=1798157379; x=
	1798243779; bh=jsVKLSCEMzh0vRs1RMOu4eFMMG7NVkeJ83JtbRCo6QA=; b=F
	ogPP+IgTgcFY0zyPTqv/qow3OGqxASoTOtnQXlQTVwHXaQrhmokywUk9NRYK6Ifq
	XVqLd91Vuk4wkJWV6zunqnusTIXwhb4B1h1jn6wxd6E8NWuSRXgqnhoi01lzqDVZ
	nqsJxrN7/YNRHB8h73iKn89nkAkC18B/naRAiVRxUqUyo+Xkuw5DVTRnNkzRlvhf
	J5v59nXYMqE5t5/y3x3Db7dvp49aJjUge2nQzOglKv/TLkUVZPDubrzeVIs+J/ss
	VLUo4XI1y5/0WP6GBY/xM67KAu9FDSIv9X6N9rake8f2TGbXRErL+T9XmL1nhYXg
	d2Co0p5479Iqn97JRsEug==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm1; t=1798157379; x=1798243779; bh=j
	sVKLSCEMzh0vRs1RMOu4eFMMG7NVkeJ83JtbRCo6QA=; b=OQKxef8sDff5/WEtf
	d4yUJATqJPKpvDRuD0Wj+u64N8U0MUeKtZPCBXVGgIbPtkiabNUn+A16kn/hwwj5
	IW1JbpsM1jkY0g01H869lOAwiiSYwOHqKbekAHxdO2fpk0UEBuBWelbTiGkyJtOT
	BUtuujJDwV2gT3K854k+RNzpSofaK81evLZwDAYLfpWCCo7jieGOVtJlO29Q4JQ4
	VrzTcRVfozjp47Y9qcHEuJDE+VWUJ+yHWnY6nGSkPRUr242AHe536boLMUYaMZjw
	lSikNfRBcZJxcLIwK/cTkLuIBGKG26L6zLBbXwyrKeOIG0b1SVVIw/ZGbtooXef6
	4ZCdw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=fastmail.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1798157379; d=fastmail.org;
	mf=PGljYkBmYXN0bWFpbC5vcmc+;
	rt=PGxpbnV4LWNpZnNAdmdlci5rZXJuZWwub3JnPg==;
	s=fm1:rsa-sha256:m+mdx+piNZNYTQBwDLQErIn0mvMAk0XlJswc6CLpOGhnVgE
	kCrWxbBCYooCYdR4eN187K+8BUtA8AZRh7BGYdGLGaH3k8Q01FsvVHeWUeSqx8Jy
	34XfPp+IB1N6OjgoZirLgdlrLGAHy0bTH1nUe5pL1zXP7TIiKHMtEkH+qZYGirCk
	HJm17jul0GKqgd1rmQmpQ4obxIirntXqDEy876OjGeUYjVBFGWkgvmf+CBqj94p8
	A+cFOpzG+Qt344SYnffraXH6IHV8qC66jHlXyurm9qNih6KBLpO1jSXJoesp4YSs
	10unRqvxDYbl3yr0SoKxhp9FuH9bZeBsRG0Z43Q==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:YX5ep0xBjdStDy+Th259MTZ3ACdfKXIpGaQdyw5rBQU=:jsVKLSCEMzh0vRs1RMOu4eFMMG7NVkeJ83JtbRCo6QA=;
X-ME-Sender: <xms:QrQta137dtTahVb4j4qXK4p05HENhFccgNGzFvvMhFnFpbKY9HIY-g>
    <xme:QrQta6Uasx5iWqyIkTU53oH1OHxQcvR5u1jWCvBhgzm_lD3Lndr20HL6KroN7P78f
    3gYAC9lzuFlPhHtWC0cnDs3E9HMNIaIOjBi4j-StKvkE-l-nBAWljed>
X-ME-Received: <xmr:QrQta_PZnJka2MKxZ9UUypPIdtKv9CmBpaJYzECwj9mbFAOlfM3Vh5QJ4y2WbyKx>
X-ME-Proxy-Cause: dmFkZTEeyIjGIHvW1tmF2iPVK60vGhaNX3Z68v+YqeciU04SKuYvzW/lkJXC3B1NXNW8B/
    2wTwJJG0tYGe2OkLHHifceb+aDx/AiJU1simkEqNWE/zBCwHUdqjlsZXXUXrozAmg4/S7+
    fORnV1ZFkW+Cw/e99THlag5WCcchLaXXpZ42209HFQvGeb/CrBMUvS9OU3tCb9Ye4V1o4K
    OfkIYj41Z5Rr2HxIj3GJQ7fukJaG4Gg5amyw91jHgWhz4KJiv8DRJ/iftYlmpIpyVGiFXC
    Db1G6FFf/JvwJ10ZeC3F9Sse2cyE+10WQdw72us3fp1Ckn92Q3ZKZr1b+Uk4fLe5bChlqk
    xrH7X9UTMxJq/o9xvsq1AuviTw+HSP9IQ8Y/KfUBI0KT8MQtb6EDZHZBN4zZ0bUg7kp2bO
    grqOVBuueWFlqdJtkNeaAULHKsiIeBWPRsC+x9oxinREVL2p8Bz1DucNqJXktK2KDTGI/M
    Ogi8aXti+rXr28nUzXz/u5cyjAVnpXvkke+kDFfcFrqBYNEexguRrmeLM8R25h8YPGMcyq
    67CVCroOqGPvD2oJ57TQGTUSRxEZlB3bfS2NNeS5tnTFqf8BqbIztXrBKwy/8JrMDfbwJW
    1qNXgHMIIAM6hNAyVQTjiaSzYIwypIeMLy9l90KdYvj7HYP1NkIsUN/dcqCg
X-ME-Proxy: <xmx:QrQta13xgfA1ECSH6kYtiR358gMGxic7N8lWKwtThr35LoqKAkltpA>
    <xmx:QrQta7RttB3mhqVD37YTcFYulcjExHTpLVvSMitx3LSSGa04sAEOiA>
    <xmx:QrQta4nYg7fnSsntwACygxhGgu6jD8ClCGzzyhn6zEUUCYpu4TcVMA>
    <xmx:QrQta8OBS8xeOrnzOLPWXONS5DMdcGcdCYrWT4VcyHnR8QBGAdfFHA>
    <xmx:Q7Qta_t9msT-6uncmL8rHrBCEz243fMdXQu4fhJRKVqy1Bkk3mAeh87r>
Feedback-ID: ib53e4b78:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 24 Dec 2026 19:09:37 -0500 (EST)
From: Ian Bridges <icb@fastmail.org>
To: Yonghun Shin <choam2426@78researchlab.com>
Cc: Dairui Zhang <zhangdairui@gmail.com>,
	Namjae Jeon <linkinjeon@kernel.org>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>,
	Paulo Alcantara <pc@manguebit.org>,
	Sung Byeongchan <tjdqudcks0424@naver.com>,
	linux-cifs@vger.kernel.org,
	stable@vger.kernel.org,
	Ian Bridges <icb@fastmail.org>
Subject: Re: [PATCH v2] ksmbd: reject durable handle reconnects through another share
Date: Thu, 24 Dec 2026 18:09:21 -0600
Message-ID: <20261225000921.1815016-1-icb@fastmail.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261224011847.694-1-choam2426@78researchlab.com>
References: <20261224011847.694-1-choam2426@78researchlab.com>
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
