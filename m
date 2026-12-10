Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796885887;
	b=NWXE3tANr8y5O9ib0Lc+3x4P6H/uDG1yTl48rubPPs81th/kZM4T0/jT/AGJKAtuFxWh
	 tpdcXZz0ZnLB1S4GoEh1LAn6IXLfMSJ4MVdM+retTkNT6RC/zWNJ98H4GF9cb+JRBtFHi
	 Jfz9i5tCih7VNb8eADSbit8xvPrkVy6rPhIRkOdTtcJYnEhR+DTo/Z9XEaGztg3GCHgw0
	 Bq88YwHRk3Qgl96tvQilERudpAHf0EYwXbELpfCzckr7wX4jmqz08Xffwf26CcnqSZNI9
	 xCDteNFcI7E4tX7lcwwQiozGo0VDsnzvVZVnm788OwpNNL51YHixJW4azU5qsZyz33w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796885887;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fcdOOYjYMRPAU28ivvB4/R1gxAaOfr+O7Bb00yu2Ntk=;
	b=VOU1o84PPUSXrtJ32a8q9uTHdbaoP0XNZCvPENXeIw6I6uiDjLpZhfLiEOKIumT6+qPi
	 DCFqF0CizWSDYBEcj1qim8S6cBBChgwPedHnqVNO2wMRVypPzZ12uKn3pO43uPMLsT9gc
	 z7y/0fWu42m1qMf6KOjz5B2YZC5i2voL6VfYARKqUyrpspf+j6vu/6+sjt7aUwaeLyymK
	 Z52OrNtyTg1NbnL/KKyq61SeUlxUiO2FiAAZn/muTaOjRkH00vPRim/T77XswnShPIA+c
	 l2zdG/o74GGeteYvzi9IYlKub/FQuPfEh8RcvikXZx2YC6IriP7bcmvoHIZMOzyvSTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rootsys.at;
	spf=pass smtp.mailfrom=rootsys.at;
	dkim=pass header.d=rootsys.at header.i=@rootsys.at header.a=rsa-sha256 header.s=google header.b=JEDMFuVw;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89B1F606A325
	for <linux-cifs@vger.kernel.org>; Thu, 10 Dec 2026 06:58:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89B1F606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=rootsys.at
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rootsys.at
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rootsys.at header.i=@rootsys.at header.a=rsa-sha256 header.s=google header.b=JEDMFuVw
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4b52fcb410dso355518f8f.1
        for <linux-cifs@vger.kernel.org>; Wed, 09 Dec 2026 22:58:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=rootsys.at; s=google; t=1796885886; x=1797490686; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fcdOOYjYMRPAU28ivvB4/R1gxAaOfr+O7Bb00yu2Ntk=;
        b=JEDMFuVwIJaVFUTnGjkBNbwIx7oTM4UWvs7u+HLhsEJZ4tIlFWTwwD41nuUmJcZCCY
         apqUXlrH386JSgANoSP5Tx8qdw1JI+KGLTk5qfGrSpAwRNyj3R9JcUY6aoK3nKVQaEI7
         WF4bVhYHiMZMVrOs4UHmZgKU1UjYfde6EARhgzu0B3dMc/hUN/M+KqmAeQEe/cosjxIl
         u3sS+JyooBdz3JA+4jkWxYs/ODgTRwmLeGV0N5waSy4v0+BlS9MXdrdtZ2KQBr6FjN0z
         aHM0ZpzqGiA+lUWaQZNjyZRqJuMUh9MNBrw+FsVTscy1qdsNy06ADndPHu5nJCmSVux+
         RDGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796885886; x=1797490686;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fcdOOYjYMRPAU28ivvB4/R1gxAaOfr+O7Bb00yu2Ntk=;
        b=b7eJgFp/k8kgOw4xOUIwqqq2IvCaKI3mx3fqSaKeGBig+hIPpkhqKhVt6jUd70EU6f
         Qo/gG0yoYmdPN4cxWsZA7NkFtB166OCwx/7BemW0yje2yQBLWAwdxdWrp8HNhRMxAqDs
         LJas6AlfhdgMyoL4PQ9CI3w9P4VIHPMoI3EWmBh4y9QsZ7m6fikpe/rtfW9oKoBJawtG
         nY8M2dlcscn/6VYB3sXPLomfJDQZKOprB4k9mTJf7T9JCn0FKSMc7sO+6UL3l0owpnhE
         7PQFWYr31K2k7zCMiiZYYYRjWtjkjWDJfLVGne+kaVlSCrIO55NGejcJOQMe9TsbR05h
         ItaA==
