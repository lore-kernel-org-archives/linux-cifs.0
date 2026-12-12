Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797092482;
	b=sqD/wS7XauR8fjCYw30kKAa9EHmRInEx6ADJhRWxVC7+YC4vRsILiFm8we6zZL0WbLwb
	 puL9KP6A20ufmbtimKx8m7A6/gtqytu6XyxjABhjblSaU8LdghTwLWHR5mDNBgj3sVS1l
	 w7TD5pjFMm8df3+t8F4qHHZjZthbzNTAs4gEawqkX9BoMRqYSXTTugOId63hI1kbvKhWK
	 iudyBkhsq+65xu3RbjFnr8TocqoTuLV2AvORJPEaQOE/ZqaKG/BxcqWyut1zEZniTzN6l
	 5PVthpCi2VL7Qi01s+9owQa6d8PTa428Igvfjjohh8XdobAY0Oat1SXTmG+icdt3i2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797092482;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=BBmb7XcMmmBYuR1dI2xQSeNqA/b6t6NwH7kgh0CQ1ZY=;
	b=GzvvsbGjzsP+vNzXxcQtzoHK/JWfou9bMU/qn5XKqrujiUevhhNSBK7BCHH0/siOzN5/
	 Zma0QHoAPM4J3V93FKi976W4Wtx7cmZVo8dbQcFZH9YZNjYIwb7YUJ41OzGzxMXYxo+K4
	 Sq4X2A7e4as9Ng0MenGy4Uio4CdaNx2PYkvpovc4dczq+Jgv8uvTJFGHkr73HSRVs+Ukg
	 mIiXXBCbVWVf8qILXf8XzhXVXHR6WlgoCojcqOIX7hcqO4nFtuHg6rFA6zC6ZtOsuOFU2
	 y5TiONVs3xNWugg+eglxAdukxITBplkvzinszNWczeWhhyPSdbFx/xrxvWrpagZEzIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=boRDhdrO;
	arc=none smtp.remote-ip=74.125.227.133
Received: from mail-pj2-f5.google.com (mail-pj2-f5.google.com [74.125.227.133])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53455606A31A
	for <linux-cifs@vger.kernel.org>; Sat, 12 Dec 2026 16:21:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53455606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=boRDhdrO
Received: by mail-pj2-f5.google.com with SMTP id 98e67ed59e1d1-3b4be95e0aeso621917a91.1
        for <linux-cifs@vger.kernel.org>; Sat, 12 Dec 2026 08:21:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797092482; x=1797697282; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BBmb7XcMmmBYuR1dI2xQSeNqA/b6t6NwH7kgh0CQ1ZY=;
        b=boRDhdrOl1XuM/tIyGSnLRzIgl5hUdjWnaihWJfgtkZfM4YuQo9WyzpJLHiIyTyS1f
         Rsz75uDtfUMWToLpXQDXpeDG0WjrvgbuJyKB3n5wUXYt0l1bg85jmp/pN2hrtaCsfHtV
         uc/XKA81c4/++khY2E43IrqbBn+RCkYtcx09yyJgLdt6biM+iwLu50hhNuvX8p4GX2Jk
         oGM78hJ1B+WoMt/212r8h5YU3UW1lWYJfpvkCd3qXL6tDntpBMJL8bTb+Gsh0T280FaD
         kVjhMGHikpyBjXALHU0JLCF0B3agkwZJs4Lz4zif7u9vUJ5uZzfacQ6Y5ELeKtY+hecL
         ii2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797092482; x=1797697282;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BBmb7XcMmmBYuR1dI2xQSeNqA/b6t6NwH7kgh0CQ1ZY=;
        b=tcWHXL/f9SP/dHVRqVCtmDh9VSsZ3gmBbOgNMylPF/E+9M0iGs3H4squ4K7kr02by4
         4FD4vvfwxAU/zkRkOBz9ycpex78rwkL8J84C/S0uzNSnLYtv/v5nzL6hYVfz1/DzIeOJ
         PxtOgW7Voe3nMigBUMLFPqXyOTDI9UrPe0sQ59zRnnuZAH5lq+sOdTDjE7EXB/Ca03Cd
         o8oCjyUM48tqcLNcWX+WE7pCFpCa8M5pK1IUioSEZa3fz92mTSupNNeIx7LDJPmFiaco
         slcHZ8DdBdb40iwf15P9uGvHHFZz+itDPCrvybdxH46LQWisr5HX76o1ybVoC6sz9F8y
         WQgQ==
