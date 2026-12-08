Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.144
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796750041;
	b=n+Ulwk2Zyk5rA+2ZQhRL88J7BQV5U95tuAehO595T/Rqu7bg1quYJicroOXykvyDXYhQ
	 dH2ZnWlm5aN3B/3VyT8Rpc9Cc3jD6ftsdAYaoliMg/4FQ80PRw9XlpQTpdB4owCpTsIPI
	 BsAmBgvpRjwtfozGFimmf6NzxBtqHwGi7gVgWvuQL4+tWczE2doG7s7/XC73lU/IkMX2a
	 GVwrTEwOi94Ko6Tlf8VgwZzrp5MB1twIwB2p/no3oGQ91wn1+eGnJxf+LaRcmsA80Neb7
	 ATkq56HGYmjsk0Nh8WIOw4hsJaiO1soO4JlPIRCsAES9UWzCb+jf0VkPyO/RJiZKGgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796750041;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=GdfkVKx0xzVzDJG+ETW6noLmqJzO1ty4ZH0aG3kcHkc=;
	b=ksSuzuGJS/dYiwcn6BY8qPyx6WTEacO/wLu9GoZKm8bVXTKeWV36X0/7M0w/CpLd8UFP
	 hcP7VeMGARVQa9AhvWzleoG3Tb8JOPRyA+AVbDNFvbCz+PVANCJIxg/7i+0FmNdwLEBaJ
	 77sLdFGU5+G5+EDiXrUcJ9Mm3hxe2Kwqm3k/cEPnl7TdFqg6PvTHJl4TukAd5zJo8N2h9
	 u9+R0ao6Oi+DO8lYUPrgHJGR30Q/iQ79VceFMrXL1gUXfh/SnPYBk3m6fNZqCJAx/c46b
	 FSaB7AcSQYFUfiNUT8CLJxMJqsy6RVVQwOBwkyhHHOPGY4utNVdN+gqXvt7MtaEx4qQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fastmail.org;
	spf=pass smtp.mailfrom=fastmail.org;
	dkim=pass header.d=fastmail.org header.i=@fastmail.org header.a=rsa-sha256 header.s=fm1 header.b=VudfLsjR;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Rort7471;
	arc=none smtp.remote-ip=202.12.124.144
