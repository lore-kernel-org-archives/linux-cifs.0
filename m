Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=144.76.82.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797454574;
	b=Ca+Vy7f4yvhwhQl3FzUuuVefiHqDHMsjQDaRChTS+qcOSQ1+xLYwNxXZYxD/obW7HyRV
	 hwLcx8F8OZv4kiR4RRXXTt7xMw2LdmybBqShrqtbntUgF2asq5hDxt2CAhPbU88Pfq1c3
	 2G7jw1V1cd9kkSIv91Uzb42XHKi5V2qwUBL5ZGkfXZdVNNdOH/Ze+p4NLkidZuygEEiN8
	 JwYfiBF6K+Cm69UmaqDpQrn8HgSBBDC16WDmBXDNilwp6VNVO7H3P0oivJOAbFFbTLqIw
	 FrwZKHVAymmLjBRM4fGJ55CiL9V3eIk6cUPQp8z6D6GmE6boTaP5IIX2b093d4a1y1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797454574;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Qss206RU7iU49ZnC1FGbiXRKDhyKK9MWguRBfu6RmqQ=;
	b=Zi2L3VrTQkj53Lc7QzhfUrc8eJOP/rRvRNgVR9xMvpspSw3xwIJdgWuaIs0Vq7k7X4hF
	 1V+k0gb71dHFITkCcjcPSRuKzb6XwEXn1Pdzll4jeMidwKODSSY/bzHXFE3OoX5DeN7++
	 W1ey/rb0sDFp4wPm88epVj8YzYhsiwm6WmC5WsBInXKE6himlTQjS2od776r8gxr2tcIt
	 zPDywG8G4cHw6XI2uthBac1GG5TdUiR+AHVqY76YXtVMFI6hpET+y8CzR8DwbxmBjV+pC
	 +/XLtpdGi9l4tVW2RuT8RJcfPjKpz8jjhuN4pYmBBC80ns727UdBdL809dDnnQQzrew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samba.org;
	spf=pass smtp.mailfrom=samba.org;
	dkim=pass header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=e+cHgLuR;
	arc=none smtp.remote-ip=144.76.82.148
Received: from hr2.samba.org (hr2.samba.org [144.76.82.148])
	(using TLSv1.3 with cipher TLS_CHACHA20_POLY1305_SHA256 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C05B606A33B;
	Wed, 16 Dec 2026 20:56:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C05B606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=samba.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samba.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (3072-bit key) header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=e+cHgLuR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=samba.org;
	s=42; h=Message-ID:Date:Cc:To:From;
	bh=Qss206RU7iU49ZnC1FGbiXRKDhyKK9MWguRBfu6RmqQ=; b=e+cHgLuRnvqaI53L9ZD8ko57lp
	FeVkAxcaVerKeyWoCVjJDuOAoKMjnjevI4GyEL5Lmi0hgb5lWUKLUm8knbhEXdbQfSXLVuzHvG2A7
	dgNFUEJ20o4k3kaH30bd+rfJUFkHhhC2V58x7VUtJ/5HozYxItIe82z1yN68JWO0u2hgr88xx8SVR
	rJAvWC6lNAujhHGtEScBNo18fVigXXWalqC7QBSKQE8yBPSfzrqdvqlZiRFeVOV/DRCSOlAm+Zr00
	3i/rmp1Xpx+ckuRJE7nKDhaPSyls3TsSqkBAfdB68z5UF9rX6m8ENuNhNywaDNR/7yrXPw75J3dUi
	xRkIhRghwOHBqsz8NJZAfuUg0etbB+qdOCLIrCyAVKeHueSJ2x3cP4QAxxe1Z4HhNVd7SgMfM5fPH
	JzEz+W73Ik0u9/IwGCT524TjQLHLIJbxqEF53Zq8y9GGdn1sUEJjLuvoXa40z33onj87QwyMy6d4l
	nzDIdfDqxNPEI0Eotmq7YDwj;
Received: from [127.0.0.2] (localhost [127.0.0.1])
	by hr2.samba.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__ECDSA_SECP256R1_SHA256__CHACHA20_POLY1305:256)
	(Exim)
	id 1xdw2j-00000003pGL-3sc6;
	Wed, 16 Dec 2026 20:56:09 +0000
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
Subject: [PATCH v9 12/24] smb: client: add cifs_server_wait_for_exit_ms()
Date: Wed, 16 Dec 2026 21:54:04 +0100
Message-ID: <c67dcd469c2153b82c1951a75c11dda9331d5dba.1797453368.git.metze@samba.org>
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
index 0d0dd8f85398..e11c31381ee5 100644
--- a/fs/smb/client/cifsproto.h
+++ b/fs/smb/client/cifsproto.h
@@ -454,6 +454,8 @@ void cifs_wake_ses_waiters(struct cifs_ses *ses);
 int cifs_wait_for_server_reconnect(struct TCP_Server_Info *server,
 				   struct cifs_tcon *tcon, int aborts,
 				   bool nowait);
+bool cifs_server_wait_for_exit_ms(struct TCP_Server_Info *server,
+				  unsigned int msecs);
 
 static inline void cifs_put_smb_ses(struct cifs_ses *ses)
 {
diff --git a/fs/smb/client/connect.c b/fs/smb/client/connect.c
index 67abf18e86d8..cd1248e1a3da 100644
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