X-Forwarded-Encrypted: i=1; AL+hErEEzYwnyz1f2I77ViJp7MArq80uoNuPUvc1AgN4+F2KifJZAX30EsuX3Iarcsb8iboMMI7QYL7R1ZPe@vger.kernel.org
X-Gm-Message-State: AB4q+uFvCZEnPV012vDgqhzLm5Y8/VLXgumjoCTp7EP7+9Tet9qTf28C
	itAJpxftwOT9w8AjQpw+h6ajKfKGuxYriGe0K73cFltjN0244JudUmZ0
X-Gm-Gg: AZFdTZfEkdRyClEF8c0alHwJDkMU7IaLTI6LWQy082ju9KeOLRf0GPI21j1/ED0S2gP
	f1lQxsGMHL0P3QEovlEtIBP0CeVCnp/MIU2ewqkJ/jNh9qLaWQQjhRSPg/EP19hhQ+YQgvcp0r+
	S7ybFOSSWqRhn/gp0DvlfH3wF+0nwZWl05YKNhwi19wlXYp4oWCHjwu0jDBVq584kbkE4+zyUq+
	mCFHqQd1x0Wp2iK4wD7SjtovCQIh6pHPlcEgNu25a4ZVGucBTDIKmQDaCOr9guWWdCYHMgpc8zG
	XMd86u76DpRWkGf07bp/svHeYu6mjI18TpdQDtJb7KpYpzFTiwBUSZFeK0jnzw+S+EiNaDcx4dk
	khTNN2k9tZdfiASFwwOtoLgPE8j3Sw7cEQF5qMx4+Hm9mia7GrIZGlrb8NvgW7BHiqiGVt50KPh
	rfvk3b3hJ3RZxx5bhEhxWbEhPsnVOpU1sGP9f9KMS7GuVS6CboTKH1C2BBo1uiSWCNQpOONlvat
	IjnWs1LBN6yDqpLshUUm7t0gPFEV4c2wecjLvxdp/tGPIJG/urIRRGNz1tRIJ+N5IiwTdfk+1+R
	Z71CQcapZpIhCYVM/4zmUBoUlR9W4mgiu5iExjA=
X-Received: by 2002:a05:6a00:2e88:b0:8e1:4716:937d with SMTP id d2e1a72fcca58-8e9ea4c512emr1016968b3a.34.1797092481506;
        Sat, 12 Dec 2026 08:21:21 -0800 (PST)
Received: from localhost.localdomain ([111.55.8.72])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea44d937bbsm425393b3a.30.2026.12.12.08.21.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 08:21:20 -0800 (PST)
From: Hang Nan <nanx95726@gmail.com>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Steve French <stfrench@microsoft.com>,
	Paulo Alcantara <pc@manguebit.org>,
	Stefan Metzmacher <metze@samba.org>,
	ChenXiaoSong <chenxiaosong@kylinos.cn>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	linux-cifs@vger.kernel.org
Subject: [PATCH v3 3/4] ksmbd: do not derive encryption keys for guest sessions
Date: Sun, 13 Dec 2026 00:20:38 +0800
Message-ID: <20261212162039.61961-4-nanx95726@gmail.com>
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

A guest session has no session key: ntlm_authenticate() skips the
credential exchange for user_guest(), leaving sess->sess_key zeroed.
The session setup path nevertheless derived SMB3 encryption and
decryption keys from that all-zero key and advertised
SMB2_SESSION_FLAG_ENCRYPT_DATA when the global flag was set.

The derived key is computable by anyone who observed the negotiate
messages (the preauth hash) and the session id in the transform header,
so "encrypted" guest traffic was not confidential.  It also does not
match the key a real client derives, which breaks interoperable
use of encryption with guest access.

