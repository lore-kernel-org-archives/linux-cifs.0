Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797086538;
	b=bwJDrFwpPge/b6XTtvssTFu08WhOynCC0UCAaPR+qPfY9yV5kieHwDRZr93DqiIbDKAE
	 K8TgHG1NsMznA4kL//5A3+0AOXJhrrg9JK/uySa/bgfm6z5QWNQ2AQZqJf+UQmSfOV6fN
	 ZcC4ON58J1HWDTJCTcHPxJpWd4ygMwAlQre1KU4hlxwIr6Kn8lmnzvsA82vfGNWysqVPB
	 StkCPAbdCbc5HWb5nKZ8ZEchGn29E16l7KpPub5xW5q5aUSRKWIxSsKZAisukoxjSsCjG
	 KKoza61ysgO1s/adCdO0CQOVbghNsCzU0yMmenmowHBLLH41NRHMs6HJ9CV20B01SeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797086538;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fYu9lrqwNGFXIxs8KCZMx4IKyMNaG5QaZGPJaJwa7qU=;
	b=MgTIN+Uk4guw/a2hGyZ8TSdMe2nX+UZbBG5N2ZA+2e+h+tc4f79b3oL1ws5rXZEZw7s/
	 nGLGu3m5GqYhItHhxIc9/wj4hEQgQ5J0KcM7R7XczkvX4XaZwHMnSPtMavKkLAh1C0QXf
	 W4xKxzVMumdtnhwQpP852u2bbqFqEMiTey3+l72Us8IiufWLM5gebMwHg967bOibaHeAu
	 RUFq/MILY7ZgI4lwspyb1yUwOLchN/RegnEwvQJM5Du2ML4mL016x5z0rSnatO7ILbWk7
	 n7e2C4DuWthQRf8eaMDRK0xIbbRvfwyniUmUZUL/LWeQEE5nDLB8+8s0VTrpugQGD4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ObBjEnUs;
	arc=none smtp.remote-ip=74.125.227.137
Received: from mail-pj2-f9.google.com (mail-pj2-f9.google.com [74.125.227.137])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC9C1606A31D
	for <linux-cifs@vger.kernel.org>; Sat, 12 Dec 2026 14:42:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC9C1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ObBjEnUs
Received: by mail-pj2-f9.google.com with SMTP id d9443c01a7336-2f1ae9cd0a2so13852565ad.1
        for <linux-cifs@vger.kernel.org>; Sat, 12 Dec 2026 06:42:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797086537; x=1797691337; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fYu9lrqwNGFXIxs8KCZMx4IKyMNaG5QaZGPJaJwa7qU=;
        b=ObBjEnUsegu2/Cjf1E/goaW5eZwqbyHoNDC3i0WnnkRUdG8wkUbOVOyWoIaNHkK8W7
         i2C5CPD+AAokIPBdETD9vN+qLNNUCPWBYWjJXG5s0J61vu1ihodmOqbFOt+G13rnAIeM
         Ke69RCwQ0gsSKKekjTh/Z1G80nbCn/6gCKrf+bzzVmTjz6lZZ/TTQPF3/bZoGz5xjzaN
         QVGHVL0/BPlAxhOkM9Ryul9Ej6ZzbSkR3N5k64CR1gVdnVTHWk/AklT9YHFVLhOTlaGP
         EANiob+MKbVFgzGZAnJfBSi2YV3Ag24Lf/Tl2fWSR7/gLRLLZU1Iot7C8JMfW/xFSpF+
         +/8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797086537; x=1797691337;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fYu9lrqwNGFXIxs8KCZMx4IKyMNaG5QaZGPJaJwa7qU=;
        b=ayVbRjnsbI9+nB8CbH45sI5HsEaZkfjINOKXZYEuLIYs0dm6z2GpgyjqNxlmTjYoKZ
         1+MksoFGVtufH3TkeJO0V3/hB6d1bfOuJKCm4MkQkmj82zWR77obT615lVy2bbfpBgHN
         4JzE/BMUeBMMNjK5bCo2WZsYthmr4JYbVjGis/zaTYTF45pTOHxA3IsCdgU/lp+AFmM1
         f+C5seYX87qJKFocbPeU0lAnC4tc/QOj3/SEqusy1zfQ1wD1/+Y/DABYlH/IPrpRfP9U
         wxN5p0+SN0nPe9LLXTiC1sglgr0Jcz5UReq/IaFDu3GigkHltRB/v/edSw7sveUYUWYk
         pdlg==
