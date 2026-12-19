Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.114
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797662164;
	b=wE9PozXTy+atOP7DZy2xQp+mETHm1ByzvdmBBHw24Qr/bhci749t5rQJ9jYt/oRJeP6r
	 NgNl8hGFaf8FnLI5n/5SYRz/6Rg4IV5xGSiYy0M47KATzvWRNd6kHhe7j0466mo0gsSk6
	 NqxPjL/qQcoMkZl84n4mrE33EKmvciBt4jI+f0hfyEwB8FHMSC/P3tu/7MX1kodbNU2++
	 9PKfGxfV+GicVfWGxma7bdarJrp5SlUfgltm45+RIE1z543gO9VG9ohI1n7ygiRZ8vbxi
	 84hJR4hLCyBbMMtzT4VxkG6FxAS52DVFvGTLUZozBcLIdZJzf5pu5TzxJru7/eztsDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797662164;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=B6Fiyizt+hLMxOsUbkEYx3N4VqnvJkPhrhMYWPxfi9Y=;
	b=PkUlsp8s0cIN7W84oqDy2GW3aJlI6EhvLelXxBF7hezFLNBtymRNEcQkNbGL+PtRfOGB
	 HXRU82PLwSEqA0eM3YC4DbfEFpie4fR/BybdbZ+8t9uf1Lrn792IRLo6+RtK/uh4d/baB
	 pg7P4xgmZuVkwtwF7XrK2jhpNyCxkrpRuoOb7uQrPJSCtZ9o8P3m6t//QKIGbe1VKf/0/
	 6MA3UZbG7GPz3YJkOTw4ib2fAjcRkZeIcx3rWEg2NIbYFYTBVLDZPQng2vLwAdfujaG21
	 gzcS18elsYUNFfURgHD7bm1a/S/IEth36NftErPG2rs0T6iKr2HPJhT+4N1SS8hgH6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chenxiaosong.com;
	spf=pass smtp.mailfrom=chenxiaosong.com;
	dkim=pass header.d=chenxiaosong.com header.i=@chenxiaosong.com header.a=rsa-sha256 header.s=key1 header.b=mSKAuvHU;
	arc=none smtp.remote-ip=91.218.175.114
Received: from mta0.migadu.com (out-114.mta0.migadu.com [91.218.175.114])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35FA9606A32D
	for <linux-cifs@vger.kernel.org>; Sat, 19 Dec 2026 06:36:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35FA9606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chenxiaosong.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chenxiaosong.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=chenxiaosong.com header.i=@chenxiaosong.com header.a=rsa-sha256 header.s=key1 header.b=mSKAuvHU
X-Envelope-To: linux-cifs@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=l3s6KU/mBV/cUOc5SSuYQbjE9QO1WmwBMpbfDaGz4nM=;
 c=simple/simple; d=chenxiaosong.com;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797662162; v=1; x=1798266962;
 b=mSKAuvHUCjMiSmQakRXMlDOfvtflfIkAsCln8/h/iPkOSqjSWa5g4/mDG/BKBrpeowmlRY7g
 dZcLFd2BlN8CPlFxItZqeUHeuv5GvVJOMeSfs+uyuOOYyJiw0Ag24GixOZueN4m+/eiuV34eTLL
 /Z1ml6kwiHSqawpokDLNa7PoNWNvo9B1oB0F2hLo8CIB77dJcP7iOOoVh9fUedwNWx+A3Uq92hD
 1FmqYVrizvaqWSJY5lB/xXOXnqjx8gZB8dCtg6GMP0++n58ny8YQEdni+OLD92gPYGVo+WqPVqk
 7aYk0/1bES0C8MPMdLddeN1kLgxnxsK5mbjILnOTOypkg==
X-Envelope-To: linux-cifs@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 5adfe23c6b83525d;
	Sat, 19 Dec 2026 06:36:02 +0000
X-Mizu-Trace-ID: 5adfe23c6b83525d
X-Migadu-Flow: FLOW_OUT
From: ChenXiaoSong <chenxiaosong@chenxiaosong.com>
To: linkinjeon@kernel.org,
	tom@talpey.com,
	senozhatsky@chromium.org,
	chenxiaosong@chenxiaosong.com
Cc: linux-cifs@vger.kernel.org,
	Youling Tang <tangyouling@kylinos.cn>,
	ChenXiaoSong <chenxiaosong@kylinos.cn>
Subject: [RFC PATCH v2 17/17] smb/server: shrink compound replies for unsupported QUERY_INFO classes
Date: Sat, 19 Dec 2026 06:34:08 +0000
Message-ID: <20261219063408.660226-18-chenxiaosong@chenxiaosong.com>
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

From: Youling Tang <tangyouling@kylinos.cn>

Memory Savings:

  Request                      Before (B)  After (B)  Reduction
  CREATE + QUERY_INFO + CLOSE  4,194,756   1,468      99.97%

