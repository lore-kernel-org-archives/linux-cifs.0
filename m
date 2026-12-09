Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796782387;
	b=4O8LJUktXvMaecx+ZyQorHGqLxsYWuGjD3KwigWigCvb8lJ/QIvfgBgtCJwzvJUDEkrS
	 wxx3q7xpfWbMmmqEno8jm3trK30EyA+1/Clx0irTmI+C1CtmR4ApmYLcvzg2cB4lsGK5W
	 ZDlZwWQTXIzvQNTslaTzzB6NIMu1o3NeXg6iksxRSXxhE2QZEV8+tRsC2w/WMkpxRBRpw
	 s8j+iW7Cj9U+NPYcYVOlWdKD+uOWydey8eRtgPM6ABOejG2nCaGvMBSDWFGLgFrcEIaGB
	 QeFjUZfGUxESz0qFVNENZAk7wHWB1UxEDjGYf8ehvKQ2P5S1/VWl9sIBh5KSilFF1+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796782387;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=8vrwuYBsogfPn2szUbVwWmFwm9jdEz1GBhijQxsmitc=;
	b=3huMadj3Mv8sCQMo4eIlG5/FdrJXCgXRfgWf8DV3liGblkYcM5SWuFsZlBCtiybyev17
	 JLOsq/QYojUfPBOFC6qhtpRJEe1+HIBMXcHpoiI3MvirI9zO4QAm2SW6ljClQOUeb0OHd
	 2HLPvC5bX+8XheT0E5N+ST+oGRQW+rRo1O0eRoI5+K4gqVnOj9mJy9n+mbonJ3G957Q5b
	 V+U4/ISHAds1U9FrGR4faLRhNaZM3O3oWAKZA/fwJeQmfGk8KPQcovjKuOUdFte12a0YW
	 E05pFnCdsxX9MHSSgrw3LH8CaZSwd5wVTHtpnphYcVDJYCs0WEhqo/jiHEZiNksgm0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LU7uAsNg;
	arc=none smtp.remote-ip=74.125.227.137
Received: from mail-pj2-f9.google.com (mail-pj2-f9.google.com [74.125.227.137])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA88A606A31D
	for <linux-cifs@vger.kernel.org>; Wed,  9 Dec 2026 02:13:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA88A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LU7uAsNg
Received: by mail-pj2-f9.google.com with SMTP id 98e67ed59e1d1-3b56fd1ac34so20442a91.1
        for <linux-cifs@vger.kernel.org>; Tue, 08 Dec 2026 18:13:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796782386; x=1797387186; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8vrwuYBsogfPn2szUbVwWmFwm9jdEz1GBhijQxsmitc=;
        b=LU7uAsNgWwEdXF7ItFgXR739QTJt078+rR0CaCV4sulY7ljy9IueSz+FVuPCDbtN7E
         hAW9oVdmJSSSi1ab9aYjInDDHogzvCTUAIFlLSOSe95jge+47pEbMhvx7VOTHmUReXBr
         kd0J9Bg+hz78AQK93cneh71xvDwRI7Cuwk4bWO+ZVCWV9RRA62DrOpDhC/lU0AUBEmjJ
         5ZxLMBblc2iCM0SuyuvIbjduYwjsycVVdIRHSmB3ZfMnJfVnITh1U2fxb4uqx0hI3S4i
         y/Dpel41EZhAXmSJacA50azWtXk12fioEFtXVN9gdy7FyfWSMo74/Hy8QP+VjIJAghsT
         4eJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796782386; x=1797387186;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8vrwuYBsogfPn2szUbVwWmFwm9jdEz1GBhijQxsmitc=;
        b=yO8MACwBTDg9DFh0F71tKxnXS8IFeJvH+jvbOGtPX8kW/AcxQNkJ4IOFlypm3LX7Vm
         6ei7ySpd9a8kG1OJbO86py4TEASFaWjjMOrX/YSRJcvjTItKizuxOckNjVe2DXyezWFO
         dKEOt6JdbJpApkVXvd+PySGl+Ye2z8RjdaPiuNbQ6fGEcguIrcDetrv2zE12HOBmYNaS
         2o8HQ+bkEN9/o86Gwqwq/NWHqH2kR4h407gt/kZqM4EtNfNsXO4mKdT/iHgwSkVi+zf1
         wua3ofGhXBEzeH22DIoFdxRYrPOqVz8OgU7ZyugQS6O9CeiIeeyfSGFu0nJmtS2EXHSA
         3q0w==
