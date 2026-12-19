Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.213
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797662067;
	b=WxJ/+3wYAR1l+b+k6rqmz1H8NqhBD2Yo3Wubq2MNJWAu//4pe7CP4pN5L/Iy5/hgrLpO
	 RluuP/V0resZrTp7E3IScPioM/84g5ToLLIL23WcKD+LcYeS/E0v0le118a5gANF5ecYJ
	 S2ZaBAznLCtHGTmuVhdJ2tnqbIQ78oBABsjwi2PtVky/JKBS6+Nba2aago+dYXQQboI2Q
	 okBgqaiUIipbIulYPacHM1B9LSLw+fVY6HzRWB8EqSsGnqg1J1q9GLgG+q3Mlbvtt4reP
	 5emgtT4ptYu8FSlNDEvt8SP9Qu+bZ3Xn8+I5oRVJ/q5OTijhssuOPxcTVs941w5l4mw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797662067;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=mKyGr3FnR4Crr5vioyEyXAM06hi1ESwb6wcqqrGkeuk=;
	b=eaXD7Ll522JOI/i347eiFBeNi9sNCwcBhzSNTt2WeMMOnv1f01DfYluxa+TXFAP0O1Xj
	 aXHXpkcS+XLIQ0o+sI755+g6rkb5xMKXH2rrO7wmubDk3wot9VdprwBd0+vTPDeDZZHkn
	 1KzNIW+MjEkopltaBZgdvpQQqvZT3Y8lM7B5xd6D9/ypOXbAlmNgE8xcNamv6GWP83PGt
	 wg0zYNWDZ49TvCygcMSPjwjQpp9H49SJDSvRi/Kr28zIeHMC7vETK9VN07LqfNXaPLl6G
	 NAhgnGGU6IWMLi5rWC5feoEBRCpAV+GyRKGcY5gM07I6imk1F60ZmoWiCaqaIagI/7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chenxiaosong.com;
	spf=pass smtp.mailfrom=chenxiaosong.com;
	dkim=pass header.d=chenxiaosong.com header.i=@chenxiaosong.com header.a=rsa-sha256 header.s=key1 header.b="viYl/Boz";
	arc=none smtp.remote-ip=95.215.58.213
Received: from mta1.migadu.com (out-213.mta1.migadu.com [95.215.58.213])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 162BB606A32D
	for <linux-cifs@vger.kernel.org>; Sat, 19 Dec 2026 06:34:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 162BB606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chenxiaosong.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chenxiaosong.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=chenxiaosong.com header.i=@chenxiaosong.com header.a=rsa-sha256 header.s=key1 header.b=viYl/Boz
X-Envelope-To: linux-cifs@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=G7N3yE6mOZo/slR03Mh7vL+KB8DAXv7l3GKqX8jTDO8=;
 c=simple/simple; d=chenxiaosong.com;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797662063; v=1; x=1798266863;
 b=viYl/BozNDqHXwqlejWFch0UhKBbU6gdroYpn+sND3e1nlu27SksvAMswGkno+a9rGbcimEI
 6U8Trs5C0gdBobXDpEmCNk4k2BOkx5gbWBdoqkasgqPWaG455jkmWYHrGnEMD8MFFM9cRKVh+gf
 8WgsFFjPGuzVJUzJ6DVwmMFBsy2neccqGcrZV1lDqoXAZVkVInNW7tWgO/xsMA70U8F/D+drfGF
 vEu4m/xfnTz26Dw6ZR+FfkMglmdnjw3uCt4XQ/SdAhm/LfwcZiyXaBdHgrAfP+eOyXjCObreS4g
 BQpbIrpLdRKkWiJuCmmscgISykXwKBw2aMUV9sBkSor3w==
X-Envelope-To: linux-cifs@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 4c63001842032efb;
	Sat, 19 Dec 2026 06:34:22 +0000
X-Mizu-Trace-ID: 4c63001842032efb
X-Migadu-Flow: FLOW_OUT
From: ChenXiaoSong <chenxiaosong@chenxiaosong.com>
To: linkinjeon@kernel.org,
	tom@talpey.com,
	senozhatsky@chromium.org,
	chenxiaosong@chenxiaosong.com
Cc: linux-cifs@vger.kernel.org,
	ChenXiaoSong <chenxiaosong@kylinos.cn>
Subject: [RFC PATCH v2 00/17] smb/server: optimize SMB2 reply buffer sizing
Date: Sat, 19 Dec 2026 06:33:51 +0000
Message-ID: <20261219063408.660226-1-chenxiaosong@chenxiaosong.com>
X-Mailer: git-send-email 2.56.1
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

RFCv1 -> RFCv2:
  - Add patch #04 for refactoring.
  - Add patches #07 ~ #17.
RFCv1: https://lore.kernel.org/linux-cifs/20261213083424.422715-1-chenxiaosong@chenxiaosong.com/

I will provide the test scripts and more detailed test results in the non-RFC version.

Maximum observed reduction in elapsed time per patch:

  # Workload                    Before (s)  After (s)  Reduction
 01 Directory traversal         34.158      16.173     52.65%
 02 Standalone security query   33.130      13.752     58.49%
 03 Fixed-size FSCTLs           33.514      13.930     58.43%
 05 Stream information          30.149      12.457     58.68%
 06 Compound short read         23.764      13.504     43.18%
 07 Compound write              52.845      23.266     55.97%
 08 IOCTL (seek and fiemap)     40.014      17.648     55.89%
 09 Extended attributes         37.627      15.247     59.48%
 10 Fixed-size QUERY_INFO       36.398      14.124     61.20%
 11 FS_ATTRIBUTE_INFORMATION    48.099      15.026     68.76%
 12 Normalized name             46.659      15.431     66.93%
 13 Compound security query     46.936      14.903     68.25%
 14 FLUSH + FLUSH               33.606      12.580     62.57%
 15 Unsupported FSCTL           49.029      15.099     69.20%
 16 5 x FILE_BASIC_INFORMATION  49.556      16.377     66.95%
 17 Unsupported QUERY_INFO      44.350      12.394     72.05%

ChenXiaoSong (15):
  smb/server: size directory replies by the requested output length
  smb/server: use a small reply buffer for standalone security queries
  smb/server: use small reply buffers for fixed-size FSCTLs
  smb/server: use smb2_rsp_bound() for standalone QUERY_INFO requests
  smb/server: limit stream information replies to the requested length
  smb/server: bound compound reply space for short reads
  smb/server: bound compound reply space for writes
  smb/server: bound variable IOCTL replies by MaxOutputResponse
  smb/server: bound extended attribute replies by OutputBufferLength
  smb/server: bound compound replies for fixed-size QUERY_INFO classes
  smb/server: use small compound replies for short name queries
  smb/server: bound normalized name replies by OutputBufferLength
  smb/server: bound compound replies for security queries
  smb/server: reserve small buffers for fixed-size replies in compounds
  smb/server: use small error replies for unsupported FSCTLs

Youling Tang (1):
  smb/server: shrink compound replies for unsupported QUERY_INFO classes

ZhangGuoDong (1):
  smb/server: size five-command compounds for reparse point queries

 fs/smb/server/smb2pdu.c | 320 +++++++++++++++++++++++++++++-----------
 1 file changed, 236 insertions(+), 84 deletions(-)

-- 
2.54.0

