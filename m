Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=144.76.82.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796899692;
	b=3zTUr3NSF0n5pwadrCJ5VELy6NEK+l6JJfN+cjv2JywjuMWscytVZOgJr0JjLZp7ouDU
	 hTls7W0KO++54tc2zBtoWt/uLMWMQaPxKMxsrztBtE4vq7hBsxko/8YGLnIYKd4b72P1B
	 9ECrBBs71QJKT/0dD+g49p+HIPmLPByBxA3TRn/uJNf/tQo/dbkZg7TvfZ5+ULI6JTi03
	 Zj/n9kimXE27kEuHMqxhdK+mWDE0rZYXQc4SjbcUgXv83b32B1EoIpIOTb3B5bet49tzB
	 QXfMVJI7DUvRCrVdWrGVUVGyCNBXZCKinHipPQ0ZwqpzhBH27H8uTm6TXj50O4fZfmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796899692;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=rmveTg/1bkhbtmwBxdC39RqGz0V+09ZRU/z12RUr4fI=;
	b=REkIzFU9TM9XN2ofPCrKTsobhgocN+xgs8DLmS1hfpVPZEh4jFCFiGLlpLCE37TzujZK
	 ziOjIMW87kZnq5TKToXMKFZLP2XiRcZRry8xULFoYlP05ciUWwCQGILqGxOsW/zwjij6T
	 xNsyZfFcmt4CSDkQvXSEG4wHWMtfleWICeVWkqWQxuG1WeNjKTvTeUkQA6WfiwmKgZzOV
	 FfecGZiyn4J9bnqF8tCBgiCRrqACH6XCKPZheb5LxmD5olf/00qjWeho1M6Yg7nHvpGw1
	 LMUNX/2qGRVvFLiRbJR2bzOIrfmqiVUf8F1VUbWu2xs/DA6yQQ6YvZjWAFuJRQxvrPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samba.org;
	spf=pass smtp.mailfrom=samba.org;
	dkim=pass header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=ioJAAXyi;
	arc=none smtp.remote-ip=144.76.82.148
Received: from hr2.samba.org (hr2.samba.org [144.76.82.148])
	(using TLSv1.3 with cipher TLS_CHACHA20_POLY1305_SHA256 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F576606A31D;
	Thu, 10 Dec 2026 10:48:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F576606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=samba.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samba.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (3072-bit key) header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=ioJAAXyi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=samba.org;
	s=42; h=Message-ID:Date:Cc:To:From;
	bh=rmveTg/1bkhbtmwBxdC39RqGz0V+09ZRU/z12RUr4fI=; b=ioJAAXyi/kSMHwyUQQ3emGPne/
	bNt2RPOf1hg2yjv23bmQE2sc1yJxIB5hqddf0gXZhvSGiDyPPfxWSKiKPGl58XWx5HE9wH+aPdPsX
	YUjdE0jupRpiPJdmwWM146DzhNIV1kNe8sSTzpxuoVdwJK25Al8YNesSsn8QE/gJnrB0s+4ZLXHXp
	hkAWQTue4Poad8IzX2bLxuTkAH9I2gcfY8TTgtd488aL4fK8BpwICLwCv/bg14TZt1aT7I7pGLqsc
	6U67goSTY29NKLoxdUVwRN0Qxw0hctXAQNCEU+tQwXQpfNPfU416OcNSapKMewcYlovHWfvwtutHt
	nK08orbbHL2ZC0H7gvLfmqY9ky49/6PaZCMy0haRPVCLq9cx/Hsluepl33C44yUV+h04ktddJLSJz
	7ur/ouGkJlcL0HaZ2DaquDZ/CahS9Cpew3ISsE3XG/1Rb72hr18iID3EHt4CH8eHB+gYZYjPlBBTo
	LbqPZNVBEKQKqvOmD9auJI9m;
Received: from [127.0.0.2] (localhost [127.0.0.1])
	by hr2.samba.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__ECDSA_SECP256R1_SHA256__CHACHA20_POLY1305:256)
	(Exim)
	id 1xbbgz-00000001qO4-1KEx;
	Thu, 10 Dec 2026 10:48:06 +0000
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
Subject: [PATCH v5 08/14] smb: client: add cifs_server_wait_for_exit_ms()
Date: Thu, 10 Dec 2026 11:47:06 +0100
Message-ID: <4368ed01eb7d5d3b5e3236a27336214c23207ea8.1796897634.git.metze@samba.org>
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

