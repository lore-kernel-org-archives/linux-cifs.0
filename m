Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.77
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797395425;
	b=iEJsRG8ODjaGYQdf3EohtsgYfOYBZL+5EKQZGqnT0IbeKEjHWXgYnpV4/8J4CKUQ69+1
	 E+dxDQuS7be4yLbc9HaVsHKPrmtwerrN5yUwLw4g7MPt7snPipmT8UFSbKNx7K2i4SpNc
	 AB1XrwQXv3M3knWCv+wyEDGL9DjJuXLFua9RfLYeNkQF6OHT8ciKDCd4awH+ZW7h/7qWt
	 O3+5bem2SEnjpU0hfRU6G+0kO0jGJVqSmMsyqxSyLEH3sBxDpj3hDjLOLLRz6ZpfX4uRe
	 l2c1McXL7in71vP26nVgJEkuv4zKzjtzC7lftdhLMOO3JFQGCQ6OBG9YJqwYW5st2Kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797395425;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0CRKzB3sxo9NgWy6mLvw1oGOo1qYUM/vMo96+gidb7U=;
	b=tlKYEjuDv/zfaZw6GWuIZgk0Mqa4PoXtP6KWoC5F/8osF7CmLBbAYx1nLFOgJ5ZGreID
	 lBerAw1tRy/M6LqQ7D555kWTihWyH2Jt9Zp9Sn4+8gWdNnwk5j3AUi0zXzhQmEpY/JKLB
	 w+j/JNh56fIfHrneGLR6uJ+FZWAqmBo0f6BqK8g9OmAWP3g5pThcYQGaicWuX+OP42Rby
	 N+guLjbboz4ooEmV3/rKDX5TUGN/WQ8lEU3eTmR4f6emvj3oQekfafuEJrxuleMde5v00
	 1uKJw4nfkmxLiZXbTyOYBulUF7qCa+dbvBAIer3lMPp1Uo1DsEbwq2DANlZdNg3gUHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chenxiaosong.com;
	spf=pass smtp.mailfrom=chenxiaosong.com;
	dkim=pass header.d=chenxiaosong.com header.i=@chenxiaosong.com header.a=rsa-sha256 header.s=key1 header.b=IOGtvDb6;
	arc=none smtp.remote-ip=91.218.175.77
Received: from mta0.migadu.com (out-77.mta0.migadu.com [91.218.175.77])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38147606A31D
	for <linux-cifs@vger.kernel.org>; Wed, 16 Dec 2026 04:30:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38147606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chenxiaosong.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chenxiaosong.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=chenxiaosong.com header.i=@chenxiaosong.com header.a=rsa-sha256 header.s=key1 header.b=IOGtvDb6
X-Envelope-To: linux-cifs@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=ySUQTcVnzk9FZ4Aq66UeDPNQ1ggal6EkLs9uVcLFOJ4=;
 c=simple/simple; d=chenxiaosong.com;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797395423; v=1; x=1798000223;
 b=IOGtvDb645/7Fw2IBXfS7wALSnFPVuIiTQVUmZajOJjvvRw1maVW7sYtL8Q/NDkdCmk309R0
 FSjCoVaQqt7riICYx1DDjzF7jNuhwve5593QF71Hrl+zM8eb+wGeFMj1zAIK0pCibfHu62sH44J
 KmgZLrewL5V7qEnzq4uK8xjFDensibdAVH1vVzK7XjqoJ4+zia+KMd69CIrcFozBmjl62DfIYg4
 V5nwEDh7Wk5LiuJuPvD+mlxgqZ9mTfh0VzXNJcefwfikm+69zj8Qn1uIu10wW1CHTuh9hV5pr1/
 lb4DSRKqIKh4+h5h3VlMaSR7RHz7Q48ZmRhtaJbeUsbEA==
X-Envelope-To: linux-cifs@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 9dc82c167c1cf5c4;
	Wed, 16 Dec 2026 04:30:21 +0000
X-Mizu-Trace-ID: 9dc82c167c1cf5c4
X-Migadu-Flow: FLOW_OUT
From: ChenXiaoSong <chenxiaosong@chenxiaosong.com>
To: linkinjeon@kernel.org,
	pc@manguebit.org,
	ronniesahlberg@gmail.com,
	sprasad@microsoft.com,
	tom@talpey.com,
	bharathsm@microsoft.com,
	senozhatsky@chromium.org,
	metze@samba.org,
	slow@samba.org
