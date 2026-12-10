Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796890667;
	b=j4GVTuuwyIzUtKNqw7T804rC5iednn/XILvJFGnNYkUOy34kDc8/sQkN5j2AK9VGMaO1
	 Lqy8XlLwIYrZkCoF7Gb13eO7IJj6wmQFvenxqBQle+ywYVudij25yYPCZSC9XGguKjor1
	 kmVOtULRdyZIpXTURpMoQSSx7fR38XBTL0A+vTGBsA2P+FERH1y5r0AW7RdaqnGHhuowh
	 uOIZ7bB2d8Q7JgxKyuRUO85esJqVu1zFgNc1oM255zqAHT4u9+y7wqJvBa+Vsq2mCbuFz
	 h2Zg+3RFSZxl5mu9+PaGps5vbatwCQ2hFaRMBUoNgC2M9SA0Dkq7/CwDC269+1yddeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796890667;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VuZe209z1zw6/IrMRzEcpMjrohQD1UJivWy8PxYJuIk=;
	b=naQZKb4z1WWJUVpUPNuZ7HwIUQuhfs4DSpJzEfmwWUTCGxScWWlBGQSSfrJA58/8USGP
	 q3jf+k+xkyKxaOlmoJSbPDzn844j/aOdtg9yLIoMHVyyLYpTNfzFbyxbofBq0FmcsTIo1
	 0Iz2o3Bsf9MtoWXngVOTLCcPzMw14LR5N9l/DcIyHTomBc/H9LPa0iSGzsTskkaBem7gO
	 KpDFsX+7Y2m8ATT4V25SxkwZepovbq5o4jDxwgvqa0zADsc59Rdd2F6upDxSB77dwPbZa
	 CJSYPMzZaUWGg81VcW+IH5b5xOTwwiaEfYt/bl5/sy0l1unpz8pHOr2zNXkI5qhTrmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rootsys.at;
	spf=pass smtp.mailfrom=rootsys.at;
	dkim=pass header.d=rootsys.at header.i=@rootsys.at header.a=rsa-sha256 header.s=google header.b=DDUjSlgP;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAB02606A323
	for <linux-cifs@vger.kernel.org>; Thu, 10 Dec 2026 08:17:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AAB02606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=rootsys.at
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rootsys.at
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rootsys.at header.i=@rootsys.at header.a=rsa-sha256 header.s=google header.b=DDUjSlgP
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bb6057b333so8543435e9.3
        for <linux-cifs@vger.kernel.org>; Thu, 10 Dec 2026 00:17:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=rootsys.at; s=google; t=1796890665; x=1797495465; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VuZe209z1zw6/IrMRzEcpMjrohQD1UJivWy8PxYJuIk=;
        b=DDUjSlgP9De4i//PWjG/2zeBzpDRmTqI+DLVLEmcNJG22SQKTQ2/mFxM+yDyu8ThL7
         jSiHVFvjcyvNnYhDpmzN0cha/HsmU5fdqthetDrwqVG7R/Kqdg06wGcG9atVY6rdBeFg
         HwPkv1wd63cAfAdWCJSULXN/VB70SFWBRUzzcsGGfAHJF9P2U646RUKF7f3L8ihcvtAi
         7kSq+3GMO/YExG64aOmAdijhHICxBk+lvSH+K10wdqDOMleW4/OQa53TXr6NVql6mzXX
         b1mB5QqNiPEW06D9QxsEDHG+fDDZ21efrHcuJfyzLhq5GMCsNrb4DTSsdpdG1c2vgFqr
         i0Ew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796890665; x=1797495465;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VuZe209z1zw6/IrMRzEcpMjrohQD1UJivWy8PxYJuIk=;
        b=HHT1DIEhIRLpDyO4y/8srS5JmN+1LoGmNzTxih/f06+A1xkFZbdjxLL87WlWeTUJPl
         JwwwYgmLzCod5wU06LD2cNRU+WiGwjR1WCOFr249TYhDAoRaOR8BhYXeJSCDFfgBaDt8
         FKyWzTFEDqUM+BJ6dpyrTz7R244KY/ot4iu9BQbLPF4vCwJXc28XeZ8yWX9GoVedKiHh
         bY36cMfquavKcltyxthduo9um0Qfj95RUbQ/aj0fbScnlM5kZGkGz8kTtpi3JlJHdVp+
         VNgenyi9Ut1qVCRzN+SMUZeYaulWe5FUULV8iSOtlMxhHZZs/ajVpWm54I3LLPgObEWV
         UH7g==
