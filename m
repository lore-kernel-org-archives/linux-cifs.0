Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796893530;
	b=G+sxLmLTaKJrVcWelzyrekY11Ka5GcLcItjsu80RKNV0uP/9gXvGjYapT1otsI2yz0t0
	 a7wErV086kcu4cGGHiT3ktikmKi+HrSYkzpW93SZ6yFX6FK2Am34T3dAKBjDBWcjK1nDg
	 kAkV8gviEUaJ2babpDHQPoQ/1bUB550IFPNboRkjOjrnwBajX2UWpzrwe3HqxvwWNSnxy
	 cdl+AfMqaUv9ffZbJH95ICX+S5JFJOvgwmdX7DNoxj/SGi02S8Bnt7a/dbc/24goiFJG0
	 4quHvXWlrykglsZfPiZE0K9ErUzk1wFRgqNMr3JnOwYTBivZ4gvQ7h5Sjo8XbRt3bvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796893530;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=8j1HJGdAxAP/cgkADP7jsr4MFMKbw+ukuxkjg3+aqFA=;
	b=SmoJIF6UT6iZyVnOn76JM5j+U5rGay6Qra5l/zAOPAWoyj5ola8m43hgy+w2I0+wH0CJ
	 6G56JwA44xOA4lpRxpT5TZ1FXgD+cGY5vrWNgxL6SBpIqme+6OUA9AppEfqD/NA0KV0Vk
	 S9V1lx7lgBikMB5kgDvhRsON6BbrIQ01g+VUBkS/u0nftPg0IEcNYDXnZcAunEL7k6wEU
	 NJmN+SzKECzIJphOrySuMnic3bDci2ruqrGuASF4CYWxtWXynVnc6e8XCDcW0b5iaVb0I
	 deUNd+UR7g9pItX/XpIA1RkplFq3Uul5xEAHkXWc6jswUpVQpg8ElKQAHECgJi6mcQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rootsys.at;
	spf=pass smtp.mailfrom=rootsys.at;
	dkim=pass header.d=rootsys.at header.i=@rootsys.at header.a=rsa-sha256 header.s=google header.b=uw+9rUp2;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13E0D606A325
	for <linux-cifs@vger.kernel.org>; Thu, 10 Dec 2026 09:05:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13E0D606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=rootsys.at
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rootsys.at
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rootsys.at header.i=@rootsys.at header.a=rsa-sha256 header.s=google header.b=uw+9rUp2
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-491971ac844so253112f8f.2
        for <linux-cifs@vger.kernel.org>; Thu, 10 Dec 2026 01:05:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=rootsys.at; s=google; t=1796893528; x=1797498328; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8j1HJGdAxAP/cgkADP7jsr4MFMKbw+ukuxkjg3+aqFA=;
        b=uw+9rUp2Tt01O8gRZkAxU38WqX7Tby1h3F7oOS5YE8czUfBQ+r4D3n4Z+yEDu8/CX7
         5hWCn9135Q9IWy+yWNcO66BNVq/S3YeP118d3cQWAESGspCj5nwP5569IgUqgE40ajKH
         1G+EfXckDtfgutSHFE6nMTXDLTRkXzRrAsjcq33V+lWq2pKjPh15YOnZu0VZOs+e9jcM
         B3lJmZhIrmT5J4xsPIEo//UkDYkbvu2Vxo96jzOAen1qUjfmLUa/WQaI3klukYWgr84B
         ORFH2nKa+x/mPbTt5RDW6P7Z7LtVtS05wHZNdu9ooaX0U8otsyELCMZ2stWNRPKtpjh+
         lThw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796893528; x=1797498328;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8j1HJGdAxAP/cgkADP7jsr4MFMKbw+ukuxkjg3+aqFA=;
        b=MJct7/+Yvgkjo52MssEI2w4GVV8U0QaoN27aW3tpr9aH9rYE5TBpM23a2EWCQIGp8k
         faLs/PMQ2IrBfWRMTHcpRN/Ef11jIdfLSDuyuvkSEsiDkMwZRpQDCF59kId84EAezz6v
         4xpsyGayptUFRYgLFC8+TpWlt2QDUuJj38IyLIJOJY2Pe8QBcXjjE/v6hbMGpmEFBxJP
         t1rSLD4ian3mcbXaz3YTGIaO8RNq2V+6MHAw7Vzt7b0eo2/myZirhNg9shr21oJbore0
         qK/iBuaGICkGP0z2D2f505y/fqDcBOQKMzroa8hWJi/dpaWaB4PT8JhhWwMLtV9LKtek
         TYuw==
