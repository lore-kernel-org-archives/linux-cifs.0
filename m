Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=144.76.82.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796143880;
	b=lfsDWuQUsealDEB7STnZyiUB/7YBGraTyapls/8PS6eaqJdD7+6JdwLSXzLzaX6HaBmQ
	 Ye0ZmmJSOSJYjtPdpbFcMjDQeorbrGa1bbxzA+n3SDE/KHaRu1pn9rp4xEVheDC+8wA9Y
	 wZl9f6IgBKCYyPCOvyuk5peduwYASPl9b21LOFZ9X3dvhK+EOTOyBR3i70C2yec4DXa3y
	 uROnTSPDiGLjaztjSjHmZgH6Qq/98nk9XPRaYtAvnOsbxkhZqypebu/cqRbw2ZbiQftdo
	 82U6+Pg9OaBaDKp0W6U7AGM+FhDc9C6xTdRKFtjiAnBjV77O9CU0VE84omCB7Z/KpTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796143880;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8gQkR18naw/Tv3o50tyDjvqProEgYh1+mkBKvnRTtfo=;
	b=3dcwA8OphsudOwuSctbCwfJexWStVWhyHoi83S1IVuFcelcUZinmkEXMu172P5gp4FHI
	 qKx7PzZWfzps62jrQVaTtzHU5ATTY55lwZTkA+GtHVrLsau5+pzmalsq8LZTwuzuJf0UK
	 9xxfgWuS41TSLdxerQaiUr3v7wHRb54A571/C2ReeuRM+Jkz8fhNLwqJsyixWrpqIfrpd
	 3BQanndxord5HQX+NktkxNGFBA6//jIL4K93PZFk/V8XOEazk8pZPv9boHItB6kRTvJRL
	 yzWjAMlQ/5Uc7FT1N8xM7yR8mniDZa/r/Fskvq9fcRsfcq9aYku05sN7Xyskeg6wyEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samba.org;
	spf=pass smtp.mailfrom=samba.org;
	dkim=pass header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=Ao3eLhVq;
	arc=none smtp.remote-ip=144.76.82.148
Received: from hr2.samba.org (hr2.samba.org [144.76.82.148])
	(using TLSv1.3 with cipher TLS_CHACHA20_POLY1305_SHA256 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61CFC606A327;
	Tue,  1 Dec 2026 16:51:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61CFC606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=samba.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samba.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (3072-bit key) header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=Ao3eLhVq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=samba.org;
	s=42; h=Message-ID:Date:Cc:To:From;
	bh=8gQkR18naw/Tv3o50tyDjvqProEgYh1+mkBKvnRTtfo=; b=Ao3eLhVqj3oXmdH2Xtk7M0mzO5
	WKuT4H4QiMzeucNKwL4FbdPre2lGnrEtlSANAmyhBFNcsaMUO1Syp0ImwTpMRGDlo93dIbDGVarfI
	vEpIFduZd6G6SrxRFyjTT9U3KKN7w444nEG4Necjv1GKcLWRjCE5YZ9xbrjnAWkxBepAxqp6DI5PO
	cTgsJVsUeW6g/M6vQKGI67tevdz7UHzlKvQnRWYpJLb7SdC2X7wsnAWooNZzDXmtSDsujdteCieS9
	DPfRn4bh/JcwHjTOC6cm/CsD0cE5PUK4dNykLzMZkZDPi7v/MCPvq2zM7rJFDuQu5Jrbz7yiackym
	r8F1ggULpv05CsdgqU04d/DyXNexXTEe8ZtWqIfYv1Sy/1TULp2tOSb3XnVs5B9wHr8aC75xshW2a
	gA7//LWhOpN9BkCQ0marnO0Ve5eY6XPca7pCi7RJ/r9dSDuNMAdlMQVlDk7qg9gKCN57oK0ck+vqA
	hrqo4FV61I7Ow7wUURuj4B3a;
Received: from [127.0.0.2] (localhost [127.0.0.1])
	by hr2.samba.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__ECDSA_SECP256R1_SHA256__CHACHA20_POLY1305:256)
	(Exim)
	id 1xYR4V-00000000MeL-48aH;
	Tue, 01 Dec 2026 16:51:16 +0000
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
Subject: [PATCH 3/5] smb: client: add cifs_server_wait_exiting()
Date: Tue,  1 Dec 2026 17:50:44 +0100
Message-ID: <b79d30181ad81ad564701056e52e498da0c169e4.1796142565.git.metze@samba.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1796142565.git.metze@samba.org>
References: <cover.1796142565.git.metze@samba.org>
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

