Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796973440;
	b=GasSRZgAytNCFkTCDNHm4i5S5BysLp2+2Xl71JA1Qjyxe6axnkWD0BuA+TpOh7XzU/b3
	 q//aLaYYUcBz25+9jaKqUiwptKrMfGZCJgDVQUCHXngEJv/mOWU3VZIVLrhUJbMGJDRxK
	 2cjaYHV2sMFq2CuDo9i7ceGWYCxzgdNt7PRUa2gNIWUT5/gOD30YgdMunYQ8TT8ic3GOO
	 +MpK7C8LpC0g6A8J8i++DTEhucxlAbE4PGwjmRF1b/n0W4TO7tN7tOuf8FZgoMLa4YjCx
	 lri9HiIJF7CfTxPDR2Gceev/CIR20vv+q0g6JohFeQPo+44ysCk21sTDeBH/5uas3Nw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796973440;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Ygqb8nYtCFE2RJOTQd6ZEj6CjEzIkPIdcLeUqWfhG/k=;
	b=jhfX1OAZaILfKhjZIQo89Jf/qCHHpKIRqKU1nacHV1t3Updwvy0qRMZ4kQ85v9WWQkF3
	 8EybGOsUnD8oUG7wP+2sWPN7k2iV3W0wY7SaPpItW0fsP6kCegvrC7epVFC58CD256vHH
	 jwTXh/JJWm5n11uxeK7ItdXif8rwUABBPPBCBnU0OPRwd1d5K3E7tJOgEIChjooM0cu37
	 dGlYJjAnqrXHP5OgLwNhuazGD6Sp2RIEY0nzCdDMM/dTee4/q7ZWueKKEH/kkAX8n0dv4
	 V+DWphZ9B4adftN25MHADazruMuNlDE6lJpugUFnuXFOcqGxIo8kxaAfRtbsQOkvksA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rootsys.at;
	spf=pass smtp.mailfrom=rootsys.at;
	dkim=pass header.d=rootsys.at header.i=@rootsys.at header.a=rsa-sha256 header.s=google header.b=XhPTsnrw;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9E14606A325
	for <linux-cifs@vger.kernel.org>; Fri, 11 Dec 2026 07:17:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9E14606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=rootsys.at
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rootsys.at
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rootsys.at header.i=@rootsys.at header.a=rsa-sha256 header.s=google header.b=XhPTsnrw
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4a357b1c649so136351f8f.3
        for <linux-cifs@vger.kernel.org>; Thu, 10 Dec 2026 23:17:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=rootsys.at; s=google; t=1796973438; x=1797578238; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ygqb8nYtCFE2RJOTQd6ZEj6CjEzIkPIdcLeUqWfhG/k=;
        b=XhPTsnrwBhwdmemzoDfLq9OwePwhIs4P0GFXg+ZZXI6CNUDEkxSN+FeA6JdTLFHuxG
         qZ7nAWIP2WMjM89A+8SfnEGGtPuXrbg34ultF1jeGU7cZsiFDr03uzAHRrsP5mG2Hql3
         WYfG872c30vc5mcC6zL1u1LRXz+0PU/xwMN+lZ1jVJ0awV39REz/QcCx/4QtKceBEUXz
         pSNNMlN1JSpdLC0J4SV3nIxcldbhkbkZUzqtNAIiD2vyTgREMQSTMBUa44PyOkIrKDl1
         jpTwuPPNW/sO1pkK5KCjUZkhsD/0/+tWTopnV6x+iP69qGsOgo1iQDMOY0xxla5mOpRr
         izzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796973438; x=1797578238;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ygqb8nYtCFE2RJOTQd6ZEj6CjEzIkPIdcLeUqWfhG/k=;
        b=w4I7BN8yy/Alinz3dlx7ET3ruF9rETerAGOjISPEOK25zVnOKMditrFUBUOROOSLVo
         SmV2HBWucY3J8VFpum96bm9U/hmyxYUqZpg7BAQbsWXEWQqfS/7KR3lcMiX2kGzoRxbt
         3G9oXEoLh/sp2HKGz5c0QIIkPWUYV0d4Hw6c30CJn79L1hfmkiUcROoT5X1hiY7+/QfX
         egfvThm+UhLaWvs6XMOOl21NrF7WfRvEM6CtV+65jn1qDkaQSVnzvwlYPa0hw7/jC7CN
         Qn21TU3F1BCgSLiDxmAwRpTF9b4PMj8DO8LyyycmGU+7PJpwkQdQGqmS86WRIRWDiKY0
         WzSA==
X-Forwarded-Encrypted: i=1; AL+hErHFXIYy603d/63S3iXLaeKUQ9CIaRAKUT8exgcqODI2+LsY2t4RsLELjFV9nYQh5GJDQ7bGQu1pOh4g@vger.kernel.org
X-Gm-Message-State: AB4q+uGSJwWXOjmDHWkmXITpfFoEFy1LvagzbXpLTcONvoo40NqLk36W
	cF2GUL8lK5JTCKSlXZmvAGdGfMf5pE0niqWryKEyv3MxBbF8SeGT4nDK0qz1aal0t6HU
