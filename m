Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796979842;
	b=t7fHC0uR/PspOqEw3OlZ+OXMbd0IRX+vECrqxklgVALtdpJM8zcGJNmJtsyw+r4OpM5l
	 OML3HFRQaH20gBuc4yIgNlDNlrU3zMRujGzrFTQYc9aOUvoAx3Dk+XMi6pqnsFikq9URd
	 2N9XZCZuA5a0OTu6138YuG530g5+VvNsOyv02d8OS8lb++YBy8J4sbIMXqS3aTJCMa06P
	 RBLhZQCcSmrAJPowtjC+R0bS8AN18tHGvvLNOS3jcL5hVZKcpcEKdZIb60HLhsttpyWwi
	 +ojBmvkTiMtpctR20WHaPiqwoqEbPvhke4u+xRDHj+T0s9Ox+/aa/SCaE3UN5SkkO1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796979842;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=k19pRiai9wSHmTitITd+oPYHzHQCfrk7EcX6ZJ6Ldtw=;
	b=WEyfxdzM+2UeHRGiNYPpWPa5lb9d2iedI3fUQ7Eh1Uoyz7C9iyeKCAr6CIrGUi/qEEiB
	 r7ei8ypJAKvCIQqa+Wf0R1N210g9UMUqADRlF9oyebrxblI1Jd3o/skev1ZX15V/gtWJ7
	 jmJaL4MI2mIsPkGSgSS2Jkdmbq98qgfSR7etnp5250JRkIDEtdhGWC/wzfOgii3+zaxkZ
	 eiXnoXmf6C8b0asGYgNRO+OzE/xHVUHZoOaR6tB1SyqfsnM0G0Kg+fB2/Xlg+b7FiOozS
	 pstWguJio+Z6yqVeEonWe0VzR0bJcil+MaoOExdsUwxYLj0cxFv0sMvKyROYPHsoFtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rootsys.at;
	spf=pass smtp.mailfrom=rootsys.at;
	dkim=pass header.d=rootsys.at header.i=@rootsys.at header.a=rsa-sha256 header.s=google header.b=mxj6Hp+r;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FC75606A689
	for <linux-cifs@vger.kernel.org>; Fri, 11 Dec 2026 09:04:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9FC75606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=rootsys.at
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rootsys.at
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rootsys.at header.i=@rootsys.at header.a=rsa-sha256 header.s=google header.b=mxj6Hp+r
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso3894355e9.1
        for <linux-cifs@vger.kernel.org>; Fri, 11 Dec 2026 01:04:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=rootsys.at; s=google; t=1796979840; x=1797584640; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=k19pRiai9wSHmTitITd+oPYHzHQCfrk7EcX6ZJ6Ldtw=;
        b=mxj6Hp+r9rsHnmctEz+G5250JmRchnSO4HCpDhpO3T4qouNyt505VicWYGi27hvmlo
         5OfdY1X9zejQw7vuczzirO8SIt8wASh3yxJXs9JoOvvKwchDGZYcl9eA72aFv1mvDA8o
         0USbEqScfAe7O9KP0ALhLHrqR6fZ3rbyNEr8Ve7QrmwuK054Oz8p39s5blji/sV9NzHA
         3hQrShNWH3A2otkEo4VTcWQ4lviFVjeHkauRbNBFKISI8V7nQ9pXG3112MCqw0sGuU7u
         XbnP8Pah9GmGpZMAddtvn/ChC5Rn5GEcP4prBrlYO2WXdikP0MogkJApt7sDoY4ZJFBG
         fgiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796979840; x=1797584640;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=k19pRiai9wSHmTitITd+oPYHzHQCfrk7EcX6ZJ6Ldtw=;
        b=lpevGZ70NuIZN6bS5fhqSI033ACYFgXBbOU8dVnIdw7nmiajyNnDYGGfCLdtcopJwV
         /EUwfV6j3czVWrZoQd8V/TSxSnMtoID49fSrH8AgdUdTcMMaWhOtPBZMQ5M+OhXL8wR6
         lteq/L52ijNrJjToCtk75ppTTxotO2IToaVHtoj0OcLDk231mBjAtUICXN9B5wsOBxKm
         IwQiGTKkROWoyhFf94vN2RHgCniCLt6xEUqp1+O5UZ31c/zXKOslyP2mPzeSghxT4p6k
         gMCx/QDKw4q0ltTXQH1WvwnsJwBGaXPwmIG+8dtT8E6guiwTTn+TAQipWExMu56vdJIU
         iaUQ==
