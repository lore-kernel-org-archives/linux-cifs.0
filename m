Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798843672;
	b=ijpU4jjMYfeHNDaxHBYu0JTsVdRz0McQDkzAyXNFapJjIlyMMFX1VUJbVYyJF3HpowG+
	 3VygKnvszksbawt9qhApifxrvNNlc42WDygN2kpqivhlwcHHmUQCe78/WIsimpDTillcT
	 ISS4T5WEQXkRU3v2akFMmWyAS+cM9qcE8YwH1Ycirh9XeIcniJBUp7OZlN3VLYpPti7Y+
	 NMgqDDgj0RxBQWGaaffZPQUvJTBVm0YrU9UZjkS5XRE1GqSXYReBB0WTj7TqfirYcT65a
	 ZALT/eX9o0+Jcn3a6T1nhEXYxlfKsefQO3lgL0ZiYpBF+hZ5MqRbUeV9C0tIdXBMc2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798843672;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=pgbiyhDTs02n/t0rIh/huB6uO6Z4QFaota1ciQ1jwFw=;
	b=Kj7k02X3YFwPpVrfYNYCPNe5TmWeyNpu5ZNXMbhXpJ8Y/TXuG9qC2YBz0ZaiVW//41Jn
	 ylawL2TAiowd+U1n96CCHB0o5q3O25wl17tONPyiBVlD4gIlaSDGVRgLaTdPD2xzoadYY
	 XBBkllXZMGbYlbSm35zYOTC+EQH3CnhQO2VcLbBg8eytxQgT7jLm4ReVRLxNFJxSZi/P6
	 dzi3OJ136S3rydQobQHE0fHrF3dhHpUpXVXBmYttKOTYNn/Se8z3bYDIWQjhtVg6OvVLS
	 nofQ9aexD0PYvU3pubm6awttEn2ycYzveTEfsdzGfYLVplGoY3cIijlnDmM2bDRv/ng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n7Qp08Gl;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 012C7606A691
	for <linux-cifs@vger.kernel.org>; Fri,  1 Jan 2027 22:47:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 012C7606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n7Qp08Gl
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso235299eec.0
        for <linux-cifs@vger.kernel.org>; Fri, 01 Jan 2027 14:47:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798843671; x=1799448471; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=pgbiyhDTs02n/t0rIh/huB6uO6Z4QFaota1ciQ1jwFw=;
        b=n7Qp08GlXA3yfDPNbS5t+Ebo2w6ZSl9iBjqblKO+OqIP1JGeuXs7TZ0YwkeKL9Ye8K
         /LZvbaN8uk1IbxRNcqATgU8dP9rLHnbx1/mK13po1v9cCvBVZID0A7iniOvzsdc4WRe+
         q1S+A0v3wFMv7iUu2Plm3WZ5KrTRhy0M0a6v40v1DRTkfML28hlgLQVudVfC0NAOlBkT
         51lx2qpLgSIsoLXIy1/kF/oiwKYSasAFjWXOBrs0B+mcmEV5MAzWKoeZ3k5fuZ9KkNR/
         viGOp4du80CBcaNbQ80XSgyOEf5dCZfE6ewNlbpxycDM9RWMbfU9MLIFFANoQapFnBBm
         wKXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798843671; x=1799448471;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pgbiyhDTs02n/t0rIh/huB6uO6Z4QFaota1ciQ1jwFw=;
        b=EXIiFhGnL+04M1JC2mTJ9/tGaYGJgT21ynMMo5sOtU05d5VBe1hLcfraD1YPHniRhZ
         +NnT9a1gNhAn7kWPpNtwtT2T8zV6fbgPcOB7JBqDf6WBJGL7UX6bFdNvICu9r1KK0Wre
         H/gh+Ljx+l+9qNKlA8J58VV8YMHo3aVi5Pfm8WwiRFvdGa3gFj7cOGjnom8WaAVl0sZa
         EbfCOtE2hpwfgDkWBs5NVza8IxSBU1IxQIfE/FPWRRuT9KyiOBgF6JQ7QTV22QDSJGrD
         dT3ZYOkI+w/lFCBi7W0uwp4GrxeYZaC83xzWYZ3NHwqWIw9KeW5+tcl+3HdidO/f3irE
         E7gw==
X-Forwarded-Encrypted: i=1; AL+hErGoPKhM+n762z2Cgg6MUXjY/5OBm0SOE7mZMmfDMwfPCOOMyOX1NVla4/HgsQ2d09w6rAab62QBMVV5@vger.kernel.org
X-Gm-Message-State: AB4q+uHqyw+FGY+GNqRW4vA1FBzOpLhxLe+pRBiMt5FXwOG1n6AOUFxj
	EElLOahc7lgZ59K+EB2JlvkIbqBd05QuP/yKilLshptCbkbNXLdzZdtC
