Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798455324;
	b=wBll9xK/FyCv/XThHYGmtq348oHfmbUSIvw/clOvo8hC8Xp/4hscQXulGqnGSePugMtQ
	 r9vhOcx645gnW9VxDbg5F3ugLCf+r7KWI7u6kmICgBzsDIYg6x3wS8OiJRoCVTVCKDfc8
	 6D+yAIno63ZO6FW0PN/tY4MptmQnpcapW8RoByJkC86bjryS4iX/hZf3xd8bNjI7z6IBt
	 wGxCrG6MlfywnipD5+kAJUxTaQVyIUi9fT+6NphZbXcDcGQxDiZJq78od3uVUyRFE1AcE
	 AFeyUTsrYayprGvBnuohuaN3watJyLuwZHmKweNev2g4jJulA2uuo/C+CVgpM3kBqfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798455324;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=JpkhDUwU5X4F4cChWteC6oH6MNVJuqCKFUgYe2435vI=;
	b=CVH8UouxAuIclptkoCB0ZBNbboF3oCxF1dmtra2L0ezi4Q3aa1DfPrYx+IKHkB4nWSVm
	 WPG1VdIXz0ptrtCWQOls0EjSEh53l6WX+xEoMkXraqLS5s2GUcCewsIAjfAwN+j+bFUuS
	 uTTb2XhczYQrlQzZt8Qss0AIQ/DQvuFrxzQ56SZ+vjySTVXBKMZW4GBQpsa1ZyURWAHIh
	 LSSOZUue88vF+4yhfGCPuDpqt1GFu91gaxHa4kRlyt8erXhIBFHrJ++SUxCxQX0PG6HYR
	 sNKlfahAUSGDd+ynzfWUpo1usSHfN0uKfu+B1OG8K455c05H2QOj90Vf19+W5M9EfMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=raVqJFnO;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33050606A31F
	for <linux-cifs@vger.kernel.org>; Mon, 28 Dec 2026 10:55:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33050606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=raVqJFnO
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bd92ae9808so38036025e9.0
        for <linux-cifs@vger.kernel.org>; Mon, 28 Dec 2026 02:55:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798455321; x=1799060121; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=JpkhDUwU5X4F4cChWteC6oH6MNVJuqCKFUgYe2435vI=;
        b=raVqJFnOTlPJQACyc1/REBSR9LWd1I1pQXg3z7iS3F0HEhMw4sfkjkYFLqxHTQ1E86
         OveoRFJWaNhpZmwmeuOcLH3Y6gf6cQ/Ig/o0NrWKXwIgb+SBetW10Le6vJ9AXaptGNJ8
         4dfetpcU4pw8T02h+eMNM9snoO5c6+DkDH6e5mUWAaswYYh6V3+jUm4uOwUY23h/GJ/a
         8GdRZDMpCuVqDWJ/EDjZnI+fW0+wH+D3OtkGqZ36TmpgFqSTfq2JNXkUlmGs+anpL2ob
         G+Xil3vluye1DLhkPAgJ0BFo5t+M8oc9pGYVQoQGKFAO4ZflmwnM98NPMKpt2QYj5056
         k4tw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798455321; x=1799060121;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JpkhDUwU5X4F4cChWteC6oH6MNVJuqCKFUgYe2435vI=;
        b=rd9wltGeqi1t2K5mpHRs4eKbZn280luqQ5xEI4cyhFj6m7OkYZWs3whqXYctSY2LUr
         lFycFNmPs/PRLp62AmTGlHm8wyH/tSDX4bq+UV6uw/9oVBGcJU12mtR+8lrHklB7I2uH
         zPMKec3VnNaor+M2eCvODHpaKznG9e9MogAx9cdzBNR2Cu2CN4RN2vh8s/Qkclj9BL9F
         5jH/I50q7Rs3gFVKzGZLBcNvXIZISZHjJ7Jaoj/QR7WlvqqyAE88cng7Z893/LUhdg6l
         gf3s3lvvLbmlpzCv61BgvPrKnSiCxGbgXswSy1fZeMYP3Q9At305lEPBdo1wGc81COuu
         BJRA==
X-Forwarded-Encrypted: i=1; AL+hErF8FMlOrwk/yaZVLzmOydn26VWxLKg48kThQ1LWeVoV8QyePP9fLccn4VcuXyQUC8jkx7l4VDzCnrdE@vger.kernel.org
X-Gm-Message-State: AB4q+uE2TaibHCgoip0dBQJj+PAe2vEOgSsEknGzDOWM6sxn0t8Z6eR7
	9v31SsqBsqAkTctrRLZSqJLwgrUSgsFfPRTX/nNHm9DcfYo/HVvwH4/q