It sleeps for at most the given time, but stops early once the
server is exiting, as cifs_put_tcp_session() and
clean_demultiplex_info() wake up server->response_q after setting
CifsExiting.

Use it to replace the msleep() calls in the demultiplex thread,
which retries after a failed buffer allocation and waits after a
negative RFC 1002 session response, so that they don't delay the exit
of the server.

This is also a prerequisite for "smb: client: use
cifs_server_wait_for_exit_ms() for the replay back-off", so it carries
the Fixes tag of that patch as well.

Fixes: b8643e1b5253 ("[PATCH] cifs: Do not use large smb buffers in response path")
Fixes: 665e18794804 ("cifs: Improve handling of NetBIOS packets")
Fixes: 4f1fffa23769 ("cifs: commands that are retried should have replay flag set")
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
 fs/smb/client/cifsproto.h |  2 ++
 fs/smb/client/connect.c   |  6 +++---
 fs/smb/client/misc.c      | 17 +++++++++++++++++
 3 files changed, 22 insertions(+), 3 deletions(-)

diff --git a/fs/smb/client/cifsproto.h b/fs/smb/client/cifsproto.h
index 402446435105..c9ae85422f10 100644
--- a/fs/smb/client/cifsproto.h
+++ b/fs/smb/client/cifsproto.h
@@ -450,6 +450,8 @@ void cifs_wake_ses_waiters(struct cifs_ses *ses);
 int cifs_wait_for_server_reconnect(struct TCP_Server_Info *server,
 				   struct cifs_tcon *tcon, int aborts,
 				   bool nowait);
+bool cifs_server_wait_for_exit_ms(struct TCP_Server_Info *server,
+				  unsigned int msecs);
 
 static inline void cifs_put_smb_ses(struct cifs_ses *ses)
 {
diff --git a/fs/smb/client/connect.c b/fs/smb/client/connect.c
index ff26b1980bb7..c5fa675e6a11 100644
--- a/fs/smb/client/connect.c
+++ b/fs/smb/client/connect.c
@@ -690,7 +690,7 @@ allocate_buffers(struct TCP_Server_Info *server)
 		server->bigbuf = (char *)cifs_buf_get();
 		if (!server->bigbuf) {
 			cifs_server_dbg(VFS, "No memory for large SMB response\n");
-			msleep(3000);
+			cifs_server_wait_for_exit_ms(server, 3000);
 			/* retry will check if exiting */
 			return false;
 		}
@@ -703,7 +703,7 @@ allocate_buffers(struct TCP_Server_Info *server)
 		server->smallbuf = (char *)cifs_small_buf_get();
 		if (!server->smallbuf) {
 			cifs_server_dbg(VFS, "No memory for SMB response\n");
-			msleep(1000);
+			cifs_server_wait_for_exit_ms(server, 1000);
 			/* retry will check if exiting */
 			return false;
 		}
@@ -976,7 +976,7 @@ is_smb_response(struct TCP_Server_Info *server, unsigned char type)
 			 * mount context will fail at all.
 			 */
 			if (rc != 0)
-				msleep(2000);
+				cifs_server_wait_for_exit_ms(server, 2000);
 		} else {
 			cifs_server_dbg(VFS, "RFC 1002 negative session response (unexpected)\n");
 			cifs_reconnect(server, true);
diff --git a/fs/smb/client/misc.c b/fs/smb/client/misc.c
index a0e7818d3c8d..197f39c23119 100644
--- a/fs/smb/client/misc.c
+++ b/fs/smb/client/misc.c
@@ -1078,6 +1078,23 @@ int cifs_inval_name_dfs_link_error(const unsigned int xid,
 }
 #endif
 
+/*
+ * Sleep for at most @msecs, but stop early once the server is exiting,
+ * cifs_put_tcp_session() and clean_demultiplex_info() wake up
+ * server->response_q after setting CifsExiting.
+ *
+ * Returns true if the server is exiting.
+ */
+bool cifs_server_wait_for_exit_ms(struct TCP_Server_Info *server,
+				  unsigned int msecs)
+{
+	wait_event_timeout(server->response_q,
+			   READ_ONCE(server->tcpStatus) == CifsExiting,
+			   msecs_to_jiffies(msecs));
+
+	return READ_ONCE(server->tcpStatus) == CifsExiting;
+}
+
 static bool reco_wait_done(struct TCP_Server_Info *server,
 			   struct cifs_tcon *tcon, int aborts)
 {
-- 
2.43.0