Use it for the waits between reconnect attempts and replace the
msleep() calls in the demultiplex thread, which retries after a
failed buffer allocation and waits after a negative RFC 1002 session
response, so that they don't delay the exit of the server.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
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
 fs/smb/client/connect.c   | 14 +++++---------
 fs/smb/client/misc.c      | 17 +++++++++++++++++
 3 files changed, 24 insertions(+), 9 deletions(-)

diff --git a/fs/smb/client/cifsproto.h b/fs/smb/client/cifsproto.h
index 15123c7b9373..769873346576 100644
--- a/fs/smb/client/cifsproto.h
+++ b/fs/smb/client/cifsproto.h
@@ -447,6 +447,8 @@ void cifs_wake_ses_waiters(struct cifs_ses *ses);
 int cifs_wait_for_server_reconnect(struct TCP_Server_Info *server,
 				   struct cifs_tcon *tcon, int aborts,
 				   bool nowait);
+bool cifs_server_wait_exiting(struct TCP_Server_Info *server,
+			      unsigned int msecs);
 
 static inline void cifs_put_smb_ses(struct cifs_ses *ses)
 {
diff --git a/fs/smb/client/connect.c b/fs/smb/client/connect.c
index c2999f12af4a..d3e40dcbf049 100644
--- a/fs/smb/client/connect.c
+++ b/fs/smb/client/connect.c
@@ -450,9 +450,7 @@ static int __cifs_reconnect(struct TCP_Server_Info *server,
 			 * Wait before the next try, but stop
 			 * waiting once the server is exiting.
 			 */
-			wait_event_timeout(server->response_q,
-					   server->tcpStatus != CifsNeedReconnect,
-					   3 * HZ);
+			cifs_server_wait_exiting(server, 3000);
 		} else {
 			atomic_inc(&tcpSesReconnectCount);
 			set_credits(server, 1);
@@ -589,9 +587,7 @@ static int reconnect_dfs_server(struct TCP_Server_Info *server)
 			 * Wait before the next try, but stop
 			 * waiting once the server is exiting.
 			 */
-			wait_event_timeout(server->response_q,
-					   server->tcpStatus != CifsNeedReconnect,
-					   3 * HZ);
+			cifs_server_wait_exiting(server, 3000);
 			continue;
 		}
 		/*
@@ -686,7 +682,7 @@ allocate_buffers(struct TCP_Server_Info *server)
 		server->bigbuf = (char *)cifs_buf_get();
 		if (!server->bigbuf) {
 			cifs_server_dbg(VFS, "No memory for large SMB response\n");
-			msleep(3000);
+			cifs_server_wait_exiting(server, 3000);
 			/* retry will check if exiting */
 			return false;
 		}
@@ -699,7 +695,7 @@ allocate_buffers(struct TCP_Server_Info *server)
 		server->smallbuf = (char *)cifs_small_buf_get();
 		if (!server->smallbuf) {
 			cifs_server_dbg(VFS, "No memory for SMB response\n");
-			msleep(1000);
+			cifs_server_wait_exiting(server, 1000);
 			/* retry will check if exiting */
 			return false;
 		}
@@ -972,7 +968,7 @@ is_smb_response(struct TCP_Server_Info *server, unsigned char type)
 			 * mount context will fail at all.
 			 */
 			if (rc != 0)
-				msleep(2000);
+				cifs_server_wait_exiting(server, 2000);
 		} else {
 			cifs_server_dbg(VFS, "RFC 1002 negative session response (unexpected)\n");
 			cifs_reconnect(server, true);
diff --git a/fs/smb/client/misc.c b/fs/smb/client/misc.c
index a0e7818d3c8d..6785a92b0924 100644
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
+bool cifs_server_wait_exiting(struct TCP_Server_Info *server,
+			      unsigned int msecs)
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

