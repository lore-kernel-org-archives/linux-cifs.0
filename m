Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796979844;
	b=ZCf5loaAZuF2ei2jUmjrCao3sca4PTee0HnOP7RzrkNkSfZDyjjGBabXbrMAyaFxammZ
	 ZG3asrxzM9CnXgbkDGJZBJz2XXjLUoE8C38WjqL+Xf0Yn9Df0gjcWhxocaRjnNfnT+vXs
	 aMkxIh4e8cpqeIF6SvntMVWxc+uX/WxJpLVTdy/spAS863tjWtvAHL/O8BSN6IUcwCf0k
	 4Hi5Cro/loLg1L6W5Dq4pu3/dvwITuw55Oq+whw0txq65xrvoWeRYkgrJym7T2rYv29pw
	 Fc065aiN/9RD9F0zeG/4hyhOIHFGd49VDOQt/uujO6JOT7tq5dy9VFbhlQqNe0zTLdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796979844;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=cFs5M76ODiBg3BMJeJHjw2QqyHfnpsj8TIfc+fsdlw4=;
	b=Br2157XODP+DQMrs0zL/ERxnLSRy3tyCQ+igy79ToP8v3Y3JZY+UYo9UWNlSu3N5h+H/
	 6kAFrZD1rpL9j0db8PcZm0UJQFRbfnH9PfeZGQIws9uAMIpgXgXjFt7tkELn7fCh3540H
	 MdmQCP90eh+7ZNIeQb1ghfWTPe/+ij+ISM96PWNFDqPKo2H4HI6tKc2HNbbZ/feE1+Hdf
	 LQkd+hQVUozYLehRS4qMjN4yHPgLfYFicoBWTVWehDQK7e7SVhPKLsp3yXpGvHDNChB+9
	 vcKdltleyqhzlesf7KR0HasyhjSclTApB97/yd7cq7wVFtXRMfvLg4B48Pp267dpYCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rootsys.at;
	spf=pass smtp.mailfrom=rootsys.at;
	dkim=pass header.d=rootsys.at header.i=@rootsys.at header.a=rsa-sha256 header.s=google header.b=jBmIKROK;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A5B0606A330
	for <linux-cifs@vger.kernel.org>; Fri, 11 Dec 2026 09:04:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A5B0606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=rootsys.at
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rootsys.at
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rootsys.at header.i=@rootsys.at header.a=rsa-sha256 header.s=google header.b=jBmIKROK
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bc28257948so5619675e9.3
        for <linux-cifs@vger.kernel.org>; Fri, 11 Dec 2026 01:04:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=rootsys.at; s=google; t=1796979843; x=1797584643; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cFs5M76ODiBg3BMJeJHjw2QqyHfnpsj8TIfc+fsdlw4=;
        b=jBmIKROK/3++6C40N/hHAP2DDlJcWTZdCks9IoJupcSRXUwg5ezoJ518qxAoxPkExE
         OyTOMU66dkUaxhlAMuLp/gPVONIVRdL5F5TK5gJoIrG5eoUfpdMRF26lC7JKkErNgqJO
         doaNcsU7G0Lk4t75u0G8zlBRGeGs0UdGHbAwhSiPb9892Wv1y83azrIaDTEKjkNg+1g5
         7l2yLRNNRtmlRZCZ70LLqMH8MqUSa961qvlhxJeFehmJb0N7JG38WfQEO586SuEYpBVK
         qarNehEsIlE/bUrwWf/6pIxw1ggCR++1/ERnFTR79l2rqNTODXQADgJgu5AbdJD0X9Sy
         XHgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796979843; x=1797584643;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cFs5M76ODiBg3BMJeJHjw2QqyHfnpsj8TIfc+fsdlw4=;
        b=vQUgZf3yLdddUU48hPaq2TKM5b5zt2KeEDyIk0a3sFkJnjz16dInEjzFH7ueqGCdEZ
         EgYCZzyewB5G4WnQq3VWZIiBKFkaB0Tps82l1/MIRGAC4GAQofAsszCG08d4cgu+Y6qh
         fhv/r3wDNatL9NK2+ETeolG2WrnCEDZcdZr04FfQoiN1mZm+lHPDOsWOGziGd1JfyMvg
         r6hUWhtazTLkgd9THgh1VCtDzRgvgzgYT/JwXj0xWOjtp3mqNB7/5mEaVgGY9zTwzhF/
         lAI7n3xOYWxnZlvrzzXQN5z4MkHxTOXbzOZBI8XygYR+9Dh9m628VIqYhJZXU7/AZmCo
         BdLg==
