Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.144
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797119238;
	b=pbJ7DKN9yv8UVYpmRNnOwjm6gp6N11uvb4SzyqYTg+xPdop0silCsdtpqMtNnNUyiStM
	 6ualJdN5ysWaIwfEKRmcEoHKZ+jTVptFxe0tMchCYh6W2qy94zcFzDCdqBMuBjDby1oIX
	 A8MHJE7QXPoCvBe5NhKjpBfxSQ9APZ45PBLAYIQDEvKucs6g6K+mVcxH3FcAfuuujrq6V
	 fYvvjJjbiOU/elFtwCoyudde0SirPE7N7MYMQb5gOi+Wp8z9R9p0KWmLXSj8CMLgiL0ef
	 S+yyTMzbAhT9IyfbcSwXRyIV9bUihrDQqZh+WmYl/IUIuPlzP0oH2l41ibj6xu3TeKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797119238;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=qKhjlk/Y5UE7yM58NjU6jwpio6CpwsrujQNoLbhKmAQ=;
	b=1N6XHBcFxRMq5xwviFiosp+CfZJylxwY+hBe7X88QkeESQMp1ii/R7R8fDRw1B+61wXB
	 70bIJiNYg/LZSQsa4yG3mXeenvM2RYOHoxpiDBVk9KyJm0ZCUynxagz7WBnW9Sob1bS9X
	 jOO2cwiExmsY6xu1SYY98HuO/4qvNmkNQWnEnAheGN8n/ZkiN16rnuMnJqrUubL+SCc1F
	 md40UlkdK/FnQsNwn91Xyu82cxiiH6DMYNSCW0BlkGGQT85tXDkF0inptGVx44FUX3Yo8
	 1tqwqBeP14TwU5Mtau8zxrRlqEn4AxySLlRAXCJ/qqBhSBmpf7ybIu/H/NracoqWybg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fastmail.org;
	spf=pass smtp.mailfrom=fastmail.org;
	dkim=pass header.d=fastmail.org header.i=@fastmail.org header.a=rsa-sha256 header.s=fm1 header.b=e4OleM7T;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=USacZ4EK;
	arc=none smtp.remote-ip=202.12.124.144
Received: from fout-b1-smtp.messagingengine.com (fout-b1-smtp.messagingengine.com [202.12.124.144])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D80A5606A334
	for <linux-cifs@vger.kernel.org>; Sat, 12 Dec 2026 23:47:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D80A5606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fastmail.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fastmail.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fastmail.org header.i=@fastmail.org header.a=rsa-sha256 header.s=fm1 header.b=e4OleM7T;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=USacZ4EK
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfout.stl.internal (Postfix) with ESMTP id 0C9D71D00194
	for <linux-cifs@vger.kernel.org>; Sat, 12 Dec 2026 18:47:17 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-01.internal (MEProxy); Sat, 12 Dec 2026 18:47:17 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fastmail.org; h=
	cc:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm1; t=1797119236; x=
	1797205636; bh=qKhjlk/Y5UE7yM58NjU6jwpio6CpwsrujQNoLbhKmAQ=; b=e
	4OleM7TAJKEPqJR2gI5UjJeVMot0+W5iCRXBl4yhT/YuMnYvRu0Qz6BlnxavrkoF
	/nocQr111Zf5gyyk38tN0kfgs1eW63jSg0f50wx2/kZBWULGeHala9M3DUxKEOWN
	xQwtIWz1KVqLBtnRAWpKkQZP8EzRXohfJ0PxaG+lNKx+UDwgPorGiHYnZJi5p2pn
	CSBev8Hmt2AOmSzH3vFMKncomOvBpiVlZelEnsIdfJx4cyXStkSvhTKerK4nmx4/
	p+T32A+MS6ugtrh0yR5N0M4rVS1wLfPqaaU8cipr9vlj7HBATd4q+Inv4LGBYZzH
	1fG5IpsuEx9hpC4occT1Q==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm1; t=1797119236; x=1797205636; bh=q
	Khjlk/Y5UE7yM58NjU6jwpio6CpwsrujQNoLbhKmAQ=; b=USacZ4EKwv3wlFXhc
	N5EnE8cyVPS/YZoSFHvPhWgVqHIbsQWmXHwifC5af5Ta7ofSdeG7KPBDzKMFd0gX
	Gy2YQtIeDxmqVDazpg18iGwGgYucRHKwOAnezXAq95sY0jQTLy04+Er1bnNDM1f7
	tBc1rTrv+cFgMjHnLbUDEOiWNE/NpUc2vDtD9o7hS5T1ABq1wxX1I+2lsryaygs7
	v21t5gvZ6wLYL4gaS3BMDo4WxOiYoMWvhuH23PlOWPdhcMNv67wGDT/IRci9zD/g
	5BmAVTrkJjoatsg/gs8xRwEgKsx98gd4ytcf2IXWvhn6FPKfCl2cjqZ9J+YtKDBB
	VUS6A==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=fastmail.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797119236; d=fastmail.org;
	mf=PGljYkBmYXN0bWFpbC5vcmc+;
	rt=PGxpbnV4LWNpZnNAdmdlci5rZXJuZWwub3JnPg==;
	s=fm1:rsa-sha256:ijwGfaNTR4qZHFY/EXZYZoObVPQ2VpnOFBsZQlyhuxNVOVq
	Cwon/UrEMOOGuSdVfHH49U+ZbV8T2FYddlXjuKDrxiNIw18RO1WESGQtjtxPzQRR
	X4Hg007rffjtFf75v7rPojfvGYqxU24WdPrpmdwD5IWkmQz2aeAXZ7eeh3xaOyOf
	p5g4gQQY6fwv8voZRB5UD4Cj2Lka7dCoRoTPSPjvPHImswLr4dVHB14o1cEd/pYZ
	m+2zmPySdwk3kTwNLaSJmQMH2eRnC5eHB5aclwxmi2tOH0Rh/jZsSwd8HyxVsGbO
	HULKidIXmPtFoaDzVQ6YThMieM/MTCdwfyoOclw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:hzfDs7HuVb58V/Dj7zZJS+8EmbNcihkL3QMugbIvh28=:qKhjlk/Y5UE7yM58NjU6jwpio6CpwsrujQNoLbhKmAQ=;
