Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796978579;
	b=UhJo2aR7uZwtexDZXy0oLSH3IE0cnDnUTidS90a0tSoJlZxWtiLLXIQifktGjIQoEz3F
	 gQ0Wwnsca1Q637DdXLjNjrRy4DVvoJCK8JvRUBAo7qs0qBBydyO103/ZNNZ2/WXyl5k36
	 icap4lNsW2bKNaEfsMpm+j25DVhpVSJXKfK5pl9Axdyuzs1QTAXGtH0+q3ofh7BsRvpav
	 4hiCsDeGmPnMnC8ZcWhkFXGCCsPmcigbJxZPB1weQeu851ShaNFTekNKqVUf97oudL/Qn
	 mcRFlwnzx+tEIqgzKpk09zWy6CjyxIpfPXtNxR7LIf3dq+p5gAAaiQQpAzbTskdb3+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796978579;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jh9ZU1AZjrLwu8QDFDNT8uQJGPuolkpYT9eU2YX81Xk=;
	b=tF4MZzEPmcOuKAbJ0Npp51k0GYZM5C5bZt5TXwkFr8y2JJP8659WfvG0smX+7XHXkmZ9
	 PnYFrAsCSKVeI8UR8t1ED4d1glkF1Ud4EDoyvxeV0kRxjPc0nLY7JcwUhSDkPpK+ZYK6c
	 idQd8LMtuEhn0+b/4oOmat+KgaOorqwDy21rBOyPAE54IRbo3h544QH41xPlTW2+xdm8A
	 sv3rQP96uPpLajlLxHiP9hKcA9h/O+sgRQ2bNaF3sn+ok2Ssj91jZ9zTY6BKVU/lkkXOU
	 e439BpbNKLqPLDyBfIZnaKBPXG4DqdoSqS56SFpJpaOgJUnE37//1/fYIRH1BOoofdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rootsys.at;
	spf=pass smtp.mailfrom=rootsys.at;
	dkim=pass header.d=rootsys.at header.i=@rootsys.at header.a=rsa-sha256 header.s=google header.b=zpT9Pxbh;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D69B606A699
	for <linux-cifs@vger.kernel.org>; Fri, 11 Dec 2026 08:42:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D69B606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=rootsys.at
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rootsys.at
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rootsys.at header.i=@rootsys.at header.a=rsa-sha256 header.s=google header.b=zpT9Pxbh
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4a358881793so357455f8f.0
        for <linux-cifs@vger.kernel.org>; Fri, 11 Dec 2026 00:42:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=rootsys.at; s=google; t=1796978577; x=1797583377; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jh9ZU1AZjrLwu8QDFDNT8uQJGPuolkpYT9eU2YX81Xk=;
        b=zpT9PxbhPa5NkItRdn+BIMHg6JZs87mV98HbkLhFu8QoAx6V9EoDsbS4bHcELK1Y34
         oR8gxubbHS+tcZXa67DsIA5ewFaZZpJVDoqWpu8XdM1AhlIR7C82NcXzNBGWFZHd6qo8
         2QZTaIaK42JO3qP1QTYOyUGSyd5HS9YRqYi3kW3K72+UVoL14LwtV2wOpzik/4CzvUzD
         CQ/uR4bN4ubZ5pdGkiYPwr3m5HpIMERszKJTT9zbkSRsQRZ+75u/rHM2H/TPk+gojmfN
         oLu+EuhRPTPWDHkSnhf9XHB6Jw3wzYDJAnMFm53X5BksWjC9QyVCb+qj+cABl1E4wkDA
         LIfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796978577; x=1797583377;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jh9ZU1AZjrLwu8QDFDNT8uQJGPuolkpYT9eU2YX81Xk=;
        b=jVXP6tw89FAvcY/ikyZet+hY4dB7gHmM5FkPbW+Cdy8euwZtCSej44WXwiqXi7Aym2
         h1w8/1KO3vgFdSVIW/kMajiXjbDI32/7Y4U0Yp14IWRHtvKA/leSD3WnVg9HltWX1chU
         xmzXWGbGrPrwixpXgN0pO8/OXfvnjuMjOCukBlnaiYCJCm9AWuqDOhmJLjsQlhORlt7X
         NPUYkMjSNhnQPdM72bswpZ4SIYWpW5HoOrlA2dz2jz9XOI3c9QRyakox4sUGqRK1f5wO
         IZipGhoIbpmdl5MpM9BzbvS4LO1xSLHrKeUwTvTR6VNYxjOmJk4f3uwynaV0uEX15vhV
         VcRA==
