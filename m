Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796977258;
	b=senJgO2OL8eQY+3X2LOFwUFw1k28irgF7lYdnN/miOlNnDoapL7PVkZqGfP01iX6b97A
	 eFLbXPnqdK0js+uH3uL/HaTF3QSbcHD7DBt/V1RGs2AcF3rvfRzmR6ot/6oT7JwnPiJzk
	 rmlJnx+P3un1KuKLyS2UyhmbTS34FxM9EJg+iFE9dhlnqkXQg4bIfupJC1C8UCb9naYEN
	 LIEXa90/atncK816xAs1JpcnrOnwo+ZrljwoR3gK5bQ1wOdkKHNFgqz0UOQUn/6ieuYfs
	 VEoaSQEuXDu7O096QiQ0ruz39Wsziq9SehkzcyzLbtrOh/OYoTAI0dMZuZUA1W362QA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796977258;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hs5gNxJ7BvqNN02O8F/B+KX9UNqzj2Aa9oy8zSvK7jc=;
	b=R3qGf0VL4a2jHSsySysYjtFFB7S+oWUZuDrVdtxmJxw8VoXP5NYESM+18TKjUHGjWaRk
	 O5LjaFAT5e7/1rB2EPeMZ6kjYjA0JvTWEtj91wuswk0T+NQDmiRYerN75FEpLcf1Wq1z2
	 CT27CVZXDJCKyeRVNyW59b/HZcYZrjoScAwnDVvUqq0lolPFW5z/pWrk9JSRsZPUD6mU5
	 oyIEkigL82Hw25clcb8YbAZQrzF0kbeHylvarzZ0FDKo/cpLQ3ciUGVe6yYE94QpW9ANC
	 xTCdGdg8M+d55fP9+ueqFgxvd5RsiDpB0I3Oo8ooZswLwtgzhs2l7EOpTY/OqAr2pZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rootsys.at;
	spf=pass smtp.mailfrom=rootsys.at;
	dkim=pass header.d=rootsys.at header.i=@rootsys.at header.a=rsa-sha256 header.s=google header.b=vuKbN5pb;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DD92606A327
	for <linux-cifs@vger.kernel.org>; Fri, 11 Dec 2026 08:20:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6DD92606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=rootsys.at
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rootsys.at
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rootsys.at header.i=@rootsys.at header.a=rsa-sha256 header.s=google header.b=vuKbN5pb
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-498f5fa5103so330050f8f.2
        for <linux-cifs@vger.kernel.org>; Fri, 11 Dec 2026 00:20:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=rootsys.at; s=google; t=1796977257; x=1797582057; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hs5gNxJ7BvqNN02O8F/B+KX9UNqzj2Aa9oy8zSvK7jc=;
        b=vuKbN5pbSieZKw1/+FyNR5A2kEzn7fkV268IGfnTFYS6LgwC+U25H7DJwl8hN7KxiT
         3I2fKqmV5LgAi48YMmF4DQxdGSXTXv16khPN4OUvftBrG8ncMSyGilov4MPEWPSUW1Eb
         U/8vnGjovGBsDtZB8iwpwjzbOstPIqy9CpwW97whUXjUIut0xreCVI7dB9Gnt4p0lEQ3
         ar19hYOVTAIyklYo4qxQ5dj6kUhoFhYLQGmeAenW8Sva0UY8Fbmu3R63CiHZEmyHqoWT
         FBOs1orrl5o4AeX92qXYd5rZPBqCtwVEnXBt5AS3+bybQJhDMjAhAnK0y/hsLStjORM1
         Z5ug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796977257; x=1797582057;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hs5gNxJ7BvqNN02O8F/B+KX9UNqzj2Aa9oy8zSvK7jc=;
        b=mcyOEO8qEaxr1kbNbPFdDEwxXNXkiJcBeL2RULzDdE7/3Krcmrc6vaoQeSrj39rv5i
         tEmJLkvK39GV1pLlyB5Ycw2VlSjr0AERm21msabYFCDyui01obbK6bgI7UMF+8L41MKT
         WhFh8Dy1OMUpoYt5+68LvbHMg++LFgDvuaFlgwU9h6Ia7mo/3XXqT4Yr9HXFNBROMa/5
         miDHeeqBjzWg39zmbO/R08GQDG5QEu0gfvRkr9vuzCeIKyJahmzUNSUTtvBxcmudqttx
         Ewlfwru1PwMkXfvTpRLmw8NGbcq2SNTdbdC2mRgV/fG4w2K4Rmbtk3X13+oTp6/csIJp
         hFeA==
