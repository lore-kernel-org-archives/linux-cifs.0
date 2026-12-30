Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798609406;
	b=BLqznAf9BW3DpZZbFZzk1XEhgODrTIaLyApU/IwDzlxQu5dJIpL4FSGFqHvJxLLpMS0m
	 zF3dzTnRax3anPcXb87CMfXucSCFVwxZwjUZOiKviTmjYVx1XAFab4tYbVjuGJbbHM5Rc
	 v92Pb1p4z32r+jWlGfCXXMEFfHgBN2u9BgEz0FdzwwbZFHUYQtG/xDDbySq7lPrFFtGPa
	 I6Ef3w5r55eTxtQHn8GJoIlWq3iuGB9aJbdh7P4mZ0PAS5mrtpR/hjYOcZa9m5RIIK1yF
	 XezZBmx0oVuKIUkcWieUWOqJJ4SF4ofWq7cpEKZ+2i6Do/YUsrg4+A9SIIDu9v07C7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798609406;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=h6JjrYXp1OzuQYdexOHCRm1nB+x95RM9MQFn0D0Er3U=;
	b=REjbT0Euer57k1/+3PN4X0tYkoL3+Eyo8fI3PS45uBehRr9WZI0TFOAeykhrV+dnGz/T
	 oDS4V1vtwu5kg4825Lu4w/N5TA+YtjgFxolR6KcRF+A6TcG9vYQPHEOf6PYJZsCj53SVk
	 akqTjxdXQkPvMPp3FxoIuq+wBpMffRmeJ5ohsLJGMl9rBZGYelmp/v1VYfW6PIR1WwpgR
	 g3RTYK0qCg1aEjt11C7jRYyNsKAG8A8fkIX5kyCZH97PNvCw5m9urKnPBmbQFsGUHgSLn
	 uYlAXmRR175gVuJq1dqlckqIlcySJjCZC3tBIz++xF/o78wjw8fBj34u3IFhhacBn1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="LO/yjv/V";
	arc=none smtp.remote-ip=74.125.227.136
Received: from mail-pj2-f8.google.com (mail-pj2-f8.google.com [74.125.227.136])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75E24606A335
	for <linux-cifs@vger.kernel.org>; Wed, 30 Dec 2026 05:43:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75E24606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LO/yjv/V
Received: by mail-pj2-f8.google.com with SMTP id d9443c01a7336-2f59daa6f98so50890415ad.1
        for <linux-cifs@vger.kernel.org>; Tue, 29 Dec 2026 21:43:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798609406; x=1799214206; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=h6JjrYXp1OzuQYdexOHCRm1nB+x95RM9MQFn0D0Er3U=;
        b=LO/yjv/VGp+Br3h2j+4JnFQwY4aw5zLWA4FH5AIPVaaZCxpKN1CCBo5SczhACmWAvc
         H9uVULBnWD1Cd0H8mScngYe0t/h8ta6mO6nHOVNgjdJRfzJstOvkLbrt/0zIvNKlxCy8
         kjWCwGcAIUjtMI09gq9ZNlXXCYH3ajIfrFScuVpzAJ+Yb/NhIp9XgADYDpbu2b5Zq8gO
         o5BrCroS0GIGby9gvqq7bBB6vDsEQpI799ugaYbI81LTg6Tyyp0+t5YxeS4CeDBobKnM
         rCEqsclnKQlhg2IukUfRkKwjN5A3y9ONJjE150r2OjiPC0JWkCOjePLBUMEN8ug1sz0Z
         4W5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798609406; x=1799214206;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=h6JjrYXp1OzuQYdexOHCRm1nB+x95RM9MQFn0D0Er3U=;
        b=nxIuLp0vHpNDeiNR4FIoYmLN2lYfc5DldCox7ZEQSxDK3iUf996UDPVPG6aEfFLNWm
         WnAzUXp5DzV42qPqfNc95hl1GxhkeOGFrjSXbZodkILzDnSyx90tyCcLwJmz7IVzFdZz
         7lnF+hXBgf96gffkORrCdcoT84ZN1U5JEQHwRdBGd8Gi3Lk9/ras33RtHlI3jlkBCJei
         901cuYD4MhHQP49xKNALxpJFg8PdkgjL3alm3yqkO1WUx1hohDyX0Vmvn6w/JJCp3W/K
         BuRGK9gjI0Gs/eOiF7R/QXYpwhsWG5lcOOA4PFlYBqokZdaRFqRMlzx7+cpx9ckwaE0Y
         emtw==
