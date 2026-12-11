Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796975516;
	b=XXK9o8GGIJ6WXCmJdORXxbzyZto5+J+pBhlhb33uUcVkjOSQkibMPXv89uoJ0zKPPn3F
	 nlpxz/6BlHKDlm7a5JNgKbZji0OrWeoenfEK9kWHkUZx5PoZqQZbzdR1ekiBMnnuWrKcT
	 6KfBt55EF3zek4cRMUpJ2H4U3RGGVDzqFQgw2EORDilYSfMUpZ8NWx6yxG8mXqpENEFIL
	 L/iQdxTegd7kJqLJySh5/Z6a3L94G4Z35iUXdocKnp3aqB/gJVy3o1gKRTwSfWUZcSIAv
	 y43kqsnrUwVc1002KvwiQCwxTQZMCmkP7d4IdMg4MS29QuzvokTWv1bqCOHvUiC4H6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796975516;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/5ZO75zRgULX+WiaruZfK9r3zFId5nCwsIr8Fix7LKU=;
	b=hGGMkOGyhEhnNZ4sl8wDkTnl+XenmZd8A985ITftVuFOB+t8n/y3MZDwE9TekUaaOqgu
	 Cww1I2NCW8yhxqWmrGBiBdsR/gekzXLEMg4hbiokU9l4BqO/U18JZx3ApqNQHLAlJFgbX
	 L8mFti6pbpzc7cJ1helsG1RYtt3x7ijfRWv0tw0P/7cG2x9RHCgjc+kNbTUH3d7UHKCVg
	 Omhy0g9aryHC5jiuj7ibtEhsObJKwtqyMEAZD5SJHRKUDBcgNvPSh49qrLRhj46MKmze8
	 S9hKFt/QjXGpCZbN+LSYjFelDW4IbNirwuy29SCr0DMOfDZDnnUSBZ2gR2oOZS4RydA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rootsys.at;
	spf=pass smtp.mailfrom=rootsys.at;
	dkim=pass header.d=rootsys.at header.i=@rootsys.at header.a=rsa-sha256 header.s=google header.b=EHtsniLp;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6742606A31A
	for <linux-cifs@vger.kernel.org>; Fri, 11 Dec 2026 07:51:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6742606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=rootsys.at
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rootsys.at
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rootsys.at header.i=@rootsys.at header.a=rsa-sha256 header.s=google header.b=EHtsniLp
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bc2532ec42so5094915e9.1
        for <linux-cifs@vger.kernel.org>; Thu, 10 Dec 2026 23:51:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=rootsys.at; s=google; t=1796975514; x=1797580314; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/5ZO75zRgULX+WiaruZfK9r3zFId5nCwsIr8Fix7LKU=;
        b=EHtsniLpo//yDQqcxLB0U0k0eFb4v1ePz8YS+C/uOti2UvNkR6phZFF0GzODpwD2bD
         0sZLwJug0vIzvJa0RbZVSqrZ9QKWa1e6nfqZvnH01M0Lpr1vtCvVfGNHwC/rSBmf/qDg
         lzTdrvnfziB3sv0bB9d4WQJwsgAwVkBjOJV3qHfaHBhpagPauH15FMxqWmN1xw3cZtuk
         GaqKqwsBjo9XUrQL9Jo+9fqK1RPWtkA14f69dxxi5Ud61AJLBKdy3aKMiX1GLm/Zz5QY
         8WxbR+UHqNiDI1Qmiwq+QzL8DhRSf2UdrwoEXocbO0yzrsZUvdfdT66yPxquPuwPP2BN
         CpVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796975514; x=1797580314;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/5ZO75zRgULX+WiaruZfK9r3zFId5nCwsIr8Fix7LKU=;
        b=pHxEcBXIWvFKSJEDGvbqk8lksq8emeas1Xj30SPZeYN2+3iYyybtjZTw7r6bWj4p5v
         TxuUa5Fc389qaoMpVOEPnd/5T6QPGuNoKIyxZPEZ7yZuonRxHwq1k5r6ixtPwTvV6sV5
         bw+WPiIIScXClLo4KlvKZJhXhD4jRbElJsAtamGG17TMRLrivdGaJQXOZzaJKCV+pgMA
         LBD1UXZSqTjCBDkJxYeqQ4hzQPi36rlK4V6AiEO2w2tTN7kr7p77vMPi2G1SWWGt6F6k
         Ftsi159k5po6DX0PjXporYSMpVPmWzyOf5EgHqDhpsOo1QWTVpQq8+jaDfc+HV0q1uT0
         jLoQ==
