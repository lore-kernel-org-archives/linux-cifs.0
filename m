Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796977260;
	b=ozcab82L2ZFhW2Ac39Vl0JNWISlDC9Q5IR52D/jVBRUg6juxdZGeUAeYHqoS2v0yKSUP
	 //1DhXAjr/idqn6c0iaeiGun3QQPGBKkBRHlNYZMXCHQ8nV7sMpBeTG0m6hugElBPBw8W
	 EXvw7LILiTXz7HjVwqg17iEFfrMdekXlwsRmfBl/ADLZ4fkQb+ZyCqqemwVUCAZlCyBmk
	 vtEyl53FO15EAGWQLFW8owY8gsBcqvfMYxRf3bu8DhJdd8o39gayw9fIiVcJ2dXi7oBl9
	 jFM67YwoNfa+Pva1laTNH8k9nHa1rE6vX5kK42vEcAKeKZ7zPx670meUfPvrcb1jLMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796977260;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6VWtzKxBdEMHBhoFn72HErvy3KnkWVnThUrZayW4s+0=;
	b=ljBLp6PlpZCNuZyOqG0mb3r9QYzIYO6B6lxv/U/zzvGmDNdjaDBNfeP0ZnCZ129Qx3Eh
	 Usc2hfFvcWWaQD8AHJXdu1wyXIN32WQWRJ4epWqweMMjCzgKYUwZW0RUeqiZzJiVRyEWW
	 HC20juZ4/3N6OQ+/aovnXnomf73jKpwFZ2V2Vrbth212RJjD86TdnzdJn1GaAwlrcPFkW
	 o31l9u7hAbfQtZkjK/ZztyQHcwkWiNNMmntSr4QhfSrvg+I9MhqsYMqe0EJfFY/gKcxwC
	 O8MqVodhhn1cb1/pSWYYfMFdpyeBEyC7RS5lsCBBfzOc+MDd/pTBosYENOj2KGNnEIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rootsys.at;
	spf=pass smtp.mailfrom=rootsys.at;
	dkim=pass header.d=rootsys.at header.i=@rootsys.at header.a=rsa-sha256 header.s=google header.b=PfjTXyBI;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE693606A329
	for <linux-cifs@vger.kernel.org>; Fri, 11 Dec 2026 08:20:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE693606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=rootsys.at
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rootsys.at
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rootsys.at header.i=@rootsys.at header.a=rsa-sha256 header.s=google header.b=PfjTXyBI
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-492f0a1b685so228145f8f.0
        for <linux-cifs@vger.kernel.org>; Fri, 11 Dec 2026 00:20:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=rootsys.at; s=google; t=1796977258; x=1797582058; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6VWtzKxBdEMHBhoFn72HErvy3KnkWVnThUrZayW4s+0=;
        b=PfjTXyBIgrJhpdorbhrnM0PwIc9+9Gc6dgqc1vMyXigd7W8zUznK/Cpnqk4PpFkWVd
         VBnEKuacQ0w04GUMAOdBFCENE5fvR2VzuIk8err5K33OSkGzN3My8SvSI70D1LnjZ8g0
         o324J4vgEL5VxnnjqNPZH/rxGBi4hYv37Zdw0j/c6Cjw6U9rq+Z/GN5IDktSNOt6ONAw
         XdF9gdeIhHLvgVh9XTjBXqqInJULahjsI853zpprvsyYYjmsarY7ahUHruHXsC6ynGSG
         haNCg2gy86TDvfj/uqqMCh+vlKOLDF3xyiW2LqSaWMkgNXqPvGcyKSAxdmedc5lmcm7C
         L2vw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796977258; x=1797582058;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6VWtzKxBdEMHBhoFn72HErvy3KnkWVnThUrZayW4s+0=;
        b=hKan4KV3p6g9qWaNtM5bJV2wDOHVCBMr0YvelEnSzSoaDCLWf7bBI3PMEHfZusKxu5
         v+rXrg/9Shh70OLKLBpNWgKuIFar7bKO2P0liuPPesh2Zmw75uah9ZgaJ6oQIoYrrOnt
         d/hCIdzk4f5bIuH/XE4+BeRU9/q8ygKY030w5j47m2+PtH6ZnJ0RSiBB0qQ5WTy3u5Zi
         UtMrhXjnGcpwSGTH57mpG6c/DDsAYD69IrnDDbPxJAvHTHHwi2i6Jpdw0ubTdse5Axtw
         +S5k0u75wGIHgjzHjAQ3HOw3+z1NGIH6u8/w4//M3AyLF5R1E0+6vynsH/NKkaOZhf/5
         9/Sg==