Cc: linux-cifs@vger.kernel.org,
	samba-technical@lists.samba.org,
	tanze@kylinos.cn,
	chenxiaosong@chenxiaosong.com
Subject: [RFC PATCH 07/29] ksmbd: prepare POSIX extension version negotiation
Date: Wed, 16 Dec 2026 04:28:54 +0000
Message-ID: <050196ce0667f63a9903fc4f86c4f90bebd64e04.1797337087.git.tanze@kylinos.cn>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1797337087.git.tanze@kylinos.cn>
References: <cover.1797337087.git.tanze@kylinos.cn>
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
Message-ID: <20261216042854.yVkDfFzefUCWxeg0gcTP5VMdUiRgdSCGnyh926wKP7I@z>

From: Ze Tan <tanze@kylinos.cn>

Replace conn->posix_ext_supported with a u8 posix_ext_version field and
add decode_posix_ctxt() to parse the SMB2_POSIX_EXTENSIONS_AVAILABLE
negotiate context as an array of 16-byte tags, rejecting empty or
unaligned lengths while ignoring unknown tags.

Preserve the outer negotiation status in deassemble_neg_contexts() when
decode_posix_ctxt() succeeds so an optional POSIX context cannot mask a
missing mandatory preauth integrity context or later context error.

Keep negotiation limited to POSIX v1 until the server-side POSIX v2
namespace-qualified EA handling is in place.

Test this commit with an SMB 3.1.1 NEGOTIATE request containing
the mandatory preauth context and one POSIX context. Offer an
unknown 16-byte tag followed by v1 and expect a single v1 tag.
Repeat with a 17-byte POSIX context payload and expect
STATUS_INVALID_PARAMETER.

Signed-off-by: Ze Tan <tanze@kylinos.cn>
---
 fs/smb/server/connection.c        |  2 +-
 fs/smb/server/connection.h        |  2 +-
 fs/smb/server/mgmt/user_session.c |  2 +-
 fs/smb/server/smb2pdu.c           | 46 ++++++++++++++++++++++++++-----
 4 files changed, 42 insertions(+), 10 deletions(-)

diff --git a/fs/smb/server/connection.c b/fs/smb/server/connection.c
index 9c54acf5e6b9..818c98e96212 100644
--- a/fs/smb/server/connection.c
+++ b/fs/smb/server/connection.c
@@ -82,7 +82,7 @@ static void proc_show_conn_features(struct seq_file *m,
 			       "compress");
 	proc_show_conn_feature(m, &separator, conn->rdma_transform_ids,
 			       "rdma-transform");
-	proc_show_conn_feature(m, &separator, conn->posix_ext_supported, "posix");
+	proc_show_conn_feature(m, &separator, conn->posix_ext_version, "posix");
 	if (!separator)
 		seq_puts(m, "none");
 }
