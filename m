Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797662088;
	b=ibPGOGmVUR5tWzy04mhvg5xTOdPaI7u/pdbxo7YNRL5QWeU6W5RdbLpFsn7wnsO9NIT8
	 rbyOP3ILoSR60S761/LuZDBJbXuIZ+Ar6oTQMwBtrTzPgQZv6fVoP/pX8GwCmm203eQK6
	 CnWj6XndygYmQEtaPy2ZL2lTBbHuvrdZ6rdSYFPejEmlbqdXy6KYHPDOASwIR/pDYKQW+
	 cKCoF0vdqJNiZ1kb3r1k7gKvxb8AlV3S9ndWW8Qr7Hnob1fEpTH97EvRN/+L9thGdvpvc
	 ku3oW3NLLDazX7e6Hy+ma4Fo6Zxar9nQedk7OTN5E+BhKfx63x3hLsMjBFZTlVYYrbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797662088;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=AkR6zyVq+5A6I3BJ5dsYozn/H0HoIhiMk/hedBplJFI=;
	b=LZixifI+qauu/FX1QOfnQKNg0T8UzWpWQwCXcRvtiG9Zr1Onlzk3lHqgvcrg0jHLkB2t
	 r4aeJX01t5+Ym3BXKXaHaloZnUYRtAauUAFCoZ1U7ob97JvwejOMVXqDCX6vAlJyhITS5
	 xwaEJGagWwO8ByrQixJubmJfUVuPGuPXg6Kap5hHiKlUtiO9mQEnBRIetZNiEQ1xMyhj6
	 IMFWaMJtjJq6i1kY+PhHKZU87mR6kYjcYAfw0HM8Dk7ymrzxVPsxJONP+Ucii6R5dxEBn
	 fQ2O1S0Y1UXcb/HYGddvvNehb22la69rbkPsNeiMVjGzCWBEbCSayq9o0ELXGVOtOKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chenxiaosong.com;
	spf=pass smtp.mailfrom=chenxiaosong.com;
	dkim=pass header.d=chenxiaosong.com header.i=@chenxiaosong.com header.a=rsa-sha256 header.s=key1 header.b=rN65mbyf;
	arc=none smtp.remote-ip=95.215.58.220
Received: from mta1.migadu.com (out-220.mta1.migadu.com [95.215.58.220])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35B57606A32D
	for <linux-cifs@vger.kernel.org>; Sat, 19 Dec 2026 06:34:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35B57606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chenxiaosong.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chenxiaosong.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=chenxiaosong.com header.i=@chenxiaosong.com header.a=rsa-sha256 header.s=key1 header.b=rN65mbyf
X-Envelope-To: linux-cifs@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=kLWpQV4y2yhrBuJe42BwqgHmFERuduqZ6xid4AHQXr8=;
 c=simple/simple; d=chenxiaosong.com;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797662086; v=1; x=1798266886;
 b=rN65mbyfShH9QLwtt4qxrzVcobP5OoYy99dYzYvPEmsss7EnIOddObPQ7pvxSQH4rVTbszpr
 I7y4z1fGSbknByU6xZoaD6QPVf1byGHtSpPqmC3wOwcTEaq6A9kVhJblpB6K547gyI1MUPIHG8C
 SXIyzFLECDHKzrEn+KLmsdWA60qToP7/SJGlaCkY764WIast7YOCoSKU5U1pN/07sQptpwYzkvm
 RmmsoFyOKv/j/BMD+gGIjd+yH+gEyezDxO8kWs7Y1V978QQy8NNfAvjLEWbZtPe06ynu7nYGhDM
 fWqlLqocCF3v9NqFnUyyUb9wCcv/Iy2iXObepr6bkb3Dg==
X-Envelope-To: linux-cifs@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id c5921850bcad45ec;
	Sat, 19 Dec 2026 06:34:46 +0000
X-Mizu-Trace-ID: c5921850bcad45ec
X-Migadu-Flow: FLOW_OUT
From: ChenXiaoSong <chenxiaosong@chenxiaosong.com>
To: linkinjeon@kernel.org,
	tom@talpey.com,
	senozhatsky@chromium.org,
	chenxiaosong@chenxiaosong.com
Cc: linux-cifs@vger.kernel.org,
	ChenXiaoSong <chenxiaosong@kylinos.cn>