X-Forwarded-Encrypted: i=1; AL+hErHwIq40ZYwhh8D3CyxLKKH158OcCl056r/60VAqlyupxfPvktYuXV6+2nnrHgM6Arm3Uq7yj1XXWAjH@vger.kernel.org
X-Gm-Message-State: AB4q+uHNzjDUCofxlaOu4Mk5KvYJxd+UJlW6wnVnRwFi0os/cpewVh+y
	9oFMjf2zDQSdqceFimD4wWPFxMBuIxhlahl1tmc2Nh4BGWmstBLJBOBq5dDwkyo4i9r4
X-Gm-Gg: AZFdTZe+OKe7UQ7HixIfVODZ/LyXuOkk+3xyzcDi2d/58jXnwzUnaZWOfwsNj4QEcmE
	gN71OEMwThSxn5rJB6/dlLaD9lDXLEm60EY0hl5QDFW+wHVGuGp/vpZT93biLfSWpBtzd+ZyWoy
	tk1YWJIfselV3xazUg+7CYCbQ4Zkjeptsl2R3kUcSgvrl/0ZWaC453xFN0x5R1K4wzbKwWdHLsr
	xYwbuDcBmytbrrseR4fPU9Qx904YbR3EwxYirz1H8a/iPW92iga56K/kVMalVJo/YkKXwy4HBWE
	QlOzhTLTCIV1j6yUm8Qdzuk2d8ZyNrQHKwYy5Ts076YODQmwx27oT6UL90FhrGeLbtwPCJuUAWv
	1eMs3Vt6OJ8IPfeL0p8D8TrUFV1ZqsBY0Y6ebSv4dGcAPpCa4GrCk8ML9Rc1rOdf+3g2Syhn+Z/
	ZawFuTJe/v9vY0oYTv6JXKTSYXMrOwytt6x4mEE6u8B3QpVxTq4tIJsKPWffxLxiwUp91LOF6gy
	5TGejXqJ2QF6hDFRbjzizlGP76KxcOvop5YGglfdewNkW3x9wPqdoC8qKObjxqJxL/Z0Dmv1Di6
	f8TKeV2WTVxztNinCyi3ZicSCeWlCTt6J1sF+8z+X83+SlKyLlHayQ2G0WRK8A8xjCwhvh7vA/w
	YVK1roT8EfPU9Pg==
X-Received: by 2002:a05:6000:40cb:b0:493:d5f0:4e68 with SMTP id ffacd0b85a97d-4e33db0c061mr2862057f8f.36.1796977258430;
        Fri, 11 Dec 2026 00:20:58 -0800 (PST)
Received: from rootsys.at (clnet-p094-053.ikbnet.co.at. [83.175.94.53])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e34243ce3esm5301578f8f.39.2026.12.11.00.20.57
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 11 Dec 2026 00:20:58 -0800 (PST)
From: RootSys GmbH Research <team@rootsys.at>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Michail Andreas Michalopoulos <mike.michalo@gmail.com>,
	Ian Bridges <icb@fastmail.org>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>,
	linux-cifs@vger.kernel.org,
	RootSys GmbH Research <research@rootsys.at>
Subject: [PATCH v8 5/7] ksmbd: refuse a binding request without a SessionId
Date: Fri, 11 Dec 2026 09:20:50 +0100
Message-ID: <7be5583552afbf2c6ce4b43af17602fcf06eecd8.1796976892.git.research@rootsys.at>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <cover.1796976892.git.research@rootsys.at>
References: <cover.1796976892.git.research@rootsys.at>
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
index 0d8387c6727f..955f20d8a4bf 100644
--- a/fs/smb/server/smb2pdu.c
+++ b/fs/smb/server/smb2pdu.c
@@ -2466,8 +2466,7 @@ static int ntlm_authenticate(struct ksmbd_work *work,
 		sess->sign_required = true;
 	}
 
-	if (smb3_encryption_negotiated(conn) &&
-			!(req->Flags & SMB2_SESSION_REQ_FLAG_BINDING)) {
+	if (smb3_encryption_negotiated(conn) && !conn->binding) {
 		conn->ops->generate_encryptionkey(conn, sess);
 		sess->enc = true;
 		if (server_conf.flags & KSMBD_GLOBAL_FLAG_SMB2_ENCRYPTION)
@@ -2576,8 +2575,7 @@ static int krb5_authenticate(struct ksmbd_work *work,
 		sess->sign_required = true;
 	}
 
-	if (smb3_encryption_negotiated(conn) &&
-	    !(req->Flags & SMB2_SESSION_REQ_FLAG_BINDING)) {
+	if (smb3_encryption_negotiated(conn) && !conn->binding) {
 		conn->ops->generate_encryptionkey(conn, sess);
 		sess->enc = true;
 		if (server_conf.flags & KSMBD_GLOBAL_FLAG_SMB2_ENCRYPTION)
@@ -2709,6 +2707,15 @@ int smb2_sess_setup(struct ksmbd_work *work)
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

