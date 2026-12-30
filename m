Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798622123;
	b=s1XLwqlSmWzxJJ1bDzk2Upt4wkWM8YI2GRY7LqlaEcjm0yOrxddYGFRxAesnyRMeDa42
	 NTYnHBnHByiNueNnnave1SQAcGk4pyar6ox7FZr2ds0luZtsTc9EWQCg9paBb0RTtyJVX
	 iO7wjJwKJ00z97uMcDn+1NKTxgRhsrx9AXtyAC5CRBehiQCUkeOljvtZfHpS+O1Hn+xOK
	 Wp2R7faDbpfrwQaE85JcDjQRqNWdkHGiz8DJUefRsZW1/0SYRNPUDmG5uXT8ZB3jkUQ+9
	 itMesKI6MmIyCSV875/oc+3WrucpAunPKau3gQM44G8av8YNKw0hRNpOfDQmzgX290Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798622123;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=V1xlJqZmzrjprJCCAjEDrj8gPSG6bc6vK2uCa/9O8jU=;
	b=Umk8z9TyXt7FGBnyBL0aHIh5Y+HAJQ2iY35yynLfm7u/EguT5xmb+HEk456E2Lp2Dq+u
	 pXFBToAY/6Y9DfJ6BAjQGVqQhSykc9x4XzG8afgJ2njj2eGGMTHyRJjtiFtr6iK781o7g
	 WvqP+EqJqblQPdORgLmPc4fuQeScaiFLozLohCYLpepM22LQV0ZTJC7XcYpIcXzliXXcF
	 nRVj3RxoYaEmv2oMFRsse6vJE36vxO1z45Jh1v9muRAquxt3Bh8k0+AcxdH7TRUWffqLJ
	 g1mWHd8tFxlAbSAcxMXIQLIT7nRAqSF4Fbv4j47neH3yqunR+EOTiqUWZPtllFZcBjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wan+CFLV;
	arc=none smtp.remote-ip=74.125.229.9
Received: from mail-dy2-f9.google.com (mail-dy2-f9.google.com [74.125.229.9])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A1EA606A6AA
	for <linux-cifs@vger.kernel.org>; Wed, 30 Dec 2026 09:15:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A1EA606A6AA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wan+CFLV
Received: by mail-dy2-f9.google.com with SMTP id 5a478bee46e88-3678f64d078so817727eec.1
        for <linux-cifs@vger.kernel.org>; Wed, 30 Dec 2026 01:15:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798622122; x=1799226922; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=V1xlJqZmzrjprJCCAjEDrj8gPSG6bc6vK2uCa/9O8jU=;
        b=Wan+CFLVFr2J4knHLrLQx2MeaEtS6sZMu4j6ybhGtSD9QPw79ntPYtJtBDqCbqUHkZ
         +52KXH2on/pxhfgLxTa3RZfRkrs42YG1y7p5JMj4FboV/VWXLanTHAv/eQXmaHX3vYYb
         2Qght4nd+RlxLaiP6kFAM0WU8SXLA2jH0GDSqVtTz57edWjl8Ldse9szN/Xhu650IlO/
         5xPYET6aD6BjO0um2nMJ+wnfaGz2KAKflRbXH/aWhyytqiU+OSM8VDcKq98pTVtGXAFo
         +FEQ6pdbBko5Ukg59mPSsVlB1Y2/FHhUawmlDtPJod0VWCH2rysYny2W1fyGU44kyesn
         ZYUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798622122; x=1799226922;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=V1xlJqZmzrjprJCCAjEDrj8gPSG6bc6vK2uCa/9O8jU=;
        b=IsBWEIGCmLct9bVd2FpXlIsiVizb0C/rtNYzsopgLVhpyAdRmMG0BXB9ipjSf54TO2
         mZYEuyz8FeM/R2n7xGZth/AfnmfNdlaey43QO+9sBrYPRtnG1OqitC1jr91cZcFkN9f3
         KqfiEgy/wPi47ci+2Yv2fptYj7S3xK59lspsZN7aGDcLVoGUhCIujOMqnEDsEYayjXhJ
         x4oX7Fpg3UVIGLv4/jLOi69bNovCwwp5z5KY4R3IhEzvMrYnhp12RTM9kQDAjwi3cm09
         H56ZRO+5dwgyOi9Qm26rTFrLrR1Ql6PZk8uXxjlrksTm6BVuZCesbelyWH1hJv19WGu5
         gudQ==
X-Forwarded-Encrypted: i=1; AL+hErGYaAv9voQKAnsrG3q6oZex/nd6xdYHbJYSnDWopB0DPY1SrqesfKroABJuyUYMu87zbaVKfBHyc6g2@vger.kernel.org
X-Gm-Message-State: AB4q+uEQllmsuggNTxOi1cybABKRbLJTkxXW44YcdFdfb7jJLPtpUMFz
	0Cvl/tHV5VsD5N8YDmum5bMcTBBFjEvXplw4bRlgH2Zf/bJMJgE/npwr
