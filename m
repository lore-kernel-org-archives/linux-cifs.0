Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.241
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797662152;
	b=O6CO1WTOTuUCOhug9eNDfRr+Od73cvRMzA3NmneJh00isWmBNFTFWOAnlJsgYXXXuKDS
	 EcyX+t9Q0mGztmkUXaEeLGo4G7vMnqzq/yNowZxVXZh5I6mXlHlRKf5mJOOXrDDCatxqa
	 wxUj7JW/t4t4F/r2Noo1wPxeHaZ9I0x621V0Cr/EQwZcY0xQFHXixwft/d7yiOh0cR6+E
	 wug4LWLptwLzu0iHROvEIJjm/oATSZzu2/tuFYE4FVdtlyhDKiyfBK5d0n+rjbcGmykGF
	 tYRmeajmtuaPYc5zwNVyJWpqAPeGgEg7uoGXbfgoDvUqkW8X8jA/FyoNpvP7LuHiKtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797662152;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=6+3f+52KO9yxT6L+92UaDZXYontHSkB9f+ilKQbriOc=;
	b=a+VSZf7pnAfOs63Mo5uWP3PsF6MHzAz/0Jos87s9WuQHqCAbH8vbZFv/ozYhwVuzvEWh
	 yOnVtlpQV0dIBgqhXRqQ5Cc88xzL4UJ1wjcu2b0Cb0lkhVYba1ehVF8Ah2FX3bk8J1piJ
	 Ei52m4CspgcMZRVIbtrj7vzUJVh6oBv7sZeqYWEj/kUpIpKB5XNBo/77GddNrNc8sQpzi
	 oer4pJMIZO/7wwJHuEsCv6eHRX4LDGGAdrmFLZyrhyy3x71FSvXtFFEkaRELQCXegsyhK
	 lWXZRKxULzMx6m0dFSNZ/unA5DN344PHSzJkU/PHOgdZO8OMFBSu97jVOeVF8CswMoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chenxiaosong.com;
	spf=pass smtp.mailfrom=chenxiaosong.com;
	dkim=pass header.d=chenxiaosong.com header.i=@chenxiaosong.com header.a=rsa-sha256 header.s=key1 header.b=IMWbbOfb;
	arc=none smtp.remote-ip=95.215.58.241
Received: from mta1.migadu.com (out-241.mta1.migadu.com [95.215.58.241])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D766606A32D
	for <linux-cifs@vger.kernel.org>; Sat, 19 Dec 2026 06:35:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D766606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chenxiaosong.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chenxiaosong.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=chenxiaosong.com header.i=@chenxiaosong.com header.a=rsa-sha256 header.s=key1 header.b=IMWbbOfb
X-Envelope-To: linux-cifs@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=t6vrQBG7Sl9ZLySEbJk5ANEQQuZ4KPivtKRD7R5G6fo=;
 c=simple/simple; d=chenxiaosong.com;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797662149; v=1; x=1798266949;
 b=IMWbbOfb45HfKz8eo3vDc2rcRstdGiS7Tr0WNeoPcSSpicKR8wpkEWJc6qj3TLwzF5VtOrEO
 MxdUhkd24nPwdFMdxSDzBFHtjm3Cwm8pwZdv1jtOqjH9wOzgLvptu7mfboochEpnpyYEkF93FLY
 KYCE1XOQXHHQndbw81CiROdYO09Bg3Hg2sbdUY2fhEui2yVDWWm4ZDMIN6gkQHQmFKnMhO3Uau0
 uQIJoFOzyz9FUzvedKs2KsOM/DWSTafTR1k9XvG7AkERKTiqxb2SyZCB573/2rhnYlY57ffrYgK
 8eH/FNZ6AcuiAix9I3GW9VOAwLSvSc7wsA46AD8UjcEog==
X-Envelope-To: linux-cifs@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id a1ed9fbd9219a18e;
	Sat, 19 Dec 2026 06:35:42 +0000
X-Mizu-Trace-ID: a1ed9fbd9219a18e
X-Migadu-Flow: FLOW_OUT
From: ChenXiaoSong <chenxiaosong@chenxiaosong.com>
To: linkinjeon@kernel.org,
	tom@talpey.com,
	senozhatsky@chromium.org,
	chenxiaosong@chenxiaosong.com
Cc: linux-cifs@vger.kernel.org,
	ChenXiaoSong <chenxiaosong@kylinos.cn>
Subject: [RFC PATCH v2 15/17] smb/server: use small error replies for unsupported FSCTLs
Date: Sat, 19 Dec 2026 06:34:06 +0000
Message-ID: <20261219063408.660226-16-chenxiaosong@chenxiaosong.com>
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

  Request                 Before (B)  After (B)  Reduction
  CREATE + IOCTL + CLOSE  4,194,756   1,468      99.97%
  IOCTL                   4,194,752   448        99.99%

Key Test Steps:

  # Server (/tmp/s_test exported as "test" by ksmbd)
  f=/tmp/s_test/sba
  head -c 4096 /dev/zero | tr '\0' A | dd of="$f" conv=excl,fsync

  # Client (CPU 1, time CREATE + IOCTL + CLOSE)
  opts=vers=3.1.1,username=root,actimeo=3600
  opts+=,nohandlecache,closetimeo=0,nosharesock
  for mode in nounix posix; do
      mount -t cifs "//$server_ip/test" /mnt -o "$opts,$mode"
      # 165,000 calls (expect EOPNOTSUPP)
      # req.data holds two little-endian u32s (30,000 ms, 0).
      C program: int fd = open("/mnt/sba", O_RDONLY);
                 req.q.flags = PASSTHRU_FSCTL;
                 req.q.info_type = FSCTL_LMR_REQUEST_RESILIENCY;
                 req.q.output_buffer_length = 8;
                 req.q.input_buffer_length = 16384;
                 ioctl(fd, CIFS_QUERY_INFO, &req);
      umount /mnt
  done

Test Results (two 4-vCPU VMs):

  Mount   Before (s)  After (s)  Reduction
  nounix  47.208      14.644     68.98%
  posix   49.029      15.099     69.20%

Signed-off-by: ChenXiaoSong <chenxiaosong@kylinos.cn>
---
 fs/smb/server/smb2pdu.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
index 0de7b5ff156b..303f2f27f34b 100644
--- a/fs/smb/server/smb2pdu.c
+++ b/fs/smb/server/smb2pdu.c
@@ -1010,6 +1010,14 @@ static size_t smb2_ioctl_rsp_bound(const struct smb_version_values *vals,
 	size_t hdr_len = offsetof(struct smb2_ioctl_rsp, Buffer);
 
 	switch (le32_to_cpu(req->CtlCode)) {
+	case FSCTL_DFS_GET_REFERRALS:
+	case FSCTL_DFS_GET_REFERRALS_EX:
+	case FSCTL_PIPE_WAIT:
+	case FSCTL_LMR_REQUEST_RESILIENCY:
+	case FSCTL_SET_INTEGRITY_INFORMATION:
+	case FSCTL_SET_REPARSE_POINT:
+		/* These requests currently return only an SMB2 error. */
+		return hdr_len;
 	case FSCTL_GET_COMPRESSION:
 	case FSCTL_SET_COMPRESSION:
 	case FSCTL_CREATE_OR_GET_OBJECT_ID:
-- 
2.54.0