X-Forwarded-Encrypted: i=1; AL+hErEPRRK9q42krohA4PHFr6CPTwRk7DE4JEO3gT2flBWlwvTDN49qyu4Uv/y/zhRwrNkNumsfqwBCahcG@vger.kernel.org
X-Gm-Message-State: AB4q+uE8vXEbqrkVAO4MWd2Hno40OithU9jrtbdMVto8w19yhe+DWQjH
	4ABvRkcvWUwuOHONX045pDw++Vd3RgeJe0Cjt6vEpLhwzXN8AFofqLY5
X-Gm-Gg: AZFdTZcFRVx5QKvDcpwLs2gfFln4XcSeDDvjh+vNwBfcB/U4RuSJmGHYWHc6d37tgXs
	iG2U5R5oi3S+Gv1uuNmfwqsqT91EYPxXB/l1CShfhrfk1R4YmBFgFy3mgO3XK8Tsg6RqGKk6Xl6
	/rXJs5fLWyFNYe3gScKI64XDFqiaCz2F0JKAIn7DGHdV7QsG5pYMXQuQ5IPPm057W3fQn4bMsW3
	yms9LVcN3g1ZofddGrT7YKt/ldaHzlDxaXU4zdUggiYTfjBfm6AQyvXN1NTqiH6FLlOk8CjWfMB
	lMHsir+/RNQIy1pBHseUXdqYVhDinc2t2s26X9nS5vBYriyUMZVKHX3mn/fjkvg9B2jgqgNagUL
	65bpe8umBWZDWkY8unCmnG3yP1oWqx9Z+Tfc23eIRhRFH+8cm2WN4hKgYftAmiQh/5p9b4qKxcb
	nuC2MJVAnOgXiwf0AJRiPuYcrda8jVDPpOeZTzs7TjteJhshevtfPmBDovFZqJtxlQJ1slnKoF9
	TdfjZetaMWjOHu58P/nKZhD2PbbgGdwl3tKbFPKbsDa+24NKV/tjk8yt8jFm73pkyCv5hBhrWNA
	wpEpCSyYyjWv3aoHG4L3AkLOrah4SK5thPFY4AI=
X-Received: by 2002:a17:902:ef0c:b0:2f1:4efb:5636 with SMTP id d9443c01a7336-2f4a94f40camr8850505ad.61.1797086537059;
        Sat, 12 Dec 2026 06:42:17 -0800 (PST)
Received: from localhost.localdomain ([111.55.8.72])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b307896esm4075555ad.17.2026.12.12.06.42.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 06:42:16 -0800 (PST)
From: Hang Nan <nanx95726@gmail.com>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Steve French <stfrench@microsoft.com>,
	Paulo Alcantara <pc@manguebit.org>,
	Stefan Metzmacher <metze@samba.org>,
	ChenXiaoSong <chenxiaosong@kylinos.cn>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	linux-cifs@vger.kernel.org
Subject: [PATCH v2 1/4] ksmbd: enforce mandatory encryption and keep required signing
Date: Sat, 12 Dec 2026 22:41:16 +0800
Message-ID: <20261212144119.40247-2-nanx95726@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261212144119.40247-1-nanx95726@gmail.com>
References: <20261212144119.40247-1-nanx95726@gmail.com>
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

smb3_encryption_negotiated() only reports whether a cipher was
negotiated.  It does not mean that this session must be encrypted, but
the session setup code treated it that way: whenever it was true,
sess->sign was cleared, and SMB2_SESSION_FLAG_ENCRYPT_DATA was only
written into the response when the global encryption flag was set.

The mandatory state was never recorded, so the receive path only
enforced signing when sess->sign was true and never enforced session
encryption at all.  A client that requested signing (or an
administrator using "server signing = mandatory") therefore ended up
with a session that neither required signatures nor rejected plaintext
requests, even with "smb3 encryption = mandatory".  An on-path attacker
could strip SMB2_FLAGS_SIGNED and modify a request, or inject plaintext
requests into a session that was supposed to be encrypted.

Track the mandatory state in sess->enc_required, keep the negotiated
signing requirement when encryption is not mandatory, and reject
plaintext requests for an encryption-required session.  Binding
SESSION_SETUP is exempt from the encryption check because it is signed
but not encrypted; a non-binding SESSION_SETUP (reauthentication) is
checked in smb2_sess_setup() before its state is changed, and the check
verifies that the transform belongs to that session.