X-Forwarded-Encrypted: i=1; AL+hErFbEt5a3KivpUCtzEiKt15EDy6sJyXnhF/zBzJmi1thPf6hFBLjF5OAyQE+rYwVWQgqifjenCMz0OzP@vger.kernel.org
X-Gm-Message-State: AB4q+uHzzKsq6aIm/wkv9tdcONsn32v3oR2PkdbpZ9fzFWlRh4xhWniq
	4DXZ2dQ1CO+BE1d19P15CEAhj1pDEiZO774n9rccKvTAc7ETJsbTziTPeg2mVA8U+DEtqaXPuB5
	rNi/ktgXH
X-Gm-Gg: AZFdTZf/RSXp+YRRcnD5BiRf0Oeo6E9jr8U6JbOSLsSqAqrmXxtGt374dP2MSo/iMww
	miy+3DJo8gJFwxdkk4o3wiG6lAKqluVN+JjCHKWy2DIMNHstoOymIAAYv8gVIqv4qb+hU4BSsoJ
	/VALYzImvI1IASsX0uqSjFB1jwp3J0fn8m0dM/IxJnAlo5POxJBoe5pTBiaPX6ZydshXxA+/hrz
	bWPgJ9Qi43odet595dXARlJ4M3xyZwqmwnTjGP+JLzXZ0nXtnbqDcKr59axd7h22j2xg6+I/073
	fHRgTKsirNtRpHvOghMxWiqaNLx3iibBKRHDU8zHem+7p8CSuYxil5cDVsVDvmjDuzknFgl5ezl
	QRSSFYXO19vKZTYPwPiaybxz7bFjvI9h7tCTlHxGv3FFr89rWqBVXt3UJLa2ajD5ZttyMW3bSwG
	sb2PmPE7fd/i12jl04tsCIUSioasnNwCH4AgD0kO4xPtg3tGRc6MbG8qJPlyV06TDyR3JQUyMZ8
	t2rR5+u810tMDEv5Yzgwiczy2S7igEYodkC9TGb6yC+izG0naJlNfuunVyRhGC2apx1Ffst9hhA
	4KlQrp3wz/rY5ZMFEcYgusjSILLO+CGX+htCa2jWDy+fIQqw+i06XS4k8dqgP2OuBHsSLAVprjx
	5wwkCMUi5OXJ4/g==
X-Received: by 2002:a05:6000:2482:b0:4a8:a1fe:ea94 with SMTP id ffacd0b85a97d-4e33abe66d3mr2976208f8f.3.1796977256862;
        Fri, 11 Dec 2026 00:20:56 -0800 (PST)
Received: from rootsys.at (clnet-p094-053.ikbnet.co.at. [83.175.94.53])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e34243ce3esm5301578f8f.39.2026.12.11.00.20.56
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 11 Dec 2026 00:20:56 -0800 (PST)
From: RootSys GmbH Research <team@rootsys.at>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Michail Andreas Michalopoulos <mike.michalo@gmail.com>,
	Ian Bridges <icb@fastmail.org>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>,
	linux-cifs@vger.kernel.org,
	RootSys GmbH Research <research@rootsys.at>
Subject: [PATCH v8 3/7] ksmbd: treat a request as encrypted only for the session that encrypted it
Date: Fri, 11 Dec 2026 09:20:48 +0100
Message-ID: <272125caa30a17a4e28bc9802bb33d377fdda908.1796976892.git.research@rootsys.at>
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

A compound in a transform is decrypted with the key of the session named
in the transform header, and ksmbd_check_transform_session() makes the
first and every unrelated operation name that session. A related
operation goes on in the session of the operation before it, so after a
related SESSION_SETUP that authenticates another session, the rest of the
compound runs in that session although its key never protected them.

The signing check in __process_request() and the share encryption check
in __handle_ksmbd_work() accept any request with work->encrypted set, so
they accept these. A client with a session of its own can thus relay
another user's NTLM authentication in such a compound and act as that
user on a share that requires encryption or with signing required, which
both settings exist to prevent.

Accept an encrypted request in place of a signed one only if it was
encrypted with the key of the session it runs in, as
smb2_sess_encrypted_req() already checks for a reauthentication, and
export that helper for server.c.

smb2_sess_encrypted_req() compares the SessionId of the first header
with the id of the session, which is not enough within one compound: a
LOGOFF and a failing SESSION_SETUP can release the id of the session
that encrypted the compound, and a later related SESSION_SETUP can give
it to another session, whose requests then pass. Keep the reference to
the session whose key decrypted the request in the work and compare
that session instead. Drop it with work->sess, before the response is
sent, so that a LOGOFF in the compound has released the session, and
with it the session slot of the connection, by the time the client
sees the response.

