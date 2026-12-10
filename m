Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=144.76.82.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796899705;
	b=dUHKckY0FyYhRabAbuNWsXCNfT5mvjPeLB7Z+LSzplvSu52iIHEl8GlrXT5TOgcAq+Qg
	 PU11qexHub3n+xsuKrakMW1UGqgNmICzEBYjaTLwhtw5yiecaG9z/n3464fE8uqQTSa5Z
	 DjZXO2hWqTHDElZTrUDIklQ1MmHZ+RzA297JJXPD5yJn0EWt7DKz4Q0sjBAGIE/jUt7HN
	 9KsCFBmhSGm/NU/mMWy9A6Gn5NRQE6f5fq0I3SvE3Nhlrpe6BKIqWUP4Nhqiqo7jMVE9e
	 csvtnqJ7UEvtD/qEo0J9wb/BgFJCtVudLbnfB+6cOk2MZp/qgcaE+fvNxZWgUa9n0Ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796899705;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=s1ouQStQSDGQ9+F3zOZzlTX7OZqfrR40cM2tVBrKGXQ=;
	b=vTreGLuNf2nWxmwLUyCyoGBwi8sbljpaYbjT50TqSdU2RqCe1U/pihldeFaQDS93yvzU
	 8YF0jD3ptB7qJ5b/Egwv/JUoKzBwT9a6UTeSxx4RQvVF/FsFU1UHqQKbufgr7y+ktzjjS
	 wAiXJWA1F+U99kWP/uR+HRybBhmItmjtBNuDvkUmE1mSAcXktdygtg+B3mUJTHiOp0VYj
	 Mqd/+tu/iSBckmaO3LDZ1Fm2eEd/Ipi6ARZFB2MsSsmwcb4J8UY02ddGtfxvwphK6UQWI
	 NndF7ZXfTeQ8bxPweSwh1uyw92o0WnsDNt947H8daGLeWNRP7EIvmZY/7IbUZHWNE/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samba.org;
	spf=pass smtp.mailfrom=samba.org;
	dkim=pass header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b="FYx/exbO";
	arc=none smtp.remote-ip=144.76.82.148
Received: from hr2.samba.org (hr2.samba.org [144.76.82.148])
	(using TLSv1.3 with cipher TLS_CHACHA20_POLY1305_SHA256 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4B38606A31D;
	Thu, 10 Dec 2026 10:48:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4B38606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=samba.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samba.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (3072-bit key) header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=FYx/exbO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=samba.org;
	s=42; h=Message-ID:Date:Cc:To:From;
	bh=s1ouQStQSDGQ9+F3zOZzlTX7OZqfrR40cM2tVBrKGXQ=; b=FYx/exbOOT5eE7xo13IItWUe1z
	2yPy9445WHEfTgDAKIXe7P6wr9jPf1vhNwsXqSKIUradq2Ker7Fx66C4lHYbWybGJnjBq4muDvLpw
	QJQMoeznB+NtkdIu4/U/D/bT3g42yHLcpN/LUMab/KexS6n2yVLImJERiIkBKNEjqFdwdLsCMdWgo
	Rp6vGX4EsY4hHTaZ0PHhqqSfKsBSeujCr8phlc2QPppmRKi/2ZzzB2iJlv/IM5p5dpXpqAPXm6TcJ
	6Zrmoi/lwEWUeeojAZlCXhE3b4Shj1PnE5wa/u5aVtYj57QhaEsyreKKO+qIxzuuCgamSkadYhm0x
	/rRuc3jULg8FJJHUbwteyR5cpsOkQinoBpX9XHEkTZNWWFf3KkDEcAm/+IYjPuAp7cnXo1EuRoe2m
	WcVjM7BmKO2SBxP/M0D1OxGz0JtAQxPevv7mP2Uii9GqJCumaFaIZrpS5kkXMwWl4vsTTvukGbYEN
	x6X74f9+0A8SqB1/DzvsTE60;
Received: from [127.0.0.2] (localhost [127.0.0.1])
	by hr2.samba.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__ECDSA_SECP256R1_SHA256__CHACHA20_POLY1305:256)
	(Exim)
	id 1xbbhC-00000001qPS-1iEb;
	Thu, 10 Dec 2026 10:48:18 +0000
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
Subject: [PATCH v5 10/14] smb: smbdirect: fail a connect from another address family
Date: Thu, 10 Dec 2026 11:47:08 +0100
Message-ID: <81d12c89ca1136f0802bb4de6b1be50f9f41c9ac.1796897634.git.metze@samba.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1796897634.git.metze@samba.org>
References: <cover.1796897634.git.metze@samba.org>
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
index d12ab06b6113..915a32c917d5 100644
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
 	smbdirect_log_rdma_event(sc, SMBDIRECT_LOG_INFO,
 		"connect: src: %pISpsfc dst: %pISpsfc\n",
 		src, dst);
-- 
2.43.0