Only derive encryption keys for non-guest sessions, as MS-SMB2
3.3.5.5.3 requires.  Do not set the signing requirement for guest
sessions either, since they cannot sign, and refuse guest sessions
outright when encryption is mandatory instead of silently downgrading
them.  A share with encrypt-data now requires a session that actually
has encryption keys.

A related operation can install a guest session into work after an
outer transform belonging to another session was decrypted.  The RDMA
transform paths must therefore verify work->sess->enc before using the
session keys.

Fixes: ac090d9c90b0 ("ksmbd: fix guest connection failure with nautilus")
Signed-off-by: Hang Nan <nanx95726@gmail.com>
---
 fs/smb/server/smb2pdu.c | 59 ++++++++++++++++++++++++++++++++++-------
 1 file changed, 49 insertions(+), 10 deletions(-)

diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
index eafdd9218..284d87929 100644
--- a/fs/smb/server/smb2pdu.c
+++ b/fs/smb/server/smb2pdu.c
@@ -2373,6 +2373,7 @@ static int ntlm_authenticate(struct ksmbd_work *work,
 	char channel_key[CIFS_KEY_SIZE] = {};
 	char *auth_key = conn->binding ? channel_key : sess->sess_key;
 	bool binding = conn->binding;
+	bool guest;
 	int sz, rc;
 
 	ksmbd_debug(SMB, "authenticate phase\n");
@@ -2447,6 +2448,18 @@ static int ntlm_authenticate(struct ksmbd_work *work,
 		}
 	}
 