Key Test Steps:

  # Server (/tmp/s_test exported as "test" by ksmbd)
  f=/tmp/s_test/sba
  head -c 4096 /dev/zero | tr '\0' A | dd of="$f" conv=excl,fsync

  # Client (CPU 1)
  opts=vers=3.1.1,username=root,actimeo=3600
  opts+=,nohandlecache,closetimeo=0,nosharesock
  for mode in nounix posix; do
      mount -t cifs "//$server_ip/test" /mnt -o "$opts,$mode"
      # 150,000 FILE_ID_INFORMATION queries (expect EIO)
      C program: int fd = open("/mnt/sba", O_RDONLY);
                 req.q.info_type = 1;
                 req.q.file_info_class = 59;
                 req.q.input_buffer_length = 64; /* per call */
                 ioctl(fd, CIFS_QUERY_INFO, &req);
      umount /mnt
  done

Test Results (two 4-vCPU VMs):

  Mount   Before (s)  After (s)  Reduction
  nounix  44.350      12.394     72.05%
  posix   44.207      12.895     70.83%

Signed-off-by: Youling Tang <tangyouling@kylinos.cn>
Signed-off-by: ChenXiaoSong <chenxiaosong@kylinos.cn>
---
 fs/smb/server/smb2pdu.c | 38 ++++++--------------------------------
 1 file changed, 6 insertions(+), 32 deletions(-)

diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
index df1ae45155ee..3a52f00b1d40 100644
--- a/fs/smb/server/smb2pdu.c
+++ b/fs/smb/server/smb2pdu.c
@@ -1043,7 +1043,7 @@ static size_t smb2_ioctl_rsp_bound(const struct smb_version_values *vals,
 	}
 }
 
-/* Return the reply bound without the RFC1002 prefix, or 0 if unknown. */
+/* Return the reply bound without the RFC1002 prefix. */
 static size_t smb2_query_info_rsp_bound(const struct smb_version_values *vals,
 					const struct smb2_query_info_req *req,
 					bool compound)
@@ -1065,38 +1065,11 @@ static size_t smb2_query_info_rsp_bound(const struct smb_version_values *vals,
 		return hdr_len + min_t(size_t, sd_len, le32_to_cpu(req->OutputBufferLength));
 	}
 
-	if (req->InfoType == SMB2_O_INFO_FILESYSTEM) {
-		switch (req->FileInfoClass) {
-		case FS_ATTRIBUTE_INFORMATION:
-		case FS_VOLUME_INFORMATION:
-		case FS_DEVICE_INFORMATION:
-		case FS_SIZE_INFORMATION:
-		case FS_FULL_SIZE_INFORMATION:
-		case FS_OBJECT_ID_INFORMATION:
-		case FS_SECTOR_SIZE_INFORMATION:
-		case FS_CONTROL_INFORMATION:
-		case FS_POSIX_INFORMATION:
-			return min_payload;
-		}
-	}
-
+	/* Filesystem information and unsupported types fit a small reply. */
 	if (req->InfoType != SMB2_O_INFO_FILE)
-		return compound ? 0 : min_payload;
+		return min_payload;
 
 	switch (req->FileInfoClass) {
-	case FILE_ACCESS_INFORMATION:
-	case FILE_BASIC_INFORMATION:
-	case FILE_STANDARD_INFORMATION:
-	case FILE_ALIGNMENT_INFORMATION:
-	case FILE_ALTERNATE_NAME_INFORMATION:
-	case FILE_INTERNAL_INFORMATION:
-	case FILE_NETWORK_OPEN_INFORMATION:
-	case FILE_EA_INFORMATION:
-	case FILE_POSITION_INFORMATION:
-	case FILE_MODE_INFORMATION:
-	case FILE_COMPRESSION_INFORMATION:
-	case FILE_ATTRIBUTE_TAG_INFORMATION:
-		return min_payload;
 	case FILE_ALL_INFORMATION:
 		/* The entire pathname is converted before checking the limit. */
 		return hdr_len + offsetof(struct smb2_file_all_info, FileName) + path_len;
@@ -1116,7 +1089,8 @@ static size_t smb2_query_info_rsp_bound(const struct smb_version_values *vals,
 		return hdr_len + min(le32_to_cpu(req->OutputBufferLength),
 				     vals->max_trans_size);
 	default:
-		return compound ? 0 : min_payload;
+		/* All other classes return fixed or short data, or an error. */
+		return min_payload;
 	}
 }
 
@@ -1206,7 +1180,7 @@ static size_t smb2_rsp_bound(const struct smb_version_values *vals,
 		if (len < *req_size)
 			return compound ? 0 : min_payload;
 		bound = smb2_query_info_rsp_bound(vals, req, compound);
-		return bound ? max(min_payload, bound) : 0;
+		return max(min_payload, bound);
 	}
 	default:
 		return 0;
-- 
2.54.0

