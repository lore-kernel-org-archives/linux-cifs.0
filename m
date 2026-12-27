Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798367089;
	b=Vyv7r2tCSBO6SLN8Jm3Ii7oJ58RC3Mrn/5wsfAGwNtf+sglloddP+on2zz1o6lP9qY6M
	 e7lfIWOddgoCAQPlLHQjkcmdTTm2faqSj5ubbz/P34900H4yq02deTjoRzhpylnBUaYxa
	 FDOsDuFV/bNhIgPzaW4RDeEHT0vcFZKPcDnLpYKI2m/9X9ISqgOcvvoVgUijAd8Ejab1I
	 JdzDq54Q+XtGX1URf1xJZRnYWvXULQuN4jWmJJ4xnL5ur5wP1z/GY8ONAOSN+Lm39MuMG
	 DCN5AT3/pGOU8Qhz+Ndge2/vQEFg92UU3WPa6mO9lzwvdmXR+awQZMmN9rmJ5fjxdJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798367089;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IjfHSOV3TQ+9pRMwT1kf/VAE6V33goY5H57+ZmlnTxM=;
	b=QtuOmJF81wW4fD6O22wB/CltSD+WSkB0dvEAeHgbmxQi4jbvhsRGEEBW2c9vjfCeIrMJ
	 312u+vi5SJ/uc2bpTzTSMu/KxUBc6yKPMIkZFJNo728ycxSikZweepEuD9gSvXyGYVp/r
	 Osgm2d/Vqln4+IlHY5VjrPS31Miq8KE2l+0FkWCH9yjWJVkUMqYRQW/wtX1wiTUNZN7wC
	 ndiUnymqAwoEgSgxrmn3isXLqLTpOarO3NWhS7SzcoYMmPcPehu5bbV4vx7Ksy/234TOE
	 KvnpB2P9sKaVSJzDwd5gSldaygDAelTcNRwn4t/NCMsGEO4tThdGl6RYBJW2HlyKoMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V1ghRlvs;
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01E98606A324
	for <linux-cifs@vger.kernel.org>; Sun, 27 Dec 2026 10:24:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01E98606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V1ghRlvs
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f7607efdb3so39079955ad.3
        for <linux-cifs@vger.kernel.org>; Sun, 27 Dec 2026 02:24:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798367088; x=1798971888; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IjfHSOV3TQ+9pRMwT1kf/VAE6V33goY5H57+ZmlnTxM=;
        b=V1ghRlvsbQZgyVvpFklp1YTe/l53DE5d+RFn9KxulUTavWKJgqn33Idj0WXJ6rluIS
         kwEjHJyjFTw4fFGRk2s+fR0GliwIWQcjsCAZIOkAosuPeR4O7eINLycp+nYtTkug/K94
         bJfhdeIj1rWCiFeLIE3L03dKHvrQ2tiWmw+3gTn7dyNKXOaxlvo2fShb8DXxlagJbT9j
         YTv3T8b5fDums92UfM2JCemFBLYBoZsseVh7AuGjuYJZPX8ewV66qT0TQ6B1RwkCkiR0
         LtGFpAqWA+TfkfX4nsSQW8W5A1j5ZSi+sAzSv+v7O1xF2StIFnbwkRnlZjFfxL+cdsEJ
         euSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798367088; x=1798971888;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IjfHSOV3TQ+9pRMwT1kf/VAE6V33goY5H57+ZmlnTxM=;
        b=a2N1v5BdVXoZidB5NM/8c49BYCbVRfxnM6HaXzghd3+fiPR9Bv2DaYPgcmfRIMEqIA
         Cx1XDbD8WGkeSRSNRJJXXbxqM662p6NSZi5ENdsW0MxfEUZCb9RGoGxOqHJx/pLdl1H8
         /xHZqPA3hbdXo6JPqwEevN4/Im2W4ZYx48Aijb6qMXyjOvKQskQjO9HSSi2NZU/zOCw8
         JiYfemBKQwRN2UZybSPJod5d4xIYw7V/zZtT3YQCC63gKlyKcy/o/+DOfl3G8WrfDIrb
         STcjrZ7B+Il/00LdjwkxKnlOKXoT6QnE5Pi6sGZD4c1FS+delUDq4SIg8D2BQuCNDYvg
         jbVw==
