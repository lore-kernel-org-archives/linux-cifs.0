Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798617232;
	b=GFqJwZzt3GFR4Az4iDsUWhVO77+gY7Ikp/XoeQWPAK2f9Xl7Nr0KIFCP3INRgWfNokkJ
	 zDzizhWNz1btSynb78VeDI1gA1zrhpbSapRhXC9/a3RC0Izm0Drh6EhkFBulpSvXRa7d7
	 ErE0Js/AdA3lDaVXGuP+ka0fSLLzKmL4kBtBrOrpX4KViClN6/McEQwkK2z2o+L1SJK3x
	 TeR3UxgxJ06AiM27lj8HOY1Vn4gbEUs59lQYO4pzQhSsgg4WvhJC2KZVYRu0qW2Uk3QRq
	 DPl7dLyR4CJsvJDeOqHYKAxC4UcDN5yaVbDIApbeDpHBS6w7Bs7te6uPqwkGgwVgaQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798617232;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=uz3uqUO1MaH0oazAfbt62Qr2ck0HM747gY3HGyMt9L4=;
	b=pN9rctvQja5cFUp0O7HBu30Q5iwszl65T7NDSnCawphlt8LA+KbP6WuD7LnFLVfBcPzh
	 Savdv4+hlYBwHSJjI8JoRbai93g+x5QAaRLk4jsxxC4aDHvhEKoGyc5qLvX5cC/rz1jJk
	 a6rxdBMBV54zeTJ8GWu6yPXO2UPZK45HRFBQ0gR6Zq2IOK6S0JlMm06JcLu2hnCStobn7
	 kcyuX5aroo5ltKGn3j3/dw9jnrNSUmEF9YuDeX5e0d9AFAzmYvXed6tIgG0tDgGBy8QDs
	 Hf7fAyq/MtEGoGwGealuoIBcpWgfoW5GTJ/HGLsUGRxLjZv3Pay41Zmd29du4CG4O9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FNC7YFdY;
	arc=none smtp.remote-ip=74.125.229.9
Received: from mail-dy2-f9.google.com (mail-dy2-f9.google.com [74.125.229.9])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AAFC606A686
	for <linux-cifs@vger.kernel.org>; Wed, 30 Dec 2026 07:53:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9AAFC606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FNC7YFdY
Received: by mail-dy2-f9.google.com with SMTP id 5a478bee46e88-36a6ce64b95so1655398eec.1
        for <linux-cifs@vger.kernel.org>; Tue, 29 Dec 2026 23:53:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798617231; x=1799222031; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uz3uqUO1MaH0oazAfbt62Qr2ck0HM747gY3HGyMt9L4=;
        b=FNC7YFdYQBMpggBMYZZU150Ui4eLPLlSzupHSPYhxzMVuqbf4MTUARBCt9Rv5X26Jp
         S+NALyiy/v+6ke7yJx99qIacQUJc9v9RLlXPO0wt1yJsAoYKUn6JFBLhRcptCTy3bT0P
         RhZSYuxRrAIMJQ7qb+yf1gY2vvqJ52NPVitdoqW6lNfcPSVvuV1MERGc8PL185Hn5ivA
         UW3OZUUchDms4ubvG02zBq1XnZ9Mm56+PK7sc8NVwI+kpuPrrABfe7XVF9qzSB3r7P6u
         SMe5aCnneNXMktfn27QBdjQ0wOETqqJMGZrGSFvkS37cpbSaZMDnoEMqJ7ZOGCP4MBzO
         W2GQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798617231; x=1799222031;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uz3uqUO1MaH0oazAfbt62Qr2ck0HM747gY3HGyMt9L4=;
        b=Y0C5jfLt7QS4WIouZBUvOn+C9mQvVTFYAEgBMpAxBZ9VOHncy31+wyjYzjp1zRDSRi
         ACtC8M6A+kUBZQ02loRMBzudI8NHWgEtYlsDLdP7LzjXiNl4f9B6zrZ5sizXUufbjTNg
         nuHuoXVA9swiBFIuAnDny/J9+Sl78EB2pp8dumJQtcOD9rODhORYT1us4NYgxqHD4a/n
         SyJXi9zeCZKF0FiAz46u4MAXELF4MpXWywOVyhe1z0HsTd2tEXscXHSciQ6zviYpdDjA
         6YXWTHzIXX40BEo1a1KDhR9KUQFvXdbiDblB6W3ZRDKcCwMEgN37RHNxS2XBYfQ3klAu
         Z03A==
X-Forwarded-Encrypted: i=1; AL+hErFAGbFOII0ftqmi3LuAerXZ1lzFC8coq2xyYG5E+RDasB007e1XIuooyJjkCXIs3wjbjZcBkoL81o02@vger.kernel.org
X-Gm-Message-State: AB4q+uG7EbZ9jgJ9iC7m7DuG1+f8P8XorQki4+0rnUCSZzWyjA/G7dwA
	IAewOlXIMP/XGz+5cF+9eoSMo0SlWfLsqjEBIait+MbG68k/HIPa7KF+wrGE6HEokrFCZ3ZY