X-Forwarded-Encrypted: i=1; AL+hErFBqqdO7hSLywMkVDcYMclDqQrXBlhW298xXpWvZR4f732fjgmLNqnboK20QwzZZjRe9trOE2VMskPm@vger.kernel.org
X-Gm-Message-State: AB4q+uEynY+qY/3N6su7octTajILx6zqhRknmYatKdv4EF+ZczxI3UUb
	CJDQpDHKhb650JguF7GcK2LTOPTmZCdOOpaJIqXdPMKAHf75rEbRzpYadSSglYYBUcb56BgzC6Q
	DWrVNBsKV
X-Gm-Gg: AZFdTZdlZytdk02d321CTwZTrHwseNGPUCy+7GSSMr/ogbrD2GaxFH1fiF/nWFNi5AS
	yXy1/k3OhaaXNu9WQ87SU4A4RcjlBKX3bAXysFOAD3aZ6FI/UJg9fyJ407uxqx+Bu/SpvfMcL07
	QbhiZxZneh4FwRimorojnnwD3BuuOl7gKfPPdamwxGeyspaznvVjSnDCbMxoOT7StnKi4R5p8J8
	HS/watoXhrRMK4jGoObX+qvSwSAkBPlWw6IUZLGXYP+KGMkqToIjNba6DMQcxevYt1VYEnkHFAy
	lwiapP6t4w3aBX5tY+tFePGN/Jfz4Wam/XhkYSlWnoxdDm2wSzMG5VlwUqN8RIhvucQ+Zz7pGjK
	e+5qMLL/jG3UhIw2l96B80xfioo3FiKWFnrcSEIFK2SAKJ05Hx/P+RSXlzl66SKuGVOMems7pmY
	/VQrghK+qm55IMHb/xdGeutqSxCWJ3OpYirLRxvLJF1iSd8tu844+F0kn9eKEYlA7m8e7P45W3E
	RKJFSYYOORMTkTxhPWuhKzZ08EFMAMcj4QoxWWLFOc6YXC3Iu7Ab25J7pDNnBZWC6hoPC9Pmjn2
	F9HjnVcJwVAdo2moq/IrTQPXJknDqIMMDIXt3OHzBw5o795BXOpknfH8EORsQHXBlSXmTE+Ka88
	IlctVTb5Zw1cVWg==
X-Received: by 2002:a05:6000:2997:20b0:492:b1c5:6db4 with SMTP id ffacd0b85a97d-4e33ea6c49dmr2109287f8f.26.1796978577675;
        Fri, 11 Dec 2026 00:42:57 -0800 (PST)
Received: from rootsys.at (clnet-p094-053.ikbnet.co.at. [83.175.94.53])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e342af5fd1sm4221202f8f.49.2026.12.11.00.42.56
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 11 Dec 2026 00:42:57 -0800 (PST)
From: RootSys GmbH Research <team@rootsys.at>
To: sashiko-bot@kernel.org
Cc: RootSys GmbH Research <research@rootsys.at>,
	Namjae Jeon <linkinjeon@kernel.org>,
	Michail Andreas Michalopoulos <mike.michalo@gmail.com>,
	linux-cifs@vger.kernel.org
Subject: Re: [PATCH v8 2/7] ksmbd: check the session state with acquire semantics
Date: Fri, 11 Dec 2026 09:42:55 +0100
Message-ID: <20261211084255.288-1-team@rootsys.at>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <sashiko-outbox-262892@kernel.org>
References: <0740c54d6d643879c130f3517a1ed50b514267b7.1796976892.git.research@rootsys.at> <sashiko-outbox-262892@kernel.org>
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

> Should this instead cite the commits that introduced the plain state loads
> in smb2_check_user_session() and keep any dependency note on
> Cc: stable@vger.kernel.org?

Yes. The loads were plain before e1b357794105 as well, which the fix
needs only for its release store. The patch changes three loads, added
by 609ca17d869d, a47634cd729b and d7fd1f98607f, so the next version has

  Fixes: 609ca17d869d ("ksmbd: reject non-VALID session in compound request branch")
  Fixes: a47634cd729b ("ksmbd: expire SMB sessions when Kerberos tickets expire")
  Fixes: d7fd1f98607f ("ksmbd: follow SMB2 session expiration semantics")
  Cc: stable@vger.kernel.org # 7.2.x: e1b357794105: ksmbd: verify the signature of session binding requests
  Cc: stable@vger.kernel.org # 7.2.x
