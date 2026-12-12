Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.134
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797086545;
	b=Z4HGrz8+euHlFaLRwQsqF41CfvUzzwkLhxVymk758Bw420/gLgWjjzAf0q3Dj9RF9vdL
	 W44T05nkzWIU8NR/BgcmI1e0YCkoR3ZJ+4zpGGAPF4NLp1Tmt+eEJJ8VPkJ5fIdI0v4Xg
	 zVTGnDT45K8STXl5tVxUFgSSjmvAq6cNUTEjEZewfUhiFxTBUVXikzGGreCmjc0LQUVJq
	 ZcDv96JY8AVgfbC6zkU/ad6qyVn9qd5T0oMV3JwTL8WzrUynFb2I4i2EqACHN/m4LRWLa
	 chqoHDi7PVkcGWGClGtlpxGm8kgqJMfW0UnOuDi8V8LUGrL+4W0e/0n8418N899/ZmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797086545;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bkEb2Mn+BBEDdXbkTNYoWo23RmivHTlRc58NPAbgCvA=;
	b=3znh83OIitdO4JLxRkA0yPCDQ7LTuNPV9UBYo6PD6YqqmzFK6fWQxqCs4piLNbYNTlfg
	 O2cwElCI35R+FiKUmNBUmPK4xoHfmaZvV3RHNTGvLStYz/p8tjKiEvbpzSRkY9FkD84fT
	 3Hzl0tqIbuytOlVMf3mEWuGSXIjtwp8gl9d7Y/kj/tpvaDWDuoiVJr9HDMyTYeJXOJycE
	 vPIQnqwgFmMG6jAgDwSjwN276FHaOuTC7ODnPIH9s9zo2cIVLn+Tr7tYV/t4AwFSTGuVE
	 OnIEMTu8bhk5z/IOQdRHljDcwekljKzTDmFwPlCnyaT7GBAYez8jwI/NCCBlhdc9V2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="O/MQ7KLJ";
	arc=none smtp.remote-ip=74.125.227.134
Received: from mail-pj2-f6.google.com (mail-pj2-f6.google.com [74.125.227.134])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79212606A31A
	for <linux-cifs@vger.kernel.org>; Sat, 12 Dec 2026 14:42:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79212606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O/MQ7KLJ
Received: by mail-pj2-f6.google.com with SMTP id d9443c01a7336-2f0a42f6d3aso8356135ad.0
        for <linux-cifs@vger.kernel.org>; Sat, 12 Dec 2026 06:42:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797086545; x=1797691345; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bkEb2Mn+BBEDdXbkTNYoWo23RmivHTlRc58NPAbgCvA=;
        b=O/MQ7KLJTSTits/0TaepWABxILvY5n/m5J4T4mr4S5+u0tI7Ck4UIEHOr5JmV36gjL
         5w0cpnSN5zIjYg8i/Ld/OcsE4CQHjvBCOuyRvN39Z+I9whq2qCYEcrDNTmUWqiJ33qdo
         ONQCs/GXD8GR5kTU4LRRYwrCugsU45Nrt9fS6D2IfYhFp3/FrXZhHWesGcDBX+L7M4XO
         1UGicdhgvRABVe3bC6BI+kVaRP/8iMzrJ7PFd2AufvdCCuLGhFQnVv5LMZmoq0D6ffz1
         vhXqbQ81Lnr3v6LeW4H5k7k893TiKU3lqGrO/5ZUgtx31fNKO00+Euwn6t4I04h6mpmy
         by5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797086545; x=1797691345;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bkEb2Mn+BBEDdXbkTNYoWo23RmivHTlRc58NPAbgCvA=;
        b=n+2LlqFk90avuKysA6XyHyyZlqNSxcIBO9IxgdtU2v9REveENTXl+fdmgYteTdF1Ps
         urO/AFJ5vWHdnl4DbwkX0b6Z3MyMun0/axZGNBzqsoqn1KhkoZk0W368UGrP7W6Me0I2
         hOLoTH2vk86XttjyKDbrDwkRrQ3qMT86WBqPVaWXRC+MSYzKQQtOloUCNVVsCfmg2Ssc
         XOhNsAWJT2gVSTigqqxgipF8CuQI0DDNzOTlo/q0nnyqIaYAw+DFqdrbBBx+7p/r7gbZ
         2JPH4wfU7NGcwDecubzUTkDtI9DtjggVsAKNQtueVy6l3iH9m/5chlu5Kr5Zh6jHFKCN
         b0Pg==
X-Forwarded-Encrypted: i=1; AL+hErGwKJcTRKVe4WxRNmhVkfKUE2zp1Wgq5bnbiXSJS2Pq7cFxO7rJnD8HkGpvmyf+m97gKUOCxFWbL2UA@vger.kernel.org
X-Gm-Message-State: AB4q+uF4CypPn+OnDxsM9BgwjuyRqVKXrZtKrMS6FVhOSwHe3yFVVQIJ
	B34rG2UpFkaUBgpp3Y/JW+5wWGISy8gnlx1QV9OKKt/cIFP1EzgGk5e5