X-Gm-Gg: AZFdTZdyihlJVGdD9XX92m2oi/5hAzaSLutQkdJqlBVDA3lV4rtL7D1wjDl09LZoWw5
	KA10degwEaExp0THVecG5Om1Ulre2nxawEwyYzEReopZF5iukbDdX0w0NaZ83NnDP4NOymL/j6O
	JXLf7WXwEWBIdh/oxVYhXGbJHsTbNAmpYF0F88VBuYxz2QrdeWKu2kIoOtGvMCwsB0aDNh87Guv
	J5Oxe8cav4PC0fQOKQMHJLN0RAu+nVdCTk6f2Vc/JoarBMoj8GMIpg12hnD2AZAb9Hzvnhz68P4
	2DRqizn4moY3YZXtc5ARbxpeBhTJbYsiSK9El7ixmV4dNXBWeGZ9CBBun9byVI8AbsZW2V5BQmW
	ybcCG1xeZ2rVBNWHbfgzv+iN9a6p0RPyIDhlczlNzP//Phohn3VssKm/dz5e6RUG2ZfNQy/iXY/
	S3CDCHcmVL6a+fGhMrJCC3p9ieZtrJRnS/5OMKyMzyARy16/TZ53jq9gifjkdfUVd84WuUuAT2Z
	9abtxUK5y5sCNFUGYkqXZLyQ4mQZUNggNi9OeQqLzslyaul6RvwbHLCp6QnNShx4/uXm7vdnysA
	aFIbTMzfVCVnZQ+ZnoC9eb30dObL9UWkG+xU+ZZSBgVaGsQ7KdlmWAgAettuX218S6xFYZJXlU1
	EpaDN+O/3HRG6CYlbiX+jxW6jmKPndX19hdW8i/wYEttE
X-Received: by 2002:a05:693c:2293:b0:376:37a2:87f3 with SMTP id 5a478bee46e88-38b277d405fmr36319361eec.31.1798617230514;
        Tue, 29 Dec 2026 23:53:50 -0800 (PST)
Received: from localhost.localdomain (ec2-3-36-107-157.ap-northeast-2.compute.amazonaws.com. [3.36.107.157])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d153e04ddsm76874269eec.1.2026.12.29.23.53.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 23:53:50 -0800 (PST)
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
Subject: [PATCH v5 4/4] ksmbd: use the full session key for AES-256 encryption keys
Date: Wed, 30 Dec 2026 15:53:28 +0800
Message-ID: <20261230075328.247600-5-nanx95726@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261230075328.247600-1-nanx95726@gmail.com>
References: <20261230075328.247600-1-nanx95726@gmail.com>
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

This patch records the session key length returned by the authentication
backend and uses the full key in the SMB 3.1.1 AES-256 encryption KDF.
It also stages authentication keys in local buffers and installs
sess->sess_key under a new sess->sess_key_lock mutex after IPC returns.

Decide whether a request is a reauthentication before entering the
blocking authentication backend and preserve that decision across the
thread-sleeping IPC.  A session that expires while the backend is
running no longer makes the request fall through and overwrite the
live session key with a reauthentication key; the existing keys and
policy are kept and the session stays usable.

The NTLM reauthentication round 2 and Kerberos reauthentication use
local key buffers and jump through the common cleanup path, so
reauth_key/new_key are wiped on every success as well as every error.

A failed or concurrent SESSION_SETUP cannot overwrite the keys while
another authentication is in progress: a new session that already has
a user is rejected before authentication, and reauthentication returns
before the key installation block.

Signed-off-by: Hang Nan <nanx95726@gmail.com>
---
 fs/smb/server/auth.c              | 36 ++++++++++++++++++++------
 fs/smb/server/auth.h              |  2 +-
 fs/smb/server/mgmt/user_session.c |  2 ++
 fs/smb/server/mgmt/user_session.h |  3 +++
 fs/smb/server/smb2pdu.c           | 43 ++++++++++++++++++++++++++++---
 5 files changed, 74 insertions(+), 12 deletions(-)

