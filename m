Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797580957;
	b=Zd7keg/XDJr5an2Hv01CFTPWRjp0YpwYGhTzu6PSYo9AgdvaDKzpsvIUNN8mx/hsGxkY
	 6z5FkmyWM+G68++pnOqYPr/GYXRv8fa/FxYhtD4SdEGTFWVIyk2CaXPIJ92qHeKAd6J4C
	 ZSfAR3vQwgxhGHqxzvqP627PBCzLzZH6cLEJGOaX12ZevqF6QfKrdS61Q0yzUsoMsnBCw
	 cre5boKQYeH2Cyaxi+fBMjZe0oW4QFAsyPfua9Rm0SsoJps2r/ORTSZ24008IAtBhA1cj
	 m6bHqyg5VfS2zLxG62lOsYavGBQ4jstHTj2J1o/CQAuJmkD8mFHq9ZBJJgOd2TsHkrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797580957;
	h=DMARC-Filter:DKIM-Signature:X-Pm-Submission-Id:From:Date:Message-ID:
	 In-Reply-To:References:To:Cc:Subject:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=kjFs+B8Cv/GMhXbcd5B2BFoHP3WxrFaJp5Y7qsD/CF8=;
	b=0fGKUWv8osfPeSh6jvcCz8wEa7LxbMnIpwEDyUCKlN5Ge3cihPQ7hX+efn0sMAxdqu5r
	 FWnOADQP6jXWj45bZNqjEze1uzGtHbZmGV7ruRbIavBIN+CozfVk+JZNoaY9KL87gohP0
	 FSOVhW/306xWh2S6MD/Y/zvXYc8MgvM7NdHSM6PUo1qQTfuSolGR3Dw4EuJuj+rc8unrW
	 oS72N4Dmj4VeFxFGJy/m3oLE67Ym7z15xAjI7GE/Wjs8qnNQnUoPdAxPqxBd/1gGOUoif
	 0wDXY5ub1gK7Zkfk04AZyX+ffYmHl+k43roy05NjHMtOcsBaCRfdIp+DHANE93Zllbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=aclaesson.com;
	spf=pass smtp.mailfrom=aclaesson.com;
	dkim=pass header.d=aclaesson.com header.i=@aclaesson.com header.a=rsa-sha256 header.s=protonmail2 header.b=ONgRF+Hs;
	arc=none smtp.remote-ip=185.70.43.171
Received: from mail-43171.protonmail.ch (mail-43171.protonmail.ch [185.70.43.171])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCE45606A32D;
	Fri, 18 Dec 2026 08:02:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DCE45606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=aclaesson.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=aclaesson.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=aclaesson.com header.i=@aclaesson.com header.a=rsa-sha256 header.s=protonmail2 header.b=ONgRF+Hs
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=aclaesson.com;
	s=protonmail2; t=1797580953; x=1797840153;
	bh=kjFs+B8Cv/GMhXbcd5B2BFoHP3WxrFaJp5Y7qsD/CF8=;
	h=From:Date:Message-ID:In-Reply-To:References:To:Cc:Subject:From:To:
	 Cc:Date:Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=ONgRF+HsNWecT9oVB2qhbUkrhM1pC75J6IxeXaQk8KvGy3tSGsD5rraNR6oDlhdr0
	 XASUTzbEumfHQimiM71CNItFjCMORUmRBYFBoPjSya8Wl3GnICY2noyXHiIgAyWm8I
	 PHOgzPWmhQefK5we3kiY6BS8jw60YLqafeuRXo/kDExHQMx0ScvjoC26iayrvyDexd
	 Zk8lDRhfYbvdE1rKVbcAjxz2QHmxG5y6gpjGhUGJpSsPU/svJsr3rqOpALyN1JJTp0
	 B5kEhGu3uGG16yl73bYna+bYiJg6ZECylxOrHAEDJWiT62gaez0Hcrly5D7YTK+iRh
	 DDxQrwW8BansQ==
X-Pm-Submission-Id: 4jrKrP3mVSz1DDLh
From: Andreas Claesson <andreas@aclaesson.com>
Date: Fri, 18 Dec 2026 08:02:28 +0000
Message-ID: <179758094824.530085.17765057395424667545@aclaesson.com>
In-Reply-To: <20261211-ksmbd-conn-state-rsp-v6-1-1d233072e8d1@aclaesson.com>
References: <20261211-ksmbd-conn-state-rsp-v6-1-1d233072e8d1@aclaesson.com>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: linux-cifs@vger.kernel.org, Tom Talpey <tom@talpey.com>,
 linux-kernel@vger.kernel.org, Ian Bridges <icb@fastmail.org>,
 Sergey Senozhatsky <senozhatsky@chromium.org>,
 ChenXiaoSong <chenxiaosong@chenxiaosong.com>
Subject: Re: [PATCH v6] ksmbd: build a response when the connection state
 stops a request
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Namjae,

A gentle ping on this one.

The Sashiko review of v6 is right: the no-response condition checks
only sess->sign, so a session that requires signing but negotiated
encryption gets an unsigned reply. I have a v7 that uses
smb2_sess_needs_protection() there instead and passes the same tests.
I can send it now, or wait if you are already looking at v6. Whatever
suits you better.

Thanks,
Andreas
