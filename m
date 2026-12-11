Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=144.76.82.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796996538;
	b=ZwGDxbmuSLrCvAlCdSdi1ebICFuFdRJLjfjo0I2ZLZ3MkUZt5Is9dwdieUNfTvCo83en
	 W6RGjOB5NlhHNh3vRsf+z7Nom8I6/y23XjS/ZQHSpDgUTbswOn380Xm2SFzJDbEfwUykH
	 nZvmsw2vJ+Nx5F4FUnojLSxLuMmGh7ubjvtdUNQfgkI7hDrO3bDNhyT1Wgu5K7uq7t44S
	 06cwYUTgpEiI8cHWAqPVEEp3+RoRjVcIFANiV3f+EalCDXMqm6t0yYNYZHqyWtvpO8PFl
	 JRW5rfWPuZl5L5JdgNTpyVX1wI5nHJuAPYC4heBB+U5py1MpMNISytWiC/ekEhTgwPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796996538;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Yctd2tfzJKxqpt011qJgl9cICVT+Fx10IIVxlV0rn+4=;
	b=Sv6OKTzsO9sU+7mpFccnxfENeFw8DysYt/BjAIuKaRfoJk7LGYmjTadaEzwPU9oLAPSm
	 t9rlDVQg3Sl32JJ2+hnTreBJ9LrGDGLaXYUzUSwjxIt9ySNmWe8Dvk65G4C2zS9kbTPYm
	 LzqUTXRce//lDCRymsJax2dGVoNzcGceqpR1SqMeekhvZqSPYLCBOuz277Gn6ObLZ2IS0
	 EYtyTaOEor0NgP3cKqxi6KscEHiC811PQNB6rVQi0u+YhCRWGMPVrNgJGb2vxx/U2oetk
	 g88ndmx8mb+5Nx6t4eSMi4QIJcKHHz18KhrU663YJEdF9K0kbiH57niW2vqpwWI2eog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samba.org;
	spf=pass smtp.mailfrom=samba.org;
	dkim=pass header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=ow8zDYoi;
	arc=none smtp.remote-ip=144.76.82.148
Received: from hr2.samba.org (hr2.samba.org [144.76.82.148])
	(using TLSv1.3 with cipher TLS_CHACHA20_POLY1305_SHA256 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 937B2606A31A;
	Fri, 11 Dec 2026 13:42:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 937B2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=samba.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samba.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (3072-bit key) header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=ow8zDYoi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=samba.org;
	s=42; h=Message-ID:Date:Cc:To:From;
	bh=Yctd2tfzJKxqpt011qJgl9cICVT+Fx10IIVxlV0rn+4=; b=ow8zDYoiPCyVZeKKSZ4+QE+Lui
	px318v/246QuEnTsjOiAZBzA2vq3iIxVZnBHRkFf6vjN3jaC0oEwv62I6TCGrZJxvfEYhdkxCr+Wy
	MDQYP6IKnuYxaJXlYD1s+TnDoFVAl+8wQv+O+6cGWITCJ4wr4gJRMVSrKBlHg08mFXjwIKOkU0LaU
	GTwtH/2isBWXtusI7s3VU0hJRRAL3PZFrLaYB3ek1UteQZoCm0ArcNcABdwlgnkvPXsgnLB+118m4
	gG8ysUOOPV79m11hNS5XIL061LzzOV3N64RCdtN7rkgp/xgBksSMnsS11N7cAAybZAzzDMM5dvnJG
	VsQr2Ps2DmgoRSGSjbtSBCNmZDFljZUhkdV/PqhSHtvuDA/2C7sPgBeCWIk9Wluv1tqeACWxBVG9U
	Wm498jq8Lw4lcwsmC/B9GpNqL040hcSmfyczkM59EaT82WVkDwNMpaekzsc5aMIfgi3qdm1ULBoV4
	79Q71Rets48Hek+QEy3Oyz3j;
Received: from [127.0.0.2] (localhost [127.0.0.1])
	by hr2.samba.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__ECDSA_SECP256R1_SHA256__CHACHA20_POLY1305:256)
	(Exim)
	id 1xc0sz-00000002Dgq-0RMI;
	Fri, 11 Dec 2026 13:42:10 +0000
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
Subject: [PATCH v6 18/18] smb: client: don't read from or reuse a failed socket
Date: Fri, 11 Dec 2026 14:39:54 +0100
Message-ID: <9a27b492e8f7d6b75491fbbff536f47028056755.1796995435.git.metze@samba.org>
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

