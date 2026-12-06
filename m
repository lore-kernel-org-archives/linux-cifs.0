Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=144.76.82.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796592781;
	b=buvfXIur57U0g+J1Sh3b61bsIBCnBlwBBTjVZDQl9JOgkk8BxyVwxfX4N//ccPCAXsLK
	 9ENWuu1zLji5qw8gBWUCV3BTTwoSJl1gLO+5wMGzG+PPNry/y1MVNIIJihBWRxwi8hTQV
	 xGRyvc+g15kidhBymu2P9A4UkFgctOWrqS4UKNOEHuLTftbl1eHeG6u1BG4tIgm8WbbZG
	 ek+PDt1aLYLjNZ8xiLbefmzKq42HRA/IgJn7WSIjxE2Z+qZGpM+B0m6KCfly+vLUxKGRf
	 1Am/Db6av19laWhjmVUX+Vkv/2i7s44K4nPP4MZf1aK+CoMVjNNkuz0fsr3+IT2dezg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796592781;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3Uw3IuWS7icnmfKIOokpGTxOffL6iintL+gBIX2FiKI=;
	b=By1JTHOkxgE+Ne/E8kAzBtfZ1KpOL4dpMdZ7svG39SKBOzxZkIZpfTmMgYxY89JPN0dS
	 OLQwwuUC9Y+wcBQlt/qO1PWAqMwBIxhd3+LV4DtjpzkV00eC4OQnjhZd3FGnYA8ycuxTV
	 W60GvO9eUl2A4OCXmmuKfwQe7nW3kJK+gEE5vh7px1V57EgPuw4XaqLh+enr2kpJVs+1b
	 m7nBmpCkDM1ZsmzvgvrUNKxT7qHRx87JCvyIMPYdAImgw30j+QfTROraCrsIt947uumPf
	 K5yRXmSE6aWplaPQAYVMoAo1E1yC5L1ZlwKlg1Y9HJSi4zesoh8CBM9ojfgo/NsalJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samba.org;
	spf=pass smtp.mailfrom=samba.org;
	dkim=pass header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=yXwGoA9K;
	arc=none smtp.remote-ip=144.76.82.148
Received: from hr2.samba.org (hr2.samba.org [144.76.82.148])
	(using TLSv1.3 with cipher TLS_CHACHA20_POLY1305_SHA256 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44C83606A321;
	Sun,  6 Dec 2026 21:32:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44C83606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=samba.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samba.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (3072-bit key) header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=yXwGoA9K
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=samba.org;
	s=42; h=Message-ID:Date:Cc:To:From;
	bh=3Uw3IuWS7icnmfKIOokpGTxOffL6iintL+gBIX2FiKI=; b=yXwGoA9K9D1zTTvXyX7nCifI6Y
	4fbwrUbULiO7JtQI95bVzJDKxqQV9k6BTGCQwUoDKW/aydfJGgq42ndSWzKd0hcm9SaMQYNtDrhrb
	z8iN2raGUHyeJo8i+ctW/KNp9eNsXsF1i5OSwRZuWvPU5dkrHlM7yrNpcWOxxGUeqSCPtrW73rpn7
	YxDRC6g3VZr6LA112LcsltVesNsk68aWV84EME2cn7+VNjJfL4ECgE4WX2oBuO6PPuAqmAsMvifkE
	pDGSkY45h52BHwJnYXqggl1UikOdPFRcEbSn0/duWF/ubfbW9EK/NFXBbeRlH5GZl3ArotdsFWW4Q
	gZ0+SNSGUMwTR8Br4q8SbEiEKrTC8HzODSWMtADQ3EMQrifbztl9xJvrc9+qxTpHa2vzy/aC8xGkW
	PMw7WOJ7+PdvC70ef9CdGB8gkAhtEh0kyGs54CwApSFlrwAvAw56iBVzpBdG9ufNgu+WbV8eGcYoN
	CCPgDRW6/TT4Ivmb0EC3BYiN;
Received: from [127.0.0.2] (localhost [127.0.0.1])
	by hr2.samba.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__ECDSA_SECP256R1_SHA256__CHACHA20_POLY1305:256)
	(Exim)
	id 1xaJql-00000000qEB-3LUn;
	Sun, 06 Dec 2026 21:32:52 +0000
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
Subject: [PATCH v3 11/14] smb: client: let SMB Direct connections use the srcaddr= mount option
Date: Sun,  6 Dec 2026 22:31:30 +0100
Message-ID: <b210fe619743cda3369e64fac37f3778052b0c0d.1796592506.git.metze@samba.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1796592506.git.metze@samba.org>
References: <cover.1796592506.git.metze@samba.org>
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
index 5cc199fca558..bb2ffb1601c5 100644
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