Received: from fout-b1-smtp.messagingengine.com (fout-b1-smtp.messagingengine.com [202.12.124.144])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D78E4606A33A
	for <linux-cifs@vger.kernel.org>; Tue,  8 Dec 2026 17:14:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D78E4606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fastmail.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fastmail.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fastmail.org header.i=@fastmail.org header.a=rsa-sha256 header.s=fm1 header.b=VudfLsjR;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Rort7471
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfout.stl.internal (Postfix) with ESMTP id 25E931D00288
	for <linux-cifs@vger.kernel.org>; Tue,  8 Dec 2026 12:14:00 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-04.internal (MEProxy); Tue, 08 Dec 2026 12:14:00 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fastmail.org; h=
	cc:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm1; t=1796750038; x=
	1796836438; bh=GdfkVKx0xzVzDJG+ETW6noLmqJzO1ty4ZH0aG3kcHkc=; b=V
	udfLsjR+FAMamWVDQ0dlD3Q3RoaZMl3mLYl/9dWDLUKZCudpPxVf1xLuvGj40IIQ
	CTB6D5nqQPuunrr+pGVJhr+dnaKZ+8T+1OaVhc1YY20hkKs1aGztxm1KoMl9dYVR
	hMkKgxamoR1Aspay9hm++cuWH2RwRv8sO8bPyb6fjMpB8GH8T6uURTrwq8o32zn7
	B+kxOT8dsmLP5uGEpWhYT0V/YplY6EzHkQpAHUkgEztVnVRVswVKgF4aaUUIs+4m
	RMNx1vhdcjoyZEdMEeLnGetEjNh1xfnosZQYBUVNkyHiW8BNoaHZMm0Wdiby4r6a
	p4J6blDR95jYSLA1Hla6w==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm1; t=1796750038; x=1796836438; bh=G
	dfkVKx0xzVzDJG+ETW6noLmqJzO1ty4ZH0aG3kcHkc=; b=Rort7471B3QTaB+hs
	Codb94/5ynd0KgU5cbwA/2tWT55+uUKEGez/xPkH4Uy2lr8Ev2Z/EyPezv8cJBmw
	NXt1rZ4WG/qhhGnILurmo+L6sodQ9JmqxxT1ohdGXKBR/GCZF2phK/s/exlpZVfB
	FbBUC9PfQOtZHesc0aJlbqaE+Ypm3bMw90gF3ZqCEiBk2VkrSurjUa4TXjMc3qjV
	bOrm1ijXXiYM3qm9fxXFYQ6/TQOhC1nJvJOWwqoALZI0yvo+TmZGAZqONi8c0d7d
	GpEkQfrB7v84xcSPYtg4oxpD24vCm356D8WDEt7ix3tpNrQPcKD8IEngRevVkcCX
	eHqZg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=fastmail.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796750038; d=fastmail.org;
	mf=PGljYkBmYXN0bWFpbC5vcmc+;
	rt=PGxpbnV4LWNpZnNAdmdlci5rZXJuZWwub3JnPg==;
	s=fm1:rsa-sha256:Re5/A4SzijIxKebzXvImzH28qTJUp5TcDPlBeezmifLKdvW
	29iMAupN/ZmUgfe1Mm14Ldbsgbf9DyYNquwSFiTcZRpCRtBdGZRfg0xZ5BrWQ6sd
	PBJYMFyDa1T22I+oPiD4/ZQE4xaG8XuPSFLHz0gQ0v75gtYlsJt9vWubc4xvh1tA
	EQP7Xm8taPi/UzcVXTCcNMNcy9UQ/6tyjH4uHhCySxGDcqbbAooMyyRuCA6gjBKj
	JDDVKtucwt/8JNw1XkrE9IwEdn0I5l6pQakcp7PCYop9UutpCvEEHqNWqF9lwhJo
	V5Un8JqEgTxY4PLdgiQzARXegWvXzzSnc3jkKRQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:VS1qPnTbYJSBC+RTBs8xIiOmu4TIpoL5hVLf7entqws=:4IawcwhXrm2fzeAon9Ymrvyf69DJDJqJITtY0CO+u+4=;
X-ME-Sender: <xms:1joYa9MRy0Q-pbVfhRuGjF5_6_o5pY6Qa5ZeWRpZnxPsXwtSVKpDgA>
    <xme:1joYazAqc1UMuJLiukLYQ1jmce17IN6BXBuGJhQyH7mF4dci6ZxuE76yj66R08FmT
    VIw4SDvHgHOrKjzf-1rrz5wWe-5mcvTJN6JzefzefYKNCx_0YmJ0B5y>
X-ME-Received: <xmr:1joYa27uTbrP7KwVePzO3JTJQtRzfgyLrYZise1vp_VZmBgADMGFiLH042VrV5cD>
X-ME-Proxy-Cause: dmFkZTEW+Mm6+EF4LTnLF0/9hZRmgMA1/S0/qEqJBLHgXuRKfK9YuP9ArbfDuPY5LZLmg2
    xIdtiUsi7vIebd6SWKG0H8YzvZtfKvAWDUoYDyFZki4e9RguGV55fCdQr6iM0YrW1AZ7Vt
    Zd7hk0CxAI9cy7jKeViJoqGFn6FQFG24I7XEksFtEkuvQujMTU2mNWTna1t8U/UobWY9kT
    XfsSpOyK7bkFvPEAV7QeujOTl52SSwPaVZZTGkmm+Q0SLaOcB0Kt+aLpyNcvT5SCpudygE
    qGGiL9blEkhlVbVgY3hzgWy6H6D+5TECwqvuQMZHu8eiQQo8nuPw4nXk65th101lMh/roV
    Ox6JvF20AKx8Kp553sY+WxxXhJvMgHh4bLYdS36QWZ/5b/KMT1aepBnRG+1JluW+9WYNE2
    mse49MM4lnnRsY+lvwDHqduhybwdZ8YyUmpDs0yNh7TL1+EmuKqpUViWdYAWtPp357mD8F
    QOGu9T1EBXHBCkktT7QZlFgdLrj5ROkvzqLd2P41hEoIPRymzncn3KCqarb7zuZesp1mNj
    zojgml3nkbnx1IsSm70sl1UjYAeB8MJs0B677IxKKXqRfMyzucXf+rmcAcj0l7iu7Qx1yN
    i+d7ZsdKqhx5Q+5NDb464hFFna9kV0g6Exp75+RwKA9viTPXUL3bGekcV0xw
