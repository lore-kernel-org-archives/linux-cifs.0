Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.106
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797662139;
	b=a7QqlqaKIkRmVrKoG53hd93PI97VhrGaNTDMkKe9fLXTwI3vsy76658x/NdG4li66GkN
	 8YOLXbdLDBsHUfleg69mpABOba+2jpRRM+tqj7IdcisszEgR7laoB68aooCC2Xp6GyDh9
	 7xmPB0R+BBZdqj1S8dRnHHrrwX0IRLiLzdnbsH5t4QfUz1OY96BCUb53bZDrE/WZRXI6V
	 KSlkR0dUrx5c5RT4boSyvMh/fyHLnWJvSVlw1Zbp90cbTer9jej0ZA/KtbndPPq/aJ4Us
	 xEBFk2dlhgl11h8+zn+hu6gMBkNZ04eYOpahZVTvpgfQMuv9jnrkX2/QpRyBmcQyC/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797662139;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=5pCTtcQBRKeH1cZ77d6+OU41SyOva6+k3R2REEL/Ppk=;
	b=YZuCx8fMEIArlmml19Tgum4unYWBMoa24oqaqVKDqlQXlt/p0y32tdYv3nsoXtl/XR+j
	 AklrVrUD4SUCxzgmqomTU9VF2foIbA2E/oieVJVhmkb2apyiCxo5XkeGcd6gCZkrUmuIQ
	 MyfH/rz6+XDb9DF5t8yT+V6xdN66T4GIL1JhMmQWXLpIQuwwEoXSzl6knATi1Ut7XE+wP
	 ja3IxnR/1p/1Aa7j7ILCfBTl4UnX4TzD27cwtNUIS/g68Sshbi+y8k946Qp3Drv5ZTZJe
	 Add3gDMzrsTzDxw//C8Y/kIllhNS4cUP6dbchnHukVPuZ1ra/qTDwfH0FWkm3mUVgRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chenxiaosong.com;
	spf=pass smtp.mailfrom=chenxiaosong.com;
	dkim=pass header.d=chenxiaosong.com header.i=@chenxiaosong.com header.a=rsa-sha256 header.s=key1 header.b=f3EcmOOn;
	arc=none smtp.remote-ip=91.218.175.106
Received: from mta0.migadu.com (out-106.mta0.migadu.com [91.218.175.106])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8B2D606A32D
	for <linux-cifs@vger.kernel.org>; Sat, 19 Dec 2026 06:35:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8B2D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chenxiaosong.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chenxiaosong.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=chenxiaosong.com header.i=@chenxiaosong.com header.a=rsa-sha256 header.s=key1 header.b=f3EcmOOn
X-Envelope-To: linux-cifs@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=adqnlZAHoo/VR6vxkstsb6/FHJb9kaLsZEiOVPJCGa0=;
 c=simple/simple; d=chenxiaosong.com;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797662136; v=1; x=1798266936;
 b=f3EcmOOnyakV8sC1hFpao6isKG8u2WeGQbfy9yEFxhfOJDiUYAbbz7o8kaMtp65zFY19p6dd
 Tsc5TbLcvqL58nVAMSQL//RYwVkRWaxF77F+GHtIv126MDi/sO1sQFpSFV9EcokfVGo/x33ODsB
 tgPWKZLAmuKsypoqvoWIf1f31jiJqf9k035cuAFBpMOhwE+nBeCi2TmRRwd3Nbv5ZABcClS2Aq4
 vZWHYvkBddHFVedbNaGxXsTc0RQoZvdCbs3E5zuRJIStFXD9OB/xvehUV8NezQ7HVDqhv4uxgEB
 Ms7zJHX1HWkyStjqJ21vOFE2dXSWY/afgSjGI98g0flhQ==
X-Envelope-To: linux-cifs@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id e22537fc4b0b20a8;
	Sat, 19 Dec 2026 06:35:35 +0000
X-Mizu-Trace-ID: e22537fc4b0b20a8
X-Migadu-Flow: FLOW_OUT
From: ChenXiaoSong <chenxiaosong@chenxiaosong.com>
To: linkinjeon@kernel.org,
	tom@talpey.com,
	senozhatsky@chromium.org,
	chenxiaosong@chenxiaosong.com
Cc: linux-cifs@vger.kernel.org,
	ChenXiaoSong <chenxiaosong@kylinos.cn>
Subject: [RFC PATCH v2 14/17] smb/server: reserve small buffers for fixed-size replies in compounds
Date: Sat, 19 Dec 2026 06:34:05 +0000
Message-ID: <20261219063408.660226-15-chenxiaosong@chenxiaosong.com>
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

  Request        Before (B)  After (B)  Reduction
  FLUSH + FLUSH  4,194,756   900        99.98%

Key Test Steps:

  # Server (/tmp/s_test exported as "test" by ksmbd)
  f=/tmp/s_test/smb-compound-bench
  head -c 4096 /dev/zero | tr '\0' A | dd of="$f" conv=excl,fsync

  # Client (CPU 1, cifs.ko with compound-client.diff)
  opts=vers=3.1.1,username=root,actimeo=3600
  opts+=,nohandlecache,closetimeo=0,nosharesock
  for mode in nounix posix; do
      mount -t cifs "//$server_ip/test" /mnt -o "$opts,$mode"
      # 105,000 FLUSH + FLUSH compounds
      C program: int fd = open("/mnt/smb-compound-bench", O_RDWR);
                 qi.flags = 0x4b534d40;
                 qi.info_type = 1;
                 ioctl(fd, CIFS_QUERY_INFO, &qi);
      umount /mnt
  done

Test Results (two 4-vCPU VMs):

  Mount   Before (s)  After (s)  Reduction
  nounix  33.606      12.580     62.57%
  posix   33.195      13.058     60.66%

Signed-off-by: ChenXiaoSong <chenxiaosong@kylinos.cn>
---
 fs/smb/server/smb2pdu.c | 22 ++++++++++++++++++++++
 1 file changed, 22 insertions(+)

diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
index 143491fa377f..0de7b5ff156b 100644
--- a/fs/smb/server/smb2pdu.c
+++ b/fs/smb/server/smb2pdu.c
@@ -1126,9 +1126,31 @@ static size_t smb2_rsp_bound(const struct smb_version_values *vals,
 	size_t bound;
 
 	switch (hdr->Command) {
+	case SMB2_LOGOFF:
+		*req_size = sizeof(struct smb2_logoff_req);
+		break;
+	case SMB2_TREE_CONNECT:
+		*req_size = sizeof(struct smb2_tree_connect_req);
+		break;
+	case SMB2_TREE_DISCONNECT:
+		*req_size = sizeof(struct smb2_tree_disconnect_req);
+		break;
 	case SMB2_CREATE:
 		*req_size = sizeof(struct smb2_create_req);
 		break;
+	case SMB2_FLUSH:
+		*req_size = sizeof(struct smb2_flush_req);
+		break;
+	case SMB2_LOCK:
+		*req_size = sizeof(struct smb2_lock_req);
+		break;
+	case SMB2_ECHO:
+		*req_size = sizeof(struct smb2_echo_req);
+		break;
+	case SMB2_OPLOCK_BREAK:
+		/* Both oplock and lease acknowledgements fit a small reply. */
+		*req_size = sizeof(struct smb2_oplock_break);
+		break;
 	case SMB2_SET_INFO:
 		*req_size = sizeof(struct smb2_set_info_req);
 		break;
-- 
2.54.0

