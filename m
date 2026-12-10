Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796887200;
	b=2j0AdVPTj1257sTis7OQusBmurqiAX/eYhwvJycjNuxSUrJBT5fzOvHEMCOY5JUUo2Q1
	 RsiKkvB4qA3rGBAW450YGQNEzJfYAYvRnwo3HQSBugwSBKouX029/+Qx54Of9HEaPIJf1
	 2IZnuwsq0KqBhcUARpug5lBFqL5uhBzTTLEdYQsmDBTLCh+UFuG474dg7ZZ+Q2DIWEXIH
	 F0w80/bYjU9RTZpKcl/PegKxiNSL3cDrF+OsXtJOKszqKEpx5Z/6K2ffN1H8eEE/lQkWl
	 8OVDPZGfoh98IosBIdKJyhm7vTbV2rgF6UeCUMXtg41trOVSwyJuZRjuX3deoeWMQOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796887200;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Mx5gXcn/BlFw9k6PytaPVDe68dzTScnG94NO6wpHp5k=;
	b=31ge+xKhU1EsTGTnX+Gsz6H3IDmEua3OTTjYw/rjEU7kGrU0E5oBFhlZTvC9dy6GxNrn
	 FDSGUdRTBc5bAWFSHQ9QDSwzo546aHxZDz2WF6ckkoKbEQSJFLupKdpjU1n/9Wsj7UdT7
	 XsJIXTs6+jABkja7d77VTEHMpMSnDG68PPmIM1toiOyXHxIbgqM+6awtCUfG2E7auRqId
	 Cmlfyn5a3OIrwbgvqy52eSqxpVm/CjJaTw0W4+QI1MXcfhJBzADjiBBN5k5akXVT0qFnC
	 pbCX9Mt38E257TOzXndGw8ObBD0MWeY9VjHDS34huMnLjEsVLQZ+n8XbEi5Lq2tM15w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rootsys.at;
	spf=pass smtp.mailfrom=rootsys.at;
	dkim=pass header.d=rootsys.at header.i=@rootsys.at header.a=rsa-sha256 header.s=google header.b=YitDUftV;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DD3B606A31D
	for <linux-cifs@vger.kernel.org>; Thu, 10 Dec 2026 07:19:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9DD3B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=rootsys.at
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rootsys.at
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rootsys.at header.i=@rootsys.at header.a=rsa-sha256 header.s=google header.b=YitDUftV
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4ac08f4a0b2so271371f8f.3
        for <linux-cifs@vger.kernel.org>; Wed, 09 Dec 2026 23:19:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=rootsys.at; s=google; t=1796887198; x=1797491998; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Mx5gXcn/BlFw9k6PytaPVDe68dzTScnG94NO6wpHp5k=;
        b=YitDUftVEJrwouMmvKlwtUa5WzqEU8mj+ZsMsT0tp8KL2L6MHej9i03WvxSQUap+Xl
         nrN1W9EkwNL4+14O7oclBleZbO4k4c2cENQp2ifDtTnnOFjADKBbwd6VKhJ2BHsGnEb8
         QGUhuM65/ifsEFQlVEwK7lf9IjSFRwppgpRHqtU6UY4rjkyGAARrT42recRqmvLxRqNF
         dQ/CziUgtOn2W9M51CscCDWR44pvCC1BcvhnpoUlpsn87xM29kzBksUNQd42V1pqbuEU
         w5Dg3Te9Ow6ulDq2gIoh8xsPJPIaCI1qJjyJizTOameGQaF50XjneElWeO9GmsBs4WuO
         vEvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796887198; x=1797491998;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Mx5gXcn/BlFw9k6PytaPVDe68dzTScnG94NO6wpHp5k=;
        b=vDOGbCiQ4JNcPeocSqcCfwVufpBlcouYluNXnl4oVheiVc07UvSYK/g+g5tJh0vG1h
         b4bGkKxlALq/58+PB6wjhrt1K27mDAYj4VHg+LVtBBA8CtoZgse/CKtBLTXqhM4IFoCs
         Ei/XpmxMRUZpak1Pc62EeBxV52lx7VNsrlzn3bXIENbCl1/7rySISUZlS2rz2BbEsw3j
         FMWbPTTEvYFAx286t+zpW7JOz/LniOojixr1c0wi12Um/Sjs2BGghfI65s6PUaJU3hZV
         79bti43qH/+Ac1FXxYzQ/in4aRG9MU3hk/UPZuNoXtOA1JYzYRlgNJUt4cKCrNzKHcZz
         0YWg==