X-ME-Proxy: <xmx:1joYa17Qz2FQBcVyOJeldVOYev0wgR9TMzsSu_mai35QVWHx1v_WGg>
    <xmx:1joYawSVGInKAU29RaRmdWnw2jYJzUBQfGtQ8N9qTVhZVi7nThXokw>
    <xmx:1joYa18bew9fv8WLEHdmgNp0YKW5_s4Xj3nv3KRkvaa6gNIgPUt-NQ>
    <xmx:1joYa5bDEFk0srg1P3x_ILGlUICzfKDoim27Wim8b1lSO6xQAg15ig>
    <xmx:1joYa_HoRUXB1SqpZGAzQojx8a089mV7YlhTjnpKErzziTf-SM1YTCj1>
Feedback-ID: ib53e4b78:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 8 Dec 2026 12:13:57 -0500 (EST)
From: Ian Bridges <icb@fastmail.org>
To: dennylin0707@gmail.com
Cc: linkinjeon@kernel.org,
	senozhatsky@chromium.org,
	tom@talpey.com,
	chenxiaosong@chenxiaosong.com,
	hyc.lee@gmail.com,
	lsahlber@redhat.com,
	icb@fastmail.org,
	linux-cifs@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v5] ksmbd: refuse to open an append-only file for writing without O_APPEND
Date: Tue,  8 Dec 2026 11:13:49 -0600
Message-ID: <20261208171349.86769-1-icb@fastmail.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261207224833.16631-1-dennylin0707@gmail.com>
References: <20261207224833.16631-1-dennylin0707@gmail.com>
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

> +		if (dropped && daccess & FILE_EXECUTE_LE &&
> +		    !(daccess & FILE_READ_DESIRED_ACCESS_LE)) {
> +			if (asked & FILE_EXECUTE_LE) {
> +				rc = -EACCES;
> +				goto err_out;
> +			}
> +			daccess &= ~FILE_EXECUTE_LE;
> +		}

Sorry, my reply to v4 did not give enough detail. Here is the full
picture.

Take an append-only file with a stored DACL that gives the user
FILE_WRITE_DATA, FILE_APPEND_DATA, FILE_EXECUTE, and
FILE_READ_ATTRIBUTES. The DACL grants FILE_EXECUTE, so I expect an open
for MAXIMUM_ALLOWED | FILE_EXECUTE to be granted FILE_EXECUTE.

v4 granted that open without FILE_EXECUTE, and v5 refuses it. In both
versions, the client does not get a right that the DACL grants, so I do
not think v5 fixes this completely. With v5, an open for FILE_EXECUTE
is granted on that file, but an open for MAXIMUM_ALLOWED | FILE_EXECUTE
is refused.

As an alternative, the patch could leave out the block quoted above,
so that only the write rights are dropped:

	daccess &= ~dropped;
	if (!daccess) {
		rc = -EACCES;
		goto err_out;
	}

Leaving the block out makes no difference for a file without a stored
DACL. Since commit 3672042c5351, the maximal access from the permission
bits has FILE_EXECUTE only together with FILE_READ_DATA, so the block
never acts there.

For the file above, an open for MAXIMUM_ALLOWED, with or without
FILE_EXECUTE, is then granted FILE_EXECUTE and FILE_READ_ATTRIBUTES. It
can read the data, and it cannot write. An open for FILE_EXECUTE |
FILE_READ_ATTRIBUTES gets the same result today, with and without the
patch.

Thanks,
Ian