diff --git a/fs/smb/server/auth.c b/fs/smb/server/auth.c
index 0db30b378..1f50a6646 100644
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
index f72487555..965e8dc85 100644
--- a/fs/smb/server/mgmt/user_session.h
+++ b/fs/smb/server/mgmt/user_session.h
@@ -70,10 +70,13 @@ struct ksmbd_session {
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
index 34afc7ec4..96fe6bec3 100644
--- a/fs/smb/server/smb2pdu.c
+++ b/fs/smb/server/smb2pdu.c
@@ -2390,8 +2390,10 @@ static int ntlm_authenticate(struct ksmbd_work *work,
 	struct ksmbd_user *user;
 	char channel_key[CIFS_KEY_SIZE] = {};
 	char reauth_key[CIFS_KEY_SIZE] = {};
+	char new_key[CIFS_KEY_SIZE] = {};
 	char *auth_key;
 	bool binding = conn->binding;
+	bool key_lock_held = false;
 	bool reauth;
 	bool guest;
 	int sz, rc;
@@ -2399,7 +2401,7 @@ static int ntlm_authenticate(struct ksmbd_work *work,
 	reauth = !binding &&
 		(work->session_setup_reauth ||
 		 sess->state == SMB2_SESSION_VALID);
-	auth_key = binding ? channel_key : (reauth ? reauth_key : sess->sess_key);
+	auth_key = binding ? channel_key : (reauth ? reauth_key : new_key);
 
 	ksmbd_debug(SMB, "authenticate phase\n");
 	if (conn->use_spnego) {
@@ -2524,6 +2526,19 @@ static int ntlm_authenticate(struct ksmbd_work *work,
 		sess->sign_required = true;
 	}
 
+	/*
+	 * Install the newly authenticated key only after the blocking
+	 * authentication backend has returned.  A reauthentication used
+	 * reauth_key and returned above, and a channel binding uses
+	 * channel_key; neither touches sess->sess_key.
+	 */
+	if (!reauth && !guest && !binding) {
+		mutex_lock(&sess->sess_key_lock);
+		key_lock_held = true;
+		memcpy(sess->sess_key, auth_key, SMB2_NTLMV2_SESSKEY_SIZE);
+		sess->sess_key_len = SMB2_NTLMV2_SESSKEY_SIZE;
+	}
+
 	if (smb3_encryption_negotiated(conn) &&
 	    !(req->Flags & SMB2_SESSION_REQ_FLAG_BINDING)) {
 		if (!guest) {
@@ -2570,7 +2585,10 @@ static int ntlm_authenticate(struct ksmbd_work *work,
 	}
 	rc = 0;
 out:
+	if (key_lock_held)
+		mutex_unlock(&sess->sess_key_lock);
 	memzero_explicit(reauth_key, sizeof(reauth_key));
+	memzero_explicit(new_key, sizeof(new_key));
 	if (binding)
 		memzero_explicit(channel_key, sizeof(channel_key));
 	return rc;
@@ -2587,17 +2605,20 @@ static int krb5_authenticate(struct ksmbd_work *work,
 	char *in_blob, *out_blob;
 	char channel_key[CIFS_KEY_SIZE] = {};
 	char reauth_key[CIFS_KEY_SIZE] = {};
+	char new_key[CIFS_KEY_SIZE] = {};
 	char *auth_key;
 	bool binding = conn->binding;
+	bool key_lock_held = false;
 	bool reauth;
 	bool guest;
+	unsigned int key_len = 0;
 	int in_len, out_len;
 	int retval;
 
 	reauth = !binding &&
 		(work->session_setup_reauth ||
 		 sess->state == SMB2_SESSION_VALID);
-	auth_key = binding ? channel_key : (reauth ? reauth_key : sess->sess_key);
+	auth_key = binding ? channel_key : (reauth ? reauth_key : new_key);
 
 	in_blob = (char *)&req->hdr.ProtocolId +
 		le16_to_cpu(req->SecurityBufferOffset);
@@ -2608,7 +2629,8 @@ static int krb5_authenticate(struct ksmbd_work *work,
 		(le16_to_cpu(rsp->SecurityBufferOffset) + 4);
 
 	retval = ksmbd_krb5_authenticate(sess, in_blob, in_len,
-					 out_blob, &out_len, auth_key);
+					 out_blob, &out_len, auth_key,
+					 &key_len);
 	if (retval) {
 		ksmbd_debug(SMB, "krb5 authentication failed\n");
 		if (retval != -EKEYREJECTED)
@@ -2654,6 +2676,18 @@ static int krb5_authenticate(struct ksmbd_work *work,
 		goto out;
 	}
 
+	/*
+	 * Install the GSS session key only after the blocking SPNEGO
+	 * request has returned.  A valid-session reauthentication used
+	 * reauth_key and returned above; a binding uses channel_key.
+	 */
+	if (!reauth && !guest && !binding) {
+		mutex_lock(&sess->sess_key_lock);
+		key_lock_held = true;
+		memcpy(sess->sess_key, auth_key, key_len);
+		sess->sess_key_len = key_len;
+	}
+
 	if ((!guest &&
 	     (conn->sign || server_conf.enforced_signing)) ||
 	    (req->SecurityMode & SMB2_NEGOTIATE_SIGNING_REQUIRED)) {
@@ -2703,7 +2737,10 @@ static int krb5_authenticate(struct ksmbd_work *work,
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

