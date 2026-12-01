Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=144.76.82.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796143897;
	b=NFVpAX2y17ZZCUcGbn/weNdJz8G/5E6y0UJdGGAlUht6UDrarEb8NNBZpTbyWkRPGRRB
	 uwSFM+XroJ9dB/nF+KFyuzzmoKryAjNdWMYomNGWOPz06wo5TwcbtDpYYiTFCCxqflgHI
	 jcfKLzQxLFUEa5yKfAJEXN1DKmpwQIMtJt5H5phs4ZiHR/xEt4sc8+7LVASafTkzj7Seg
	 JBofzdrmWxHSAdq1MLBNf0d3VwVRZBZgRQTrXHdQmkEGx3sFO6khC/JWwxxBPnETooSkO
	 2l2ILOBjpKlylpQoNR/n80ol5FWBoAuMofTnVpI+qso/b5fj4u3gq4SqJfz4Fwr0Scg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796143897;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=nbrJ7wuzgVz17NN2CURamcrIJHb72QlL3w0pqY8vxoc=;
	b=fhJIjNIDm/cj9abJs8n0ts5QhJfcyPp6aiw9xUMg4P096NIHld7PBh1vCrd1RSt4zMmg
	 Q0TywiF/86S3YtcOCDEaP6JHQ1BWc+i22LagQLs4R0jCdel8Reoie39sy8cCNeCCuvAA8
	 9d/3WBdQXFy4/XjgbNuSsTasrdcXmVXD2El2YC75tTM8VwqLWvHU3pIojgbkO2YwLNE3f
	 7bu0GoK7askbaRrBw3qOjoZcBQ3ZqFZXwQx81Cdaprl1bsYRfWqGkuMRF8mwaofkjtiPS
	 MfZ0LeLEWuNf647mDVWU81rVbsTo9YjfagOASxcMa1NEq2JvOQLIjb5ykngJQ4tmoCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samba.org;
	spf=pass smtp.mailfrom=samba.org;
	dkim=pass header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=PXDkQ5Wj;
	arc=none smtp.remote-ip=144.76.82.148
Received: from hr2.samba.org (hr2.samba.org [144.76.82.148])
	(using TLSv1.3 with cipher TLS_CHACHA20_POLY1305_SHA256 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F48C606A329;
	Tue,  1 Dec 2026 16:51:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F48C606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=samba.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samba.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (3072-bit key) header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=PXDkQ5Wj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=samba.org;
	s=42; h=Message-ID:Date:Cc:To:From;
	bh=nbrJ7wuzgVz17NN2CURamcrIJHb72QlL3w0pqY8vxoc=; b=PXDkQ5WjQnOhAbPq4CSm9PyvvN
	hPd4G33koUpezWxVcRcO1GUU72n/ONTbWMBtCNHsta3WGk5MfkWFm3DLaErexjjhTjbU0OA+sjmf1
	jtU9WF3Zu5+jt6sdeKXUbc8N+yifHwZLnBwM6DxKArBQm7FAx1LPr3euZPcrV2ERqU5q1U+jERsDg
	KnDWGdRw4IuUKLZ1Gdk+IDH8kKWWby/ljBm9z04GAENL+YUBMly0QWjp/+SC+Dg8GzwKDpt558Pnl
	7Bn9LSChj1Katob6M1fcQIfHJiXycNmMlTlArRv/ByNWMXglXxBDg/hqceSXIQBZOWlDzpIYXeiB3
	ohtvHFcqJWuhZCQi+ryxOyq1AiMr2wqdocZGMI4pbjXmJmSi2SVmtMNU6cNO83vLVvN6Rfe5o/PFO
	1ZADnmJ3vLouGdBqx8lvL/RDsvknAH2/rnsswWLIvcIqhH3mPiHx3L/bMN5xBgMJoWaIEOZW0Kplb
	3B6PxhtbiSp6x+sxmVZnIciG;
Received: from [127.0.0.2] (localhost [127.0.0.1])
	by hr2.samba.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__ECDSA_SECP256R1_SHA256__CHACHA20_POLY1305:256)
	(Exim)
	id 1xYR4l-00000000MgY-0f0t;
	Tue, 01 Dec 2026 16:51:32 +0000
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
Subject: [PATCH 5/5] smb: client: soft mounts only wait until a reconnect attempt failed locally
Date: Tue,  1 Dec 2026 17:50:46 +0100
Message-ID: <a020a7046b1cbacf819e1db8023078067e74847d.1796142565.git.metze@samba.org>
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