X-Forwarded-Encrypted: i=1; AL+hErEtEe7nliHYhLTpzVX97d+otX7JnciYiQQrEIf1HUeEyK/o8GSw1ZXn6Fuw12d7xGViEu2GKsfzby+/@vger.kernel.org
X-Gm-Message-State: APuU4Z+0Ttg6ciwFw+FGcYgPGKNlNoC3u8o7oypyFQSNsADgAAJLp//v
	GcgVsuyv1QZEWuKrXeyL+UOjMQhRVQUp/Nl2vrz+ZIjBM+ZyzzjjR16t4SjGupJPmvYCcZNT
X-Gm-Gg: AZFdTZcw7psi2Lr5w5R4hiho+06bCfy38yVRhoOazH8AwaTag9+OZ0U1XQmuCuo8bNg
	T9foP+/6P8hmLTcoToPn4DIirS+bxxP6uDdkpglG3wVX5HZqbEOPZxwnsz7jCpq3/LIxkpfQaX/
	cREgCvD3qBcv+tx1UCzbNU+beGknsn6joIY0e5y8pGXKo33az71qszShm5VQiCVLYqt3GDY3dll
	g6RFMF+/WV/xersAQs9fXteqyFOTT1hwc9F9/55zy6+CLTDCWS1WwRTWC7ugFlXDFAr64PbOC4V
	0R/FyyUYN7KtCBT10I8hjGPD+nXixWaPRdg/hgaGIBJ3kBTQaQbSBUyy9+b6lwFZB26I/P4vGRK
	70brdiGJ5xLhbAsKMWJxJwXgdwgTfImDAxVtKn8HULVv9uV92jCVKS4Y77IG+i3uImWS8qcXLPl
	fuXeX8sqhV+dLG0noZas/HhaGP+REBZAwbmIT1BPugRpqjGbzG2oCrSdMSnCAODXeTDNfyCDtXn
	D+TmBRrw/4t9YT6nMgF781Ye5/4EW7PIqkn7l+Hk48zXhCnY5CxzAnpzKCEp/JiEYzFo4O++8Z1
	e3t2HICdSnRNAkylIA/vg/h5ntYAXCglK9smwZk=
X-Received: by 2002:a05:6a20:e18a:b0:3eb:b2fc:bed7 with SMTP id adf61e73a8af0-41c5aa08b73mr1026051637.16.1796782386277;
        Tue, 08 Dec 2026 18:13:06 -0800 (PST)
Received: from localhost.localdomain ([111.55.8.72])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce174719609sm436646a12.16.2026.12.08.18.13.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 18:13:05 -0800 (PST)
From: Hang Nan <nanx95726@gmail.com>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Steve French <stfrench@microsoft.com>,
	Paulo Alcantara <pc@manguebit.org>,
	Stefan Metzmacher <metze@samba.org>,
	ChenXiaoSong <chenxiaosong@kylinos.cn>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	linux-cifs@vger.kernel.org
Subject: [PATCH 4/4] ksmbd: use the full session key for AES-256 encryption keys
Date: Wed,  9 Dec 2026 10:12:32 +0800
Message-ID: <20261209021232.197402-5-nanx95726@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209021232.197402-1-nanx95726@gmail.com>
References: <20261209021232.197402-1-nanx95726@gmail.com>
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
KDF for every dialect.  While here, convert cipher_type before
comparing it so the 256-bit L field is selected on big-endian too.

