Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798609412;
	b=r8FmBMBdvaGS8yiWLlHZnWC838asCPPlGvIimt8P6BaDc4e8Ota5cPNJF8kEjeMV38hp
	 dYlv10lj1rwk8I7+7BApmZDDewB56XBXt05ZT79xBak8ha1z2ABMtbS4IB7BeEKWrQGI3
	 mv6WsdQufLB+Uep/oOGgXq3jRulHSwy7v0t2kXqEugCEZDQec8wWsoVRsTNwEnf6DiczL
	 P7Xc3zBXVHffjB7U7FYk7PTzyK9lEtH81hPeigDRTLSiJWUkFCQnUaaBq+klbP4pUsvf0
	 5sl4f5JCav1WpeX1z4dqhknz3IWPxN5pnIW/CYFXHJKwJ5KJuEjZnj90HPm65DygXZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798609412;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gdXEXoXJd4+XwEGFYLx+9dgL+FFmDYukFIF0+qXfKaQ=;
	b=useqstzNE1bSt3ppmpT6J6Z4a2XE2aMkZ3m2knuIYwpkAkJGTuiLKlvExAZ7aDRwSM8t
	 a7dhZNshG4uKlAD2KlLF/WH3/UrQCeuZO1xmK95nvBkokIWtXrvOYSyI9f2ZinIJmfo0Q
	 XKDh9Fms5j34kI3hamNQ2nXFIZa3erE80oDQC3ASkNoGNbPTn1iETUuSxwpFPvUEHfA+B
	 0qdniY2EV/sz/tb19DJT5vFx9ZHFFMEW71UNgh4pXghP4C1S3hITFah2BmwEQ0z5wN5og
	 vD8zoowmn/stN/QBX8QO/J4bdFfhAMQqPZFcksbM+hTpAhBuJ49xJTMunINoRbJoX3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fpB11Gep;
	arc=none smtp.remote-ip=74.125.227.137
Received: from mail-pj2-f9.google.com (mail-pj2-f9.google.com [74.125.227.137])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53861606A686
	for <linux-cifs@vger.kernel.org>; Wed, 30 Dec 2026 05:43:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53861606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fpB11Gep
Received: by mail-pj2-f9.google.com with SMTP id d9443c01a7336-2f72401e697so29169515ad.1
        for <linux-cifs@vger.kernel.org>; Tue, 29 Dec 2026 21:43:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798609410; x=1799214210; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gdXEXoXJd4+XwEGFYLx+9dgL+FFmDYukFIF0+qXfKaQ=;
        b=fpB11GepIRciRgoa6kuyXiisIiuxCLZgg0jAqcFwfVkieVyfzohy89IW47ANbzfnjq
         HZvEPONSksJGJfNH01eXXOJsYdAG7wjy+oin/Gb4EBY2Yf9M94CfG4OfFbYSicvOe0fH
         R4TYAUxvPOrH/H9Rc0/SJk2J39QcTFRo7aN532MOFWqL3p/P9JEkVrQAW2Q2teWKlcEu
         38NroUcQPM7AYUqBngo0OkLhmg+cTqJYtx82pdzG4wyeZABPkyDPoiELn746GnFFAHXP
         efMIOATUu+XU3hPZTGWFFA3JCz/KtBjc2f1Oxca/jtKYowPo7y34NaKtSVW3V4OScRbh
         2CyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798609410; x=1799214210;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gdXEXoXJd4+XwEGFYLx+9dgL+FFmDYukFIF0+qXfKaQ=;
        b=wNnI17ggMSHGYOUBQIHrzInb0WbU6sd0+S8Lf7c7VMemoYUNBp09gkPu5+VmP/niK+
         IWnZH4FBic3bPDb8u/vnlvGPwEcsvkKn0DiZMGJgkHiVnmclNhTj1XQ5o/NtH2VIa6h0
         se/8pQaOzERYP7iW3zDBjog4tTx2YFmCdQFE6Qe4q4frtkNQ4CN2mBRBv9ftUFijaDGQ
         DYOKsVrsAw5331N6oxP3kbB0LCCyZZnp98EBbK7Eci/quO/GJaqVVZXTsEq383A+9lWA
         XtnIEGngBw1uGS3NWRiCfJ6B/2yA2KhrnmwYAc050BiuO5xtbII6LoUe9kTRRI1ZqlD7
         OXlg==
