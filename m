Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.144
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796411788;
	b=fOPXobBKG2TMtCaOcvxz/gCCca2VcSmfj/unw6EgF1//KtpcpwRVdjXyCbnwqi2fDcMF
	 xDvQPGHn7tCRKjiDDdqkGcvbDQS9F0uQ05dVZ6kzH34dlnAlXXVJNNhB3Nbvr5PP2Hrh6
	 3haxSoroY8oCSQS8gb0ljaFfs6pB5F6XJrcOwJdD+svAfYXtEIms3io9GwIk8Vu4+CiZg
	 oBh+y/RYVFBEfuvpGI8/BVrqc3vGcVoEqx9N4FXJfwYKl4xO68Wmk9xEaF8XoCI1JuiKi
	 NqmII9OTNIgAAzXFVZbMEqOJPIeuGOx2eFP2fVrpg5mxYlKV+EFNbrDvsxcrQDdoCdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796411788;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=Pu7s3CvoUjHUQcKhXzmpJt1spW/Cqn8ziy2eH+6PzDA=;
	b=q6T3MJyOKQI25ksA7vrb4+is7TGuTDhFW14PtYvKZtyBTlXTdQ640PUnaoINIJzTUt0P
	 isDDsfoWLqXq2EXdGE+UHtWASvjrGxj81WOmQFZATJgUa7kDAVO+EZVDLBjftK+VJB1Aq
	 ZylbqwVqtOSU9TwajvpLG6RKhFLMW5KyRY38+iOMzKxD/MexcUp9EyY3QeSR+F8F0yY5Q
	 hySLZHpgArthnEn08jqG5DjXM9ZLk6vnZY4I0E1q2zhHfei8YJTLnlMZVvYxQ822+D+t/
	 qEix0HApavk9nuFLNEROC0avQwIUCAqVlap/GFToSED3/A7eGU0cw0KpQsX0iUokbNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fastmail.org;
	spf=pass smtp.mailfrom=fastmail.org;
	dkim=pass header.d=fastmail.org header.i=@fastmail.org header.a=rsa-sha256 header.s=fm1 header.b=sS+ymWX+;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=dYsZX5Kr;
	arc=none smtp.remote-ip=103.168.172.144
Received: from fout-a1-smtp.messagingengine.com (fout-a1-smtp.messagingengine.com [103.168.172.144])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D697606A322
	for <linux-cifs@vger.kernel.org>; Fri,  4 Dec 2026 19:16:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D697606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fastmail.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fastmail.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fastmail.org header.i=@fastmail.org header.a=rsa-sha256 header.s=fm1 header.b=sS+ymWX+;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=dYsZX5Kr
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
	by mailfout.phl.internal (Postfix) with ESMTP id 679F2EC2C62
	for <linux-cifs@vger.kernel.org>; Fri,  4 Dec 2026 14:16:26 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-05.internal (MEProxy); Fri, 04 Dec 2026 14:16:26 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fastmail.org; h=
	cc:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm1; t=1796411786; x=
	1796498186; bh=Pu7s3CvoUjHUQcKhXzmpJt1spW/Cqn8ziy2eH+6PzDA=; b=s
	S+ymWX+BGM7Qz/zsnCUYNYfSGEIUOvpsl6O/Urr7d2ppnDaDDyB7FuErSaXiJkhm
	dU0SrnOUeKaCkGUejIjUMuQPhE+3WdzVWl3e6jOWDJP8MBYWQbGrHprclMKw3Zhm
	v/KB/xpAoyLSaPx27fn1wT6SrKIiBI+0NgPHr6Mz6J8SO4zpJr6zApVPrLWcNkaL
	oUEaulY2ijd69k2daSfQzQRn49WNyLTKAET+Nr3vFxYJL6uoGXIKCgphKwfNj6T9
	Lk8hghiZ8Sai6uI6iIAdnkYd3UysCCt/Uy2MDKHrzmbLewA8QxqMBR3ThavmrUKP
	PdwLArtNz0zpCJAc7PuDg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm1; t=1796411786; x=1796498186; bh=P
	u7s3CvoUjHUQcKhXzmpJt1spW/Cqn8ziy2eH+6PzDA=; b=dYsZX5KrRz/2TfE9u
	RoacTVHvWw2zCQ9uj344i6Lin13AP+bbb959D6IGF9oMLdhWSugiq1l66BGSk+NA
	1Ox7F62D5rOeLF5UAWPNLYGIEaubkzAWrdYkKxEmStvCqZKxWtCwNZtrcqEGd5MF
	LTfInKauHWZHfcewqg/AHh2Y2JAde/yC7ARxdmJ7u/ba9gXr3BaJ83MVqLhwgWyu
	9Cygjn7cBtZ0JwkVkLRc0uCDYWCY1XsNL5fJPPq6Gz3++rrfhFlmvG6c+819qu0s
	IvD4uCrz4cvjoGx/mSsJjoZjC3BM+bTNxdxpye+uo+cqDBvlayLhUAd3MdJMjdLx
	VyciA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=fastmail.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796411786; d=fastmail.org;
	mf=PGljYkBmYXN0bWFpbC5vcmc+;
	rt=PGxpbnV4LWNpZnNAdmdlci5rZXJuZWwub3JnPg==;
	s=fm1:rsa-sha256:Y7GG1rAqH///eL+X445cbyXnlZxPl1ELSaGVwBMvwmxwXTJ
	q0oHpQFzSbF99h/G/Dt4pAENWKIxUS1x69Nr2WYWgRRugIzIBFN09zzsN5g+3Xii
	zrrTSgv0WMrMMnFQKrvSwVbbjYTj5mXo0NSPLBLFM+FEXZFMez02C5ON+Pg22vQ0
	BMd79zzZu44Wcf9pf2ner9Cd3ZySt21szc5B+JJHHYip/NBpUKKCzDwjXUkBjf7t
	Mwc+qWEvECo9difQRHuwqVKwnTzTaT8DqByw+nJBG8NlkHfKpurdmEVKTod+UY72
	kffFLrPPM0OKMyZtWlLSa9SOE2PJ8K/s+hJz53w==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:2ljEuAzGZerzWs4aB/cwftlLZ5zfASRq9jIHG30v5Ks=:Pu7s3CvoUjHUQcKhXzmpJt1spW/Cqn8ziy2eH+6PzDA=;
