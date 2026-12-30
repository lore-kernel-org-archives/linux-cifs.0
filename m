Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798622113;
	b=MkIzqumk2k8Nc20C8tDwL2a1GXeqSqg91OlHrgbV6f050k3MgNTp8S5Tll1dqUyvGotk
	 sT/lpwcixgVL9RCY2ekBAk24itlf9CkQvOk06cXl7GCM6UU76Rfsg0X9+6pGZp4rW1gRt
	 jSHxYIBznH14gLbzqTLq3i5mPNH+WYG7QZc+vpAnwlN3iqNsx2EmFOI8T4N4POaHRrvPP
	 zJdDGz97SzLeduluNoz0+zdDeUuTZROjDJSSW8szumZNepSdYeuEwhv56MGma1WiZjuEa
	 iH1O/rPxwWg1C+ja9B/S0CnCIqOBD/Hy1DsED/W1a9x1aT5V+7O1HhvL+3YnU1K792w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798622113;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rl2+od7Frju3QcgYhhtm5UaBIuqoER0W6vaTy84T5yI=;
	b=xO8GYqJjPV21Rt+JcUxgyUNo4nWSy5W9pPcAA00qnBYYN6H9slH8DVVCz7MbYs3sCyPB
	 odx6v6IeesQO9EFEh1bHvaFepRaJZWkXNPA4glyb9HUI50z4VF1BV9Bt7/dSrXhud0QZj
	 cN+I+nPkG0P3HUlNukblOJkC2E7E7T+fVx+NTGXwmgQyGFiAYCkxfEQyzQY4HhyBuAbX/
	 /VkNlG1g/KL/QLYBxgsUcF9+VzIMqb2RpRCZngLYZ+pW91BnAw94B39Pg58gYXiEAOITa
	 RKKC2kId2OaJFdr5WyaABjPCURfQGNQa1LedpLXGtnFC7NTIGgQXht0bfEDQYC5Rw2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LAoZSMl1;
	arc=none smtp.remote-ip=74.125.229.138
Received: from mail-dl2-f10.google.com (mail-dl2-f10.google.com [74.125.229.138])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78126606A69A
	for <linux-cifs@vger.kernel.org>; Wed, 30 Dec 2026 09:15:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78126606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LAoZSMl1
Received: by mail-dl2-f10.google.com with SMTP id a92af1059eb24-1b56273f6d0so2382061c88.1
        for <linux-cifs@vger.kernel.org>; Wed, 30 Dec 2026 01:15:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798622112; x=1799226912; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rl2+od7Frju3QcgYhhtm5UaBIuqoER0W6vaTy84T5yI=;
        b=LAoZSMl1xlLO3V3CBT2OY6DiTt7UBkXECwvm/hXWXs3QtZ9paBUka+8540Evs0NXho
         73xeyN0FOvmKy5Y5WiHfe3qRBbisRdIzrS3g+rBjxDDnHpGYhh6h3CNH437ceaEokej1
         NMASRlRWyWgfIdHZbBB4DxBwsef8s2Kl7uzWzLd0g9xpOV7M0VX6WFP/2RpGPdKTqnXB
         AcQ5Dn6SbZ2NmbXyCPujgLEnhjUOW8dVbn/SntmYkPN6v7YkSM+HAFiCH/OKWtV//XMu
         VXGy63YNmBXM6DYovBdsC+l9E21BS5vyDXpU3AqD2XtDUrkLx0PZe3ItM6hSKzBFYqXH
         pqxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798622112; x=1799226912;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rl2+od7Frju3QcgYhhtm5UaBIuqoER0W6vaTy84T5yI=;
        b=gvmq+7RNmQV2RY6Jz+09+G0/GxDB1Za01PvXhdU83j4YFB7RfwtO0jLB++JwpeN11b
         NE7msV2KCc8awKZnafytUL5VN568qv7eCsq/Beflug37gATYqpOFXNyPHmUO2WEK8Vsv
         CgTFiV6dOeQv2Fnesd6EszyqfR25SHHN6o07OYnCSZJ72ub8P/vZ5pGIXjTskREnyKv9
         0H9lbJVAT05G5e4MYXoFOOVn97/pg4Gd3CghqWBmmDz+MuKyIXjocmyktvqvO5yPQmti
         rJoAtj5x7bxAmjTo/5t6J5ma9pA5oWqsTCN5OCuBzMkx7wETAuqyqIZw/LOgF66vMn05
         /8mA==
X-Forwarded-Encrypted: i=1; AL+hErGrVNyE1x7+NmUBv2sfKf0b/ZEbHsvSsoVnsj8YoaefWSPquzLA4nAvb7nX8vOUGevA0pHxrSZsCICb@vger.kernel.org
X-Gm-Message-State: AB4q+uGaYBGet4Qn5h1U151eozsEXvdFNSfDb7r4n+IcToVV1nJ6jDWj
	rxceV6fokraPaY40zJC/v6YfO4+dUVQGCazGceU8qb9n5K37/Aw4qR2J
