Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=144.76.82.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797417116;
	b=eFh/Za/6l+dqLQtN+4swgYAC4c7YLFkkDOXo8N0dpu1VU4X/aL3lA4recSOpacTYWO2A
	 OieTPf/wfjdnGkSFbkKggbd1Ytcf4yZC/f1ULovvJeNXc7bSrLBHlHnpr9sfEASRmpKu8
	 jwSvZD3fyjfsb5QVryB+7Ular+bbtOSymPpZNT2W+fNm5CDSimT3lnztGFb6O8FNUavjL
	 TIghLQnIl09HZzg753+Mb1j462JytTQHQI/7H7QM91xOcgMg0w7xQAdHOoRw4DNpEh/4x
	 W2oESjfLysjFwOpA7haMP5QAuADBlldLdGgS4nj++J3vEtvf/ATwD9NTNoEXLU4FBpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797417116;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=OANm/jpyCSlaQq0Vjh8pnKgr0DrDR8D0P9KUJRKYd+Q=;
	b=DQOKtnxxcqYNZD5i7wTj09016S0OLn5A88BG48oQNdIIJ/J1yCPA20Q21N4onzCRR9V1
	 2YqekYystVxZAj7muwTpHMo2zta3aq25TuPz0HpigoQaR+SBKd5CCDnF2r+RcnJqUNhaZ
	 DWKwNBdnm6Z7feLd2A29wJDyh1G1ysaw/QY4Sip1IYHZRPEtAEsQN54JjT+qmKtnZJxMg
	 dU4Hg1ZM1v/BMNgENDUnKnptqAfINBkAjHg3IcrtTaNuzdx/fsUV9s4xB4jeV8D7CaUIl
	 0qH5pWjEMX0k/Ke8KrmdOokXCghZixtI4amMwGdkJk+kkrhz/TUMe0svYKyhxbAfCvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samba.org;
	spf=pass smtp.mailfrom=samba.org;
	dkim=pass header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=fqA5n7iV;
	arc=none smtp.remote-ip=144.76.82.148
Received: from hr2.samba.org (hr2.samba.org [144.76.82.148])
	(using TLSv1.3 with cipher TLS_CHACHA20_POLY1305_SHA256 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18936606A334;
	Wed, 16 Dec 2026 10:31:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18936606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=samba.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samba.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (3072-bit key) header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=fqA5n7iV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=samba.org;
	s=42; h=Message-ID:Date:Cc:To:From;
	bh=OANm/jpyCSlaQq0Vjh8pnKgr0DrDR8D0P9KUJRKYd+Q=; b=fqA5n7iV2WVKEo9OqfG/yyArog
	4YBeOJqHBU3aKzRCjcv6hATHAD1UVfxGU2DPFK3MbtKg9hb5AUQ0DC8KZJLSs8/iRjtYQAEYUNJ9K
	qafDOFVSjn5UQZKcYOXSUCdsCCqsFs6kUeCTPed2tfiB/2vE7MbPI5q3FTBlKG6IBaCOLC72iaWkP
	53UVJXKNgNGnrJ2/Ok3SQDGCgbW1HN36+7ZggBeyz/AVIq4tRYRd37BmQ3NAXuu62Wj/EDu3sC+R+
	6i5NOrSvkFtY8fh5MBURS0Wi6PV5P4vIx+zGAEKnnx0vqAU0fuERhuAYEGZrgFcp3SsZ3LG3a/E2c
	W1yxEbNpEMwpB8yD8zZ/MKR7+KHWYrJwqhhy2GkSy62h6oHby+uCU66e2+zo0hv4fSFJyeofIbpsS
	hlrILFhTmHOAMRR21MsZCbowUg/WrbkBTvO1KjiqKLfluBzgaMXbIinCn+yYadvOmBrcl7bV51tZS
	vIb7w6GjxuVvwXNVcwiKWB8m;
Received: from [127.0.0.2] (localhost [127.0.0.1])
	by hr2.samba.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__ECDSA_SECP256R1_SHA256__CHACHA20_POLY1305:256)
	(Exim)
	id 1xdmIX-00000003Wl4-2oVD;
	Wed, 16 Dec 2026 10:31:50 +0000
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
Subject: [PATCH v8 13/23] smb: smbdirect: fail a connect from another address family
Date: Wed, 16 Dec 2026 11:29:32 +0100
Message-ID: <7343f72a886f9db9911e687b54f2af6b43165f83.1797416283.git.metze@samba.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1797416283.git.metze@samba.org>
References: <cover.1797416283.git.metze@samba.org>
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

