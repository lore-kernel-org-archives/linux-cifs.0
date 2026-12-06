Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=144.76.82.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796592770;
	b=1z7Vj0QHVZj9hpCCz3wwWMBgOYi38NV/7pXV1cV/Z1CzdR/+7BL+1OQs9uhbXWS45DZt
	 nia2XU86FL20xNZJEU7LmQfxzwW4uzNx6K7uSMRung3OHNduVZEFwYJs7/Mgf4zdFaVyn
	 RDsizEPQJVrypJYSlVhkdjyOl6tlCOyNprX741o2i1zl25/J6ggAyoA8b292zKY4ZrzXa
	 sfA5fKYXdsa/yCdi2jfR3UUWupOFVfyRtqlqEA83hOYyfvQvqNAkaVIeE+51DLbXKij+M
	 xew72ZJ3LmhC8+qRa3PXNHss4GD0zYcDX+3CKfwMRWAsgIG2RZUnqDCOR1BndiCNHRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796592770;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=We0Vvnx6lvWszZvPcZmwTO4qzBjkEts0a6DkWS19HiQ=;
	b=voABJV7Uc0VeuevHL9Hsz3bBnYdKJGhm7WRy8zlkJCcSEISG2EZpH3Ivub86w3LdLvZY
	 NbO9vIIJEWW9jOU5yce7ivnSJRVI5kMlfgsitDjbm0LT9LwOuiUIq1wgTw9wRodU+c+91
	 4W2Nft8K6CvW4TN7OGhXDSvyCwLl1Buc7AgQaoIdWjKQRU25cLVN7XwIaxmPKVQohPxCF
	 OSdkD6DjwcuzOzl5NQ/v/6/1zfzDqhqo4no2JIhaKsYdEMHUGleMu2sjVzytnA2NRRTkL
	 BABNAcZ5oOWOi0k9/wbRFmaPuVs4X4pSYTzOjgI+3CKlmAHee4v9PcUIq/0di7CGBPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samba.org;
	spf=pass smtp.mailfrom=samba.org;
	dkim=pass header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=eo8NLCvY;
	arc=none smtp.remote-ip=144.76.82.148
Received: from hr2.samba.org (hr2.samba.org [144.76.82.148])
	(using TLSv1.3 with cipher TLS_CHACHA20_POLY1305_SHA256 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0924D606A337;
	Sun,  6 Dec 2026 21:32:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0924D606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=samba.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samba.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (3072-bit key) header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=eo8NLCvY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=samba.org;
	s=42; h=Message-ID:Date:Cc:To:From;
	bh=We0Vvnx6lvWszZvPcZmwTO4qzBjkEts0a6DkWS19HiQ=; b=eo8NLCvYIDbeH1nC/ud2XAg2Ov
	QXIHRsdOHFjb/oWJcbJUumUa5vUjOeplO0zCUru1JJO1VkJUYxLvNlcnAWawPEUDeKpw+pwL3wo1I
	XQw51WSeklkjd14vyx45FnotZi1bZpIXrKHs7qhrI7fTOGgB3afSzBXiZPmbscdBKU4iFasFS0Qic
	SAJ3eH47FJCoxVZdoaPWfMddVZd/zaR0ybCAP07/0DxbU5h6w1BBlVViHlFKVn0p0bozNu2p5itQ0
	nYR2Ym09eyI+praUt0Vz0Y1nOGfI5945vH+e7KD5SToio+iuqrCRZk95v/3iwTmyCIbOicj8ydFeJ
	irOaoRggKfSR8vcCYZHwNmG7bWinNYpaAStvanN4+ZIopi2xwWniNtfHYT2vjW/QhfcjtR9HOGcfd
	2mbi9FvY5d7ZJfN8mphDSw8m9G6gytTgrhvv9DQ9nJ0Kzw/0gEzURaEq+RULp3TQze454QlwfVqeq
	jpjWgE7BxuMjj4vCiUBbNQip;
Received: from [127.0.0.2] (localhost [127.0.0.1])
	by hr2.samba.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__ECDSA_SECP256R1_SHA256__CHACHA20_POLY1305:256)
	(Exim)
	id 1xaJqf-00000000qCr-1gUK;
	Sun, 06 Dec 2026 21:32:46 +0000
From: Stefan Metzmacher <metze@samba.org>
To: linux-cifs@vger.kernel.org,
	samba-technical@lists.samba.org
Cc: metze@samba.org,
	stable@vger.kernel.org,
	Namjae Jeon <linkinjeon@kernel.org>,
	Paulo Alcantara <pc@manguebit.org>,
	Ronnie Sahlberg <ronniesahlberg@gmail.com>,
	Shyam Prasad N <sprasad@microsoft.com>,
	Tom Talpey <tom@talpey.com>,
	Bharath SM <bharathsm@microsoft.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 10/14] smb: smbdirect: fail a connect from another address family
Date: Sun,  6 Dec 2026 22:31:29 +0100
Message-ID: <41497d8571b3829391ef8347c22f0e2d0867bd62.1796592506.git.metze@samba.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1796592506.git.metze@samba.org>
References: <cover.1796592506.git.metze@samba.org>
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

If the socket is bound to an address of another family than the
destination, rdma_resolve_addr() fails with -EINVAL. connect() of a
TCP socket fails with -EAFNOSUPPORT in that case, e.g. if the server
name resolves to an IPv6 address after a DNS change while the client
uses an IPv4 srcaddr=.

Check it in smbdirect_connect() and return -EAFNOSUPPORT, so that the
callers can handle it like for TCP. This is a prerequisite for the
next patch, which lets SMB Direct connections of cifs use the
srcaddr= mount option.

Fixes: d1f187656797 ("smb: smbdirect: introduce smbdirect_connect[_sync]()")
Cc: stable@vger.kernel.org
Cc: Namjae Jeon <linkinjeon@kernel.org>
Cc: Paulo Alcantara <pc@manguebit.org>
Cc: Ronnie Sahlberg <ronniesahlberg@gmail.com>
Cc: Shyam Prasad N <sprasad@microsoft.com>
Cc: Tom Talpey <tom@talpey.com>
Cc: Bharath SM <bharathsm@microsoft.com>
Cc: linux-cifs@vger.kernel.org
Cc: samba-technical@lists.samba.org
Cc: linux-kernel@vger.kernel.org
Signed-off-by: Stefan Metzmacher <metze@samba.org>
---
 fs/smb/smbdirect/connect.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/fs/smb/smbdirect/connect.c b/fs/smb/smbdirect/connect.c
index 5a95ee80e69d..e0cc0f5c4132 100644
--- a/fs/smb/smbdirect/connect.c
+++ b/fs/smb/smbdirect/connect.c
@@ -46,6 +46,13 @@ int smbdirect_connect(struct smbdirect_socket *sc, const struct sockaddr *dst)
 	if (src_addr.sa.sa_family != AF_UNSPEC)
 		src = &src_addr.sa;
 
+	/*
+	 * Like connect() of a socket bound to an address of another
+	 * family, rdma_resolve_addr() would fail with -EINVAL.
+	 */
+	if (src && src->sa_family != dst->sa_family)
+		return -EAFNOSUPPORT;
+
 	smbdirect_log_rdma_event(sc, SMBDIRECT_LOG_INFO,
 		"connect: src: %pISpsfc dst: %pISpsfc\n",
 		src, dst);
-- 
2.43.0