Signed-off-by: Hang Nan <nanx95726@gmail.com>
---
 fs/smb/server/auth.c              | 40 ++++++++++++++++++++++++-------
 fs/smb/server/mgmt/user_session.h |  1 +
 fs/smb/server/smb2pdu.c           |  2 ++
 3 files changed, 35 insertions(+), 8 deletions(-)

diff --git a/fs/smb/server/auth.c b/fs/smb/server/auth.c
index 9c143ac43..b30b90fa4 100644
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
@@ -570,17 +573,17 @@ static void generate_key(struct ksmbd_conn *conn, const char *sess_key,
 	__u8 L256[4] = {0, 0, 1, 0};
 	unsigned char prfhash[SMB2_HMACSHA256_SIZE];
 	struct hmac_sha256_ctx ctx;
+	u16 cipher_type = le16_to_cpu(conn->cipher_type);
 
-	hmac_sha256_init_usingrawkey(&ctx, sess_key,
-				     SMB2_NTLMV2_SESSKEY_SIZE);
+	hmac_sha256_init_usingrawkey(&ctx, sess_key, sess_key_len);
 	hmac_sha256_update(&ctx, i, 4);
 	hmac_sha256_update(&ctx, label.iov_base, label.iov_len);
 	hmac_sha256_update(&ctx, &zero, 1);
 	hmac_sha256_update(&ctx, context.iov_base, context.iov_len);
 
 	if (key_size == SMB3_ENC_DEC_KEY_SIZE &&
-	    (conn->cipher_type == SMB2_ENCRYPTION_AES256_CCM ||
-	     conn->cipher_type == SMB2_ENCRYPTION_AES256_GCM))
+	    (cipher_type == SMB2_ENCRYPTION_AES256_CCM ||
+	     cipher_type == SMB2_ENCRYPTION_AES256_GCM))
 		hmac_sha256_update(&ctx, L256, 4);
 	else
 		hmac_sha256_update(&ctx, L128, 4);
@@ -609,8 +612,8 @@ static int generate_smb3signingkey(struct ksmbd_session *sess,
 		sess_key = sess->sess_key;
 	}
 
-	generate_key(conn, sess_key, signing->label, signing->context, key,
-		     SMB3_SIGN_KEY_SIZE);
+	generate_key(conn, sess_key, SMB2_NTLMV2_SESSKEY_SIZE,
+		     signing->label, signing->context, key, SMB3_SIGN_KEY_SIZE);
 
 	if (!(conn->dialect >= SMB30_PROT_ID && signing->binding))
 		memcpy(chann->smb3signingkey, key, SMB3_SIGN_KEY_SIZE);
@@ -662,15 +665,36 @@ struct derivation_twin {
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
+	u16 cipher_type = le16_to_cpu(conn->cipher_type);
+
+	if ((cipher_type == SMB2_ENCRYPTION_AES256_CCM ||
+	     cipher_type == SMB2_ENCRYPTION_AES256_GCM) &&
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
 
diff --git a/fs/smb/server/mgmt/user_session.h b/fs/smb/server/mgmt/user_session.h
index c32dbc60c..64c519e5a 100644
--- a/fs/smb/server/mgmt/user_session.h
+++ b/fs/smb/server/mgmt/user_session.h
@@ -69,6 +69,7 @@ struct ksmbd_session {
 	__u8				*Preauth_HashValue;
 
 	char				sess_key[CIFS_KEY_SIZE];
+	unsigned int			sess_key_len;
 	u64				kerberos_expiry;
 
 	struct hlist_node		hlist;
diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
index 0640e0897..33cf01c92 100644
--- a/fs/smb/server/smb2pdu.c
+++ b/fs/smb/server/smb2pdu.c
@@ -2440,6 +2440,8 @@ static int ntlm_authenticate(struct ksmbd_work *work,
 		rc = -EKEYREJECTED;
 		goto out;
 	}
+	if (!guest)
+		sess->sess_key_len = SMB2_NTLMV2_SESSKEY_SIZE;
 
 	*previous_session_id = le64_to_cpu(req->PreviousSessionId);
 
-- 
2.56.1