On soft mounts cifs_wait_for_server_reconnect() waited up to 10
seconds (per target) for the reconnect, even if the reconnect attempts
failed right away, e.g. because the local address used for the
connection was removed. This delays e.g. the statfs() umount(8) does
before calling umount(2) by 10 seconds.

Count the reconnect attempts that failed with an error indicating a
local problem, -EADDRNOTAVAIL or -ENODEV if the local address or the
network device used for the connection is gone, and -ENETUNREACH or
-ENETDOWN if the local network is down or has no route to the server,
in server->reconnect_local_failures and wake up server->response_q
after each of them, so that requests on soft mounts give up once the
next such reconnect attempt failed.

Note that a short local outage, e.g. while the link is down for a few
seconds during a cable replug or a Wi-Fi roam, now also makes requests
on soft mounts fail after about 3 seconds instead of 10. That's what
soft mounts are for, hard mounts hide it as before.

For other errors the requests wait up to 10 seconds as before, e.g.
while the server restarts the first attempt may fail with
-ECONNREFUSED and the next one succeeds, so the 10 second wait still
hides such a short outage from the applications. Hard mounts still
keep waiting.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Fixes: aa24d1e96924 ("CIFS: Process reconnects for SMB2 shares")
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
 fs/smb/client/cifsglob.h |  5 +++++
 fs/smb/client/connect.c  | 37 +++++++++++++++++++++++++++++++++++++
 fs/smb/client/misc.c     | 29 ++++++++++++++++++++++-------
 3 files changed, 64 insertions(+), 7 deletions(-)

