Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796973441;
	b=AK2W0OTXRAeLVKVMOy9S56DCYTRYV9hkM6ipBlpqVYe9uioFS7LacxRJxrpFEdYTJwxW
	 K4lY26SvDpjjWPEnCu7wWTVcvAuSEIlh91j43t2UQycLlpKvvV1c5ZGCGJ07OOQvIYzdb
	 SpsbZIjsSuV/ws9JJZzZrlGUc0NXB0leDVk7HujUYzHmctkLthMgcd6V/b5VQEpr4eZcx
	 L0xhoKgtYMKKZ8RijaK2BGj64Db3fdvhHr9hIyLp3d/cklMZwBJDW/HDsjK8Zpy83nBOM
	 Ohhf/Cmdntff8r1MB1wBHvuSG6MPKkMuf9udclUvfhUsF4e5E6tX5MS+SrPFtQCsUig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796973441;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=mteIU74QFBWIACRPc6h9nigIhTeev141PxbUqrZIa7c=;
	b=xSkc0b4zx5kIUJT8p64BOGM7SSqs+l5X7MzKHtLBdasTaqBHPAfrDbYAVeXF6z9ngTgu
	 7cymmvubdOXDsXOE5utuYKZnZOSog7vmSGRVS8ji6YUwy7UMdZbBrcpBD+4hdNfR4B+kU
	 G99VT5PsuC0L5RYwWLupn6botwzgZb83Rn/n+7alLd4g4Y51v7q6hpVTTi0OfCYChzX5d
	 4Wmuucrmm8z7tDZl64aTwl/LPFQwUiyQVUgr3yfkIxPGHhYKeWw1aKMN6yhcwWHqOjNRN
	 Uncvzj/EpSydYgJwoveV9e1K6aB9WrVAD/R4IZkbywLSWMAqwWWUhWa2d8xGGXz/QwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rootsys.at;
	spf=pass smtp.mailfrom=rootsys.at;
	dkim=pass header.d=rootsys.at header.i=@rootsys.at header.a=rsa-sha256 header.s=google header.b="F/sJYo2o";
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71BB1606A31A
	for <linux-cifs@vger.kernel.org>; Fri, 11 Dec 2026 07:17:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71BB1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=rootsys.at
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rootsys.at
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rootsys.at header.i=@rootsys.at header.a=rsa-sha256 header.s=google header.b=F/sJYo2o
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4deb7e5518aso382243f8f.2
        for <linux-cifs@vger.kernel.org>; Thu, 10 Dec 2026 23:17:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=rootsys.at; s=google; t=1796973440; x=1797578240; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mteIU74QFBWIACRPc6h9nigIhTeev141PxbUqrZIa7c=;
        b=F/sJYo2oy11i6Jw2O0kjfAbIfe5JE6dyBd66pHxDH2PIL1kiIH3wQrEJYaBAAzUcxH
         En+OfGfhzbWCCc9qpvQCZB59XtAEg3Tm7ZOdw4J56/oOa+vQGJFtFy1uHBDNMc2J0P61
         sjweKA7rnQHfFadMmY3toh9oTQTCuZbVEhog9cB1/KNyVA/sJYECW1a/YcsxKTE+hc4V
         Pdq5NmC8hKz/c0Rb4yvdXny3YpW3N32quwToa0E2bfs8nyR2NNM+0sTebzvfqlnQQ+UG
         qDbjpY3FudiicfqlMMrsJfkK5hbo7cF3ePaIpwTMTsUQ46vKVzR3d791hqQypOTr0Ady
         JDKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796973440; x=1797578240;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mteIU74QFBWIACRPc6h9nigIhTeev141PxbUqrZIa7c=;
        b=gbSHVy3muE7fDiUy0gnK9BO+OmNR5QkcuZtSxddMFbWJQ/Qx4/4qKD8XGKCIHLhyqn
         NNdLHJvywUj75svkCk0nUzbQfxRgxrPWhviiVV/BRFh1XmAn3NCV+x+pH8t4Muo51o5M
         0RrBjxb64Kv/2XMByB/LhkhuMHjlkuMlWJFM+qbvwGr4+r0BrgpvUEDx9Z2z4KI79aZ2
         zAzFxLc485sFxRqZlO0pVtM5CaH30oncNgL7mZWFVudfsqzmVFjGiGGrRzIkM391vb2n
         2Npu5vMrqL2c9bMl523csuzdkfYEJPuTx2PImwfYrjCDD/vuXHL/9O5wRHrdK4ehxla5
         jR4Q==
X-Forwarded-Encrypted: i=1; AL+hErFC/SoscTp3T8FQ+gd+k7VIMNi0Wiphwbutfci71PKwEU4xpk/IJbahN0rjR7f3W1rfs9qmAHcEDIq/@vger.kernel.org
X-Gm-Message-State: AB4q+uFLZ2Fhf0VOqti310Za49FfSR9fx6I/+UsUUwz5pf8vBreiELl4
	dL97Eisf1dTyapXFaT4BH272F/JVEZl6FFEmNemjDkcJNgjCrzYwU+tZmV/36aOlZsTY