X-Gm-Gg: AZFdTZeKXF/VSKPUwLKOX9eFtGrN3ZvJAOzn6dzug5f0G44LfCTcVFFMpvviG3gTYsw
	ZTGbF5q+3lvZldg13nN4WpamOPI9ZcA43+QltySAR9y8uxT7hdyDGIVjTpc4KJkQMkxrwu1msrQ
	w5pwwaHWEqYeA/cr2hnhvAmJ1B3orW+sRKCR1YMkmgV4sBNs5PUBBwPPdH+GXCU9SVruForedkC
	9+wPAiK6sgiS5+k3gKddVzQSBOzZBLXjB0qJDPApbAWXo9V37Yp7J1Hx/EAdYS/4p2nvWmFcYrc
	RMPGSGRsgVS8pPpN6iNaVjI64aYfugsHq2h/vTrm6/bf+Xf0hnw4/L6YHgTSURErrl+lWvGE04P
	NYREA0oCAkmYpoty873iDOOJTD2f5w3MQTfWVZpnJAQmRWCfT5sfrcownhpqHaPIWCnj6BFPsux
	cmnYxyVlEbUsFxfTsxMmbYFGGKtrFqE+zBIc5zay/yGtfcvj+M9WltO8TP9kxhau/HYGw4WsHAC
	VpFfaCg+wJhJwhXWkC1AHRVDm//MUYAxZRAz0Cha3tECcE4QMdEI8A0WTUrxzkZjrXH3tEy9Szy
	c6hfEzxSka/guwuXh02/eLUXRgPBzOpLLlDRfdGTm0PbaXHhk5J1gxKzMv7IzWaMw0ngxFQFFxl
	TklliApeeOhDwFVRNuvTqdR0GWdlBlaiTVSH0ybKMuqxmdQY=
X-Received: by 2002:a05:7300:1913:b0:378:314:4042 with SMTP id 5a478bee46e88-38b27893b4fmr40282139eec.14.1798622122070;
        Wed, 30 Dec 2026 01:15:22 -0800 (PST)
Received: from localhost.localdomain (ec2-13-214-34-247.ap-southeast-1.compute.amazonaws.com. [13.214.34.247])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d2c04302asm51803170eec.13.2026.12.30.01.15.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 01:15:21 -0800 (PST)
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
Subject: [PATCH v6 4/4] ksmbd: use the full session key for AES-256 encryption keys
Date: Wed, 30 Dec 2026 17:14:38 +0800
Message-ID: <20261230091438.302297-5-nanx95726@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261230091438.302297-1-nanx95726@gmail.com>
References: <20261230091438.302297-1-nanx95726@gmail.com>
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

Install sess->sess_key before enabling signing; signing decision readers
use smp_load_acquire() to pair with the release publication of
sess->sign.  A pipelined SMB 2.0/2.1 request can otherwise observe
signing enabled while sess->sess_key still contains the old or partially
copied key.

The NTLM and Kerberos success paths jump through the common cleanup path,
so reauth_key/new_key are wiped on every success as well as every error.
A failed or concurrent SESSION_SETUP cannot overwrite the keys while
another authentication is in progress.

Fixes: 5a0ca7700591 ("cifsd: add support for AES256 encryption")
Signed-off-by: Hang Nan <nanx95726@gmail.com>
---
 fs/smb/server/auth.c              | 36 +++++++++++++++++-----
 fs/smb/server/auth.h              |  2 +-
 fs/smb/server/mgmt/user_session.c |  2 ++
 fs/smb/server/mgmt/user_session.h |  3 ++
 fs/smb/server/server.c            | 10 ++++--
 fs/smb/server/smb2pdu.c           | 51 ++++++++++++++++++++++++++++---
 6 files changed, 87 insertions(+), 17 deletions(-)

diff --git a/fs/smb/server/auth.c b/fs/smb/server/auth.c
index eb152edcf..2c5b58154 100644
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
@@ -492,7 +493,7 @@ int ksmbd_krb5_authenticate(struct ksmbd_session *sess, char *in_blob,
 #else
 int ksmbd_krb5_authenticate(struct ksmbd_session *sess, char *in_blob,
 			    int in_len, char *out_blob, int *out_len,
-			    char *sess_key)
+			    char *sess_key, unsigned int *sess_key_len)
 {
 	return -EOPNOTSUPP;
 }
