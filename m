Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.235
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797394937;
	b=AIbAxZqsJaMhp7ag/jAD9m+AnW7XIfsxiaATGL9m+N9qd3OtOvJoCKT2KowNcChf5sPU
	 V5bxNYvMSDjArRo4vHvq3TfarJo82yOkBt0oKHX+cShk6qF84D5R5jHInYEmjTdE4ApN0
	 9/CLVkAk/fDbJQuIvEsxgE5FlErBFFzKcOPT0iN9DmA7OeRCIAvcHrFaidThQqnfbB6Yp
	 EHtedVja/ipWJhUw5Xs3ITGmTMjNmJT1u3Mey6GPD1eytwRKAbI4wcvUl1y2dG8xxOI7L
	 YaDFxLLJEl6Ikoh4rO6PO11VRlRRmNwoAFpaUa3JF/2CnSLvmV8DBqFTgfB+ezdW5gQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797394937;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=lOzhQmWlDrnlcQV2O/3d1zzPJ45cdFRwyXLv1n21+50=;
	b=ifwB5LB+SYerjLhhmil/CHHzyrTfQqPUUxfc/3QzrLOJUuPqLYutIUGKG19JSEWes4Dt
	 a+lBOoqKy68+RehtktTBWt4V8llHxhC7YWZjxJUOGM4mSki1VtcSFtL8KcVlWy94NgRG8
	 lA7drJUv8z/73Sy25ii8PCrYa+3Y/l+0zej/N5gRkaY/xrRdeFRqaHPX5kWdAT9FF7/nR
	 XOfXyPxvJImgsJsyossNIszoLrthUBXfPVtPPrxTt0bILnpx73+1HopPHYnb3VJ7nrqUg
	 KRoUA4GL0OGv+H9Huf8HQIdOmNPwgJyubdZMh8ZeXa+AKs2AdxzsNE4nFk1oWu/R8Jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chenxiaosong.com;
	spf=pass smtp.mailfrom=chenxiaosong.com;
	dkim=pass header.d=chenxiaosong.com header.i=@chenxiaosong.com header.a=rsa-sha256 header.s=key1 header.b=I00Ngsgp;
	arc=none smtp.remote-ip=91.218.175.235
Received: from mta0.migadu.com (out-235.mta0.migadu.com [91.218.175.235])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07C98606A31D
	for <linux-cifs@vger.kernel.org>; Wed, 16 Dec 2026 04:22:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07C98606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chenxiaosong.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chenxiaosong.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=chenxiaosong.com header.i=@chenxiaosong.com header.a=rsa-sha256 header.s=key1 header.b=I00Ngsgp
X-Envelope-To: linux-cifs@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=x5yBBEbQR+i7orx7PWXlVhRXrHkERvk3fa/CyP1c5+k=;
 c=simple/simple; d=chenxiaosong.com;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797394935; v=1; x=1797999735;
 b=I00NgsgpgBumafvN240Jm+Hjuc7gPhaoI9gpHFCkTWt2ON30IO1y0IBL9WlCpA/By0x6x/Vc
 ogrP4o2fZWRuIgQ44xjvQgpSjyPZeq+REcegmBMw0thAQtREnYqonlLdJWkfAkB9CrxTzJMB7X/
 5HufR6+OS1g6hyAL17yV7h0/xLLPR3pnOPKhqUpsIUnmKE3r+G5T/rvDUeOQvAR9ASmGulKCKb/
 wwxcxmkS53spPyUj2QWaVaE83DQS5xJr36m/8M4HN/IQ1Z8VWeV+Wgo/C7frL8R02PzZI64nUSs
 +rmAAPPzpOgN0dj0Mwp8MSSENWYwyxs3jVxKCTCkQrnGQ==
X-Envelope-To: linux-cifs@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id c5c8230a36b0241f;
	Wed, 16 Dec 2026 04:22:14 +0000
X-Mizu-Trace-ID: c5c8230a36b0241f
X-Migadu-Flow: FLOW_OUT
From: ChenXiaoSong <chenxiaosong@chenxiaosong.com>
To: linkinjeon@kernel.org,
	pc@manguebit.org,
	ronniesahlberg@gmail.com,
	sprasad@microsoft.com,
	tom@talpey.com,
	bharathsm@microsoft.com,
	senozhatsky@chromium.org,
	slow@samba.org
