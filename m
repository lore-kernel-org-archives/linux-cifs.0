Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.201
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797092470;
	b=DAzwwJZQ1I0Kjzrg6IM87A94YaEF4X/bkpyN/F+YLkr7TCTFVkrj6RTOu2IuW9y/51Eq
	 K7ph1ZTMLw6MXbLDEigkkc+NKwh9TLwjZzirbYN1nVILgrM3k8TtFdwiIUH/gfSizDHUY
	 esw2RhlpzKbxyT7DFs4gNIWakmM050khO8VdRlEZbvUAHJAqpxxVJPgWDjc1935WZYiBz
	 ubYMasv5vGG625EdeF84R1gwDklV4/IhDDmdC67eQIvl6Uh1Lx7DPkedpBBUDuuNnzuKu
	 d3fXeHh3hdu4IBJUYsk/2wje1K5dNph1dndIqPt9HQKVG8T0cca+GWs9lFiCbF5o1Qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797092470;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wVx50F9Z+0OpFlGOxaNERUG233EAWu4Ckmk/6MFdUY0=;
	b=UfcdnjLWneglgxL/y2Uh8TbIKUw2S4ViiSRI05lNuDEcljVhCiux54d3QDIzDs63L14L
	 IDURHOvpDa7oDtDI7N38XT/FX+01gORp/pgDnnn/fDVLKJqCOXga8wn43XiyTpuudsU+O
	 +hEd3jukHWCuLNT/Pa+fuK6ZirnRb1WbaA8l5kFCRygzCYu0vbPe98TXazbTFy1AicyQp
	 yDZstzkFKteL/o7ujiXz7Au6/wkwmz+CZlsWzo+4lkrxMRIPIFnk5O/nQDHet8rES5KTs
	 q2Wr0T2M+XnmzG4puOdP8xjL685U9AficZbctIZ1IwA8TDmjMLy4gFb21Jz45pYCE8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BwDue0zo;
	arc=none smtp.remote-ip=74.125.227.201
Received: from mail-pi2-f9.google.com (mail-pi2-f9.google.com [74.125.227.201])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE664606A31A
	for <linux-cifs@vger.kernel.org>; Sat, 12 Dec 2026 16:21:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE664606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BwDue0zo
Received: by mail-pi2-f9.google.com with SMTP id 41be03b00d2f7-ce18ca183daso1049161a12.0
        for <linux-cifs@vger.kernel.org>; Sat, 12 Dec 2026 08:21:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797092469; x=1797697269; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wVx50F9Z+0OpFlGOxaNERUG233EAWu4Ckmk/6MFdUY0=;
        b=BwDue0zonMlNV+zjXZzhwjM34jF6Lo7z0muWL5Z0BHXHLco5iNYvR7ROvf9RjiCisn
         GJbKCDfgVFhI03Gp73BLshLh/Jj9Knoh/u6KeCWgJ2bm2iRqTGzf80WTQBWFKTd9vO2g
         ECBAAuOMS3gO8NKLJ3mvO2iiG8ayACgAFnAuHFhnrtn7X7Fzw0WuGhh3tUv9mOHfD/Sf
         25NZH3TFIXj7i0hGH/evAuUV4c+spMSqOIatoi+shc5QkFe7GAOdqimAmOMzdpo4inzh
         hgoybKrOsJYma/NM8rkAu/kCrPat9YuTRWYW3Mn8G1/asjitxFPrvIH0zbbZj3dV/ejV
         BbJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797092469; x=1797697269;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wVx50F9Z+0OpFlGOxaNERUG233EAWu4Ckmk/6MFdUY0=;
        b=HSVOXcWOFxPZvFJw13BYjyr0qooVgyxcNPITEGKnnplO96zPGICw/QAR2+ULe/PVzp
         BKCygac168XGWZhu0xyfLvR1yNfjqh150KeZ3yW+Rs+oLVZpKaSGRKWcB+TCjvY4Xl+P
         czU9D/+HqdF0d4KGUFHzuTbrUA/80FMj19JlILn5TrNQtbwO8oMzvx7m9TP0W4HJbAAg
         TutQKB046LOSBGfc7rAU2gtrnsUbr88GJVZZGuC7ayvYKrJQQ/GYEk3+JeFQn0IbuGKQ
         fcmIFD1YhZrOrbiHD0/J7LG0uUZCvBCTTzeZkwRxQOnqy2rjCqqqmRwJopISp0rLX0iZ
         ix6Q==
X-Forwarded-Encrypted: i=1; AL+hErHTAaZRZbzvUXruXE2Hcsalw7YmVZdTrfWG4VXWYbF/jMwvtp0oCGseDQuNlNL2/xM49lmc4Jo6mx1E@vger.kernel.org
X-Gm-Message-State: AB4q+uHhT2fwxmTE99TaO4jryvyhBQJxDFXWIE7BuTEfUzHzKBpYQtE9
	HYJsbX74w/tGHp6u5+j/cd00rdwVeX8grC3fJFmQwhKYleGuULi8Af99C5i9g5EJby+Nldkk
