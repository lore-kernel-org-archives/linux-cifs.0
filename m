Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797662114;
	b=QP8Hq34p7oGCJm4BsoeuKGWjIPFuYqVFrcOx2PA3nIIi40jiHXhn/WKnM54hWKUUEBsU
	 YwGEWtDH+9fC2ucc/mq2gpM+LnPvUaC81Hzvz0TQ5IDdVMs87TrhcIB0PHjU/GOjXdEG5
	 lk/B9QcYazhnPl7vP6MgOl+DAGpDb6BUIy3amut9k1Q0EL2lT+UErC80nKc/iSOfykC5c
	 mXuRKbqodfKc4Ikmvoc2Rs4ZByYox9NDBftKGz3Kpbrb3Zp3Jl9fmFJopl9xlNgW3C0ky
	 c3cgezykP2WlZwjQ4IjICugUzqHlFIC50RaKG9/vZrGEPnYB1mMf7JNMnKtdjkTxRnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797662114;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=s8DxSemVL1v5ZKAQH4yzcPsNcLLnS6pm8lQV1pSUqKA=;
	b=j4OdI9evOkbRrBPzMvhfUClMvBUENlPD0qtOkt1mH40IjxfcVZ43Cl03GOT6YUTjohzI
	 Vu44Nq8KqFGD9pGh2FILlcb0FWXwLNu+Wfojrl/ZQi7WH0KFc/LCMFLcAVQ0x7vi0fL4e
	 gvkCP25DSf5kyxE0xC+Q0eUjRQB4AP4fQbe1XX7vUwLHsYdTzzNvee82pWlpZ9C0ioZ2Z
	 6JWAaFxpAYn8zRIwfDa/YQOwgbx8T2jCQhjJaxgAx9SeFYgOvPnzN1apN5PClgmkkNC+J
	 WPqb+o020pA493OkBgbvhrODhPSxFWAt7+M82yyijVB3tkNiGN5Fby+BQOU+oY8o6ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chenxiaosong.com;
	spf=pass smtp.mailfrom=chenxiaosong.com;
	dkim=pass header.d=chenxiaosong.com header.i=@chenxiaosong.com header.a=rsa-sha256 header.s=key1 header.b=KTFZi6uZ;
	arc=none smtp.remote-ip=95.215.58.232
Received: from mta1.migadu.com (out-232.mta1.migadu.com [95.215.58.232])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38246606A32D
	for <linux-cifs@vger.kernel.org>; Sat, 19 Dec 2026 06:35:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38246606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chenxiaosong.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chenxiaosong.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=chenxiaosong.com header.i=@chenxiaosong.com header.a=rsa-sha256 header.s=key1 header.b=KTFZi6uZ
X-Envelope-To: linux-cifs@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=Pr64XwhgBkT8chz/UJe5U3pVXJdgVI7q0x3nhHwcYmw=;
 c=simple/simple; d=chenxiaosong.com;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797662112; v=1; x=1798266912;
 b=KTFZi6uZKHa11FEXNlz2wT0/yGwUiKJ5wpWtL+GhFT8KoNDUp6VoV/hAfYgyb1/WzKQpNmA7
 HNhpriYjSs9UZlwenPr3DFYxJYbRWi3GZqkTfZ8Y7cQJQtofnzlWgwOvrgyHGJ7FhIVTY2hzMMf
 lqy7L0F+rvOoXvhO/nQ54xI3vYG4+ZrDngv6k8rfxKV4SQtcbG06NOpJ7elvLj37wzmsPVlgWRy
 8H6bx8CRG7pXqfMAjPfsnfMvfbDgVgIgpRLVDPP/AJ4v75QIhjtth+HANXqOrM+ENua+XfjDmYl
 zVqkE+taY9jVRPBAbe/kld2lpxBch4IPfaBcPn46pSSTQ==
X-Envelope-To: linux-cifs@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 283f16f7cd9ca93f;
	Sat, 19 Dec 2026 06:35:10 +0000
X-Mizu-Trace-ID: 283f16f7cd9ca93f
X-Migadu-Flow: FLOW_OUT
From: ChenXiaoSong <chenxiaosong@chenxiaosong.com>
To: linkinjeon@kernel.org,
	tom@talpey.com,
	senozhatsky@chromium.org,
	chenxiaosong@chenxiaosong.com
Cc: linux-cifs@vger.kernel.org,
	ChenXiaoSong <chenxiaosong@kylinos.cn>
Subject: [RFC PATCH v2 10/17] smb/server: bound compound replies for fixed-size QUERY_INFO classes
Date: Sat, 19 Dec 2026 06:34:01 +0000
Message-ID: <20261219063408.660226-11-chenxiaosong@chenxiaosong.com>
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

