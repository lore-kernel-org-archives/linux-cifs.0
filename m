Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.155
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798501492;
	b=Lvl7aJjFpTgsFeZ7mlUs373QRgkqnUvBCAIdY94mMxTGKANuTmswB5TxgF5PBGBKlSxh
	 PDsVrb1j/JZA0Q2jArLlZHKGICkkgvTqOF4punro9Wgf5u3o0iU41+fOocDFjJnXpVsuh
	 JP9OmJBK5XFLtspZSIxqDACh7o5JB76pPsGtsznjSBQqUYztdoiGtdRNS64tzD7TEnI0+
	 EOuQ3G1j0uSgb2hy2uX9MGp/ycxDkArcJNCoUQThccJxmjkJo+8cFRMaCRwVWAiffivpG
	 U1mtPH3sfdWNGmVHvrOPZLpyc6HgyMcTxbE2C1o82eyeG3vUHed6xHgM1oHhQ2pHq/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798501492;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=xUI1MCCmiEvCtOmMQcp5D/IDJEzyoTa05snlyCZoK/U=;
	b=SQCdn8HIsP9Y2D8EIHAcjLDmsgD1b6NlnTfhlqLhgVZtPbkndH0ZQKml8Aiv7R/aGIed
	 Lmf4XeKvtWqrSGOc1EVZkLOip7EJEbwxUnHAtURsm1Od9m+minFUrUkAe9lgLfIRKxTMQ
	 JICStXW2tU2AB50RiuMOKDDhES67YhZvHPIyBI7uYAvCW4vmn7F0YumLvGknEk4KNakCH
	 NAa7aNdTk4ltRxmx2ZrWyJR3yM/g1WA4FcNdiOUcVKqixjE2XL4w78+3Clf7jwvzQ3fRZ
	 dOSMId0uHnv+MqGBGkPwOT6XHfvpMEU9+zR3cQKkiSblxq0rrxitiLDO152Y+qVGyEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fastmail.org;
	spf=pass smtp.mailfrom=fastmail.org;
	dkim=pass header.d=fastmail.org header.i=@fastmail.org header.a=rsa-sha256 header.s=fm1 header.b=bFW+VlYS;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b="NeHH/2/e";
	arc=none smtp.remote-ip=202.12.124.155
Received: from fhigh-b4-smtp.messagingengine.com (fhigh-b4-smtp.messagingengine.com [202.12.124.155])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BFC4606A330
	for <linux-cifs@vger.kernel.org>; Mon, 28 Dec 2026 23:44:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BFC4606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fastmail.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fastmail.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fastmail.org header.i=@fastmail.org header.a=rsa-sha256 header.s=fm1 header.b=bFW+VlYS;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=NeHH/2/e
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 6DD1C7A0137
	for <linux-cifs@vger.kernel.org>; Mon, 28 Dec 2026 18:44:50 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-02.internal (MEProxy); Mon, 28 Dec 2026 18:44:50 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fastmail.org; h=
	cc:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm1; t=1798501489; x=
	1798587889; bh=xUI1MCCmiEvCtOmMQcp5D/IDJEzyoTa05snlyCZoK/U=; b=b
	FW+VlYSD5aRTSqAoXJKZKQjUWdTVuOWw3//JEGsjTHH8CxF63UAHZZnBH/ysBYRF
	5Ec+ff8/6A/B6fHgm4/xn5z3j17Z1fxLn90a20ncpldEDdNjVq/nLzOhnvXf6LCg
	yn/70HnDkrEBdqM8yVFlRlk3YGFv2MeSNer7gXBHEN+TiWfM1AHi+MndGL1oaGQK
	MimqY3xjGZ5lnygrhBSzR6sdZNfYCekF5+7RQELqW/+aZGT5V+Gw4q2U5nnaOumK
	eO4brDUW3/QG6AB510VyafAF8VwjY5BuWAhjZxj94Go+3KobXj6JDFOZ2LfPnA85
	xlBaHkH38h999pZ4vKhXg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm1; t=1798501489; x=1798587889; bh=x
	UI1MCCmiEvCtOmMQcp5D/IDJEzyoTa05snlyCZoK/U=; b=NeHH/2/eNyXqWnfDg
	tg2OSFBe1q0iw6DXh/3bevhoX9dzEq9QOmhc4RSkXcbXiOEf8zPofLnPB8iyLG+6
	QQvwqXqeB7RgDt+SuQUdzSXEoyUBjHrkDkGfbD89n/G6vN5g/HidhPdqkWVqwY3b
	kco3E/rmlbbRN7j7XO+pXNyUHcTmzvgJ9GUoL1rPa834j7kI/39Obnn/0qwmEG2u
	OfOC44XUdbW5H9tqvOKL5MJtY9i7P+sdGhtYShkLGhHPZnnLgrpsD00CmnuTy2S9
	c32X+mYNEcCIIox6RhkAEZHMckfaLD1jVvdZoy7KhaSOtp1FoR6Zgu0abM4Rg2Ou
	rD7Lg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=fastmail.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1798501489; d=fastmail.org;
	mf=PGljYkBmYXN0bWFpbC5vcmc+;
	rt=PGxpbnV4LWNpZnNAdmdlci5rZXJuZWwub3JnPg==;
	s=fm1:rsa-sha256:KEqRL9hRSS6v9DGb+0wPAgBP21vEus7LdfUprHpG77bI12H
	pW0C/WQv/mn/uhXoSIEecV9C/T5283WfW6cRsvuoOgZuTwLlrDFQx0NwoZ9BxR0c
	IaZ5cQo2HM7t89tFtRAKsPvAeVM6wAhXgE2WdKzLbzO/zQWzEBO+be4LfdEcK/rB
	bf9HKA1TTs/w3rnPSiw4WmMeMk+gyEymnJknTp0W18eCpt/7oxdXthIT90W5bS0L
	JYthUfPqsQahLFlQyauUgBOvCx8SRSfBNxlhhulUKbdX4FebR5y8SzWauAmTOEOp
	boSul5zSMBB2CHpDjk3wrCDxWaoY1R/VzYR7j9w==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:9UeTTiQMZoYFcQ/4oEbBywXHDUb+jvZ5dogKEZ+JUb4=:xUI1MCCmiEvCtOmMQcp5D/IDJEzyoTa05snlyCZoK/U=;