Fixes: 37ba7b005a7a ("ksmbd: set SMB2_SESSION_FLAG_ENCRYPT_DATA when enforcing data encryption for this share")
Fixes: e2f34481b24d ("cifsd: add server-side procedures for SMB3")
Signed-off-by: Hang Nan <nanx95726@gmail.com>
---
 fs/smb/server/mgmt/user_session.h |  1 +
 fs/smb/server/server.c            | 21 +++++++++---
 fs/smb/server/smb2pdu.c           | 57 ++++++++++++++++++++++++-------
 3 files changed, 61 insertions(+), 18 deletions(-)

diff --git a/fs/smb/server/mgmt/user_session.h b/fs/smb/server/mgmt/user_session.h
index e494da25d..c32dbc60c 100644
--- a/fs/smb/server/mgmt/user_session.h
+++ b/fs/smb/server/mgmt/user_session.h
@@ -62,6 +62,7 @@ struct ksmbd_session {
 	/* signing was required at setup; sign is cleared with encryption */
 	bool				sign_required;
 	bool				enc;
+	bool				enc_required;
 	bool				tearing_down;
 
 	int				state;
diff --git a/fs/smb/server/server.c b/fs/smb/server/server.c
index a376e2bed..ea099dd0a 100644
--- a/fs/smb/server/server.c
+++ b/fs/smb/server/server.c
@@ -203,10 +203,21 @@ static int __process_request(struct ksmbd_work *work, struct ksmbd_conn *conn,
 	}
 
 	signed_req = conn->ops->is_sign_req && conn->ops->is_sign_req(work, command);
-	if (work->sess && work->sess->sign && !work->encrypted &&
-	    !signed_req) {
-		conn->ops->set_rsp_status(work, STATUS_ACCESS_DENIED);
-		return SERVER_HANDLER_ABORT;
+	if (work->sess && !work->encrypted) {
+		/*
+		 * A session established with mandatory encryption must not
+		 * accept plaintext requests.  SESSION_SETUP is exempt here:
+		 * a binding request is signed but not encrypted, and a
+		 * reauthentication request is checked in smb2_sess_setup().
+		 */
+		if (work->sess->enc_required && command != SMB2_SESSION_SETUP_HE) {
+			conn->ops->set_rsp_status(work, STATUS_ACCESS_DENIED);
+			return SERVER_HANDLER_ABORT;
+		}
+		if (work->sess->sign && !signed_req) {
+			conn->ops->set_rsp_status(work, STATUS_ACCESS_DENIED);
+			return SERVER_HANDLER_ABORT;
+		}
 	}
 
 	if (work->sess && signed_req) {
@@ -421,7 +432,7 @@ static void __handle_ksmbd_work(struct ksmbd_work *work,
 		 * that command. The response is still signed afterwards, once
 		 * its NextCommand and padding are final.
 		 */
-		sign_rsp = work->sess &&
+		sign_rsp = work->sess && !work->encrypted &&
 			   (work->sess->sign ||
 			    smb3_11_final_sess_setup_resp(work) ||
 			    conn->ops->is_sign_req(work, command));
diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
index 44b4f4b27..f2deaade9 100644
--- a/fs/smb/server/smb2pdu.c
+++ b/fs/smb/server/smb2pdu.c
@@ -1077,6 +1077,16 @@ static bool smb2_session_kerberos_expired(struct ksmbd_session *sess)
 	return true;
 }
 
+static int smb2_session_state(struct ksmbd_session *sess)
+{
+	/*
+	 * Pairs with smp_store_release() in smb2_sess_setup(): the
+	 * encryption requirement and keys must be visible to a reader
+	 * that observes SMB2_SESSION_VALID.
+	 */
+	return smp_load_acquire(&sess->state);
+}
+
 /**
  * smb2_check_user_session() - check for valid session for a user
  * @work:	smb work containing smb request buffer
@@ -1110,7 +1120,7 @@ int smb2_check_user_session(struct ksmbd_work *work)
 			work->sess = ksmbd_session_lookup_all_states(conn, sess_id);
 		if (work->sess) {
 			if (!smb2_session_kerberos_expired(work->sess) &&
-			    work->sess->state != SMB2_SESSION_VALID) {
+			    smb2_session_state(work->sess) != SMB2_SESSION_VALID) {
 				ksmbd_user_session_put(work->sess);
 				work->sess = NULL;
 			}
@@ -1136,7 +1146,7 @@ int smb2_check_user_session(struct ksmbd_work *work)
 			return -EINVAL;
 		}
 		smb2_session_kerberos_expired(work->sess);
-		if (work->sess->state != SMB2_SESSION_VALID) {
+		if (smb2_session_state(work->sess) != SMB2_SESSION_VALID) {
 			pr_err("compound request on a non-valid session (state %d)\n",
 					work->sess->state);
 			if (smb2_session_kerberos_expired(work->sess) &&
@@ -1155,13 +1165,13 @@ int smb2_check_user_session(struct ksmbd_work *work)
 			return smb2_session_expired_cmd_allowed(cmd) ?
 				1 : -EKEYEXPIRED;
 		}
-		if (work->sess->state != SMB2_SESSION_VALID) {
+		if (smb2_session_state(work->sess) != SMB2_SESSION_VALID) {
 			/*
 			 * Keep the reference for an encrypted request so the caller can
 			 * return STATUS_USER_SESSION_DELETED encrypted with the old key.
 			 */
 			if (work->encrypted &&
-			    work->sess->state == SMB2_SESSION_EXPIRED &&
+			    smb2_session_state(work->sess) == SMB2_SESSION_EXPIRED &&
 			    work->sess->enc)
 				return -ENOENT;
 			ksmbd_user_session_put(work->sess);
@@ -2452,13 +2462,15 @@ static int ntlm_authenticate(struct ksmbd_work *work,
 			!(req->Flags & SMB2_SESSION_REQ_FLAG_BINDING)) {
 		conn->ops->generate_encryptionkey(conn, sess);
 		sess->enc = true;
-		if (server_conf.flags & KSMBD_GLOBAL_FLAG_SMB2_ENCRYPTION)
+		if (server_conf.flags & KSMBD_GLOBAL_FLAG_SMB2_ENCRYPTION) {
 			rsp->SessionFlags = SMB2_SESSION_FLAG_ENCRYPT_DATA_LE;
-		/*
-		 * signing is disable if encryption is enable
-		 * on this session
-		 */
-		sess->sign = false;
+			sess->enc_required = true;
+			/*
+			 * Encryption covers every request of this session,
+			 * so signing is redundant.
+			 */
+			sess->sign = false;
+		}
 	}
 
 binding_session:
@@ -2558,9 +2570,11 @@ static int krb5_authenticate(struct ksmbd_work *work,
 	    !(req->Flags & SMB2_SESSION_REQ_FLAG_BINDING)) {
 		conn->ops->generate_encryptionkey(conn, sess);
 		sess->enc = true;
-		if (server_conf.flags & KSMBD_GLOBAL_FLAG_SMB2_ENCRYPTION)
+		if (server_conf.flags & KSMBD_GLOBAL_FLAG_SMB2_ENCRYPTION) {
 			rsp->SessionFlags = SMB2_SESSION_FLAG_ENCRYPT_DATA_LE;
-		sess->sign = false;
+			sess->enc_required = true;
+			sess->sign = false;
+		}
 	}
 
 binding_session:
@@ -2639,7 +2653,7 @@ static bool smb2_sess_needs_protection(struct ksmbd_session *sess)
 		return true;
 	if (!sess->enc)
 		return false;
-	return sess->sign_required ||
+	return sess->sign_required || sess->enc_required ||
 	       (server_conf.flags & KSMBD_GLOBAL_FLAG_SMB2_ENCRYPTION);
 }
 
@@ -2888,6 +2902,23 @@ int smb2_sess_setup(struct ksmbd_work *work)
 			goto out_err;
 		}
 
+		/*
+		 * A reauthentication must not travel in plaintext once the
+		 * session requires encryption.  Check before changing the
+		 * session state or installing it into the work: rejecting a
+		 * request after that would make out_err() unregister a live
+		 * session.  smb2_sess_encrypted_req() also verifies that the
+		 * transform belongs to this session, so a related compound
+		 * cannot borrow another session's encryption.
+		 */
+		if (sess->enc_required &&
+		    !smb2_sess_encrypted_req(work, sess)) {
+			rc = -EKEYREJECTED;
+			ksmbd_user_session_put(sess);
+			sess = NULL;
+			goto out_err;
+		}
+
 		if (work->session_setup_reauth)
 			WRITE_ONCE(sess->state, SMB2_SESSION_IN_PROGRESS);
 
-- 
2.56.1

