Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798609397;
	b=PsrF4+dvUi5w53iA5DH5+8cobWJmM9sHwPMMYe4w1s2/MpNUJLq0GROt62+qv4FCr7OH
	 OpWk8oYtMNWcD3JHQ5yB1N0MfbazYaZjILmuWt4KNvdMlld/wZmKFWz/V3+k5MthkpyRE
	 VxeondG1uo2O/PkfAZz1rSRkn7hin6UO86ee/nldbXhgBbdl2o+WqfXK+cfvm67SoOMkH
	 ENYAPosBT0Z+XcKTk3AwCYXsJ/9NGUI2FfK+8v3SL2cAh3Yy9lUNcZmqwUJIbRUZwTWCU
	 plpa/Yq54GVjrrJtOpqpGOFO4e1+toqv47UvbIReEfi3DIZ1ApSuFkiZrIpnNQh3vag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798609397;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Vo9uzJDiNyr6QbS4YkHVFWLRfwqsX63PpRUEA+lTJZ8=;
	b=kQrIGt7PhmzqjU0jnnMioestDpArzmK6uKLp2gkuCN55WDLQDqCOlorTKN3eE74joVtj
	 KCNZiA+YR+yR5mpLPEd1MpGTodlsM41jsEkJ4kpnh+Se3SK21cE6YMMANSvDmudHP7Dge
	 f10WNV3c9CW0s/G+s09vkCguo/C1qSNWFQbZp+pDrrQ7aBQyjd6CZXeQz/7Fa2NPZUfLk
	 6jYRGehL64JEn3DqrgzNOejE+WxSJhg8EU8F23fmxnXjS568WCDUdyAAedqHXuf0Gjbr2
	 ROmXtBPt7QB9uGuFTj4RuuCn3nSkta4TKcg/48e/vW3ehlIyvsNvm+xWWDz1SRMvaLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QiSJ9POf;
	arc=none smtp.remote-ip=74.125.227.137
Received: from mail-pj2-f9.google.com (mail-pj2-f9.google.com [74.125.227.137])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2D28606A335
	for <linux-cifs@vger.kernel.org>; Wed, 30 Dec 2026 05:43:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2D28606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QiSJ9POf
Received: by mail-pj2-f9.google.com with SMTP id d9443c01a7336-2f77ef016d2so26929015ad.0
        for <linux-cifs@vger.kernel.org>; Tue, 29 Dec 2026 21:43:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798609396; x=1799214196; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Vo9uzJDiNyr6QbS4YkHVFWLRfwqsX63PpRUEA+lTJZ8=;
        b=QiSJ9POfnlBYU49ncaNqiYN7J9QTPfW2wG/zJkU8XedUKrmLlzhxhDMFtAuFSMI08z
         sOGgFJvBcxFZiSMzcT24sfAo2WfouoFWQ2dHT6BgRfUbix2cXDghGJwvBoW/2CcK4rZW
         1hHCM+ZNqZNmLIWkDmDPvg9AFWgZcaJKABDyshvBSLChyS3hT4YeSXLkRu+UcJCw/xz3
         5UG98P3dmyNPsTNkJpQjEeHXj/rLoTljtOv2IoWcfSnN8vqtl6Ys1R0NuFYCHoxnS1Hk
         V/x74SqHu70zWdvsiZu+2Jss6VrET1i6HheeTTt2lJTrBgUE0pbkYLZ0+qYBzSo7LlFE
         8w7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798609396; x=1799214196;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Vo9uzJDiNyr6QbS4YkHVFWLRfwqsX63PpRUEA+lTJZ8=;
        b=Oy8PhgPe2+1G/YSqiyUbCcwVygWfiQ5os4zFxQGQWgQMXVkjlaj/q/09QSYv8DlaWs
         tR54gZwXJsT5CQh2B9lTSENyKctUkNbTbcSZUCN69FtaxYFY59KL1bZG7GASN7oKS29p
         aSKBnrYW57CutKAluY7SSBjahenekunvo/TXlwXugNiiiiAMlkI5LpLhXRpCrbjC1FtZ
         jL3wqgnKkr25g1PpUT32EcW2u48zx2w3FhWkMkCercr7ZQ8LlDkpOFIsLPaH0BfPiwgO
         ZCzASyUSqibPgUH7mlTslFECYK4lJJ5IDtlJBRI4aScEKgXNAEtkWsaTewGmDGdNu9Hk
         XHjA==