+	/*
+	 * Guest and anonymous sessions have no session key, so they can
+	 * neither sign nor encrypt.  Refuse them when encryption is
+	 * mandatory instead of silently downgrading the session.
+	 */
+	guest = (rsp->SessionFlags == SMB2_SESSION_FLAG_IS_GUEST_LE) ||
+		ksmbd_anonymous_user(sess->user);
+	if (guest && (server_conf.flags & KSMBD_GLOBAL_FLAG_SMB2_ENCRYPTION)) {
+		rc = -EKEYREJECTED;
+		goto out;
+	}
+
 	*previous_session_id = le64_to_cpu(req->PreviousSessionId);
 
 	/*
@@ -2460,14 +2473,14 @@ static int ntlm_authenticate(struct ksmbd_work *work,
 		return 0;
 	}
 
-	if ((rsp->SessionFlags != SMB2_SESSION_FLAG_IS_GUEST_LE &&
-	     (conn->sign || server_conf.enforced_signing)) ||
-	    (req->SecurityMode & SMB2_NEGOTIATE_SIGNING_REQUIRED)) {
+	if (!guest &&
+	    (conn->sign || server_conf.enforced_signing ||
+	     (req->SecurityMode & SMB2_NEGOTIATE_SIGNING_REQUIRED))) {
 		sess->sign = true;
 		sess->sign_required = true;
 	}
 
-	if (smb3_encryption_negotiated(conn) &&
+	if (!guest && smb3_encryption_negotiated(conn) &&
 			!(req->Flags & SMB2_SESSION_REQ_FLAG_BINDING)) {
 		conn->ops->generate_encryptionkey(conn, sess);
 		sess->enc = true;
@@ -2524,6 +2537,7 @@ static int krb5_authenticate(struct ksmbd_work *work,
 	char *auth_key = conn->binding ? channel_key :
 		(work->session_setup_reauth ? reauth_key : sess->sess_key);
 	bool binding = conn->binding;
+	bool guest;
 	int in_len, out_len;
 	int retval;
 
@@ -2548,6 +2562,17 @@ static int krb5_authenticate(struct ksmbd_work *work,
 
 	rsp->SecurityBufferLength = cpu_to_le16(out_len);
 
+	/*
+	 * Guest and anonymous sessions have no session key, so they can
+	 * neither sign nor encrypt.  Refuse them when encryption is
+	 * mandatory instead of silently downgrading the session.
+	 */
+	guest = user_guest(sess->user) || ksmbd_anonymous_user(sess->user);
+	if (guest && (server_conf.flags & KSMBD_GLOBAL_FLAG_SMB2_ENCRYPTION)) {
+		retval = -EKEYREJECTED;
+		goto out;
+	}
+
 	/*
 	 * If session state is SMB2_SESSION_VALID, We can assume
 	 * that it is reauthentication. And the user/password
@@ -2568,14 +2593,14 @@ static int krb5_authenticate(struct ksmbd_work *work,
 		goto out;
 	}
 
-	if ((rsp->SessionFlags != SMB2_SESSION_FLAG_IS_GUEST_LE &&
-	    (conn->sign || server_conf.enforced_signing)) ||
-	    (req->SecurityMode & SMB2_NEGOTIATE_SIGNING_REQUIRED)) {
+	if (!guest &&
+	    (conn->sign || server_conf.enforced_signing ||
+	     (req->SecurityMode & SMB2_NEGOTIATE_SIGNING_REQUIRED))) {
 		sess->sign = true;
 		sess->sign_required = true;
 	}
 
-	if (smb3_encryption_negotiated(conn) &&
+	if (!guest && smb3_encryption_negotiated(conn) &&
 	    !(req->Flags & SMB2_SESSION_REQ_FLAG_BINDING)) {
 		conn->ops->generate_encryptionkey(conn, sess);
 		sess->enc = true;
@@ -3212,9 +3237,9 @@ int smb2_tree_connect(struct ksmbd_work *work)
 		rsp->hdr.Id.SyncId.TreeId = cpu_to_le32(status.tree_conn->id);
 		share = status.tree_conn->share_conf;
 
-		/* A share that requires encryption needs a negotiated SMB3 cipher. */
+		/* A share that requires encryption needs a session that can encrypt. */
 		if (test_share_config_flag(share, KSMBD_SHARE_FLAG_ENCRYPT_DATA) &&
-		    !smb3_encryption_negotiated(conn)) {
+		    (!smb3_encryption_negotiated(conn) || !sess->enc)) {
 			ksmbd_tree_conn_disconnect(sess, status.tree_conn);
 			status.tree_conn = NULL;
 			share = NULL;
@@ -9968,6 +9993,14 @@ static int smb2_prep_rdma_read(struct ksmbd_work *work,
 	    !(conn->rdma_transform_ids & BIT(SMB2_RDMA_TRANSFORM_ENCRYPTION)))
 		return 0;
 
+	/*
+	 * The transform was decrypted with the session in the transform
+	 * header, but a related operation can have replaced work->sess.
+	 * Never use the result with a session that has no encryption keys.
+	 */
+	if (!work->sess || !work->sess->enc)
+		return -EACCES;
+
 	transform_type = SMB2_RDMA_TRANSFORM_TYPE_ENCRYPTION;
 	nonce_len = (conn->cipher_type == SMB2_ENCRYPTION_AES128_GCM ||
 		     conn->cipher_type == SMB2_ENCRYPTION_AES256_GCM) ?
@@ -10116,6 +10149,8 @@ static int smb2_parse_rdma_write_transform(struct ksmbd_work *work,
 		if (!(work->conn->rdma_transform_ids &
 		      BIT(SMB2_RDMA_TRANSFORM_ENCRYPTION)) || !work->encrypted)
 			return -EINVAL;
+		if (!work->sess || !work->sess->enc)
+			return -EACCES;
 		expected_nonce_len =
 			(work->conn->cipher_type == SMB2_ENCRYPTION_AES128_GCM ||
 			 work->conn->cipher_type == SMB2_ENCRYPTION_AES256_GCM) ?
@@ -10609,6 +10644,10 @@ static ssize_t smb2_write_rdma(struct ksmbd_work *work,
 	}
 	if (transform &&
 	    transform->type == SMB2_RDMA_TRANSFORM_TYPE_ENCRYPTION) {
+		if (!work->sess || !work->sess->enc) {
+			kvfree(data_buf);
+			return -EACCES;
+		}
 		ret = ksmbd_crypt_rdma(work->conn,
 				       work->sess->smb3decryptionkey,
 				       data_buf, length, transform->nonce,
-- 
2.56.1

