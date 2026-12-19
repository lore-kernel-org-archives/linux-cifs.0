Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.95
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797662101;
	b=fi4a9Pp0bsVBI3sGdqhkfAPy4Rpveu9NC4GwUoAzziJivi0u5pxpR8QIIWNEdFLXhAMu
	 tyqInVSR1jCIQepOh7HBxPr+NYZj8TSIM046Gbav9eAR94gnp6CUs73Ohh7hmDbACSmHW
	 B0Flqv8EfquCvp6IxsqmRHlPMcrjhF0nadVsVXIbzBh5StlW6hRzihJv0LYgtt6HVjL3m
	 F70JRs5xS8znST6PugDIvsM9xGNqER4xU/xTZJEquiP+LuaaAOYq2jpnM9AzVKZeQ56YS
	 MywSaOQs7zKmCzec/myK1XyOBDmZcug7crIj7odwOXW5cOBHP62nhCkgY2NDL8Yi51g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797662101;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=OTaNMg2TvNa/k52k+xJU+t2mx+T4xkvUwbCoNbnJc7U=;
	b=atzR88ApjdUrh+4ltN4zv+4akucQJaCucV5AZ5VeYMWeoQQLIoL7SxNt9rTqG1rkaR3r
	 DuBujTnE4ewYiiZbzkNm2U9rLXJrOnN2jXT2fTkKeaKlGmFDAbtnHWk0qRx+OfvJ1iB6C
	 F880dLOQXQBuiM/R5Q2C7Ivfj0dVQ9NUOdCSXzO+jo13zX81rgpudZumOjFTUgZaOgI7Z
	 ueZGyNsExDS68mGeWn7ezna0mDOabpAVj4C+alS9EGv/LLesYnM2C2685dLSpuRrnX4l1
	 04j98xI7NnRwePaaaHbOqPUv80zYietWLRSyhmPRvA3Ql0FPHpOoQpleW0FXiuLEaZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chenxiaosong.com;
	spf=pass smtp.mailfrom=chenxiaosong.com;
	dkim=pass header.d=chenxiaosong.com header.i=@chenxiaosong.com header.a=rsa-sha256 header.s=key1 header.b=XzwddjEH;
	arc=none smtp.remote-ip=91.218.175.95
Received: from mta0.migadu.com (out-95.mta0.migadu.com [91.218.175.95])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1454D606A32D
	for <linux-cifs@vger.kernel.org>; Sat, 19 Dec 2026 06:35:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1454D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chenxiaosong.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chenxiaosong.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=chenxiaosong.com header.i=@chenxiaosong.com header.a=rsa-sha256 header.s=key1 header.b=XzwddjEH
X-Envelope-To: linux-cifs@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=W4anL+gQ/HedxW4Zm4uNJe+VMPUUSIHVdGSy+wjHkro=;
 c=simple/simple; d=chenxiaosong.com;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797662099; v=1; x=1798266899;
 b=XzwddjEHqJ8e2tE4lJFDbbkoxe/QbIhZqK0i5ZgpHlwv52K2uaF8wclLKG9QPGaE3GFjKdbG
 p21lrD0DCSpHEQfT+Hx0sipmBOI8K/JW8ZVTkICpWYYys8iw/EwW6xnTfmDRhN+rGiO/Jodx8Ia
 H0HMvV+zNEPoeHnk7yAmumrXCQuv/jwI6pNPGLLE3zi86AxaN4Z0FvzcPqsI58qqtibGSSECdgZ
 +8LRjTYQpXustsVoyoF7CiCvF853N2buk7S1NgTTjmS7CGXhmzbB74UZ1zCkMnFfOKE5CV7NVs3
 rChhHhwXQDdWeOZEKdT2hhsMmXzD2YqhOrP7v0JocTnyQ==
X-Envelope-To: linux-cifs@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 258c0f0286bf5d3c;
	Sat, 19 Dec 2026 06:34:59 +0000
X-Mizu-Trace-ID: 258c0f0286bf5d3c
X-Migadu-Flow: FLOW_OUT
From: ChenXiaoSong <chenxiaosong@chenxiaosong.com>
To: linkinjeon@kernel.org,
	tom@talpey.com,
	senozhatsky@chromium.org,
	chenxiaosong@chenxiaosong.com
Cc: linux-cifs@vger.kernel.org,
	ChenXiaoSong <chenxiaosong@kylinos.cn>
Subject: [RFC PATCH v2 07/17] smb/server: bound compound reply space for writes
Date: Sat, 19 Dec 2026 06:33:58 +0000
Message-ID: <20261219063408.660226-8-chenxiaosong@chenxiaosong.com>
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
  CREATE + WRITE + CLOSE  4,194,756   1,468      99.97%

Key Test Steps:

  # Server (/tmp/s_test exported as "test" by ksmbd)
  mkdir -p /tmp/s_test/mf-bench
  f=/tmp/s_test/mf-bench/cw-libsmb2.dat
  printf 'W%.0s' {1..1024} > "$f"
  chmod 0670 "$f"

  # Client (libsmb2 6.2, SMB 3.1.1, nounix then posix)
  # Only posix adds POSIX contexts to NEGOTIATE and CREATE.
  # 180,000 serial compounds per mode, 1,024 'W' bytes at offset 0.
  # Use FILE_OPEN for CREATE and compound_file_id for WRITE and CLOSE.
  C program: smb2_connect_share(ctx, server_ip, "test", "root");
  open.name = "mf-bench/cw-libsmb2.dat";
  pdu = smb2_cmd_create_async(ctx, &open, check_reply, &replies[0]);
  smb2_add_compound_pdu(ctx, pdu,
      smb2_cmd_write_async(ctx, &write, 0, check_reply, &replies[1]));
  smb2_add_compound_pdu(ctx, pdu,
      smb2_cmd_close_async(ctx, &close, check_reply, &replies[2]));
  smb2_queue_pdu(ctx, pdu);

Test Results (two 4-vCPU VMs):

  Mode    Before (s)  After (s)  Reduction
  nounix  52.775      23.526     55.42%
  posix   52.845      23.266     55.97%

Signed-off-by: ChenXiaoSong <chenxiaosong@kylinos.cn>
---
 fs/smb/server/smb2pdu.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
index 52ba347e1880..9b71b882ed2e 100644
--- a/fs/smb/server/smb2pdu.c
+++ b/fs/smb/server/smb2pdu.c
@@ -1059,6 +1059,9 @@ static size_t smb2_rsp_bound(const struct smb_version_values *vals,
 	case SMB2_SET_INFO:
 		*req_size = sizeof(struct smb2_set_info_req);
 		break;
+	case SMB2_WRITE:
+		*req_size = sizeof(struct smb2_write_req);
+		break;
 	case SMB2_CLOSE:
 		*req_size = sizeof(struct smb2_close_req);
 		break;
-- 
2.54.0

