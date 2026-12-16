Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=144.76.82.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797454636;
	b=qpcFFJmq+zpqeCudzh74hHsBG6o/GsRJVhxBAKPl8aoLbwr8xUgZ7B2xNt7j1tsguZbS
	 /RkdTG1bYAC2O5QKZLDucELzrHxDREXxIuWhx3JIT5pGfCqn10ISk4cBGBdG3HGfS7v1G
	 XTvTgklZacfukicEdm3aRy3FzM1tZya1u/OaVCXD6Oz/fq97BSDnacAZJnh3n/YodgrsM
	 myyuNsalbOEUsImuUWwcfcralO+Iu+lcoS+BM5OwUB7xUjnyiQvazziR2PmbxIFb3b9DL
	 cwXnfZntKdnCZrTb3fgAVfhoRz0TxS/b59Owy/nH6rVUj7UzkyNMzqfJrB97feDKNUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797454636;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=slP1Ou5wE3g+HN+GkeGYkHCZ5n/kL13WWRdDnt9BM9g=;
	b=Q8GrgoitLJptf59tHmrZk+lKv9JaARYkVEZomICjMuhLVqx5OfXM3X6Srk7+J96PhYod
	 mEq7tjVl710BwXxM8rxohm5uwsM7VgsffBbNx2kR7H9os5r9m6yZAUmNGeBi8sgIi/xlE
	 pj5dAnCBsufq++cpZuKpdeb+SFN+euP2mahYX6Qhly0ZSt5eG9D/kFihu2jvHhSZNHWC5
	 pzdB7DP4X27SQ9U0u8KAfmr0NXl/PsdTfv5lQq1w2uCAuy/sYbYX9SLxRsCZviaeNkbiw
	 An2NDNkstWd3UcaTsYNgkQ+Rmcq/uxfykbSEpWTLf6s8GubPxR88U0Ls0zEkS13A+3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samba.org;
	spf=pass smtp.mailfrom=samba.org;
	dkim=pass header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=XUyQZgvU;
	arc=none smtp.remote-ip=144.76.82.148
Received: from hr2.samba.org (hr2.samba.org [144.76.82.148])
	(using TLSv1.3 with cipher TLS_CHACHA20_POLY1305_SHA256 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCCD160A260A;
	Wed, 16 Dec 2026 20:57:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DCCD160A260A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=samba.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samba.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (3072-bit key) header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=XUyQZgvU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=samba.org;
	s=42; h=Message-ID:Date:Cc:To:From;
	bh=slP1Ou5wE3g+HN+GkeGYkHCZ5n/kL13WWRdDnt9BM9g=; b=XUyQZgvU27+fGRSyO9WMJAr+js
	Fc2lAWoml1Xq+ZKGrT+W8a5kKMhHDGVK+b4pUkqAPRA4GwzFIHyfoTEB8r4w5pMkZSBOXlb7E5I9l
	sHn+NKx2HZ3YHCAeKLnIwIseSvFGvCtHpXJaW6LYqDWkBJA0FQGPg3otckaqAuk7Xoedjz4aV+a4/
	kSuEdDcYuO5nD7x1ymnpjc350qGfmwITMoD3cBMhHNv5Cklv/aI5ngCTQW1FOLT2589ZHsEhLSalX
	sBeU63xUddNzuAJtUA7MgwkdFnEDfXKcVAk4Cb5L7S2HICXIaPhjpKmU+aSZPFeMc89aTE+PkmvdS
	iVfM84H2P3Gi/kggzUwbKeTpEy9rPybI8XxPFdJgnqd+CnOaFl5CaTxz+EDQuCqHB7q+zFjrIQcVT
	+Qo5QzQKfa4/tvlVAv8EKk/Pwh+n/sYcbj+G5tBAwqJrmDg0akhbTwdHvnTR+T9+KP8D47q0UiIX7
	IJJKW04liyUjHNeePmHOBs3c;
Received: from [127.0.0.2] (localhost [127.0.0.1])
	by hr2.samba.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__ECDSA_SECP256R1_SHA256__CHACHA20_POLY1305:256)
	(Exim)
	id 1xdw3k-00000003pQE-0abM;
	Wed, 16 Dec 2026 20:57:12 +0000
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
Subject: [PATCH v9 22/24] smb: client: don't read from or reuse a failed socket
Date: Wed, 16 Dec 2026 21:54:14 +0100
Message-ID: <cf0d678fdb19c0c2d4c18e7a9b189545683699aa.1797453368.git.metze@samba.org>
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
index bd281adf2ae9..758a7feba4a7 100644
--- a/fs/smb/client/connect.c
+++ b/fs/smb/client/connect.c
@@ -1054,7 +1054,21 @@ cifs_readv_from_socket(struct TCP_Server_Info *server, struct msghdr *smb_msg)
 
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
@@ -3812,7 +3826,7 @@ generic_ip_connect(struct TCP_Server_Info *server)
 
 	rc = bind_socket(server);
 	if (rc < 0)
-		return rc;
+		goto release;
 
 	/*
 	 * Eventually check for other socket options to change from
@@ -3842,9 +3856,7 @@ generic_ip_connect(struct TCP_Server_Info *server)
 	if (rc < 0) {
 		cifs_dbg(FYI, "Error %d connecting to server\n", rc);
 		trace_smb3_connect_err(server->hostname, server->conn_id, &server->dstaddr, rc);
-		sock_release(socket);
-		server->ssocket = NULL;
-		return rc;
+		goto release;
 	}
 	trace_smb3_connect_done(server->hostname, server->conn_id, &server->dstaddr);
 
@@ -3858,8 +3870,19 @@ generic_ip_connect(struct TCP_Server_Info *server)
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

