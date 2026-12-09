Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796799702;
	b=UxBLsh7eUd+WH96X5Ffk6a08TVF5DpIpdoU9lFCJq9Fuv297n6T67cKvVu7D1l0gnd8X
	 vFCS23e75ChfG+8COrpAlIXMt9H9eoztiZVX59pfEwBDLuV4FtbauiuIlEjWbcEAPJdSu
	 28b2fCk1nRgHsm4CO3CWWdqLqmGq3gdkVUixsifl7IJ4Hw00b9cN/mZwQQZMEww7J9n+t
	 X54IXYg3GrcFWwyr+bpIjlynJuG7ievIamon3MOb3Au7JhFxNDonXCu7HpEY/LVYsWNDB
	 BfFJWMKj8K0dA+iQvFKQ8UJ0xm/zp9BQAW1hGmNsxEgncldbBzgSfxA8eNdJ7oji1Jw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796799702;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=GjXjt8KDIh3i5ZgrtWIHbqRaFH2vLs78rpmzpp4WoPI=;
	b=RCa0TiMgsosq4Dzm+HYYbQqNRrMIO/YC7GlwNvMc28tc6y0QzsoBq69PISRP8G3ueBBU
	 +Zf+93BsjVd1HbZjKilWTCVxuAVP58hM1KYkK9OMvFToNRsNaog3rAh1r2cjNHzEv+Xn3
	 jBlL3RA7phlCzzCa+4VQv8IKSf3sif8BSzfSv72kqBKtAbLGICeDkSL6T+yTe1ibfiODM
	 xuUVKfhlx/siNPewRB3oeaFUpxBEH3xVhulPI1FVfCLtJPIyX3CXlT50PgzyQ0plANpKj
	 naAQq+hEAtKAUJB6MbKqN05UO/4DTSpz/oTiKMsPv84uZlLwEKAPO8DHXyt1mJJ629g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="D3i9b3/R";
	arc=none smtp.remote-ip=95.215.58.35
Received: from mta1.migadu.com (out-35.mta1.migadu.com [95.215.58.35])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0A4E606A69F
	for <linux-cifs@vger.kernel.org>; Wed,  9 Dec 2026 07:01:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0A4E606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=D3i9b3/R
X-Envelope-To: linux-cifs@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=Z0U8OETdah3VGP4SLXJ5VAA1MzgstKRT9iz0r8ahI4Q=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796799699; v=1; x=1797404499;
 b=D3i9b3/Ryg+maQbTvqsl09GA4dmFQEAV3momRmhDQVOBKWRwwiAubpr0+oAc7QXgO+3CSuFg
 txh90Ez7OI/AAgpk8oEoVU/G70fNrAJBRA6Makla42smPuo2X1kiRO94cpm8oqI2MY7AUMOpamd
 cGC1M3IqtW8YEtMK2nB2xDo8=
X-Envelope-To: linux-cifs@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 912aa7c8548357f7;
	Wed, 09 Dec 2026 07:01:39 +0000
X-Mizu-Trace-ID: 912aa7c8548357f7
X-Migadu-Flow: FLOW_OUT
From: Huiwen He <huiwen.he@linux.dev>
To: linkinjeon@kernel.org
Cc: linux-cifs@vger.kernel.org,
	senozhatsky@chromium.org,
	tom@talpey.com,
	chenxiaosong@chenxiaosong.com
Subject: [PATCH v2 0/3] ksmbd: use smaller reply buffers for metadata operations
Date: Wed,  9 Dec 2026 15:01:32 +0800
Message-ID: <20261209070135.4131681-1-huiwen.he@linux.dev>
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

This series reduces reply buffer allocations for common SMB metadata
operations.

Since v1 [1], patch 3 also caps the space reserved for POSIX query data
in compound replies at the client's OutputBufferLength, as suggested by
ChenXiaoSong.

[1] https://lore.kernel.org/linux-cifs/20261208070059.3814645-1-huiwen.he@linux.dev/

Thanks,
Huiwen

Huiwen He (3):
  ksmbd: return long pathnames in standalone POSIX file queries
  ksmbd: shrink reply buffers for CREATE, SET_INFO and CLOSE compounds
  ksmbd: shrink reply buffers for FILE_ALL_INFORMATION and POSIX queries

 fs/smb/server/smb2pdu.c | 208 ++++++++++++++++++++++++++++++++--------
 1 file changed, 168 insertions(+), 40 deletions(-)


base-commit: 43dc36660aff09d415b2949d3498c94763798b21
-- 
2.43.0

