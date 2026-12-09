Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=144.76.82.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796820867;
	b=DssfV38shlTLge7YS+yW8m6RxCLJ0ASReuUY+iIP0fuy+uukTWKXabzF35+8fa9k7EAy
	 x/DUbSvf+thWmfcY/Qg8FrmElvwmRC6tHZeu6aNA8d1J9yNQ/7a1ZKiEzzhPEVGaEfsTK
	 6rUIC/y/EGaX16Bg7PxWUJJC47f3LDh3jmbCPDiWXh/O/I2d6MKJnfXtbjJQLkUhr752/
	 /rcH9KpzgUXzXCjAYcL2WfMBvFoD+rAZUfODhJDGywlxHLxA0V3TkuVY3gCA3z2CsQ6L5
	 X0HFPiq+q1RL9UdJseJ7DKlxblasNPe0jwJKfh/IxWMJhJzO1zKDc/qqEG/TCZxQTzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796820867;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=s1ouQStQSDGQ9+F3zOZzlTX7OZqfrR40cM2tVBrKGXQ=;
	b=F3J5/j/s2yHDQgNzw9ZsdCl9EfMe3ThrcNSd7z2v7P9N6SGrMB01CDf2oFRHoQYje3Bo
	 3nQYwHyNkO+LJdAKWZzb8w2x/lUm+0axm2i/M6P9hcPhVhOzBaeOtOie0x5AOOUdhEpt4
	 5iJryJ6yLcSZlGe1ZTucvemT7rgnK+RtmxOFwlMG6NNJgEyL/TKQc0fCyNOUbDWMwitaL
	 5KlwvD68sDxCaQ+1kc/WlHNFrhO6XtoLw1hQ49f/jCzOBSMPc3HEDaXP62KjrnrLUceNJ
	 daekKwr8PupfLpiNgWOxGJoftf7ApR7xGhzrPdizHKN1CQfDOKlEh57QuFP9fcm884A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samba.org;
	spf=pass smtp.mailfrom=samba.org;
	dkim=pass header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=2ErQGvTW;
	arc=none smtp.remote-ip=144.76.82.148
Received: from hr2.samba.org (hr2.samba.org [144.76.82.148])
	(using TLSv1.3 with cipher TLS_CHACHA20_POLY1305_SHA256 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37EC1606A31D;
	Wed,  9 Dec 2026 12:54:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37EC1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=samba.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samba.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (3072-bit key) header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=2ErQGvTW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=samba.org;
	s=42; h=Message-ID:Date:Cc:To:From;
	bh=s1ouQStQSDGQ9+F3zOZzlTX7OZqfrR40cM2tVBrKGXQ=; b=2ErQGvTWaQhI/aAoaurPaOD7Um
	CVOqQyl6g/Mqub0s2V0NBcKQOrtG9lrJQc33ry/AvwLvtFlVmiszdfwtJYUoDa9LIuoX/ybrt+9ZT
	Vphf+NmewpvOPzKYTmg7q7RRGIFCT+j1loj7IpIuvvuHA3BQ9Ywd7J0uoNP4kVqEemCcUtUYCsoT8
	e9EhynKk+krcS1cta+HQRXwWjUjYE3xzGXdncSKvqw/CtCKUUwIgRJ9M3PrnuL+AiKBwPyDnRl++H
	4EA3hC+nX+MPxSAt73jjkIFVCJA7TcFywayOWfNHpxy2rMBejHtXaNKFpxkuN56SFSzwuCzHC/fG1
	H47a5v9876Nqn9XqhfBbZ9FvM7C2kJTiwiWbXHx9jSUortUmaqjVFPtOKZuAirOUtR/yk30uIvYql
	qvvT1UE4kgL11/M35DGS9xQ7hIJUsxL2NhicDOVURbUooDr4WhsfVjb7JXbaYBovbEL7xJ+UJ472v
	Z8ELooNeLUiXQ9dBosk645Sj;
Received: from [127.0.0.2] (localhost [127.0.0.1])
	by hr2.samba.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__ECDSA_SECP256R1_SHA256__CHACHA20_POLY1305:256)
	(Exim)
	id 1xbHBe-00000001aKT-0R8t;
	Wed, 09 Dec 2026 12:54:22 +0000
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
Subject: [PATCH v4 10/14] smb: smbdirect: fail a connect from another address family
Date: Wed,  9 Dec 2026 13:53:10 +0100
Message-ID: <669efe63e88e23c6101c6e3a29889357f15ba7e1.1796819475.git.metze@samba.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1796819475.git.metze@samba.org>
References: <cover.1796819475.git.metze@samba.org>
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

