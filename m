Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796799710;
	b=FB+vSVDQd93y+vZy5+J30+jaFQ4VjsQQT9LFxSvENhzuk62dzcaxyy3/h0ck/0cguEXs
	 1MniksqSbGNs8agEeroJS/yuSwKBcA4nycMIk+j+PwJ8LRF8ItLKi7Q8ZySt4dnENmM/H
	 tf7XLM/atAc+i0wJOSlZj8yi9+8+E9lcBBzjw/SSnE9BMNlGn1OcFiVk5z4L4Evz+L3u3
	 z8vRM3mmwxrVYoo7MDAu/GYS9kNeckenAAhDmCofLulWmtt6p0b+4o4bvGgQEFafBTsRk
	 x7fETaT3s75N1/W+c/g+G4lyMeBzl8deNrhl3BIzfB6DiMUUoePbD8JxirHzR4XBuiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796799710;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=zbJ67yaQYiohJGm3j7fK3LsJCLWkAkCs8Lw82WA0IY4=;
	b=IFsiW9EuTBEXdvFI2Ey8MQwyKiRShJ/cN4fWjUnVKjC7V7hKseQEhCL75vvdWhl/khLy
	 O8+ucEbAqpICAlyFNM4QPj9bcielmY6+f69Ln8bLbrSLm4uYtCsPFx+eMc73+M5BfE/OT
	 v9tiQWAxZ9CdWzEH/8+tUUVYLD5KM5Dwtnge5SlamzjYqn36k0z6RWsutn28W7BtEHg0e
	 Wa6S4qNVyrFzse8JWMOG/RqMpq9tW3VMC2pwAMMON/NZMBSuFJilJ+5QfASegTlN/ZEtt
	 EUKUyIJt0SrLaBPrC5df2xivc+nn/6JdOMXbB157cOHdXnfdovc608yR1EkC4rEB8lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=QPHBw2O4;
	arc=none smtp.remote-ip=91.218.175.211
Received: from mta0.migadu.com (out-211.mta0.migadu.com [91.218.175.211])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DE24606A32D
	for <linux-cifs@vger.kernel.org>; Wed,  9 Dec 2026 07:01:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DE24606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=QPHBw2O4
X-Envelope-To: linux-cifs@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=5S3+ue8bgJR6UM4bxD7VOXWLJzYAiVb2rXOVaBGO5C8=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796799708; v=1; x=1797404508;
 b=QPHBw2O4Np0T3MKb3U2Jiq34YwZpcGfoGUhO7NgRpfis5pAaWrMIzk70DIDP4soNzDBF6BMk
 FdMCu9QnY9qxQfqZuNs2RFLEtNECWc1/+fxF0Oo1jX1dpc/TpBJF+OBgHjgkEbsF74XfPhZdC1l
 w55JGwjkQshgMpy6UyVQVZ0w=
X-Envelope-To: linux-cifs@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 6d6a020d0f3cebc2;
	Wed, 09 Dec 2026 07:01:48 +0000
X-Mizu-Trace-ID: 6d6a020d0f3cebc2
X-Migadu-Flow: FLOW_OUT
From: Huiwen He <huiwen.he@linux.dev>
To: linkinjeon@kernel.org
Cc: linux-cifs@vger.kernel.org,
	senozhatsky@chromium.org,
	tom@talpey.com,
	chenxiaosong@chenxiaosong.com
Subject: [PATCH v2 2/3] ksmbd: shrink reply buffers for CREATE, SET_INFO and CLOSE compounds
Date: Wed,  9 Dec 2026 15:01:34 +0800
Message-ID: <20261209070135.4131681-3-huiwen.he@linux.dev>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261209070135.4131681-1-huiwen.he@linux.dev>
References: <20261209070135.4131681-1-huiwen.he@linux.dev>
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

From: Huiwen He <hehuiwen@kylinos.cn>

The Linux SMB client can update timestamps with CREATE/SET_INFO/CLOSE
and unlink files with CREATE/CLOSE. At a 4 MiB transaction limit,
ksmbd allocates 4,194,756 bytes for either compound reply.