Cc: linux-cifs@vger.kernel.org,
	samba-technical@lists.samba.org,
	chenxiaosong@chenxiaosong.com,
	Ze Tan <tanze@kylinos.cn>
Subject: [RFC PATCH 22/29] smb: client: negotiate POSIX extension versions
Date: Wed, 16 Dec 2026 04:21:50 +0000
Message-ID: <a090b042a74849bca9ed0ba01728d60cb72d93fc.1797337087.git.tanze@kylinos.cn>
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

From: Ze Tan <tanze@kylinos.cn>

Offer v1 and v2 in SMB3.1.1 NEGOTIATE and validate the server selection.
Some servers only accept a single v1 tag. When the dual-tag request
gets STATUS_INVALID_PARAMETER, wait for a fresh transport and retry
once with v1. Match the primary channel's version on secondary channels
and preserve the format of EA traffic across reconnects.

With the full series, mount a share on a fresh connection.

  $ opts=vers=3.1.1,posix,nosharesock,credentials=/path/to/creds
  $ mount -t cifs //server/TEST /mnt/test -o "$opts"
  $ grep 'posix=' /proc/fs/cifs/DebugData
  $ umount /mnt/test

Expect posix=2 with a v2 server. Repeat with an older ksmbd
rejecting the two-tag offer. Expect one retry over a new connection
and posix=1.

Signed-off-by: Ze Tan <tanze@kylinos.cn>
---
 fs/smb/client/cifs_debug.c |   4 +-
 fs/smb/client/cifsglob.h   |   4 +-
 fs/smb/client/connect.c    |  18 ++++-
 fs/smb/client/smb1ops.c    |   2 +-
 fs/smb/client/smb2ops.c    |   4 +-
 fs/smb/client/smb2pdu.c    | 133 ++++++++++++++++++++++++++-----------
 fs/smb/client/smb2proto.h  |   2 +-
 7 files changed, 116 insertions(+), 51 deletions(-)

diff --git a/fs/smb/client/cifs_debug.c b/fs/smb/client/cifs_debug.c
index 577f0ddede90..36e53c773eef 100644
--- a/fs/smb/client/cifs_debug.c
+++ b/fs/smb/client/cifs_debug.c
@@ -521,8 +521,8 @@ static int cifs_debug_data_proc_show(struct seq_file *m, void *v)
 			server->dialect);
 		if (server->sign)
 			seq_printf(m, " signed");
-		if (server->posix_ext_supported)
-			seq_printf(m, " posix");
+		if (server->posix_ext_version)
+			seq_printf(m, " posix=%u", server->posix_ext_version);
 		if (server->nosharesock)
 			seq_printf(m, " nosharesock");
 
diff --git a/fs/smb/client/cifsglob.h b/fs/smb/client/cifsglob.h
index b537f8454c4e..c658699e636f 100644
--- a/fs/smb/client/cifsglob.h
+++ b/fs/smb/client/cifsglob.h
@@ -367,7 +367,7 @@ struct smb_version_operations {
 	/* negotiate to the server */
 	int (*negotiate)(const unsigned int xid,
 			 struct cifs_ses *ses,
-			 struct TCP_Server_Info *server);
+			 struct TCP_Server_Info *server, bool *posix_v1_only);
 	/* set negotiated write size */
 	unsigned int (*negotiate_wsize)(struct cifs_tcon *tcon, struct smb3_fs_context *ctx);
 	/* set negotiated read size */