X-ME-Sender: <xms:cPQya9bvP06fJ5XFpKIE9IqnuAKR0eRFLTZ_4y5CfLNcU5G-xwKHIw>
    <xme:cPQya8gz-prcR5sFbLJGoLM0wY504rgM2XHL9m-Tsy6DeRI--KZdRBj82gFxt1-36
    rNo9VcHYP3N_ebx0EQd8GjCdUU8CaGMdCLExsylcoe_Zc9IylKj5JtL>
X-ME-Received: <xmr:cPQya_fJBr1CK4cZIUNxq-EaxJEIU4cRNcqW-D-8wYWHLYvC_rUfw-qBIIpJCy5c>
X-ME-Proxy-Cause: dmFkZTFw7JwLUBK9Ffn0+DcEqnb3Yt5KdGOSugBDRirxHCqb1CgSetnzLSD4gARYTNxuWG
    EU62aotFU7ltG6fCJ2kAL+D0nszeGJnmznQNcqpSacH2TBwkH8ooZigBlWfhZckKovXzwp
    vF8e2nqi1DiC1Swmxbf1q+ISHgn6zcv23KU9jOa6mr4tL0I10fIeC7gpkUe7Nt0towRJrP
    c9c3WBYEFNNo/QbjzLxzivIZPMDrEWpMtxyR0vZRXzFwgKuhe9UCmk6UnsFR74TDFYqnvy
    bKYKzP8enX4CSm1U11CiwvcNbnbkSiMox5C3TQG2uloHAMsqORSdnL6D6GHrhfvKj1bvrO
    FNJ1/CreWoVYBqxZkSP0Mf1QY5ZIB9ES0HKs05UghkOJpwmqzzjFc7Ng7EL+8CNWvWkI9H
    4dZGz3iGL88MHY2x1H/fCHdij4FdIEHgY5oRiaREvc/9wFuQepnPpdTswmjwTkZYBg4Ui9
    1BecJm6E2K6FMMGyXHjK2Y+9UqcY/dIStZ5zFOTDkml7zY9S2Mmvtpa4FLW5mQeCCYP+UL
    1p1jL3XWpQvEexN0M0srGJjynB2BJBonFZPrL6ormqkLZwSqsNyIrZoa/Sc9MhO0gRHYQF
    QG/IFXPhjOTrteis776p3/P4IOmpgBmCdZFGLfZUn8oYxDK4DNowRpWAKHIA
X-ME-Proxy: <xmx:cPQya7lmdkntGr2Ch-2XuGR_1vv8kMSZiOvLL8EUQba5Oa_vqcu7Gw>
    <xmx:cPQya0wUMEWvQ_dAi8LLRZ-Em_nJBLyhHFx79JTqfxa8iBCT9o4_-A>
    <xmx:cPQya-yLMqvzGWbid_Vot-fi8Eg00GI9qp5JysFKGCMPHJuBnCLGCw>
    <xmx:cPQya0WmtYzrPaVZ602D4uwk6fN2bZOhxHsSFcvCpcZfun1d-WhTSw>
    <xmx:cfQyay5eR4m0H4aDQEHnssx7Z_8KNsMJ-u4kMwPOwOBPz2UPixRtQEF6>
Feedback-ID: ib53e4b78:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 28 Dec 2026 18:44:47 -0500 (EST)
From: Ian Bridges <icb@fastmail.org>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Stefan Metzmacher <metze@samba.org>,
	OpenSec Intelligence <security@opensec.in>,
	Namjae Jeon <linkinjeon@samba.org>,
	Paulo Alcantara <pc@manguebit.org>,
	Tom Talpey <tom@talpey.com>,
	Hyunchul Lee <hyc.lee@gmail.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-cifs@vger.kernel.org,
	samba-technical@lists.samba.org,
	stable@vger.kernel.org,
	Ian Bridges <icb@fastmail.org>
Subject: Re: [PATCH v2] smb: smbdirect: size send queues for RDMA I/O without MRs
Date: Mon, 28 Dec 2026 17:44:41 -0600
Message-ID: <20261228234441.4104168-1-icb@fastmail.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <CAKYAXd_iVKD4nrV=ky6=TAsE4YzL3quG8D3KjkwukO0Vxe=xaA@mail.gmail.com>
References: <20261227145653.4382-1-linkinjeon@kernel.org> <20261227215021.265381-1-icb@fastmail.org> <CAKYAXd_iVKD4nrV=ky6=TAsE4YzL3quG8D3KjkwukO0Vxe=xaA@mail.gmail.com>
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

On Mon, 28 Dec 2026 19:43:41 +0900, Namjae Jeon wrote:
> Agreed. Would you be willing to send a patch covering both paths?
> I'd appreciate it.

Yes, I will send a short patch series that covers both paths.

Ian
