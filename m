Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=144.76.82.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797018037;
	b=orFsU4rQjWOCflaDwUW6IxGNI2FhCuLHz5cC65aAe+XHkirwmZ+qwC+oH1ytamc6sNtJ
	 mVk77/AG5XqJNNeRHzHV/hkIrI2nJbCBgaE1Ds1Kfg1hb9g315IdGGXVJRiVbdGbHDKO3
	 2ghs4iCgcjyH4MhlmoNkDZVADGxXJIqbi5jZkVqvg5WpBx/US/EDa3byNpjzJ/S2L3/+a
	 fc/JrbvgZlY2wCU7DprAveedD90Hby02lVWReT2rJW4FeavvLJ0h8U355TCtxX+h0troM
	 sR9S9zBJsW13UdWq+XpNRYfQpeuax1uZlv/OhgJ5ErGxxjGNIBo0CpID5WuXw6A0M0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797018037;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=1ivS1vxqaE78Ia8rQgjoyvURVcz4Pwq6VIgXjl/eKXE=;
	b=asqjkyt3zpTprzId5pAxBLvuW0QcZL9lt9sTTW5ok3ugydy3tZblfsaNune7cEoqg8gZ
	 f6opP60oexjg2VSu6yQ3ehv5PAdbSIb/NgY8RGGJ0U/2llQv20EA0VKojy3WIzskmNgB/
	 ZsKlzZ9d0nuRL2HtBBE5MA2ICxJvuYiXo5BR+RYTlISdqnz04lypQ9B82W9olyG4IkqCP
	 wSuDgEOP39YCh5l33g4PoFRyyhXMn9Nkuvs1dzXBNkg0LN9d2vQorYYB/oFXzZ2lBk53J
	 WcdRevkKGU72lB+U6a+8OKndMknW7r6Mw/Fi8MXt8PTiQ4ymhkgGV4pVoFCVAATGYtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samba.org;
	spf=pass smtp.mailfrom=samba.org;
	dkim=pass header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=Arp9qqVX;
	arc=none smtp.remote-ip=144.76.82.148
Received: from hr2.samba.org (hr2.samba.org [144.76.82.148])
	(using TLSv1.3 with cipher TLS_CHACHA20_POLY1305_SHA256 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DE40606A31A;
	Fri, 11 Dec 2026 19:40:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4DE40606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=samba.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samba.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (3072-bit key) header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=Arp9qqVX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=samba.org;
	s=42; h=Message-ID:Date:Cc:To:From;
	bh=1ivS1vxqaE78Ia8rQgjoyvURVcz4Pwq6VIgXjl/eKXE=; b=Arp9qqVXCjtWM2EONiKuJOK1cH
	aIXhOX9ARCbnHc1YsiWBipxNg/vlPkqMawyW2TQ2Rn9DaDWqMfTCNMapNTORNr33KxGeXiK/Ja/Yx
	holp2QiFcRXV4bA620JvZOElx2NdbL89CsIf4LRRAwtb15rGtYHIf6/pRMxsJO/L9dlF90ksRUcDZ
	xl0WgDkkGVYyksCVzi/o9UPAa0HGwfxQYQFPz/Qj0IwdKjoODM1uAB/cvcaR65AEiDrsb/6VXrwkP
	o1kIao5KkQTLrbQDaurA71IlKIXo5KwlBsLi/tkJ/5dpdKUZwmESn6x4uXIUEocmgx/Wz9y4iiY5D
	t/NlvajXgosfGf9w+LNc/LWOXtvhAVX9UagxIUDw+413pPfJ6KYERvQMIPCGdknP89qMf09Mk/vmv
	OTD8h5e/4PIS8VOz6mD1MRdjlpw2qF4tjPrBYpLRjcU3L2kAZfiWLvVeDtF7xSqZlb6vVjJkf2MDv
	GSlHof0dslCGrKFlIQCaefUe;
Received: from [127.0.0.2] (localhost [127.0.0.1])
	by hr2.samba.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__ECDSA_SECP256R1_SHA256__CHACHA20_POLY1305:256)
	(Exim)
	id 1xc6Tj-00000002HxX-3aPU;
	Fri, 11 Dec 2026 19:40:28 +0000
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
Subject: [PATCH v7 18/19] smb: client: don't read from or reuse a failed socket
Date: Fri, 11 Dec 2026 20:38:16 +0100
Message-ID: <c0ede232f386e9b58833302c39f4e5ed7b262af1.1797017646.git.metze@samba.org>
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
index 2c5e3be40397..3d764ccb3792 100644
--- a/fs/smb/client/connect.c
+++ b/fs/smb/client/connect.c
@@ -1036,7 +1036,21 @@ cifs_readv_from_socket(struct TCP_Server_Info *server, struct msghdr *smb_msg)
 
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
@@ -3778,7 +3792,7 @@ generic_ip_connect(struct TCP_Server_Info *server)
 
 	rc = bind_socket(server);
 	if (rc < 0)
-		return rc;
+		goto release;
 
 	/*
 	 * Eventually check for other socket options to change from
@@ -3815,9 +3829,7 @@ generic_ip_connect(struct TCP_Server_Info *server)
 	if (rc < 0) {
 		cifs_dbg(FYI, "Error %d connecting to server\n", rc);
 		trace_smb3_connect_err(server->hostname, server->conn_id, &server->dstaddr, rc);
-		sock_release(socket);
-		server->ssocket = NULL;
-		return rc;
+		goto release;
 	}
 	trace_smb3_connect_done(server->hostname, server->conn_id, &server->dstaddr);
 
@@ -3831,8 +3843,19 @@ generic_ip_connect(struct TCP_Server_Info *server)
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

