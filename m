Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.147
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795968502;
	b=BS48j71KqVsW6LI4XnEOT7eFZ4Hse/bLrZJuiJ/lRqd0357y/UbtfEP2ftynDOPngCCD
	 mxOqOqYt2Zncl3ehWF+7WKJQ4sd49O8iXkOFF/aVAtjJJWqd5BnhJrAI9WcBUXdda6yly
	 ORcOSDU/MJCfGnxz8/Ze8sj1ck3zruV35DBkgFxiWxDsKB2pP0RKFEgbK/uiwKKLNMvzx
	 99WLVeH+73CgZP99JAtEPlDSRl/BjyvKlN02A0NQvgW/QV95bJyi7zyW5Koqa3U5OfGdC
	 LSroeYzqe3srvFYQ7zHwM12ujgeHJP5/k4m7t/zjsWwT9yjvInn6B+1JjIBHuryQByA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795968502;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=IwBfE7zzQDcl0k50Bm3s/Nc0vD1Wa7iQ9aDy6w3rUoM=;
	b=rdd6nOZA9kzWeTXNnt84Cb/FaYhrwfZW+YPcE/445YyWbuwm7ByEOVHwBoriKd1u2x2T
	 Bjc6kILpchLTqVdFvL5qNlF3n0BZgIdsLjKjQSnm2ArzUcwm72CtmZhcDhozsPOb3v8XX
	 RZTeXQEG6i0ax9SBV3DQY5jNmemnSLk3OuucxUFATaNPr64x84QclYcGiNjyLcumhzA6X
	 XCh1sXYfigtmw+ugj1z5r2uMCRNKKOLEAbS93PTCJhFVNyauhUVkYwVOHaBq9nIkTShxv
	 +vLqGJe7ySMlMssqgUhidhqh8tB2aiUoyhNW22V6OTEnSm1+dIt5KOP2TxcAPy1wksQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fastmail.org;
	spf=pass smtp.mailfrom=fastmail.org;
	dkim=pass header.d=fastmail.org header.i=@fastmail.org header.a=rsa-sha256 header.s=fm3 header.b=e3Kau8YP;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=FIpeUmSk;
	arc=none smtp.remote-ip=103.168.172.147
Received: from fout-a4-smtp.messagingengine.com (fout-a4-smtp.messagingengine.com [103.168.172.147])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E2F5606A33A
	for <linux-cifs@vger.kernel.org>; Sun, 29 Nov 2026 16:08:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E2F5606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fastmail.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fastmail.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fastmail.org header.i=@fastmail.org header.a=rsa-sha256 header.s=fm3 header.b=e3Kau8YP;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=FIpeUmSk
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfout.phl.internal (Postfix) with ESMTP id 5A3B4EC0A26
	for <linux-cifs@vger.kernel.org>; Sun, 29 Nov 2026 11:08:20 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-01.internal (MEProxy); Sun, 29 Nov 2026 11:08:20 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fastmail.org; h=
	cc:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm3; t=1795968500; x=
	1796054900; bh=IwBfE7zzQDcl0k50Bm3s/Nc0vD1Wa7iQ9aDy6w3rUoM=; b=e
	3Kau8YPcw0Duzrv3Q49TUCujWrtkfXGpAoMH4IVkqCO0O/UC9W5ItN86nwxUrU4L
	DZaYE9gvRahBoNxUe1yx7jWEXmOpdy5DQSUo+jZ0tGjzshp0uV33BIoKMqiXP3Ry
	wS3kqi0HKlCT9kLmGgQ2xd4zEpEaCr8s7tKhYwK7Zazjl0gsiXWziLduReL5ouaf
	1EoiHUEXyWSozIEYZeoI8WuFHBh3/VXy2zV7Fe5azbDfoHEv0Z5KyBB0HtzS0WQu
	IhzyWbmzt9VbOx4ni/CH5h/NQ3bBU5Cq6MFZomT7aXYdAzciP2l9oABj2bwYZQK6
	KnoW5pofQtXN9l2B9lKXw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm3; t=1795968500; x=1796054900; bh=I
	wBfE7zzQDcl0k50Bm3s/Nc0vD1Wa7iQ9aDy6w3rUoM=; b=FIpeUmSkZvBrCir0Y
	R9VkSoAMe29/h6vsOVEYG5rNCq+UlCysKU27JQiOeky86e7KL0aPnQHISDqfQAaB
	5d2tH2Q6DxD5lOjqWTXQDuxM+tAzfdJ/6EzlyU21FNX8bnX2tZBK8YeRXvza+xkB
	yS/oo4u+vzQy9r74cnCZ220/jcVAGbT8186Sdbt56UQrlabOLicgf6B7GM18eHpz
	TeCqZLbUL8KWdG5XB2gBMnzeLB5ixnPXNtULuv7E+eX//kRNDVMFpCwfjSdBXEYT
	p2EaXavOTynq9PUiWEMCGvqq4OZN9SbLeVfKB2/Rqa4kgilWMFvYYRnvBhNvbwd6
	0LU2g==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=fastmail.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1795968500; d=fastmail.org;
	mf=PGljYkBmYXN0bWFpbC5vcmc+;
	rt=PGxpbnV4LWNpZnNAdmdlci5rZXJuZWwub3JnPg==;
	s=fm3:rsa-sha256:BlhLO+GCm782rISgB6xu7EJI0BAcNnTqQeg8jwupC5Yrvzj
	vfaFwQDkuTLZ7wojX6ycNj0A5QoSFP39FLDMgdP8tqDZ1969fFf7YQoE3O2wLOjq
	97qCzNB4YguOkdd2EQCsL41VpQK8+Hq57wIncG9L5RfemE/Um9kOMaFg+zBqHE9C
	RK3LKDmDAOPd2ZSH2d+EtppnyMymThD6P6kIRQPrB6YdkAKKQgK7iBd4lwAdk9vP
	IA/AwlIPLDlTxLMQMKfX/4ck06MBxFkHgKQpLHtcjMJctMFO4tfhvQzufvQeARqt
	tdXZI6NeWsfcFexNs8RPb4TYmD1sdBgqd4HVrWw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:ZXHskJcAgOqaWp1g2jOF4nN9c9L4hg4btfyP0lpb5pI=:IwBfE7zzQDcl0k50Bm3s/Nc0vD1Wa7iQ9aDy6w3rUoM=;