X-Forwarded-Encrypted: i=1; AL+hErG1Fulycg7qbYRonI2jMu7pFeL6Vj6XyyTCspR3ftivYepV22Z4Ij8lpSUrnAbnu3fE4Opjo1C7g9nO@vger.kernel.org
X-Gm-Message-State: AB4q+uHSe3HF8IAQMlkOuXsFVbA/46YhChbQwbo3eaLDX8P6aIL4dEpT
	B71wE7XKIKloCHoHQwwLD8COhEKQpomsbrqwisK2iDU3fVSnmNY76oCp
X-Gm-Gg: AZFdTZfbxFxINQk3xAaqj65htlasoZsoiGXvJh67lc+KY5NRUHoLVplrlAY8pV/jYtd
	g2zD+ZOmny0pe+HP668/qBcpLncOAgH39lZedbQFnecRJyaIWXYglVTOo0bN2TMkA6yYgVbHrl1
	h27z32ADZ0sEga0g3u0gYSyOd8T1yFWJfRAKaYfhhfGQj0zKeTX+VHa3EHXLP9mL2gvJS9nz+7k
	gorVOlEHiWMUxSCak0/KyYsfWiiJfSWoVGFu6s8LIj3KmK3pyXjEFoO88IzeSWPnQKuclq0prZT
	zQ/Td+Ts8G1QriKj06YFTsGj+PJfRZVr765MALhPgIhVhSUtzJ4n/v8SdlcRptn1WzNSbelgxGm
	DA7MqsjxDwGNSNKQ/csUfeoTPS9HJ0FrWoIYE8042WYM9WSupt+TtKVWlAAerxoBRtaL+4xKMb0
	RikvNHYdfPiV3vFKHbfcZ7VBnCvCf1ARtZ8AjQLG/XR4nVtyBbTBkEaSTZ+enZpR+kXsK+4byM4
	YrXW135zubJ6JgmXUb+Ni6HMs5vDzCcmAoYsRxKvrtjU7R1et7xa+Xh3+ZQdVFrc16nY1eu0Gzf
	fGSpGHsv0gaVFqdvq3EPRlKUqCYJKAzyQzcg26kx6KnUYKayxtVja8ISCg70raMHG0VaoeBAnpa
	TxG7Xy24=
X-Received: by 2002:a17:903:1c3:b0:2f0:3647:6224 with SMTP id d9443c01a7336-2f7721603bcmr183832375ad.61.1798609396165;
        Tue, 29 Dec 2026 21:43:16 -0800 (PST)
Received: from localhost.localdomain ([111.55.9.132])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f59b4b341esm219151795ad.1.2026.12.29.21.43.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 21:43:15 -0800 (PST)
From: Hang Nan <nanx95726@gmail.com>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Steve French <stfrench@microsoft.com>,
	Paulo Alcantara <pc@manguebit.org>,
	Stefan Metzmacher <metze@samba.org>,
	ChenXiaoSong <chenxiaosong@kylinos.cn>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	linux-cifs@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v4 1/4] ksmbd: enforce mandatory encryption and keep required signing
Date: Wed, 30 Dec 2026 13:42:57 +0800
Message-ID: <20261230054300.204891-2-nanx95726@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261230054300.204891-1-nanx95726@gmail.com>
References: <20261230054300.204891-1-nanx95726@gmail.com>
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

CANCEL carries no file data but smb2_cancel() does not verify session
ownership.  Do not let a CANCEL that failed the encryption or signing
check reach that handler; suppress its response instead.  ECHO is a
keepalive with no payload, so allow it without a signature when the
session has one, and keep it out of the plaintext encryption rejection.

Do not expire a session while its Kerberos authentication exchange is
in SMB2_SESSION_IN_PROGRESS: krb5_authenticate() has not published the
new policy flags and keys yet, and callers use the true result from
smb2_session_kerberos_expired() to skip the state check.

