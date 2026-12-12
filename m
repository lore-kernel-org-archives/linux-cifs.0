Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.202
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797092489;
	b=cpzDykGqLNXb1fV3jv8AfQ9AOoUI/rKlglYPSpuHwtyuhNiXJ9eT3A1xN6tFUMZXejoe
	 LBSk69VEx0MVIPQgiCkJc+SARkcTYFbrU3wyckvHJSXfDQMi9TbTQYOH7K26DaY3ll5n1
	 6PpobPjUOft307iXmSepmVG/oH6f54FKo7uAkH/r20mEbxp6UykF+yuLnitdomAV+p1Bp
	 J6icbYudksnXtrsclOTeF4kZljZLWAmHDwzRZfsxB8Isxp6eZzXU9PYc7FzTCRWE4aIfD
	 tepwoCllyL9csyXICB7JLl3wuJl9hCgr/N6SS+YwbLAonH2MF/vyypsnD5wwetLiymA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797092489;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=x/HZZBWshuT6EDYCD3BItUAkZld96+7nwQOfVXCZ0vo=;
	b=HCM03Aua7k/mQu50vCZEagDKOo8JC6kXZ/XbIs21nUEhHZz4fLSC+wIc3NM6L/Ce+DCR
	 xJuC+NSMDU9ra05WpQNdbhN2y6BtFBVU52qHJER0DbOuIa8Kz5b6i74VtghGUCh31M57c
	 sd9WrqcftRYWOEkxTAxhprW11jyuYXM1WN0aPASK85nmKsdIz60KrKjMpRShY+oJhw64I
	 esJaWM2awY0d6yzY8Jy2DXFRzvXczoAl97rHWOa35nvuGCCX21lJwdrtKKhMGI69020KA
	 jtTPTU1jz9U/FcESNdUMFY3W/56zcEByDZHDm/j2lqQxaK5rg/JQwKgeK28Soqk9X/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0p2MKyc7;
	arc=none smtp.remote-ip=74.125.227.202
Received: from mail-pi2-f10.google.com (mail-pi2-f10.google.com [74.125.227.202])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2600606A31A
	for <linux-cifs@vger.kernel.org>; Sat, 12 Dec 2026 16:21:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2600606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0p2MKyc7
Received: by mail-pi2-f10.google.com with SMTP id 41be03b00d2f7-ce116651417so1120282a12.0
        for <linux-cifs@vger.kernel.org>; Sat, 12 Dec 2026 08:21:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797092488; x=1797697288; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=x/HZZBWshuT6EDYCD3BItUAkZld96+7nwQOfVXCZ0vo=;
        b=0p2MKyc77PAKKgYi7MdmrTsuaJltBITJBpo+XtmWAk91GGu8RuYaNEAaQPHo5dLNFh
         PBXu5836gVsvovuEecWmGghTg5N+iEvqQMsvP38ls6/7B53lkrlQg3TXDb2o8ipndTdY
         d/+xHjA70F066WT7R5NylQ1uHfyffskgpnl3bYHGHWC8XX9T52EjiNAX0Y6sEpUpl1v5
         dBo+2WFjZkwrlr3gnwDvugu3iQQZLwBvuOzTvk9E50FzwnXq7CSW96T70eTOd579AWiE
         algTBz5rONuZkZS+bktWF86MvHfDmbmAsk7xcZNpePGzrpGBwXDEeMq9uAn468rftY+d
         D46A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797092488; x=1797697288;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=x/HZZBWshuT6EDYCD3BItUAkZld96+7nwQOfVXCZ0vo=;
        b=TUavLuazuvFZREiZZUtPEBsUjBynjlXgwzDCq+73mRyaneiKQHAWGMWDYfoihDk4Zv
         VfDghTON3kTjAlp5SYcGaJ+UOGBpWahLfiokhVFebVkUsRO/FQe7oLefkm6ZZb8Aw0J8
         EeR+wQcJspsmNk6Nar3LSHlgSQ3q5jp8/Za6akv0oGuOXXonrMBUinxWkN6liN5qceKl
         sOxWpUdXO3Pamx2aOaKohmSH1dWtwSyDMPoIQC+1p7Dou1yqchd3e42BFoEJsxIxY83W
         LeW4Nyavp7OPhViHqS70Iy1ls1LPyRdG6e/3H36evRqdn8rUMM//XDtbNYo13k0e6Ibw
         ah8g==
