Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=144.76.82.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796996486;
	b=vxkga5U1E2x9QyOR6TKvvTs1NtieAtQLXVC2b3+4R4wRlaYxsr8fTS+KvU12hSdr8/jX
	 tpYjK204kiHcayA6ge5YQkBKrC+8rSbly/LWlDOxKw0KYgeWgjaDb+osv2inrBzhIO1yW
	 SGfULXsC2zRh1651b5pgBZWX/JQz58pUxbGFxuI+GMg77iyqfrgSM7kSQ3f0uqWE8Ym0Q
	 4YuUzJn2TyE/m9LoJIMZAwKFkEfJJKOn24i7Mm1fxvgo6HeN7PwiEwQXswaI4fQIdw8RH
	 v61PDcn7PmLWfI/gO3HGK9cWQInhMU9ZV4fw6lubTRjwTMayVJcjWD9OgNuseyibVJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796996486;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=OANm/jpyCSlaQq0Vjh8pnKgr0DrDR8D0P9KUJRKYd+Q=;
	b=DgDA/DzG+9l0uugk1QaR9BRdjm46Mi2IXBqwH5nKt2bcNOKJVXtvW/rXRwZ7vcakvvsw
	 w2gyqU0dD42Z1lR/XLQW1gVcKjceCidD+6f122yscyrz7RFyicN5KepRzpgfTn1aBnSJ7
	 KGserdJTdC4ETCp8QekChcJ0nv5ujK5BInNSNkmKRx2BBPWL1ZbMMgmN7L9NrarmAUYzO
	 hSjxbcq104OdmTlWOLyNO2YD6vVtZF71KgH02wByro3jxihozl1mtHDKaYmVY0YX2JDms
	 ZoWqLJUEQHz3PeYipeMmwYocI9hTK1otnEv1lm/0xCnTQcMZTmAxx6Pt8BU40V25wNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samba.org;
	spf=pass smtp.mailfrom=samba.org;
	dkim=pass header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=TeCHZMaA;
	arc=none smtp.remote-ip=144.76.82.148
Received: from hr2.samba.org (hr2.samba.org [144.76.82.148])
	(using TLSv1.3 with cipher TLS_CHACHA20_POLY1305_SHA256 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E6C0606A684;
	Fri, 11 Dec 2026 13:41:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E6C0606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=samba.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samba.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (3072-bit key) header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=TeCHZMaA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=samba.org;
	s=42; h=Message-ID:Date:Cc:To:From;
	bh=OANm/jpyCSlaQq0Vjh8pnKgr0DrDR8D0P9KUJRKYd+Q=; b=TeCHZMaANd4Mgmeb6mbPXNUJat
	u5rCukJmSUPr7ukYe9eYAd4JWTHX3MTN1wpPpVl/B+O30VL2rIiakmB9CWmAt9tkAXG8proqX8NcN
	i2X2+tzC3PcXjW+XbyB2+/hSTz4xWod6rTwcW7RUfMwITVE9EpqYd/VQrBPFdIKXV7ZkTbdQwG/Ri
	fMlo7JdCV4q1u0SREjBl7W9lzhU4N94FzohAiNAQ8+x4MhMkISuonZKzMreFcos2D5vbX15mzHCcw
	aYJz3aVUKYNLHlC5VrLl4vuFG63H8gOrUKvPGDmwC5Hi6tqYuWo8xRgGHmgF7IPwZfB3+G/32uxZ+
	s7dWae1byxuwutXBIJlXYiiBnFmUTjNEJvrapMup4nQdVzj9Q4r7TQtGtkoSZ2V4j4RB4WAR1Fexw
	PjvW3rWZiZ4v6Kgoz9+RehCGBFUBAHYKhLyFu86dKbKX/dkkS2QNfo92DzXqIB6EhDsubigkRmYZ+
	mmlHQ5XLmRwHBeRU1VREryq7;
Received: from [127.0.0.2] (localhost [127.0.0.1])
	by hr2.samba.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__ECDSA_SECP256R1_SHA256__CHACHA20_POLY1305:256)
	(Exim)
	id 1xc0sA-00000002DV5-1G4k;
	Fri, 11 Dec 2026 13:41:19 +0000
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
Subject: [PATCH v6 11/18] smb: smbdirect: fail a connect from another address family
Date: Fri, 11 Dec 2026 14:39:47 +0100
Message-ID: <9e13fc9db82ec612d02d24266bf6e6d19e2f9466.1796995435.git.metze@samba.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1796995434.git.metze@samba.org>
References: <cover.1796995434.git.metze@samba.org>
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
index e7db80587e8d..e4f20f7b0cf3 100644
--- a/fs/smb/smbdirect/connect.c
+++ b/fs/smb/smbdirect/connect.c
@@ -45,6 +45,13 @@ int smbdirect_connect(struct smbdirect_socket *sc, const struct sockaddr *dst)
 	if (src_addr.sa.sa_family != AF_UNSPEC)
 		src = &src_addr.sa;
 
+	/*
+	 * Like connect() of a socket bound to an address of another
+	 * family, rdma_resolve_addr() would fail with -EINVAL.
+	 */
+	if (src && src->sa_family != dst->sa_family)
+		return -EAFNOSUPPORT;
+
 	ret = smbdirect_connect_setup_connection(sc);
 	if (ret)
 		return ret;
-- 
2.43.0

