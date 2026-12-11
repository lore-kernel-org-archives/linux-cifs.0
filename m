Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=144.76.82.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797017985;
	b=RCxrvjjSbBm/4X9UEXZ3UY0myjAYBPH+cfRCePzMEwTHqPsffIKh7usgcqiOLmr8b2b9
	 bUg41OG3RtbslCxJT14ZpAN7kyF8YnijTDnPS1dVYYjBgd7DmtRvjkEgF9el7+RXWoGdI
	 UfDsPrswuMahm17dafY0o5JnztNaeAfcv4sWyt3R48fVUT3soQVohmVGQuLXEV29kGadQ
	 PlbvGBJ+KaHgPonveKf0hYL8PHMnvfQOuWId1Oaz41rULGwOdUcXL5ngVLv0g4VuxufJV
	 rBXG6/E7loKmqwERG/qftA9YCzZ5LmUlPZn8FNMZYf6mFF/cNL/mSvJ3wmOmVGn9exw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797017985;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=pfe7gqVlHzrQhbNcVlWO+e+l+1jylX58sIR9VBKSuww=;
	b=KKlI6QRd+QkMlxmVlpAylJ47yBu19VrVj38x0hyA8yJA/nuwTjDbbLhAfRn1KBT5HdmK
	 QjI3AVC9A0Sea2BgvG71+h3g6cQ4xiEm3FmbXjr/0uIGPCw5+jX8tfd500Cw7HurYLWjV
	 DcXZQlyNPGatFVfryLGERx2gFfc+n5OON00VPQVw/92XDhpIttjnnpNVfqABPWyjymWxb
	 lmar4Yf8GPZZfP0HvcMsdAs+4zYKE+yqu1gmYujQPHAuEPgX4STsZ6sSf4mc1fLQPoh8I
	 IM5GopDME3dbCVSXiB50FtU83JfL36obZkBUVI74t/6Ut2dbT67Xo3qzO35pJJT161Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samba.org;
	spf=pass smtp.mailfrom=samba.org;
	dkim=pass header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=IHJfOyV3;
	arc=none smtp.remote-ip=144.76.82.148
Received: from hr2.samba.org (hr2.samba.org [144.76.82.148])
	(using TLSv1.3 with cipher TLS_CHACHA20_POLY1305_SHA256 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16DD8606A31D;
	Fri, 11 Dec 2026 19:39:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16DD8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=samba.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samba.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (3072-bit key) header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=IHJfOyV3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=samba.org;
	s=42; h=Message-ID:Date:Cc:To:From;
	bh=pfe7gqVlHzrQhbNcVlWO+e+l+1jylX58sIR9VBKSuww=; b=IHJfOyV3RDk6WoBQVl8crEJcaG
	gs+INGb6GffOgKCD0mxC5G0Dw31I4ScLdhjLIwNkEg4Pbk6gv25WRZgUQ2iHUyArXK4RKfp+5K4W3
	KbBNm3KeVG2fz3BaZbtLjoa1tv1hfWxzl3v+VPwQQztwV6X5WQKzVCLj32oaPi82h0XXrjPvhkeFi
	3lEjtm9rz6dy74TNtMKimJ0fnIanbiUAg2q+y5te9jCbKx4xw/mIJjmxqWkc0Q+ksQbWqyH6NQUMY
	gZsy2UJcAgxoo9B7KTVwMAt95IcjlyA4Iie97DL8AYeCJChoz2kJ4pCLu67v9Syaq7NilaLZrSrzH
	iYsaGd1EhdRm+o9pqK5jl5qu1hMLLp6e5Oh20OY5ilZFGxvC8vpn5EOdd71v0Q+u1n2HNoUy8kKnw
	2aX9tz7ZfaZnL3+tq6NDil9mKooQbJyM1XfFc5WdLPOODsUaIQp+iaKBzqplPndQblYBm7wuR4DhB
	7vXtCEMdDff85UeHBz/xbToc;
Received: from [127.0.0.2] (localhost [127.0.0.1])
	by hr2.samba.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__ECDSA_SECP256R1_SHA256__CHACHA20_POLY1305:256)
	(Exim)
	id 1xc6Sy-00000002HpT-1BHx;
	Fri, 11 Dec 2026 19:39:40 +0000