Scan up to four commands and sum their aligned reply bounds, counting
the transport prefix once. Use the dialect's maximum CREATE reply
size and the fixed reservations for SET_INFO and CLOSE. Keep the large
buffer for longer chains or commands without a known bound.

Run the commands below from a writable SMB 3.1.1 mount. Set FS_SRC to
the local directory you want to archive. The test used the 2,388 files
under fs/ at the base of this series.

    # Prepare inputs
    FS_SRC=/tmp/ksmbd-bench/fs
    archive=$(mktemp)
    files=$(mktemp)
    tar cf "$archive" -C "$FS_SRC" .
    (cd "$FS_SRC" && find . -type f -print0) > "$files"

    # Test tar
    d=$(mktemp -d ./ksmbd.XXXXXX) &&
    /usr/bin/time -f 'tar   %e s' tar xf "$archive" -C "$d"

    # Test touch
    (cd "${d:?}" && /usr/bin/time -f 'touch %e s' \
        xargs -0 touch -m -t 202501020304.05 < "$files")

    # Test rm
    /usr/bin/time -f 'rm -r %e s' rm -r "$d"

    rm "$archive" "$files"

Tested with a 128-CPU Xeon Gold 6430 server and a 4-vCPU client VM.

    Workload               Before (s)  After (s)  Change
    tar                         7.890      5.185  -34.3%
    touch (GNU 9.4)             7.710      5.205  -32.5%
    touch (uutils 0.10.0)       7.930      5.810  -26.7%
    rm -r                       4.030      1.470  -63.5%

Signed-off-by: Huiwen He <hehuiwen@kylinos.cn>
---
 fs/smb/server/smb2pdu.c | 94 ++++++++++++++++++++++++++++++++++-------
 1 file changed, 78 insertions(+), 16 deletions(-)

diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
index 3598a7ddd33b..5b138d8d3a61 100644
--- a/fs/smb/server/smb2pdu.c
+++ b/fs/smb/server/smb2pdu.c
@@ -676,6 +676,14 @@ static bool smb2_compound_has_failed(struct ksmbd_work *work,
 	return true;
 }
 
+static size_t smb2_min_rsp_size(const struct smb_version_values *vals, __le16 cmd)
+{
+	/* smb2_open() appends CREATE contexts without checking the space left. */
+	if (cmd == SMB2_CREATE)
+		return max_t(size_t, MAX_CIFS_SMALL_BUFFER_SIZE, vals->create_rsp_size);
+	return MAX_CIFS_SMALL_BUFFER_SIZE;
+}
+
 /**
  * is_chained_smb2_message() - check for chained command
  * @work:	smb work containing smb request buffer
@@ -693,8 +701,8 @@ bool is_chained_smb2_message(struct ksmbd_work *work)
 	hdr = ksmbd_req_buf_next(work);
 	next_cmd = le32_to_cpu(hdr->NextCommand);
 	if (next_cmd > 0) {
-		size_t next_rsp_sz = MAX_CIFS_SMALL_BUFFER_SIZE;
 		struct smb2_hdr *next_hdr;
+		size_t next_rsp_sz;
 
 		if ((u64)work->next_smb2_rcv_hdr_off + next_cmd +
 			__SMB2_HEADER_STRUCTURE_SIZE >
@@ -704,16 +712,8 @@ bool is_chained_smb2_message(struct ksmbd_work *work)
 			goto last_rsp;
 		}
 
-		/*
-		 * The next response starts at the 8-byte aligned end of this one.
-		 * smb2_open() appends create contexts without checking the space
-		 * left, so reserve the largest CREATE response for a chained
-		 * CREATE, as smb2_allocate_rsp_buf() does for a single one.
-		 */
 		next_hdr = (struct smb2_hdr *)((char *)hdr + next_cmd);
