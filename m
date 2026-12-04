Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=144.76.82.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796391288;
	b=HhNKzpMXaOjQx65mHTwMqITzoezhuPwQAGJdI/2Lt3/n8ECYn2BCnZ9B18MMHJm2tiIQ
	 Hltpo7bHLB+6xQfAkX8xWfwaa/rxrszsVcFa5hDJ8nSIyxoKtv+QPsMRlD6Ri1MKsTM4s
	 vQlfJqGtW4LQaSRLzx/dIdi2aEPcacgYpYPgwWPCRikiuW3WAw3uYY778ug5RCZiApYTf
	 vHzrkU0IJLHA4lzGi2cCpHa7svDI9VlZkO2Aj30cBHzEbxC9oE76p+d+GWe1AG4dCv5ui
	 u6LonHPHxW5WamAZekY/nCokDw6P/XjXg8av6ezY/D/FpKFhbrR0Z5yhFouMG7uniNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796391288;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3Vzb89+KO6bU7gjwfME0y5A+Npd4q45Qkru1C/mJwMU=;
	b=VdOBDHTEY0qxoXTuLXq80yzBYu3hirira7/8QtlU7m729udZmpcPa+BZRo0B6CHILGt8
	 Sst1YjdkfMqs/HoUhEFKWieOjLeNflqqNNAecCCjcFrrmshjDL/ihlXWW0FqcURwQJRVT
	 Ch5YXdvIg/twx5sw1XAmLPqa1qLj9Zn+ok1MdilYpTb4JIyS9lvC25l081QyHeYJpYvCZ
	 GhJYBTaPYuPb2GpJr3riqA46GJcxoUM79paeFqpSxdpTMy6OGeb6r3MfW23kMiXGwTwpn
	 yNR7ifaPXmbYpIrDkHkkFa1ya4cKg2C+e6zz/6ufGfoJOAUQkIQxfV/g5uekgG+yfBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samba.org;
	spf=pass smtp.mailfrom=samba.org;
	dkim=pass header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=y1fdgRkJ;
	arc=none smtp.remote-ip=144.76.82.148
Received: from hr2.samba.org (hr2.samba.org [144.76.82.148])
	(using TLSv1.3 with cipher TLS_CHACHA20_POLY1305_SHA256 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8172F606A322;
	Fri,  4 Dec 2026 13:34:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8172F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=samba.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samba.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (3072-bit key) header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=y1fdgRkJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=samba.org;
	s=42; h=Message-ID:Date:Cc:To:From;
	bh=3Vzb89+KO6bU7gjwfME0y5A+Npd4q45Qkru1C/mJwMU=; b=y1fdgRkJN46uSJ1E1bBkP7pYHg
	mekGTLuhmxuzK6g+OV3O/CB+Gwv3botQXfTDBTDBFtOK198DXPyq/HYkYM1rmRcyI1xkax5KqrUic
	wMCTU+8JOa1EA9zHP2MIqxX/DbS8OqXuxuQYmqxYKs+IK+cprVmvKFrU2eS+m4FW7d81bJg1dMpDN
	+v43DnVGzfCJAnFCfszK3X4URjyZuwsOXOR6nuo9RIxcf6IH+CT+I8S/J9w3JjLA/+Sng/A8IIAtt
	IUK3/JSHQ2AdpARAAFagtmYP+sRrkxahX3Q7Wl2ocmU/ChnZUzPZSBdbryuVrzwpCks2munj0AEA7
	VikiqFajk843VHHmbO2PFs6efOy9oQZIKmXdZUDCBDDwXhw8os3yomNDNfNnEgwCH8bSOZOO9sUsz
	F4fyXvI3DHaZg8SqQtWC5YwRYnekXR5ljzsbr6cOti9JTvutWxbg62oOwbdew2VOMoXNLUDMyHyvc
	bcFJSD8R4YBF3LIkjewYHV1K;
Received: from [127.0.0.2] (localhost [127.0.0.1])
	by hr2.samba.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__ECDSA_SECP256R1_SHA256__CHACHA20_POLY1305:256)
	(Exim)
	id 1xZTQx-00000000IEx-1SYb;
	Fri, 04 Dec 2026 13:34:43 +0000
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
Subject: [PATCH v2 10/12] smb: smbdirect: fail a connect from another address family
Date: Fri,  4 Dec 2026 14:33:35 +0100
Message-ID: <ba17a9db1a365bb2ba859f19b4780b648104e752.1796391093.git.metze@samba.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1796391093.git.metze@samba.org>
References: <cover.1796391093.git.metze@samba.org>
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
srcaddr= mount option, and so carries its Fixes tag.

Fixes: 2f8946464b11 ("CIFS: SMBD: Upper layer connects to SMBDirect session")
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
index 0d02f03063ac..ef03b70836ab 100644
--- a/fs/smb/smbdirect/connect.c
+++ b/fs/smb/smbdirect/connect.c
@@ -42,6 +42,13 @@ int smbdirect_connect(struct smbdirect_socket *sc, const struct sockaddr *dst)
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