diff --git a/fs/smb/client/cifsglob.h b/fs/smb/client/cifsglob.h
index 3bfa9b1bacf5..a59eb91a0ff3 100644
--- a/fs/smb/client/cifsglob.h
+++ b/fs/smb/client/cifsglob.h
@@ -742,6 +742,11 @@ struct TCP_Server_Info {
 	char workstation_RFC1001_name[RFC1001_NAME_LEN_WITH_NULL];
 	__u32 sequence_number; /* for signing, protected by srv_mutex */
 	__u32 reconnect_instance; /* incremented on each reconnect */
+	/*
+	 * incremented on each reconnect attempt that failed
+	 * because of a local problem, protected by srv_lock
+	 */
+	unsigned int reconnect_local_failures;
 	__le32 session_key_id; /* retrieved from negotiate response and send in session setup request */
 	struct session_key session_key;
 	unsigned long lstrp; /* when we got last response from this server */
diff --git a/fs/smb/client/connect.c b/fs/smb/client/connect.c
index d3e40dcbf049..7aef771c67b5 100644
--- a/fs/smb/client/connect.c
+++ b/fs/smb/client/connect.c
@@ -393,6 +393,41 @@ static bool cifs_tcp_ses_needs_reconnect(struct TCP_Server_Info *server, int num
 	return true;
 }
 
+/*
+ * Errors that indicate a local problem, which is not expected to go
+ * away within a few seconds, e.g. the local address or the network
+ * device used for the connection is gone. Other errors, e.g.
+ * -ECONNREFUSED while the server restarts, may be transient.
+ */
+static bool cifs_reconnect_error_is_local(int rc)
+{
+	switch (rc) {
+	case -EADDRNOTAVAIL:
+	case -ENETUNREACH:
+	case -ENETDOWN:
+	case -ENODEV:
+		return true;
+	}
+
+	return false;
+}
+
+/*
+ * Let the requests waiting in cifs_wait_for_server_reconnect()
+ * on soft mounts know that a reconnect attempt failed because
+ * of a local problem.
+ */
+static void cifs_reconnect_failed(struct TCP_Server_Info *server, int rc)
+{
+	if (!cifs_reconnect_error_is_local(rc))
+		return;
+
+	spin_lock(&server->srv_lock);
+	server->reconnect_local_failures++;
+	spin_unlock(&server->srv_lock);
+	wake_up_all(&server->response_q);
+}
+
 /*
  * cifs tcp session reconnection
  *
@@ -443,6 +478,7 @@ static int __cifs_reconnect(struct TCP_Server_Info *server,
 		if (rc) {
 			cifs_server_unlock(server);
 			cifs_dbg(FYI, "%s: reconnect error %d\n", __func__, rc);
+			cifs_reconnect_failed(server, rc);
 			/* If was asked to reconnect only once, do not try it more times */
 			if (once)
 				break;
@@ -583,6 +619,7 @@ static int reconnect_dfs_server(struct TCP_Server_Info *server)
 			/* Failed to reconnect socket */
 			cifs_server_unlock(server);
 			cifs_dbg(FYI, "%s: reconnect error %d\n", __func__, rc);
+			cifs_reconnect_failed(server, rc);
 			/*
 			 * Wait before the next try, but stop
 			 * waiting once the server is exiting.
diff --git a/fs/smb/client/misc.c b/fs/smb/client/misc.c
index 6785a92b0924..3231bc1e1b4b 100644
--- a/fs/smb/client/misc.c
+++ b/fs/smb/client/misc.c
@@ -1096,17 +1096,27 @@ bool cifs_server_wait_exiting(struct TCP_Server_Info *server,
 }
 
 static bool reco_wait_done(struct TCP_Server_Info *server,
-			   struct cifs_tcon *tcon, int aborts)
+			   struct cifs_tcon *tcon, int aborts,
+			   unsigned int failures)
 {
-	return server->tcpStatus != CifsNeedReconnect ||
-		atomic_read(&tcon->umount_aborts) != aborts ||
-		cifs_tcon_dying(tcon);
+	if (server->tcpStatus != CifsNeedReconnect ||
+	    atomic_read(&tcon->umount_aborts) != aborts ||
+	    cifs_tcon_dying(tcon))
+		return true;
+
+	/*
+	 * soft mounts only wait until the next reconnect
+	 * attempt failed because of a local problem
+	 */
+	return !tcon->retry &&
+	       READ_ONCE(server->reconnect_local_failures) != failures;
 }
 
 int cifs_wait_for_server_reconnect(struct TCP_Server_Info *server,
 				   struct cifs_tcon *tcon, int aborts,
 				   bool nowait)
 {
+	unsigned int failures;
 	int timeout = 10;
 	int rc;
 
@@ -1120,6 +1130,7 @@ int cifs_wait_for_server_reconnect(struct TCP_Server_Info *server,
 		return -EAGAIN;
 	}
 	timeout *= server->nr_targets;
+	failures = server->reconnect_local_failures;
 	spin_unlock(&server->srv_lock);
 
 	/*
@@ -1127,14 +1138,18 @@ int cifs_wait_for_server_reconnect(struct TCP_Server_Info *server,
 	 * reconnect -- should be greater than cifs socket timeout which is 7
 	 * seconds.
 	 *
-	 * On "soft" mounts we wait once. Hard mounts keep retrying until
-	 * process is killed or server comes back on-line.
+	 * On "soft" mounts we wait once, but only until the next reconnect
+	 * attempt failed because of a local problem, e.g. it can't succeed
+	 * if the local address is gone.
+	 * Hard mounts keep retrying until process is killed or server comes
+	 * back on-line.
 	 */
 	do {
 		rc = wait_event_interruptible_timeout(server->response_q,
 						      reco_wait_done(server,
 								     tcon,
-								     aborts),
+								     aborts,
+								     failures),
 						      timeout * HZ);
 		if (rc < 0) {
 			cifs_dbg(FYI, "%s: aborting reconnect due to received signal\n",
-- 
2.43.0