From: Stefan Metzmacher <metze@samba.org>
To: linux-cifs@vger.kernel.org,
	samba-technical@lists.samba.org
Cc: metze@samba.org,
	stable@vger.kernel.org,
	Paulo Alcantara <pc@manguebit.org>,
	Namjae Jeon <linkinjeon@kernel.org>,
	Ronnie Sahlberg <ronniesahlberg@gmail.com>,
	Shyam Prasad N <sprasad@microsoft.com>,
	Tom Talpey <tom@talpey.com>,
	Bharath SM <bharathsm@microsoft.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH v7 12/19] smb: client: let SMB Direct connections use the srcaddr= mount option
Date: Fri, 11 Dec 2026 20:38:10 +0100
Message-ID: <c6692a69ab24806c5172b4d7374ce5b2f98db1bb.1797017646.git.metze@samba.org>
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

The TCP connect binds the socket to the local address given with the
srcaddr= mount option in bind_socket(), but SMB Direct ignored it, so
rdma_resolve_addr() picked the source address and with it the RDMA
device from the routing table.

Bind the smbdirect socket to srcaddr before connecting, so that
rdma_resolve_addr() uses it. rdma_bind_addr() fails if it isn't a
local address (anymore), like the bind() of the TCP connect, or if
there is no RDMA device for it, and smbdirect_connect() fails with
-EAFNOSUPPORT if it has another family than the server address, since
the previous patch. As the bound cm_id is attached to an RDMA device
before the connect, it needs "smb: smbdirect: don't let the initial
rdma_cm handler free the cm_id" as well.

Note that this changes the behavior of existing mounts with rdma and
a srcaddr= that has no RDMA device, e.g. an address of another NIC:
they connected before, as srcaddr= was ignored, now they fail with
-ENODEV. As such a srcaddr= never had an effect, this should be rare.

This also lets the following patch, which checks whether there is a
usable route to the server with the source address after a reconnect
attempt failed, look at the address actually used for SMB Direct.

Fixes: 2f8946464b11 ("CIFS: SMBD: Upper layer connects to SMBDirect session")
Cc: stable@vger.kernel.org
Cc: Paulo Alcantara <pc@manguebit.org>
Cc: Namjae Jeon <linkinjeon@kernel.org>
Cc: Ronnie Sahlberg <ronniesahlberg@gmail.com>
Cc: Shyam Prasad N <sprasad@microsoft.com>
Cc: Tom Talpey <tom@talpey.com>
Cc: Bharath SM <bharathsm@microsoft.com>
Cc: linux-cifs@vger.kernel.org
Cc: samba-technical@lists.samba.org
Cc: linux-kernel@vger.kernel.org
Signed-off-by: Stefan Metzmacher <metze@samba.org>
---
 fs/smb/client/smbdirect.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/fs/smb/client/smbdirect.c b/fs/smb/client/smbdirect.c
index 5ffbac935d88..df49788d5d65 100644
--- a/fs/smb/client/smbdirect.c
+++ b/fs/smb/client/smbdirect.c
@@ -343,6 +343,21 @@ static struct smbd_connection *_smbd_get_connection(
 
 	*sport = htons(port);
 
+	/*
+	 * Use the local address given with the srcaddr= mount option,
+	 * like the TCP connect in bind_socket(). rdma_bind_addr() fails
+	 * if it's not a local address (anymore).
+	 */
+	if (server->srcaddr.ss_family != AF_UNSPEC) {
+		ret = smbdirect_socket_bind(sc,
+					    (struct sockaddr *)&server->srcaddr);
+		if (ret) {
+			log_rdma_event(ERR, "bind to %pISpsfc failed: %1pe\n",
+				       &server->srcaddr, ERR_PTR(ret));
+			goto bind_failed;
+		}
+	}
+
 	ret = smbdirect_connect_sync(sc, dstaddr);
 	if (ret) {
 		log_rdma_event(ERR, "connect to %pISpsfc failed: %1pe\n",
@@ -354,6 +369,7 @@ static struct smbd_connection *_smbd_get_connection(
 	return info;
 
 connect_failed:
+bind_failed:
 set_settings_failed:
 set_params_failed:
 	smbdirect_socket_release(sc);
-- 
2.43.0

