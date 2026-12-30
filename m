Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798622119;
	b=EnplFHNs24H4g8WUtoBUBPiWfAs4iuy1ZEzz8xCtOIpFX5mR4+dsYdoYEpUIw47YOpIc
	 a6wj8hbxxRdk7t8oZay1Sa9wTBj4DE4aQs2JpeI0UtbvY+qiRRGBkvgwNoTtBwDvgF8Iu
	 inpZRKGroWrrr75Mi6ADV+D/CfkUisJjC2rMapP8vZx8WVI6xD2Yi6d5qpwhZQL60dbrC
	 /UYL23XUt40VYRH+WjTC5g27bVbLdU0+X4ZnQPg5CvLLFYGB/rhHGFr+iG1MiNJ9rREUc
	 XHudEZGHVH41qCUZcHP4UU0ktafOHSX/TJE0cgcodGOWcUmLq/mVwxTfc1T1pQV9udA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798622119;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SPZKlGxpRErMYVEnyHdJAmvDlOC7BihTiOsQoLw4RnM=;
	b=LCCLSOhQI0XwWWNyB7D0+dNHiXSkVN52hGbw+A9OrYa/OboIak+Qejht5Gdwa+rhC8tT
	 w+4+oECqd+jC9nMmWaByrLSvIb98PFqT2aFMgxL0Du7SY/Xdkavs/QvqBDYf52RWL90UC
	 T5AWssqpqBaQYb+H8a3Qc2rww8+6017LN9qoJfS3Ed/DM5VnBuBgyf4IcA+USwrRZ7f3k
	 3FnvRpcVq3ODNyRf6XWWTpGIjBxopqbJDSm2fmRsH84762rTga9sumsupyLA7E6AIW+wH
	 J9EHcl75aDkqKM3ejoN201faijYtJv/n3LOttZ9DnTjP2lpxTFjUKhWY9IZZp62Gc4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jZkrf3a5;
	arc=none smtp.remote-ip=74.125.229.6
Received: from mail-dy2-f6.google.com (mail-dy2-f6.google.com [74.125.229.6])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB7FE606A68A
	for <linux-cifs@vger.kernel.org>; Wed, 30 Dec 2026 09:15:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB7FE606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jZkrf3a5
Received: by mail-dy2-f6.google.com with SMTP id 5a478bee46e88-38d75e27ae4so377826eec.1
        for <linux-cifs@vger.kernel.org>; Wed, 30 Dec 2026 01:15:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798622118; x=1799226918; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SPZKlGxpRErMYVEnyHdJAmvDlOC7BihTiOsQoLw4RnM=;
        b=jZkrf3a5XW/XM7l0ts5JMnujyiQze9d4Bf/Gxe/rrBZyUVg5HYOeZ2bP4PxM1x5V91
         f/tlz4vn5bjusIkvBgBsLvKlk9dNSnzmO81JvxtWcmjRZAXOz8ccHMzxa7KXPWOzZZkL
         nZRTZsr3T2tC+3rTdCkMTI1aHgPsjr70S67utptwHvMHy7nyxGNW5LHr6vKbcSRSgXkO
         J4iLcTajB1fTao5aiuHhGA3xZQsa4qg0Cdl9gQUQTbNvVcBKcGMQvP0BxOcTqExQucbX
         vpXrlcZ74zFF9PgtEhk9G3hQUrm33uC17osw3VuTZLx45nqPcGx+XPTeNY06BdXWMmkl
         JoTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798622118; x=1799226918;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SPZKlGxpRErMYVEnyHdJAmvDlOC7BihTiOsQoLw4RnM=;
        b=18GuPzKgBzI2HSnVyK4cuOonQSIqI4L5JuoATUMzSUen+kdO34h57E3TKoeXXYsU9e
         hJHdCfAnhtIxl5o+k8IJ3zgjK6e4QIf+cGXdwVGOr4otuhGv0l7Ie0/0GsrhsDHaIJLo
         ggDFhH5EA4rxByIt2VKYGK2FV2h13tD5/rL++ntPJO/hsPWoCRlzzhxgOkblmPZPylR6
         6cmix5Q85JikDT0suudlc65637gv63g4F1wAMW3tn/2G6zmDzgR9uAsSp5QpprQ0VO9w
         M21QBkJHL1nNk8suoBVona8tAU4hqYlQ7dd+EKsEVabmvKMRUNrkzFfuzwW/Po2C8sNK
         Z3XA==
