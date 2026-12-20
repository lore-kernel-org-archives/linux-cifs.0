Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.162
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797756171;
	b=dBZjwTn3gWkB74jYPKvQ7EMx44n2yum/baprKbYJkCnrcnyJ8UtB1GPqNg+K2chFUulM
	 s6OGauKkOT/9d51KYDhNucpVfOZkLCbgemp1cbBTl2gYOpaqpxhqsFA2VVQ5OkG/RhE7/
	 9nHjWFAZIY/Xe8O2qJ3jDkus+IInt9A3Je/2yrictMMnDhRk/Uadi//FnHySXLmTkm30L
	 fyNfVJyFM/2P8BdRtwUlge9qLWS+5FD5JJL8eTyyCr6zJXDk3Y4SJ1BWCW0a3VH19f/DB
	 pRjZyO/xpBvvtigYzCDOlo/MXrhpUHq0yjLGZNj/SJngwz0xA1om0P6mG/U9FNMp56g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797756171;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=fr8TbAhyXPlSVxr5Luzy0X0C4G7cTDRyux7Za3dU/8I=;
	b=xiZED/2GpcVkD3OtehE4NAK17xTjH3ryqvlWvGIYXEbyRzowcUa0V5NTo1Kf9XJD0gi8
	 RoUF6fbI/7xV4dXc+Vf8Tx7/1qCiF81oZ9EvzL8gxn//4De+6tojUr7KSaJCKjxvZtHEI
	 K4tWX08zKBtL+NhLt2U25rWQQ+UTFVWLPcMKgadtB2DJXB7HyvfiqbGY2qVR+FdX9vecf
	 PAnikMIaTnvQ53K/bn10abF+sSl0aId5OBcW+zH3PWXUUcePL9tpmz6LM0OkbMGHSRvYT
	 zw/Qd/CDnw9rGYU5IHKVF+oKRVFG5cgq4vvLsv4x8obpLEEOOnmkc9BC8c3/gUCInPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chenxiaosong.com;
	spf=pass smtp.mailfrom=chenxiaosong.com;
	dkim=pass header.d=chenxiaosong.com header.i=@chenxiaosong.com header.a=rsa-sha256 header.s=key1 header.b=lRl+K9hx;
	arc=none smtp.remote-ip=91.218.175.162
Received: from mta0.migadu.com (out-162.mta0.migadu.com [91.218.175.162])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10CAB606A31A
	for <linux-cifs@vger.kernel.org>; Sun, 20 Dec 2026 08:42:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10CAB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chenxiaosong.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chenxiaosong.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=chenxiaosong.com header.i=@chenxiaosong.com header.a=rsa-sha256 header.s=key1 header.b=lRl+K9hx
X-Envelope-To: linux-cifs@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=Y8l7Gz3zNlwQIOpnBeJC6/OCfWM2smt5HheLWJjlB5k=;
 c=simple/simple; d=chenxiaosong.com;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797756167; v=1; x=1798360967;
 b=lRl+K9hxzU555YIBnD1lUyJ/8mzcIKgVhQCfd8HHNcGqOHaoTpVZZkNtVd/G0FABtt9Le1kA
 JxZ4RQ71YlTeOiDt5x4qrH/5N5EQChv9DLjXawSlYZRHyC7MqQ0nUITr2+hYzQGZSjVVLut0qjo
 Eg2oJX77/2lbzjXLHzg80MG4/17ijw+pUL+OQPUl2sTRNpFeEXzYlOnKmOcha8/+UlfmIq8oDE7
 7wu8wdPPO33s0XtL6EQcnkldmU8InHNtE+9NZShFtpOzOMt6KtHsZGgv5SxE2Pm8GSGN2zLrelH
 6+XGKgC7pK50cq6Cxcts7IXOvRwH/cT5qtQS1uqwIxZLA==
X-Envelope-To: linux-cifs@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id e89e38f0f63809a1;
	Sun, 20 Dec 2026 08:42:47 +0000
X-Mizu-Trace-ID: e89e38f0f63809a1
X-Migadu-Flow: FLOW_OUT
From: ChenXiaoSong <chenxiaosong@chenxiaosong.com>
To: linkinjeon@kernel.org,
	pc@manguebit.org,
	ronniesahlberg@gmail.com,
	sprasad@microsoft.com,
	tom@talpey.com,
	bharathsm@microsoft.com,
	metze@samba.org,
	chenxiaosong@chenxiaosong.com
Cc: linux-cifs@vger.kernel.org,
	ChenXiaoSong <chenxiaosong@kylinos.cn>
Subject: [RFC PATCH v2 0/2] smb/client: fix tcon lifetime and speed up cached readdir
Date: Sun, 20 Dec 2026 08:42:39 +0000
Message-ID: <20261220084241.817091-1-chenxiaosong@chenxiaosong.com>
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
  - Patch #01: split the tlink lifetime fix into a separate patch.
  - Patch #02: replace the shared resume pointer with a read-only sparse index to avoid interference between readers at different directory offsets.
RFCv1: https://lore.kernel.org/linux-cifs/20261219174903.707986-1-chenxiaosong@chenxiaosong.com/

ChenXiaoSong (2):
  smb/client: keep the tcon alive in cifs_readdir()
  smb/client: resume cached directory scans without serializing readers

 fs/smb/client/cached_dir.c |   4 +-
 fs/smb/client/cached_dir.h |   1 +
 fs/smb/client/readdir.c    | 110 ++++++++++++++++++++++++++++++-------
 3 files changed, 93 insertions(+), 22 deletions(-)

-- 
2.56.1