X-Forwarded-Encrypted: i=1; AL+hErER2r54WAc/TVlHSxQ3HD6S8iVkaZm0XPliMRu+jSEh1R8pMvVeWC5Ild6lp3f6j2qWOp94+osKj4ju@vger.kernel.org
X-Gm-Message-State: APuU4Z/MHfayKD2hxIbyVZgjz9XvkM+DjhO0EfJGyWR0ZTOTx1p7FBMD
	kAe23ZDtmgK6rmfEcUJtQERSzsIgSKczkTbwmW1VylqpxvJjUAmAryLpep2Ik8ZFHrGd
X-Gm-Gg: AZFdTZcpatKq20/91r+YUOp2x9J9GEQaKemJpsKPrSF2Ha3YZ1fRCxS6zMKbbFnNIBR
	TpGY1iH+mkDeEg7dZlWWPLpy2nQWSiHX5wQc6Q/IDrYoTVrnBOXzLANePw9Rk5icdCz1RrskZFy
	1hKofzc7tvgH8rStqpM52CguA1ZqRNgaZBiRNsIhw0Agq9Yk1NIDlbF0tST//Jook0ZvuQk2VRB
	jowxPgmhk6cPV6IgG9UjjGTcEx9m57A2cpjURmN+c6V2TOcFZwNcala0MEljOEUUIjYM8lUQMEe
	OkrsPjRJOVhMM7DPz/n3hP759hFXgURNg92X4bKFZNqvojfta4J7oDyvDmq84cPlmhVLnJhoVWn
	ZkyxOnn780J7gLh/8iR+0GJVVwSmuTuelVUZabbDkLYG6gOdyJQ3KIqGdCQ9+RErVzCZZwrGjFd
	HCdew1OExdYl/GT9yFotNtKTPrTnu6+IagZwucF5uUvwnbo8/iDqKmXI1r+DuSX9L6yfMBH3ne3
	3JLJYpp+2neXxmTawUjgO66DuEwvunKzKa8QYbSjJQ+hzPm2mxZo2lJfAbAefZeBoXX7+CG4gs4
	I3U3+bPOXR1PaOdjuqtuAjEUBZox3Rcjr0lp0znVwEqqQme45JUKZNIDkEUHDSmA9gs7Fana518
	z1frvHxWQDl7lBls=
X-Received: by 2002:a05:600d:1b:b0:4a4:4d57:8487 with SMTP id 5b1f17b1804b1-4bc279f8277mr26877765e9.5.1796975514299;
        Thu, 10 Dec 2026 23:51:54 -0800 (PST)
Received: from rootsys.at (clnet-p094-053.ikbnet.co.at. [83.175.94.53])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a7ab670sm29097555e9.12.2026.12.10.23.51.53
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 10 Dec 2026 23:51:54 -0800 (PST)
From: RootSys GmbH Research <team@rootsys.at>
To: sashiko-bot@kernel.org
Cc: RootSys GmbH Research <research@rootsys.at>,
	Namjae Jeon <linkinjeon@kernel.org>,
	Michail Andreas Michalopoulos <mike.michalo@gmail.com>,
	linux-cifs@vger.kernel.org
Subject: Re: [PATCH v7 3/7] ksmbd: treat a request as encrypted only for the session that encrypted it
Date: Fri, 11 Dec 2026 08:51:52 +0100
Message-ID: <20261211075153.60291-1-team@rootsys.at>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <sashiko-outbox-262802@kernel.org>
References: <742acc8ba7f97c2372b003fdb8e0a5321095fa18.1796893705.git.research@rootsys.at> <sashiko-outbox-262802@kernel.org>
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

Agreed, smb2_sess_encrypted_req() and its SessionId comparison came
with 4e23a40e3e69. The next version adds

  Fixes: 4e23a40e3e69 ("ksmbd: use the channel signing key for session setup on a bound channel")

and keeps it as the stable prerequisite for 7.2.x.
