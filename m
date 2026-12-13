Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.106
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797150890;
	b=F6LeM/wrrst47ndZ9g9YJBfn0gG0qDu6a7sEy9rGTVOVuxOZQSYBFUdfY3USHGE/Yz0i
	 AP9q0RUpnOUKoElcB+HMOzUPfsHhCxLJWTSrqvRLPQAolKpu6aqWyMpokH5poRaTmP9hR
	 KUiNuMDy/rXaAH+T1ZYoWclnWDEA2wj3ZPOTUgIxN48pSrfOcu2PGa2QjXtVdQ7ed8+y1
	 J3GoqXlyZlz4srobsn+QAbWxKiNNDaE6tK5UN9i5tBRv+5tJfYzv0M4Xd5xC/rhIsYf+e
	 NlchnGcLm09ZQEKpUxHJCndV9H2FOkyAMtqb7jGwHcALz19JapV6EVYyXhsdBxcxK/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797150890;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=OUyOWJuri9ProaPOsUW2d5YAZlbTHqNqQiZ6EaNB2/0=;
	b=dNT7jYkVL+BrR8Uj6VqjV6PZernKgjwPga+LyVcwbLcZlBynOEH7XybHhwm3zLDZp/re
	 oCKq/7I+ejF6XdddtCtWe6Vs40AQjs6/EpuJnxIFruBBOIquiTDVTgw96cHgiDELB9VAS
	 Dfv5IhXTtn+322Lo9bdwUj/LHFvZzoxK3DxL/z/jFfkx7p0OtsVnYGmVj238cfXPZN81w
	 QURwpBeSkk2MxLzu4ZtHovITl8pK+m+kAM+Qz5+LgYVZ90ySnYzwftmdPdWAy/FkyFo+8
	 4Nd/hiEkVeKaUSbegCtCGihpqrCLyE3oROzSvMcdY3jqlsUnM3ltwC1LNBJIf7PmFPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chenxiaosong.com;
	spf=pass smtp.mailfrom=chenxiaosong.com;
	dkim=pass header.d=chenxiaosong.com header.i=@chenxiaosong.com header.a=rsa-sha256 header.s=key1 header.b=PH6MgW89;
	arc=none smtp.remote-ip=95.215.58.106
Received: from mta1.migadu.com (out-106.mta1.migadu.com [95.215.58.106])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63740606B544
	for <linux-cifs@vger.kernel.org>; Sun, 13 Dec 2026 08:34:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63740606B544
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chenxiaosong.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chenxiaosong.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=chenxiaosong.com header.i=@chenxiaosong.com header.a=rsa-sha256 header.s=key1 header.b=PH6MgW89
X-Envelope-To: linux-cifs@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=RIxeOPOs/D89xztyXgQNaiEgLnV3YMvqAP6Gu6wn2rw=;
 c=simple/simple; d=chenxiaosong.com;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797150887; v=1; x=1797755687;
 b=PH6MgW895cALaIS4WZCYKr9rcuZO/akqtg9ACourT0DnknYgsCc4vpOEviP9nYtf6FthTVLS
 9z9BXPz1rykdQyIPVVC+E+C66MyTCuwiqxqEOfrzgJ+4KsoFFXaA5P4kKiWkUzakhXuwDLi5GOv
 jToOUkKYGxT8IUiHwBi0N3/yAHdiRzTHIpuoHJ3ASqRyedQPBeS+6Gp8pPRQkUl6ovFe09MSsc1
 qffMkrp/vt+f0lGZT2g/UTQ0+C81zOVTPRvBCusxLcIQkD6j9PVrFFanDOpQnO2hNZzyamomvLd
 PYoQCPfW2ny35/SmS8VcC6VulNAd9TxloJwCBOapsJsGQ==
X-Envelope-To: linux-cifs@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 32bade80d9cf6875;
	Sun, 13 Dec 2026 08:34:46 +0000
X-Mizu-Trace-ID: 32bade80d9cf6875
X-Migadu-Flow: FLOW_OUT
From: ChenXiaoSong <chenxiaosong@chenxiaosong.com>
To: linkinjeon@kernel.org,
	tom@talpey.com,
	senozhatsky@chromium.org,
	chenxiaosong@chenxiaosong.com
Cc: linux-cifs@vger.kernel.org,
	ChenXiaoSong <chenxiaosong@kylinos.cn>
Subject: [RFC PATCH 1/5] smb/server: size directory replies by the requested output length
Date: Sun, 13 Dec 2026 08:34:20 +0000
Message-ID: <20261213083424.422715-2-chenxiaosong@chenxiaosong.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261213083424.422715-1-chenxiaosong@chenxiaosong.com>
References: <20261213083424.422715-1-chenxiaosong@chenxiaosong.com>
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

Test steps:

  1. server: touch /$server_share/d{0001..2000}/file
  2. client: mount -t cifs //$server_ip/test /mnt -o vers=3.1.1,noposix # or posix
  3. client: /usr/bin/time -f '%e s' find /mnt > /dev/null

Test results:

  Mount      Before (s)  After (s)  Change
  noposix    5.260       3.920      -25.47%
  posix      5.490       3.820      -30.41%

Signed-off-by: ChenXiaoSong <chenxiaosong@kylinos.cn>
---
 fs/smb/server/smb2pdu.c | 27 +++++++++++++++++++++------
 1 file changed, 21 insertions(+), 6 deletions(-)

diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
index 450406096da2..05bcb9d9791b 100644
--- a/fs/smb/server/smb2pdu.c
+++ b/fs/smb/server/smb2pdu.c
@@ -1034,9 +1034,9 @@ static size_t smb2_query_info_rsp_bound(u8 info_type, u8 file_info_class)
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
@@ -1051,6 +1051,16 @@ static size_t smb2_chained_rsp_bound(const struct smb_version_values *vals,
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
 
@@ -1090,8 +1100,7 @@ static size_t smb2_compound_rsp_size(struct ksmbd_work *work, size_t large_sz)
 		    hdr->StructureSize != SMB2_HEADER_STRUCTURE_SIZE)
 			return large_sz;
 
-		rsp_size = smb2_chained_rsp_bound(work->conn->vals, hdr, len,
-						  &req_size);
+		rsp_size = smb2_rsp_bound(work->conn->vals, hdr, len, &req_size);
 		if (!rsp_size)
 			return large_sz;
 
@@ -1126,7 +1135,7 @@ int smb2_allocate_rsp_buf(struct ksmbd_work *work)
 	size_t sz = smb2_min_rsp_size(vals, hdr->Command), pad_sz = 0;
 	int cmd = le16_to_cpu(hdr->Command);
 
-	if (cmd == SMB2_IOCTL_HE || cmd == SMB2_QUERY_DIRECTORY_HE)
+	if (cmd == SMB2_IOCTL_HE)
 		sz = large_sz;
 
 	if (cmd == SMB2_QUERY_INFO_HE) {
@@ -1157,6 +1166,12 @@ int smb2_allocate_rsp_buf(struct ksmbd_work *work)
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
2.55.0