X-Forwarded-Encrypted: i=1; AL+hErGQKMdJpad+AvyeQfLTFd5xCtDakHeS6u4OOqGGqvRA0s6UtNLr9GwgFAFqjHkSI55tdB/3ER70vxD2@vger.kernel.org
X-Gm-Message-State: AB4q+uHnHFZSmSF8NNIgV3gglZfafUr9p4E0undoza0H3mLVpTVy14+8
	8XnYFyws2y+diOk6iK1euOVwEZFJ9TxT1BKVfZPU+t5ejstA2nREkE8m03oGtzJHhk4GGd7W
X-Gm-Gg: AZFdTZcpiP1WBYRf/K01d7NcwtshnAmqUl23nBz46XADVb8a67fIrTB6l/eEXSeaJ3c
	B3UItY6c6KYkovDGXuGPJFQhfN+X6Y42iHqADaJWeMiAlmOUNEx93AJvzkbT8kSyPGfWgmjSK/h
	DdW/ageQWhAKx8s/PuPH9klq3Nwy+5OUeHSSlzc3td/6P6XwhX5Rj4tGKGGS5MwY0YwKyXMzmjm
	YVKUccJEoL+AQD6ToyyowbpWVwpu55pBC+uzZE5LKL2M1HcsscUyLNEd05dMFXaQxCj9LDfDpEK
	cg68H6ekXx1v+8pa1llPE8FzT+YQq7Jx3isE6MfOPfirKxeMNpWvFe2ZmdBQeUgblZl9/85Kg5O
	iQTS2TpG17hK3uGqNcwYS+vSKnqw2dIo46fUmH2j061oYIGBstwYHIdDjiju/HTAjDeVI5CvXwr
	9GaFgLjQ+7+xa6d1XSxW1rk8L2x7dFHnQQ3TJZvE1Iu3+dwuHMjBtxsn+70JeG9KYEzv6Uf+GTt
	Jm56uS3q3PrFU7N/NHFbn2q6qrsuQ8uHyzFqmScY5ylscVqzdryKG57BJBzmESattCmyl6LcHxM
	H555He9cOiM3icKGT28XNCT25JJ8CxonNa3uLuQ9tBcNLMbQijliifg602qa
X-Received: by 2002:a05:6a00:2ea3:b0:8df:a2ac:69d1 with SMTP id d2e1a72fcca58-8e9e9c0111dmr1172772b3a.33.1797092487851;
        Sat, 12 Dec 2026 08:21:27 -0800 (PST)
Received: from localhost.localdomain ([111.55.8.72])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea44d937bbsm425393b3a.30.2026.12.12.08.21.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 08:21:27 -0800 (PST)
From: Hang Nan <nanx95726@gmail.com>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Steve French <stfrench@microsoft.com>,
	Paulo Alcantara <pc@manguebit.org>,
	Stefan Metzmacher <metze@samba.org>,
	ChenXiaoSong <chenxiaosong@kylinos.cn>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	linux-cifs@vger.kernel.org
Subject: [PATCH v3 4/4] ksmbd: use the full session key for AES-256 encryption keys
Date: Sun, 13 Dec 2026 00:20:39 +0800
Message-ID: <20261212162039.61961-5-nanx95726@gmail.com>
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
SMB2_ENCRYPTION_* constants, which are already __le16, and set the NTLM
key length only when establishing the session key rather than on a
channel binding.

The authentication backend writes sess_key and sess_key_len and then
derives keys from them.  Serialize that sequence with a per-session
mutex so concurrent channel reauthentications cannot mix a 16-byte key
length with a 32-byte key or vice versa.

Fixes: 5a0ca7700591 ("cifsd: add support for AES256 encryption")
Signed-off-by: Hang Nan <nanx95726@gmail.com>
---
 fs/smb/server/auth.c              | 33 +++++++++++++++++++++++++------
 fs/smb/server/mgmt/user_session.c |  2 ++
 fs/smb/server/mgmt/user_session.h |  3 +++
 fs/smb/server/smb2pdu.c           | 24 ++++++++++++++++++++++
 4 files changed, 56 insertions(+), 6 deletions(-)

diff --git a/fs/smb/server/auth.c b/fs/smb/server/auth.c
index 160cc0d2e..1cd8e5be1 100644
--- a/fs/smb/server/auth.c
+++ b/fs/smb/server/auth.c
@@ -477,6 +477,8 @@ int ksmbd_krb5_authenticate(struct ksmbd_session *sess, char *in_blob,
 	}
 
 	memcpy(sess_key, resp->payload, resp->session_key_len);
+	if (sess_key == sess->sess_key)
+		sess->sess_key_len = resp->session_key_len;
 	memcpy(out_blob, resp->payload + resp->session_key_len,
 	       resp->spnego_blob_len);
 	*out_len = resp->spnego_blob_len;