X-Forwarded-Encrypted: i=1; AL+hErGLGZEpRD7crXljqrW8PNzVbNozXNIK1vVdqhTxbIGjazOzWHIoXwGhhTHhcgUi7M4qKXazJqI0yMjY@vger.kernel.org
X-Gm-Message-State: AB4q+uGqsaYD9Ufi9lRVd9hXsgpUaa2fPiWptCdQ+RAQtmsiYjxcn2Q+
	jYkmGpVl1eWkJVbYDMFOsN4kmNb79l46qhTe7wxYRGJgOg0y3olRywPG
X-Gm-Gg: AZFdTZfLOUeDNCCvf+8AqvUKKtL3hEsRL+W5+HPf6DLdzW0Ajy2bSQs8HFD2OutEdSd
	JEPFZ/cntq7xIrt1x7tA8vBe5cYqSPG8qOib4stsRx/H9wGPTLC8hTLh/ojHK9tw8nqRO8qX5fX
	Bc/XqM5TPFST7aVjwkvO46xUsns6MBt0LBpro9L66kUFJ6yGZluSgdsb/ZFKaI7kuzJNt1peT6y
	SClzqINt4XT5zjBrtieGF0OJ0DSOkK+1A6yp54y+FfTCQjaPDPR/yDFnlXDo+wD+0cbb37K/Uaf
	+nBDaLW5DquATrRJaSlxrKnQAX1cuFKyHN3Vx+x6DAjDibMa3haok+y/2pMnHiOEfnVEvlRMbOm
	UzMZtYPNK4+Vi3WBCwq2vVdUR25E5a0VvCijS5fJEHVdP81GPBTgHojY7wc6ASQjdhIQ0p+xhki
	u3UGZbdvEZr06pt7WrL4WBDyx3Lc8yFOfIHdZ49UVlVWXgLHsuvqH6gMlcnUGiPv7K/DRNfDKJe
	qkdKv1pVyKZ33DOBsrErgGl0c3751Gf4cGiXS+/2CksG0Lu6kWeIMoXYzlsbbvfQWnktKSefLjb
	eraugBt8NLcyDXB6mvC9He4uWzIbsYUmFiiiF16/D2oFOw==
X-Received: by 2002:a17:902:f789:b0:2e9:9522:ed3a with SMTP id d9443c01a7336-2f772325c26mr138696455ad.22.1798367088279;
        Sun, 27 Dec 2026 02:24:48 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f749003e7fsm130262565ad.64.2026.12.27.02.24.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 02:24:47 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: Namjae Jeon <linkinjeon@kernel.org>,
	Steve French <smfrench@gmail.com>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	linux-cifs@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/3] ksmbd: unregister genl family before canceling ipc_timer_work
Date: Sun, 27 Dec 2026 17:24:37 +0700
Message-Id: <20261227102438.177048-2-congnt264@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261227102438.177048-1-congnt264@gmail.com>
References: <20261227102438.177048-1-congnt264@gmail.com>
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

ksmbd_ipc_release() cancels ipc_timer_work before calling
genl_unregister_family(). Because handle_startup_event() schedules
ipc_timer_work via ipc_server_config_on_startup(), a concurrent
KSMBD_EVENT_STARTING_UP request that has already passed
ksmbd_server_configurable() during ksmbd_server_shutdown(), or arrives
during ksmbd_server_init() error unwind while server_conf.state is still
SERVER_STATE_STARTING_UP, can re-arm ipc_timer_work after cancellation.
ipc_timer_heartbeat() can then run after module unload.

Unregister ksmbd_genl_family first so no netlink callbacks can run or
re-arm ipc_timer_work before cancel_delayed_work_sync() completes.

Fixes: 0626e6641f6b ("cifsd: add server handler for central processing and tranport layers")
Cc: stable@vger.kernel.org
Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
 fs/smb/server/transport_ipc.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/fs/smb/server/transport_ipc.c b/fs/smb/server/transport_ipc.c
index f121928d7e25..a819b831ec41 100644
--- a/fs/smb/server/transport_ipc.c
+++ b/fs/smb/server/transport_ipc.c
@@ -1000,8 +1000,8 @@ void ksmbd_rpc_id_free(int handle)
 
 void ksmbd_ipc_release(void)
 {
-	cancel_delayed_work_sync(&ipc_timer_work);
 	genl_unregister_family(&ksmbd_genl_family);
+	cancel_delayed_work_sync(&ipc_timer_work);
 }
 
 void ksmbd_ipc_soft_reset(void)
-- 
2.25.1

