Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.110
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797662158;
	b=jPtFvaOz2aB/9wymbrunP1N6KjHxtHkj0iHEBpEcevihsQiB7S674MU6W40gDEVg6zus
	 5mJc3NKQMD7Orvw+0eF3TAEgTSdS7hdpXfgaKk1+E1cIEXnq1ZYZvuWZjoiG85fnCnZUu
	 h2kTsyFR5yVh01jNcwxbShvb059qnL/AGLfpGY39MKa0tvLzQAPwUbfyNj907uFIuwdMD
	 DoHZXk6dpgZkT9FzlK0vHx+ce0PeJahUVynMeMptHtMUxPwBR34ElUBiL+WuuH7/Csgnf
	 2bD79zvWhCpNBaduJqgwj4k+ZW4CscPZqBZvkw0YhuxM3JgD/Uip6xAYlvxByqaDL6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797662158;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=HTwvlzX7DvC3SjvHN4ByoWJx/cf5hkgppmYyLKI811w=;
	b=160FT4yr16Dhi0BVTprGV1j9Gm8WkKPcKy7kTMsU3z6B1NfydB9zE0YzJHiD44ovX1Nc
	 CkVYbByZgkX3U1y4UOT6UCIMcAH2+ATqD13OhY65rNr9h3qKaIHqpFgIveq+xkwYytBGM
	 ZrvuCqU3m9a0UKrP2yYGg/CaddUardyljDwlyXVNF1TYY9VhAqi1vMY7kR5o322v0B9X6
	 5mndBuCRYqE7qaZoXBXM+zuVSVNreXGAIqBgPmU0/WznOYIYTnvi2locrAH/UowHiTRr6
	 QLR1OyKdHiXRESEtHbhPozrlqny2pAIx5ILyt/6zjlU9XH+C/3nI7+p8vE2PssRLBGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chenxiaosong.com;
	spf=pass smtp.mailfrom=chenxiaosong.com;
	dkim=pass header.d=chenxiaosong.com header.i=@chenxiaosong.com header.a=rsa-sha256 header.s=key1 header.b=mNj1AAnl;
	arc=none smtp.remote-ip=91.218.175.110
Received: from mta0.migadu.com (out-110.mta0.migadu.com [91.218.175.110])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B254606A333
	for <linux-cifs@vger.kernel.org>; Sat, 19 Dec 2026 06:35:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B254606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chenxiaosong.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chenxiaosong.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=chenxiaosong.com header.i=@chenxiaosong.com header.a=rsa-sha256 header.s=key1 header.b=mNj1AAnl
X-Envelope-To: linux-cifs@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=nxZGAubYCxbN9MZjUOFE+35lfiNqOP7Ln6ydR/EICKw=;
 c=simple/simple; d=chenxiaosong.com;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797662155; v=1; x=1798266955;
 b=mNj1AAnlTuZuM/+ykl1d5OI1Q+HfskakxZLxKws3GbQJCPJRH2hSptf+ktPEEajYXi0feUEI
 wxnz9Sz1URDsaprE3zk+LU00jo/N0ReYSB7o1NZ/V5PZelG+wIg7tjyjWFeN2jsig3Jmzx7UqQ7
 Lh2hN1i4P3Y+nG1SfTS7gxkurNcSkAK7QRw8NCzJmuNZDpI66bDBBPlWQfXTvg7s4x5lscrVmm/
 Kj8Uu/AjsrEv+ixd4qFC8TFx4fQnAEbGNNBta09FuOEgTCPEFWbhLtJlxv3nAbr1x/aIHAuHfXC
 mMgpGlHO4c4O0C4tPwD7mmFb1TH6KE1VczZ+yKiQoMOXA==
X-Envelope-To: linux-cifs@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 415cff85a6c787f1;
	Sat, 19 Dec 2026 06:35:55 +0000
X-Mizu-Trace-ID: 415cff85a6c787f1
X-Migadu-Flow: FLOW_OUT
From: ChenXiaoSong <chenxiaosong@chenxiaosong.com>
To: linkinjeon@kernel.org,
	tom@talpey.com,
	senozhatsky@chromium.org,
	chenxiaosong@chenxiaosong.com
Cc: linux-cifs@vger.kernel.org,
	ZhangGuoDong <zhangguodong@kylinos.cn>,
	ChenXiaoSong <chenxiaosong@kylinos.cn>
Subject: [RFC PATCH v2 16/17] smb/server: size five-command compounds for reparse point queries
Date: Sat, 19 Dec 2026 06:34:07 +0000
Message-ID: <20261219063408.660226-17-chenxiaosong@chenxiaosong.com>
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

From: ZhangGuoDong <zhangguodong@kylinos.cn>

Memory Savings:

  Request                       Before (B)  After (B)  Reduction
  Reparse point chain (16 KiB)  4,194,756   26,332     99.37%
  5 x FILE_BASIC_INFORMATION    4,194,756   2,244      99.95%

Key Test Steps:

  # Server (/tmp/s_test exported as "test" by ksmbd)
  f=/tmp/s_test/smb-compound-bench
  head -c 4096 /dev/zero | tr '\0' A | dd of="$f" conv=excl,fsync

  # Client (CPU 1, cifs.ko with compound-client.diff)
  opts=vers=3.1.1,username=root,actimeo=3600
  opts+=,nohandlecache,closetimeo=0,nosharesock
  for mode in nounix posix; do
      mount -t cifs "//$server_ip/test" /mnt -o "$opts,$mode"
      # 180,000 compounds of five FILE_BASIC_INFORMATION queries
      # 40-byte output limit per query
      C program: int fd = open("/mnt/smb-compound-bench", O_RDWR);
                 qi.flags = 0x4b534d40;
                 qi.info_type = 3;
                 ioctl(fd, CIFS_QUERY_INFO, &qi);
      umount /mnt
  done

Test Results (two 4-vCPU VMs):

  Mount   Before (s)  After (s)  Reduction
  nounix  49.556      16.377     66.95%
  posix   48.306      16.828     65.16%

Signed-off-by: ZhangGuoDong <zhangguodong@kylinos.cn>
Signed-off-by: ChenXiaoSong <chenxiaosong@kylinos.cn>
---
 fs/smb/server/smb2pdu.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
index 303f2f27f34b..df1ae45155ee 100644
--- a/fs/smb/server/smb2pdu.c
+++ b/fs/smb/server/smb2pdu.c
@@ -1001,8 +1001,8 @@ static void smb2_update_lock_sequence(struct ksmbd_work *work,
 #define SMB311_POSIX_QINFO_FIXED_SIZE \
 	(sizeof(struct smb311_posix_qinfo) + 32 + sizeof(__le32))
 
-/* Bound the sizing pass since dispatch also walks the compound. */
-#define KSMBD_COMPOUND_SCAN_LIMIT	4
+/* Cover CREATE, QUERY_INFO, GET_REPARSE_POINT, WSL EA query and CLOSE. */
+#define KSMBD_COMPOUND_SCAN_LIMIT	5
 
 static size_t smb2_ioctl_rsp_bound(const struct smb_version_values *vals,
 				   const struct smb2_ioctl_req *req)
-- 
2.54.0