X-Forwarded-Encrypted: i=1; AL+hErGKwJndxH2OeRpj85tkRMy9joa3AC5dpD48zYO/trYGSpmIFuPqc1w8HcHSHMCylbO70leFVA/TO3pN@vger.kernel.org
X-Gm-Message-State: AB4q+uElWs5bvFMEfWcano686yPdje2F74gSlu5jpgkzWN0w0ONs1QwV
	Zd2/uZR1fH7LgAE94l14T6H4aFq0636ZXdR5PEwMIRYdHfjvFTd/j/PS
X-Gm-Gg: AZFdTZeU9dVVc4bxIz+JeIMaIBxRY9yDYx1RsYSWa9ecOIA3ClGAtSX5D6X4IfxsH2N
	KsfNj6jYHj0wNM4mfuGuPp3ZBqZkSpAJMLuMtv6S47irbMMpEBQiJelMDfTp149ROvsspBcySIR
	pOsW5TRRyYJgSd8m4HG0nrJgKrv52iNvod3Pd3XBU3zbJ/ILqjZ2NW1dTVNQsRZ+iyBbDm3EpDv
	S2yYPiClIq9UBJq+9xW4ObUQFO67MM+ST0Qowi5vatR21pO/0qeHlBNOgtn+wI/NIsQUz4RxrPb
	qkbZ05drdEj5TWZqDQG6nsO136K1FEeu/TPvvf6Hw2ArmVHK3PNppiVh9wi0GvtiEZxn75KTHmc
	lwogdzXzaLIVQ851oO8J5jiNATm3MYZaNlhgbkfRFcsOYRac1qnmfah1aoh8v8ughtW+9HfQ1VT
	FiClmD22i2NeyzUWPYyYiL7zxVhXXb9asmNETwco1gzLkDC80N2MNv0tJ385a2IKDGxWrcZTATE
	Plzh2vKHqcKL8Em9E8rbnomDaaO4s0g161K6GhWNtuYEQZrFNp/UjE41H2yhh1WHC+PmaGT0bWi
	U5bHbEf5LhhMmQpcx4gB7dq66Lq56JtKsL4A3vcIPoAPAkpDZuTOJdEHML76CQ==
X-Received: by 2002:a17:902:ec83:b0:2f7:337e:cfa6 with SMTP id d9443c01a7336-2f772128b9fmr254743825ad.26.1798609405711;
        Tue, 29 Dec 2026 21:43:25 -0800 (PST)
Received: from localhost.localdomain ([111.55.9.132])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f59b4b341esm219151795ad.1.2026.12.29.21.43.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 21:43:25 -0800 (PST)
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
Subject: [PATCH v4 3/4] ksmbd: do not derive encryption keys for guest sessions
Date: Wed, 30 Dec 2026 13:42:59 +0800
Message-ID: <20261230054300.204891-4-nanx95726@gmail.com>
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
3.3.5.5.3 requires.  Do not reject anonymous or guest session setup just
because the global encryption flag is set: MS-SMB2 3.3.5.5 only fails
that setup for an old dialect or a client without
SMB2_GLOBAL_CAP_ENCRYPTION.  A TREE_CONNECT to a share that requires
encryption still fails because the session has no encryption keys.

Keep the signing rule from MS-SMB2 3.3.5.5.3: a guest cannot sign, but if
the client sets SMB2_NEGOTIATE_SIGNING_REQUIRED, mark the session as
signing-required as for any other session.  Otherwise do not turn on
signing for guest sessions.

Report which kind of session was established: set
SMB2_SESSION_FLAG_IS_GUEST for user_guest() and
SMB2_SESSION_FLAG_IS_NULL for anonymous users, in both the NTLM and
Kerberos paths.  Leaving SessionFlags zero made a guest or anonymous
session look like a normal authenticated session to the client.