X-Gm-Gg: AZFdTZeqJCJtDFGpFZf0dL25BznJZPUmY94KRUOPfuNG371h6vF38seK9Ci9x3tuuGa
	Sc9Oj13IJUaDY0UxRDBTBdzTVxz2DPCQGlSjBLkN67i0jLaD+sIPqHA+IEkQ5IUWRcgQZlLIe0U
	g0FenqaOC1VSnPSmeUr5B4kW6poY/SLwP38+ApDVBrYfQMn2DQ+ZPurNiNGYAc0pKBu9Dm5obF2
	v6Y8PGyVew6LxWqhuZa3axAADXkQeAkhIA1fmh5zuSMD0ieca+xiU9UUZUGHHoSKW/sWXJ51jzG
	GRJTGzW6Dxgr+yI7f0sLL2Br2LlgWguPBStX3J8MC+j+6zMiTn0ZmS/I2+7oFlHuwrEGnGh7aeF
	gn6Mp2nW0GC9EeS6/khmFMu2ciHZ9FlvNtyBPpyuqfwJgJkrkwibRQwUSthrq1NEC7eDQrYzuyQ
	bWBoSUf5zwzEoci/xigJlTtVlJZX2/GE898w/Rkam6uVWn3DSw7gesh4Ycrl3W/LY5AN5N1PSSo
	vPMfh9hFwkVt7dMw0iLsDDDQb3A62MVkEM148E/RZ/G5E9doD8JfPB5q2jfcO40h/xehxjS27o9
	wv5UlJqo6KHZmxRSMuhdyVPWvJr37WLL/8wBo6abXPB4gqXC8ss+i8s6RWXZm2tp3Pgl3CV2OGG
	RN2D5trsERZhoUA==
X-Received: by 2002:a05:6000:18ad:b0:4a4:39bb:970d with SMTP id ffacd0b85a97d-4e339d67bd1mr2705995f8f.2.1796973438144;
        Thu, 10 Dec 2026 23:17:18 -0800 (PST)
Received: from rootsys.at (clnet-p094-053.ikbnet.co.at. [83.175.94.53])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3418b1e7bsm3553941f8f.10.2026.12.10.23.17.17
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 10 Dec 2026 23:17:17 -0800 (PST)
From: RootSys GmbH Research <team@rootsys.at>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Michail Andreas Michalopoulos <mike.michalo@gmail.com>,
	Ian Bridges <icb@fastmail.org>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>,
	linux-cifs@vger.kernel.org,
	RootSys GmbH Research <research@rootsys.at>
Subject: [PATCH v7 3/7] ksmbd: treat a request as encrypted only for the session that encrypted it
Date: Fri, 11 Dec 2026 08:17:09 +0100
Message-ID: <742acc8ba7f97c2372b003fdb8e0a5321095fa18.1796893705.git.research@rootsys.at>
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

Found with AI-assisted code review and testing.

Fixes: 2bebf2470af1 ("ksmbd: enforce signing required by the session")
Fixes: 50a400cff59f ("ksmbd: add per-share SMB3 encryption enforcement")
Cc: stable@vger.kernel.org # 7.2.x: 4e23a40e3e69: ksmbd: use the channel signing key for session setup on a bound channel
Cc: stable@vger.kernel.org # 7.2.x
Signed-off-by: RootSys GmbH Research <research@rootsys.at>
---
 fs/smb/server/auth.c       |  2 +-
 fs/smb/server/ksmbd_work.h |  2 ++
 fs/smb/server/server.c     | 16 +++++++++++++---
 fs/smb/server/smb2pdu.c    | 18 +++++++++---------
 fs/smb/server/smb2pdu.h    |  2 ++
 5 files changed, 27 insertions(+), 13 deletions(-)

diff --git a/fs/smb/server/auth.c b/fs/smb/server/auth.c
index 9c143ac43042..73f4fa42ea40 100644
--- a/fs/smb/server/auth.c
+++ b/fs/smb/server/auth.c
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
index a376e2bed59b..659d7f00fdf4 100644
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
@@ -483,6 +483,14 @@ static void __handle_ksmbd_work(struct ksmbd_work *work,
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
@@ -501,6 +509,8 @@ static void handle_ksmbd_work(struct work_struct *wk)
 	atomic64_inc(&conn->stats.request_served);
 
 	__handle_ksmbd_work(work, conn);
+	if (work->tr_sess)
+		ksmbd_user_session_put(work->tr_sess);
 
 	ksmbd_conn_try_dequeue_request(work);
 	ksmbd_free_work_struct(work);
diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
index 38ef980fcfe8..5b2bdab10983 100644
--- a/fs/smb/server/smb2pdu.c
+++ b/fs/smb/server/smb2pdu.c
@@ -2652,17 +2652,17 @@ static bool smb2_sess_needs_protection(struct ksmbd_session *sess)
 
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