@@ -561,6 +563,7 @@ struct derivation {
 };
 
 static void generate_key(struct ksmbd_conn *conn, const char *sess_key,
+			 unsigned int sess_key_len,
 			 struct kvec label, struct kvec context, __u8 *key,
 			 unsigned int key_size)
 {
@@ -571,8 +574,7 @@ static void generate_key(struct ksmbd_conn *conn, const char *sess_key,
 	unsigned char prfhash[SMB2_HMACSHA256_SIZE];
 	struct hmac_sha256_ctx ctx;
 
-	hmac_sha256_init_usingrawkey(&ctx, sess_key,
-				     SMB2_NTLMV2_SESSKEY_SIZE);
+	hmac_sha256_init_usingrawkey(&ctx, sess_key, sess_key_len);
 	hmac_sha256_update(&ctx, i, 4);
 	hmac_sha256_update(&ctx, label.iov_base, label.iov_len);
 	hmac_sha256_update(&ctx, &zero, 1);
@@ -609,8 +611,8 @@ static int generate_smb3signingkey(struct ksmbd_session *sess,
 		sess_key = sess->sess_key;
 	}
 
-	generate_key(conn, sess_key, signing->label, signing->context, key,
-		     SMB3_SIGN_KEY_SIZE);
+	generate_key(conn, sess_key, SMB2_NTLMV2_SESSKEY_SIZE,
+		     signing->label, signing->context, key, SMB3_SIGN_KEY_SIZE);
 
 	if (!(conn->dialect >= SMB30_PROT_ID && signing->binding))
 		memcpy(chann->smb3signingkey, key, SMB3_SIGN_KEY_SIZE);
@@ -662,15 +664,34 @@ struct derivation_twin {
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
index 284d87929..9af0d0c58 100644
--- a/fs/smb/server/smb2pdu.c
+++ b/fs/smb/server/smb2pdu.c
@@ -2482,6 +2482,14 @@ static int ntlm_authenticate(struct ksmbd_work *work,
 
 	if (!guest && smb3_encryption_negotiated(conn) &&
 			!(req->Flags & SMB2_SESSION_REQ_FLAG_BINDING)) {
+		/*
+		 * NTLM establishes a 16-byte session key.  Do this only
+		 * when this connection's key really is sess->sess_key:
+		 * a channel binding uses a local key and must not change
+		 * the key length of the existing session.
+		 */
+		if (!conn->binding)
+			sess->sess_key_len = SMB2_NTLMV2_SESSKEY_SIZE;
 		conn->ops->generate_encryptionkey(conn, sess);
 		sess->enc = true;
 		if (server_conf.flags & KSMBD_GLOBAL_FLAG_SMB2_ENCRYPTION) {
@@ -2718,6 +2726,7 @@ int smb2_sess_setup(struct ksmbd_work *work)
 	unsigned int negblob_len, negblob_off;
 	u64 previous_session_id = 0;
 	bool authenticated = false;
+	bool key_lock;
 	int rc = 0;
 
 	ksmbd_debug(SMB, "Received smb2 session setup request\n");
@@ -2994,6 +3003,13 @@ int smb2_sess_setup(struct ksmbd_work *work)
 		goto out_err;
 	}
 
+	/*
+	 * A binding or a reauthentication of a still-valid session
+	 * keeps the existing key.  Only initial and expired-session
+	 * authentication update sess_key and its KDF inputs.
+	 */
+	key_lock = !conn->binding &&
+		   smb2_session_state(sess) != SMB2_SESSION_VALID;
 	if (server_conf.auth_mechs & conn->auth_mechs) {
 		rc = generate_preauth_hash(work);
 		if (rc)
@@ -3001,7 +3017,11 @@ int smb2_sess_setup(struct ksmbd_work *work)
 
 		if (conn->preferred_auth_mech &
 				(KSMBD_AUTH_KRB5 | KSMBD_AUTH_MSKRB5)) {
+			if (key_lock)
+				mutex_lock(&sess->sess_key_lock);
 			rc = krb5_authenticate(work, req, rsp, &previous_session_id);
+			if (key_lock)
+				mutex_unlock(&sess->sess_key_lock);
 			if (rc)
 				goto out_err;
 
@@ -3014,8 +3034,12 @@ int smb2_sess_setup(struct ksmbd_work *work)
 				rsp->hdr.Status =
 					STATUS_MORE_PROCESSING_REQUIRED;
 			} else if (negblob->MessageType == NtLmAuthenticate) {
+				if (key_lock)
+					mutex_lock(&sess->sess_key_lock);
 				rc = ntlm_authenticate(work, req, rsp,
 						       &previous_session_id);
+				if (key_lock)
+					mutex_unlock(&sess->sess_key_lock);
 				if (rc)
 					goto out_err;
 
-- 
2.56.1

