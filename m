Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.132
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797086549;
	b=J0SWPqNNNTtbyiT3M6fYdD+vGEK7VRAvG9ojXsn2lXmniqJUdCwFI/qSPtQDFv3fR2j+
	 S7qDhIO8wxJjN0D2k4whEHXV9tgIIW0ro7eMJEeAlkTSJU8mDg/EZMR20oxkBR0tIg/4x
	 7FywBmXLRChccSL16h7TLZt6Ca4qeXq9OK4hlWJZFYkIfWN2fUYKlUyiTGVSsxGownV9K
	 qPctgbJyK8vV14dMOte7k/NJVl0bLsQ2LLWVB5VN6NMv9Fk51sbp8yl2Ex9xQKYyhGihU
	 pb9dvuPfGGzjwBCs+NAM+H96EuuvlSEZ35QRHCdBgE09O78gp93VNoFetHC2KbTCyxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797086549;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+TPCl3yJXE2Wg+xEUwcajVTxFpNBg4IacXUh5Rr4mCc=;
	b=iq3+ok2uKu8sOVWNQPd6stvmTqvWLiz31tU43b1tvDuQiEevDxTdMTKfqBzzUxyq+bek
	 zEBX/kzafHYgRquVnVHGO7hrz5at/xri3Cfa/Zqe8nYdgP9WyUnSi5PEQUSFfbOLRhGwl
	 oXSzKvu1tlWdpe+mNJBmJ2t8uHpMK8WO0UocfBZw/j/irfmvAPY4/npYAXNuuw88Eo29b
	 FBUuOBYwL/KFpwqomKEeRhQrwARYxalmlaAGxte9LvYVSE2XNdlF0pR667w7miJl5tH3X
	 6OyCQni0r6DJC9tt2gUwBhSGRxJ5fR1j5hZOVVbl02anzMRC7FIkwoPA2jiKTkof1UA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="bmSGkC/q";
	arc=none smtp.remote-ip=74.125.227.132
Received: from mail-pj2-f4.google.com (mail-pj2-f4.google.com [74.125.227.132])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21B00606A31A
	for <linux-cifs@vger.kernel.org>; Sat, 12 Dec 2026 14:42:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21B00606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bmSGkC/q
Received: by mail-pj2-f4.google.com with SMTP id d9443c01a7336-2f04824c47bso5794885ad.1
        for <linux-cifs@vger.kernel.org>; Sat, 12 Dec 2026 06:42:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797086548; x=1797691348; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+TPCl3yJXE2Wg+xEUwcajVTxFpNBg4IacXUh5Rr4mCc=;
        b=bmSGkC/qgtx92ovh8XGk2x2ciInLrVMYwt1FSety3xN8/fWfMqNKE2Ko8uyFoafoTQ
         O6wEl/j8DHwj3+ITv/TtRU0l/Vgyx5b+rFvR2XcyS57Xmj6P52UUBmFAkW4sabATK+BT
         CvsyCQngV0rGNCQ6oNzIEm3tKCW4uHEx9Qb8u1yfTAskGs4pmEOSJu7yYH3bhxpAfzUK
         u7T7tT+KIZ9SSUxuTG5IZHQ3sWhTnw+IjJ9wcEk5BoneE6RRKIoTCe6x0I6840ipjqyG
         76MElwbxaWDDGgcYHZdP61NancJ1EifagKVvp99X19R1pjUu2Urg21w2my2wpD/mH7c+
         7vew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797086548; x=1797691348;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+TPCl3yJXE2Wg+xEUwcajVTxFpNBg4IacXUh5Rr4mCc=;
        b=mT8FXMQYEoqRBU8HalZ0y6s0QM8RAJzYWqV0dFzfGmxLHX80rvHP8421RKF8GixqhD
         osGpZGFfB37QO4ZDfRCt+IH4snJbOzJWU6ddgpKUhHV+Ii91J+Avbnl9ea8OAM8uzAYJ
         1lbwNML+ZZDJGg4RvIsl7DVycfLSKFDYEdiEX3cdCUBUiUk3N3MQMi3pp9ySCnHdZdtw
         FOqrf+PuefM+bjY2swxY2ihHoKyJkj5pISPtdrd9EDp+Ep2nBJCOtMnjvLsI5FpWW0Fo
         sObc9uMNBjyjRtaKBnq8tVDMslng75yYon96k3cV1nEwqdTrr24f1+UktMCl9Aw9XVhT
         dhFQ==