X-ME-Sender: <xms:800Max-AYsiTOQhbbd8DY5xY_I65665FgME9BK9Uro-zaRq11dL7wA>
    <xme:800Ma6ocLd0RAYLQBFI1vWSdIaOuAmDo36_TdzJdOSJY-3EicQLpxNHxTRcSSJMU3
    ZaYaeOuPbr54yxkCUz7g7j2_9kBFscBsVghqLPZX5wNoJ7kyGR6KGnP>
X-ME-Received: <xmr:800MazQgLg780gMYwvr0MESJ0Mcdi9RvAuy3DltncTIYxBFyT6wCyco06xcen5iS>
X-ME-Proxy-Cause: dmFkZTEafOox6zLg1/zE85/aG/YuskAJOmMWP0X7sUJlUs0j/9/qkuYyd0l8Bmp0Hcg8pg
    xD8O4XVcnyVHCvVAYEW3uzHOORk8hFTlEBHw6Tg0FB8TdGXAYzvguhP2FpBFNpNb1mxPf8
    V/y4utv+qQRMVnMsWrQZbouJEyk2ZYRsIFJ/1ezml77QILWFI8TEs6QdleX4tzkX3WIxDK
    UdqLDn3YtLT3HhYNSCpdBhCzAaohrXu6MaorAgICtQk+3YfNUpndiBuBnw3uQavCPZOJa6
    7VzPQtdsoR41Tivtp3020p6vwcFbzsV86br57HIQU/Jx2lEQmDOKxqRu+J3JMntUDaeXPi
    XbmJvPzqtxBnBBIhdd5hEr6ykz+S9ZOCyff8iKWuLT4Ld+cUbRP+5wKzOWXMyrAJLHK4Oc
    VucHhiTw+pgEa3RjIx2/n9mt1ugFFbappKkcCYMIkfPlbSXAnOpeV/w9T1W0hYSFEMuJlO
    zPUpGwRniirvZ3xNEUSLupw/GZ6wCbcQwRgbcQFERITW4ldeUUclgYkMyAM975JU0YYtR4
    wzrclvbATsKhpBvB9n6W+lTXBcTOa0PahBieNfoiSS1T7Sw62ryG0WujhYPmPxYnqlY6q3
    iW5f2HGIzwYPznXgqxidlniGm9+gC0wMhL/pxwNm48DelPrFukKrV3jVgqNg
X-ME-Proxy: <xmx:800Ma1MkJFRJjY-ipthWYR32qNPX5m1Rjk8ORZqmbbMkvlwLeNF8gg>
    <xmx:800Ma5gFkYvLvK5Brz-O9bVk4isWyoUsjez_4wlUNQLt3tKVYJg8Uw>
    <xmx:800Ma6nYsSe1SmzF_xcgaOdwaHlrvHgfb0R_BWsKBbf-3ldQLPfzmA>
    <xmx:800Ma9hO02xiwQqMIGfek6FptgQMIxq_U2W3W1J2kFEgpBpvT7Ethw>
    <xmx:9E0Ma5ofgpJYmQfq_xojZdBkr2pHW7VfZlZ1ZPmYFMeyo2AOmgIXerPI>
Feedback-ID: ib53e4b78:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sun,
 29 Nov 2026 11:08:18 -0500 (EST)
From: Ian Bridges <icb@fastmail.org>
To: zhenwenliang@google.com
Cc: linkinjeon@kernel.org,
	senozhatsky@chromium.org,
	tom@talpey.com,
	chenxiaosong@chenxiaosong.com,
	mmakassikis@freebox.fr,
	linux-cifs@vger.kernel.org,
	stable@vger.kernel.org,
	Ian Bridges <icb@fastmail.org>
Subject: Re: [PATCH] ksmbd: add a barrier between atomic_dec() and waitqueue_active()
Date: Sun, 29 Nov 2026 10:08:13 -0600
Message-ID: <20261129160813.1936498-1-icb@fastmail.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261129024641.273645-1-zhenwenliang@google.com>
References: <20261129024641.273645-1-zhenwenliang@google.com>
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

I tested this patch on ksmbd-for-next 4543a3349127 on x86_64 with
KASAN. smbtorture gives the same results as without the patch, and
KASAN reported nothing. On x86 the barrier compiles to nothing, so the
test only shows that nothing else changes.

Reviewed-by: Ian Bridges <icb@fastmail.org>
Tested-by: Ian Bridges <icb@fastmail.org>
