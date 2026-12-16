Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=144.76.82.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797454586;
	b=F88ikhBVZiHiI24RrUO8DRI/FVEPmNe/2nHL+3UQZ8cx2EkS2WD4RAICI0pHGPjk+HBn
	 T+LWnNcWDhhUKY9zqPuKuQ+pSpd1Vx5/itqfV+tfukLprF772kXechNYwDQJnKLrE8CSt
	 680Aruupo7lcwWYTFdluReL+yGtwqc9WaIUWmzeRQDNiR6Ot5BJNTRY3z24IeBXBedRjY
	 47y3/NH7QfZXSVcxUDRuvWoTDHQH7QCPkOktbBVadXTbLf0Ayy51wH+U3GeE51LRVCHOF
	 D8ZnbKVz1EVvy+pxLVeZGPw76ILFJKdKhXUNbuVB9VTP1wdAN6JADWHPg+rlYIg57zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797454586;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4IKAn8ItIlsLJw+nA7ydlqF+TlPe+JeIDy6CxetE81w=;
	b=5BF2MoEt+ymhfBttozNreSSaCqJL3aH7qdFn5zkQ+yLq7Rr/GyxFNcdIQh0ZX28TG3pw
	 V4wJB8SbmWWEA+tfXd8tAtZusWJlYbVefwGjlRIxiBqRNzF1pjCVb5e4vnFkuC7qZwHkV
	 hB8zxaAlWTLvspAPjYVCMTFQZ+30aUzMMRX4cm2dPs6G9/R8+Ro5O+zWLrzHFUl6MifFN
	 LRaPb5UEpXbDtIjuWRwZDfYQyLiqE9MzqjO/4QdCSpQIGMjUJ945/so/MXIL1C54CnBTR
	 o1WDahyJerssDr8za2p84mUn1jSCWFkB9g1C9M9wAo5lckXUE6ntzE37OcSpxJ3l1Tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samba.org;
	spf=pass smtp.mailfrom=samba.org;
	dkim=pass header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b="Ub93S/0N";
	arc=none smtp.remote-ip=144.76.82.148
Received: from hr2.samba.org (hr2.samba.org [144.76.82.148])
	(using TLSv1.3 with cipher TLS_CHACHA20_POLY1305_SHA256 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04C65606A691;
	Wed, 16 Dec 2026 20:56:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04C65606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=samba.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samba.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (3072-bit key) header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=Ub93S/0N
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=samba.org;
	s=42; h=Message-ID:Date:Cc:To:From;
	bh=4IKAn8ItIlsLJw+nA7ydlqF+TlPe+JeIDy6CxetE81w=; b=Ub93S/0NCywjIsDDrUYLmlY2uu
	mOfzXtbN7YXjdzeuLIuwmwwZWuFD64yyjY8oYjZqMEFAWc6laIZ0OYodgho80IiAaYF5sj8EGjxj4
	uhvygCoYF2DxIk9yHuga+BiJzFmjL+vyMQtoUDNwT5HeIRaDGyVMoA7oJ7CZupZJfMvRQ7ryo27wZ
	cIxpUp8dhFdQuOCBvfbMYH8G2BWdqUGTg89dbxG1gBVzvkSeohWBIFD4gedkdj1RCu8iLveIz7lxp
	s9TdB/52Zer4xZCRjHf720yxC1wXqWHhNQXbGErqxuEbO1sWLJ0r/2V3IKoDs+7+GGtiBJsZjk004
	7JOH7CZnX7FWiUzr2F0shCsQIy3QXMXr6qfAfBHeGVG8LEhcV2UH8ktjpHWMkK2cZ46JsMp7vc0B1
	OT+mDVWHJfepGcHVMXUD/OrhxerY1Z0M4hj3TIgaVOB3hvlF+U1Lw5EwFCG7wcyfNjT982LYDinY5
	1hdaD5QdWGPQmQsAPwcagK/h;
Received: from [127.0.0.2] (localhost [127.0.0.1])
	by hr2.samba.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__ECDSA_SECP256R1_SHA256__CHACHA20_POLY1305:256)
	(Exim)
	id 1xdw2v-00000003pGw-1OzM;
	Wed, 16 Dec 2026 20:56:21 +0000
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
Subject: [PATCH v9 14/24] smb: smbdirect: fail a connect from another address family
Date: Wed, 16 Dec 2026 21:54:06 +0100
Message-ID: <5798ac0ca2e8ea23f3d55ea79fb189154d9cff9b.1797453368.git.metze@samba.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1797453367.git.metze@samba.org>
References: <cover.1797453367.git.metze@samba.org>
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
index 5fd6a3d35a75..5a54768f7212 100644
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
 	ret = smbdirect_connect_setup_connection(sc);
 	if (ret)
 		return ret;
-- 
2.43.0

