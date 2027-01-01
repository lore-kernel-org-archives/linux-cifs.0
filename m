Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798793982;
	b=ZIZGQM3gMrgnhJai1bbqOF9+S61OJY+w2DVGt5xTeW60ekB4KP6MJcZv3MD/43fJ8qai
	 0WRwYIo9u7a8Z9q3PPEtL5T/uONl4meO/XzMgc7QMcjz18CbwPPXm9ZV1N03Vsvbhh/5e
	 6pOryiTtPOpHq2+3M1uNZQhd01G8EukmWg9fzzHSzC0827gWZu3KTOjaEZ9Dhh2xsCUq6
	 nwsSQWKdGR2wQkw6X3JcNa36ZtK7LGKzirg8JC7H3dPJBwjBeBwdGFpyci5HJ+v88+At3
	 +MeZfZWWKGpJSbsSBt2U5iGUk63msbMGmpNP7vnxEPvPnYh2JSOrbVKFEJyfpCBbiug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798793982;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=tNL/vzfktSicrIckMFN3UJaG8i4J2L1J1TsB4aLqmjs=;
	b=G8UjZjdouJTEO+alnnlV7zFig8Z6+HRt3FxgDsaawbku+6R401LxbulrUMXTtex00Uor
	 EDQkywkL4HCpd//p4ngahMq9Itk6ksmfJl3SiXDzSBiYghTWJAH/Xll1uaYJ47VXhTrCA
	 h76wnPq/Lof0tvH4eoGt+s1QnELykvBivKf8EVEKL56INmjydh0noXFcL7xDniNPg9xhE
	 0gZX947RgvYZ9iS2Bh4Fvzop1xpI3AYZHVLWzltni2PNBiCGutD0GI/GUp7XY8HT4m7lb
	 SXDCZYZoNZGoZsv7fhgEDIL3Vvby9dqpttODRv4fpVnHX+Gv3DH/lLxaDr2DsBvjxKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kTCMMOP4;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B4D4606A684
	for <linux-cifs@vger.kernel.org>; Fri,  1 Jan 2027 08:59:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B4D4606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kTCMMOP4
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38acbc73b74so8307233eec.0
        for <linux-cifs@vger.kernel.org>; Fri, 01 Jan 2027 00:59:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798793981; x=1799398781; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=tNL/vzfktSicrIckMFN3UJaG8i4J2L1J1TsB4aLqmjs=;
        b=kTCMMOP4Oq+LO0+HI4VKEA7oetIAa3nxkjG2gaydCEPCRX80AFA1gt4ta5yxK1RUNw
         KT3QBS6Qd3iC6KDhNfnGPmacJbFOtTZf7FWTM6WGtazIvCjVEE/n01Cd5VcD/rOsjIkS
         d0T9Zs4oHMCn+S4D08qjSAZyUFvUQy4iyPPu/FI4o81Xq89N/xm+dDJt+DEQP8Uo4y8C
         JrFF+odisPQve7EnzpNvNt8Nw9pVv81rb8g/r+DXrm1RwqJU/BCw0L5y6pRmGILrT7kE
         lVlOoRszckY7WEX7XJXMbgUN034pAQo0X8PfS4iIDSM/pnaosSRivj89/SWNjcRpXr6Q
         n2+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798793981; x=1799398781;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tNL/vzfktSicrIckMFN3UJaG8i4J2L1J1TsB4aLqmjs=;
        b=Mr8AvHeIvwTQ242TudNmdRX7SnMcrpCXNT6ZXhSc7a8BtltYTOv2XKeODiLGpouTuC
         lON8asvyOL3T9G7L8y/lqMA+UVRUc6/d7kNTjzrtedMpjKXnMOLu+RgpBCYMGftZFNmz
         ZpH2q5Si0psh0qsKfWjz4XviYGka8b2NygftCOQDlOr2I7j5soHqkZmIPSXOXe1Nu7O+
         pI6aaic1dPRixAsrxu0/bdwfeR4SUEe+NYtGV7uxRNKeCrKLowEREbs7tCI2XoApWc56
         IctJ09ROnUN46Mo/BxZujj9vJAxhbttSbqi+eoovTgRTwi0rH0+TsKKPYCIg0RMKVixc
         nhKg==
X-Forwarded-Encrypted: i=1; AL+hErG82C63yjxZKdqx6LYdHwRGbLZMbjkovT8ego/R0OZWcvsAAIgcauN5CbiIvJCIYspM55oM2sk6LDd6@vger.kernel.org
X-Gm-Message-State: AB4q+uFi3MAoIgfJrDIaRFz7X0O3gu0NFujeJtMmYmnYNHuaIroGxCeh
	+ju0wxrYBagH5kG75q5Tf1HOKBfleGWRpRt2eCFo612zHPn/ZygRwANGFY9xFhbUk1I=
