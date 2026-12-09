Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796804857;
	b=5HRVTgf+WB5V7ciO2nk3p2JRv7mcESMsTZ66XWl1zVODWUyQyNJEXnkDNgZ+1fKHLeh3
	 tLcS2ZCdswrf6rhmIeO1YUa9nFl0XO7N1TZVQ2iEdEtWNir52s9Kl3wn4sF9lSv7qY1CD
	 ZRrJiSpXO9lotqWjKwT1QGg3h/GYkSU00M+pa1Osctr7MAf8xvc13fLTycIg5v4z5Smho
	 QEFVcQLxDvlOkwYglDL3/UbCaQn/63j9zn/CUOJbvvkXlDZlN/crMkY/a6VinBRmx4f5k
	 o0dDrxOu/PnoR2Av0OM/VUCidFylheOtzEDFHI8jX98QwTAAwAWCqW1PtZstgT10Rlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796804857;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SKDJWGqdaaPUTW54hRvp5T5ighb3maPKTJbYj+0Gq6U=;
	b=N8OkSeYc7jShq0rEcfa157I4LAmeU5cCE9xMbV6mA0qHOaWIYxfDjVkMxW4Q1bccF2EJ
	 0y8Mj/iZ1phwVv0SejUVWdD86P+g6HxY9WhKVFLP33jCIKnTlgCynMpZiXqZQBkcbd2k3
	 ai5BdGO2AJa8c/CpWMp3wp6gCVwlG5L0pGElPGMaCe+gcb/37qPajFpq0rflEqsaHOUHy
	 WFJGqN9KpcDFDo64qTvTzmDO5ERLCY8RtO4EIqLoxXl0egqbmv5cXAFH7jzqtq1esEOcA
	 2FlZvoQ2uV0IZzvFU28ocUT6x7dBrTjqNKj4NoSsbJqpQQvGJnyvUoMS08hZXTYXKgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rootsys.at;
	spf=pass smtp.mailfrom=rootsys.at;
	dkim=pass header.d=rootsys.at header.i=@rootsys.at header.a=rsa-sha256 header.s=google header.b=k9+B2hwy;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80150606A33A
	for <linux-cifs@vger.kernel.org>; Wed,  9 Dec 2026 08:27:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80150606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=rootsys.at
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rootsys.at
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rootsys.at header.i=@rootsys.at header.a=rsa-sha256 header.s=google header.b=k9+B2hwy
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bb61185057so3687255e9.1
        for <linux-cifs@vger.kernel.org>; Wed, 09 Dec 2026 00:27:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=rootsys.at; s=google; t=1796804856; x=1797409656; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SKDJWGqdaaPUTW54hRvp5T5ighb3maPKTJbYj+0Gq6U=;
        b=k9+B2hwy9M7XEAkh89gIptrfF9Avq7lVAjYo3qzA2IJKCw3j9UX9eL5LRzlCzDSU/N
         i5HiwP26sqmeK8pD1fPdlNUuL/jefXy098KDcqyC4EsUYUsaZfClF+3tucGxdL397Gow
         C/hqdmTtkM7m7gfwxVT4RCjpJyCTSo23Jaxa0EectyL4jAua98WaHq9rHF6yNz6IobtV
         R1KndJjKEnVoesBp9pmO7zQyvht2304gdhHWMvwWHx1UOYXqP0+NheYk3l+xeZGtt5ld
         khLCtDU+/40oBwCN0l6yv9CuGv54XLPxn72WHx9WzqMAIlLEaMWftIEDUeWzbG4ibXwz
         MIrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796804856; x=1797409656;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SKDJWGqdaaPUTW54hRvp5T5ighb3maPKTJbYj+0Gq6U=;
        b=Nci3nDq413jCNW8qdmHFFZkA6bv1tN0y6CbpBSNUe/9K9YHvTnZRhdn1R2BHfPGSXE
         0d58LJ9ZY6lcQucsoGlnrUFjz8cJreE1fNVlKUKHU1rpbtXBqUaDtARCrfRl4nWBVpFZ
         8RJ8ksJZKST8qjulia6RI916dgevD8VHwUT5DroCQroDAaLo7pIyk/g508Pky7N6j8Kn
         J/UxtmKapWOS8MpLbxHHJL62gOrfWBjpwKtIl3PHboQvPxC7gwGXnBG1HgO5MTHr29VB
         8xpTyLCfI9Q/fKjLSvan41yiBHEf3d2/NI4kfwE97jA/w+VlnV8GGxdchteilKV/Jq0T
         lbQw==
