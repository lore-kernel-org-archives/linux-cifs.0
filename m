Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=144.76.82.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796899710;
	b=SxNYqHwNGp16OdRjhlT34wkucms1hGWwOflACnALbnJ73dmwcoKvQ31S26O6WvN/H9HD
	 ddeSiud7J1BlyKJvioi4kTZ7NIKOr+NTZbdUeQqsEZpL7epyVlLmRS8afucLWO0CL1GwT
	 h4zc3OLXGhIimXyKQVKOyh2Vjs6ObQlq0cq0kiUL4qg3cz6N5ffzYiq5k9r61T5ixVE0l
	 q4c6ptbvM91CKOYv6W53muRjj2nFOPVPhuK3W6++T2HYW6OZ+BAyR4GWwMn0ejtayW/x9
	 ZhyOBnwVYhB6zTuYVzd8O2RYDb8RQqkEoGeZE+SXaNADg/CVGHKq362iNiYelx2ykLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796899710;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=pfe7gqVlHzrQhbNcVlWO+e+l+1jylX58sIR9VBKSuww=;
	b=4sfbnYFW0lpHHzVLDDJsJ8LOfLLRC+u29zROIHhn7bu9r8VIch+KzM3ny5LR60YOcfG1
	 sSw75DK5cNgXzgJj861l3vPLwPunF7tyL7fzNgicbms1zPzcFgvAc1ZH4PKgZGrKFng7e
	 fDznMZ0OXS6u5g58BqC+IQoeopLWCNM14M/WW0ihxHYGxrB/TRHnZ+SnXgYcUrpu9Iw9a
	 oZ2TbELhh7XDBlA+O+IviUKu9ceK1W7XLeM9+8/ZCYMMtFJUcirkEuuPLTeqdTFUFgiQz
	 KYobgDe5JrtdPt9CSZU7/qQLS91rP72Pf8UB5jQFke9T2aAIrO8sHZ8i3MMp1ZpBatw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samba.org;
	spf=pass smtp.mailfrom=samba.org;
	dkim=pass header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=gqMGn3DZ;
	arc=none smtp.remote-ip=144.76.82.148
Received: from hr2.samba.org (hr2.samba.org [144.76.82.148])
	(using TLSv1.3 with cipher TLS_CHACHA20_POLY1305_SHA256 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E285606A31D;
	Thu, 10 Dec 2026 10:48:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E285606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=samba.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samba.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (3072-bit key) header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=gqMGn3DZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=samba.org;
	s=42; h=Message-ID:Date:Cc:To:From;
	bh=pfe7gqVlHzrQhbNcVlWO+e+l+1jylX58sIR9VBKSuww=; b=gqMGn3DZMjP8vqQ8xsTjn5fMXd
	qHqhtePmjux8kQcnqMZmbANkwXahgdeWlGGjG4oxDS7ASXvLP/Y+8AFjkR8HkdU1pnjTswZOGv9pT
	JngzjVSWRT7Hi2Nms5SfbgRNf7GBLddGm8bjfTI8hm2OGFxarlRQigwJksFHHyjokXLCfH7SXMr/E
	6mo1VdbYz7048HA9lSlbgMYDZQRigTmhFG1jJV8BvdEaaJOFtDuquZb0exjsObQk9YRZ4I7BnzGJZ
	mCHrXFKHbLtmbdbQ8+VIM9yfvVPEHUUE74Am3Y7LFtjYUF1aNdOPuYogRvVELrZXz7BIUuxMXtZFK
	+pvPe6EyzOj7F4tuk3m3BKO0ZrtfV4Zx7GbEeewB9nD6XnFGg6QEkjAm0jpPa2k+4DzIYOWBF/IbR
	dm7W6KVCahGhNh8LLoHTHVUKimzr39qTIwV/s0i8L8Fav0eLhCTQ/GXAvFQI55b0qfeMReH37lzd+
	b/HvNCQiPeM4CY4KNA79Ujxc;
Received: from [127.0.0.2] (localhost [127.0.0.1])
	by hr2.samba.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__ECDSA_SECP256R1_SHA256__CHACHA20_POLY1305:256)
	(Exim)
	id 1xbbhJ-00000001qQu-2ML2;
	Thu, 10 Dec 2026 10:48:25 +0000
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
Subject: [PATCH v5 11/14] smb: client: let SMB Direct connections use the srcaddr= mount option
Date: Thu, 10 Dec 2026 11:47:09 +0100
Message-ID: <bc8e62d7f2d06fc4b5ab336a8dd896ef21e5e4b2.1796897634.git.metze@samba.org>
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