X-Forwarded-Encrypted: i=1; AL+hErEDkXH1lzFpMtTo9hDo4Q2qq3y9GIm3BP1yQ/nEkuaFWxEyCdAzEUkClS6NRLui0eBu1Mc0fMuSHINW@vger.kernel.org
X-Gm-Message-State: APuU4Z8Rhjk6AZr88mxPU2mwBW5Gq8Zme3wkSGShPJy2gsGZXnS+738F
	KmLQ/xsonfNqDNzC3usVpVMibhpABOpfIImMtBaszvjuDsqD1q84agg+Jo8HuIZ+J5oS
X-Gm-Gg: AZFdTZewt9Lm7Jm3Ecn7I7zgTQ8YXQOGnZ5TXhCBzzbVNm1caLBq9UWgKv7J3qjx49q
	xuGwoCZv7rLEpp9y66rcppP0Tqc0oVfjIgAC/PxQ4F6w9PwFdU8o1koUK58LirHSS7iljlVGrqU
	Bz/YXN9oZPieKFwGOieTUISC0JyTZXt+YCns1GP2vqynIm5RpCyLwxdYEK7sLIy0ap0n0FJk873
	pNqfR7bVzSpBoESSf8ITdhq1TlJi57AYUyzWupUyisgBoy6oN+thezFkAVgO2va/0Ly9AzRhtj9
	bXF6m5SBovNFHMaxaVha9U4dX5BjL6MJ3ebvwXU2QU6B7KC7cjwfRIKcUdmYH0rh3HieWtuKG6m
	ktxLUbZaoT2GlVT/FTZAUburqJhptXbRUaGU1vkgJu6Djxh+2hKuVuWPPkjkymkAS47N1ue22s9
	j+toEkhFHkT/xtq36YYZAkMc4Ow0g6r77JOnydwm+L/xZemqceEU2rCZ+EEOKyVk6VL5JSRIac/
	AVa1f/3pkGuE/6na9BnoQZel5mtybk0bcd+SmpCLgaa6DKLhxen1z0hgJEbzW4+VZtq2X1A5Bs0
	hAH0GuVI0O8A5DGUvxW33pqu02UWiCQy3K76Ecj18EI83k0TfgAnrl4IgZmN3yog4oYVAJQQp7F
	67wh/WDf9fHC+6A==
X-Received: by 2002:a05:600c:e54d:10b0:4bc:4de:39bf with SMTP id 5b1f17b1804b1-4bc27a04168mr21594035e9.14.1796979842884;
        Fri, 11 Dec 2026 01:04:02 -0800 (PST)
Received: from rootsys.at (clnet-p094-053.ikbnet.co.at. [83.175.94.53])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc27c0cb9dsm44142875e9.2.2026.12.11.01.04.02
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 11 Dec 2026 01:04:02 -0800 (PST)
From: RootSys GmbH Research <team@rootsys.at>
To: sashiko-bot@kernel.org
Cc: RootSys GmbH Research <research@rootsys.at>,
	Namjae Jeon <linkinjeon@kernel.org>,
	Michail Andreas Michalopoulos <mike.michalo@gmail.com>,
	linux-cifs@vger.kernel.org
Subject: Re: [PATCH v8 4/7] ksmbd: require signing on sessions that negotiated encryption
Date: Fri, 11 Dec 2026 10:04:00 +0100
Message-ID: <20261211090400.94758-1-team@rootsys.at>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <sashiko-outbox-262905@kernel.org>
References: <73ed3d7267132df24b53a57ee9cda8ec18c94c38.1796976892.git.research@rootsys.at> <sashiko-outbox-262905@kernel.org>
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

> Can work->compound_sid be stale here when a related SMB2_ECHO follows a
> related SMB2_SESSION_SETUP?

Yes. Under mandatory signing, in [ECHO SessionId 0, related signed
SESSION_SETUP naming S1, related ECHO], v8 answers the ECHO when it is
unsigned, and leaves the response unsigned when it is signed. Without
the series the unsigned one is refused with STATUS_ACCESS_DENIED and
the signed one gets a signed response.

The next version lets init_chained_smb2_rsp() update work->compound_sid
after a related SESSION_SETUP too, since the commands related to it run
in the session it set up; both cases then behave as without the series.
