Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798367092;
	b=PGQG8NpXbUJ3+I5q35vL/9WasfSb+F421YjqfdZEieMbWYLcy1iWZ489Xyvj5Q4w6r8n
	 5Kj8ozIvwC/vMzJgbIgOvjlJJV4N8TRmqnoO5Q+h6eIOmrfRBgb+4v07LY8+/2RtTp4oP
	 SOkKbMrrBypOSmSHghK/v1Gw+eIq2keRzoUYccr/NU3fWCRq0oP6dh/XYM1iSW3y64wfN
	 T7ImS9ubYaFD+69M0UcsSnLaxQvub0mSuCcXN5nzRu+tFMa2fj9Hf2PEmePqT23tQt3rt
	 XQgr+OIufbPdJrBF4wB0AaH9vXZei33K/L3aTW0hz5BNyyRQVz1TpP6oJI5ZDHhvr1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798367092;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jXGpwNt6WIeSE5Yqiy/F869uOYNAuJqGsny0KyeP3aA=;
	b=D+Jd2Wv0JiaXMlrdaWPP9hx/8osmURy84TRkUL1qBCh6C9JvDoN3Gi++eO0NfrCWgQGp
	 hlDYsSUldUdKCCb+i5XAEe4PiiklW63SDGnVOXlcGQovD66ldSy3z2WJjAz8qZGd+yAZP
	 PjAcaIbQh2o/9y9rwIDQ2Bm3dKv0j2HksLU477RSFRYvkGdnPKk6rK2ik7UiE9LoOcJpJ
	 SCFIoyScDXXReV/kvF6s/yaBX+8PgabYeuMzAek9/YgTfFK0A/KvPQ4tqRAAWrQpQH3eG
	 fc6ljNeCvXf3a2UHTyuzRUJdtgqeLhz8zjuunp38P92mF24o2Kh63JeFf+EfAGYsm/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ClDiOjBb;
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7199606A322
	for <linux-cifs@vger.kernel.org>; Sun, 27 Dec 2026 10:24:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7199606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ClDiOjBb
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f721f49a7eso25224875ad.1
        for <linux-cifs@vger.kernel.org>; Sun, 27 Dec 2026 02:24:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798367091; x=1798971891; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jXGpwNt6WIeSE5Yqiy/F869uOYNAuJqGsny0KyeP3aA=;
        b=ClDiOjBb/tMHiOSbVKuwhoUyCs3A4+nEI+USgAtWCq4HGIbw5yjYWoo2NBl4Di52wY
         8iCfbBwQk9D+07HlVue3CFh4Ufs6Hs4mmx7mO6TcsHOp8G+gXk31QB3EoWJpaPAStUvi
         hRN7guqzfB9FMCCOIFm/pmtHhoY5JSlDb8En1PpLTsKZf2YykifFTQGye1EI1q1rH/cK
         b689psGnPyMkbqGtmpIvc2VN35GashfnyRlG5kvh2cmWxPwfUHum4TX4niMbpa+cgj0V
         C8cM6jkS7yL86G1gpxysJ0pteW0AaDkNaWiFnfgIET//Tj1Mw4tSj0BQVU5qVDDrYlFU
         xsfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798367091; x=1798971891;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jXGpwNt6WIeSE5Yqiy/F869uOYNAuJqGsny0KyeP3aA=;
        b=ZvOTdbY+bU0hX/hZe0AGOpZwfVt3pvm+koRs9BhMdT/UWn6PHMzkLwezq/tfqlIRQc
         1LDSUAQY+bDSkcCRb/lsHpirHPtOLVmmsqtc3EJdaV3U6rgvCOM0bzyeH7gpKyFYr5nG
         74/upXGAaLBpEGOxqxsbbE7jjg9S5sUH/f/Yo5m9INCfzyk8ID2kxg8QESy9YeplWVzP
         ZHzPAHdNBtN1/+tQuJTOQmIoaVE7Uz28uFw0xknzbu0O4bm8jWuhGDP4+Z8A/HBFKSKQ
         AccQhBub61AeApTWdLpj89/8e1FKvVJtgmYID83/YFpEDreWEY+MALz7zNGctRVrfN/k
         Ja6g==