X-Forwarded-Encrypted: i=1; AL+hErGCX1Wf9qyrYC/kBJ8mdbgwDdiVy3BBvVvGk3qiN7+YY5fFPOfhD3efn+Y8fnMpfkvnpmaaoBvsdR6g@vger.kernel.org
X-Gm-Message-State: AB4q+uEr6aJfVkqKjj7puKLn8KvLPWcot7MhpYs3DpPkXjIR/+QDlCMN
	w4vv/bE20TiwdRPYsfdIt8F3Bulq2RTtMWYePi1sfm4+VYKMWMd+U8vr
X-Gm-Gg: AZFdTZd1E+DKzv1V55AMC2wj4UjaU7AkQAldD2J6Cb3LoC9ix9VzisLQtmK+mmIvTte
	Jx2wR4L5eWkOS3XoNYT4CIo6BfV730x+7MAA5qV5A/rxmpG4MV/7conSRbhDJX0CCfrfwd26bce
	LF/TEBFsSb0kL6KS4RxCl+3Sl3JoRr8mWHe4E34XRcoGGIzW++gtPjk98zLnAfkWltdOkeENseD
	UZMa8ulOQz7bi7GrJeCumssqEthVjxMfYT2A+0QWavZQMM9jjcsiSjl7OKSjGmuJlOEx/LOvobR
	6W8TGDP+j4ZDCmgEx65du4oU2My8PJMJPONLD51gFvtKa1bijlu30Mq2btD9s2MhNUcd2GGDcDL
	xWGsPOV9SP3RQezxV2ZbC/JltXxyNYH8lncSAleJ622TYv0llclOvRG96HCPQIZn0QbuRIpbqI+
	hdmXagQvLItvovWkPMnqmzlz+30qVipFZXVO6Gdxj5SVWlfrYT51CPHcRAmLFZmMZPrv3GrrLX9
	BZMXKl6ffYLRJOjoMKyPtS6E2glBlNYqYX2MYFHYhVojsOqpYIH0NqXyeVWRuCj568Uh9GeFkoF
	ccdUbSCVlU1wapmX12qqAY6JlFXTDbXNzC91f3hh3a32bUZt2sFdIubkZDy2Eg==
X-Received: by 2002:a17:903:46c8:b0:2f5:3f6f:128 with SMTP id d9443c01a7336-2f7722fcdcfmr177357775ad.13.1798609410456;
        Tue, 29 Dec 2026 21:43:30 -0800 (PST)
Received: from localhost.localdomain ([111.55.9.132])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f59b4b341esm219151795ad.1.2026.12.29.21.43.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 21:43:30 -0800 (PST)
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
Subject: [PATCH v4 4/4] ksmbd: use the full session key for AES-256 encryption keys
Date: Wed, 30 Dec 2026 13:43:00 +0800
Message-ID: <20261230054300.204891-5-nanx95726@gmail.com>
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

MS-SMB2 3.3.5.5.3 derives the SMB 3.1.1 encryption and decryption keys
from Session.FullSessionKey when an AES-256 cipher was negotiated; the
signing key still uses Session.SessionKey, i.e. the first 16 bytes.

generate_key() always initialized HMAC-SHA256 with the first 16 bytes of
sess->sess_key, even though it selected the 256-bit L field for AES-256.
A Kerberos session whose GSS session key is 32 bytes (AES-256 enctypes)
therefore produced a different encryption key than the client, which
does use the full key (fs/smb/client/smb2transport.c).  Such sessions
cannot decrypt each other's traffic.

Remember the length of the key returned by the authentication backend,
pass it explicitly to generate_key(), and use it for the AES-256
encryption KDF only.  NTLM keys stay at 16 bytes, as does the signing
KDF for every dialect.  Compare conn->cipher_type directly with the
SMB2_ENCRYPTION_* constants, which are already __le16.

Keep the authentication backends' key output in a local buffer.  The
blocking Netlink/SPNEGO request must not run while sess->sess_key_lock
is held, and a reauthentication of a still-valid session must not
overwrite the key used by its active signing and encryption state.  Only
after the IPC returns, install the new key and update sess_key_len under
sess->sess_key_lock, then run the encryption and signing KDFs under the
same lock.  A valid-session reauthentication and a channel binding use
local buffers and return without installing a session key; an expired
Kerberos reauthentication also uses a local buffer and does not run the
KDF.