X-Forwarded-Encrypted: i=1; AL+hErHitzqsutamriMIbTPrVb3vsqXbaPC8ZOTvvbRX5rnyrd44jA1CTjOEZRDHsa+EXNAkhY1taWKRHXeP@vger.kernel.org
X-Gm-Message-State: APuU4Z8QjO35BQWddrS9D8TyXD/ojgiCBGKsebXxnSiIqFI+rvidl4x1
	RBZMWrUGUvnnv+GHYLVBGLaWJq8m+RqrOzJGgZtC8dbgbDRwJz7iMQzxnK8wVCAFJnyV7sU2pCF
	yt6cFWvNJ
X-Gm-Gg: AZFdTZcEbP0nNLU2Y7FyrbwqUrYvwkbW84r6H5VfPmSwyPnEovGjSNcpAGAYAkpDzmz
	5B7m7dx57TqfLexep/WzEQnJ/pBpwd5nJhz504zVFs5yAaw8rn13ddUPbTz5vKNlaTtSw6Ih3cq
	HhC5vo0PCibiKY+GBYFL3tsb6RZNZX6X1SeqLK7PewhGpweElWCV7BK5V3HIwxDUpFWWIjkjGuo
	p45zKK8SuID8eGtobRFDbC+8geBa8ASwc5r/5zjrPvS8L9SaWiNJnFGn/WwDX/O82RjrSDS3ShG
	UUyOKtUiqGxRJq5zemkXtGuzTXLAM9wuZwhT1AZQBM+QhEOZbBR8R+Fe8VnE87Q1CK3st5yJqoL
	nbOw02v3I5MrgwKuclq/H2fsTDIlRstEBwYrj2TeaTIfU7rnx8vU8sY4UgUtzcOphHryBRZeSQQ
	RJ7LlRby4DmQLXb8WFYgZp8/cGQzR1ZEltxe5YS7/1nrAb33+qmnl89gFv/0Cj5vQhs+xNUn7bN
	SM7nNi6r6ZO+SkX4y2wYInOIEzvHNGdoznc7n4b1hgzTD2zTKbwnOUM8azdDojNW3kW90jA1QlQ
	emeVphasPyvY3qzLmUBFPvQUv2ESlfKq9OrN1vfT2rBulgrR8FK+ZTI6CCxb7DMCdZqrEe6mSiS
	2el9wBoFfVHIyxw==
X-Received: by 2002:a05:600c:a086:b0:4b7:6aac:7406 with SMTP id 5b1f17b1804b1-4bc279abd5amr33356375e9.3.1796979840097;
        Fri, 11 Dec 2026 01:04:00 -0800 (PST)
Received: from rootsys.at (clnet-p094-053.ikbnet.co.at. [83.175.94.53])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a4a9815sm30476085e9.11.2026.12.11.01.03.59
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 11 Dec 2026 01:03:59 -0800 (PST)
From: RootSys GmbH Research <team@rootsys.at>
To: sashiko-bot@kernel.org
Cc: RootSys GmbH Research <research@rootsys.at>,
	Namjae Jeon <linkinjeon@kernel.org>,
	Michail Andreas Michalopoulos <mike.michalo@gmail.com>,
	linux-cifs@vger.kernel.org
Subject: Re: [PATCH v8 3/7] ksmbd: treat a request as encrypted only for the session that encrypted it
Date: Fri, 11 Dec 2026 10:03:57 +0100
Message-ID: <20261211090357.94291-1-team@rootsys.at>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <sashiko-outbox-262909@kernel.org>
References: <272125caa30a17a4e28bc9802bb33d377fdda908.1796976892.git.research@rootsys.at> <sashiko-outbox-262909@kernel.org>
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

From: RootSys GmbH Research <research@rootsys.at>

> Should smb2_send_interim_resp() also check !smb2_sess_encrypted_req(work,
> work->sess) instead of !work->encrypted when deciding whether to sign a
> final async response?

No. The final async response of an encrypted request is encrypted with
work->tr_sess in smb2_send_interim_work(), the key the client encrypted
the request with, and a client does not check the signature of a
response it decrypted. Signing it with work->sess as well would add
nothing.

> Should fill_transform_hdr() also set tr_hdr->SessionId from
> work->tr_sess->id instead of copying hdr->SessionId?

Yes. With "smb3 encryption = mandatory", a blocking LOCK related to a
CREATE in an encrypted compound gets its STATUS_PENDING response with
transform SessionId 0xffffffffffffffff, with v8 and without the series,
so no client can find the key for it. The next version sets the
transform SessionId from work->tr_sess, and the interim response then
names the session that encrypted the compound.