@@ -562,6 +563,7 @@ struct derivation {
 };
 
 static void generate_key(struct ksmbd_conn *conn, const char *sess_key,
+			 unsigned int sess_key_len,
 			 struct kvec label, struct kvec context, __u8 *key,
 			 unsigned int key_size)
 {
@@ -572,8 +574,7 @@ static void generate_key(struct ksmbd_conn *conn, const char *sess_key,
 	unsigned char prfhash[SMB2_HMACSHA256_SIZE];
 	struct hmac_sha256_ctx ctx;
 
-	hmac_sha256_init_usingrawkey(&ctx, sess_key,
-				     SMB2_NTLMV2_SESSKEY_SIZE);
+	hmac_sha256_init_usingrawkey(&ctx, sess_key, sess_key_len);
 	hmac_sha256_update(&ctx, i, 4);
 	hmac_sha256_update(&ctx, label.iov_base, label.iov_len);
 	hmac_sha256_update(&ctx, &zero, 1);
@@ -610,8 +611,8 @@ static int generate_smb3signingkey(struct ksmbd_session *sess,
 		sess_key = sess->sess_key;
 	}
 
-	generate_key(conn, sess_key, signing->label, signing->context, key,
-		     SMB3_SIGN_KEY_SIZE);
+	generate_key(conn, sess_key, SMB2_NTLMV2_SESSKEY_SIZE,
+		     signing->label, signing->context, key, SMB3_SIGN_KEY_SIZE);
 
 	if (!(conn->dialect >= SMB30_PROT_ID && signing->binding))
 		memcpy(chann->smb3signingkey, key, SMB3_SIGN_KEY_SIZE);
@@ -663,15 +664,34 @@ struct derivation_twin {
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
index 30d7d3f23..5f20f643b 100644
--- a/fs/smb/server/mgmt/user_session.c
+++ b/fs/smb/server/mgmt/user_session.c
@@ -485,6 +485,7 @@ void ksmbd_session_destroy(struct ksmbd_session *sess)
 		ksmbd_release_id(&session_ida, sess->id);
 	mutex_destroy(&sess->auth_lock);
 	ida_destroy(&sess->tree_conn_ida);
+	mutex_destroy(&sess->sess_key_lock);
 	kfree_sensitive(sess);
 	if (setup_conn) {
 		ksmbd_session_release_slot(setup_conn);
@@ -1072,6 +1073,7 @@ static struct ksmbd_session *__session_create(struct ksmbd_conn *conn, int proto
 	init_rwsem(&sess->rpc_lock);
 	init_rwsem(&sess->chann_lock);
 	mutex_init(&sess->auth_lock);
+	mutex_init(&sess->sess_key_lock);
 
 	if (ksmbd_init_file_table(&sess->file_table))
 		goto error;
diff --git a/fs/smb/server/mgmt/user_session.h b/fs/smb/server/mgmt/user_session.h
index c098ca467..e9236827e 100644
--- a/fs/smb/server/mgmt/user_session.h
+++ b/fs/smb/server/mgmt/user_session.h
@@ -72,10 +72,13 @@ struct ksmbd_session {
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
diff --git a/fs/smb/server/server.c b/fs/smb/server/server.c
index a90515fb2..93d551e1d 100644
--- a/fs/smb/server/server.c
+++ b/fs/smb/server/server.c
@@ -226,8 +226,9 @@ static int __process_request(struct ksmbd_work *work, struct ksmbd_conn *conn,
 		 * control request with no payload, so it remains usable as a
 		 * keepalive without a signature.
 		 */
-		if (work->sess->sign && !signed_req &&
-		    command != SMB2_ECHO_HE) {
+		/* Pairs with smp_store_release(&sess->sign, true). */
+		if (smp_load_acquire(&work->sess->sign) &&
+		    !signed_req && command != SMB2_ECHO_HE) {
 			if (command == SMB2_CANCEL_HE)
 				work->send_no_response = 1;
 			conn->ops->set_rsp_status(work, STATUS_ACCESS_DENIED);
@@ -274,6 +275,7 @@ static void __handle_ksmbd_work(struct ksmbd_work *work,
 	int rc;
 	bool is_chained = false;
 	bool sign_rsp;
+	bool signing;
 
 	if (conn->ops->is_transform_hdr &&
 	    conn->ops->is_transform_hdr(work->request_buf)) {
@@ -447,8 +449,10 @@ static void __handle_ksmbd_work(struct ksmbd_work *work,
 		 * that command. The response is still signed afterwards, once
 		 * its NextCommand and padding are final.
 		 */
+		/* Pairs with smp_store_release(&sess->sign, true). */
+		signing = work->sess && smp_load_acquire(&work->sess->sign);
 		sign_rsp = work->sess && !work->encrypted &&
-			   (work->sess->sign ||
+			   (signing ||
 			    smb3_11_final_sess_setup_resp(work) ||
 			    conn->ops->is_sign_req(work, command));
 
diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
index 71750b70f..88a0f0a53 100644
--- a/fs/smb/server/smb2pdu.c
+++ b/fs/smb/server/smb2pdu.c
@@ -1460,6 +1460,7 @@ void smb2_send_interim_resp(struct ksmbd_work *work, __le32 status)
 	struct smb2_hdr *rsp_hdr;
 	struct ksmbd_work *in_work = ksmbd_alloc_work_struct();
 	u16 command;
+	bool signing;
 
 	if (!in_work)
 		return;
@@ -1490,9 +1491,11 @@ void smb2_send_interim_resp(struct ksmbd_work *work, __le32 status)
 	 * checks and the response header for SMB3 command selection.
 	 */
 	command = work->conn->ops->get_cmd_val(work);
+	/* Pairs with smp_store_release(&sess->sign, true). */
+	signing = work->sess && smp_load_acquire(&work->sess->sign);
 	if (status != STATUS_PENDING && !work->encrypted && work->sess &&
 	    work->conn->ops->set_sign_rsp &&
-	    (work->sess->sign ||
+	    (signing ||
 	     (work->conn->ops->is_sign_req &&
 	      work->conn->ops->is_sign_req(work, command)))) {
 		in_work->sess = work->sess;
@@ -2433,8 +2436,10 @@ static int ntlm_authenticate(struct ksmbd_work *work,
 	struct ksmbd_user *user;
 	char channel_key[CIFS_KEY_SIZE] = {};
 	char reauth_key[CIFS_KEY_SIZE] = {};
+	char new_key[CIFS_KEY_SIZE] = {};
 	char *auth_key;
 	bool binding = conn->binding;
+	bool key_lock_held = false;
 	bool reauth;
 	bool sign_session;
 	bool guest;
@@ -2443,7 +2448,7 @@ static int ntlm_authenticate(struct ksmbd_work *work,
 	reauth = !binding &&
 		(work->session_setup_reauth ||
 		 sess->state == SMB2_SESSION_VALID);
-	auth_key = binding ? channel_key : (reauth ? reauth_key : sess->sess_key);
+	auth_key = binding ? channel_key : (reauth ? reauth_key : new_key);
 
 	ksmbd_debug(SMB, "authenticate phase\n");
 	if (conn->use_spnego) {
@@ -2563,6 +2568,19 @@ static int ntlm_authenticate(struct ksmbd_work *work,
 		goto out;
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
 	sign_session = (!guest &&
 			(conn->sign || server_conf.enforced_signing)) ||
 		       (req->SecurityMode & SMB2_NEGOTIATE_SIGNING_REQUIRED);
@@ -2625,7 +2643,10 @@ static int ntlm_authenticate(struct ksmbd_work *work,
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
@@ -2642,18 +2663,21 @@ static int krb5_authenticate(struct ksmbd_work *work,
 	char *in_blob, *out_blob;
 	char channel_key[CIFS_KEY_SIZE] = {};
 	char reauth_key[CIFS_KEY_SIZE] = {};
+	char new_key[CIFS_KEY_SIZE] = {};
 	char *auth_key;
 	bool binding = conn->binding;
+	bool key_lock_held = false;
 	bool reauth;
 	bool sign_session;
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
@@ -2664,7 +2688,8 @@ static int krb5_authenticate(struct ksmbd_work *work,
 		(le16_to_cpu(rsp->SecurityBufferOffset) + 4);
 
 	retval = ksmbd_krb5_authenticate(sess, in_blob, in_len,
-					 out_blob, &out_len, auth_key);
+					 out_blob, &out_len, auth_key,
+					 &key_len);
 	if (retval) {
 		ksmbd_debug(SMB, "krb5 authentication failed\n");
 		if (retval != -EKEYREJECTED)
@@ -2713,6 +2738,18 @@ static int krb5_authenticate(struct ksmbd_work *work,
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
 	sign_session = (!guest &&
 			(conn->sign || server_conf.enforced_signing)) ||
 		       (req->SecurityMode & SMB2_NEGOTIATE_SIGNING_REQUIRED);
@@ -2769,7 +2806,10 @@ static int krb5_authenticate(struct ksmbd_work *work,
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
@@ -2818,7 +2858,8 @@ static bool smb2_check_sess_setup_sign_req(struct ksmbd_work *work,
  */
 static bool smb2_sess_needs_protection(struct ksmbd_session *sess)
 {
-	if (sess->sign)
+	/* Pairs with smp_store_release(&sess->sign, true). */
+	if (smp_load_acquire(&sess->sign))
 		return true;
 	if (!sess->enc)
 		return false;
-- 
2.98.0

