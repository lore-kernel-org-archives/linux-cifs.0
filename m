Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797662107;
	b=Lek8NxVkWd3ZoAY2ed20p4LmP40WfUk7qWrctZckg0t80z+tvCaf44+cl/sL1oluHBmV
	 mI/Uq8IO22smP7S+UIVkRtCHGyuLMFYybr9CbHPtPiYrCd/aISxtrwg5rH/nkOJIPcfsX
	 2rQIPSGB+Xov9OfTMFrMSjugKQioslwGWO5pHt6JcZYTuoX8lA7gpIGlpQS5wTFn3nDEZ
	 EGM9C0Gye4eAKQifTzbtWX+hox9RNYZ/BjB9Nu0K6iR/1SdP6GtiT5DlcdYQeQlmanX+U
	 KybQfFeAAlljN3LpYvfW/VGw4eiE+8lZeFniFVUR93bd98p6EEpRUjZhR/y7IU8/ZaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797662107;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=FM/rg/l36fA8GrfR5q4LEPtu818/HxkCrWPwSDrWWA4=;
	b=sZAaUM6DQgQFA1ibQvuZJqHgsYaLjNOA1Nr0n525YyuopRsTkhQrOE88B5KS3KK1nE3Q
	 EGIizlxHEbY8+vmSLI8WwL5UtT8EqZqPb4Xj6fKKe5+E15Uoc2QyVJjlOVboi0UxpOwCj
	 dN0eQLb03IGTEmSf0YFKPAjZXr1ucznK0oiGuy849xRjct+tqk1BugKRoyCtp77LAebam
	 oI8c7jLjQzpFsLtahkN2yDs4xqgvHVT4mwgHserTZDdH0EuiAU6o7Xagjq80FJ0qrtzfQ
	 /C71WmwHMxK5bfEKOqsU/LActrCLCq89pMcm8Ai+AATGQNzg+rX9wD8mFqW5FAZ0jyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chenxiaosong.com;
	spf=pass smtp.mailfrom=chenxiaosong.com;
	dkim=pass header.d=chenxiaosong.com header.i=@chenxiaosong.com header.a=rsa-sha256 header.s=key1 header.b=abbW9LjR;
	arc=none smtp.remote-ip=95.215.58.227
Received: from mta1.migadu.com (out-227.mta1.migadu.com [95.215.58.227])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C160F606A32D
	for <linux-cifs@vger.kernel.org>; Sat, 19 Dec 2026 06:35:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C160F606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chenxiaosong.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chenxiaosong.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=chenxiaosong.com header.i=@chenxiaosong.com header.a=rsa-sha256 header.s=key1 header.b=abbW9LjR
X-Envelope-To: linux-cifs@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=37Vszi+058QrTCNRg+7zzFHatYZUh21Q1liSDXnVYnE=;
 c=simple/simple; d=chenxiaosong.com;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797662104; v=1; x=1798266904;
 b=abbW9LjR3fmeSQTKokOXSXjjV7lHdmeGXEjpBoI3VinadddXYJDlXQjZfK23rQltePf/vMPu
 QlfPRbOeI5qNKiQt4AJnjj690e9AuMvT7YDxwF4z1Qzavf+hOU3Q8umgeHIUETirLO4Fjx7mC1V
 +T2NZIVYKvpWh7UCAX6YEaJJUZmU4XwC9fOK0aLXtuQkDm221H06vvUcoaSKLRal+XGaVTOk/QM
 k9CvCq+BjB3qP3dkIDmoTBAhC3TRJT4Ub7qongIfNPhZh0VJsXgXoo0AbYy1daBs5TfZIBmCqte
 eXJHFreWNOv9LJA7FpQd6lIf7OE8ZKLX3lGkPs2mO38yQ==
X-Envelope-To: linux-cifs@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id afc767d41a4f0544;
	Sat, 19 Dec 2026 06:35:02 +0000
X-Mizu-Trace-ID: afc767d41a4f0544
X-Migadu-Flow: FLOW_OUT
From: ChenXiaoSong <chenxiaosong@chenxiaosong.com>
To: linkinjeon@kernel.org,
	tom@talpey.com,
	senozhatsky@chromium.org,
	chenxiaosong@chenxiaosong.com
Cc: linux-cifs@vger.kernel.org,
	ChenXiaoSong <chenxiaosong@kylinos.cn>
Subject: [RFC PATCH v2 08/17] smb/server: bound variable IOCTL replies by MaxOutputResponse
Date: Sat, 19 Dec 2026 06:33:59 +0000
Message-ID: <20261219063408.660226-9-chenxiaosong@chenxiaosong.com>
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

  Request                          Before (B)  After (B)  Reduction
  IOCTL (16 B)                     4,194,752   448        99.99%
  CREATE + IOCTL (16 B) + CLOSE    4,194,756   1,468      99.97%
  IOCTL (16 KiB)                   4,194,752   16,500     99.61%
  CREATE + IOCTL (16 KiB) + CLOSE  4,194,756   17,516     99.58%

