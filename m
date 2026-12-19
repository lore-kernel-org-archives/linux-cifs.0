Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.92
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797662094;
	b=xq+fKLM7ZleFNxPXi/v0YsLGyLMTBHKj9MA7lLp+bXdzbKYAQNTYnDlt6EZgchGWQ4YR
	 wg71GF4Svg5ZoH4zurOWJkwREEsDmxzXvDX8UNtluJhY4aBmDuXNZJZ8cZohOshupytcm
	 CUQDxROiDz2KunoAl2qhxMhOoHGl+Ut6fAm5tGjiebL1ghc64nUzcNxH3ztHXWni5mkiv
	 YOiKcMjmsbBAUsJ4E289eztGVJLrUQ5JoSq/0JVmuc+BL5fvH11SrsDbmhooAsKf4EtsY
	 cl9m0YKbEqE10DOge41Lezy4Ab79Kf1awShZR8HoV1gQPAqKlAxJfP2WgnIil67pBLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797662094;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=V1bdRcBl84Z1t28U6G6zHmBP5r0G7FhoQMplETifntE=;
	b=RvVI6qmRg622FN60jE4gbTfTpi/HBMFRKItFyt93XyBfckuZ2hTaACFOOU48muItyvLF
	 0Jjl9gaAP+SZhDtVp114h4Ux7X8Mlj3G7l4Or/qJqkulRkh/HS9/VnvpW5KR6qkOmy61O
	 UAu1r7OI2mX8c0YLl7tDcVDoenDJ+3vpOtnmHlFKVZKJoIDUrPhusrSIg+aVi/arIn2ZR
	 zJiXQ9AKK4ApsCffSLrRDqXJj3pq6l2L6pdojxsDOeE81VLXk/esAia5DuvhZZxrO+d0S
	 hRRlQ1eAGmix4DEqNQCNBpmh+ROZ+MZC/O/eeM5zOEs98vuQdpR84t/ZUL96JcQSWjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chenxiaosong.com;
	spf=pass smtp.mailfrom=chenxiaosong.com;
	dkim=pass header.d=chenxiaosong.com header.i=@chenxiaosong.com header.a=rsa-sha256 header.s=key1 header.b=upF8jSPO;
	arc=none smtp.remote-ip=91.218.175.92
Received: from mta0.migadu.com (out-92.mta0.migadu.com [91.218.175.92])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28FBE606A32D
	for <linux-cifs@vger.kernel.org>; Sat, 19 Dec 2026 06:34:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28FBE606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chenxiaosong.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chenxiaosong.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=chenxiaosong.com header.i=@chenxiaosong.com header.a=rsa-sha256 header.s=key1 header.b=upF8jSPO
X-Envelope-To: linux-cifs@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=HJzQSvNApYAdT2OXzb38gzeQpiMlZPvnYLGPGCxFy+M=;
 c=simple/simple; d=chenxiaosong.com;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797662092; v=1; x=1798266892;
 b=upF8jSPO6XkOGQYBrBpHlSCOiibp9nz+3hpE56mkiOl62V61kosdQS+Nay5+rrqQUqUg1YOM
 Scw1rzVJqt5njzsyzHLtlpBRhK1ZdgU/gA9YBFrx8FHfua9YrsJIJQ4yOkboV5TjlcMPNHMnz0Z
 iWzCENozoX1EEiwcwKlerQ1lI1MtLbB3qlVBS7N0r8IN7JF2UaqEsAAJ7xWyuFc9DsqFX24+oz1
 NpeCPzaAA2S7OCV6xZoiQQEVL5jhHsxmskKWZgnfBFBWLhpnRhe7cTkrceRDu/rr51ug0Msf6EL
 oFCi5U8gDVgw8Qn9rP773kLBRDlBLAp/C7JN/wj3QIuiQ==
X-Envelope-To: linux-cifs@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 26404ac22ccf5241;
	Sat, 19 Dec 2026 06:34:51 +0000
X-Mizu-Trace-ID: 26404ac22ccf5241
X-Migadu-Flow: FLOW_OUT
From: ChenXiaoSong <chenxiaosong@chenxiaosong.com>
To: linkinjeon@kernel.org,
	tom@talpey.com,
	senozhatsky@chromium.org,
	chenxiaosong@chenxiaosong.com
