Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797662119;
	b=lnpEVDDoGMtvuriGktfHFXvvjyAByQJjLaXiFbltyI0kOYFu2rqFCzYOP5KSbfRoII9x
	 F7wz6ypLSsRxMntH+6rJS7Zg/QHUbqiPqZiqo7hFZ1TOCX9/OSmA62uxJrEcK2U3R7y8i
	 2syBcVE6mwPQ32eu/rvprI9zWJF5Jx1CkMI2WZw4SzXQSpN6jHFbJB4pcEgiNChqGLgfE
	 S4HFFNzc0VL/0erl4MfKSnzwf2xEUpYv/e1MBx1D6Osfilh4OViRxlEp8yk9RAE+twzU8
	 oL0gOmGhrvB7Cacl5qu/iyRpv/+13uDGGSaTTYWBjYmTC6XmWcWKO8kxLoIPfEqgNdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797662119;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=EJjNi82oMiLNGuZly+01AGRxNmlk4qgAuGkZs/9LYe0=;
	b=StX5C1zDl5Rl07wWgiKASaCiCjYSws4MXaN45Ly7NhKfHVkuJTdrhjtR4dI1J0zvbiMD
	 35yAlJDqGwFc0YhKrJ1bSE03TGpiZNL3k2fJjyJMgrPJby2fdx2KBB/GoogUFXIJ/3cim
	 jKpOnraWezSKmkaCeeK8oF2T0P6N8032u2HfjF+qdARNuEoWSr51CqpOdaaqu1HiElZ8Q
	 UDFBcsm4Ww5IU5Xcj7LqDXFBcyev6wRI9cndKpxB6eQok9YLsNqKyX/b3WK3JKT5YXY/+
	 UUPMGajMctfWdDcRfER5OckOUZVH8GSpX+910tLl6LQcGjrTH1S15PoiNQN6gfnOmig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chenxiaosong.com;
	spf=pass smtp.mailfrom=chenxiaosong.com;
	dkim=pass header.d=chenxiaosong.com header.i=@chenxiaosong.com header.a=rsa-sha256 header.s=key1 header.b=bSp6Tflz;
	arc=none smtp.remote-ip=91.218.175.99
Received: from mta0.migadu.com (out-99.mta0.migadu.com [91.218.175.99])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BED6606A32D
	for <linux-cifs@vger.kernel.org>; Sat, 19 Dec 2026 06:35:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7BED6606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chenxiaosong.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chenxiaosong.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=chenxiaosong.com header.i=@chenxiaosong.com header.a=rsa-sha256 header.s=key1 header.b=bSp6Tflz
X-Envelope-To: linux-cifs@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=BMHzcKaWJs9Aqt7eDl5DgmGB8VCz3jH4N7etpqD+/Wc=;
 c=simple/simple; d=chenxiaosong.com;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797662116; v=1; x=1798266916;
 b=bSp6Tflzf+klw5lfF3d/W+r8mVc+IyKjV78Ekd+EBbPZ0Q/zcqN4Nc75RGIS+a6GTMyIAFYa
 X2fYrbbMeOG/Hb1pCBTXSDDewJJO2loc/Bw0/+t//p50uRTcJ1Pyvw5nDt88/SNdaCNVsef0Iz9
 /feiM3OXmLAiVk6w+MybyXtbbVlGWQqMyg6JODfHYMnNEFdcvil9gyqO0hDyIQYCVst2qcvA02z
 oMi+NMS+fpDdDM9hX9Ax25e1JMchigW6sI4sWjlHnHK5CNf3eeLhdk4T4EgokEJ5mhPwmNmUUHk
 /K8D8d4LicBo3W+MAvNzA2NKmXZZj4l2BzQdsH9kSkzTQ==
X-Envelope-To: linux-cifs@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 19b2cbad29db2bf6;
	Sat, 19 Dec 2026 06:35:14 +0000
X-Mizu-Trace-ID: 19b2cbad29db2bf6
X-Migadu-Flow: FLOW_OUT
From: ChenXiaoSong <chenxiaosong@chenxiaosong.com>
To: linkinjeon@kernel.org,
	tom@talpey.com,
	senozhatsky@chromium.org,
	chenxiaosong@chenxiaosong.com
Cc: linux-cifs@vger.kernel.org,
	ChenXiaoSong <chenxiaosong@kylinos.cn>
Subject: [RFC PATCH v2 11/17] smb/server: use small compound replies for short name queries
Date: Sat, 19 Dec 2026 06:34:02 +0000
Message-ID: <20261219063408.660226-12-chenxiaosong@chenxiaosong.com>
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
  f=/tmp/s_test/sba
  head -c 4096 /dev/zero | tr '\0' A | dd of="$f" conv=excl,fsync

  # Client (CPU 1)
  opts=vers=3.1.1,username=root,actimeo=3600
  opts+=,nohandlecache,closetimeo=0,nosharesock
  for mode in nounix posix; do
      mount -t cifs "//$server_ip/test" /mnt -o "$opts,$mode"
      # 165,000 FS_ATTRIBUTE_INFORMATION queries
      C program: int fd = open("/mnt/sba", O_RDONLY);
                 req.q.info_type = 2;
                 req.q.file_info_class = 5;
                 req.q.input_buffer_length = 64; /* per call */
                 ioctl(fd, CIFS_QUERY_INFO, &req);
      umount /mnt
  done

Test Results (two 4-vCPU VMs):

  Mount   Before (s)  After (s)  Reduction
  nounix  48.099      15.026     68.76%
  posix   47.246      16.596     64.87%

Signed-off-by: ChenXiaoSong <chenxiaosong@kylinos.cn>
---
 fs/smb/server/smb2pdu.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
index cc3344460c69..0a6b95f994ff 100644
--- a/fs/smb/server/smb2pdu.c
+++ b/fs/smb/server/smb2pdu.c
@@ -1047,6 +1047,8 @@ static size_t smb2_query_info_rsp_bound(const struct smb_version_values *vals,
 
 	if (req->InfoType == SMB2_O_INFO_FILESYSTEM) {
 		switch (req->FileInfoClass) {
+		case FS_ATTRIBUTE_INFORMATION:
+		case FS_VOLUME_INFORMATION:
 		case FS_DEVICE_INFORMATION:
 		case FS_SIZE_INFORMATION:
 		case FS_FULL_SIZE_INFORMATION:
@@ -1066,6 +1068,7 @@ static size_t smb2_query_info_rsp_bound(const struct smb_version_values *vals,
 	case FILE_BASIC_INFORMATION:
 	case FILE_STANDARD_INFORMATION:
 	case FILE_ALIGNMENT_INFORMATION:
+	case FILE_ALTERNATE_NAME_INFORMATION:
 	case FILE_INTERNAL_INFORMATION:
 	case FILE_NETWORK_OPEN_INFORMATION:
 	case FILE_EA_INFORMATION:
-- 
2.54.0

