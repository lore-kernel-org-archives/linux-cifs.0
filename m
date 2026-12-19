Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.217
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797662082;
	b=mAjtuftWU7POL59AuZZO4QKkuWgksJNuH+4i9O/LBW3VVm05cwDrAyC+6qMV+KJhUjjy
	 Yx4UyOnGevK64A+FBW5JM8xoW0dVpHHm8xx/x5Zbx2Tx+guD+mfliYnCCyBl73Q/NB7Jc
	 nM7Q7M4CKTcwCuCYb9wWDZuOu7lD0uXmc0pPUcMMUQtpdhb4VMbyG8tF5uXSfDAKry4nb
	 yHAWkijNv1SgJYu8bIgtcnh1uuXSXDsSNYhK2dQJ0E59rsjQe0rlYCwFMYqpMp+X38vDN
	 1yiNgrypXk6PKQG2Cd88/tyx/J6cXF6rqMjCCDB0zE2SA0VScNXPKG1hG3MVzE3eaxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797662082;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=YxH8+t9uBO/SDIoaqQi1RIubZZCr8MNSIK5rZOrPVac=;
	b=isZzwZr2OR8xJmXCe0jVpiWL7SLT6phZvE0M5WWyghNCBrckH8OUqIcH/B2CSIrUeAFQ
	 sgI+ITw4igUPr7of8EEvMHjnsUYMFQgRWEL0CszWylxDL4rhiinAOD8AoGeYrcdKfBNA6
	 iouVpMOeLcp5euixWzJW54sM4uSNjL9RQ2Q4PKf+erexIe2lGZ5woHHjrQ83VGwNslskd
	 jiVUFQCB/5jxp2eatre5GESU76TtKthzIdb8iJeJ13rPH9zp3QhLZqQl3RJEHlmE4gzPz
	 uRdyKtGCsn1Zrh8CtjbQPDkuDECBtoHnPbwO3xzErLCieNFPMIVMOAfR+EzdZLqkMMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chenxiaosong.com;
	spf=pass smtp.mailfrom=chenxiaosong.com;
	dkim=pass header.d=chenxiaosong.com header.i=@chenxiaosong.com header.a=rsa-sha256 header.s=key1 header.b=ld9Z1kQM;
	arc=none smtp.remote-ip=95.215.58.217
Received: from mta1.migadu.com (out-217.mta1.migadu.com [95.215.58.217])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1919606A32D
	for <linux-cifs@vger.kernel.org>; Sat, 19 Dec 2026 06:34:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1919606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chenxiaosong.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chenxiaosong.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=chenxiaosong.com header.i=@chenxiaosong.com header.a=rsa-sha256 header.s=key1 header.b=ld9Z1kQM
X-Envelope-To: linux-cifs@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=4yiCqQrQHu4DsfXmbe5XIyeGlff4BfRsMcwXS4R6Lo0=;
 c=simple/simple; d=chenxiaosong.com;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797662079; v=1; x=1798266879;
 b=ld9Z1kQMGL88bqeU7n4SL9HTNEBu+xtUnvZ1r/hWrBvKgKZv55klpKh78JcCvvuOm7kEIuor
 VCapyTCwGqtrudVpnN8anPx8Wa3ZponYRZX2YANEe5QG6syWbki9GqcEe0L6vxK8pVTsSnB2p5d
 h39JJLYBIUqMywJtO670+lxFvQsKae1cV7Wfut1Gs0eGQ3/5s28kdcAyPf+BUM5vGIfpkO+ji8z
 spI10Eh1NO1S13PO1h7AKrTd6yoNMK+aQXwAOgqpCzSxd79GHyWIIerQpiAngVeabLtX6bkzu0t
 MnKJc4YNhBaICwOUSe0JwnJpo3e4rd+OVebw8afU81LMA==
X-Envelope-To: linux-cifs@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id c21a6e2826a98e5e;
	Sat, 19 Dec 2026 06:34:39 +0000
X-Mizu-Trace-ID: c21a6e2826a98e5e
X-Migadu-Flow: FLOW_OUT
From: ChenXiaoSong <chenxiaosong@chenxiaosong.com>
To: linkinjeon@kernel.org,
	tom@talpey.com,
	senozhatsky@chromium.org,
	chenxiaosong@chenxiaosong.com
Cc: linux-cifs@vger.kernel.org,
	ChenXiaoSong <chenxiaosong@kylinos.cn>