X-Forwarded-Encrypted: i=1; AL+hErF6VsofIEGdz0QhnDbcRigT7wTLbt62uewXSaBRcQi2EXaiZromuh9dF6vs9bmiFSH8pLrSQy6KP/mD@vger.kernel.org
X-Gm-Message-State: AB4q+uHfHKNOMFz/npoaHHE2qaTXeLF5Wv9IhfT31Tr9SfiD7MOA9/A8
	INE5j6ysxMjzf4SEaySJhhyjl0sKdFjXuJo7erVlXcOdC6SVhVzmjHaL
X-Gm-Gg: AZFdTZc6p7GLSDLn43PcvpdtbbBUd/ie1I77oyjdStVIJKStYXBt0tn+H/DVvfrmfzi
	fsLOL8xpUa4GxvMBYG8qy/zjRS9aYFV6l2MOcXNuph9hxPpyRBvO08p05zFO8ABPdqSSaHyLaG7
	W9YiwVl6Car/IeUcn6ykgEW5+3EXR+J6HqTZpzz4JreXLF7gMVSfyN01Xd+aaoe2aN7pJcx7yR1
	6oK9HnmCzO8kKhW3wae/uwIrw+jhSHvfMXLmctLmSUSchDfjMQWvcEfTYwbJLbbQ/SZ7RioLecW
	Nok2e8+m/x/DW80yAYZA9K5vK8wrIFCC5TbxTCu1+JNUFvVPbnkiyVQl4nPAeS4yauHTZkYvKtQ
	DYjT/GyTvru84TfQlESnNRsFlCbwvIQktweir1Yd6SDZ4Lo9tuzUabxR0h9OMCaNTxZ1BKQ64yV
	kXFkvKZ89p//faFYp3m5fwqRSJoR560dSRfDJ7LBmLL0OHmedU1NKSW/lX9n0kYQBpwXtifp+Oa
	VIIryqlXIFKDOJiVNS2TM77I/gQnp2tJ3Rkr7wYKBr8TAvFyU37pU4U4kAts5yigf6zSTcqdthN
	8qtNt+cQ0J+gpS6+sLA4You6l6v73klhaLTWOudL
X-Received: by 2002:a17:902:f791:b0:2ef:ed4d:d694 with SMTP id d9443c01a7336-2f4a920e1f9mr8424075ad.4.1797086548278;
        Sat, 12 Dec 2026 06:42:28 -0800 (PST)
Received: from localhost.localdomain ([111.55.8.72])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b307896esm4075555ad.17.2026.12.12.06.42.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 06:42:27 -0800 (PST)
From: Hang Nan <nanx95726@gmail.com>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Steve French <stfrench@microsoft.com>,
	Paulo Alcantara <pc@manguebit.org>,
	Stefan Metzmacher <metze@samba.org>,
	ChenXiaoSong <chenxiaosong@kylinos.cn>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	linux-cifs@vger.kernel.org
Subject: [PATCH v2 4/4] ksmbd: use the full session key for AES-256 encryption keys
Date: Sat, 12 Dec 2026 22:41:19 +0800
Message-ID: <20261212144119.40247-5-nanx95726@gmail.com>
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
 fs/smb/server/smb2pdu.c           | 12 +++++++++++
 4 files changed, 44 insertions(+), 6 deletions(-)

diff --git a/fs/smb/server/auth.c b/fs/smb/server/auth.c
index 9c143ac43..6f75415a6 100644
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
index 04bbad1fb..629c97392 100644
--- a/fs/smb/server/smb2pdu.c
+++ b/fs/smb/server/smb2pdu.c
@@ -2473,6 +2473,14 @@ static int ntlm_authenticate(struct ksmbd_work *work,
 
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
@@ -2992,7 +3000,9 @@ int smb2_sess_setup(struct ksmbd_work *work)
 
 		if (conn->preferred_auth_mech &
 				(KSMBD_AUTH_KRB5 | KSMBD_AUTH_MSKRB5)) {
+			mutex_lock(&sess->sess_key_lock);
 			rc = krb5_authenticate(work, req, rsp, &previous_session_id);
+			mutex_unlock(&sess->sess_key_lock);
 			if (rc)
 				goto out_err;
 
@@ -3005,8 +3015,10 @@ int smb2_sess_setup(struct ksmbd_work *work)
 				rsp->hdr.Status =
 					STATUS_MORE_PROCESSING_REQUIRED;
 			} else if (negblob->MessageType == NtLmAuthenticate) {
+				mutex_lock(&sess->sess_key_lock);
 				rc = ntlm_authenticate(work, req, rsp,
 						       &previous_session_id);
+				mutex_unlock(&sess->sess_key_lock);
 				if (rc)
 					goto out_err;
 
-- 
2.56.1