@@ -798,7 +798,7 @@ struct TCP_Server_Info {
 	__le16	cipher_type;
 	 /* save initial negprot hash */
 	__u8	preauth_sha_hash[SMB2_PREAUTH_HASH_SIZE];
-	bool	posix_ext_supported;
+	u8	posix_ext_version;
 	struct delayed_work reconnect; /* reconnect workqueue job */
 	struct mutex reconnect_mutex; /* prevent simultaneous reconnects */
 	bool need_sock_shutdown; /* shutdown socket when need to reconnect */
diff --git a/fs/smb/client/connect.c b/fs/smb/client/connect.c
index b56b9022d120..1e4f5d8644af 100644
--- a/fs/smb/client/connect.c
+++ b/fs/smb/client/connect.c
@@ -2852,7 +2852,7 @@ cifs_get_tcon(struct cifs_ses *ses, struct smb3_fs_context *ctx, bool unlinked)
 	}
 
 	if (ctx->linux_ext) {
-		if (ses->server->posix_ext_supported) {
+		if (ses->server->posix_ext_version) {
 			tcon->posix_extensions = true;
 			pr_warn_once("SMB3.11 POSIX Extensions are experimental\n");
 		} else if ((ses->server->vals->protocol_id == SMB311_PROT_ID) ||
@@ -4102,7 +4102,7 @@ int
 cifs_negotiate_protocol(const unsigned int xid, struct cifs_ses *ses,
 			struct TCP_Server_Info *server)
 {
-	bool in_retry = false;
+	bool in_retry = false, posix_v1_only = false;
 	int rc = 0;
 
 	if (!server->ops->need_neg || !server->ops->negotiate)
@@ -4128,7 +4128,19 @@ cifs_negotiate_protocol(const unsigned int xid, struct cifs_ses *ses,
 	server->neg_start = jiffies;
 	spin_unlock(&server->srv_lock);
 
-	rc = server->ops->negotiate(xid, ses, server);
+	rc = server->ops->negotiate(xid, ses, server, &posix_v1_only);
+	if (rc == -EAGAIN && posix_v1_only && !in_retry) {
+		/* Let the demultiplex thread reconnect before repeating NEGOTIATE. */
+		if (!cifs_tcp_ses_needs_reconnect(server, 1))
+			return -EHOSTDOWN;
+		rc = wait_event_killable_timeout(server->response_q,
+			READ_ONCE(server->tcpStatus) != CifsNeedReconnect, 10 * HZ);
+		if (rc <= 0)
+			return rc ?: -EHOSTDOWN;
+
+		in_retry = true;
+		goto retry;
+	}
 	if (rc == -EAGAIN) {
 		/* Allow one retry attempt */
 		if (!in_retry) {
diff --git a/fs/smb/client/smb1ops.c b/fs/smb/client/smb1ops.c
index 2c5c5965c2d9..2ed5ff1f855e 100644
--- a/fs/smb/client/smb1ops.c
+++ b/fs/smb/client/smb1ops.c
@@ -410,7 +410,7 @@ cifs_need_neg(struct TCP_Server_Info *server)
 static int
 cifs_negotiate(const unsigned int xid,
 	       struct cifs_ses *ses,
-	       struct TCP_Server_Info *server)
+	       struct TCP_Server_Info *server, bool *posix_v1_only)
 {
 	int rc;
 	rc = CIFSSMBNegotiate(xid, ses, server);
diff --git a/fs/smb/client/smb2ops.c b/fs/smb/client/smb2ops.c
index 3784a57742a3..3c9c85ddbf7c 100644
--- a/fs/smb/client/smb2ops.c
+++ b/fs/smb/client/smb2ops.c
@@ -473,14 +473,14 @@ smb2_need_neg(struct TCP_Server_Info *server)
 static int
 smb2_negotiate(const unsigned int xid,
 	       struct cifs_ses *ses,
-	       struct TCP_Server_Info *server)
+	       struct TCP_Server_Info *server, bool *posix_v1_only)
 {
 	int rc;
 
 	spin_lock(&server->mid_counter_lock);
 	server->current_mid = 0;
 	spin_unlock(&server->mid_counter_lock);
-	rc = SMB2_negotiate(xid, ses, server);
+	rc = SMB2_negotiate(xid, ses, server, posix_v1_only);
 	return rc;
 }
 
diff --git a/fs/smb/client/smb2pdu.c b/fs/smb/client/smb2pdu.c
index a109a03914b8..56ae2436e58b 100644
--- a/fs/smb/client/smb2pdu.c
+++ b/fs/smb/client/smb2pdu.c
@@ -750,43 +750,41 @@ build_netname_ctxt(struct smb2_netname_neg_context *pneg_ctxt, char *hostname)
 	return ALIGN(le16_to_cpu(pneg_ctxt->DataLength) + sizeof(struct smb2_neg_context), 8);
 }
 
-static void
-build_posix_ctxt(struct smb2_posix_neg_context *pneg_ctxt)
+static unsigned int
+build_posix_ctxt(struct smb2_neg_context *pneg_ctxt, u8 version)
 {
+	u8 *tags = (u8 *)(pneg_ctxt + 1);
+	unsigned int len = SMB2_POSIX_TAG_LEN;
+
 	pneg_ctxt->ContextType = SMB2_POSIX_EXTENSIONS_AVAILABLE;
-	pneg_ctxt->DataLength = cpu_to_le16(POSIX_CTXT_DATA_LEN);
-	/* SMB2_CREATE_TAG_POSIX is "0x93AD25509CB411E7B42383DE968BCD7C" */
-	pneg_ctxt->Name[0] = 0x93;
-	pneg_ctxt->Name[1] = 0xAD;
-	pneg_ctxt->Name[2] = 0x25;
-	pneg_ctxt->Name[3] = 0x50;
-	pneg_ctxt->Name[4] = 0x9C;
-	pneg_ctxt->Name[5] = 0xB4;
-	pneg_ctxt->Name[6] = 0x11;
-	pneg_ctxt->Name[7] = 0xE7;
-	pneg_ctxt->Name[8] = 0xB4;
-	pneg_ctxt->Name[9] = 0x23;
-	pneg_ctxt->Name[10] = 0x83;
-	pneg_ctxt->Name[11] = 0xDE;
-	pneg_ctxt->Name[12] = 0x96;
-	pneg_ctxt->Name[13] = 0x8B;
-	pneg_ctxt->Name[14] = 0xCD;
-	pneg_ctxt->Name[15] = 0x7C;
+	pneg_ctxt->Reserved = 0;
+	memcpy(tags, version == SMB2_POSIX_VERSION_2 ? SMB2_POSIX_TAG_V2 :
+	       SMB2_POSIX_TAG_V1, SMB2_POSIX_TAG_LEN);
+	if (!version) {
+		memcpy(tags + SMB2_POSIX_TAG_LEN, SMB2_POSIX_TAG_V2,
+		       SMB2_POSIX_TAG_LEN);
+		len += SMB2_POSIX_TAG_LEN;
+	}
+	pneg_ctxt->DataLength = cpu_to_le16(len);
+	return sizeof(*pneg_ctxt) + len;
 }
 
-static void
+static bool
 assemble_neg_contexts(struct smb2_negotiate_req *req,
-		      struct TCP_Server_Info *server, unsigned int *total_len)
+		      struct TCP_Server_Info *server, unsigned int *total_len,
+		      bool posix_v1_only)
 {
 	unsigned int ctxt_len, neg_context_count;
 	struct TCP_Server_Info *pserver;
 	char *pneg_ctxt;
 	char *hostname;
+	u8 posix_version;
+	bool offer_posix;
 
 	if (*total_len > 200) {
 		/* In case length corrupted don't want to overrun smb buffer */
 		cifs_server_dbg(VFS, "Bad frame length assembling neg contexts\n");
-		return;
+		return false;
 	}
 
 	/*
@@ -825,10 +823,16 @@ assemble_neg_contexts(struct smb2_negotiate_req *req,
 		neg_context_count = 2;
 	cifs_server_unlock(pserver);
 
-	build_posix_ctxt((struct smb2_posix_neg_context *)pneg_ctxt);
-	*total_len += sizeof(struct smb2_posix_neg_context);
-	pneg_ctxt += sizeof(struct smb2_posix_neg_context);
-	neg_context_count++;
+	posix_version = READ_ONCE(pserver->posix_ext_version);
+	offer_posix = !SERVER_IS_CHAN(server) || posix_version;
+	if (posix_v1_only)
+		posix_version = SMB2_POSIX_VERSION_1;
+	if (offer_posix) {
+		ctxt_len = build_posix_ctxt((void *)pneg_ctxt, posix_version);
+		*total_len += ctxt_len;
+		pneg_ctxt += ctxt_len;
+		neg_context_count++;
+	}
 
 	if (server->compression.requested) {
 		build_compression_ctxt((struct smb2_compression_capabilities_context *)
@@ -850,9 +854,9 @@ assemble_neg_contexts(struct smb2_negotiate_req *req,
 	/* check for and add transport_capabilities and signing capabilities */
 	req->NegotiateContextCount = cpu_to_le16(neg_context_count);
 
+	return offer_posix && !posix_version;
 }
 
-/* If invalid preauth context warn but use what we requested, SHA-512 */
 static void decode_preauth_context(struct smb2_preauth_neg_context *ctxt)
 {
 	unsigned int len = le16_to_cpu(ctxt->DataLength);
@@ -1009,15 +1013,38 @@ static void decode_signing_ctx(struct TCP_Server_Info *server,
 		     server->signing_algorithm);
 }
 
+static int decode_posix_ctx(struct TCP_Server_Info *server,
+			    struct smb2_posix_neg_context *pctxt, u8 *version)
+{
+	const u8 *tag = (u8 *)pctxt + sizeof(struct smb2_neg_context);
+
+	if (le16_to_cpu(pctxt->DataLength) != SMB2_POSIX_TAG_LEN) {
+		cifs_server_dbg(VFS, "Invalid POSIX negotiate context length\n");
+		return -EINVAL;
+	}
+
+	if (!memcmp(tag, SMB2_POSIX_TAG_V2, SMB2_POSIX_TAG_LEN))
+		*version = SMB2_POSIX_VERSION_2;
+	else if (!memcmp(tag, SMB2_POSIX_TAG_V1, SMB2_POSIX_TAG_LEN))
+		*version = SMB2_POSIX_VERSION_1;
+	else {
+		cifs_server_dbg(VFS, "Unknown POSIX negotiate context tag\n");
+		return -EINVAL;
+	}
+
+	return 0;
+}
+
 
 static int smb311_decode_neg_context(struct smb2_negotiate_rsp *rsp,
 				     struct TCP_Server_Info *server,
-				     unsigned int len_of_smb)
+				     unsigned int len_of_smb, u8 *posix_version)
 {
 	struct smb2_neg_context *pctx;
 	unsigned int offset = le32_to_cpu(rsp->NegotiateContextOffset);
 	unsigned int ctxt_cnt = le16_to_cpu(rsp->NegotiateContextCount);
 	unsigned int len_of_ctxts, i;
+	int posix_ctxt_cnt = 0;
 	int rc = 0;
 
 	cifs_dbg(FYI, "decoding %d negotiate contexts\n", ctxt_cnt);
@@ -1032,7 +1059,7 @@ static int smb311_decode_neg_context(struct smb2_negotiate_rsp *rsp,
 		int clen;
 		/* check that offset is not beyond end of SMB */
 		if (len_of_ctxts < sizeof(struct smb2_neg_context))
-			break;
+			return -EINVAL;
 
 		pctx = (struct smb2_neg_context *)(offset + (char *)rsp);
 		clen = sizeof(struct smb2_neg_context)
@@ -1045,7 +1072,7 @@ static int smb311_decode_neg_context(struct smb2_negotiate_rsp *rsp,
 		if (i + 1 != ctxt_cnt)
 			clen = ALIGN(clen, 8);
 		if (clen > len_of_ctxts)
-			break;
+			return -EINVAL;
 
 		if (pctx->ContextType == SMB2_PREAUTH_INTEGRITY_CAPABILITIES)
 			decode_preauth_context(
@@ -1056,9 +1083,13 @@ static int smb311_decode_neg_context(struct smb2_negotiate_rsp *rsp,
 		else if (pctx->ContextType == SMB2_COMPRESSION_CAPABILITIES)
 			decode_compress_ctx(server,
 				(struct smb2_compression_capabilities_context *)pctx);
-		else if (pctx->ContextType == SMB2_POSIX_EXTENSIONS_AVAILABLE)
-			server->posix_ext_supported = true;
-		else if (pctx->ContextType == SMB2_SIGNING_CAPABILITIES)
+		else if (pctx->ContextType == SMB2_POSIX_EXTENSIONS_AVAILABLE) {
+			if (posix_ctxt_cnt++)
+				rc = -EINVAL;
+			else
+				rc = decode_posix_ctx(server,
+					(struct smb2_posix_neg_context *)pctx, posix_version);
+		} else if (pctx->ContextType == SMB2_SIGNING_CAPABILITIES)
 			decode_signing_ctx(server,
 				(struct smb2_signing_capabilities *)pctx);
 		else
@@ -1145,19 +1176,21 @@ add_posix_context(struct kvec *iov, unsigned int *num_iovec, umode_t mode)
 int
 SMB2_negotiate(const unsigned int xid,
 	       struct cifs_ses *ses,
-	       struct TCP_Server_Info *server)
+	       struct TCP_Server_Info *server, bool *posix_v1_only)
 {
 	struct smb_rqst rqst;
 	struct smb2_negotiate_req *req;
 	struct smb2_negotiate_rsp *rsp;
 	struct kvec iov[1];
-	struct kvec rsp_iov;
+	struct kvec rsp_iov = {};
 	int rc;
 	int resp_buftype;
 	int blob_offset, blob_length;
 	char *security_blob;
 	int flags = CIFS_NEG_OP;
 	unsigned int total_len;
+	u8 posix_version = 0;
+	bool offered_two_tags = false;
 
 	cifs_dbg(FYI, "Negotiate protocol\n");
 
@@ -1220,7 +1253,9 @@ SMB2_negotiate(const unsigned int xid,
 		     SMB3ANY_VERSION_STRING) == 0) ||
 		    (strcmp(server->vals->version_string,
 		     SMBDEFAULT_VERSION_STRING) == 0))
-			assemble_neg_contexts(req, server, &total_len);
+			offered_two_tags = assemble_neg_contexts(req, server,
+								 &total_len,
+								 *posix_v1_only);
 	}
 	iov[0].iov_base = (char *)req;
 	iov[0].iov_len = total_len;
@@ -1240,8 +1275,16 @@ SMB2_negotiate(const unsigned int xid,
 	if (rc == -EOPNOTSUPP) {
 		cifs_server_dbg(VFS, "Dialect not supported by server. Consider  specifying vers=1.0 or vers=2.0 on mount for accessing older servers\n");
 		goto neg_exit;
-	} else if (rc != 0)
+	} else if (rc) {
+		if (rc == -EINVAL && offered_two_tags &&
+		    rsp_iov.iov_len >= sizeof(rsp->hdr) &&
+		    rsp->hdr.Command == SMB2_NEGOTIATE &&
+		    rsp->hdr.Status == STATUS_INVALID_PARAMETER) {
+			*posix_v1_only = true;
+			rc = -EAGAIN;
+		}
 		goto neg_exit;
+	}
 
 	u16 dialect = le16_to_cpu(rsp->DialectRevision);
 	if (strcmp(server->vals->version_string,
@@ -1380,16 +1423,26 @@ SMB2_negotiate(const unsigned int xid,
 			rc = smb_EIO1(smb_eio_trace_neg_decode_token, rc);
 	}
 
-	if (server->dialect == SMB311_PROT_ID) {
+	if (!rc && server->dialect == SMB311_PROT_ID) {
 		if (rsp->NegotiateContextCount)
 			rc = smb311_decode_neg_context(rsp, server,
-						       rsp_iov.iov_len);
+						       rsp_iov.iov_len,
+						       &posix_version);
 		else
 			cifs_server_dbg(VFS, "Missing expected negotiate contexts\n");
 	}
 
+	if (!rc &&
+	    ((SERVER_IS_CHAN(server) &&
+	      posix_version != READ_ONCE(server->primary_server->posix_ext_version)) ||
+	     (server->posix_ext_version && posix_version != server->posix_ext_version) ||
+	     (*posix_v1_only && posix_version == SMB2_POSIX_VERSION_2)))
+		rc = -EOPNOTSUPP;
+
 	if (server->cipher_type && !rc)
 		rc = smb3_crypto_aead_allocate(server);
+	if (!rc)
+		WRITE_ONCE(server->posix_ext_version, posix_version);
 neg_exit:
 	free_rsp_buf(resp_buftype, rsp);
 	return rc;
diff --git a/fs/smb/client/smb2proto.h b/fs/smb/client/smb2proto.h
index 7bd118dd39d0..8965aef07475 100644
--- a/fs/smb/client/smb2proto.h
+++ b/fs/smb/client/smb2proto.h
@@ -138,7 +138,7 @@ bool smb2_should_replay(struct cifs_tcon *tcon, int *pretries,
  * are contained within these calls.
  */
 int SMB2_negotiate(const unsigned int xid, struct cifs_ses *ses,
-		   struct TCP_Server_Info *server);
+		   struct TCP_Server_Info *server, bool *posix_v1_only);
 int SMB2_sess_setup(const unsigned int xid, struct cifs_ses *ses,
 		    struct TCP_Server_Info *server);
 int SMB2_logoff(const unsigned int xid, struct cifs_ses *ses);
-- 
2.43.0