X-Gm-Gg: AZFdTZcUBU3QSXN8tI2Wnzs59TKuDW2yNWtWTaOEkdi7sSlUFmFzgGOUTIOgzl+TanH
	LxVAJZElpk+ybQC3falFQeYd8IiOMSAhd+XqN8gHc/UkjJz7NQNUQmNRjjR5/dapFHak9g9RqI8
	GY0nM4cqht4L0HmvOO+M3+5ZX7x9dH/ORWuirKkGBq5GZG6kM5dFYMP9X7R8GEhi4yL6N4fJ2ni
	IeF4La86vT/m9O5JhQKP1WqFvBfAqn30Gvmexyd2B4F0OBGvHwdxUKGk2Yfbn5V/yRstZCznqDT
	Gy4xuvkb8cCg9I4iV68G2JbNRplEidpIIU+wkAy6pRk12FKxM5hCQcA2ep1ylbi+FlbPVIRiMgM
	+ffZB5Afn/Wcae04sDA/zD3tl3wQ2eEjhtBOSxcoR8tkkDJK2DUGYlE8W3GcKfRuB1kfLId27aI
	kt85K28Fa8gEZgay8/flRf0VEXyK6Mtcwp3hD5K+YSz/Iu1hqL5tpB39pnEczVW+1ik1dOEKACB
	3ykLm2+kZ1O6FKZidHcx7lYUlhdg6ttf5A69/VLld9nySJTeTfceOEEI5yPXxvN7KbjFFbqigzN
	T+8PlQwNW5Meoup1gimhkXbY+kVdvnfRsflQiJK2lFl8L/AMfGYxsNmnUQmeg5i6E+3em8zIZRY
	NdThr4BDLDdgUwvIyyE8ffzDfY77AXelzSP49R6U5Pcc=
X-Received: by 2002:a05:7300:56a8:b0:38a:a7b2:5ee5 with SMTP id 5a478bee46e88-38ad4a6ed1dmr38573925eec.6.1798793981345;
        Fri, 01 Jan 2027 00:59:41 -0800 (PST)
Received: from DESKTOP-RER1FES (47-159-20-86.fdr01.glnd.ca.frontiernet.net. [47.159.20.86])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38da5a22b2csm4074623eec.24.2027.01.01.00.59.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 00:59:41 -0800 (PST)
From: Taylor Phuong <macncheesetay@gmail.com>
To: stable@vger.kernel.org
Cc: linkinjeon@kernel.org,
	senozhatsky@chromium.org,
	tom@talpey.com,
	chenxiaosong@chenxiaosong.com,
	gregkh@linuxfoundation.org,
	sashal@kernel.org,
	linux-cifs@vger.kernel.org
Subject: [PATCH 6.12.y] ksmbd: refuse encrypted messages that are not SMB2 requests
Date: Fri,  1 Jan 2027 00:59:15 -0800
Message-ID: <20270101085917.24795-2-macncheesetay@gmail.com>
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

[ Upstream commit 6639b6928ba22dd6750ff3c6f6de77715cf46d50 ]

ksmbd_verify_smb_message() accepts a message that starts with an SMB1
NEGOTIATE header without calling ksmbd_smb2_check_message(). On a
connection that is already negotiated, ksmbd_init_smb_server() refuses
such a message, but it only sees the outer header. If the SMB1 header is
inside an encrypted message, nothing refuses it after decryption. The
request is then dispatched as an SMB2 request, although its offsets and
lengths were never checked against the size of the message. The command
handlers rely on that check and read past the request buffer.

Close the connection unless the decrypted payload is a complete SMB2
request.

This is a partial backport. Upstream got the check in
commit 6639b6928ba2 ("ksmbd: handle encrypted compressed requests"),
whose changelog does not mention this problem. The rest of that commit
extends SMB2 compression, which this tree does not support.

The follow-up commit d00f935ad0f1 ("ksmbd: fix smb2_cancel()
use-after-free during request decompression") is not needed for this
backport. It fixes the part that replaces the request buffer, which is not
taken here.

An AI tool was used to help test and make this patch.

Fixes: e2f34481b24d ("cifsd: add server-side procedures for SMB3")
Signed-off-by: Taylor Phuong <macncheesetay@gmail.com>
---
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