X-Forwarded-Encrypted: i=1; AL+hErF9yVXirhlKoZGMcQkkBc2N28Izt4HmuB+1nr+OKsO+6wgm/YAqRHPFvbrOxBuai2mFQs2k4eJaHesi@vger.kernel.org
X-Gm-Message-State: APuU4Z/4BtglvO46rpdDfrroFKQNN9xqhbFW1GUp9vgQURHvdRAQ54T4
	xQfTQuFd5GwWLnrrrMlgD8ulfG+PIQoesSzFs2n+1/g5EYy8B1VE19hsJAXMCzpUYvMh
X-Gm-Gg: AZFdTZdZjnpu+HZ+UJhJ8UdzDKl4KYoWqi6LEwdAhRYJTQrUVEokxDIvi1y2tOygWfr
	VzpQKPZoMIxXZzt490IajxinnIChsAAJ4swW8bIDmUW1fsm50Wb6ITDENiEUIyf9bLp0Dy5/3Xz
	yhI/f0mzcQt14Qq+3jOTkRb8iYlTNV2Gx2I3W9yR5eK/Nw/LElVqYGSBdUD+EEN7ay0Lsnis08Q
	4a4+907BqrEh5DR58X0N0QDuZAN0qhX2tWkm8Wxmj7hjY8D4smPqVzhDXcTiguhEXAOjBBzIiLZ
	DyelNUH9OIlkJVY8jES8AVZ3wHJrswxlkH3bf11SzLAkC3qFbrh2Yqc719iDrQMw53NFnAZkRsn
	9HQ+9eE6gHj7SoHivwEUOwgKFIKdw/197wmlHndhpGUWMlelfT/8ulBW29a8Cx9zxf68k+FWL/4
	gMg7/D3Uin+REYPv5LsT7D2+qTlh1az8f75Kr/IdoCJDu/QCXOYrndFuCis6z7G5wnjmxZgtu0T
	qcRY9+lJDgCbHqHYL0L3Rj0CosNUzb7PvOfm9S7qwIiNegTSjSuwxtNUHzpWFw3quLEVGUqc2cF
	ltbzOXj5+wuwS4RxVar/CJtHeozlbJMmr1k3AJt6WiDxbDSCC+PjSNtUzhNBXoQXKogM
X-Received: by 2002:a05:600c:8b4c:b0:4bb:b7a7:8377 with SMTP id 5b1f17b1804b1-4bc0ed5b4f8mr101218265e9.32.1796890665132;
        Thu, 10 Dec 2026 00:17:45 -0800 (PST)
Received: from rootsys.at (clnet-p065-070.ikbnet.co.at. [83.175.65.70])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e167dce64dsm6244001f8f.15.2026.12.10.00.17.44
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 10 Dec 2026 00:17:44 -0800 (PST)
From: RootSys GmbH Research <team@rootsys.at>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Michail Andreas Michalopoulos <mike.michalo@gmail.com>,
	Ian Bridges <icb@fastmail.org>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>,
	linux-cifs@vger.kernel.org,
	RootSys GmbH Research <research@rootsys.at>
Subject: [PATCH v6 5/7] ksmbd: refuse a binding request without a SessionId
Date: Thu, 10 Dec 2026 09:17:37 +0100
Message-ID: <f47df1153ac488417f8ff5769ddc9056b03d88c5.1796889999.git.research@rootsys.at>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <cover.1796889999.git.research@rootsys.at>
References: <cover.1796889999.git.research@rootsys.at>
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
index ed303529116c..c08e4ed0e3b0 100644
--- a/fs/smb/server/smb2pdu.c
+++ b/fs/smb/server/smb2pdu.c
@@ -2468,8 +2468,7 @@ static int ntlm_authenticate(struct ksmbd_work *work,
 		sess->sign_required = true;
 	}
 
-	if (smb3_encryption_negotiated(conn) &&
-			!(req->Flags & SMB2_SESSION_REQ_FLAG_BINDING)) {
+	if (smb3_encryption_negotiated(conn) && !conn->binding) {
 		conn->ops->generate_encryptionkey(conn, sess);
 		sess->enc = true;
 		if (server_conf.flags & KSMBD_GLOBAL_FLAG_SMB2_ENCRYPTION)
@@ -2578,8 +2577,7 @@ static int krb5_authenticate(struct ksmbd_work *work,
 		sess->sign_required = true;
 	}
 
-	if (smb3_encryption_negotiated(conn) &&
-	    !(req->Flags & SMB2_SESSION_REQ_FLAG_BINDING)) {
+	if (smb3_encryption_negotiated(conn) && !conn->binding) {
 		conn->ops->generate_encryptionkey(conn, sess);
 		sess->enc = true;
 		if (server_conf.flags & KSMBD_GLOBAL_FLAG_SMB2_ENCRYPTION)
@@ -2711,6 +2709,15 @@ int smb2_sess_setup(struct ksmbd_work *work)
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