If the server answers the NEGOTIATE with an RFC1002 negative session
response, is_smb_response() calls cifs_reconnect_once(). If its only
reconnect attempt fails in kernel_connect(), generic_ip_connect()
released the socket and set server->ssocket to NULL, the server stays
in CifsNeedReconnect and cifsd continues to read from server->ssocket,
so sock_recvmsg() dereferences NULL. The same happens, also for SMB
Direct without server->smbd_conn, if a failed read of an encrypted
response made cifsd reconnect, the reconnect stopped as the server is
exiting and receive_encrypted_read() then discards the rest of the PDU.

Let cifs_readv_from_socket() reconnect instead of reading, if there's
no transport.

If bind_socket() or ip_rfc1001_connect() failed, the socket was kept,
bound or connected, and the next attempt reused it, so that
bind_socket() failed with -EINVAL again and again with srcaddr=, or
kernel_connect() with -EISCONN. Release it like after a failed
kernel_connect(), which is safe now.

Fixes: 665e18794804 ("cifs: Improve handling of NetBIOS packets")
Fixes: a9f1b85e5ba8 ("CIFS: Simplify ipv*_connect functions into one (try #4)")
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
 fs/smb/client/connect.c | 33 ++++++++++++++++++++++++++++-----
 1 file changed, 28 insertions(+), 5 deletions(-)

diff --git a/fs/smb/client/connect.c b/fs/smb/client/connect.c
index 75242f9ef3e3..7460cdbfadb5 100644
--- a/fs/smb/client/connect.c
+++ b/fs/smb/client/connect.c
@@ -1033,7 +1033,21 @@ cifs_readv_from_socket(struct TCP_Server_Info *server, struct msghdr *smb_msg)
 
 		if (server_unresponsive(server))
 			return -ECONNABORTED;
-		if (cifs_rdma_enabled(server) && server->smbd_conn)
+
+		/*
+		 * A failed attempt of cifs_reconnect_once(), see
+		 * is_smb_response(), or a reconnect that stopped as the
+		 * server is exiting, after which receive_encrypted_read()
+		 * still discards the rest of the PDU, leaves no transport
+		 * behind, reconnect instead of reading from it.
+		 */
+		if (cifs_rdma_enabled(server) ? !server->smbd_conn :
+						!server->ssocket) {
+			cifs_reconnect(server, false);
+			return -ECONNABORTED;
+		}
+
+		if (cifs_rdma_enabled(server))
 			length = smbd_recv(server->smbd_conn, smb_msg);
 		else
 			length = sock_recvmsg(server->ssocket, smb_msg, 0);
@@ -3776,7 +3790,7 @@ generic_ip_connect(struct TCP_Server_Info *server)
 
 	rc = bind_socket(server);
 	if (rc < 0)
-		return rc;
+		goto release;
 
 	/*
 	 * Eventually check for other socket options to change from
@@ -3813,9 +3827,7 @@ generic_ip_connect(struct TCP_Server_Info *server)
 	if (rc < 0) {
 		cifs_dbg(FYI, "Error %d connecting to server\n", rc);
 		trace_smb3_connect_err(server->hostname, server->conn_id, &server->dstaddr, rc);
-		sock_release(socket);
-		server->ssocket = NULL;
-		return rc;
+		goto release;
 	}
 	trace_smb3_connect_done(server->hostname, server->conn_id, &server->dstaddr);
 
@@ -3829,8 +3841,19 @@ generic_ip_connect(struct TCP_Server_Info *server)
 	    server->rfc1001_sessinit == 1 ||
 	    (server->rfc1001_sessinit == -1 && sport == htons(RFC1001_PORT)))
 		rc = ip_rfc1001_connect(server);
+	if (rc < 0)
+		goto release;
 
 	return rc;
+
+release:
+	/*
+	 * Don't let the next attempt reuse a socket that is already bound
+	 * or connected, bind_socket() or kernel_connect() would fail then.
+	 */
+	sock_release(server->ssocket);
+	server->ssocket = NULL;
+	return rc;
 }
 
 static int
-- 
2.43.0