Fixes: 5a0ca7700591 ("cifsd: add support for AES256 encryption")
Signed-off-by: Hang Nan <nanx95726@gmail.com>
---
 fs/smb/server/auth.c              | 36 ++++++++++++++++++-----
 fs/smb/server/auth.h              |  2 +-
 fs/smb/server/mgmt/user_session.c |  2 ++
 fs/smb/server/mgmt/user_session.h |  3 ++
 fs/smb/server/smb2pdu.c           | 49 +++++++++++++++++++++++++++++--
 5 files changed, 80 insertions(+), 12 deletions(-)

diff --git a/fs/smb/server/auth.c b/fs/smb/server/auth.c
index 4118af972..bde905008 100644
--- a/fs/smb/server/auth.c
+++ b/fs/smb/server/auth.c
@@ -420,7 +420,7 @@ ksmbd_build_ntlmssp_challenge_blob(struct challenge_message *chgblob,
 #ifdef CONFIG_SMB_SERVER_KERBEROS5
 int ksmbd_krb5_authenticate(struct ksmbd_session *sess, char *in_blob,
 			    int in_len, char *out_blob, int *out_len,
-			    char *sess_key)
+			    char *sess_key, unsigned int *sess_key_len)
 {
 	struct ksmbd_spnego_authen_response *resp;
 	struct ksmbd_login_response_ext *resp_ext = NULL;
@@ -477,6 +477,7 @@ int ksmbd_krb5_authenticate(struct ksmbd_session *sess, char *in_blob,
 	}
 
 	memcpy(sess_key, resp->payload, resp->session_key_len);
+	*sess_key_len = resp->session_key_len;
 	memcpy(out_blob, resp->payload + resp->session_key_len,
 	       resp->spnego_blob_len);
 	*out_len = resp->spnego_blob_len;
@@ -491,7 +492,7 @@ int ksmbd_krb5_authenticate(struct ksmbd_session *sess, char *in_blob,
 #else
 int ksmbd_krb5_authenticate(struct ksmbd_session *sess, char *in_blob,
 			    int in_len, char *out_blob, int *out_len,
-			    char *sess_key)
+			    char *sess_key, unsigned int *sess_key_len)
 {
 	return -EOPNOTSUPP;
 }
@@ -561,6 +562,7 @@ struct derivation {
 };
 
 static void generate_key(struct ksmbd_conn *conn, const char *sess_key,
+			 unsigned int sess_key_len,
 			 struct kvec label, struct kvec context, __u8 *key,
 			 unsigned int key_size)
 {
@@ -571,8 +573,7 @@ static void generate_key(struct ksmbd_conn *conn, const char *sess_key,
 	unsigned char prfhash[SMB2_HMACSHA256_SIZE];
 	struct hmac_sha256_ctx ctx;
 
-	hmac_sha256_init_usingrawkey(&ctx, sess_key,
-				     SMB2_NTLMV2_SESSKEY_SIZE);
+	hmac_sha256_init_usingrawkey(&ctx, sess_key, sess_key_len);
 	hmac_sha256_update(&ctx, i, 4);
 	hmac_sha256_update(&ctx, label.iov_base, label.iov_len);
 	hmac_sha256_update(&ctx, &zero, 1);
@@ -609,8 +610,8 @@ static int generate_smb3signingkey(struct ksmbd_session *sess,
 		sess_key = sess->sess_key;
 	}
 
-	generate_key(conn, sess_key, signing->label, signing->context, key,
-		     SMB3_SIGN_KEY_SIZE);
+	generate_key(conn, sess_key, SMB2_NTLMV2_SESSKEY_SIZE,
+		     signing->label, signing->context, key, SMB3_SIGN_KEY_SIZE);
 
 	if (!(conn->dialect >= SMB30_PROT_ID && signing->binding))
 		memcpy(chann->smb3signingkey, key, SMB3_SIGN_KEY_SIZE);
@@ -662,15 +663,34 @@ struct derivation_twin {
 	struct derivation decryption;
 };
 
+/*
+ * SMB 3.1.1 derives encryption/decryption keys from the full GSS session
+ * key when an AES-256 cipher was negotiated (MS-SMB2 3.3.5.5.3).  The
+ * signing key always uses the first 16 bytes.
+ */
+static unsigned int ksmbd_enc_key_len(struct ksmbd_conn *conn,
+				      struct ksmbd_session *sess)
+{
+	if ((conn->cipher_type == SMB2_ENCRYPTION_AES256_CCM ||
+	     conn->cipher_type == SMB2_ENCRYPTION_AES256_GCM) &&
+	    sess->sess_key_len)
+		return sess->sess_key_len;
+	return SMB2_NTLMV2_SESSKEY_SIZE;
+}
+
 static void generate_smb3encryptionkey(struct ksmbd_conn *conn,
 				       struct ksmbd_session *sess,
 				       const struct derivation_twin *ptwin)
 {
-	generate_key(conn, sess->sess_key, ptwin->encryption.label,
+	unsigned int sess_key_len = ksmbd_enc_key_len(conn, sess);
+
+	generate_key(conn, sess->sess_key, sess_key_len,
+		     ptwin->encryption.label,
 		     ptwin->encryption.context, sess->smb3encryptionkey,
 		     SMB3_ENC_DEC_KEY_SIZE);
 
-	generate_key(conn, sess->sess_key, ptwin->decryption.label,
+	generate_key(conn, sess->sess_key, sess_key_len,
+		     ptwin->decryption.label,
 		     ptwin->decryption.context,
 		     sess->smb3decryptionkey, SMB3_ENC_DEC_KEY_SIZE);
 
diff --git a/fs/smb/server/auth.h b/fs/smb/server/auth.h
index 05011dbf5..0342495da 100644
--- a/fs/smb/server/auth.h
+++ b/fs/smb/server/auth.h
@@ -59,7 +59,7 @@ ksmbd_build_ntlmssp_challenge_blob(struct challenge_message *chgblob,
 				   struct ksmbd_conn *conn, size_t buflen);
 int ksmbd_krb5_authenticate(struct ksmbd_session *sess, char *in_blob,
 			    int in_len, char *out_blob, int *out_len,
-			    char *sess_key);
+			    char *sess_key, unsigned int *sess_key_len);
 void ksmbd_sign_smb2_pdu(struct ksmbd_conn *conn, char *key, struct kvec *iov,
 			 int n_vec, char *sig);
 void ksmbd_sign_smb3_pdu(struct ksmbd_conn *conn, __le16 signing_algorithm,
diff --git a/fs/smb/server/mgmt/user_session.c b/fs/smb/server/mgmt/user_session.c
index 4146d00e8..150c65d34 100644
--- a/fs/smb/server/mgmt/user_session.c
+++ b/fs/smb/server/mgmt/user_session.c
@@ -484,6 +484,7 @@ void ksmbd_session_destroy(struct ksmbd_session *sess)
 	if (sess->id)
 		ksmbd_release_id(&session_ida, sess->id);
 	ida_destroy(&sess->tree_conn_ida);
+	mutex_destroy(&sess->sess_key_lock);
 	kfree_sensitive(sess);
 	if (setup_conn) {
 		ksmbd_session_release_slot(setup_conn);
@@ -1057,6 +1058,7 @@ static struct ksmbd_session *__session_create(struct ksmbd_conn *conn, int proto
 	init_rwsem(&sess->tree_conns_lock);
 	init_rwsem(&sess->rpc_lock);
 	init_rwsem(&sess->chann_lock);
+	mutex_init(&sess->sess_key_lock);
 
 	if (ksmbd_init_file_table(&sess->file_table))
 		goto error;
diff --git a/fs/smb/server/mgmt/user_session.h b/fs/smb/server/mgmt/user_session.h
index c32dbc60c..6e2679e4e 100644
--- a/fs/smb/server/mgmt/user_session.h
+++ b/fs/smb/server/mgmt/user_session.h
@@ -69,10 +69,13 @@ struct ksmbd_session {
 	__u8				*Preauth_HashValue;
 
 	char				sess_key[CIFS_KEY_SIZE];
+	unsigned int			sess_key_len;
 	u64				kerberos_expiry;
 
 	struct hlist_node		hlist;
 	struct list_head		dispose_entry;
+	/* Serializes session key material and its KDF. */
+	struct mutex			sess_key_lock;
 	struct rw_semaphore		chann_lock;
 	struct xarray			ksmbd_chann_list;
 	struct xarray			tree_conns;
diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
index 741cb3fd9..d9186e248 100644
--- a/fs/smb/server/smb2pdu.c
+++ b/fs/smb/server/smb2pdu.c
@@ -2378,8 +2378,13 @@ static int ntlm_authenticate(struct ksmbd_work *work,
 	struct ksmbd_session *sess = work->sess;
 	struct ksmbd_user *user;
 	char channel_key[CIFS_KEY_SIZE] = {};
-	char *auth_key = conn->binding ? channel_key : sess->sess_key;
+	char reauth_key[CIFS_KEY_SIZE] = {};
+	char new_key[CIFS_KEY_SIZE] = {};
+	char *auth_key = conn->binding ? channel_key :
+		((sess->state == SMB2_SESSION_VALID ||
+		  work->session_setup_reauth) ? reauth_key : new_key);
 	bool binding = conn->binding;
+	bool key_lock_held = false;
 	bool guest;
 	int sz, rc;
 
@@ -2498,6 +2503,19 @@ static int ntlm_authenticate(struct ksmbd_work *work,
 		sess->sign_required = true;
 	}
 
+	/*
+	 * Install the newly authenticated key only after the blocking
+	 * authentication backend has returned.  A valid-session
+	 * reauthentication used reauth_key and returned above, and a
+	 * channel binding uses channel_key; neither touches sess->sess_key.
+	 */
+	if (!guest && !conn->binding && !work->session_setup_reauth) {
+		mutex_lock(&sess->sess_key_lock);
+		key_lock_held = true;
+		memcpy(sess->sess_key, auth_key, SMB2_NTLMV2_SESSKEY_SIZE);
+		sess->sess_key_len = SMB2_NTLMV2_SESSKEY_SIZE;
+	}
+
 	if (!guest && smb3_encryption_negotiated(conn) &&
 			!(req->Flags & SMB2_SESSION_REQ_FLAG_BINDING)) {
 		conn->ops->generate_encryptionkey(conn, sess);
@@ -2542,6 +2560,10 @@ static int ntlm_authenticate(struct ksmbd_work *work,
 	}
 	rc = 0;
 out:
+	if (key_lock_held)
+		mutex_unlock(&sess->sess_key_lock);
+	memzero_explicit(reauth_key, sizeof(reauth_key));
+	memzero_explicit(new_key, sizeof(new_key));
 	if (binding)
 		memzero_explicit(channel_key, sizeof(channel_key));
 	return rc;
@@ -2558,10 +2580,15 @@ static int krb5_authenticate(struct ksmbd_work *work,
 	char *in_blob, *out_blob;
 	char channel_key[CIFS_KEY_SIZE] = {};
 	char reauth_key[CIFS_KEY_SIZE] = {};
+	char new_key[CIFS_KEY_SIZE] = {};
 	char *auth_key = conn->binding ? channel_key :
-		(work->session_setup_reauth ? reauth_key : sess->sess_key);
+		((work->session_setup_reauth ||
+		  sess->state == SMB2_SESSION_VALID) ?
+		 reauth_key : new_key);
 	bool binding = conn->binding;
+	bool key_lock_held = false;
 	bool guest;
+	unsigned int key_len = 0;
 	int in_len, out_len;
 	int retval;
 
@@ -2574,7 +2601,8 @@ static int krb5_authenticate(struct ksmbd_work *work,
 		(le16_to_cpu(rsp->SecurityBufferOffset) + 4);
 
 	retval = ksmbd_krb5_authenticate(sess, in_blob, in_len,
-					 out_blob, &out_len, auth_key);
+					 out_blob, &out_len, auth_key,
+					 &key_len);
 	if (retval) {
 		ksmbd_debug(SMB, "krb5 authentication failed\n");
 		if (retval != -EKEYREJECTED)
@@ -2619,6 +2647,18 @@ static int krb5_authenticate(struct ksmbd_work *work,
 		goto out;
 	}
 
+	/*
+	 * Install the GSS session key only after the blocking SPNEGO
+	 * request has returned.  A valid-session reauthentication used
+	 * reauth_key and returned above; a binding uses channel_key.
+	 */
+	if (!guest && !conn->binding) {
+		mutex_lock(&sess->sess_key_lock);
+		key_lock_held = true;
+		memcpy(sess->sess_key, auth_key, key_len);
+		sess->sess_key_len = key_len;
+	}
+
 	if ((!guest &&
 	     (conn->sign || server_conf.enforced_signing)) ||
 	    (req->SecurityMode & SMB2_NEGOTIATE_SIGNING_REQUIRED)) {
@@ -2666,7 +2706,10 @@ static int krb5_authenticate(struct ksmbd_work *work,
 	}
 	retval = 0;
 out:
+	if (key_lock_held)
+		mutex_unlock(&sess->sess_key_lock);
 	memzero_explicit(reauth_key, sizeof(reauth_key));
+	memzero_explicit(new_key, sizeof(new_key));
 	if (binding)
 		memzero_explicit(channel_key, sizeof(channel_key));
 	return retval;
-- 
2.98.0