Subject: [RFC PATCH v2 04/17] smb/server: use smb2_rsp_bound() for standalone QUERY_INFO requests
Date: Sat, 19 Dec 2026 06:33:55 +0000
Message-ID: <20261219063408.660226-5-chenxiaosong@chenxiaosong.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261219063408.660226-1-chenxiaosong@chenxiaosong.com>
References: <20261219063408.660226-1-chenxiaosong@chenxiaosong.com>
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

From: ChenXiaoSong <chenxiaosong@kylinos.cn>

smb2_allocate_rsp_buf() sets the reply buffer size for standalone
QUERY_INFO requests. For compound requests, smb2_rsp_bound() sets
the size limit for each reply.

When adding a size limit for a file info class, it is easy to update
one path and miss the other.

No functional change.

Suggested-by: Namjae Jeon <linkinjeon@kernel.org>
Signed-off-by: ChenXiaoSong <chenxiaosong@kylinos.cn>
---
 fs/smb/server/smb2pdu.c | 86 +++++++++++++++++------------------------
 1 file changed, 36 insertions(+), 50 deletions(-)

diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
index 223a53212189..5800586b651b 100644
--- a/fs/smb/server/smb2pdu.c
+++ b/fs/smb/server/smb2pdu.c
@@ -1005,27 +1005,35 @@ static void smb2_update_lock_sequence(struct ksmbd_work *work,
 #define KSMBD_COMPOUND_SCAN_LIMIT	4
 
 /* Return the reply bound without the RFC1002 prefix, or 0 if unknown. */
-static size_t smb2_query_info_rsp_bound(u8 info_type, u8 file_info_class)
+static size_t smb2_query_info_rsp_bound(const struct smb2_query_info_req *req,
+					bool compound)
 {
-	size_t fixed_size;
+	size_t hdr_len = offsetof(struct smb2_query_info_rsp, Buffer);
+	/* Both pathnames come from the PATH_MAX-byte d_path() buffer. */
+	size_t path_len = PATH_MAX * sizeof(__le16);
+	size_t default_bound = compound ? 0 : MAX_CIFS_SMALL_BUFFER_SIZE - sizeof(__be32);
 
-	if (info_type != SMB2_O_INFO_FILE)
-		return 0;
+	if (req->InfoType != SMB2_O_INFO_FILE)
+		return default_bound;
 
-	switch (file_info_class) {
+	switch (req->FileInfoClass) {
 	case FILE_ALL_INFORMATION:
-		fixed_size = offsetof(struct smb2_file_all_info, FileName);
-		break;
+		/* The entire pathname is converted before checking the limit. */
+		return hdr_len + offsetof(struct smb2_file_all_info, FileName) + path_len;
 	case SMB_FIND_FILE_POSIX_INFO:
-		fixed_size = SMB311_POSIX_QINFO_FIXED_SIZE;
-		break;
-	default:
+		/* Standalone replies can send a long pathname in a separate iov. */
+		if (!compound)
+			return default_bound;
+		/* POSIX info checks the output limit before copying the name. */
+		return hdr_len + min_t(size_t, SMB311_POSIX_QINFO_FIXED_SIZE + path_len,
+				       le32_to_cpu(req->OutputBufferLength));
+	case FILE_STREAM_INFORMATION:
+	case FILE_FULL_EA_INFORMATION:
+	case FILE_NORMALIZED_NAME_INFORMATION:
 		return 0;
+	default:
+		return default_bound;
 	}
-
-	/* Both pathnames come from the PATH_MAX-byte d_path() buffer. */
-	return offsetof(struct smb2_query_info_rsp, Buffer) +
-	       fixed_size + PATH_MAX * sizeof(__le16);
 }
 
 /*
@@ -1035,7 +1043,8 @@ static size_t smb2_query_info_rsp_bound(u8 info_type, u8 file_info_class)
  */
 static size_t smb2_rsp_bound(const struct smb_version_values *vals,
 			     const struct smb2_hdr *hdr,
-			     unsigned int len, unsigned int *req_size)
+			     unsigned int len, bool compound,
+			     unsigned int *req_size)
 {
 	size_t min_payload = smb2_min_rsp_size(vals, hdr->Command) - sizeof(__be32);
 	size_t bound;
@@ -1088,19 +1097,10 @@ static size_t smb2_rsp_bound(const struct smb_version_values *vals,
 		const struct smb2_query_info_req *req = (const void *)hdr;
 
 		*req_size = sizeof(*req);
-		if (len < *req_size)
-			return 0;
-		bound = smb2_query_info_rsp_bound(req->InfoType, req->FileInfoClass);
-		if (!bound)
+		if (compound && len < *req_size)
 			return 0;
-		if (req->FileInfoClass == SMB_FIND_FILE_POSIX_INFO) {
-			size_t hdr_len = offsetof(struct smb2_query_info_rsp, Buffer);
-
-			/* POSIX info checks the output limit before copying the name. */
-			bound = hdr_len + min_t(size_t, bound - hdr_len,
-						le32_to_cpu(req->OutputBufferLength));
-		}
-		return max(min_payload, bound);
+		bound = smb2_query_info_rsp_bound(req, compound);
+		return bound ? max(min_payload, bound) : 0;
 	}
 	default:
 		return 0;
@@ -1123,7 +1123,7 @@ static size_t smb2_compound_rsp_size(struct ksmbd_work *work, size_t large_sz)
 		    hdr->StructureSize != SMB2_HEADER_STRUCTURE_SIZE)
 			return large_sz;
 
-		rsp_size = smb2_rsp_bound(work->conn->vals, hdr, len, &req_size);
+		rsp_size = smb2_rsp_bound(work->conn->vals, hdr, len, true, &req_size);
 		if (!rsp_size)
 			return large_sz;
 
@@ -1156,26 +1156,12 @@ int smb2_allocate_rsp_buf(struct ksmbd_work *work)
 	size_t small_sz = MAX_CIFS_SMALL_BUFFER_SIZE;
 	size_t large_sz = small_sz + vals->max_trans_size;
 	size_t sz = smb2_min_rsp_size(vals, hdr->Command), pad_sz = 0;
+	unsigned int len = get_rfc1002_len(work->request_buf);
 	int cmd = le16_to_cpu(hdr->Command);
 
-	if (cmd == SMB2_QUERY_INFO_HE) {
-		struct smb2_query_info_req *req;
-
-		if (get_rfc1002_len(work->request_buf) <
-		    offsetof(struct smb2_query_info_req, OutputBufferLength))
-			return -EINVAL;
-
-		req = smb_get_msg(work->request_buf);
-		if (req->InfoType == SMB2_O_INFO_FILE &&
-		    req->FileInfoClass == FILE_ALL_INFORMATION)
-			sz = min(large_sz, sizeof(__be32) +
-				 smb2_query_info_rsp_bound(req->InfoType, req->FileInfoClass));
-		else if (req->InfoType == SMB2_O_INFO_FILE &&
-			 (req->FileInfoClass == FILE_FULL_EA_INFORMATION ||
-			  req->FileInfoClass == FILE_NORMALIZED_NAME_INFORMATION ||
-			  req->FileInfoClass == FILE_STREAM_INFORMATION))
-			sz = large_sz;
-	}
+	if (cmd == SMB2_QUERY_INFO_HE &&
+	    len < offsetof(struct smb2_query_info_req, OutputBufferLength))
+		return -EINVAL;
 
 	if (le32_to_cpu(hdr->NextCommand) > 0) {
 		sz = smb2_compound_rsp_size(work, large_sz);
@@ -1185,12 +1171,12 @@ int smb2_allocate_rsp_buf(struct ksmbd_work *work)
 		 * Leave room for the padding. kvzalloc() zeroes it.
 		 */
 		pad_sz = ALIGN(sz - sizeof(__be32), 8) - (sz - sizeof(__be32));
-	} else if (cmd == SMB2_QUERY_DIRECTORY_HE || cmd == SMB2_IOCTL_HE) {
-		unsigned int len = get_rfc1002_len(work->request_buf);
+	} else if (cmd == SMB2_QUERY_DIRECTORY_HE || cmd == SMB2_IOCTL_HE ||
+		   cmd == SMB2_QUERY_INFO_HE) {
 		unsigned int req_size;
-		size_t bound = smb2_rsp_bound(vals, hdr, len, &req_size);
+		size_t bound = smb2_rsp_bound(vals, hdr, len, false, &req_size);
 
-		sz = bound ? sizeof(__be32) + bound : large_sz;
+		sz = bound ? min(large_sz, sizeof(__be32) + bound) : large_sz;
 	}
 
 	work->response_buf = kvzalloc(sz + pad_sz, KSMBD_DEFAULT_GFP);
-- 
2.54.0