X-Gm-Gg: AZFdTZdp348vsWGFpEZj8NW3DntTMlQP0JoW+Btb7Uw31M9UTyLBDayFZkfrpVu5PQ9
	rYEEsnTOhof6vS+SflyBxcJ4m78vy0R6PEFEOXDbFdoCQkoSHkZp3XZPUlpEiIxs3ghQtY1SpRO
	6feXHxfw19kKTQbWTC95bzHzFHdr+aBigGrMB51L/dGBZS4GLbeSgytExq+YIayNaTpuv8h46mp
	U4F63S2ku5YgDynL3w55lqViyEYQwg+7V6cs3Yd2JQp8PSrJ9J0dJRYhGG7TazDt507Z4rPSN0I
	P3Lm2gCSguyPTq9fdpI1Qb8+fXHaLzXdJhZN1oSICuPtLFqXKxAde6oojYGcfOfJiY/Q1Ui9oB9
	sN0oPx4pdnZCCX6z2xQi4v1VZ3y2RHAz6P1LsZ/dZPkNBnQ714c/iG4b9215YrPiGtjWEFVsDxZ
	mBsGkZ95Fq2b3Z0M6f0pCb+LCYCq0pR7TKIGY7z4dICVRl89NWeEaBkO2yihPBg6tdsgAeDR7E/
	TjaFXTyrS3Qbe4S1WnlQsrwVJdNaZ8hMbVnzngBMAeECFVl4CUifCQaOt0j60smLBZxaFO8BIjU
	IEFLqNIHWsRRK62bWqdb4sVJs1wuCpZzynGNt+CC1UqFSbfxfCXexXDEVNR7
X-Received: by 2002:a17:902:f543:b0:2ed:2176:244f with SMTP id d9443c01a7336-2f49f5d7259mr15565845ad.51.1797086544710;
        Sat, 12 Dec 2026 06:42:24 -0800 (PST)
Received: from localhost.localdomain ([111.55.8.72])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b307896esm4075555ad.17.2026.12.12.06.42.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 06:42:24 -0800 (PST)
From: Hang Nan <nanx95726@gmail.com>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Steve French <stfrench@microsoft.com>,
	Paulo Alcantara <pc@manguebit.org>,
	Stefan Metzmacher <metze@samba.org>,
	ChenXiaoSong <chenxiaosong@kylinos.cn>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	linux-cifs@vger.kernel.org
Subject: [PATCH v2 3/4] ksmbd: do not derive encryption keys for guest sessions
Date: Sat, 12 Dec 2026 22:41:18 +0800
Message-ID: <20261212144119.40247-4-nanx95726@gmail.com>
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
index 5932b63a0..04bbad1fb 100644
--- a/fs/smb/server/smb2pdu.c
+++ b/fs/smb/server/smb2pdu.c
@@ -2364,6 +2364,7 @@ static int ntlm_authenticate(struct ksmbd_work *work,
 	char channel_key[CIFS_KEY_SIZE] = {};
 	char *auth_key = conn->binding ? channel_key : sess->sess_key;
 	bool binding = conn->binding;
+	bool guest;
 	int sz, rc;
 
 	ksmbd_debug(SMB, "authenticate phase\n");
@@ -2438,6 +2439,18 @@ static int ntlm_authenticate(struct ksmbd_work *work,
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
@@ -2451,14 +2464,14 @@ static int ntlm_authenticate(struct ksmbd_work *work,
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
@@ -2515,6 +2528,7 @@ static int krb5_authenticate(struct ksmbd_work *work,
 	char *auth_key = conn->binding ? channel_key :
 		(work->session_setup_reauth ? reauth_key : sess->sess_key);
 	bool binding = conn->binding;
+	bool guest;
 	int in_len, out_len;
 	int retval;
 
@@ -2539,6 +2553,17 @@ static int krb5_authenticate(struct ksmbd_work *work,
 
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
@@ -2559,14 +2584,14 @@ static int krb5_authenticate(struct ksmbd_work *work,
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
@@ -3203,9 +3228,9 @@ int smb2_tree_connect(struct ksmbd_work *work)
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
@@ -9959,6 +9984,14 @@ static int smb2_prep_rdma_read(struct ksmbd_work *work,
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
@@ -10107,6 +10140,8 @@ static int smb2_parse_rdma_write_transform(struct ksmbd_work *work,
 		if (!(work->conn->rdma_transform_ids &
 		      BIT(SMB2_RDMA_TRANSFORM_ENCRYPTION)) || !work->encrypted)
 			return -EINVAL;
+		if (!work->sess || !work->sess->enc)
+			return -EACCES;
 		expected_nonce_len =
 			(work->conn->cipher_type == SMB2_ENCRYPTION_AES128_GCM ||
 			 work->conn->cipher_type == SMB2_ENCRYPTION_AES256_GCM) ?
@@ -10600,6 +10635,10 @@ static ssize_t smb2_write_rdma(struct ksmbd_work *work,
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