Key Test Steps:

  # Client (standalone FSCTL_QUERY_ALLOCATED_RANGES)
  # xfs_io 6.5.0 issues SEEK_DATA and SEEK_HOLE for each seek -d.
  # MaxOutputResponse is 16 B per seek IOCTL and 16 KiB for FIEMAP.
  opts=vers=3.1.1,username=root,nohandlecache,closetimeo=0
  d=$(mktemp -d /dev/shm/ioctl.XXXXXX)
  awk 'BEGIN {for (i=0;i<37500;i++) print "seek -d 0"}' > "$d/seek"
  awk 'BEGIN {for (i=0;i<135000;i++) print "fiemap -n 8 0 3m"}' \
      > "$d/fiemap"
  f=/mnt/ioctl-bench
  for mode in nounix posix; do
      mount -t cifs "//$server_ip/test" /mnt -o "$opts,$mode"
      if [[ ! -e $f ]]; then
          head -c 3M /dev/zero | tr '\0' A | dd of="$f" conv=excl,fsync
          fallocate -p -o 0 -l 1M "$f"
          fallocate -p -o 2M -l 1M "$f"
      fi
      for op in seek fiemap; do
          time xfs_io -r "$f" < "$d/$op" > "$d/out"
      done
      umount /mnt
  done
  rm "$d"/{seek,fiemap,out}
  rmdir "$d"

Test Results (two 4-vCPU VMs):

  Mount   Operation  Before (s)  After (s)  Reduction
  nounix  seek       26.834      18.105     32.53%
  posix   seek       27.708      18.852     31.96%
  nounix  fiemap     38.114      18.167     52.34%
  posix   fiemap     40.014      17.648     55.89%

Signed-off-by: ChenXiaoSong <chenxiaosong@kylinos.cn>
---
 fs/smb/server/smb2pdu.c | 50 +++++++++++++++++++++++++++--------------
 1 file changed, 33 insertions(+), 17 deletions(-)

diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
index 9b71b882ed2e..61d15fb07186 100644
--- a/fs/smb/server/smb2pdu.c
+++ b/fs/smb/server/smb2pdu.c
@@ -1004,6 +1004,37 @@ static void smb2_update_lock_sequence(struct ksmbd_work *work,
 /* Bound the sizing pass since dispatch also walks the compound. */
 #define KSMBD_COMPOUND_SCAN_LIMIT	4
 
+static size_t smb2_ioctl_rsp_bound(const struct smb_version_values *vals,
+				   const struct smb2_ioctl_req *req)
+{
+	size_t hdr_len = offsetof(struct smb2_ioctl_rsp, Buffer);
+
+	switch (le32_to_cpu(req->CtlCode)) {
+	case FSCTL_GET_COMPRESSION:
+	case FSCTL_SET_COMPRESSION:
+	case FSCTL_CREATE_OR_GET_OBJECT_ID:
+	case FSCTL_VALIDATE_NEGOTIATE_INFO:
+	case FSCTL_SRV_REQUEST_RESUME_KEY:
+	case FSCTL_SRV_COPYCHUNK:
+	case FSCTL_SRV_COPYCHUNK_WRITE:
+	case FSCTL_SET_SPARSE:
+	case FSCTL_SET_ZERO_DATA:
+	case FSCTL_FILE_LEVEL_TRIM:
+	case FSCTL_DUPLICATE_EXTENTS_TO_FILE:
+		/* The largest fixed result is the object ID buffer. */
+		return hdr_len + sizeof(struct file_object_buf_type1_ioctl_rsp);
+	case FSCTL_SRV_ENUM_SNAPS:
+	case FSCTL_PIPE_TRANSCEIVE:
+	case FSCTL_QUERY_NETWORK_INTERFACE_INFO:
+	case FSCTL_QUERY_ALLOCATED_RANGES:
+	case FSCTL_GET_REPARSE_POINT:
+		return hdr_len + min(le32_to_cpu(req->MaxOutputResponse),
+				     vals->max_trans_size);
+	default:
+		return 0;
+	}
+}
+
 /* Return the reply bound without the RFC1002 prefix, or 0 if unknown. */
 static size_t smb2_query_info_rsp_bound(const struct smb_version_values *vals,
 					const struct smb2_query_info_req *req,
@@ -1082,23 +1113,8 @@ static size_t smb2_rsp_bound(const struct smb_version_values *vals,
 		*req_size = sizeof(*req);
 		if (len < *req_size)
 			return 0;
-		/* These FSCTLs return at most a 64-byte object ID buffer. */
-		switch (le32_to_cpu(req->CtlCode)) {
-		case FSCTL_GET_COMPRESSION:
-		case FSCTL_SET_COMPRESSION:
-		case FSCTL_CREATE_OR_GET_OBJECT_ID:
-		case FSCTL_VALIDATE_NEGOTIATE_INFO:
-		case FSCTL_SRV_REQUEST_RESUME_KEY:
-		case FSCTL_SRV_COPYCHUNK:
-		case FSCTL_SRV_COPYCHUNK_WRITE:
-		case FSCTL_SET_SPARSE:
-		case FSCTL_SET_ZERO_DATA:
-		case FSCTL_FILE_LEVEL_TRIM:
-		case FSCTL_DUPLICATE_EXTENTS_TO_FILE:
-			return min_payload;
-		default:
-			return 0;
-		}
+		bound = smb2_ioctl_rsp_bound(vals, req);
+		return bound ? max(min_payload, bound) : 0;
 	}
 	case SMB2_QUERY_DIRECTORY: {
 		const struct smb2_query_directory_req *req = (const void *)hdr;
-- 
2.54.0