X-Gm-Gg: AZFdTZcIMkn13iB4yAu++0pKHOXPrOrII4lnFT363uf/afnZ8MH0GI+Tbc+VGCLpu/4
	WEJTf+q1+c8k2g+/WyJGSuSAKVE9anI7KI2ngkMQPiJHEkOfHF801GM+tkkvqXOpe9XD3q0qgmW
	o1oTCmr2/LZC3QEAeRS6EsHIsIhq+b6dILM6oMQoVQ3JwEjSOtZARts7Q8b5LDyNsTnNFU338Bq
	nE0gmBdZX+QGoNvPp7TiPEJyU0ucLY6/x57ml6JjWTrUzyEpmYxUedPBQYmcG+VjhlpA7WiiNgG
	84To2qJgGUNzOSZM1BktSV8aJ9p2S5Zf4Q8F4AXb3u44YIZjE+AqsXxf4ovaR7K5mfq2qoumqW1
	G+Wdk0NvMsGmDhTsn2nL83+Tt5Ubs5zFuTk+lyYy6DFaO81WOpyyIZeEHlLTu5hmzaZxdYHhQa3
	64ziuC3lUZbXZtsL4eeknWzEnuzoC/52HGUSWVFz1oZhcbu/86E8HpMlOoGMFF4u6If1jpcIp03
	QmoLO3JKWtNjeqtMdVv5zH2WYJwL9SwF4NfE7/mVVwZgWXbDLI75CIK+QhD4ezBX9QdgHxpRTdA
	wn/EzoFDkHaM3CHWcBH/YBy5/79zVw/vz7szDBk=
X-Received: by 2002:a05:6a00:3e0a:b0:8e7:2e97:2a06 with SMTP id d2e1a72fcca58-8e9e9fe7a6bmr1026595b3a.16.1797092469046;
        Sat, 12 Dec 2026 08:21:09 -0800 (PST)
Received: from localhost.localdomain ([111.55.8.72])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea44d937bbsm425393b3a.30.2026.12.12.08.21.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 08:21:08 -0800 (PST)
From: Hang Nan <nanx95726@gmail.com>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Steve French <stfrench@microsoft.com>,
	Paulo Alcantara <pc@manguebit.org>,
	Stefan Metzmacher <metze@samba.org>,
	ChenXiaoSong <chenxiaosong@kylinos.cn>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	linux-cifs@vger.kernel.org
Subject: [PATCH v3 1/4] ksmbd: enforce mandatory encryption and keep required signing
Date: Sun, 13 Dec 2026 00:20:36 +0800
Message-ID: <20261212162039.61961-2-nanx95726@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261212162039.61961-1-nanx95726@gmail.com>
References: <20261212162039.61961-1-nanx95726@gmail.com>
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

The second NTLM reauthentication round arrives encrypted after the first
round has moved the session to SMB2_SESSION_IN_PROGRESS.  Keep decrypting
with the established keys in that state, otherwise the check leaves no
way to complete such a reauthentication.

CANCEL and ECHO carry no file data, and CANCEL must reach
smb2_cancel() so it can suppress its response.  Do not reject these two
control requests in the plaintext admission check.  CANCEL is also
exempt from the signing failure path for the same reason.

The expired-session path skips the explicit state check after
smb2_session_kerberos_expired() returns true.  Load the state with
acquire there as well, including when the cmpxchg fails because the
session is already EXPIRED.

Fixes: 37ba7b005a7a ("ksmbd: set SMB2_SESSION_FLAG_ENCRYPT_DATA when enforcing data encryption for this share")
Fixes: e2f34481b24d ("cifsd: add server-side procedures for SMB3")
Signed-off-by: Hang Nan <nanx95726@gmail.com>
---
 fs/smb/server/auth.c              |  8 +++-
 fs/smb/server/mgmt/user_session.h |  1 +
 fs/smb/server/server.c            | 30 +++++++++++---
 fs/smb/server/smb2pdu.c           | 65 ++++++++++++++++++++++++-------
 4 files changed, 84 insertions(+), 20 deletions(-)

