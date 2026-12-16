Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=144.76.82.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797454591;
	b=RfkDdBdgrcL2hRMwmEAbgprS/83VzroiWWP8jBZ2Mi7lQW3HTEw9izSSSyiwPhPfaKmd
	 4/ffHSJSFPqmWweTgQC8CN4IKcTvKtzaR3/V2Hb+JbvMhGSr8MXM38Myl84QyixybCB+7
	 x7nb9i3kGyo/Z9MPJRCZxAmaYFGYCAhq11mwVJr2InSW//x2nxrA2Qo9qTva01Yg/yMSu
	 1XpFa41TQGeAmhq8Teo/Z568nXMzDFDtncRxnHvmte78dnAV1RiuPFKMa2VVJ5j9/ju0M
	 DpYQz+YEUV8AJeaGTUWPt2qU9o2Y+WTHWwZaOIbGe/dt17J+nKvoM4Cl2QEYV3zpmjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797454591;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=rxRSKjbR+oOYERDq85WuIhoSK6gunw8B6z8ghmX95ws=;
	b=SB63KcgZQEkuTHzFjN2oGOkkmCjKTZZbiXZyZQVzQNdc+e6PLeaQ8t4t6s0fS5e7XPMw
	 bT0pem6IW5rjkrSKPa4x+FMRX+emECp9KXWplajFKM409jqsVLzPAmVTTOoukyUaO6K6h
	 GcyMLmyYxlw8FExp+SB7cvqP86bTefi3HgaAf+4lPP/r83XxwBuVtm7BRjuXvvaM/DfmG
	 t70neh5ntegNhwtJTHh4v2jExF1OkgicIcXVeSlCrOfNUwz1PvdlCZgBij6r9GmBCjxWM
	 0NzY7dlrZo/wadwdv3DHSHT4EMGu+XbBisVFd5AXiyO2jzF2v+nj6/SBrpq+PUhF3Ng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samba.org;
	spf=pass smtp.mailfrom=samba.org;
	dkim=pass header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=dis+Zjwb;
	arc=none smtp.remote-ip=144.76.82.148
Received: from hr2.samba.org (hr2.samba.org [144.76.82.148])
	(using TLSv1.3 with cipher TLS_CHACHA20_POLY1305_SHA256 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01A6A606A33E;
	Wed, 16 Dec 2026 20:56:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01A6A606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=samba.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samba.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (3072-bit key) header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=dis+Zjwb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=samba.org;
	s=42; h=Message-ID:Date:Cc:To:From;
	bh=rxRSKjbR+oOYERDq85WuIhoSK6gunw8B6z8ghmX95ws=; b=dis+Zjwbanz8USKOCoKjxgNGjm
	7soROtepyDvK5MBKmbGh5Nb1cK31JHrPBj2rDAc3swtyeDmfRZeqgDAH8TpRW2l8/FY6I55jtxffF
	HmDW3Edqe15erKNQ6XVIVqWOMKYThMUmWVLsqDNyEBqZaTkBRa2NA2M6CIbtOWZ2CwNrWM14zyilz
	h3kKmwKuU2GRuTb1pEW7vvDaFrwCOLAb/qQsFFB41n7ig5XhiEzyv5hdg6TbuLTVLh5ZQWQWcrm5Y
	RsLowO1EFf89UKlfKbqxlZxfFU4ug+cukgxc2bkmL8z0XgGfXaJTU/2VhsQtGZZs0gQBLj8mJs1AC
	70MCMj/9e9bmjiIQyLz2l9WQ9Hjy7tWpDmRjyEcnpVW9IfxPepLmi+y+s2s9nPK3xYLikcmzR/74/
	PK3b8FySwfoQ6rUNoPElQ2stMBTGnxPzpghQw1hVTRQUcY7mB7UjN4osqHgrzI3wjSZeWYMZKNmT4
	Ik26vxTh+l+V75o45GJCB5uL;
Received: from [127.0.0.2] (localhost [127.0.0.1])
	by hr2.samba.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__ECDSA_SECP256R1_SHA256__CHACHA20_POLY1305:256)
	(Exim)
	id 1xdw30-00000003pHb-42TE;
	Wed, 16 Dec 2026 20:56:27 +0000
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
Subject: [PATCH v9 15/24] smb: client: let SMB Direct connections use the srcaddr= mount option
Date: Wed, 16 Dec 2026 21:54:07 +0100
Message-ID: <89037192001da0bd0348f6aada6a4b5b3751f888.1797453368.git.metze@samba.org>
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

For stable: the changed behavior is intended there as well, a mount
that names a srcaddr= shouldn't silently connect from another device,
and the following patch needs the address actually used.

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