X-Gm-Gg: AZFdTZf3mRIrkQhaReRhQVK39kP8XQ0wSnVAAp7IrzLzxw7Xxdu8pCyt+AFDmaZY4+8
	x92H1cPZ360j1bOdoWknIVL6sisG7lYuMegD8gW9bNCvhHyHgTp/D6TTxlMa2euCEpIetmn1EnR
	Tm78BpSXrAB8pXOE1fXrTcjZ1OhXib5aERuqWQDF1UdnyVH+IVX6OH08C5b+RUxKE2wwRAMDP3L
	iFxYmIi+qt88R7gGjLbbcKrnRW1ZZLE1DUb7Wp3klODTADetbvEzBlKU25ht/6YX3waQp1SUj2n
	0LIGBbB6MBZfy9w6EwQHEiKbGByq2rjqj7cHuYmkG2sLZ0Q5MIw2FyyFHpN83yyeNgwdIarOW7E
	nRXNCPNPsuUMcwOTOxAXX/l74gTJL2cGrPIC34c61LA1iLbVX2cqw0BRNnoQ94+fi2H2/o4l8Ed
	W0YvKUVdKZE54XhXUs79VNqAL6FTEEmGUCsN6UyM+8f3DUMwddpH5aL9KE68qZS+8eW8BJ+vPVJ
	rcTy0RhaTQJbPqUzlQsTIn0GFvurgaawzWz3AYePcpB2O3AEJmOHI8+UpNTG1vbVDlTRXtdoshN
	GOPAJea3TOADAcrq8kSA4ueWoNN39vwL7Lmv3t/ogljgpkIsbmT/OOWpfuh/abm98Qy4vI9j5xl
	vhm7RD6RlaUoApA==
X-Received: by 2002:adf:f70e:0:b0:48d:f99d:a0d3 with SMTP id ffacd0b85a97d-4e33f129159mr2205119f8f.46.1796973439811;
        Thu, 10 Dec 2026 23:17:19 -0800 (PST)
Received: from rootsys.at (clnet-p094-053.ikbnet.co.at. [83.175.94.53])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3418b1e7bsm3553941f8f.10.2026.12.10.23.17.19
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 10 Dec 2026 23:17:19 -0800 (PST)
From: RootSys GmbH Research <team@rootsys.at>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Michail Andreas Michalopoulos <mike.michalo@gmail.com>,
	Ian Bridges <icb@fastmail.org>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>,
	linux-cifs@vger.kernel.org,
	RootSys GmbH Research <research@rootsys.at>
Subject: [PATCH v7 5/7] ksmbd: refuse a binding request without a SessionId
Date: Fri, 11 Dec 2026 08:17:11 +0100
Message-ID: <1efd96c74855dde232bba729597b5c44115cf89f.1796893705.git.research@rootsys.at>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <cover.1796893705.git.research@rootsys.at>
References: <cover.1796893705.git.research@rootsys.at>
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

smb2_sess_setup() handles a SESSION_SETUP with SessionId 0 as the start
of a new session and clears conn->binding, whatever its Flags say. The
authentication paths, though, decide whether to derive encryption keys
from the request's SMB2_SESSION_REQ_FLAG_BINDING bit. A request with
SessionId 0 and that bit set therefore sets up a new session without
encryption keys: sess->enc stays false, and with "smb3 encryption =
mandatory" the response does not carry SMB2_SESSION_FLAG_ENCRYPT_DATA.
A client, or an attacker relaying a client's NTLM authentication, gets
a plaintext session from a server that requires encryption.

A binding request always names the session it binds to (MS-SMB2
3.2.4.2.3, 3.3.5.5). Fail one without a SessionId with
STATUS_INVALID_PARAMETER, as Samba does, and use conn->binding in
ntlm_authenticate() and krb5_authenticate(), which is what the rest of
both functions already looks at. A request with a SessionId and the
bit set either binds, with conn->binding set, or is refused before it
reaches them, with multichannel off too, by the binding checks in
smb2_sess_setup(); for those the switch changes nothing.

Found with AI-assisted code review and testing.

Fixes: f5a544e3bab7 ("ksmbd: add support for SMB3 multichannel")
Cc: stable@vger.kernel.org
Signed-off-by: RootSys GmbH Research <research@rootsys.at>
---
 fs/smb/server/smb2pdu.c | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
index a35f68d9361e..c1423783f48d 100644
--- a/fs/smb/server/smb2pdu.c
+++ b/fs/smb/server/smb2pdu.c
@@ -2467,8 +2467,7 @@ static int ntlm_authenticate(struct ksmbd_work *work,
 		sess->sign_required = true;
 	}
 
-	if (smb3_encryption_negotiated(conn) &&
-			!(req->Flags & SMB2_SESSION_REQ_FLAG_BINDING)) {
+	if (smb3_encryption_negotiated(conn) && !conn->binding) {
 		conn->ops->generate_encryptionkey(conn, sess);
 		sess->enc = true;
 		if (server_conf.flags & KSMBD_GLOBAL_FLAG_SMB2_ENCRYPTION)
@@ -2577,8 +2576,7 @@ static int krb5_authenticate(struct ksmbd_work *work,
 		sess->sign_required = true;
 	}
 
-	if (smb3_encryption_negotiated(conn) &&
-	    !(req->Flags & SMB2_SESSION_REQ_FLAG_BINDING)) {
+	if (smb3_encryption_negotiated(conn) && !conn->binding) {
 		conn->ops->generate_encryptionkey(conn, sess);
 		sess->enc = true;
 		if (server_conf.flags & KSMBD_GLOBAL_FLAG_SMB2_ENCRYPTION)
@@ -2710,6 +2708,15 @@ int smb2_sess_setup(struct ksmbd_work *work)
 	rsp->SecurityBufferLength = 0;
 
 	ksmbd_conn_lock(conn);
+	/*
+	 * A binding request names the session it binds to. Without one, the
+	 * request would set up a new session as if it were binding, skipping
+	 * the encryption setup.
+	 */
+	if (!req->hdr.SessionId && req->Flags & SMB2_SESSION_REQ_FLAG_BINDING) {
+		rc = -EINVAL;
+		goto out_err;
+	}
 	if (!req->hdr.SessionId) {
 		/* Bound abandoned SessionId-zero authentication exchanges. */
 		if (ksmbd_too_many_session_setups(conn)) {
-- 
2.43.0

