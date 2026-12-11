Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=144.76.82.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796996492;
	b=ckF5NB1jYDjR+igbTCIIw55YA4oIZBm7YOngNdU5c78ayVhSQeDGxWarI8oGTQs2b3bt
	 Igm7BZhL5Lh6SzeKMUPBfhjzLLpDRypsAUweE33s+BgknovcZzRcntssDdWisWqWn3MMx
	 f2I4qzaPtgaMcYLKMngGau1+sR/GROTSYNggJ0303X1mJiStHUwG9/wS3f+KUzE3C/9V2
	 a4I56tFHT1FB50D1bv73Qh3CM3b6N7ssYgzk4R+jLEkuWmDFbrdoz561+sHsoGuBJKOyo
	 f+NYDsLayFSZOFQFYgKG7E7BbtT4DnayiNyTrvqU9JpC78bkb2r2dw+Qd9WRqTCN5IQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796996492;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=pfe7gqVlHzrQhbNcVlWO+e+l+1jylX58sIR9VBKSuww=;
	b=JOXA1X94Se+0e1S5Ym5+QEc57cymDblR9kevUS1nNg8aegLhJoU2TFDQZT3TNiG5Xitw
	 6+VpnCZZCi0hszlh5Zlruy/PvOCV3hLYPHHdRTJbHGdy7JtwJoke4FI2RLRevF8vju1ne
	 pSxNNMECkGxN/dHZv+WPtWT5hFeUv7PMvukhVu04jtT55j8zcQizimTtVfMdaB7kUFroQ
	 /SR2Gsq3w87qpmgJ1CAPMeQb8CzvL379zQ6TPqYifNOIRhnscIPTe3u1DXzoRJwlrqcXe
	 AcIK5NUM0j7gIvEf8kh6ogXIX0hboT+vRreWdnTWPyyS3G4gKD0V7qB9pbn45TG3zTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samba.org;
	spf=pass smtp.mailfrom=samba.org;
	dkim=pass header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b="wF/GyLA6";
	arc=none smtp.remote-ip=144.76.82.148
Received: from hr2.samba.org (hr2.samba.org [144.76.82.148])
	(using TLSv1.3 with cipher TLS_CHACHA20_POLY1305_SHA256 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C757606A682;
	Fri, 11 Dec 2026 13:41:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C757606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=samba.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samba.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (3072-bit key) header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=wF/GyLA6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=samba.org;
	s=42; h=Message-ID:Date:Cc:To:From;
	bh=pfe7gqVlHzrQhbNcVlWO+e+l+1jylX58sIR9VBKSuww=; b=wF/GyLA6zBRtHmjHeif8YXqmqE
	RdlokuDrBNrwk/qiSjooVchuYnouHI0Fe1IzeolfO69RLpX/4NpQJTH4MIPdy7Cwcfmcxc8iyBX97
	f6R1oEN8QZ3SPmgGhx2tCyq7XVDJ+dfXY8OTJHs0nBm9FIw3QAWoSWwrqik3jguBcNjI7QmUvZFXB
	OPBtsglh0sVD90wcR+0HbxASd2KiYC6iabjgpMjGGNrV6sKMlvGhsw0LQiFnQkEKNX8/+HRpHnmEx
	L2oX+m2YV9+g5yq0fM9SISX1xhXnvq+a43OP0sJs6TrNpPaACv9AMvt2DsnZlQdjlDr/J5Y/zgJBP
	wE0Iq4dk48dLMyc08bqoycFihxOsdxRI1PhVllLz16KJJcZa+UGDKte7qnX5babdEnpLIUkQiidE9
	XVJpmd4UE05dafNMNBxwnB0rXIbkqmKsgqBXnnbL/JTIgfFCnxfZVtFkUEiLwBqawOCnVAYV/O/a9
	ozwBD+5VKXDZlrwtqcSTtMbX;
Received: from [127.0.0.2] (localhost [127.0.0.1])
	by hr2.samba.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__ECDSA_SECP256R1_SHA256__CHACHA20_POLY1305:256)
	(Exim)
	id 1xc0sJ-00000002DWT-03Yh;
	Fri, 11 Dec 2026 13:41:27 +0000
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
Subject: [PATCH v6 12/18] smb: client: let SMB Direct connections use the srcaddr= mount option
Date: Fri, 11 Dec 2026 14:39:48 +0100
Message-ID: <f55d679011e263fbe463a712da0dcb75247d6130.1796995435.git.metze@samba.org>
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