An NTLM reauthentication of a Kerberos-expired session keeps the
established signing/encryption policy and keys.  Return after the
credentials are verified instead of falling through into initial key
derivation, and clear the stale kerberos_expiry.

Fixes: 37ba7b005a7a ("ksmbd: set SMB2_SESSION_FLAG_ENCRYPT_DATA when enforcing data encryption for this share")
Fixes: e2f34481b24d ("cifsd: add server-side procedures for SMB3")
Signed-off-by: Hang Nan <nanx95726@gmail.com>
---
 fs/smb/server/auth.c              | 25 +++++++--
 fs/smb/server/mgmt/user_session.h |  1 +
 fs/smb/server/server.c            | 36 +++++++++++--
 fs/smb/server/smb2pdu.c           | 84 +++++++++++++++++++++++++------
 4 files changed, 122 insertions(+), 24 deletions(-)

diff --git a/fs/smb/server/auth.c b/fs/smb/server/auth.c
index 9c143ac43..7cee3f130 100644
--- a/fs/smb/server/auth.c
+++ b/fs/smb/server/auth.c
@@ -802,12 +802,27 @@ static int ksmbd_get_encryption_key(struct ksmbd_work *work, __u64 ses_id,
 		 * buffers.  Anyone can encrypt with those, and a decrypted request
 		 * skips the signing checks, so never decrypt with them.
 		 */
+		/*
+		 * IN_PROGRESS is a reauthentication of an established
+		 * session: its old encryption keys remain valid until the
+		 * second NTLM round completes.
+		 */
 		sess = ksmbd_session_lookup_all_states(work->conn, ses_id);
-		if (sess && (!sess->enc ||
-			     (sess->state != SMB2_SESSION_VALID &&
-			      sess->state != SMB2_SESSION_EXPIRED))) {
-			ksmbd_user_session_put(sess);
-			sess = NULL;
+		if (sess) {
+			int state;
+			bool enc_ready;
+
+			/* Pairs with smp_store_release(&sess->state, ...). */
+			state = smp_load_acquire(&sess->state);
+			/* Pairs with smp_store_release(&sess->enc, true). */
+			enc_ready = smp_load_acquire(&sess->enc);
+			if (!enc_ready ||
+			    (state != SMB2_SESSION_VALID &&
+			     state != SMB2_SESSION_EXPIRED &&
+			     state != SMB2_SESSION_IN_PROGRESS)) {
+				ksmbd_user_session_put(sess);
+				sess = NULL;
+			}
 		}
 	}
 	if (!sess)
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
index a376e2bed..a90515fb2 100644
--- a/fs/smb/server/server.c
+++ b/fs/smb/server/server.c
@@ -203,10 +203,36 @@ static int __process_request(struct ksmbd_work *work, struct ksmbd_conn *conn,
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
+		    command != SMB2_ECHO_HE) {
+			if (command == SMB2_CANCEL_HE)
+				work->send_no_response = 1;
+			conn->ops->set_rsp_status(work, STATUS_ACCESS_DENIED);
+			return SERVER_HANDLER_ABORT;
+		}
+		/*
+		 * CANCEL must not reach smb2_cancel() unless it passed the
+		 * protection checks: smb2_cancel() does not verify session
+		 * ownership.  Suppress the response instead of producing the
+		 * unsolicited reply the protocol forbids.  ECHO is a
+		 * control request with no payload, so it remains usable as a
+		 * keepalive without a signature.
+		 */
+		if (work->sess->sign && !signed_req &&
+		    command != SMB2_ECHO_HE) {
+			if (command == SMB2_CANCEL_HE)
+				work->send_no_response = 1;
+			conn->ops->set_rsp_status(work, STATUS_ACCESS_DENIED);
+			return SERVER_HANDLER_ABORT;
+		}
 	}
 
 	if (work->sess && signed_req) {
@@ -421,7 +447,7 @@ static void __handle_ksmbd_work(struct ksmbd_work *work,
 		 * that command. The response is still signed afterwards, once
 		 * its NextCommand and padding are final.
 		 */
-		sign_rsp = work->sess &&
+		sign_rsp = work->sess && !work->encrypted &&
 			   (work->sess->sign ||
 			    smb3_11_final_sess_setup_resp(work) ||
 			    conn->ops->is_sign_req(work, command));
diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
index 44b4f4b27..e399baf27 100644
--- a/fs/smb/server/smb2pdu.c
+++ b/fs/smb/server/smb2pdu.c
@@ -1065,13 +1065,36 @@ static bool smb2_session_expired_cmd_allowed(unsigned int cmd)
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
+	int state;
+
 	if (!sess->kerberos_expiry ||
 	    ktime_get_real_seconds() < sess->kerberos_expiry)
 		return false;
 
-	if (cmpxchg(&sess->state, SMB2_SESSION_VALID,
+	/*
+	 * Do not expire a session while its authentication exchange is in
+	 * progress: krb5_authenticate() has not published the new policy
+	 * flags and keys yet, and callers use a true result to skip the
+	 * SMB2_SESSION_VALID check.
+	 */
+	state = smb2_session_state(sess);
+	if (state == SMB2_SESSION_IN_PROGRESS)
+		return false;
+
+	if (state == SMB2_SESSION_VALID &&
+	    cmpxchg(&sess->state, SMB2_SESSION_VALID,
 		    SMB2_SESSION_EXPIRED) == SMB2_SESSION_VALID)
 		ksmbd_counter_inc(KSMBD_COUNTER_SESSION_TIMEOUTS);
 	return true;
@@ -1110,7 +1133,7 @@ int smb2_check_user_session(struct ksmbd_work *work)
 			work->sess = ksmbd_session_lookup_all_states(conn, sess_id);
 		if (work->sess) {
 			if (!smb2_session_kerberos_expired(work->sess) &&
-			    work->sess->state != SMB2_SESSION_VALID) {
+			    smb2_session_state(work->sess) != SMB2_SESSION_VALID) {
 				ksmbd_user_session_put(work->sess);
 				work->sess = NULL;
 			}
@@ -1136,7 +1159,7 @@ int smb2_check_user_session(struct ksmbd_work *work)
 			return -EINVAL;
 		}
 		smb2_session_kerberos_expired(work->sess);
-		if (work->sess->state != SMB2_SESSION_VALID) {
+		if (smb2_session_state(work->sess) != SMB2_SESSION_VALID) {
 			pr_err("compound request on a non-valid session (state %d)\n",
 					work->sess->state);
 			if (smb2_session_kerberos_expired(work->sess) &&
@@ -1155,13 +1178,13 @@ int smb2_check_user_session(struct ksmbd_work *work)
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
@@ -2430,6 +2453,18 @@ static int ntlm_authenticate(struct ksmbd_work *work,
 
 	*previous_session_id = le64_to_cpu(req->PreviousSessionId);
 
+	/*
+	 * A Kerberos-expired session reauthenticated through NTLM keeps
+	 * the established signing and encryption policy and keys.  The
+	 * new credentials have been verified above; do not re-run the
+	 * initial-setup key derivation, and clear the stale expiry so the
+	 * next request does not expire the session again.
+	 */
+	if (work->session_setup_reauth) {
+		sess->kerberos_expiry = 0;
+		return 0;
+	}
+
 	/*
 	 * If session state is SMB2_SESSION_VALID, We can assume
 	 * that it is reauthentication. And the user/password
@@ -2452,13 +2487,15 @@ static int ntlm_authenticate(struct ksmbd_work *work,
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
@@ -2558,9 +2595,11 @@ static int krb5_authenticate(struct ksmbd_work *work,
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
@@ -2639,7 +2678,7 @@ static bool smb2_sess_needs_protection(struct ksmbd_session *sess)
 		return true;
 	if (!sess->enc)
 		return false;
-	return sess->sign_required ||
+	return sess->sign_required || sess->enc_required ||
 	       (server_conf.flags & KSMBD_GLOBAL_FLAG_SMB2_ENCRYPTION);
 }
 
@@ -2888,6 +2927,23 @@ int smb2_sess_setup(struct ksmbd_work *work)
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
2.98.0

