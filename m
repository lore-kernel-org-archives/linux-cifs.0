Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797600607;
	b=WXc92V40D+4rdGU9Xe14W8cJFePZvIEgGASCPIMPhPeyy/8GJLOvbX9n2dsaI5qMF76v
	 Y80NxlBbEzuJsHtupJ3o6V+Jp/Jkbpa5v1l0udAmHoezKl9D3c7eX514lFo+P0emKbQzV
	 gFA0hb9O+h2jOQKXhI//7taLSAgGTK7Fyd0NtNQ2HIVlxdyqt/T/AAmDutWPA8KbKiyhB
	 qr9uHvH+vDtdmTcOsE/AcCKFp81rELJxlejaiwLicl4uoBHqg99zZySt/Q3ViE9JlTAgt
	 +PCQntmclUCIQWt9y9inYDiW0v16DH4cy9AumDkmq+DwWsvnJY5TyaRI3WP2aPzyajw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797600607;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=zWJ0kXvolMVWwgDl1qHbb+8yCCOPJk4ZsPxGTxhjEDI=;
	b=cSj/1w87WCy/7Cs50v8BSHahXSwhrqHGswxg9itY5lMWMliFvnhtUkJZXtYlo7OFFHrG
	 8OtkTh/ZX77+hPint1S1ZIO0Ec3wzxtA91u4b44+H87kWa5xfogzI/UVWmpnMeD0JhfWC
	 nFkLKTM4mZKGRHBw7fwSdmIGb2k309diIe91GfxLLZJWuGZ8Iljj7HCAAFFBs/Ti5JdOe
	 VYXX70NnL9HJoQ56V1NxbE7JSvJ6YSoA5lV+SCjXS1nj4fezpeX2svNUUBZambWfvwsEk
	 TT8Xkd0CBHQm91fpgn2iu03Yfwgc5m6Bz6+OUDtKbxGUfb/22WSW2FvpML+H8n3XLJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eN+SmBH9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E61ED606A331;
	Fri, 18 Dec 2026 13:30:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eN+SmBH9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 607D81F000DB;
	Fri, 18 Dec 2026 13:30:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797600606;
	bh=zWJ0kXvolMVWwgDl1qHbb+8yCCOPJk4ZsPxGTxhjEDI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=eN+SmBH9pFQIn8Vs1UDfz7pBHZSVQ1AWp4Z6JNjbnUpGHkVDEeMcBIo6aSMaF4mFh
	 0PK8A0/e/tCVUIxzE9Q4AchhqhvsKgjbq0P68Zf5G7tpzeC8s+Cu6rrO1YAkurbwUS
	 l+nC9Gk2ngSaD1FcRaK0Au4/G6eud5nkb+AFFEef/YunE9CJB7n+3rEGGp0PwDf+wI
	 TgdIjb9vtt58ZzEnDaMeiGRDKPiJE3Wn/RsLUjZlbuEQyFGV2ZaTjqEtWosVXtQUOq
	 TVDxJLT8lm1znmUGl5INZIffkoXnkXLEvbNWO8FilR6DJY8St2ODj3rmqJc3fmCbIB
	 yv83TKEvZ2Uxw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Stefan Metzmacher <metze@samba.org>,
	Paulo Alcantara <pc@manguebit.org>,
	Namjae Jeon <linkinjeon@kernel.org>,
	Ronnie Sahlberg <ronniesahlberg@gmail.com>,
	Shyam Prasad N <sprasad@microsoft.com>,
	Tom Talpey <tom@talpey.com>,
	Bharath SM <bharathsm@microsoft.com>,
	linux-cifs@vger.kernel.org,
	samba-technical@lists.samba.org,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y] smb: client: use a counter for the nonce of encrypted messages
Date: Fri, 18 Dec 2026 08:30:04 -0500
Message-ID: <20261218131918.2880362-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121651-gargle-moneyless-4220@gregkh>
References: <2026121651-gargle-moneyless-4220@gregkh>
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

From: Stefan Metzmacher <metze@samba.org>

[ Upstream commit 00f21240b7d35885ecc74437232e56523e04ad3f ]