-		if (le16_to_cpu(next_hdr->Command) == SMB2_CREATE_HE)
-			next_rsp_sz = max_t(size_t, next_rsp_sz,
-					    work->conn->vals->create_rsp_size);
+		next_rsp_sz = smb2_min_rsp_size(work->conn->vals, next_hdr->Command);
 
 		if ((u64)ALIGN(get_rfc1002_len(work->response_buf), 8) +
 		    next_rsp_sz > work->response_sz) {
@@ -964,6 +964,72 @@ static void smb2_update_lock_sequence(struct ksmbd_work *work,
 	spin_unlock(&fp->f_lock);
 }
 
+/* Bound the sizing pass since dispatch also walks the compound. */
+#define KSMBD_COMPOUND_SCAN_LIMIT	4
+
+/*
+ * Return the reply bound without the RFC1002 prefix, or 0 to fall back.
+ * On success, *req_size is the minimum request size. The reply bound
+ * must satisfy the space check in is_chained_smb2_message().
+ */
+static size_t smb2_chained_rsp_bound(const struct smb_version_values *vals,
+				     const struct smb2_hdr *hdr,
+				     unsigned int len, unsigned int *req_size)
+{
+	size_t min_payload = smb2_min_rsp_size(vals, hdr->Command) - sizeof(__be32);
+
+	switch (hdr->Command) {
+	case SMB2_CREATE:
+		*req_size = sizeof(struct smb2_create_req);
+		break;
+	case SMB2_SET_INFO:
+		*req_size = sizeof(struct smb2_set_info_req);
+		break;
+	case SMB2_CLOSE:
+		*req_size = sizeof(struct smb2_close_req);
+		break;
+	default:
+		return 0;
+	}
+
+	return len < *req_size ? 0 : min_payload;
+}
+
+static size_t smb2_compound_rsp_size(struct ksmbd_work *work, size_t large_sz)
+{
+	const struct smb2_hdr *hdr = smb_get_msg(work->request_buf);
+	unsigned int len = get_rfc1002_len(work->request_buf);
+	unsigned int i, next, req_size;
+	size_t sz = sizeof(__be32);
+
+	for (i = 0; i < KSMBD_COMPOUND_SCAN_LIMIT; i++) {
+		size_t rsp_size;
+
+		if (len < sizeof(*hdr) || hdr->ProtocolId != SMB2_PROTO_NUMBER ||
+		    hdr->StructureSize != SMB2_HEADER_STRUCTURE_SIZE)
+			return large_sz;
+
+		rsp_size = smb2_chained_rsp_bound(work->conn->vals, hdr, len,
+						  &req_size);
+		if (!rsp_size)
+			return large_sz;
+
+		sz += ALIGN(rsp_size, 8);
+		if (sz >= large_sz)
+			return large_sz;
+
+		next = le32_to_cpu(hdr->NextCommand);
+		if (!next)
+			return sz;
+		if (next < req_size || next > len || !IS_ALIGNED(next, 8))
+			return large_sz;
+
+		hdr = (const void *)((const char *)hdr + next);
+		len -= next;
+	}
+	return large_sz;
+}
+
 /**
  * smb2_allocate_rsp_buf() - allocate smb2 response buffer
  * @work:	smb work containing smb request buffer
@@ -976,15 +1042,12 @@ int smb2_allocate_rsp_buf(struct ksmbd_work *work)
 	struct smb_version_values *vals = work->conn->vals;
 	size_t small_sz = MAX_CIFS_SMALL_BUFFER_SIZE;
 	size_t large_sz = small_sz + vals->max_trans_size;
-	size_t sz = small_sz, pad_sz = 0;
+	size_t sz = smb2_min_rsp_size(vals, hdr->Command), pad_sz = 0;
 	int cmd = le16_to_cpu(hdr->Command);
 
 	if (cmd == SMB2_IOCTL_HE || cmd == SMB2_QUERY_DIRECTORY_HE)
 		sz = large_sz;
 
-	if (cmd == SMB2_CREATE_HE)
-		sz = max_t(size_t, sz, vals->create_rsp_size);
-
 	if (cmd == SMB2_QUERY_INFO_HE) {
 		struct smb2_query_info_req *req;
 
@@ -1002,9 +1065,8 @@ int smb2_allocate_rsp_buf(struct ksmbd_work *work)
 			sz = large_sz;
 	}
 
-	/* allocate large response buf for chained commands */
 	if (le32_to_cpu(hdr->NextCommand) > 0) {
-		sz = large_sz;
+		sz = smb2_compound_rsp_size(work, large_sz);
 		/*
 		 * is_chained_smb2_message() pads the last response of a
 		 * compound to 8 bytes, which can take it past response_sz.
-- 
2.43.0