X-Forwarded-Encrypted: i=1; AL+hErF+VBK63Z8vQ5lH5zT21XUcpw8S7az0fYFgqv6LX8CEi4fOIl7B04RCaEg6xOHBeBltEiA8yNjdKcDc@vger.kernel.org
X-Gm-Message-State: AB4q+uH/JdYKff+Khf2oYS/xSiix3TTS8CfVMxNa94sMwsDrUiKAOqMW
	YqleXyU2/hGGpl+uCHqVvvR+Jac067HRxAUYsppvSgQlBidiNdUo3M3jv/Lr+GRUphEw
X-Gm-Gg: AZFdTZd8HixJt8GRy0rIjdY/LsMODS9YhaBV6cDRGVNHMmWg8uL1txM0OnZIBFA1sPJ
	qDA7V0wH3gCdGixRNj/Ff6OOyH8+1F90uMAU34yoOmgBJzGDRDuPUSKeeaCvc5xzBBlCqpxsd6o
	od5ASdGZk5HDKy8OfyCVCrbYYtV8idLE+eFgs1ujnSgz2jAvkwDwPJaWLAEBHUguNSQtN5TOyPo
	7aH5tv+AOW3haGleQghIPmXrPpfJgQCaIt+q7escO0vq55WF7EVgtnpOnIGczN6uSaVSGXmpyNb
	lPs0FZslj6OkyImZtxc6Vg/G+8oE5mkn94az2ZDuYAPbVRMQHf1QxRKc5461FqV2YjThlK2HOYa
	84yhFYQ7EOu7kpNpVOoVT0DGAUfWS8qwCPczmL0Z4vyXYWFZ/2h0U1BL2KHuUpw2a0K79EFBgCr
	ItNhz3mEmG4nOxD69Y4M86y/TM5yEesC6Ye5AfNX8C+pBULJIx0PLvP9fz1MNI1cOOWbol9TxiD
	Gj6SPn0DZtLFG8ZSPPJI4cEah9I4d1syqEiLVZs2U5v8Taxi9R2GNPe/4XZddOIadkytBZbiPcE
	f9eJZqsyMZabGcWt+YEJVneVRGu5EUFrD8u5rBKCC666s8YqtRqylPcHfA5f2pT675Qibw==
X-Received: by 2002:a05:6000:1acc:b0:4ce:2986:5442 with SMTP id ffacd0b85a97d-4e04737d848mr9942158f8f.16.1796893528489;
        Thu, 10 Dec 2026 01:05:28 -0800 (PST)
Received: from rootsys.at (clnet-p065-070.ikbnet.co.at. [83.175.65.70])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02885b341sm11923399f8f.30.2026.12.10.01.05.27
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 10 Dec 2026 01:05:28 -0800 (PST)
From: RootSys GmbH Research <team@rootsys.at>
To: sashiko-bot@kernel.org
Cc: RootSys GmbH Research <research@rootsys.at>,
	Namjae Jeon <linkinjeon@kernel.org>,
	Michail Andreas Michalopoulos <mike.michalo@gmail.com>,
	linux-cifs@vger.kernel.org
Subject: Re: [PATCH v6 7/7] ksmbd: reject plaintext requests on sessions that must be encrypted
Date: Thu, 10 Dec 2026 10:05:26 +0100
Message-ID: <20261210090526.55162-1-team@rootsys.at>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <sashiko-outbox-260605@kernel.org>
References: <c8c165ba700b3528618545a884dd591b676c0a34.1796889999.git.research@rootsys.at> <sashiko-outbox-260605@kernel.org>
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

Agreed, the result does not depend on the read, but it should not
happen. The signing gate in __process_request() from patch 4 has the
same order with sess->sign and sess->sign_required, which
ntlm_authenticate() also writes. The next version checks
ksmbd_req_in_sess() first in both, so neither reads the session's
requirements for a NEGOTIATE, SESSION_SETUP or CANCEL.