X-Forwarded-Encrypted: i=1; AL+hErGkeRm9quJOIcTkRtMgHiG0I0Og0YpdXs/ex141hobP6LFVRLGlAZOjSEKocNzyznoKmAf6fUV6PKa4@vger.kernel.org
X-Gm-Message-State: AB4q+uFzk5szDL7MpaEyPYqk9wwOtDRbgk35Ovo06e4bDbq9nLRyp3ly
	PEMmBUUIyeZpjW7CsG5IspCZ/tIpKG/tZ2tAweGYc0d9JXSRmEmoDcIe
X-Gm-Gg: AZFdTZflZvwEKxsTJQsXvfDbOCy/kwatzk1s4nv9ymUPc5WleDwbZExyye/0P+DCmAU
	Sd+ZYLWWCM/UkIQlT+3GX/IypWhRKPZTuGRrYM0bbDgo/EVyd/i+86tQcB7KY6XpkVtezOnkmg4
	uHKddyAoW+WXUSbn2+cReTU+xoP/dsi31YDT1GnGA8xgJxiVb6zEZSd6CDM3kzZu3sxBwlKddU1
	de16nyzRx23LwhZR6nENXKSGSN0F8LA7hvAW8nPolnr8LhA9h5AblE97CVhnZCkWjo548GIHNXo
	KrEP648nt5jKvydq/qu8/t01ScaX+BLn6v+dPJUgbFeSEzEZKVN356iOexoWfqvrSOrTCFgq5+C
	D05Ru6NLSnrvgkl1V/OPs7VfrYPW5SMLjaIZRhwXuLlmB/EcVDPbrBYF/gHtZZAOQiYecPpl02V
	/z7H/Eezv3ejUNXAkn42FEYtZ96zyX3RcFyMSZMbgrRi6JetVTSx9z2i/YxaFMR8u+feyFd20BB
	FXpiTAjq61P1sHv+HKMur0Me2kGMvesWMkEqNLkDo4WGSaOIbebuwWOu8+QFPFntXne69F2RMWU
	/2g4c5I9Sj9SD8DE/kE5wsO7Ra11I0V4r01Vj2mSFCzr3dyDicNpJPqPA4si3petKUk=
X-Received: by 2002:a17:903:1a0c:b0:2f5:3da8:ddc3 with SMTP id d9443c01a7336-2f772110505mr126492825ad.3.1798367091117;
        Sun, 27 Dec 2026 02:24:51 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f749003e7fsm130262565ad.64.2026.12.27.02.24.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 02:24:50 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: Namjae Jeon <linkinjeon@kernel.org>,
	Steve French <smfrench@gmail.com>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	linux-cifs@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 3/3] ksmbd: avoid leaking ipc response on duplicate handle
Date: Sun, 27 Dec 2026 17:24:38 +0700
Message-Id: <20261227102438.177048-3-congnt264@gmail.com>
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

handle_response() unconditionally resets entry->response to NULL before
allocating a new response buffer. If a second netlink response with the
same handle arrives before ipc_msg_send_request() acquires
ipc_msg_table_lock and removes the entry from ipc_msg_table, the earlier
kvzalloc() buffer is overwritten without kvfree() and leaked.

entry.response is already initialized to NULL in ipc_msg_send_request().
Ignore duplicate responses once entry->response is populated.

Verified with kmemleak in QEMU: sending duplicate
KSMBD_EVENT_LOGIN_RESPONSE messages for the same handle leaks the
kvzalloc() buffer from handle_response() before the fix and reports
zero leaks after.

Fixes: 0626e6641f6b ("cifsd: add server handler for central processing and tranport layers")
Cc: stable@vger.kernel.org
Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
 fs/smb/server/transport_ipc.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/fs/smb/server/transport_ipc.c b/fs/smb/server/transport_ipc.c
index a819b831ec41..fcc2c974b33f 100644
--- a/fs/smb/server/transport_ipc.c
+++ b/fs/smb/server/transport_ipc.c
@@ -279,7 +279,8 @@ static int handle_response(int type, void *payload, size_t sz)
 		if (handle != entry->handle)
 			continue;
 
-		entry->response = NULL;
+		if (entry->response)
+			break;
 		/*
 		 * Response message type value should be equal to
 		 * request message type + 1.
-- 
2.25.1

