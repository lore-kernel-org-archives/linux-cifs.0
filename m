Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.83
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797662072;
	b=TjJbMhj6i+0co+3yenoStGfwIdJrivSvwVLXmMC1n27m5ntMrQ+eZ0mdIH28kcCAtgNw
	 0T33tTzLVjkZjSPJNpwijh5YARv3nw0RBVV3BKk8H6m74wO8angaoLdGIN0wg8ZVl7FDn
	 RJQDFQ+8Hg8/GXDu2k34rMAa2idA/bC+vcKcp3qX5FiBHFfdHpP5l5SXjbLmZ63WszvWN
	 mSSUAo91FD40NqXM3czOHvLQFnFmm8mZ6Z/uInwGKpX5Gq7fWWoKTwT6lohk2hiEfOe4F
	 rhMfRBGz+ogm1kvs7Azt4A6y33yO52aWP6zijUM1BdHFF8JYbO4W5L1HdLKi0kieMQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797662072;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Uc+ffKXl5ZBWf0kCUoy7MM68H4hNFpnCwix/Dy/ftUE=;
	b=Qne9UQjcl2K4+ezTflFociy2Gt5Q1KnNyccGqwxZsH7eG3U/79f4PdqUojht3M6fpE/o
	 fQD3tzc66YyRlUZNX53aK1Lc630NJUjrfnyN2ENL7akU7VkFFB7nIQgTk3ZlqQuw0QMet
	 7miFb8j/eglzH8aVn2ioZ5kQCXDxfIjgCpA//Gzo/Q8Pyu/qXQzVTxaaWe0sS+l50qX7x
	 9vtueLlY1vO2mExEUTV8uZp/rZ5P8lmKoXY76SsgM27wP5Fxnhl6WssVBPiExMZ58/rt2
	 M59URdBs/927H8qsN/6PU4WRtIQ3TRWNzrbenZ9/tqmJDLq9sBdgHwPHKtC3WTv4DQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chenxiaosong.com;
	spf=pass smtp.mailfrom=chenxiaosong.com;
	dkim=pass header.d=chenxiaosong.com header.i=@chenxiaosong.com header.a=rsa-sha256 header.s=key1 header.b=jFCIsUSy;
	arc=none smtp.remote-ip=91.218.175.83
Received: from mta0.migadu.com (out-83.mta0.migadu.com [91.218.175.83])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3722606A32D
	for <linux-cifs@vger.kernel.org>; Sat, 19 Dec 2026 06:34:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3722606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chenxiaosong.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chenxiaosong.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=chenxiaosong.com header.i=@chenxiaosong.com header.a=rsa-sha256 header.s=key1 header.b=jFCIsUSy
X-Envelope-To: linux-cifs@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=l+73yJu3Do8ft0Aj7/1wHIg39bwrHWoeAZdT4dMti2Q=;
 c=simple/simple; d=chenxiaosong.com;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797662069; v=1; x=1798266869;
 b=jFCIsUSyFfu74r4FaJpSHLvN6Y2YM0M+B/XCPCBNYj6+rUBspZYCf5hSMPDbismFiwyW44Fw
 KGxV9la7FmqRhL5p40dyyGDbxaQLI0DQTG6l8cCvWnS2ujFr8C4n2UFe4RWKszBkqdorGuseteM
 avqi32IKFwZ7qV3lRIQRW+BtwgWvgJ8UM/qHKFhFSUHkY5rzstXMNytSJp/qCrhAd3Kz14nLrYx
 MJgFDTi/42cXl0JQmN4Ojl3V6Zs3E/GSMulmV7HNASwNyv8QGLaXApRoeyurrIat2dwhl/y5OtR
 CAK/RcH8iqD65ltIJTjNwxfi4NpZHeME7/ZgZp2/JeriA==
X-Envelope-To: linux-cifs@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 3b63f848ab62d0fc;
	Sat, 19 Dec 2026 06:34:28 +0000
X-Mizu-Trace-ID: 3b63f848ab62d0fc
X-Migadu-Flow: FLOW_OUT
From: ChenXiaoSong <chenxiaosong@chenxiaosong.com>
To: linkinjeon@kernel.org,
	tom@talpey.com,
	senozhatsky@chromium.org,
	chenxiaosong@chenxiaosong.com
Cc: linux-cifs@vger.kernel.org,
	ChenXiaoSong <chenxiaosong@kylinos.cn>
Subject: [RFC PATCH v2 01/17] smb/server: size directory replies by the requested output length
Date: Sat, 19 Dec 2026 06:33:52 +0000
Message-ID: <20261219063408.660226-2-chenxiaosong@chenxiaosong.com>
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
  CREATE + QUERY_DIRECTORY  4,194,756   16,028     99.62%
  QUERY_DIRECTORY           4,194,752   15,456     99.63%

