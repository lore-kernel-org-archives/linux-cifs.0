Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.88
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796713332;
	b=x2qa0j92DR8YmCH/rqdhfOf6XzOMUit8EUptgKeCRDbMgjCUY8fADjOxstDQJrWmQXCd
	 IIKlx7HAqGNtIxFXgKgjsp7mZpyr7mxOY6CNqbciwru3dHuYHAn1/wP1HYFvdxdPu76Tt
	 m3EpF3hB1YHYEfB1fe647LsOWhUBgyyhWgyzYlHsIP+8krIwDbVrvIbIPGUAptH3xnKDJ
	 qP6Qbc6ciZXMenqMjlrnttsXaI4FsbLD8ZsaKlMqCeAsqyA6jULUlFgThq/H2wicJC2LT
	 oNp7RnS680Phz10NI/097a05o1Pk/ZZr7GqbGgmty97rV8geOsEiBaUQfeugE7ITlsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796713332;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=TqolQfRSclPVKZz/nSqiu4iQqVT6PUQehOkJ+kbYP9M=;
	b=v371BHcig/95sj89qt9HBUyVeLy1+rzf7ibdvJ+Ryh2iqfwcQhDlvLhB7ebIpvMf4MzP
	 CCrYl5eEAVV30btY4nAfTxMicQx8i21Jku1+0uNwpmze9Zti8Iiv/0MvA9dsVlr7fL1vo
	 HQYuMarP6NmBUQVoZ/BPgJvoLILQpOWHaQ7VqVBYds8ZJAw7EbsNqtFNL3TvFv7BgkdQQ
	 GT3E+h4Dx9+SLoEl7j1clQKACkiZN2xhgvc4QYRpl19Kaw4UwLFSbSzTBNcdp3oTeOkMj
	 e5zG0V7zml/8OEEEc8njwNB48vGrlsRNJNuXFnmTmBlxLtyfrMcvmizOfh98dZF+yQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=fbfvLOfY;
	arc=none smtp.remote-ip=91.218.175.88
Received: from mta0.migadu.com (out-88.mta0.migadu.com [91.218.175.88])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEBCF606A33A
	for <linux-cifs@vger.kernel.org>; Tue,  8 Dec 2026 07:02:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AEBCF606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=fbfvLOfY
X-Envelope-To: linux-cifs@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=47oB3JzHhZ4WCqpBuNFpudgPTRtT+rxV/pnVhmjl7zs=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796713329; v=1; x=1797318129;
 b=fbfvLOfYxiv6Oqg7OAXjNTSGBhZgVeHHUMXPbrEm4jMJq+vqXkn9NUS9skMe+AIkjJXdZyqm
 XnrrgBDp1gdQX2XnSaWqBJM+tAVsJ4Yv+ZATVks41m8bt+P491rPQZpC5105k/B4xneY6edSkHo
 HCXwfosYhAxGGjtiMrT7+7Pc=
X-Envelope-To: linux-cifs@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 44dbc830739f680d;
	Tue, 08 Dec 2026 07:02:09 +0000
X-Mizu-Trace-ID: 44dbc830739f680d
X-Migadu-Flow: FLOW_OUT
From: Huiwen He <huiwen.he@linux.dev>
To: linkinjeon@kernel.org
Cc: linux-cifs@vger.kernel.org,
	senozhatsky@chromium.org,
	tom@talpey.com,
	chenxiaosong@chenxiaosong.com
Subject: [PATCH 0/3] ksmbd: use smaller reply buffers for metadata operations
Date: Tue,  8 Dec 2026 15:00:56 +0800
Message-ID: <20261208070059.3814645-1-huiwen.he@linux.dev>
X-Mailer: git-send-email 2.43.0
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

From: Huiwen He <hehuiwen@kylinos.cn>

This series fixes a failure when ksmbd returns a long pathname and
reduces reply buffer allocations for common SMB metadata operations.

Patch 1 fixes standalone SMB3 POSIX file queries that fail when the
pathname exceeds the inline buffer. If the client provides enough
space, ksmbd sends the pathname in a separate I/O vector.

Patch 2 sizes reply buffers for short compounds made up of CREATE,
SET_INFO and CLOSE. On a 2,388-file tree, tar extraction took 34%
less time and recursive removal took 64% less time.

Patch 3 extends this sizing to file information queries. After a fresh
mount, rsync scanned the unchanged tree in 0.425 s, down from 2.625 s,
with a 4-vCPU client VM and a 128-CPU Xeon server.

Thanks,
Huiwen

Huiwen He (3):
  ksmbd: return long pathnames in standalone POSIX file queries
  ksmbd: shrink reply buffers for CREATE, SET_INFO and CLOSE compounds
  ksmbd: shrink reply buffers for FILE_ALL_INFORMATION and POSIX queries

 fs/smb/server/smb2pdu.c | 199 ++++++++++++++++++++++++++++++++--------
 1 file changed, 159 insertions(+), 40 deletions(-)


base-commit: 43dc36660aff09d415b2949d3498c94763798b21
-- 
2.43.0

