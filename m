Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798372340;
	b=2fECQ8Ai+biDEzI1weEy7i/ZLKeBxXXK3TlXpnKpCiCD7cxrsvCP8VHpdkje0mahJqgA
	 WJz7XFCbDxIZLIwqr/BguV4f5+615yTTBU/hoyNZ81CSR5pQEj63BkF7nyt9zgqTnlmEq
	 NIU4vd9CXyRBdSFRw2jIMYfzF+dA/4QItghW2y5PR/yhS+fCjV5AlRE5v0hrIh1imWKRt
	 Ucdl85X562dlI0w5uOGsbBj0qFZPYFbf04ibYFtfCFyZ/Rie1I4a00ytFo/gBuYwSU74m
	 wixMUQapw4qA3r357gIpUKIYlDJyUjHgtBHfv5v0seBEtIfa+m3OJRn0Hpf7geNcQMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798372340;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XGVOiW4fzowriRiaIYh05fZdbjO6W8zJAj1P52B/RAA=;
	b=igwj6COWOXiFz48X/oZQcoABzogT9OLOEhiHLtJ0T1Tn//yLDq9agOLGclWSsVMJeMo+
	 mA8ktdzMzT+PD/zidXZGuW6EMmMDulqGWzZleWC43zf/7GSfpGpN4fYvQbmh5Wt5qvEyj
	 +1S9Yr9STBRy2q25NURKGSjzbvUpRVZ1A49epxaDzgzLCRuHidXH88fzUWL8Z0V3gP8iO
	 2ZzrlRUonuioA9vqZ0cSOYVPzuw6Ccob1tRZp8+7M62qzxa6xbAFdPciI36LXnzUXDLRW
	 P3QRYIMixLB04xNEoUY/nf5eBEws7P5PgoDBZ1w6CYTuBZCShdLDvJsyXDMuhpgnDbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rootsys.at;
	spf=pass smtp.mailfrom=rootsys.at;
	dkim=pass header.d=rootsys.at header.i=@rootsys.at header.a=rsa-sha256 header.s=google header.b=EwZAb9mL;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C06BC606A31F
	for <linux-cifs@vger.kernel.org>; Sun, 27 Dec 2026 11:52:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C06BC606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=rootsys.at
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rootsys.at
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rootsys.at header.i=@rootsys.at header.a=rsa-sha256 header.s=google header.b=EwZAb9mL
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bd8154f27bso34175665e9.0
        for <linux-cifs@vger.kernel.org>; Sun, 27 Dec 2026 03:52:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=rootsys.at; s=google; t=1798372338; x=1798977138; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XGVOiW4fzowriRiaIYh05fZdbjO6W8zJAj1P52B/RAA=;
        b=EwZAb9mL+N0mwUW+lJg0OGV/xf9nSeAP1UHLwc6SJRsjSfO6vky1N4dkdLZOUC+RGZ
         gcf0LegGKOvhyAk6GjAcsl64kD0mKhR059MI3PgPKfnWhTGAhq30mPAXOZe99ZY17WLD
         q5Cauo4RlS/Lopvbu5voYhWu9ahTEoK/WP5fd6WrxkALylHhON9mr2dD2l169E6vMT6Z
         IoxNczH2Y+lPfknAIC2KJ/wE4JhXUFjUUBsR24nK/bU9knsCW5HKd5plS4/6d2lIedzD
         DNDNj7ANHodcU98zS1waD2Lu6NMOfOnkJ4gj1OCGVYcsbzuGbVpffO7XI8PWyJvhB/0e
         9Deg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798372338; x=1798977138;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XGVOiW4fzowriRiaIYh05fZdbjO6W8zJAj1P52B/RAA=;
        b=K/KpUgnF2BVRp3a2hMBsmUaMSwHJ6xc0c5OKIZiy3/D6BSFQYLkBjfy0c0dUan7G6O
         x+B5pQyPwBtlblYgvPwVtEPBJlePgQuoXYTM+6RU7EpFfidKl6yjq4BYsIQfA7ePI2pF
         M9WBrxPSzhOB9Hre1ln0wdjn3Ow6vZiVXBeBZeUw3G4mwMq8CN3Xv89a1dgTMcZSVNlC
         WiA8ZNsdYV2tPLWpHIGeSYXO9wntqsUTwrYemm5L6p+5IoMieHxfkOQ7/NFcjYTxV1Gm
         FLrq0J1+R7uvP1RUBgGOnYmeDWiQ/o7dDBLQewJcfeZZW7R2K4O47yUviLB2y8basOY8
         U9Ow==