X-ME-Sender: <xms:iRETa7k91z3V6vMbXweDjeuaU-J1HAjcJblaPUEenSX9FM4f_PA1rg>
    <xme:iRETa_QzRxw7DHjvPWmrDh8vFW0g9Q68I60veP3eqihegkjWAE7kseEvv9LrtpPzN
    qxtj1Os7L7GvvTWWrwNape795UR4Gs6zGhpluv12DAE9xlpa6RizMTf>
X-ME-Received: <xmr:iRETayVT9UioM15cvbxg5wOq8P58l182908o8Tj59DPw_J8Jj_q5BIEPOS2L0c-z>
X-ME-Proxy-Cause: dmFkZTGeyczMcu2haZvyDaoYicmhbRGkq7hmkvk/aZp2Jt8FbcEoKl31szi0tS/LNu3VHb
    rxHUF1nD7SE7Bmh5qYdn6aEHb8IncCDEW90DmjVLhjNBZulOf5k6jX0/z3YjzoUJarVXcb
    L3brIh8KY2l/IXuFAO47vI7VIHoqH4eXC+D6tPll+Fvwm8Hq9L/W3aSSAKgSuTq5HH1W/r
    frcbR9iIEldYmtLXvmxUDntwfBxmcP/fe2O1kD8FAqALPTWSXB7rdBzqcOLF+WChwrgTKJ
    d5rEeoe5DpYS8+pKJZ/CSy8Xkp3l5afHVdV/M+5DuM55IbAIeXbW+cKKlrlJD2VwAqNAIc
    SVbe+IqQkhuiKDcKBwYe7RAnIRTP7OGeZWdrLr/B8RJwX9nz5dv5loaSftC2jDZp5eSq7M
    95zZU5KyHF/5bgy2JxOddGG2mBQC8jfvs+VX2tsyzkIJHPP3l01ezk/0PlVPq0HzRztCno
    XjwEeDcHpJuOXA/AHcfal6tRxNG+uOIdWN1Nhh6aoGS36Ucw+AhrN/Wxzur/JB29N/R2hL
    pQNzUwJvWn4+El5KO/sG0gPfqUH/wbZfy14hu17AqF9sQyQYQ7u3FwAgjGTKC1vMCnJ9Hh
    NtlWNUhMylowejrkevUccPDIY5dnaWXjJqFkksdreRqELnD409wG8epwyhHQ
X-ME-Proxy: <xmx:iRETa7KLD61NBWr7Rt7I5ZOivgHgWA8nVn5n8Has7zHAIOqEKbD9aA>
    <xmx:iRETa62f3j4Bmll6o-p8BkH0S9Hm9TifVVETs-tS5BVYepfVnJoR2Q>
    <xmx:iRETawJsMDIItUcVi7QJhKtq_TgObiaDjf4fw6aDrygveGXBpRr_5Q>
    <xmx:iRETa9ignYmJBC6mpUDarT7OaAiLxG76dimYR3mtXjyjAfuVBJoOow>
    <xmx:ihETa7iKzOGDGIR2P_xYQZlyRiyb41caI5QwkS0pAPd1yBlm55c890SX>
Feedback-ID: ib53e4b78:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 4 Dec 2026 14:16:24 -0500 (EST)
From: Ian Bridges <icb@fastmail.org>
To: piyus@iiitd.ac.in
Cc: linkinjeon@kernel.org,
	linux-cifs@vger.kernel.org,
	senozhatsky@chromium.org,
	tom@talpey.com,
	chenxiaosong@chenxiaosong.com,
	linux-kernel@vger.kernel.org,
	kapil@presceralabs.ai,
	Ian Bridges <icb@fastmail.org>
Subject: Re: [PATCH] ksmbd: compare the passkey lengths in ksmbd_compare_user()
Date: Fri,  4 Dec 2026 13:16:17 -0600
Message-ID: <20261204191617.574966-1-icb@fastmail.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261204151451.3533017-1-piyus@iiitd.ac.in>
References: <ksmbd-compare-user-passkey.20261204@iiitd.ac.in> <20261204151451.3533017-1-piyus@iiitd.ac.in>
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

The size check makes the compare safe for every caller, including
ksmbd_krb5_authenticate(). destroy_previous_session() already checks
the passkey sizes the same way before its own memcmp(). A later
cleanup could have it call ksmbd_compare_user() instead.

Reviewed-by: Ian Bridges <icb@fastmail.org>
