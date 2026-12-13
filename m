Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797150886;
	b=LkLhvyRiispnxgkxwffiBk0gYw0YIjEOhRCP8fJVPtTFwwfbVgptLPJMx30/Oc6sydbE
	 0gFwZ32vbx2itSrtqH7Pa0sVFID84i/FFptDc87WVGiU+7SxJV0c98dn7rT+POxu50zD9
	 u7ednhfYwqL0AadT3xiaMmvGnOYtHHb2u5PpPi/M/7MunxT0J354MJVH9wcfCqWTe9Tc5
	 NxWFuIC+iW8862TflDKGZSGwt12hDICL76Sxyb3kHTIOEDXk0v0LrAexD56BAO9OHrl/j
	 eThZ2MUrlWFbYw3hh6D3XfRKjJd+Yzb8WTKVzH76RqjoPAaQkhO3NC2knLYvP2Fo3sQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797150886;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=cYHqPFrXDsawsIvRG4SR1s2TYADLO57Gh04EUKmibpE=;
	b=HtQEmr3nmjqJT1OyeW6zfMR5eZzp+jTVVc3hjbZqURbVaqCPuPT52AiAjNQDs2IZ87ls
	 T6gw8E/SKCHMD5nZEw3zxlqzDumFD/x4r1ZX/UphTAgCnR0+QQKnKFcRqsKSnQF7j+g0Y
	 oQ6pjWsyD5SLnU3AKYSOZJj9/XVsC/74kn/Ud6KsxXhVGSMDHsX6uPAeiMHesmxKCU4R1
	 fJa5/aFlUA9y9wQPyiyxtsfcBrq2aWQf4s23yk4QvX0GYU6sUCQR2NJ0sTVnp8ySt1OmB
	 A3YlmOlmwmtlX0ddKxTrqyqL9pkxHI89X1oOn4klaCf1WFz/K4cim3TYfaE9F/AWp4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chenxiaosong.com;
	spf=pass smtp.mailfrom=chenxiaosong.com;
	dkim=pass header.d=chenxiaosong.com header.i=@chenxiaosong.com header.a=rsa-sha256 header.s=key1 header.b=GqtgbhLh;
	arc=none smtp.remote-ip=95.215.58.101
Received: from mta1.migadu.com (out-101.mta1.migadu.com [95.215.58.101])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEEC4606A6BF
	for <linux-cifs@vger.kernel.org>; Sun, 13 Dec 2026 08:34:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DEEC4606A6BF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chenxiaosong.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chenxiaosong.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=chenxiaosong.com header.i=@chenxiaosong.com header.a=rsa-sha256 header.s=key1 header.b=GqtgbhLh
X-Envelope-To: linux-cifs@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=iBgnpmZWgA9KXj2sstDpwEF0kNogAEBuIasdEj7wPT8=;
 c=simple/simple; d=chenxiaosong.com;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797150882; v=1; x=1797755682;
 b=GqtgbhLhinES/Lh7Mk6gni3/ihPFyRVqbHa27R4D85Dc1oSRjmZHi4XXJ5Ou6OA2Lf0+Kdhq
 yUNgsk/0oEfBMuJGgE14tvMYqdhzC5UVYpiMttRZUHasTr5ghlSgx4aJm/CmyRjoN+1sQj4h/D4
 UbxM5Rv31QtJO9r4TQSv/1krfOXRfu4GJNwkfNYzfz36VEAvPftu62e6NNYeL9z5mO72ipMgfT2
 NwU3cnakHGwaiC7ue6vZJifT0MzU6Uk3haQV0ZT/8Cv5j8W1GnGKmXaWvOh03kTR7UWCIJ31g2J
 eNcJwCUE+t4uwUgIwdOLnj/ivCHGFnVa2Hp+hJvjSykWw==
X-Envelope-To: linux-cifs@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 641fe2147147cbca;
	Sun, 13 Dec 2026 08:34:42 +0000
X-Mizu-Trace-ID: 641fe2147147cbca
X-Migadu-Flow: FLOW_OUT
From: ChenXiaoSong <chenxiaosong@chenxiaosong.com>
To: linkinjeon@kernel.org,
	tom@talpey.com,
	senozhatsky@chromium.org,
	chenxiaosong@chenxiaosong.com
Cc: linux-cifs@vger.kernel.org,
	ChenXiaoSong <chenxiaosong@kylinos.cn>
Subject: [RFC PATCH 0/5] smb/server: avoid oversized SMB2 reply buffers
Date: Sun, 13 Dec 2026 08:34:19 +0000
Message-ID: <20261213083424.422715-1-chenxiaosong@chenxiaosong.com>
X-Mailer: git-send-email 2.55.0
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

By reducing reply buffer allocations, we can reduce elapsed time in certain scenarios.
The detailed test results can be found in the commit message of each patch.

I am still analyzing in detail whether these patches could cause problems in other scenarios,
but in the meantime, I would be happy to hear what others on the mailing list think.

ChenXiaoSong (5):
  smb/server: size directory replies by the requested output length
  smb/server: use a small reply buffer for standalone security queries
  smb/server: use small reply buffers for fixed-size FSCTLs
  smb/server: limit stream information replies to the requested length
  smb/server: bound compound reply space for short reads

 fs/smb/server/smb2pdu.c | 84 ++++++++++++++++++++++++++++++++++-------
 1 file changed, 70 insertions(+), 14 deletions(-)

-- 
2.55.0