diff --git a/fs/smb/server/auth.c b/fs/smb/server/auth.c
index 9c143ac43..160cc0d2e 100644
--- a/fs/smb/server/auth.c
+++ b/fs/smb/server/auth.c
@@ -802,10 +802,16 @@ static int ksmbd_get_encryption_key(struct ksmbd_work *work, __u64 ses_id,
 		 * buffers.  Anyone can encrypt with those, and a decrypted request
 		 * skips the signing checks, so never decrypt with them.
 		 */
+		/*
+		 * IN_PROGRESS is a reauthentication of an established
+		 * session: its old encryption keys remain valid until the
+		 * second NTLM round completes.
+		 */
 		sess = ksmbd_session_lookup_all_states(work->conn, ses_id);
 		if (sess && (!sess->enc ||
 			     (sess->state != SMB2_SESSION_VALID &&
-			      sess->state != SMB2_SESSION_EXPIRED))) {
+			      sess->state != SMB2_SESSION_EXPIRED &&
+			      sess->state != SMB2_SESSION_IN_PROGRESS))) {
 			ksmbd_user_session_put(sess);
 			sess = NULL;
 		}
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
index a376e2bed..83618e395 100644
--- a/fs/smb/server/server.c
+++ b/fs/smb/server/server.c
@@ -203,10 +203,30 @@ static int __process_request(struct ksmbd_work *work, struct ksmbd_conn *conn,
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
+		if (work->sess->enc_required &&
+		    command != SMB2_SESSION_SETUP_HE &&
+		    command != SMB2_CANCEL_HE &&
+		    command != SMB2_ECHO_HE) {
+			conn->ops->set_rsp_status(work, STATUS_ACCESS_DENIED);
+			return SERVER_HANDLER_ABORT;
+		}
+		/*
+		 * CANCEL must reach smb2_cancel() so it can set
+		 * send_no_response; a signing failure here would produce
+		 * the unsolicited reply the protocol forbids.
+		 */
+		if (work->sess->sign && !signed_req &&
+		    command != SMB2_CANCEL_HE) {
+			conn->ops->set_rsp_status(work, STATUS_ACCESS_DENIED);
+			return SERVER_HANDLER_ABORT;
+		}
 	}
 
 	if (work->sess && signed_req) {
@@ -421,7 +441,7 @@ static void __handle_ksmbd_work(struct ksmbd_work *work,
 		 * that command. The response is still signed afterwards, once
 		 * its NextCommand and padding are final.
 		 */
-		sign_rsp = work->sess &&
+		sign_rsp = work->sess && !work->encrypted &&
 			   (work->sess->sign ||
 			    smb3_11_final_sess_setup_resp(work) ||
 			    conn->ops->is_sign_req(work, command));
diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
index 44b4f4b27..d8a8d3339 100644
--- a/fs/smb/server/smb2pdu.c
+++ b/fs/smb/server/smb2pdu.c
@@ -1065,13 +1065,29 @@ static bool smb2_session_expired_cmd_allowed(unsigned int cmd)
 	       cmd == SMB2_LOGOFF_HE || cmd == SMB2_LOCK_HE;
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
 static bool smb2_session_kerberos_expired(struct ksmbd_session *sess)
 {
 	if (!sess->kerberos_expiry ||
 	    ktime_get_real_seconds() < sess->kerberos_expiry)
 		return false;
 
-	if (cmpxchg(&sess->state, SMB2_SESSION_VALID,
+	/*
+	 * Load with acquire even when the cmpxchg below fails because the
+	 * state is already EXPIRED: callers use the true result to skip
+	 * the explicit state check and must still see enc_required/keys.
+	 */
+	if (smb2_session_state(sess) == SMB2_SESSION_VALID &&
+	    cmpxchg(&sess->state, SMB2_SESSION_VALID,
 		    SMB2_SESSION_EXPIRED) == SMB2_SESSION_VALID)
 		ksmbd_counter_inc(KSMBD_COUNTER_SESSION_TIMEOUTS);
 	return true;
@@ -1110,7 +1126,7 @@ int smb2_check_user_session(struct ksmbd_work *work)
 			work->sess = ksmbd_session_lookup_all_states(conn, sess_id);
 		if (work->sess) {
 			if (!smb2_session_kerberos_expired(work->sess) &&
-			    work->sess->state != SMB2_SESSION_VALID) {
+			    smb2_session_state(work->sess) != SMB2_SESSION_VALID) {
 				ksmbd_user_session_put(work->sess);
 				work->sess = NULL;
 			}
@@ -1136,7 +1152,7 @@ int smb2_check_user_session(struct ksmbd_work *work)
 			return -EINVAL;
 		}
 		smb2_session_kerberos_expired(work->sess);
-		if (work->sess->state != SMB2_SESSION_VALID) {
+		if (smb2_session_state(work->sess) != SMB2_SESSION_VALID) {
 			pr_err("compound request on a non-valid session (state %d)\n",
 					work->sess->state);
 			if (smb2_session_kerberos_expired(work->sess) &&
@@ -1155,13 +1171,13 @@ int smb2_check_user_session(struct ksmbd_work *work)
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
@@ -2452,13 +2468,15 @@ static int ntlm_authenticate(struct ksmbd_work *work,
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
@@ -2558,9 +2576,11 @@ static int krb5_authenticate(struct ksmbd_work *work,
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
@@ -2639,7 +2659,7 @@ static bool smb2_sess_needs_protection(struct ksmbd_session *sess)
 		return true;
 	if (!sess->enc)
 		return false;
-	return sess->sign_required ||
+	return sess->sign_required || sess->enc_required ||
 	       (server_conf.flags & KSMBD_GLOBAL_FLAG_SMB2_ENCRYPTION);
 }
 
@@ -2888,6 +2908,23 @@ int smb2_sess_setup(struct ksmbd_work *work)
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