The nonce of an encrypted message must not be used for any other
encrypted message within the session (MS-SMB2 3.1.4.3).
fill_transform_hdr() filled it with random bytes, which only makes a
collision unlikely: with 11 random bytes for AES-CCM and 12 for AES-GCM
the probability of a collision after n messages is about n^2 / 2^89 or
n^2 / 2^97. But with AES-CCM and AES-GCM a reused nonce reveals the XOR
of the two plaintexts and, for AES-GCM, the authentication key, which
allows forging messages.

Like Samba, use a 64-bit counter of the session for the first 8 bytes
of the nonce, followed by random bits chosen when the session is
allocated, 32 bits for AES-GCM and 24 bits for AES-CCM. This makes the
nonce unique for the session, also
when several channels encrypt in parallel, see smb3_new_enc_nonce().

fill_transform_hdr() now fails if the session isn't found, like
crypt_message() does when it looks up the encryption key.

Fixes: 026e93dc0a3e ("CIFS: Encrypt SMB3 requests before sending")
Cc: stable@vger.kernel.org
Cc: Paulo Alcantara <pc@manguebit.org>
Cc: Namjae Jeon <linkinjeon@kernel.org>
Cc: Ronnie Sahlberg <ronniesahlberg@gmail.com>
Cc: Shyam Prasad N <sprasad@microsoft.com>
Cc: Tom Talpey <tom@talpey.com>
Cc: Bharath SM <bharathsm@microsoft.com>
Cc: linux-cifs@vger.kernel.org
Cc: samba-technical@lists.samba.org
Signed-off-by: Stefan Metzmacher <metze@samba.org>
Reviewed-by: Namjae Jeon <linkinjeon@kernel.org>
Signed-off-by: Paulo Alcantara <pc@manguebit.org>
[ sashal: Inlined the upstream nonce-generation helper into fill_transform_hdr(). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/smb/client/cifsglob.h |  3 ++
 fs/smb/client/misc.c     |  2 ++
 fs/smb/client/smb2ops.c  | 66 ++++++++++++++++++++++++++++++++++------
 3 files changed, 62 insertions(+), 9 deletions(-)

diff --git a/fs/smb/client/cifsglob.h b/fs/smb/client/cifsglob.h
index 27de45375c8be..b4b2b725fb57d 100644
--- a/fs/smb/client/cifsglob.h
+++ b/fs/smb/client/cifsglob.h
@@ -993,6 +993,9 @@ struct cifs_ses {
 	__u16 session_flags;
 	__u8 smb3signingkey[SMB3_SIGN_KEY_SIZE];
 	__u8 smb3encryptionkey[SMB3_ENC_DEC_KEY_SIZE];
+	/* see fill_transform_hdr() */
+	atomic64_t enc_nonce_low;
+	u32 enc_nonce_high;
 	__u8 smb3decryptionkey[SMB3_ENC_DEC_KEY_SIZE];
 	__u8 preauth_sha_hash[SMB2_PREAUTH_HASH_SIZE];
 
diff --git a/fs/smb/client/misc.c b/fs/smb/client/misc.c
index ab34928e5ad05..3858a7e764220 100644
--- a/fs/smb/client/misc.c
+++ b/fs/smb/client/misc.c
@@ -85,6 +85,8 @@ sesInfoAlloc(void)
 		spin_lock_init(&ret_buf->iface_lock);
 		INIT_LIST_HEAD(&ret_buf->iface_list);
 		spin_lock_init(&ret_buf->chan_lock);
+		get_random_bytes(&ret_buf->enc_nonce_high,
+				 sizeof(ret_buf->enc_nonce_high));
 	}
 	return ret_buf;
 }
diff --git a/fs/smb/client/smb2ops.c b/fs/smb/client/smb2ops.c
index 20a166e1a5b52..eda722b273feb 100644
--- a/fs/smb/client/smb2ops.c
+++ b/fs/smb/client/smb2ops.c
@@ -4510,23 +4510,69 @@ smb2_dir_needs_close(struct cifsFileInfo *cfile)
 	return !cfile->invalidHandle;
 }
 