Cc: linux-cifs@vger.kernel.org,
	ChenXiaoSong <chenxiaosong@kylinos.cn>
Subject: [RFC PATCH v2 05/17] smb/server: limit stream information replies to the requested length
Date: Sat, 19 Dec 2026 06:33:56 +0000
Message-ID: <20261219063408.660226-6-chenxiaosong@chenxiaosong.com>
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
  CREATE + QUERY_INFO + CLOSE  4,194,756   17,476     99.58%
  QUERY_INFO                   4,194,752   16,460     99.61%

Key Test Steps:

  # Server (/tmp/s_test exported as "test" by ksmbd)
  d=/tmp/s_test/stream-bench
  mkdir "$d"
  touch "$d"/{plain,named}
  setfattr -n 'user.DosStream.one:$DATA' -v abc "$d/named"
  setfattr -n 'user.DosStream.two:$DATA' -v def "$d/named"

  # Client
  opts=vers=3.1.1,username=root,nohandlecache
  for mode in nounix posix; do
      mount -t cifs "//$server_ip/test" /mnt -o "$opts,$mode"
      for f in /mnt/stream-bench/{plain,named}; do
          # 100,000 FILE_STREAM_INFORMATION queries on fd 0 (< "$f")
          # Reset buf[:24] to (1, 22, 0, 0, 16384, 0) each time.
          python: fcntl.ioctl(0, 0xc018cf07, buf, True)
      done
      umount /mnt
  done

Test Results (two 4-vCPU VMs):

  Mount   File   Before (s)  After (s)  Reduction
  nounix  plain  27.775      13.757     50.47%
  posix   plain  29.900      13.825     53.76%
  nounix  named  30.067      13.681     54.50%
  posix   named  30.149      12.457     58.68%

Suggested-by: Namjae Jeon <linkinjeon@kernel.org>
Signed-off-by: ChenXiaoSong <chenxiaosong@kylinos.cn>
---
 fs/smb/server/smb2pdu.c | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
index 5800586b651b..21908a894331 100644
--- a/fs/smb/server/smb2pdu.c
+++ b/fs/smb/server/smb2pdu.c
@@ -1005,7 +1005,8 @@ static void smb2_update_lock_sequence(struct ksmbd_work *work,
 #define KSMBD_COMPOUND_SCAN_LIMIT	4
 
 /* Return the reply bound without the RFC1002 prefix, or 0 if unknown. */
-static size_t smb2_query_info_rsp_bound(const struct smb2_query_info_req *req,
+static size_t smb2_query_info_rsp_bound(const struct smb_version_values *vals,
+					const struct smb2_query_info_req *req,
 					bool compound)
 {
 	size_t hdr_len = offsetof(struct smb2_query_info_rsp, Buffer);
@@ -1028,6 +1029,8 @@ static size_t smb2_query_info_rsp_bound(const struct smb2_query_info_req *req,
 		return hdr_len + min_t(size_t, SMB311_POSIX_QINFO_FIXED_SIZE + path_len,
 				       le32_to_cpu(req->OutputBufferLength));
 	case FILE_STREAM_INFORMATION:
+		return hdr_len + min(le32_to_cpu(req->OutputBufferLength),
+				     vals->max_trans_size);
 	case FILE_FULL_EA_INFORMATION:
 	case FILE_NORMALIZED_NAME_INFORMATION:
 		return 0;
@@ -1097,9 +1100,10 @@ static size_t smb2_rsp_bound(const struct smb_version_values *vals,
 		const struct smb2_query_info_req *req = (const void *)hdr;
 
 		*req_size = sizeof(*req);
-		if (compound && len < *req_size)
-			return 0;
-		bound = smb2_query_info_rsp_bound(req, compound);
+		/* A short standalone request only needs an error reply. */
+		if (len < *req_size)
+			return compound ? 0 : min_payload;
+		bound = smb2_query_info_rsp_bound(vals, req, compound);
 		return bound ? max(min_payload, bound) : 0;
 	}
 	default:
-- 
2.54.0