diff --git a/fs/smb/server/connection.h b/fs/smb/server/connection.h
index 891612382d0f..8b8ad704c30c 100644
--- a/fs/smb/server/connection.h
+++ b/fs/smb/server/connection.h
@@ -148,7 +148,7 @@ struct ksmbd_conn {
 	/* Bitmap indexed by SMB2_RDMA_TRANSFORM_* IDs. */
 	unsigned long			rdma_transform_ids;
 	bool				rdma_transform_negotiated;
-	bool				posix_ext_supported;
+	u8				posix_ext_version;
 	bool				signing_negotiated;
 	__le16				signing_algorithm;
 	bool				binding;
diff --git a/fs/smb/server/mgmt/user_session.c b/fs/smb/server/mgmt/user_session.c
index 4146d00e89a3..73ac5307375e 100644
--- a/fs/smb/server/mgmt/user_session.c
+++ b/fs/smb/server/mgmt/user_session.c
@@ -166,7 +166,7 @@ static int show_proc_session(struct seq_file *m, void *v)
 				chan->conn->vals->req_capabilities);
 		seq_putc(m, '\n');
 		seq_printf(m, "posix_extensions:\t%s\n",
-			   chan->conn->posix_ext_supported ? "yes" : "no");
+			   chan->conn->posix_ext_version ? "yes" : "no");
 
 		if (sess->sign) {
 			unsigned int algorithm =
diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
index 6c7de51fa774..0931a6cc9cb8 100644
--- a/fs/smb/server/smb2pdu.c
+++ b/fs/smb/server/smb2pdu.c
@@ -1677,7 +1677,8 @@ static void build_posix_ctxt(struct smb2_posix_neg_context *pneg_ctxt)
 {
 	pneg_ctxt->ContextType = SMB2_POSIX_EXTENSIONS_AVAILABLE;
 	pneg_ctxt->DataLength = cpu_to_le16(POSIX_CTXT_DATA_LEN);
-	memcpy(pneg_ctxt->Name, SMB2_CREATE_TAG_POSIX, POSIX_CTXT_DATA_LEN);
+	pneg_ctxt->Reserved = 0;
+	memcpy(pneg_ctxt->Name, SMB2_POSIX_TAG_V1, SMB2_POSIX_TAG_LEN);
 }
 
 static unsigned int assemble_neg_contexts(struct ksmbd_conn *conn,
@@ -1732,7 +1733,7 @@ static unsigned int assemble_neg_contexts(struct ksmbd_conn *conn,
 		neg_ctxt_cnt++;
 	}
 
-	if (conn->posix_ext_supported) {
+	if (conn->posix_ext_version) {
 		ctxt_size = round_up(ctxt_size, 8);
 		ksmbd_debug(SMB,
 			    "assemble SMB2_POSIX_EXTENSIONS_AVAILABLE context\n");
@@ -1969,6 +1970,33 @@ static __le32 decode_rdma_ctx(struct ksmbd_conn *conn,
 		if (id == SMB2_RDMA_TRANSFORM_ENCRYPTION)
 			conn->rdma_transform_ids |= BIT(id);
 	}
+
+	return STATUS_SUCCESS;
+}
+
+static __le32 decode_posix_ctxt(struct ksmbd_conn *conn,
+				const struct smb2_neg_context *pctx)
+{
+	unsigned int len = le16_to_cpu(pctx->DataLength);
+	unsigned int i;
+
+	conn->posix_ext_version = 0;
+	if (!len || len % SMB2_POSIX_TAG_LEN)
+		return STATUS_INVALID_PARAMETER;
+
+	for (i = 0; i < len; i += SMB2_POSIX_TAG_LEN) {
+		const u8 *tag = (const u8 *)pctx + sizeof(*pctx) + i;
+
+		if (!memcmp(tag, SMB2_POSIX_TAG_V1, SMB2_POSIX_TAG_LEN)) {
+			conn->posix_ext_version = SMB2_POSIX_VERSION_1;
+			break;
+		}
+	}
+
+	if (conn->posix_ext_version)
+		ksmbd_debug(SMB, "negotiated POSIX extension version %u\n",
+			    conn->posix_ext_version);
+
 	return STATUS_SUCCESS;
 }
 
@@ -2056,16 +2084,20 @@ static __le32 deassemble_neg_contexts(struct ksmbd_conn *conn,
 			if (status != STATUS_SUCCESS)
 				break;
 		} else if (pctx->ContextType == SMB2_POSIX_EXTENSIONS_AVAILABLE) {
+			__le32 rc_status;
+
 			ksmbd_debug(SMB,
 				    "deassemble SMB2_POSIX_EXTENSIONS_AVAILABLE context\n");
-			if (posix_ctxt_seen || clen != POSIX_CTXT_DATA_LEN) {
+			if (posix_ctxt_seen) {
 				status = STATUS_INVALID_PARAMETER;
 				break;
 			}
 			posix_ctxt_seen = true;
-			if (!memcmp((char *)pctx + sizeof(*pctx),
-				    SMB2_CREATE_TAG_POSIX, POSIX_CTXT_DATA_LEN))
-				conn->posix_ext_supported = true;
+			rc_status = decode_posix_ctxt(conn, pctx);
+			if (rc_status != STATUS_SUCCESS) {
+				status = rc_status;
+				break;
+			}
 		} else if (pctx->ContextType == SMB2_SIGNING_CAPABILITIES) {
 			ksmbd_debug(SMB,
 				    "deassemble SMB2_SIGNING_CAPABILITIES context\n");
@@ -3309,7 +3341,7 @@ int smb2_tree_connect(struct ksmbd_work *work)
 	}
 
 	status.tree_conn->maximal_access = le32_to_cpu(rsp->MaximalAccess);
-	if (conn->posix_ext_supported)
+	if (conn->posix_ext_version)
 		status.tree_conn->posix_extensions = true;
 
 	down_write(&sess->tree_conns_lock);
-- 
2.43.0