X-Gm-Gg: AZFdTZf61Ikdxtz8zUGVXkHU95rg8h2ldaoH2b3ZBGGxfZHqIoqCnn7PZ6GlsVjTR6b
	xNJOzelK4bDSsDoOUCPSvyv1SvWXmFIPY43+y1vNuxJu+yx/R/R+SDkrkWWPxk3jJVdMmJmDanH
	hleXwgVGk4fLzpklf86+/N82O6FWB3H5Ozy+Eewvic2PxdfknSHEZoErj9NfFINemSC8dQuQ47G
	1bqgmUtHg2QuTPs5Jt2S/M1t8UHDY9mJ5p9Xi2sKZICGQuVVYTI2gK4DZyU3sX8HCKKQMfAUKGO
	ZLiuI5xIXc6wmUHgbGZZLhUFrr6i6G1ZNjVQdR2flnKbSt2G5Su2jhx7owit5mU1HaKl0w5Ornw
	JMmqQAktP33AUV2BStDPYpV08Nwn294XqHuZfcwxSBooT0arr5RWAI/SJnu4gKgA7MWdqohC/P7
	5ej/j51IA1a1LeM0eQbgjiriEoJ9yF3J6VwUuLK13Yh98TEnhcu7bbcX7yl4qJICtf9c5ESJqY/
	dkRS6sLiMdHTJr0D1pCVD25IctyGG672XnmUS6A9OyHrHLWajc6sUuVdoKbcxlE4kfFTjeQmOP6
	NKB6gPoIzZoc6qikvzjPwBc0oCHPhuGD1sY5S+pWcvOjPRL9Ss3cp0cUABxbnQZ4YCmAyRMAupI
	U9lJ2XWEhk8eUc9UvaVrLqrgc6Q/bjfCI2gFEOp2NMNvYMLw=
X-Received: by 2002:a05:7301:4195:b0:386:c6e4:5732 with SMTP id 5a478bee46e88-38b148089bdmr43900282eec.3.1798622112349;
        Wed, 30 Dec 2026 01:15:12 -0800 (PST)
Received: from localhost.localdomain (ec2-13-214-34-247.ap-southeast-1.compute.amazonaws.com. [13.214.34.247])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d2c04302asm51803170eec.13.2026.12.30.01.15.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 01:15:12 -0800 (PST)
From: Hang Nan <nanx95726@gmail.com>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Steve French <stfrench@microsoft.com>,
	Paulo Alcantara <pc@manguebit.org>,
	Stefan Metzmacher <metze@samba.org>,
	ChenXiaoSong <chenxiaosong@kylinos.cn>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	linux-cifs@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v6 2/4] ksmbd: deny sessions without negotiated encryption when mandatory
Date: Wed, 30 Dec 2026 17:14:36 +0800
Message-ID: <20261230091438.302297-3-nanx95726@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261230091438.302297-1-nanx95726@gmail.com>
References: <20261230091438.302297-1-nanx95726@gmail.com>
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

"smb3 encryption = mandatory" promises that clients which cannot
encrypt are denied access.  SMB2.0/2.1 have no transform header, and an
SMB 3.1.1 client can omit SMB2_ENCRYPTION_CAPABILITIES, leaving
conn->cipher_type zero.  In both cases smb3_encryption_negotiated() is
false and the session setup path let the client authenticate and use
non-encrypted shares in cleartext.

For SMB 3.0/3.0.2 the server can set the request capability bit when
mandatory encryption is configured even if the client did not advertise
SMB2_GLOBAL_CAP_ENCRYPTION.  Require the client capability as well so
those clients are rejected instead of being allowed to establish a
session that can only fail later.

Reject such sessions at setup when the global encryption requirement is
set.  This is an additional check; it covers the clients above instead
of relying only on the per-request enc_required check, which is armed
when a cipher was negotiated.

Fixes: e2f34481b24d ("cifsd: add server-side procedures for SMB3")
Fixes: 37ba7b005a7a ("ksmbd: set SMB2_SESSION_FLAG_ENCRYPT_DATA when enforcing data encryption for this share")
Signed-off-by: Hang Nan <nanx95726@gmail.com>
---
 fs/smb/server/smb2pdu.c | 20 +++++++++++++++++---
 1 file changed, 17 insertions(+), 3 deletions(-)

diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
index 4fb529600..88576bc60 100644
--- a/fs/smb/server/smb2pdu.c
+++ b/fs/smb/server/smb2pdu.c
@@ -1793,10 +1793,13 @@ bool smb3_encryption_negotiated(struct ksmbd_conn *conn)
 
 	/*
 	 * SMB 3.0 and 3.0.2 dialects use the SMB2_GLOBAL_CAP_ENCRYPTION flag.
-	 * SMB 3.1.1 uses the cipher_type field.
+	 * Both sides must have it: init_smb3_0*_server() sets the server
+	 * request bit when mandatory encryption is configured, even if the
+	 * client did not advertise support.  SMB 3.1.1 uses cipher_type.
 	 */
-	return (conn->vals->req_capabilities & SMB2_GLOBAL_CAP_ENCRYPTION) ||
-	    conn->cipher_type;
+	return ((conn->vals->req_capabilities & SMB2_GLOBAL_CAP_ENCRYPTION) &&
+		(conn->cli_cap & SMB2_GLOBAL_CAP_ENCRYPTION)) ||
+	       conn->cipher_type;
 }
 
 static __le32 decode_compress_ctxt(struct ksmbd_conn *conn,
@@ -2846,6 +2849,17 @@ int smb2_sess_setup(struct ksmbd_work *work)
 	rsp->SecurityBufferLength = 0;
 
 	ksmbd_conn_lock(conn);
+	/*
+	 * A client that did not negotiate a usable cipher cannot satisfy
+	 * mandatory encryption.  This covers SMB2.0/2.1 (no transform
+	 * header) and SMB 3.1.1 clients that omitted the encryption
+	 * capabilities context, leaving cipher_type zero.
+	 */
+	if ((server_conf.flags & KSMBD_GLOBAL_FLAG_SMB2_ENCRYPTION) &&
+	    !smb3_encryption_negotiated(conn)) {
+		rc = -EKEYREJECTED;
+		goto out_err;
+	}
 	if (!req->hdr.SessionId) {
 		/* Bound abandoned SessionId-zero authentication exchanges. */
 		if (ksmbd_too_many_session_setups(conn)) {
-- 
2.98.0

