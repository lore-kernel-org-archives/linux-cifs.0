Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=144.76.82.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797417123;
	b=nRGONV4hoToZaabOFwTbSCIhTJhK+/uu/A58lFnnU4tNARPRt+YLtShbbX/5W1dnJ9+h
	 BYLWy2QbJ95FETiDdlchkxkbFdEtuA51yMvsda0SCSk7gkw2dOcKWavbfYPaOBCbcrgGG
	 ttzlvTmYbol5XT2HHdofGNvRcELMIxNj3qLxpX+3vdepcyq2X5t1m58Z9sNMLjd7xYUuk
	 y0kCj72SLSLatcGYV+iR9B61zL2apfRpony47nLi6FjPBnMVJjnlPcoQS/W8VoY2xD1ot
	 IadjzzUTN1AmrpqtZl4SAd6yufKpXEKjHkRDWgEQEc3pPB3w1OKbdmAqlFg2FdjCIAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797417123;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=pfe7gqVlHzrQhbNcVlWO+e+l+1jylX58sIR9VBKSuww=;
	b=bxuLMenMHiuSdG6p4wwzLf5Sr02Zo4IukWZb5okw1vkzIMxgeIyytTcT7z4tvpOYA159
	 NiKGp2rSKu3esNQr3OAHMmWz9g2GkW+IPMYRdX5NLh/RBsOxSswTp3AeTOrJMCbwT6B7g
	 viSJF1WpUP7bvKIW47m0xuzs3E6ICk+lbAxCPwQJjTIGi1UPNF13f0dLmUGux52IBV0sn
	 oZEHCe0UtuMw28QE5z7Eagr/5nFW+NfOo4o9ZUTlLC7KZGm16q1bpVMME2SmuxaCYDGMp
	 v/Wr+ozBI3BFkGhm4c290JtFKpgJl2v5+L+Hy9RgJH63EpyxmqGRTyxV5IdzazIiXfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samba.org;
	spf=pass smtp.mailfrom=samba.org;
	dkim=pass header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b="jTU7rc/O";
	arc=none smtp.remote-ip=144.76.82.148
Received: from hr2.samba.org (hr2.samba.org [144.76.82.148])
	(using TLSv1.3 with cipher TLS_CHACHA20_POLY1305_SHA256 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEB58606A32E;
	Wed, 16 Dec 2026 10:32:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EEB58606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=samba.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samba.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (3072-bit key) header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=jTU7rc/O
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=samba.org;
	s=42; h=Message-ID:Date:Cc:To:From;
	bh=pfe7gqVlHzrQhbNcVlWO+e+l+1jylX58sIR9VBKSuww=; b=jTU7rc/Oh12/J6EJ0maze3qcLi
	PJi/acjzasmAtq2VX8G8Hyd42zVZ8eQJnocTsuDWh+L8pLl9jNp7+vAMteUz4KIthDsrb9D5jhgf6
	nuOGo9Yflfn6bR6H49pSlcpbKT88GnoHaJG5DY3eUD30u8+1gLHf+biWwtlVG+MV6oumI5C/lY+S/
	rk9YJay0DxoOkPfog9jruGytJb+uu4zDQLpRY2Yqy7Ql/cckVu7XLagsyKLI6kf7gT0tTlNg9uemX
	YgcKR19td6XBeySqgAdsVMtZf/C8hMd0el+6fSbo/qVPbT1L+7LYUG+vHFtPvOfL3kVQ+R9PBrC/Q
	gILUyBJHRfvtDx8+oXl/ZUNmd65QjHn4IOLXrwt5dUzbeFbw5AX2GQUyKWQ78olP4O3tdKvnMdMm/
	tMHv/uY7IHiFKrd5UkV1nzIt5zemu/BiHbviGCEQIxcPV1OnpQsWcr45JyPrD6Bp5TKMJAqCtgOVv
	o1Z1+eXURHtxCPchr27c7ptc;
Received: from [127.0.0.2] (localhost [127.0.0.1])
	by hr2.samba.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__ECDSA_SECP256R1_SHA256__CHACHA20_POLY1305:256)
	(Exim)
	id 1xdmIe-00000003Wmv-3Hm9;
	Wed, 16 Dec 2026 10:31:57 +0000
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
Subject: [PATCH v8 14/23] smb: client: let SMB Direct connections use the srcaddr= mount option
Date: Wed, 16 Dec 2026 11:29:33 +0100
Message-ID: <2b6aa60be1f7c4531fed4a91b6addf4afdb8470d.1797416283.git.metze@samba.org>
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

