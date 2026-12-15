Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797338630;
	b=I4iYL/UEadS3F2VXQhsGajCnPlNIG14vSPfYXAauSnLwWYeIAFnyRY+pT64hRhIzpHc4
	 iPX9+Cc5kA3kJMmrXEmDfM3UCD7bJMggQjE6baoBxBLlvQ/TH7nmt8iFHKtzBzmmyC7Ph
	 8gR0sxmfjI/XF9ZdUzGXOrr5Yb3ztqBNRp3CizPacCdLUcmyWX5BK5hTpswy3n9A4AFVF
	 SMp6i4EXziCvp4hIkDQzSpi+/errhwpT4woEvUDT0tvV6otzONzax7e+R0GKd6QrTYly6
	 7sl5Wi3YRVNNbojA4e2vh7QG7+BSBugUzKGoctMHNeg7LaORQt6KME9UKSh47Td+8hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797338630;
	h=DMARC-Filter:X-UUID:X-CID-P-RULE:X-CID-O-INFO:X-CID-META:X-CID-BVR:
	 X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=c1twMbNyyrJvEoA3VsOKPk/81pbrHRCDLMiDtmidsVM=;
	b=oLXHRJV2ah/14qxYYLPXSNThMmdg72nzxgwLCf5leoAKXLsutYGQF4fveQMXyLUDoatW
	 8jJsqF8yNV6sSn47NjgROoxl1SKi5ac1RAqt+ispZ45rpZOob5MGaM6ctCp6VeuouDhEq
	 JMd/FHsvoY5VmGr5Lw7gKVzFvKeFn5G7VelVXIIznhqhqyptNTxnjD1FjYBaUWb71TY35
	 ubtF7ZRk7jPfNRHAlso+qQa53UlnNi7Z9bgVWWA9s0rw1zCBgGrGgmKPizi55VVDHifDc
	 i13Ji8vCzrM0T/ZO8T+GBccSmqHORI0fh4ASYI0AJLPInX3+O5r9WCDh8DVboaPifag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3FAD606A326
	for <linux-cifs@vger.kernel.org>; Tue, 15 Dec 2026 12:43:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3FAD606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: 2b009ec4f88511f19a56ed5b684f684d-20261215
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:06a5360a-ba44-43da-8f21-56acc54b849f,IP:0,U
	RL:0,TC:0,Content:-25,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTIO
	N:release,TS:-25
X-CID-META: VersionHash:7db8b62,CLOUDID:df5acb798939992745db758af7813183,BulkI
	D:nil,BulkQuantity:0,SF:81|82|102|865|898,TC:nil,Content:0|15|50|99,EDM:-3
	,IP:nil,URL:0,File:nil,RT:nil,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV
	:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 2b009ec4f88511f19a56ed5b684f684d-20261215
X-User: tanze@kylinos.cn
Received: from desktop-od00ebi.localdomain [(10.44.16.150)] by mailgw.kylinos.cn
	(envelope-from <tanze@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 2069783768; Tue, 15 Dec 2026 20:43:46 +0800
From: Ze Tan <tanze@kylinos.cn>
To: Paulo Alcantara <pc@manguebit.org>,
	Namjae Jeon <linkinjeon@kernel.org>,
	Ralph Boehme <slow@samba.org>,
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	Ronnie Sahlberg <ronniesahlberg@gmail.com>,
	Shyam Prasad N <sprasad@microsoft.com>,
	Bharath SM <bharathsm@microsoft.com>,
	linux-cifs@vger.kernel.org,
	samba-technical@lists.samba.org,
	Ze Tan <tanze@kylinos.cn>
Subject: [RFC PATCH 07/29] ksmbd: prepare POSIX extension version negotiation
Date: Tue, 15 Dec 2026 20:43:03 +0800
Message-ID: <050196ce0667f63a9903fc4f86c4f90bebd64e04.1797337087.git.tanze@kylinos.cn>
X-Mailer: git-send-email 2.43.0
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