X-Forwarded-Encrypted: i=1; AL+hErFtqIgDeiD9GikdgVqW2NflWBmZaEDsNpiZmW3YSOu3Ai5zc67fAWjl8sTHKuVjHsTQmdHlwS+hVPHJ@vger.kernel.org
X-Gm-Message-State: AB4q+uH5MDLRrhaHbFVOFoKxlMpMFWl7/Noan5wRFbm2g5vrp7gJadM4
	xLK4XNfOfYtF7bTn8FJ2SlCHtqhFSQld8Pz58Xbt31072aLBfP/Woi07
X-Gm-Gg: AZFdTZfpZF9hdDiLy1ym62D27SxOIA/eVv2oi6c+A7zh1m/ZE3pQ+rPIDVN2E1X7e8g
	9fJxX1quT0GQf8chk2WE7zjtcrXI8BnNvepM1qWxDdnX+xe1JzPkhhU9QVznHvnhZEmnGHkxOn5
	l5XirbGMNi1+tPBgxrMLkDa0rcdoWDg5Amhqw8mMKMNFz0RPtVJ8JtQDr60JUNpH4c4a0lZudTh
	NVbcJ+fudAj3RFqlx/1/9elCAnos5Jr0Z0jV2rY4zMWnuB/F81GDEQebAyz25W6AiHoIrXbTFjT
	fcKHQ6igbKeSUTjvNaLyoIuj3HzaZqwJDZaWKiFK+lpEqo5h95lz03jEJ+nRncTEM1SDx0g8Fwu
	S3MGeOqZg64PuVum9ICplHAXemXX65n5dz2hn9hNJ4GG2IJRIDPuWUTM+eUVV1P13kBjH1MiN/i
	0aFVXXXwSrUlrG60P+upu4oKvb2R7XtQ4lZR2ZqUmEqqU9zoJ+hB8ewF/Xx4+0jsZTBgahi76Sa
	FN1Mt3+x5EdoAkYXmqLXVknnBZYCcVOmjhL1E0aNm1/KRDum6QxyBVTLiGs/Z8hBc9I9FJgDM4E
	kd4C3PTH5f64gf6hXALBWmK02IUf4YUnV3R8+kGXfMLM2tu3cgE4c9ECmk8Oj7oZLl/R8LBkmqg
	x8LJToMzADM73QD/YgYZ+7SwmeUgsfR43G1QCVPqoVEaXTf0=
X-Received: by 2002:a05:693c:228a:b0:386:a728:6c11 with SMTP id 5a478bee46e88-38b27887b1amr36852653eec.17.1798622117576;
        Wed, 30 Dec 2026 01:15:17 -0800 (PST)
Received: from localhost.localdomain (ec2-13-214-34-247.ap-southeast-1.compute.amazonaws.com. [13.214.34.247])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d2c04302asm51803170eec.13.2026.12.30.01.15.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 01:15:17 -0800 (PST)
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
Subject: [PATCH v6 3/4] ksmbd: do not derive encryption keys for guest sessions
Date: Wed, 30 Dec 2026 17:14:37 +0800
Message-ID: <20261230091438.302297-4-nanx95726@gmail.com>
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
SMB2_GLOBAL_CAP_ENCRYPTION.  A guest session with no encryption keys
must not use a server-wide mandatory encryption policy to move data in
plaintext, so keep sess->enc_required set when the global flag is set;
plaintext requests are rejected and an encrypted request cannot be
decrypted without keys.  A share that requires encryption is still
refused at TREE_CONNECT.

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
fills the key buffers; the reader in ksmbd_get_encryption_key() uses
smp_load_acquire() from the previous patch.  A pipelined encrypted request
for an IN_PROGRESS session can otherwise observe the flag before the key
writes are visible on weakly ordered CPUs.

A related operation can install a guest session into work after an
outer transform belonging to another session was decrypted.  The RDMA
transform paths must therefore verify work->sess->enc before using the
session keys.

