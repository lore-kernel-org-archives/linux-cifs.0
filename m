Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=144.76.82.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797017981;
	b=BZtZpbaD9TDlOQCv101NlNG1BwKFaO3CwNm3j7dspb1RpLJE8930TvQCES8z1ntMZvkE
	 Xm9xbj/jhpx7RoRx0yaG+8qiw28gKf59/abB6n6k/0/90sh9stZCe04Rkf7+saMbojf1b
	 Zf9pLd3r0D7YcBe7kVBJsxL6FcuUpqFmdc5C4TgWUAqpHFnczSMnrP+z5Lzv8kmzCMadW
	 Rxa7bfzUmS+TZXJJLm2y84iydeKa1S04HdswHBdisr8O18gGJyJY3Mk1aSXQu3sshA5NW
	 IcKVs3KLBMYyLKxJb994ci1bhH0y1deZgalbMp6Skd4FH3He+fFmZEDAmwjESimW7sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797017981;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=OANm/jpyCSlaQq0Vjh8pnKgr0DrDR8D0P9KUJRKYd+Q=;
	b=Cmt+X35xjZPSzqenbh67/u3vHIb1YRoM6o5mM49p88Gm8wZoDFBX/+bbVv+sICQ8Duff
	 B5xFeX4M+XhC1FkFwCSRayGs6udvnG83eTfa2qyoJ67/k5F7HuGPkKgvXayV9dvJwFf/L
	 w5rVi6NpnEogcLzUDVyy3dRODCavftwAPApOep8zMAbmdm0CRfsO7JbKs2BeNQRznM1Qw
	 ddP4awZz8ZXNfUdnhMfJbFTumwmX09fVi0f5yerKZEZTrsAkfxJSdc1V1abwvAWa8J2us
	 22Ougz8JIpYQgHiz96ppVzeuhsIdsHHt0CP2sSPSijfwh9qEX+UOXEB9fALbo+QRtpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samba.org;
	spf=pass smtp.mailfrom=samba.org;
	dkim=pass header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=lxdXF52P;
	arc=none smtp.remote-ip=144.76.82.148
Received: from hr2.samba.org (hr2.samba.org [144.76.82.148])
	(using TLSv1.3 with cipher TLS_CHACHA20_POLY1305_SHA256 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EC9F606A329;
	Fri, 11 Dec 2026 19:39:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5EC9F606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=samba.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samba.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (3072-bit key) header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=lxdXF52P
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=samba.org;
	s=42; h=Message-ID:Date:Cc:To:From;
	bh=OANm/jpyCSlaQq0Vjh8pnKgr0DrDR8D0P9KUJRKYd+Q=; b=lxdXF52PHE3K8rewrzLnFxDev2
	u9ix+G0aJhS/6AFQOMMIzT/fGts3k+kEeBsSW7lFJd4q+TD1yMX72ubcL6F2YDagfSFGfUd18FksA
	YuZYtH/RuUPUIl1woz2WJ3nH0FuExmYNxyiVSTH+IbaxN8I4VNm3YiEgBHKTWeXnldw4j6dscsBeD
	IgBJmUI1bsuQJiemIkAjvwSGDqeqEkAG5bJd0DLnj/wjIDK6+kw+GrCDWqXxKC0VU3TYfrLihR3be
	M1QqNzwa9u3XUXHNRKNyr5t/6PEaiTeoAvSrLLeP3d/cDiHfQ2BAinReqkqSBmIesG8XxJ8YJFdO9
	Vn5Jew9K9YKDkDgUOoRMBUMt34uZ7C6mBqsLX77HT7mBBGk61LA237vuN7zB4oGbFCBJRU20QXAka
	Tp40BIkbLiuvMVWnGTLGrnc94qL6kQayNyVCzciHrSI+QZlLPAhYRNvU9vkXw9F/f9lN464fgHhYz
	b9w6jeHcV/5rp588JWzK3JEV;
Received: from [127.0.0.2] (localhost [127.0.0.1])
	by hr2.samba.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__ECDSA_SECP256R1_SHA256__CHACHA20_POLY1305:256)
	(Exim)
	id 1xc6Ss-00000002HoG-1WqL;
	Fri, 11 Dec 2026 19:39:34 +0000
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
Subject: [PATCH v7 11/19] smb: smbdirect: fail a connect from another address family
Date: Fri, 11 Dec 2026 20:38:09 +0100
Message-ID: <715a31b9acf17b009e78aeb99b6ffd2660510a0a.1797017646.git.metze@samba.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1797017646.git.metze@samba.org>
References: <cover.1797017646.git.metze@samba.org>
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