X-Gm-Gg: AZFdTZcUu9wRD3suvMgYRr/ZwHkNz7+3ymzAZgMg3GXBklLqCtzwIgzgv5gwu9b1RCj
	EIZjI5TSO4GD7BeLJgLYPhFHBnCKf7CRnF8Ee+TbaQKZKtuNMWN4rMbwX5yAumh/CakWcyXFxhz
	B2WYZU3Cxsgd+GBxFQSAyNPwl299Y7sIBKyaNhDQkEk34mSnWkMOtkgkJtBuyo24QhX8CJvObey
	gAPFgipRrA8AW7YrG3i3gWvF+HLCqwHbt3VNwzvkYZQB6fOtD/VQT6DZw5aLgctVB8XT2YOTgh1
	XVDXGLqLhzkhGZRbMEQntVDtS71v3e9Jpj/W3jLmT3paJiMA2SkOX1JMv9EhAxg/Uy0kFmrcviN
	JpAdfMrkvy9FyUBT7qXxXVyG4ruvaMMNLtF3G2SlK3H496IdoL+xQMgx/JN4jfwdn9hGszwpErM
	nt0IR6RXv/22KSALEZ+X42hjNo7B3k6X60QbZKC3tJn8U86xZi3uPhYbjQs9gxtedB2bZJa1eib
	xBa/WGkIMemwmAoDL3IjJ/4gCVUpr/UUCYmMhgRk6+JcpVctAjDO39Nwkegf0Zz+monY2ynX9wZ
	/78G+OJSglA2XXEZt0Qaf3zfwhNTX3JzL1z+eVT0l4fHi5eQHLPu59sbDR3ZyIjkOs/xk6F2v29
	snGmRl/2d0K6qIafmn5TIaKnSlwJBsMlHxyPFVFGUqjKvznx/0iXPnVhb/PhA4iH4BhY=
X-Received: by 2002:a05:600c:638e:b0:4bd:8006:aefb with SMTP id 5b1f17b1804b1-4bdcf8e49b7mr312830845e9.28.1798455321400;
        Mon, 28 Dec 2026 02:55:21 -0800 (PST)
Received: from localhost.localdomain ([2a02:587:981b:9a00:ddc5:829:3ef1:ea7f])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5d3a5f4sm654484105e9.15.2026.12.28.02.55.20
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 28 Dec 2026 02:55:21 -0800 (PST)
From: Michail Andreas Michalopoulos <mike.michalo@gmail.com>
To: linkinjeon@kernel.org
Cc: senozhatsky@chromium.org,
	tom@talpey.com,
	chenxiaosong@chenxiaosong.com,
	linux-cifs@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] ksmbd: do not queue the reply of a failed tree connect twice
Date: Mon, 28 Dec 2026 01:35:30 +0200
Message-ID: <20261227233530.85880-1-mike.michalo@gmail.com>
X-Mailer: git-send-email 2.56.0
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

smb2_tree_connect() adds a tree connect response to the iov of the work
even if it is going to fail. smb2_set_err_rsp() then adds the same buffer
once more as an error response, so the reply that is sent has two copies
of the SMB2 header.

Encryption works in place on the buffers of the iov. This one is encrypted
twice, and the client cannot decrypt the reply. If the reply is signed, the
signature covers both copies, and the client cannot verify it. For a share
that does not exist, smbclient reports NT_STATUS_DECRYPTION_FAILED or
NT_STATUS_ACCESS_DENIED instead of NT_STATUS_BAD_NETWORK_NAME.

Add the tree connect response only if the tree connect succeeds.

Fixes: e2b76ab8b5c9 ("ksmbd: add support for read compound")
Cc: stable@vger.kernel.org
Signed-off-by: Michail Andreas Michalopoulos <mike.michalo@gmail.com>
---
To reproduce it, connect to a share that does not exist:

  smbclient --client-protection=encrypt //server/nosuch -U user
  smbclient --client-protection=sign //server/nosuch -U user

Before: NT_STATUS_DECRYPTION_FAILED and NT_STATUS_ACCESS_DENIED
After:  NT_STATUS_BAD_NETWORK_NAME for both

Tested in a VM with smbclient and impacket. Not tested with a Windows client.

 fs/smb/server/smb2pdu.c | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
index 3d4045176db..8eef897583f 100644
--- a/fs/smb/server/smb2pdu.c
+++ b/fs/smb/server/smb2pdu.c
@@ -3346,13 +3346,15 @@ int smb2_tree_connect(struct ksmbd_work *work)
 		rsp->ShareFlags |=
 			cpu_to_le32(SMB2_SHAREFLAG_ENCRYPT_DATA);
 
-	rc = ksmbd_iov_pin_rsp(work, rsp, sizeof(struct smb2_tree_connect_rsp));
-	if (rc) {
-		if (status.ret == KSMBD_TREE_CONN_STATUS_OK) {
+	/* smb2_set_err_rsp() adds the response if the tree connect failed */
+	if (status.ret == KSMBD_TREE_CONN_STATUS_OK) {
+		rc = ksmbd_iov_pin_rsp(work, rsp,
+				       sizeof(struct smb2_tree_connect_rsp));
+		if (rc) {
 			ksmbd_tree_conn_disconnect(sess, status.tree_conn);
 			status.tree_conn = NULL;
+			status.ret = KSMBD_TREE_CONN_STATUS_NOMEM;
 		}
-		status.ret = KSMBD_TREE_CONN_STATUS_NOMEM;
 	}
 
 	if (!IS_ERR(treename))

base-commit: 77633aa6d1cdda99a1279d2697a6c525937a5b56
-- 
2.43.0

