Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798617228;
	b=2R82M4Z+WX6ISZHRyg8vJuQznzsB8RzRixl/4dl4XEmPji4kbIe9QfYK8c8eghBXmYGU
	 FBv5lESmP2NpkMytdcgzzoveXVnmJXl4LWSS/NwA+GyEoMQ/H1188LcjmpQC5727QlAsc
	 tSZgvJREmLgBsIsadV1Vdnu7AyEK/Tr5KUDOCKLRkm+KadFhFTm6c0QGnqKhVvyg76DHs
	 DKjd73QhJAkJKw+lCcd7ywPlT0s8daHlFsP8MfsDsqBdP3UTybsIVrk8HVeyHf1ILQw07
	 s12hQZml0hetVLaUuK84gQ1RW1nOL/LzEHuIucFwWJHfo95naXmONNQ4fEWtw0a19Nw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798617228;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=aSuI+4hm2JnyewPglQBxXiPHj3ZPEph4Fgnhi1XijKU=;
	b=dIW7lUrJPzADozSN2aI7/oIaFItGHn2KGbM+rrIAcs+qCCqoZP5rNYr6KslOsOEDYPt+
	 WDKeV/Ihzriz1tPKCBbpGaytRdjJzMKnCjBPjwJ85RktcNf5NdPo58skysdWspNI2RYb8
	 McM4/Lvc8NPhrGGpDJTJD6NOh70xBsTKGZ8Jc31vJCfm+w5WfZkJ5CxlPLJ38t3+LDFmw
	 UAsmOzs6VMR0cEywj/3+BbopiH0YYahh2mnyQAUTb/548tLJ19S/KUY4kYu97yjnpTq9B
	 wgqGRBITp0pCXR7RJtaG3hiLBYXaM/0yvcoqeWdYrq9i+Qx/FkpE2JxEXBh+ze05c1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wqj370UW;
	arc=none smtp.remote-ip=74.125.229.131
Received: from mail-dl2-f3.google.com (mail-dl2-f3.google.com [74.125.229.131])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F24E9606A69A
	for <linux-cifs@vger.kernel.org>; Wed, 30 Dec 2026 07:53:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F24E9606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wqj370UW
Received: by mail-dl2-f3.google.com with SMTP id a92af1059eb24-1c4e1dfc460so545221c88.1
        for <linux-cifs@vger.kernel.org>; Tue, 29 Dec 2026 23:53:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798617227; x=1799222027; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aSuI+4hm2JnyewPglQBxXiPHj3ZPEph4Fgnhi1XijKU=;
        b=Wqj370UWV/yDP0CrNGwcJj6WdnPQJCvQJNebhtaqikRiwnkKAkLaIgzxPnnUASlYoX
         j8Fogu0CcLAc679q4ntKKTPWThxHm8uCo/s0NF3oOKKxAb8l2/eYs16/pz0InCfnYNxw
         GnhmxHArQemz89YkjVHx3WLHZa5DWhvToVB29VMhcwD9xWAOVdgP5qEAObzLPzrktD2c
         UxBIlt88uTX3YD14VHSTuMHvo7ANSTwTG5fQHbVIcVJxtavaA9Fy8q6TYNZsNpwzdu+7
         Y6gOl5llDpfU4loOajZ2UDXx9snxMYN4bouKux1CdVLTuxCHpY/b8rnwP+/GHcUNQG6w
         B/jQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798617227; x=1799222027;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=aSuI+4hm2JnyewPglQBxXiPHj3ZPEph4Fgnhi1XijKU=;
        b=awV/mXZndgpme1vbrDszhAHq50JbC3AWrB1ndMaXkp94qhQ3MfsL8xv7XmGd7u/n6n
         IiRdl6JQcNCpD+Wh7Byzquwm++cm5qKY6lLowfuzpadUdCBGKM2MsMToOx2zKn7eeswq
         OJ+VZzxixetd+BGQmiEjSvYxyVdivxFLAqC+hAMungNuc7n52FL3dhY+RJor2BT9urLy
         bTo8435YWZuogIFh6sj+64RInmUBALhgU2kwGDltIJC5b38P4MtyYiAyWj+erBZWhhMd
         azR2fRyWy7xEDiK/OsLW6kBa3nA4nEzod3oyzw841iBFvQ5kPZ3uj35QPFKL06QnVkUC
         mRsQ==