X-Forwarded-Encrypted: i=1; AL+hErGaJLK5xjisMLZP6n7mmFbGOGDouMmFpWOIf3YNVV2bsuHY6bQKr1clyV5jmEuKV6MxFgg+POIrnpUY@vger.kernel.org
X-Gm-Message-State: AB4q+uFmgAh5gA8sqdnlVIEctTD7/NWRcDF/ES+cIwobSL9QKEU71z1T
	l+Ry4bWpIL25eY6VxAqhHH6CNz4C+110z5WD3nt//1vI7Q1rext5ik2ragw34gfNVbaW
X-Gm-Gg: AZFdTZcAUD1QZJqAn19FPDIBQO3SRrS2A2Gv2Fiy36llxu2WOBTclMtnGDzLIBOt7SN
	XIYFlG9tzBIBe4M0Ol0VPi9Sd0We5AhUeMi17ISwW5Ww/RJ1ZrGasFp8VfyDjT4G4yzG23hNztf
	vVZ3LmjpjTMZnRFd1UrhgoJQny23DLChnlhutceJTkfH+yijm5ZUAd9Y8APfJuWc1xHpnrrIMHM
	nryMm6h60OdDJEN4y1wURBxUzMgZBf4t1yyEv40wFEF+8ZaQCvMfZWoNLBirq8nAzwwp2cf7POv
	5EA55+WUeHwy9Rc5AKNWhSp4B30RJrm/aRStU8xSoe4J2V2ZGc13J5NbirSS7Pxst+2IVFRkY7N
	6np9Qgd/PcacIIFkmFkTSTpsDOlE7RyisfymXYlX3Pcm8nLYo6tKW9tgRtvJ0JADivhd2gHa/wq
	7aFcNu7ouc7O417cvC5qxiF5Kf4ABMOZpeycENvo1cbzCtcB2Md1lGN9GydPHAxScM5dtNy0mWa
	WniSJGG+ik/+7nG5/4Yjqb9KRYPICBlnrkpQ87Rpo0eFIUZmFVoa94dpwgMTCASBMJnVjiX9Swm
	skNlfA3YbqYsAhJRKQtCEQL55ISuAJBR7tcN+LUh2ve92dZ9Zx+6ZfWG/Tu4ppjD/nDzlolJdW2
	5htBcCE9l
X-Received: by 2002:a05:600c:1d07:b0:4bc:2bfe:978c with SMTP id 5b1f17b1804b1-4bdcf8e3456mr274568625e9.26.1798372338029;
        Sun, 27 Dec 2026 03:52:18 -0800 (PST)
Received: from rootsys.at (clnet-p094-053.ikbnet.co.at. [83.175.94.53])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdc3a3fc58sm434067585e9.13.2026.12.27.03.52.17
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 27 Dec 2026 03:52:17 -0800 (PST)
From: RootSys GmbH Research <team@rootsys.at>
To: Andreas Claesson <andreas@aclaesson.com>
Cc: RootSys GmbH Research <research@rootsys.at>,
	Namjae Jeon <linkinjeon@kernel.org>,
	Ian Bridges <icb@fastmail.org>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>,
	linux-cifs@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v11] ksmbd: build a response when the connection state stops a request
Date: Sun, 27 Dec 2026 12:52:16 +0100
Message-ID: <20261227115216.39970-1-team@rootsys.at>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <179827178738.1386268.16531540916144866288@aclaesson.com>
References: <20261226-ksmbd-conn-state-rsp-v11-1-bb2f61fc3d60@aclaesson.com> <sashiko-outbox-288701@kernel.org> <179827178738.1386268.16531540916144866288@aclaesson.com>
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

> I can test [1] with the reproducer if that helps.

Yes please, that would help. v8 is the latest version we have posted, so
[PATCH v8 3/7] is the right one to test, with 1/7 and 2/7 applied before
it.

Thanks for looking into this and for the [READ, LOGOFF, ECHO] case.