Fixes: ac090d9c90b0 ("ksmbd: fix guest connection failure with nautilus")
Signed-off-by: Hang Nan <nanx95726@gmail.com>
---
 fs/smb/server/smb2pdu.c | 92 +++++++++++++++++++++++++++++++++--------
 1 file changed, 74 insertions(+), 18 deletions(-)

diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
index 88576bc60..71750b70f 100644
--- a/fs/smb/server/smb2pdu.c
+++ b/fs/smb/server/smb2pdu.c
@@ -109,7 +109,7 @@ static int register_session_channel(struct ksmbd_session *sess,
 		goto out;
 	}
 
-	chann = kmalloc_obj(struct channel, KSMBD_DEFAULT_GFP);
+	chann = kzalloc_obj(struct channel, KSMBD_DEFAULT_GFP);
 	if (!chann) {
 		rc = -ENOMEM;
 		goto out;
@@ -2437,6 +2437,7 @@ static int ntlm_authenticate(struct ksmbd_work *work,
 	bool binding = conn->binding;
 	bool reauth;
 	bool sign_session;
+	bool guest;
 	int sz, rc;
 
 	reauth = !binding &&
@@ -2474,6 +2475,7 @@ static int ntlm_authenticate(struct ksmbd_work *work,
 		if (conn->binding == false &&
 		    ksmbd_anonymous_user(user) &&
 		    ksmbd_anonymous_user(sess->user)) {
+			rsp->SessionFlags = SMB2_SESSION_FLAG_IS_NULL_LE;
 			ksmbd_free_user(user);
 			rc = 0;
 			goto out;
@@ -2517,8 +2519,18 @@ static int ntlm_authenticate(struct ksmbd_work *work,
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
@@ -2551,23 +2563,26 @@ static int ntlm_authenticate(struct ksmbd_work *work,
 		goto out;
 	}
 
-	sign_session = (rsp->SessionFlags != SMB2_SESSION_FLAG_IS_GUEST_LE &&
+	sign_session = (!guest &&
 			(conn->sign || server_conf.enforced_signing)) ||
 		       (req->SecurityMode & SMB2_NEGOTIATE_SIGNING_REQUIRED);
 	if (sign_session)
 		sess->sign_required = true;
 
 	if (smb3_encryption_negotiated(conn) &&
-			!(req->Flags & SMB2_SESSION_REQ_FLAG_BINDING)) {
-		conn->ops->generate_encryptionkey(conn, sess);
+		    !(req->Flags & SMB2_SESSION_REQ_FLAG_BINDING)) {
+		if (!guest)
+			conn->ops->generate_encryptionkey(conn, sess);
 		if (server_conf.flags & KSMBD_GLOBAL_FLAG_SMB2_ENCRYPTION) {
-			rsp->SessionFlags = SMB2_SESSION_FLAG_ENCRYPT_DATA_LE;
 			sess->enc_required = true;
-			/*
-			 * Encryption covers every request of this session,
-			 * so signing is redundant.
-			 */
-			sign_session = false;
+			if (!guest) {
+				rsp->SessionFlags = SMB2_SESSION_FLAG_ENCRYPT_DATA_LE;
+				/*
+				 * Encryption covers every request of this session,
+				 * so signing is redundant.
+				 */
+				sign_session = false;
+			}
 		}
 	}
 
@@ -2593,7 +2608,7 @@ static int ntlm_authenticate(struct ksmbd_work *work,
 	 * session only when sess->enc is set, and must not observe key
 	 * material or channel signing keys that are still being derived.
 	 */
-	if (smb3_encryption_negotiated(conn) &&
+	if (!guest && smb3_encryption_negotiated(conn) &&
 	    !(req->Flags & SMB2_SESSION_REQ_FLAG_BINDING)) {
 		/* Pairs with smp_load_acquire(&sess->enc). */
 		smp_store_release(&sess->enc, true);
@@ -2631,6 +2646,7 @@ static int krb5_authenticate(struct ksmbd_work *work,
 	bool binding = conn->binding;
 	bool reauth;
 	bool sign_session;
+	bool guest;
 	int in_len, out_len;
 	int retval;
 
@@ -2661,9 +2677,22 @@ static int krb5_authenticate(struct ksmbd_work *work,
 	rsp->SecurityBufferLength = cpu_to_le16(out_len);
 
 	/*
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
 	if (reauth && sess->enc_required)
 		rsp->SessionFlags |= SMB2_SESSION_FLAG_ENCRYPT_DATA_LE;
 
+	/*
 	 * If session state is SMB2_SESSION_VALID, We can assume
 	 * that it is reauthentication. And the user/password
 	 * has been verified, so return it here.
@@ -2684,7 +2713,7 @@ static int krb5_authenticate(struct ksmbd_work *work,
 		goto out;
 	}
 
-	sign_session = (rsp->SessionFlags != SMB2_SESSION_FLAG_IS_GUEST_LE &&
+	sign_session = (!guest &&
 			(conn->sign || server_conf.enforced_signing)) ||
 		       (req->SecurityMode & SMB2_NEGOTIATE_SIGNING_REQUIRED);
 	if (sign_session)
@@ -2692,11 +2721,14 @@ static int krb5_authenticate(struct ksmbd_work *work,
 
 	if (smb3_encryption_negotiated(conn) &&
 	    !(req->Flags & SMB2_SESSION_REQ_FLAG_BINDING)) {
-		conn->ops->generate_encryptionkey(conn, sess);
+		if (!guest)
+			conn->ops->generate_encryptionkey(conn, sess);
 		if (server_conf.flags & KSMBD_GLOBAL_FLAG_SMB2_ENCRYPTION) {
-			rsp->SessionFlags = SMB2_SESSION_FLAG_ENCRYPT_DATA_LE;
 			sess->enc_required = true;
-			sign_session = false;
+			if (!guest) {
+				rsp->SessionFlags = SMB2_SESSION_FLAG_ENCRYPT_DATA_LE;
+				sign_session = false;
+			}
 		}
 	}
 
@@ -2720,7 +2752,7 @@ static int krb5_authenticate(struct ksmbd_work *work,
 	 * Publish encryption and signing only after the channel and its
 	 * signing key exist.
 	 */
-	if (smb3_encryption_negotiated(conn) &&
+	if (!guest && smb3_encryption_negotiated(conn) &&
 	    !(req->Flags & SMB2_SESSION_REQ_FLAG_BINDING)) {
 		/* Pairs with smp_load_acquire(&sess->enc). */
 		smp_store_release(&sess->enc, true);
@@ -2849,6 +2881,16 @@ int smb2_sess_setup(struct ksmbd_work *work)
 	rsp->SecurityBufferLength = 0;
 
 	ksmbd_conn_lock(conn);
+	/*
+	 * A related SESSION_SETUP in an encrypted compound must not replace
+	 * work->sess with a keyless session while work->encrypted stays true;
+	 * the response would otherwise be sent in plaintext.
+	 */
+	if (work->encrypted &&
+	    (req->hdr.Flags & SMB2_FLAGS_RELATED_OPERATIONS)) {
+		rc = -EINVAL;
+		goto out_err;
+	}
 	/*
 	 * A client that did not negotiate a usable cipher cannot satisfy
 	 * mandatory encryption.  This covers SMB2.0/2.1 (no transform
@@ -3420,9 +3462,9 @@ int smb2_tree_connect(struct ksmbd_work *work)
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
@@ -10176,6 +10218,14 @@ static int smb2_prep_rdma_read(struct ksmbd_work *work,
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
@@ -10324,6 +10374,8 @@ static int smb2_parse_rdma_write_transform(struct ksmbd_work *work,
 		if (!(work->conn->rdma_transform_ids &
 		      BIT(SMB2_RDMA_TRANSFORM_ENCRYPTION)) || !work->encrypted)
 			return -EINVAL;
+		if (!work->sess || !work->sess->enc)
+			return -EACCES;
 		expected_nonce_len =
 			(work->conn->cipher_type == SMB2_ENCRYPTION_AES128_GCM ||
 			 work->conn->cipher_type == SMB2_ENCRYPTION_AES256_GCM) ?
@@ -10817,6 +10869,10 @@ static ssize_t smb2_write_rdma(struct ksmbd_work *work,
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