X-ME-Sender: <xms:A90da36pC3p-gOUJvTXN0hlONYekZ_iX8naZCqkVruFTIv0TAS5Zzw>
    <xme:A90da_JiNPSx1-GnqeyK4OrQdmENCQLg73NDybcvxbNhCV_6q0sL0TPVzyvI9KGSF
    7Vjo-PcOPztj6MHsdiq5pzt7VpeGf70nMDVOecQMyUIUizWK9vKeSZ2>
X-ME-Received: <xmr:A90dawtpjwkuNrgFvOQvNrZ95sP3Xl_jgnpIMube3FZSwre0pD6ZbXmcEcbkUGLZ>
X-ME-Proxy-Cause: dmFkZTEAqw/92LHvTlEQtBeJYpN+PUuXXgFxRWURBPyYVddePyJzGysg7uEPPloEV47usA
    D3qdM3qA+U5DsBO7nQT+b3ji95oa8CHbvkjVRvhSQbMbAUOqI05FKeaSsiwSneCXy1qgUk
    UgdzHqpScY1ckt2FJm7QfZ3cCGZPhqCNIgcuJzPBN9eQ4BxoaDpF8UGLjBKkzuFslx2BA3
    wJXFKXdCn2rpgyENDRQ2dAHqKZBx29eWJCF4o5K3YDIUC2+YAeCvNIbYrmUp2FfL0QyvMs
    Gy1bbDr2os0vrK+YIi1vd1M5Xjao+8BGPA6S7afsH/4wgnMvg8aJi+/YbwSObRNubuFehF
    +uyURZknZeMSmU59FTVOPw/r66xze4LE+70MRK4ZPVWAnqFmjYp+j7LczktBG2iemHYczy
    oOqQZnLNkdP+fEtjl7HZcA+FhSLzP8lzWf6347Qdkmut4c9K04yWCX459UiC5pHLaKn5Lt
    3QwMbg0QJW5mxVA17mZY+64yqQvkbpxyCcfdOAPI1s5mqDyANRU1Vv81hD493nAR7S/8yN
    QqVSUPKWlz+0ESmqyBvEAm8w3rEn6gZGuDsCLRySQyrmNZzSkBogySw4qwXMhedG2sY7Ze
    IRH4RWl4tmrWHUYHsjfTppggTfERtL6K2h9WTwxX718CDktoB+uHi1Q9yhIA
X-ME-Proxy: <xmx:A90da-IJQ9mDLLOB60jdj3swyWtY8nJCyOY22nCV3ooeahO9Zgutsg>
    <xmx:A90da58VeRyWB3moaELk8Fi-CiC-AZxOz5u79_itLC8-k7j9BlVwTA>
    <xmx:A90da3xu3AvlEo8fIcPvR9GZ84NX3p7azvIDyc6B9_rhBPrE0sWQOA>
    <xmx:A90da27OSO6ikHwLrDKTR6Qf2Mz_Q5nzgCtzOXCwsZZofmFhkErfWA>
    <xmx:BN0da9z4kr4FNPx5YITSzuruE379I6ZGkqV_in0zJujxSeoPH6KMKcPp>
Feedback-ID: ib53e4b78:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sat,
 12 Dec 2026 18:47:14 -0500 (EST)
From: Ian Bridges <icb@fastmail.org>
To: taigo nakajima <noppe18@gmail.com>
Cc: Namjae Jeon <linkinjeon@kernel.org>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>,
	linux-cifs@vger.kernel.org,
	Ian Bridges <icb@fastmail.org>
Subject: Re: [RFC] ksmbd: validate negotiate info on SMB 2.1 connections too
Date: Sat, 12 Dec 2026 17:47:07 -0600
Message-ID: <20261212234707.7473-1-icb@fastmail.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <CA+wkgVBwKfDNz1fC=wsX12f5aXqwsLO0h0OUuGEzFHhZeEwMmg@mail.gmail.com>
References: <CA+wkgVBwKfDNz1fC=wsX12f5aXqwsLO0h0OUuGEzFHhZeEwMmg@mail.gmail.com>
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

On Sat, Dec 12, 2026 at 01:29:07AM +0900, taigo nakajima wrote:
> I do not have a reproducer and have
> not tested a patch.

I checked the current behaviour on ksmbd-for-next (cd6a6303c644) with
a signed FSCTL_VALIDATE_NEGOTIATE_INFO request. The results below
match your description, and every response is signed.

On a connection that negotiated SMB 2.1, a request that lists 2.1,
3.0, 3.0.2, and 3.1.1 gets STATUS_NOT_SUPPORTED. On a connection that
negotiated 3.0 from a client that offered only 2.1 and 3.0, the same
list gets STATUS_INVALID_PARAMETER. A wrong Guid, SecurityMode, or
Capabilities gets STATUS_INVALID_PARAMETER as well. On a 3.1.1
connection the request succeeds. In every case a signed ECHO on the
same connection still succeeds afterwards.

Your proposal (b) makes a mismatch end the connection. MS-SMB2
3.3.5.15.12 asks for the same when MaxOutputResponse is too small to
hold the response. ksmbd answers that with STATUS_INVALID_PARAMETER
and keeps the connection. It could be handled in the same change.