The response to an encrypted request was encrypted only if work->sess
had sess->enc set, and with the key and nonce counter of work->sess,
while the transform header names the session of the first operation. A
related SESSION_SETUP later in the compound changes work->sess: after
one that starts a new session, which has no keys yet, the whole
response, including what the operations before it read in the first
session, was sent in plaintext. Encrypt the response, and interim
responses, with work->tr_sess instead.

Found with AI-assisted code review and testing.

Fixes: 2bebf2470af1 ("ksmbd: enforce signing required by the session")
Fixes: 50a400cff59f ("ksmbd: add per-share SMB3 encryption enforcement")
Fixes: 4e23a40e3e69 ("ksmbd: use the channel signing key for session setup on a bound channel")
Cc: stable@vger.kernel.org # 7.2.x: 4e23a40e3e69: ksmbd: use the channel signing key for session setup on a bound channel
Cc: stable@vger.kernel.org # 7.2.x
Signed-off-by: RootSys GmbH Research <research@rootsys.at>
---
 fs/smb/server/auth.c       |  4 ++--
 fs/smb/server/ksmbd_work.h |  2 ++
 fs/smb/server/server.c     | 24 +++++++++++++++++++-----
 fs/smb/server/smb2pdu.c    | 27 +++++++++++++--------------
 fs/smb/server/smb2pdu.h    |  2 ++
 5 files changed, 38 insertions(+), 21 deletions(-)