Memory Savings:

  Request                      Before (B)  After (B)  Reduction
  CREATE + QUERY_INFO + CLOSE  4,194,756   1,468      99.97%

Key Test Steps:

  # Server (/tmp/s_test exported as "test" by ksmbd)
  touch /tmp/s_test/qi-bench

  # Client
  opts=vers=3.1.1,username=root,actimeo=3600
  opts+=,nohandlecache,closetimeo=0
  for mode in nounix posix; do
      mount -t cifs "//$server_ip/test" /mnt -o "$opts,$mode"
      exec 9</mnt/qi-bench
      # 120,000 queries per class (info_type, file_info_class)
      # fullsize (2, 7) FS_FULL_SIZE_INFORMATION
      # basic    (1, 4) FILE_BASIC_INFORMATION
      C program: req.info.input_buffer_length = 64; /* per call */
                 ioctl(9, CIFS_QUERY_INFO, &req);
      exec 9<&-
      umount /mnt
  done

Test Results (two 4-vCPU VMs):

  Mount   Query     Before (s)  After (s)  Reduction
  nounix  fullsize  34.033      14.224     58.20%
  posix   fullsize  35.964      15.811     56.04%
  nounix  basic     36.398      14.124     61.20%
  posix   basic     34.341      15.989     53.44%

Signed-off-by: ChenXiaoSong <chenxiaosong@kylinos.cn>
---
 fs/smb/server/smb2pdu.c | 33 +++++++++++++++++++++++++++++----
 1 file changed, 29 insertions(+), 4 deletions(-)

diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
index b383d62185fc..cc3344460c69 100644
--- a/fs/smb/server/smb2pdu.c
+++ b/fs/smb/server/smb2pdu.c
@@ -1043,19 +1043,44 @@ static size_t smb2_query_info_rsp_bound(const struct smb_version_values *vals,
 	size_t hdr_len = offsetof(struct smb2_query_info_rsp, Buffer);
 	/* Both pathnames come from the PATH_MAX-byte d_path() buffer. */
 	size_t path_len = PATH_MAX * sizeof(__le16);
-	size_t default_bound = compound ? 0 : MAX_CIFS_SMALL_BUFFER_SIZE - sizeof(__be32);
+	size_t min_payload = MAX_CIFS_SMALL_BUFFER_SIZE - sizeof(__be32);
+
+	if (req->InfoType == SMB2_O_INFO_FILESYSTEM) {
+		switch (req->FileInfoClass) {
+		case FS_DEVICE_INFORMATION:
+		case FS_SIZE_INFORMATION:
+		case FS_FULL_SIZE_INFORMATION:
+		case FS_OBJECT_ID_INFORMATION:
+		case FS_SECTOR_SIZE_INFORMATION:
+		case FS_CONTROL_INFORMATION:
+		case FS_POSIX_INFORMATION:
+			return min_payload;
+		}
+	}
 
 	if (req->InfoType != SMB2_O_INFO_FILE)
-		return default_bound;
+		return compound ? 0 : min_payload;
 
 	switch (req->FileInfoClass) {
+	case FILE_ACCESS_INFORMATION:
+	case FILE_BASIC_INFORMATION:
+	case FILE_STANDARD_INFORMATION:
+	case FILE_ALIGNMENT_INFORMATION:
+	case FILE_INTERNAL_INFORMATION:
+	case FILE_NETWORK_OPEN_INFORMATION:
+	case FILE_EA_INFORMATION:
+	case FILE_POSITION_INFORMATION:
+	case FILE_MODE_INFORMATION:
+	case FILE_COMPRESSION_INFORMATION:
+	case FILE_ATTRIBUTE_TAG_INFORMATION:
+		return min_payload;
 	case FILE_ALL_INFORMATION:
 		/* The entire pathname is converted before checking the limit. */
 		return hdr_len + offsetof(struct smb2_file_all_info, FileName) + path_len;
 	case SMB_FIND_FILE_POSIX_INFO:
 		/* Standalone replies can send a long pathname in a separate iov. */
 		if (!compound)
-			return default_bound;
+			return min_payload;
 		/* POSIX info checks the output limit before copying the name. */
 		return hdr_len + min_t(size_t, SMB311_POSIX_QINFO_FIXED_SIZE + path_len,
 				       le32_to_cpu(req->OutputBufferLength));
@@ -1066,7 +1091,7 @@ static size_t smb2_query_info_rsp_bound(const struct smb_version_values *vals,
 	case FILE_NORMALIZED_NAME_INFORMATION:
 		return 0;
 	default:
-		return default_bound;
+		return compound ? 0 : min_payload;
 	}
 }
 
-- 
2.54.0

