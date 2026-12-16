Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=144.76.82.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797417399;
	b=S+HC3oKmdWZbaXN5nt32lIR7oHdRY2k68JDjroxvbUGF9fEtSGen8bn5oUQGs1duGVrp
	 R2Xzr5sp3PeBrbG1f/gfqw11ZNPtGzt2h4ULzyEyCz88/CfVWOaIZrzjL/AFwgQ+1TeRG
	 bs4giYAtwqAget8iFkjj6fsYmwLwkyrWW42r+W9P8RDUKPL5lsF225E40AYWdEO7GHu+b
	 RR1s9bMqCMtNGXHEocr1TpToDenQRLJ9YAG4ViBgNWH0g/cnJjy4M3XfqwPnKqszRvZdC
	 Yh6DLT+EyCIc1UsDtgRIgywqGHeRqjiYUZLgsHP87RihXnLeOKWkdplfTiUQhUj4vmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797417399;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/sCkJj+BzqFPmXtRmuLls9P72JwHOA7mohWzObep8Xc=;
	b=yOwlpuNYY1hobSmguHmbqTMAIMqgo7bPr0BYS8iePgX0Pbf7joWeysF8S+Ru13aPeyCF
	 E2MyaWr+Mtgndx74GFQuJzhE/s3pqIQF/A6Qonyj+cy/uIpoGQcAjhLVz5+Kr0weu1ZB5
	 8wuwj4yMKjzj85EqJze8ECYLfg6s8ZYsqwidSGjwcKHTFTUbvfO2xv8ShWlZaB71qufsD
	 aUDoob/ratqNgykvL6yZsXmvzhph2hr0e+lkPcB2+PsO/hNCgsz0OVFpB6GpFY1M6i1nf
	 dr5UREMjNkrU+AEp8xDkm+yARoxV1n43m5GKrbUbhyYkxYbQ/6kkzBnjUjlTyXxKxLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samba.org;
	spf=pass smtp.mailfrom=samba.org;
	dkim=pass header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=NpdlcZKB;
	arc=none smtp.remote-ip=144.76.82.148
Received: from hr2.samba.org (hr2.samba.org [144.76.82.148])
	(using TLSv1.3 with cipher TLS_CHACHA20_POLY1305_SHA256 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28868606A682;
	Wed, 16 Dec 2026 10:36:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28868606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=samba.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samba.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (3072-bit key) header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=NpdlcZKB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=samba.org;
	s=42; h=Message-ID:Date:Cc:To:From;
	bh=/sCkJj+BzqFPmXtRmuLls9P72JwHOA7mohWzObep8Xc=; b=NpdlcZKB2n9fKeNeQwgixWKEUu
	X4cuvYresa63TSdD/vCv7HZEcgWGbmsocePnw/afKNoqntPY8qacKq6SEf/lSb6m2VgTMUWGSO4t0
	6zhX6BAvna2IiSrLHivO7xb4RqhCf1Bm2nEF+sKhkZ2X6xb4UvanAgk5fhdl8LYbdWJpk5AGPWDXc
	fayRbUNEd7I0y2w9BB+1DGD0tcx2x9sUsN6pmT700K0u5Jkt5DPqjVWqAHNkTCyUhDXxJetXfZn+Y
	XIzuImIq2rQw3nf3+//nXaQ6frvPc7zW8Upl06qlpwlvjA+RsRpz8UFI1L3ergqKGT/wSf7gbceZC
	u/9KRVt3tNOYcVu/DCrnbQWzgx/D+ryG+oyYRgQYGW5BpE35mE9gIT9RZXVcOZlKDPy+SWvkSQqyO
	5PGHGTW6uCQxll7+NIfkpiqX6qZSq0lmRtfFFE8aACy0rArNWRvbRZMtYb+714VLLqvOZrvJP7ZcM
	ffH/mnqN5BRPWc6H/B8gyEBT;
Received: from [127.0.0.2] (localhost [127.0.0.1])
	by hr2.samba.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__ECDSA_SECP256R1_SHA256__CHACHA20_POLY1305:256)
	(Exim)
	id 1xdmJr-00000003WwZ-30ud;
	Wed, 16 Dec 2026 10:33:13 +0000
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
Subject: [PATCH v8 21/23] smb: client: don't read from or reuse a failed socket
Date: Wed, 16 Dec 2026 11:29:40 +0100
Message-ID: <d0bbfd85058894524cb0e04800a75f052151b069.1797416283.git.metze@samba.org>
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
index 204c94880a91..4b5d9b553044 100644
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
@@ -3795,7 +3809,7 @@ generic_ip_connect(struct TCP_Server_Info *server)
 
 	rc = bind_socket(server);
 	if (rc < 0)
-		return rc;
+		goto release;
 
 	/*
 	 * Eventually check for other socket options to change from
@@ -3825,9 +3839,7 @@ generic_ip_connect(struct TCP_Server_Info *server)
 	if (rc < 0) {
 		cifs_dbg(FYI, "Error %d connecting to server\n", rc);
 		trace_smb3_connect_err(server->hostname, server->conn_id, &server->dstaddr, rc);
-		sock_release(socket);
-		server->ssocket = NULL;
-		return rc;
+		goto release;
 	}
 	trace_smb3_connect_done(server->hostname, server->conn_id, &server->dstaddr);
 
@@ -3841,8 +3853,19 @@ generic_ip_connect(struct TCP_Server_Info *server)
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