Publish sess->enc with smp_store_release() after generate_encryptionkey()
fills the key buffers, and read it with smp_load_acquire() in
ksmbd_get_encryption_key().  A pipelined encrypted request for an
IN_PROGRESS session can otherwise observe the flag before the key writes
are visible on weakly ordered CPUs.

A related operation can install a guest session into work after an
outer transform belonging to another session was decrypted.  The RDMA
transform paths must therefore verify work->sess->enc before using the
session keys.

Fixes: ac090d9c90b0 ("ksmbd: fix guest connection failure with nautilus")
Signed-off-by: Hang Nan <nanx95726@gmail.com>
---
 fs/smb/server/auth.c    |  5 ---
 fs/smb/server/smb2pdu.c | 70 +++++++++++++++++++++++++++++++++++------
 2 files changed, 61 insertions(+), 14 deletions(-)

diff --git a/fs/smb/server/auth.c b/fs/smb/server/auth.c
index 7cee3f130..4118af972 100644
--- a/fs/smb/server/auth.c
+++ b/fs/smb/server/auth.c
@@ -802,11 +802,6 @@ static int ksmbd_get_encryption_key(struct ksmbd_work *work, __u64 ses_id,
 		 * buffers.  Anyone can encrypt with those, and a decrypted request
 		 * skips the signing checks, so never decrypt with them.
 		 */
-		/*
-		 * IN_PROGRESS is a reauthentication of an established
-		 * session: its old encryption keys remain valid until the
-		 * second NTLM round completes.
-		 */
 		sess = ksmbd_session_lookup_all_states(work->conn, ses_id);
 		if (sess) {
 			int state;
diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
index c38b6d65a..741cb3fd9 100644
--- a/fs/smb/server/smb2pdu.c
+++ b/fs/smb/server/smb2pdu.c
@@ -2380,6 +2380,7 @@ static int ntlm_authenticate(struct ksmbd_work *work,
 	char channel_key[CIFS_KEY_SIZE] = {};
 	char *auth_key = conn->binding ? channel_key : sess->sess_key;
 	bool binding = conn->binding;
+	bool guest;
 	int sz, rc;
 
 	ksmbd_debug(SMB, "authenticate phase\n");
@@ -2410,6 +2411,7 @@ static int ntlm_authenticate(struct ksmbd_work *work,
 		 * on reauthetication.
 		 */
 		if (conn->binding == false && ksmbd_anonymous_user(user)) {
+			rsp->SessionFlags = SMB2_SESSION_FLAG_IS_NULL_LE;
 			ksmbd_free_user(user);
 			return 0;
 		}
@@ -2452,8 +2454,18 @@ static int ntlm_authenticate(struct ksmbd_work *work,
 			rc = -EPERM;
 			goto out;
 		}
+		if (conn->binding == false && ksmbd_anonymous_user(sess->user))
+			rsp->SessionFlags = SMB2_SESSION_FLAG_IS_NULL_LE;
 	}
 
+	/*
+	 * Guest and anonymous sessions have no session key, so they can
+	 * neither sign nor encrypt.  Do not derive SMB3 keys for them;
+	 * a share that requires encryption is refused at TREE_CONNECT.
+	 */
+	guest = (rsp->SessionFlags == SMB2_SESSION_FLAG_IS_GUEST_LE) ||
+		ksmbd_anonymous_user(sess->user);
+
 	*previous_session_id = le64_to_cpu(req->PreviousSessionId);
 
 	/*
@@ -2479,17 +2491,23 @@ static int ntlm_authenticate(struct ksmbd_work *work,
 		return 0;
 	}
 
-	if ((rsp->SessionFlags != SMB2_SESSION_FLAG_IS_GUEST_LE &&
+	if ((!guest &&
 	     (conn->sign || server_conf.enforced_signing)) ||
 	    (req->SecurityMode & SMB2_NEGOTIATE_SIGNING_REQUIRED)) {
 		sess->sign = true;
 		sess->sign_required = true;
 	}
 
-	if (smb3_encryption_negotiated(conn) &&
+	if (!guest && smb3_encryption_negotiated(conn) &&
 			!(req->Flags & SMB2_SESSION_REQ_FLAG_BINDING)) {
 		conn->ops->generate_encryptionkey(conn, sess);
-		sess->enc = true;
+		/*
+		 * Publish sess->enc only after
+		 * generate_encryptionkey() has written the key
+		 * buffers; readers pair this with
+		 * smp_load_acquire() in ksmbd_get_encryption_key().
+		 */
+		smp_store_release(&sess->enc, true);
 		if (server_conf.flags & KSMBD_GLOBAL_FLAG_SMB2_ENCRYPTION) {
 			rsp->SessionFlags = SMB2_SESSION_FLAG_ENCRYPT_DATA_LE;
 			sess->enc_required = true;
@@ -2543,6 +2561,7 @@ static int krb5_authenticate(struct ksmbd_work *work,
 	char *auth_key = conn->binding ? channel_key :
 		(work->session_setup_reauth ? reauth_key : sess->sess_key);
 	bool binding = conn->binding;
+	bool guest;
 	int in_len, out_len;
 	int retval;
 
@@ -2567,6 +2586,19 @@ static int krb5_authenticate(struct ksmbd_work *work,
 
 	rsp->SecurityBufferLength = cpu_to_le16(out_len);
 
+	/*
+	 * Guest and anonymous sessions have no session key, so they can
+	 * neither sign nor encrypt.  Do not derive SMB3 keys for them;
+	 * a share that requires encryption is refused at TREE_CONNECT.
+	 */
+	guest = user_guest(sess->user) || ksmbd_anonymous_user(sess->user);
+	if (!conn->binding) {
+		if (user_guest(sess->user))
+			rsp->SessionFlags = SMB2_SESSION_FLAG_IS_GUEST_LE;
+		else if (ksmbd_anonymous_user(sess->user))
+			rsp->SessionFlags = SMB2_SESSION_FLAG_IS_NULL_LE;
+	}
+
 	/*
 	 * If session state is SMB2_SESSION_VALID, We can assume
 	 * that it is reauthentication. And the user/password
@@ -2587,17 +2619,23 @@ static int krb5_authenticate(struct ksmbd_work *work,
 		goto out;
 	}
 
-	if ((rsp->SessionFlags != SMB2_SESSION_FLAG_IS_GUEST_LE &&
-	    (conn->sign || server_conf.enforced_signing)) ||
+	if ((!guest &&
+	     (conn->sign || server_conf.enforced_signing)) ||
 	    (req->SecurityMode & SMB2_NEGOTIATE_SIGNING_REQUIRED)) {
 		sess->sign = true;
 		sess->sign_required = true;
 	}
 
-	if (smb3_encryption_negotiated(conn) &&
+	if (!guest && smb3_encryption_negotiated(conn) &&
 	    !(req->Flags & SMB2_SESSION_REQ_FLAG_BINDING)) {
 		conn->ops->generate_encryptionkey(conn, sess);
-		sess->enc = true;
+		/*
+		 * Publish sess->enc only after
+		 * generate_encryptionkey() has written the key
+		 * buffers; readers pair this with
+		 * smp_load_acquire() in ksmbd_get_encryption_key().
+		 */
+		smp_store_release(&sess->enc, true);
 		if (server_conf.flags & KSMBD_GLOBAL_FLAG_SMB2_ENCRYPTION) {
 			rsp->SessionFlags = SMB2_SESSION_FLAG_ENCRYPT_DATA_LE;
 			sess->enc_required = true;
@@ -3231,9 +3269,9 @@ int smb2_tree_connect(struct ksmbd_work *work)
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
@@ -9987,6 +10025,14 @@ static int smb2_prep_rdma_read(struct ksmbd_work *work,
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
@@ -10135,6 +10181,8 @@ static int smb2_parse_rdma_write_transform(struct ksmbd_work *work,
 		if (!(work->conn->rdma_transform_ids &
 		      BIT(SMB2_RDMA_TRANSFORM_ENCRYPTION)) || !work->encrypted)
 			return -EINVAL;
+		if (!work->sess || !work->sess->enc)
+			return -EACCES;
 		expected_nonce_len =
 			(work->conn->cipher_type == SMB2_ENCRYPTION_AES128_GCM ||
 			 work->conn->cipher_type == SMB2_ENCRYPTION_AES256_GCM) ?
@@ -10628,6 +10676,10 @@ static ssize_t smb2_write_rdma(struct ksmbd_work *work,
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
2.98.0