Key Test Steps:

  # Server (/tmp/s_test exported as "test" by ksmbd)
  d=/tmp/s_test/dir-bench
  mkdir -p "$d"/small/d{0001..2000} "$d"/large
  touch "$d"/small/d{0001..2000}/file "$d"/large/f{00001..10000}

  # Client
  opts=vers=3.1.1,username=root,nohandlecache
  for mode in nounix posix; do
      mount -t cifs "//$server_ip/test" /mnt -o "$opts,$mode"
      time find /mnt/dir-bench/small >/dev/null
      time find /mnt/dir-bench/large >/dev/null
      umount /mnt
  done

Test Results (two 4-vCPU VMs):

  Mount   Tree    Before (s)  After (s)  Reduction
  nounix  small   30.994      15.275     50.72%
  posix   small   34.158      16.173     52.65%
  nounix  large   15.701      11.827     24.68%
  posix   large   19.805      14.562     26.47%

Signed-off-by: ChenXiaoSong <chenxiaosong@kylinos.cn>
---
 fs/smb/server/smb2pdu.c | 27 +++++++++++++++++++++------
 1 file changed, 21 insertions(+), 6 deletions(-)

diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
index da42fab68feb..9d1cb38d867b 100644
--- a/fs/smb/server/smb2pdu.c
+++ b/fs/smb/server/smb2pdu.c
@@ -1033,9 +1033,9 @@ static size_t smb2_query_info_rsp_bound(u8 info_type, u8 file_info_class)
  * On success, *req_size is the minimum request size. The reply bound
  * must satisfy the space check in is_chained_smb2_message().
  */
-static size_t smb2_chained_rsp_bound(const struct smb_version_values *vals,
-				     const struct smb2_hdr *hdr,
-				     unsigned int len, unsigned int *req_size)
+static size_t smb2_rsp_bound(const struct smb_version_values *vals,
+			     const struct smb2_hdr *hdr,
+			     unsigned int len, unsigned int *req_size)
 {
 	size_t min_payload = smb2_min_rsp_size(vals, hdr->Command) - sizeof(__be32);
 	size_t bound;
@@ -1050,6 +1050,16 @@ static size_t smb2_chained_rsp_bound(const struct smb_version_values *vals,
 	case SMB2_CLOSE:
 		*req_size = sizeof(struct smb2_close_req);
 		break;
+	case SMB2_QUERY_DIRECTORY: {
+		const struct smb2_query_directory_req *req = (const void *)hdr;
+
+		*req_size = sizeof(*req);
+		if (len < *req_size)
+			return 0;
+		bound = offsetof(struct smb2_query_directory_rsp, Buffer) +
+			min(le32_to_cpu(req->OutputBufferLength), vals->max_trans_size);
+		return max(min_payload, bound);
+	}
 	case SMB2_QUERY_INFO: {
 		const struct smb2_query_info_req *req = (const void *)hdr;
 
@@ -1089,8 +1099,7 @@ static size_t smb2_compound_rsp_size(struct ksmbd_work *work, size_t large_sz)
 		    hdr->StructureSize != SMB2_HEADER_STRUCTURE_SIZE)
 			return large_sz;
 
-		rsp_size = smb2_chained_rsp_bound(work->conn->vals, hdr, len,
-						  &req_size);
+		rsp_size = smb2_rsp_bound(work->conn->vals, hdr, len, &req_size);
 		if (!rsp_size)
 			return large_sz;
 
@@ -1125,7 +1134,7 @@ int smb2_allocate_rsp_buf(struct ksmbd_work *work)
 	size_t sz = smb2_min_rsp_size(vals, hdr->Command), pad_sz = 0;
 	int cmd = le16_to_cpu(hdr->Command);
 
-	if (cmd == SMB2_IOCTL_HE || cmd == SMB2_QUERY_DIRECTORY_HE)
+	if (cmd == SMB2_IOCTL_HE)
 		sz = large_sz;
 
 	if (cmd == SMB2_QUERY_INFO_HE) {
@@ -1156,6 +1165,12 @@ int smb2_allocate_rsp_buf(struct ksmbd_work *work)
 		 * Leave room for the padding. kvzalloc() zeroes it.
 		 */
 		pad_sz = ALIGN(sz - sizeof(__be32), 8) - (sz - sizeof(__be32));
+	} else if (cmd == SMB2_QUERY_DIRECTORY_HE) {
+		unsigned int len = get_rfc1002_len(work->request_buf);
+		unsigned int req_size;
+		size_t bound = smb2_rsp_bound(vals, hdr, len, &req_size);
+
+		sz = bound ? sizeof(__be32) + bound : large_sz;
 	}
 
 	work->response_buf = kvzalloc(sz + pad_sz, KSMBD_DEFAULT_GFP);
-- 
2.54.0