Subject: [RFC PATCH v2 03/17] smb/server: use small reply buffers for fixed-size FSCTLs
Date: Sat, 19 Dec 2026 06:33:54 +0000
Message-ID: <20261219063408.660226-4-chenxiaosong@chenxiaosong.com>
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

  Request                   Before (B)  After (B)  Reduction
  IOCTL                     4,194,752   448        99.99%
  CREATE + IOCTL + CLOSE    4,194,756   1,468      99.97%

Key Test Steps:

  # Client
  opts=vers=3.1.1,username=root,nohandlecache
  for mode in nounix posix; do
      mount -t cifs "//$server_ip/test" /mnt -o "$opts,$mode"
      d=$(mktemp -d /mnt/copy.XXXXXX)
      dd if=/dev/urandom of="$d/src" bs=4096 count=1 conv=fsync
      dd if=/dev/zero of="$d/dst" bs=4096 count=1 conv=fsync
      time xfs_io -c "copy_range -l 4096 $d/src" "$d/dst"
      cmp "$d/src" "$d/dst"
      umount /mnt
  done

Test Results (two 4-vCPU VMs):

  Mount   Before (s)  After (s)  Reduction
  nounix  33.926      14.942     55.96%
  posix   33.514      13.930     58.43%

Signed-off-by: ChenXiaoSong <chenxiaosong@kylinos.cn>
---
 fs/smb/server/smb2pdu.c | 29 +++++++++++++++++++++++++----
 1 file changed, 25 insertions(+), 4 deletions(-)

diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
index cf88e49df67e..223a53212189 100644
--- a/fs/smb/server/smb2pdu.c
+++ b/fs/smb/server/smb2pdu.c
@@ -1050,6 +1050,30 @@ static size_t smb2_rsp_bound(const struct smb_version_values *vals,
 	case SMB2_CLOSE:
 		*req_size = sizeof(struct smb2_close_req);
 		break;
+	case SMB2_IOCTL: {
+		const struct smb2_ioctl_req *req = (const void *)hdr;
+
+		*req_size = sizeof(*req);
+		if (len < *req_size)
+			return 0;
+		/* These FSCTLs return at most a 64-byte object ID buffer. */
+		switch (le32_to_cpu(req->CtlCode)) {
+		case FSCTL_GET_COMPRESSION:
+		case FSCTL_SET_COMPRESSION:
+		case FSCTL_CREATE_OR_GET_OBJECT_ID:
+		case FSCTL_VALIDATE_NEGOTIATE_INFO:
+		case FSCTL_SRV_REQUEST_RESUME_KEY:
+		case FSCTL_SRV_COPYCHUNK:
+		case FSCTL_SRV_COPYCHUNK_WRITE:
+		case FSCTL_SET_SPARSE:
+		case FSCTL_SET_ZERO_DATA:
+		case FSCTL_FILE_LEVEL_TRIM:
+		case FSCTL_DUPLICATE_EXTENTS_TO_FILE:
+			return min_payload;
+		default:
+			return 0;
+		}
+	}
 	case SMB2_QUERY_DIRECTORY: {
 		const struct smb2_query_directory_req *req = (const void *)hdr;
 
@@ -1134,9 +1158,6 @@ int smb2_allocate_rsp_buf(struct ksmbd_work *work)
 	size_t sz = smb2_min_rsp_size(vals, hdr->Command), pad_sz = 0;
 	int cmd = le16_to_cpu(hdr->Command);
 
-	if (cmd == SMB2_IOCTL_HE)
-		sz = large_sz;
-
 	if (cmd == SMB2_QUERY_INFO_HE) {
 		struct smb2_query_info_req *req;
 
@@ -1164,7 +1185,7 @@ int smb2_allocate_rsp_buf(struct ksmbd_work *work)
 		 * Leave room for the padding. kvzalloc() zeroes it.
 		 */
 		pad_sz = ALIGN(sz - sizeof(__be32), 8) - (sz - sizeof(__be32));
-	} else if (cmd == SMB2_QUERY_DIRECTORY_HE) {
+	} else if (cmd == SMB2_QUERY_DIRECTORY_HE || cmd == SMB2_IOCTL_HE) {
 		unsigned int len = get_rfc1002_len(work->request_buf);
 		unsigned int req_size;
 		size_t bound = smb2_rsp_bound(vals, hdr, len, &req_size);
-- 
2.54.0