-static void
-fill_transform_hdr(struct smb2_transform_hdr *tr_hdr, unsigned int orig_len,
-		   struct smb_rqst *old_rq, __le16 cipher_type)
+/*
+ * The nonce of an encrypted message must not be used for any other encrypted
+ * message within the session (MS-SMB2 3.1.4.3), a random nonce only makes a
+ * collision unlikely, but with AES-GCM and AES-CCM a reused nonce reveals the
+ * XOR of the plaintexts and allows forgeries.
+ *
+ * So, like Samba, the nonce is a 64-bit counter of the session followed by
+ * random bits chosen when the session is allocated, 32 bits for AES-GCM and
+ * 24 bits for AES-CCM.
+ */
+static int fill_transform_hdr(struct TCP_Server_Info *server,
+			      struct smb2_transform_hdr *tr_hdr,
+			      unsigned int orig_len,
+			      struct smb_rqst *old_rq)
 {
 	struct smb2_hdr *shdr =
 			(struct smb2_hdr *)old_rq->rq_iov[0].iov_base;
+	__u64 ses_id = le64_to_cpu(shdr->SessionId);
+	__le16 cipher_type = server->cipher_type;
+	u8 *nonce = tr_hdr->Nonce;
+	struct cifs_ses *ses;
+	bool found = false;
+	u32 high = 0;
+	u64 low = 0;
 
 	memset(tr_hdr, 0, sizeof(struct smb2_transform_hdr));
 	tr_hdr->ProtocolId = SMB2_TRANSFORM_PROTO_NUM;
 	tr_hdr->OriginalMessageSize = cpu_to_le32(orig_len);
 	tr_hdr->Flags = cpu_to_le16(0x01);
-	if ((cipher_type == SMB2_ENCRYPTION_AES128_GCM) ||
-	    (cipher_type == SMB2_ENCRYPTION_AES256_GCM))
-		get_random_bytes(&tr_hdr->Nonce, SMB3_AES_GCM_NONCE);
-	else
-		get_random_bytes(&tr_hdr->Nonce, SMB3_AES_CCM_NONCE);
 	memcpy(&tr_hdr->SessionId, &shdr->SessionId, 8);
+
+	if (CIFS_SERVER_IS_CHAN(server))
+		server = server->primary_server;
+
+	spin_lock(&cifs_tcp_ses_lock);
+	list_for_each_entry(ses, &server->smb_ses_list, smb_ses_list) {
+		if (ses->Suid == ses_id) {
+			low = atomic64_inc_return(&ses->enc_nonce_low);
+			high = ses->enc_nonce_high;
+			found = true;
+			break;
+		}
+	}
+	spin_unlock(&cifs_tcp_ses_lock);
+
+	if (!found)
+		return -EAGAIN;
+
+	/* the counter can't wrap in practice, but never reuse a nonce */
+	if (WARN_ON_ONCE(low == 0))
+		return -EIO;
+
+	put_unaligned_le64(low, nonce);
+	if ((cipher_type == SMB2_ENCRYPTION_AES128_GCM) ||
+	    (cipher_type == SMB2_ENCRYPTION_AES256_GCM)) {
+		put_unaligned_le32(high, nonce + 8);
+	} else {
+		nonce[8] = high;
+		nonce[9] = high >> 8;
+		nonce[10] = high >> 16;
+	}
+
+	return 0;
 }
 
 static void *smb2_aead_req_alloc(struct crypto_aead *tfm, const struct smb_rqst *rqst,
@@ -4793,7 +4839,9 @@ smb3_init_transform_rq(struct TCP_Server_Info *server, int num_rqst,
 	}
 
 	/* fill the 1st iov with a transform header */
-	fill_transform_hdr(tr_hdr, orig_len, old_rq, server->cipher_type);
+	rc = fill_transform_hdr(server, tr_hdr, orig_len, old_rq);
+	if (rc)
+		goto err_free;
 
 	rc = crypt_message(server, num_rqst, new_rq, 1, server->secmech.enc);
 	cifs_dbg(FYI, "Encrypt message returned %d\n", rc);
-- 
2.53.0