X-Forwarded-Encrypted: i=1; AL+hErEmevnaZd6CSVVNswo+URpjScKZ/AK7gbLp/9HdTK8ZT427dvbWxAnmQFlFfotZcykhs4yA7A0ew7aN@vger.kernel.org
X-Gm-Message-State: APuU4Z8ummx9C4aQg9VkIBtVc7ACZJanoetaWOAohFSI+ZgMcHA0gfxp
	jd38LRIOaMHeIEJgKiA4cvubns/jzMjaabbJtFgNKYDY5GhPzzI9F0HyGisgpdFDIN5kFxOx0/H
	xHHfY4OG2
X-Gm-Gg: AZFdTZfAkLqO2gtqXGa6rxq1JHxCVVmfur29Ug+RswEj+zhHT9DBrF7gqzPfkdSFgJb
	lKtRtQQx9Mc4yZQG1nvbWFCGi3Q4I2iw1T+7uRnDJaRwerv+zxgFe+I0VECG4Qn1YC5+hUOacfD
	ae2CpWybQO0bnlKHyzQJY7YuoVAOk/S5nENqepYTAUZ+zQ5qdeZT5XnedZt9lc6zIKvwnU0tMwb
	HYku46B1OLaxUUXKJe7CKGBtfoPuTHh24F2rKLeXlrCJfZysul1Ph0uF3TgIq0z6lQwd6SF650P
	fcIa6Mqr3+RsLaVfEjtfDwDCmjRepGdvuqW9i7ryImOfNF0IvwsfdAP/GeHv2lDn+ERfba/zd/X
	W2ZQFtcpkghMMN6LXOKWeNdt0JkSzWY6An5KzYkswwYTMEDxLYXcUtUflmVlovsZiv7dg7Gf5G0
	0aHvRuhpj/NSs5sZ9+V109znQuk6M1u9pDZqODOxeq8pBco9bxWBVn0NpFclKgs9hGrW6Z4UDEA
	HUeIEmE2XLArN5tcCPXT3QJhsLrV5jkU3TxPHstqpcIS4yqQOSS422SCtgu41vuTGD//LyJZL4j
	fNJKDeckTsU/V/mciAnQe3geI5uzL0AnHV2r+s5mxRA08VpDAdXCBWiRV19KyqMHY24e
X-Received: by 2002:a05:600c:46d0:b0:4bb:c9f8:adc with SMTP id 5b1f17b1804b1-4bc0ecc56efmr42572485e9.1.1796804855980;
        Wed, 09 Dec 2026 00:27:35 -0800 (PST)
Received: from rootsys.at (clnet-p065-070.ikbnet.co.at. [83.175.65.70])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e031b150adsm4416037f8f.21.2026.12.09.00.27.35
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 09 Dec 2026 00:27:35 -0800 (PST)
From: RootSys GmbH Research <team@rootsys.at>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Michail Andreas Michalopoulos <mike.michalo@gmail.com>,
	Ian Bridges <icb@fastmail.org>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>,
	linux-cifs@vger.kernel.org,
	RootSys GmbH Research <research@rootsys.at>
Subject: [PATCH v4 6/7] ksmbd: refuse session setup without encryption when it is mandatory
Date: Wed,  9 Dec 2026 09:27:28 +0100
Message-ID: <5fdc2a1303bf51705cff3009706b89cb19c4e46d.1796796235.git.research@rootsys.at>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <cover.1796796235.git.research@rootsys.at>
References: <cover.1796796235.git.research@rootsys.at>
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

ksmbd.conf(5) documents "smb3 encryption = mandatory" as "clients that
do not support encryption will be denied access to all shares". The
kernel does not do that: KSMBD_GLOBAL_FLAG_SMB2_ENCRYPTION only makes
the server advertise the capability and set
SMB2_SESSION_FLAG_ENCRYPT_DATA on sessions that negotiated encryption.
A client that cannot encrypt (SMB 2.1, or SMB 3.1.1 without an
encryption context) gets an ordinary plaintext session and can use
every share. That includes an attacker relaying a victim's NTLM
authentication, who chooses the dialect and NEGOTIATE contexts itself.

MS-SMB2 3.3.5.5 stops such a client at SESSION_SETUP, before it
authenticates:

  If the server implements the SMB 3.x dialect family,
  Connection.Dialect does not belong to the SMB 3.x dialect family,
  EncryptData is TRUE, and RejectUnencryptedAccess is TRUE, the server
  MUST fail the request with STATUS_ACCESS_DENIED.

  If Connection.Dialect belongs to the SMB 3.x dialect family,
  EncryptData is TRUE, RejectUnencryptedAccess is TRUE, and
  Connection.ClientCapabilities does not include the
  SMB2_GLOBAL_CAP_ENCRYPTION bit, the server MUST fail the request with
  STATUS_ACCESS_DENIED.