X-Forwarded-Encrypted: i=1; AL+hErEPlrx1gKxeeeSVzA9R/dU8iMn+pZEi1sGAqKXpnVKGTzZOxjshQMv20dGvTOBCpjb0q1oQatwTxZnG@vger.kernel.org
X-Gm-Message-State: AB4q+uFtZhG31tPrv+0OX28YCRTJym6oDruVtyqfPFu/eqqcIROCTLcZ
	VWgbVmWyXUirpdxsiALb6vZ88DFrorWOmXOlElP8Y17Pm247HkIajsNc
X-Gm-Gg: AZFdTZdpROPc7qazN2/60apE2BkHeugfNd/DXvQHuAAeTNEuXKXlAG+RQ9f3RNJC0er
	K3jC0sVtov/OqGPFn4mSfB6jgxQHlE8O53fZbH0NYQwSgzG6XkyO3y/HIqwI/eSM/L7JUk/PnTQ
	VYbugR0y99ZcwfJxatBtsAR8HnKI74YtlEM0/Z4o9A6BrYld5BgbLio/cw1N8LHtWlMiMR1Wwpk
	39uoklpgOlDer3k3Xnqqw3BCU43gyooYuTEPM2ai101xmXw8OW3FxuwSRe2RS4E8aD/ecx32LT3
	q9O32BBEEMoL1TzeQASDl02Bema2uERVFFsfxyOFYPB7hEb3zuacPI2Wpf560VpQ/Rso8jKnEGU
	32hM2gLbOsByzGaeaXFnzSL4PXzCH32VJPK8ei3S+2vQorpIXqzyTp0gJWYkCNH99o4sOjV+zOw
	nCPeV4PeMqHxh7sT5/sJatqlX3CEb93L3ItYse3UXNQPdXkjQiOg1yCDO3H83V5p24Khw1puWt1
	zNJHTsWQjvyxOM1Hi+krkRZ6dWmGPB8+KSIMMpxytAHcpR3YUiv9zIUlZag3px9VVqkjcAdqDRl
	36r4o+3ktWYZ7Tzu6zNNNmQ/rPne5VVHVkvrBBr7IbaNIgMsarpm2sRmlXtOSA2YU1nufbcBPxC
	+oxdZJ2STeAI40tXiw4neDcaUOOBeBbQkC9LmvssexOCE
X-Received: by 2002:a05:7300:115e:20b0:38d:5916:bfe4 with SMTP id 5a478bee46e88-38d5916c4demr8573068eec.13.1798617226723;
        Tue, 29 Dec 2026 23:53:46 -0800 (PST)
Received: from localhost.localdomain (ec2-3-36-107-157.ap-northeast-2.compute.amazonaws.com. [3.36.107.157])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d153e04ddsm76874269eec.1.2026.12.29.23.53.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 23:53:46 -0800 (PST)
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
Subject: [PATCH v5 3/4] ksmbd: do not derive encryption keys for guest sessions
Date: Wed, 30 Dec 2026 15:53:27 +0800
Message-ID: <20261230075328.247600-4-nanx95726@gmail.com>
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
 fs/smb/server/smb2pdu.c | 76 +++++++++++++++++++++++++++++++++++------
 1 file changed, 66 insertions(+), 10 deletions(-)

diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
index 3eab11ef6..34afc7ec4 100644
--- a/fs/smb/server/smb2pdu.c
+++ b/fs/smb/server/smb2pdu.c
@@ -2393,6 +2393,7 @@ static int ntlm_authenticate(struct ksmbd_work *work,
 	char *auth_key;
 	bool binding = conn->binding;
 	bool reauth;
+	bool guest;
 	int sz, rc;
 
 	reauth = !binding &&
@@ -2430,6 +2431,7 @@ static int ntlm_authenticate(struct ksmbd_work *work,
 		if (conn->binding == false &&
 		    ksmbd_anonymous_user(user) &&
 		    ksmbd_anonymous_user(sess->user)) {
+			rsp->SessionFlags = SMB2_SESSION_FLAG_IS_NULL_LE;
 			ksmbd_free_user(user);
 			rc = 0;
 			goto out;
@@ -2473,8 +2475,18 @@ static int ntlm_authenticate(struct ksmbd_work *work,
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
@@ -2505,7 +2517,7 @@ static int ntlm_authenticate(struct ksmbd_work *work,
 		goto out;
 	}
 
-	if ((rsp->SessionFlags != SMB2_SESSION_FLAG_IS_GUEST_LE &&
+	if ((!guest &&
 	     (conn->sign || server_conf.enforced_signing)) ||
 	    (req->SecurityMode & SMB2_NEGOTIATE_SIGNING_REQUIRED)) {
 		sess->sign = true;
@@ -2513,9 +2525,17 @@ static int ntlm_authenticate(struct ksmbd_work *work,
 	}
 
 	if (smb3_encryption_negotiated(conn) &&
-			!(req->Flags & SMB2_SESSION_REQ_FLAG_BINDING)) {
-		conn->ops->generate_encryptionkey(conn, sess);
-		sess->enc = true;
+	    !(req->Flags & SMB2_SESSION_REQ_FLAG_BINDING)) {
+		if (!guest) {
+			conn->ops->generate_encryptionkey(conn, sess);
+			/*
+			 * Publish sess->enc only after
+			 * generate_encryptionkey() has written the key
+			 * buffers; readers pair this with
+			 * smp_load_acquire() in ksmbd_get_encryption_key().
+			 */
+			smp_store_release(&sess->enc, true);
+		}
 		if (server_conf.flags & KSMBD_GLOBAL_FLAG_SMB2_ENCRYPTION) {
 			rsp->SessionFlags = SMB2_SESSION_FLAG_ENCRYPT_DATA_LE;
 			sess->enc_required = true;
@@ -2570,6 +2590,7 @@ static int krb5_authenticate(struct ksmbd_work *work,
 	char *auth_key;
 	bool binding = conn->binding;
 	bool reauth;
+	bool guest;
 	int in_len, out_len;
 	int retval;
 
@@ -2599,6 +2620,19 @@ static int krb5_authenticate(struct ksmbd_work *work,
 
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
@@ -2620,8 +2654,8 @@ static int krb5_authenticate(struct ksmbd_work *work,
 		goto out;
 	}
 
-	if ((rsp->SessionFlags != SMB2_SESSION_FLAG_IS_GUEST_LE &&
-	    (conn->sign || server_conf.enforced_signing)) ||
+	if ((!guest &&
+	     (conn->sign || server_conf.enforced_signing)) ||
 	    (req->SecurityMode & SMB2_NEGOTIATE_SIGNING_REQUIRED)) {
 		sess->sign = true;
 		sess->sign_required = true;
@@ -2629,8 +2663,16 @@ static int krb5_authenticate(struct ksmbd_work *work,
 
 	if (smb3_encryption_negotiated(conn) &&
 	    !(req->Flags & SMB2_SESSION_REQ_FLAG_BINDING)) {
-		conn->ops->generate_encryptionkey(conn, sess);
-		sess->enc = true;
+		if (!guest) {
+			conn->ops->generate_encryptionkey(conn, sess);
+			/*
+			 * Publish sess->enc only after
+			 * generate_encryptionkey() has written the key
+			 * buffers; readers pair this with
+			 * smp_load_acquire() in ksmbd_get_encryption_key().
+			 */
+			smp_store_release(&sess->enc, true);
+		}
 		if (server_conf.flags & KSMBD_GLOBAL_FLAG_SMB2_ENCRYPTION) {
 			rsp->SessionFlags = SMB2_SESSION_FLAG_ENCRYPT_DATA_LE;
 			sess->enc_required = true;
@@ -3290,9 +3332,9 @@ int smb2_tree_connect(struct ksmbd_work *work)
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
@@ -10046,6 +10088,14 @@ static int smb2_prep_rdma_read(struct ksmbd_work *work,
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
@@ -10194,6 +10244,8 @@ static int smb2_parse_rdma_write_transform(struct ksmbd_work *work,
 		if (!(work->conn->rdma_transform_ids &
 		      BIT(SMB2_RDMA_TRANSFORM_ENCRYPTION)) || !work->encrypted)
 			return -EINVAL;
+		if (!work->sess || !work->sess->enc)
+			return -EACCES;
 		expected_nonce_len =
 			(work->conn->cipher_type == SMB2_ENCRYPTION_AES128_GCM ||
 			 work->conn->cipher_type == SMB2_ENCRYPTION_AES256_GCM) ?
@@ -10687,6 +10739,10 @@ static ssize_t smb2_write_rdma(struct ksmbd_work *work,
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