X-Forwarded-Encrypted: i=1; AL+hErHUHA+JKGH1+2E+tYq7UTUHL3qdYYcaVrBtaggJN4H9sjTyYdvtJxdJFc1XhJTWbLGYErS68pjGyVHa@vger.kernel.org
X-Gm-Message-State: AB4q+uGZ2otD0IvQAFEtktPbygJGix329M9VdO7E3y78j8Cgv2NwnQ4/
	x7dxF03MwaEys/cgovfE9gjEFAONTAgdUzDC2uxU23b/rq2wOCAOFT52RH5FPhE3YAjW
X-Gm-Gg: AZFdTZcsp9aDVmFLlt3JIFnriMpNJ3qdRKmP+2VcMpyG3YWjng7lcK291WhQ8ZnrPoK
	vOlv1S5WcO+uyrwtmgU2CIc2D4hP55y/9dBlemqzIbNX/6SbQSODXGH0GG50VyGrrLaTYmi9Na8
	5iJP+mPXTUX+8LbMIjGgnRMRG7TM2kGFMzcdYFdUS59tkxFrpFMXByR+XgYuCGCdGs59mR7mp5k
	jY2MW4y/9MtfvZIGlOdnF2gh2YnQUP8ih7bBojcPltFIucRDXja96vtfoFdajaafBxpsjs6E6Ge
	or9iK2tJ/f6Gcv7AKrMySzvqFgz7ShzsdCnD4vAcgxuvMB0J50+uUYB5KRWv5uwfpZUV2rD5F8t
	itf+Ns3saP90VI3Y9Fx6+dL+6cDmVL+wXQmbkp4uYU687A3p2dMdrOrokByaUQ3PCxprCoLt3Bs
	D/yRPeuMQSikZR9rYGwYmTAvetIb6wkCl5fWZErOgxu/kqSzEfbrjk2i2Y+J/8y1uAjztqevENU
	PJUheIuEARj03grwPvL2BFS1Eef4IBrNuzRfQFo0TcCLzolEC3xzCKQOVM3si7BEhL4RcLNLqoh
	tlDLK1E+hknv5diCqJ0SShVlEMuRPAbE1ZoNjzi9CwMIkSCyjDMy/WSsz3PkAvHp46dQ9X1PWh2
	2rRSFzVCINltXsg==
X-Received: by 2002:a5d:410e:0:b0:49b:f7e8:6f3d with SMTP id ffacd0b85a97d-4e1ba17d39dmr2384335f8f.18.1796885885998;
        Wed, 09 Dec 2026 22:58:05 -0800 (PST)
Received: from rootsys.at (clnet-p065-070.ikbnet.co.at. [83.175.65.70])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e0298aa4cfsm11172458f8f.44.2026.12.09.22.58.05
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 09 Dec 2026 22:58:05 -0800 (PST)
From: RootSys GmbH Research <team@rootsys.at>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Michail Andreas Michalopoulos <mike.michalo@gmail.com>,
	Ian Bridges <icb@fastmail.org>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>,
	linux-cifs@vger.kernel.org,
	RootSys GmbH Research <research@rootsys.at>
Subject: [PATCH v5 3/7] ksmbd: treat a request as encrypted only for the session that encrypted it
Date: Thu, 10 Dec 2026 07:57:57 +0100
Message-ID: <a590bf33e4d0bbf814ef89d99b4bc8f9c4267bfc.1796885680.git.research@rootsys.at>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <cover.1796885680.git.research@rootsys.at>
References: <cover.1796885680.git.research@rootsys.at>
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
the session whose key decrypted the request in the work until the
request has been handled, and compare that session instead.

Found with AI-assisted code review and testing.

Fixes: 2bebf2470af1 ("ksmbd: enforce signing required by the session")
Fixes: 50a400cff59f ("ksmbd: add per-share SMB3 encryption enforcement")
Cc: stable@vger.kernel.org # 7.2.x: 4e23a40e3e69: ksmbd: use the channel signing key for session setup on a bound channel
Cc: stable@vger.kernel.org # 7.2.x
Signed-off-by: RootSys GmbH Research <research@rootsys.at>
---
 fs/smb/server/auth.c       |  2 +-
 fs/smb/server/ksmbd_work.h |  2 ++
 fs/smb/server/server.c     |  8 +++++---
 fs/smb/server/smb2pdu.c    | 18 +++++++++---------
 fs/smb/server/smb2pdu.h    |  2 ++
 5 files changed, 19 insertions(+), 13 deletions(-)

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
index a376e2bed59b..9ebb1202e0c7 100644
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
@@ -501,6 +501,8 @@ static void handle_ksmbd_work(struct work_struct *wk)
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