X-Gm-Gg: AZFdTZdtuxKGfeqy1x56g0/aJN8heKcgnFNDFbwkNiynnBHmtFPJX92jZaj5dusW/IV
	XqWMhohzBUA/SGIrLqtMuXNUOY57lGgP46mPAxXXi9hCabh0NLE2A+3tPZiLliSGkHzapCCvIe1
	YQlk/tJmR6noJTzeOs53x8FYbiDORyLU0EIPIbCS+OxGm29GSQnkS/NpCDUnbrxtjFuKYH1Fqmq
	oXyBFEsex0BF7FoZf5cmD5HyRfiK2O0LSasVu5CvEPV3NPrtU4XR4jGiO+avOGejwq9zsA5egI8
	im7kxv2+9CWx3w8jLWlwINqZSjKCwVl8Z18LwgWiUAgS64b+drD1Ij/BQOzQuYnlDpvGn+/53MI
	qkL7ffRa9nVl8jFUaAeRr6t7/9PXBunTyn4rkB56TFgxNLwz13AvzwE77HvqUNPGwl0cXI/FrhI
	8ITWRi1L9y7sqpd4/AmUTzHyadRPD1O/z47+vAYdx6cNeEOBS8v/uDRlWqAzcvM305kLJYPGlAs
	+K++Zc2hO0tZZ5KS/JllIoC6nhsbQqHMokd08V7MATT5ZMafJKT2BGszCUfRQovpAMs9JZRojTy
	qkn04M7qnLuL56XHazm6YVgzKySajm4UvXamaW0bxAx/5zpgNWUdY17ys9WUfBn47nkHS2vBOKQ
	cy250fjaFh8wNCsB99ks0v1SrrdUtdLpiJNzm1zR/uTI=
X-Received: by 2002:a05:7300:d0c:b0:381:1eb7:938e with SMTP id 5a478bee46e88-38b181e7711mr50971242eec.4.1798843671029;
        Fri, 01 Jan 2027 14:47:51 -0800 (PST)
Received: from DESKTOP-RER1FES (47-159-20-86.fdr01.glnd.ca.frontiernet.net. [47.159.20.86])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d1d542840sm82632893eec.20.2027.01.01.14.47.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 14:47:50 -0800 (PST)
From: Taylor Phuong <macncheesetay@gmail.com>
To: stable@vger.kernel.org
Cc: linkinjeon@kernel.org,
	senozhatsky@chromium.org,
	tom@talpey.com,
	chenxiaosong@chenxiaosong.com,
	gregkh@linuxfoundation.org,
	sashal@kernel.org,
	linux-cifs@vger.kernel.org
Subject: [PATCH 6.12.y v2] ksmbd: handle encrypted compressed requests
Date: Fri,  1 Jan 2027 14:46:24 -0800
Message-ID: <20270101224627.352445-2-macncheesetay@gmail.com>
X-Mailer: git-send-email 2.55.0.windows.2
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

From: Namjae Jeon <linkinjeon@kernel.org>

[ Upstream commit 6639b6928ba22dd6750ff3c6f6de77715cf46d50 ]

SMB3 permits a message to be compressed before it is encrypted. After
decrypting such a request, ksmbd must trim the AEAD tag using
OriginalMessageSize, decompress the nested compression transform, and
validate the resulting SMB2 PDU.

Share the decompression helper between the connection receive path and
the post-decryption work path so unencrypted and encrypted compressed
requests follow the same validation.

Fixes: a08de24c2b85 ("ksmbd: negotiate and decode SMB2 compression")
Signed-off-by: Namjae Jeon <linkinjeon@kernel.org>
[ Backport to 6.12.y: only take the check in __handle_ksmbd_work() that the
  decrypted payload is a complete SMB2 request. Drop the decompression and
  the length changes in smb3_decrypt_req() that go with it, because 6.12.y
  does not support SMB2 compression. Its smb3_decrypt_req() already refuses
  a payload that is smaller than an SMB2 header.

  6.12.y needs the check without compression too: ksmbd_verify_smb_message()
  accepts an SMB1 NEGOTIATE header without validating the message. Inside
  an encrypted message nothing refuses it, so it is handled as an SMB2
  request with unchecked offsets and lengths, and ksmbd reads past the
  request buffer.

  An AI tool was used to help make and test this backport. ]
Signed-off-by: Taylor Phuong <macncheesetay@gmail.com>
---
Changes in v2:
- Restore the original subject, commit message, author and Signed-off-by.
- Document what was left out or changed, and why.
- No functional change.

Tested on 6.12.124 with KASAN: requests that caused reports before are now
refused, and file sharing with smbclient and the kernel client works as
before.

 fs/smb/server/server.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/fs/smb/server/server.c b/fs/smb/server/server.c
index 11d5c33..25a2f3b 100644
--- a/fs/smb/server/server.c
+++ b/fs/smb/server/server.c
@@ -186,6 +186,14 @@ static void __handle_ksmbd_work(struct ksmbd_work *work,
 		}
 		work->encrypted = true;
 
+		/* The decrypted payload must now be a complete SMB2 request. */
+		if (((struct smb2_hdr *)smb_get_msg(work->request_buf))->ProtocolId !=
+			SMB2_PROTO_NUMBER ||
+		    get_rfc1002_len(work->request_buf) < sizeof(struct smb2_pdu)) {
+			ksmbd_conn_abort(conn);
+			return;
+		}
+
 		rc = ksmbd_check_transform_session(work, tr_sess_id);
 		if (rc < 0) {
 			ksmbd_conn_abort(conn);