Do the same: when encryption is mandatory, fail every SESSION_SETUP
with STATUS_ACCESS_DENIED on SMB 2.x, on SMB 3.0 and 3.0.2 when the
client's NEGOTIATE did not offer SMB2_GLOBAL_CAP_ENCRYPTION, and on SMB
3.1.1 when no common cipher was negotiated. smb3_encryption_negotiated()
does not tell this yet: init_smb3_0_server() and init_smb3_02_server()
set SMB2_GLOBAL_CAP_ENCRYPTION in the server's capabilities
unconditionally when encryption is mandatory, so it holds on SMB 3.0
and 3.0.2 whatever the client offered. Make it require the bit in the
client's capabilities as well. That changes its result only where the
server set the bit and the client did not, which is when encryption is
mandatory, and such a client now gets no session, so its other callers
(the NTLM SEAL flag, the session key setup and the share encryption
check) are not affected.

A guest session cannot be encrypted either: no session key comes out
of a guest login, and 3.3.5.5.3 derives encryption keys only for a
session that is neither anonymous nor guest. ksmbd still derived them,
from an all-zero session key, and replaced SMB2_SESSION_FLAG_IS_GUEST
with SMB2_SESSION_FLAG_ENCRYPT_DATA in the response. Fail a guest login
with STATUS_ACCESS_DENIED when encryption is mandatory, as Samba does.

Found with AI-assisted code review and testing.

Fixes: e2f34481b24d ("cifsd: add server-side procedures for SMB3")
Cc: stable@vger.kernel.org
Signed-off-by: RootSys GmbH Research <research@rootsys.at>
---
 fs/smb/server/smb2pdu.c | 26 ++++++++++++++++++++++----
 1 file changed, 22 insertions(+), 4 deletions(-)

diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
index 7f3997e61e52..e8d6570dcc16 100644
--- a/fs/smb/server/smb2pdu.c
+++ b/fs/smb/server/smb2pdu.c
@@ -1722,11 +1722,13 @@ bool smb3_encryption_negotiated(struct ksmbd_conn *conn)
 		return false;
 
 	/*
-	 * SMB 3.0 and 3.0.2 dialects use the SMB2_GLOBAL_CAP_ENCRYPTION flag.
-	 * SMB 3.1.1 uses the cipher_type field.
+	 * SMB 3.0 and 3.0.2 dialects use the SMB2_GLOBAL_CAP_ENCRYPTION flag,
+	 * which the server also sets when encryption is mandatory, so the
+	 * client must have offered it too. SMB 3.1.1 uses the cipher_type
+	 * field.
 	 */
-	return (conn->vals->req_capabilities & SMB2_GLOBAL_CAP_ENCRYPTION) ||
-	    conn->cipher_type;
+	return (conn->vals->req_capabilities & conn->cli_cap &
+		SMB2_GLOBAL_CAP_ENCRYPTION) || conn->cipher_type;
 }
 
 static __le32 decode_compress_ctxt(struct ksmbd_conn *conn,
@@ -2416,6 +2418,12 @@ static int ntlm_authenticate(struct ksmbd_work *work,
 	}
 
 	if (conn->binding == false && user_guest(sess->user)) {
+		/*
+		 * A guest session has no session key to derive encryption
+		 * keys from (MS-SMB2 3.3.5.5.3), so it cannot be encrypted.
+		 */
+		if (server_conf.flags & KSMBD_GLOBAL_FLAG_SMB2_ENCRYPTION)
+			return -EKEYREJECTED;
 		rsp->SessionFlags = SMB2_SESSION_FLAG_IS_GUEST_LE;
 	} else {
 		struct authenticate_message *authblob;
@@ -2693,6 +2701,16 @@ int smb2_sess_setup(struct ksmbd_work *work)
 	rsp->SecurityBufferLength = 0;
 
 	ksmbd_conn_lock(conn);
+	/*
+	 * MS-SMB2 3.3.5.5: when encryption is mandatory, a client that cannot
+	 * encrypt gets no session.
+	 */
+	if (server_conf.flags & KSMBD_GLOBAL_FLAG_SMB2_ENCRYPTION &&
+	    !smb3_encryption_negotiated(conn)) {
+		rc = -EKEYREJECTED;
+		goto out_err;
+	}
+
 	/*
 	 * A binding request names the session it binds to. Without one, the
 	 * request would set up a new session as if it were binding, skipping
-- 
2.43.0