X-Forwarded-Encrypted: i=1; AL+hErG8awRctrMOfylXD60cYNAqFoC0lroS8kZPFNCOAFGvNizFfBr2A7sN8r58ZluOZ/uhDhuteZ9qmpf5@vger.kernel.org
X-Gm-Message-State: AB4q+uHaeKMAZ6z1jZs63Tjyh7EtY1tDsL0VFP4suJRmhKKqEd55MqLB
	KbcQZAJ8Q3BwrHCNwlTH1UoT0+uuUVV9NK6/zICoXdfpH4OWRYhR3r0XUyq20CWGaL1Z11/xmhn
	kKhM2+Wu2
X-Gm-Gg: AZFdTZe09eQouHATtfeQLP5fnjF1vkh62GvzrDId5NX1ujU9YTx9xlXw++qQUFxV4o6
	SZi6HkdovOuuWlRQyXbtroCZXG3fFrNoC2rkEip5JaP5Yi0IQ9X5PIMhtv8OVO8fZKWbd8zfU0P
	/wAmzx7WoYYR1ZHLb0Vj7ZDfczZXKvmXGRdqbBWFT26fENl0JhkDqxiz/GTOqdq1/n+86OY+j/Y
	bpf0Z5F31/dmHixTLlqs7Bni5dGtfTtmUEYvi9+M1onGh+plbaGovL+wG7ihpEVh32W1N+MgScZ
	OtZjPk4XLpd9ymLzSlDm1cWq8yf2gUy/ApbWDHPWOOeHlhqaegsVomajZU5LUEeu64ij2Vay3PH
	TK1ux9SHZHrBGzkuEf5KEqh9gIpZD6w2JH14nuIU/WBsXKyOn4sLxVU65LDXmfZ6nC8nAMOf45w
	sjuBzXX6CvoVKgtN49zvF9Y6X46L4ddoZk5U30joWOEoBYFCWpvgQL8BrKUF/Z21zITNfSwHvdx
	676sMPWmuK5Hr2qjGiEKpWoN5if6gt2a1B+vMUh4lKtFsdN5fUtAhwFAA/FBRqBbdmd/ctB5nDS
	9+QrmEZ2ZRjfLMHddE/3aM003xLcf6m2NbjsldfT37hBZogqz7eFXk7bDtn4b+q9bzaN
X-Received: by 2002:adf:f112:0:b0:4a9:32c9:a6c with SMTP id ffacd0b85a97d-4e04a735964mr6666923f8f.50.1796887198121;
        Wed, 09 Dec 2026 23:19:58 -0800 (PST)
Received: from rootsys.at (clnet-p065-070.ikbnet.co.at. [83.175.65.70])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e029c81365sm11427273f8f.52.2026.12.09.23.19.57
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 09 Dec 2026 23:19:57 -0800 (PST)
From: RootSys GmbH Research <team@rootsys.at>
To: sashiko-bot@kernel.org
Cc: RootSys GmbH Research <research@rootsys.at>,
	Namjae Jeon <linkinjeon@kernel.org>,
	linux-cifs@vger.kernel.org
Subject: Re: [PATCH v5 2/7] ksmbd: check the session state with acquire semantics
Date: Thu, 10 Dec 2026 08:19:56 +0100
Message-ID: <20261210071956.57208-1-team@rootsys.at>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <sashiko-outbox-260385@kernel.org>
References: <0740c54d6d643879c130f3517a1ed50b514267b7.1796885680.git.research@rootsys.at> <sashiko-outbox-260385@kernel.org>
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

> Does the Fixes tag point to the right commit?  Commit e1b357794105 ("ksmbd:
> verify the signature of session binding requests") never touched
> smb2_check_user_session(); it only added smp_store_release() in
> smb2_sess_setup() and smp_load_acquire() on the binding paths.

That is deliberate. The plain loads in smb2_check_user_session() are
older, but before e1b357794105 smb2_sess_setup() set the state with a
plain store too, so an acquire there had nothing to pair with.
e1b357794105 added the release store and made the binding paths read
the state with acquire; this patch does the same for the remaining
reader, and it only makes sense where e1b357794105 is applied. If
Namjae prefers a47634cd729b and 609ca17d869d in Fixes, with
e1b357794105 as a prerequisite, we will change it.

Thanks,
RootSys GmbH Research