diff --git a/fs/smb/server/auth.c b/fs/smb/server/auth.c
index 9c143ac43042..f61dd5834868 100644
--- a/fs/smb/server/auth.c
+++ b/fs/smb/server/auth.c
@@ -789,7 +789,7 @@ static int ksmbd_get_encryption_key(struct ksmbd_work *work, __u64 ses_id,
 	u8 *ses_enc_key;
 
 	if (enc)
-		sess = work->sess;
+		sess = work->tr_sess;
 	else {
 		/*
 		 * A previous-session replacement leaves the old encryption key in
@@ -817,7 +817,7 @@ static int ksmbd_get_encryption_key(struct ksmbd_work *work, __u64 ses_id,
 		sess->smb3decryptionkey;
 	memcpy(key, ses_enc_key, SMB3_ENC_DEC_KEY_SIZE);
 	if (!enc)
-		ksmbd_user_session_put(sess);
+		work->tr_sess = sess;
 
 	return 0;
 }
diff --git a/fs/smb/server/ksmbd_work.h b/fs/smb/server/ksmbd_work.h
index ef9fd66f3f7f..44dda5d1bf51 100644
--- a/fs/smb/server/ksmbd_work.h
+++ b/fs/smb/server/ksmbd_work.h
@@ -35,6 +35,8 @@ struct ksmbd_work {
 	struct ksmbd_conn               *conn;
 	struct ksmbd_session            *sess;
 	struct ksmbd_tree_connect       *tcon;
+	/* Session whose key decrypted the request, held until it is handled */
+	struct ksmbd_session            *tr_sess;
 
 	/* Pointer to received SMB header */
 	void                            *request_buf;
diff --git a/fs/smb/server/server.c b/fs/smb/server/server.c
index a376e2bed59b..fe85dc5e7fd6 100644
--- a/fs/smb/server/server.c
+++ b/fs/smb/server/server.c
@@ -203,8 +203,8 @@ static int __process_request(struct ksmbd_work *work, struct ksmbd_conn *conn,
 	}
 
 	signed_req = conn->ops->is_sign_req && conn->ops->is_sign_req(work, command);
-	if (work->sess && work->sess->sign && !work->encrypted &&
-	    !signed_req) {
+	if (work->sess && work->sess->sign &&
+	    !smb2_sess_encrypted_req(work, work->sess) && !signed_req) {
 		conn->ops->set_rsp_status(work, STATUS_ACCESS_DENIED);
 		return SERVER_HANDLER_ABORT;
 	}
@@ -382,7 +382,7 @@ static void __handle_ksmbd_work(struct ksmbd_work *work,
 				if (work->tcon &&
 				    test_share_config_flag(work->tcon->share_conf,
 							   KSMBD_SHARE_FLAG_ENCRYPT_DATA) &&
-				    !work->encrypted) {
+				    !smb2_sess_encrypted_req(work, work->sess)) {
 					conn->ops->set_rsp_status(work,
 								  STATUS_ACCESS_DENIED);
 					goto send;
@@ -475,14 +475,26 @@ static void __handle_ksmbd_work(struct ksmbd_work *work,
 		if (rc < 0)
 			ksmbd_debug(CONN, "Failed to compress response: %d\n", rc);
 	}
-	if (work->sess && work->sess->enc && work->encrypted &&
-	    conn->ops->encrypt_resp) {
+	/*
+	 * Encrypt the response with the key of the session that encrypted
+	 * the request, which the transform header names. A SESSION_SETUP
+	 * later in the compound may have changed work->sess.
+	 */
+	if (work->encrypted && work->tr_sess && conn->ops->encrypt_resp) {
 		rc = conn->ops->encrypt_resp(work);
 		if (rc < 0)
 			conn->ops->set_rsp_status(work, STATUS_DATA_ERROR);
 	}
 	if (work->sess)
 		ksmbd_user_session_put(work->sess);
+	/*
+	 * Drop the session that decrypted the request before the response
+	 * is sent, so that a LOGOFF has released the session by then.
+	 */
+	if (work->tr_sess) {
+		ksmbd_user_session_put(work->tr_sess);
+		work->tr_sess = NULL;
+	}
 
 	ksmbd_conn_write(work);
 }
@@ -501,6 +513,8 @@ static void handle_ksmbd_work(struct work_struct *wk)
 	atomic64_inc(&conn->stats.request_served);
 
 	__handle_ksmbd_work(work, conn);
+	if (work->tr_sess)
+		ksmbd_user_session_put(work->tr_sess);
 
 	ksmbd_conn_try_dequeue_request(work);
 	ksmbd_free_work_struct(work);
diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
index 38ef980fcfe8..151b3832e9a4 100644
--- a/fs/smb/server/smb2pdu.c
+++ b/fs/smb/server/smb2pdu.c
@@ -1289,11 +1289,10 @@ static int smb2_send_interim_work(struct ksmbd_work *in_work,
 	int err = 0;
 
 	in_work->encrypted = work->encrypted;
-	if (work->encrypted && work->sess && work->sess->enc &&
-	    work->conn->ops->encrypt_resp) {
-		in_work->sess = work->sess;
+	if (work->encrypted && work->tr_sess && work->conn->ops->encrypt_resp) {
+		in_work->tr_sess = work->tr_sess;
 		err = work->conn->ops->encrypt_resp(in_work);
-		in_work->sess = NULL;
+		in_work->tr_sess = NULL;
 	}
 	if (err)
 		return err;
@@ -2652,17 +2651,17 @@ static bool smb2_sess_needs_protection(struct ksmbd_session *sess)
 
 /*
  * Was the request encrypted with this session's key? It was decrypted
- * with the key of the session in the transform header, which
- * ksmbd_check_transform_session() matched with the first header. A
- * related operation later in the compound may name another session.
+ * with the key of work->tr_sess, the session in the transform header,
+ * which ksmbd_check_transform_session() matched with the first header. A
+ * related operation later in the compound may name another session, such
+ * as one that a SESSION_SETUP earlier in the compound has authenticated.
+ * Compare the sessions, not their SessionIds: a LOGOFF earlier in the
+ * compound can release the id, and a SESSION_SETUP can then reuse it.
  */
-static bool smb2_sess_encrypted_req(struct ksmbd_work *work,
-				    struct ksmbd_session *sess)
+bool smb2_sess_encrypted_req(struct ksmbd_work *work,
+			     struct ksmbd_session *sess)
 {
-	struct smb2_hdr *hdr = smb_get_msg(work->request_buf);
-
-	return work->encrypted && sess->enc &&
-	       le64_to_cpu(hdr->SessionId) == sess->id;
+	return work->encrypted && work->tr_sess == sess;
 }
 
 int smb2_sess_setup(struct ksmbd_work *work)
@@ -13534,7 +13533,7 @@ static int fill_transform_hdr(struct ksmbd_work *work, void *tr_buf)
 	inc_rfc1001_len(tr_buf, orig_len);
 
 	/* the same session as in ksmbd_get_encryption_key() */
-	return ksmbd_new_enc_nonce(work->sess, work->conn->cipher_type,
+	return ksmbd_new_enc_nonce(work->tr_sess, work->conn->cipher_type,
 				   tr_hdr->Nonce);
 }
 
diff --git a/fs/smb/server/smb2pdu.h b/fs/smb/server/smb2pdu.h
index 3edd7747b96f..49e7be19d83c 100644
--- a/fs/smb/server/smb2pdu.h
+++ b/fs/smb/server/smb2pdu.h
@@ -412,6 +412,8 @@ int smb3_encrypt_resp(struct ksmbd_work *work);
 bool smb3_11_final_sess_setup_resp(struct ksmbd_work *work);
 int smb2_set_rsp_credits(struct ksmbd_work *work);
 bool smb3_encryption_negotiated(struct ksmbd_conn *conn);
+bool smb2_sess_encrypted_req(struct ksmbd_work *work,
+			     struct ksmbd_session *sess);
 
 /* smb2 misc functions */
 int ksmbd_smb2_check_message(struct ksmbd_work *work);
-- 
2.43.0

