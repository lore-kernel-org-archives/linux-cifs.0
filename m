Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=144.76.82.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796077881;
	b=kV+xTDMvpZ3NhrTQALBJnewzuMIReAGVyETf0Z5zBLj87Jb6wGpFRLQurQc/V/lnU2zA
	 DQIVWK76S1ag9J6NNbIB4QJQA2FhFyHMNuJLaKf9WVCwmfKKWBkBX/sylSPrmJmD0nH1h
	 dn14zyy4i0AYMzyWxU8dE4VwLAGZu0rXQ2oYO450IApteBEbHx8gB8hC/PETdL+NKRwu7
	 T3aaRnY5nX4IECds86pHbElf/5YTtWpVoQvdPMULwVd0NjxlrdlC818HqrUSo64H46Nbf
	 2N7TBkq213LZr1krBW7gfG92svG89DCP874CF2j6nnG+fzsZLwF3DqPwdo23nv2vL9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796077881;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=kzCyAd0hMk7i0WjSXfE4JejUaLr/WT0rQ6JJL5s/Eng=;
	b=ZZXrqB1DbJl9nZH915gVFlwYtVNbo2BqJRMLF2PlCCnQu2XmVEoxvEivJZUSKUYGJmhB
	 tqwqxSaW8W+GcBd1OZVH335KHX4k6cNmeDeFbWDABRYu0ObinQbWQhWrC60ECLe/qOtxy
	 hRBBl8/1CcnZzB1bzwU8Lhf8wpe+5J9fRqnrmTtMSUF2sMeKBR+yRXRVjEB/ML0Ws/rkt
	 aTTHDNvfnCxzY/7M0A5vsCwaUDcRgTcapHvu0yih12yeNo+pfqG/cinnTj/8p2qjUoC73
	 gFxnKuCZbsCDPxkKXQgiVbl/XPGjUmqLOwM1Ro+S0OkFs7Texq5FndxtqdDNlXHxWtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samba.org;
	spf=pass smtp.mailfrom=samba.org;
	dkim=pass header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=R4hNNSHW;
	arc=none smtp.remote-ip=144.76.82.148
Received: from hr2.samba.org (hr2.samba.org [144.76.82.148])
	(using TLSv1.3 with cipher TLS_CHACHA20_POLY1305_SHA256 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A808606A320;
	Mon, 30 Nov 2026 22:31:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A808606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=samba.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samba.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (3072-bit key) header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=R4hNNSHW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=samba.org;
	s=42; h=Message-ID:Date:Cc:To:From;
	bh=kzCyAd0hMk7i0WjSXfE4JejUaLr/WT0rQ6JJL5s/Eng=; b=R4hNNSHW6f2ns21pm1gD1MOmgV
	AJeYTw13hmnJNfPbFgzK9RgM5EsA78O9v3aIE3nBWpES8SvEXIsGAv88zxh+dQWh2MspHy+YZwCGV
	Cm7Ub79+e10FfX6728oTpDmptqXK5jCIMtrYH6CVKc71EY/8+vjYXp+bh7Wwo84+/NQ3Lb84E0cY2
	DDCBHPZ1rEQK3gVMSqWx2nUYxPwsMlfMP3bVAo00Y0GgkB1Excy7U/KMLnOLsylI1v3IlZ+XQ1gCI
	fBClTm3mP8wOhjK3ACYZEfLOmOxzHyB1ZDG3ukMy10TiPGyucfgviRC9xvzBESrrBRiaCG9zRM5Po
	c/WPKFjyoJGN+6pENoy5DZAeeobJeshqAJg+QsV8UW5MEbIB1mrLt1dlB/YiwcCSg1Z4qbeSQBnCT
	w4ozLbQ9hvoMN7h5Gmo1d48nXvdxgKTKrytZwHfBaVx8pjg5QcUw03beUB+5H6QRMjAdYMhkCuylY
	3LAA5af8EQGHi2xfXw5b+qzx;
Received: from [127.0.0.2] (localhost [127.0.0.1])
	by hr2.samba.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__ECDSA_SECP256R1_SHA256__CHACHA20_POLY1305:256)
	(Exim)
	id 1xY9ty-000000006WP-2cV4;
	Mon, 30 Nov 2026 22:31:15 +0000
From: Stefan Metzmacher <metze@samba.org>
To: linux-cifs@vger.kernel.org,
	samba-technical@lists.samba.org
Cc: metze@samba.org,
	stable@vger.kernel.org,
	Namjae Jeon <linkinjeon@kernel.org>,
	Paulo Alcantara <pc@manguebit.org>,
	Tom Talpey <tom@talpey.com>,
	Sashiko <sashiko-bot@kernel.org>
Subject: [PATCH v5 14/20] smb: smbdirect: don't let the connection setup overwrite a teardown status
Date: Mon, 30 Nov 2026 23:29:11 +0100
Message-ID: <062be2a329e8b05ec60056718104b4ef0840ebf3.1796077472.git.metze@samba.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1796077472.git.metze@samba.org>
References: <cover.1796077472.git.metze@samba.org>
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

The connect and accept code and their rdma cm event handlers check the
status with SMBDIRECT_CHECK_STATUS_{WARN,DISCONNECT}() or
WARN_ON_ONCE() and then set the status of the next step, but a
concurrent teardown can run in between, e.g. when the waiter of a
connect was interrupted by a signal or the listener of an accepted
socket is shut down:

CPU0                          CPU1
CHECK_STATUS_DISCONNECT()
                              __smbdirect_socket_schedule_cleanup()
                                first_error = ...
                                status = ..._FAILED
                              smbdirect_socket_cleanup_work()
                                status = DISCONNECTED
status = NEGOTIATE_NEEDED

The teardown status is overwritten with a status of the connection
setup. smbdirect_socket_cleanup_work() then no longer calls
rdma_disconnect() for a connection that was established and
smbdirect_socket_destroy() warns about a status below
SMBDIRECT_SOCKET_DISCONNECTING. smbdirect_accept_connect_request()
even calls rdma_accept() for a socket whose teardown already started.

The teardown sets first_error under sc->cleanup_lock before it changes
the status. Add smbdirect_socket_set_status(), which only moves the
status to the next step under the same lock while first_error is
still 0, and use it for all status changes of the connection setup.
If the status is not the expected one without a teardown, that's an
internal error, it warns and starts the teardown itself, so that
first_error is set whenever it returns false.
Either the teardown then sees the new status and handles it, or the
setup sees first_error and gives up as if the status check had failed.

smbdirect_socket_accept() changed the status of a ready child socket
with cmpxchg() after checking its first_error, under the listen.lock of
the listener, but without the cleanup_lock of the child, so a teardown
of the child could start in between and it handed out a socket whose
teardown already started. It uses smbdirect_socket_set_status() now as
well, under the listen.lock, the same order as when the teardown of the
listener cleans up its child sockets.

Fixes: 1adb2dab9727 ("smb: smbdirect: introduce SMBDIRECT_CHECK_STATUS_{WARN,DISCONNECT}()")
Fixes: dc691b91ad16 ("smb: smbdirect: introduce smbdirect_socket_{listen,accept}()")
Fixes: 5c171c90c446 ("smb: smbdirect: don't hand out already failed sockets in smbdirect_socket_accept()")
Cc: stable@vger.kernel.org
Cc: Namjae Jeon <linkinjeon@kernel.org>
Cc: Paulo Alcantara <pc@manguebit.org>
Cc: Tom Talpey <tom@talpey.com>
Cc: linux-cifs@vger.kernel.org
Cc: samba-technical@lists.samba.org
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/bug/linux-a45eaa5a-b564-4557-bd53-2c0b037a6acb
Closes: https://sashiko.dev/#/bug/linux-cadbc11c-02d9-4f3a-93f8-fa3a27f45acd
Reviewed-by: Paulo Alcantara <pc@manguebit.org>
Signed-off-by: Stefan Metzmacher <metze@samba.org>
---
 fs/smb/smbdirect/accept.c     | 39 +++++++++++++++++++------------
 fs/smb/smbdirect/connect.c    | 32 +++++++++++++++++++-------
 fs/smb/smbdirect/connection.c |  8 +++----
 fs/smb/smbdirect/internal.h   |  4 ++++
 fs/smb/smbdirect/listen.c     |  6 ++---
 fs/smb/smbdirect/socket.c     | 43 +++++++++++++++++++++++++++++++++++
 6 files changed, 102 insertions(+), 30 deletions(-)

diff --git a/fs/smb/smbdirect/accept.c b/fs/smb/smbdirect/accept.c
index 5a33fcde3653..6ba1f8d8e2e0 100644
--- a/fs/smb/smbdirect/accept.c
+++ b/fs/smb/smbdirect/accept.c
@@ -114,9 +114,11 @@ int smbdirect_accept_connect_request(struct smbdirect_socket *sc,
 	 */
 	recv_io = NULL;
 
-	/* already checked with SMBDIRECT_CHECK_STATUS_WARN above */
-	WARN_ON_ONCE(sc->status != SMBDIRECT_SOCKET_CREATED);
-	sc->status = SMBDIRECT_SOCKET_RDMA_CONNECT_NEEDED;
+	if (!smbdirect_socket_set_status(sc, SMBDIRECT_SOCKET_CREATED,
+					 SMBDIRECT_SOCKET_RDMA_CONNECT_NEEDED)) {
+		ret = sc->first_error;
+		goto cleanup;
+	}
 
 	/*
 	 * We already negotiated sp->initiator_depth
@@ -139,9 +141,11 @@ int smbdirect_accept_connect_request(struct smbdirect_socket *sc,
 	conn_param.rnr_retry_count = SMBDIRECT_RDMA_CM_RNR_RETRY;
 	conn_param.flow_control = 0;
 
-	/* explicitly set above */
-	WARN_ON_ONCE(sc->status != SMBDIRECT_SOCKET_RDMA_CONNECT_NEEDED);
-	sc->status = SMBDIRECT_SOCKET_RDMA_CONNECT_RUNNING;
+	if (!smbdirect_socket_set_status(sc, SMBDIRECT_SOCKET_RDMA_CONNECT_NEEDED,
+					 SMBDIRECT_SOCKET_RDMA_CONNECT_RUNNING)) {
+		ret = sc->first_error;
+		goto cleanup;
+	}
 	ret = rdma_accept(sc->rdma.cm_id, &conn_param);
 	if (ret) {
 		smbdirect_log_rdma_event(sc, SMBDIRECT_LOG_ERR,
@@ -371,7 +375,9 @@ static void smbdirect_accept_negotiate_recv_work(struct work_struct *work)
 
 	if (SMBDIRECT_CHECK_STATUS_DISCONNECT(sc, SMBDIRECT_SOCKET_NEGOTIATE_NEEDED))
 		return;
-	sc->status = SMBDIRECT_SOCKET_NEGOTIATE_RUNNING;
+	if (!smbdirect_socket_set_status(sc, SMBDIRECT_SOCKET_NEGOTIATE_NEEDED,
+					 SMBDIRECT_SOCKET_NEGOTIATE_RUNNING))
+		return;
 
 	/*
 	 * Note recv_io is already part of the free list,
@@ -816,7 +822,9 @@ static int smbdirect_accept_rdma_event_handler(struct rdma_cm_id *id,
 		 */
 		if (SMBDIRECT_CHECK_STATUS_DISCONNECT(sc, SMBDIRECT_SOCKET_RDMA_CONNECT_RUNNING))
 			return 0;
-		sc->status = SMBDIRECT_SOCKET_NEGOTIATE_NEEDED;
+		if (!smbdirect_socket_set_status(sc, SMBDIRECT_SOCKET_RDMA_CONNECT_RUNNING,
+						 SMBDIRECT_SOCKET_NEGOTIATE_NEEDED))
+			return 0;
 		spin_lock_irqsave(&sc->cleanup_lock, flags);
 		if (!sc->first_error)
 			queue_work(sc->workqueues.accept, &sc->connect.work);
@@ -935,12 +943,15 @@ struct smbdirect_socket *smbdirect_socket_accept(struct smbdirect_socket *lsc,
 		 * a failed socket to the orphaned list,
 		 * like smbdirect_listen_orphan_socket() does,
 		 * and try the next one.
+		 *
+		 * smbdirect_socket_set_status() checks first_error
+		 * and changes the status under nsc->cleanup_lock,
+		 * like a concurrent teardown of nsc, so it can't
+		 * start in between.
 		 */
-		if (!READ_ONCE(nsc->first_error) &&
-		    cmpxchg(&nsc->status,
-			    SMBDIRECT_SOCKET_NEGOTIATE_RUNNING,
-			    SMBDIRECT_SOCKET_CONNECTED) ==
-		    SMBDIRECT_SOCKET_NEGOTIATE_RUNNING)
+		if (smbdirect_socket_set_status(nsc,
+						SMBDIRECT_SOCKET_NEGOTIATE_RUNNING,
+						SMBDIRECT_SOCKET_CONNECTED))
 			break;
 
 		smbdirect_log_rdma_event(nsc, SMBDIRECT_LOG_INFO,
@@ -974,7 +985,7 @@ struct smbdirect_socket *smbdirect_socket_accept(struct smbdirect_socket *lsc,
 	 * The caller expects a connected socket
 	 * now as there are no credits anyway,
 	 * above we already changed to SMBDIRECT_SOCKET_CONNECTED
-	 * under the lsc->listen.lock and with cmpxchg.
+	 * under the lsc->listen.lock with smbdirect_socket_set_status().
 	 *
 	 * Now we send the negotiation response in
 	 * order to grant credits to the peer,
diff --git a/fs/smb/smbdirect/connect.c b/fs/smb/smbdirect/connect.c
index fc834f8960fa..6c5504c0b0fc 100644
--- a/fs/smb/smbdirect/connect.c
+++ b/fs/smb/smbdirect/connect.c
@@ -70,7 +70,9 @@ static int smbdirect_connect_setup_connection(struct smbdirect_socket *sc)
 
 	if (SMBDIRECT_CHECK_STATUS_WARN(sc, SMBDIRECT_SOCKET_CREATED))
 		return -EINVAL;
-	sc->status = SMBDIRECT_SOCKET_RESOLVE_ADDR_NEEDED;
+	if (!smbdirect_socket_set_status(sc, SMBDIRECT_SOCKET_CREATED,
+					 SMBDIRECT_SOCKET_RESOLVE_ADDR_NEEDED))
+		return sc->first_error;
 
 	return 0;
 }
@@ -91,7 +93,9 @@ static int smbdirect_connect_resolve_addr(struct smbdirect_socket *sc,
 
 	if (SMBDIRECT_CHECK_STATUS_WARN(sc, SMBDIRECT_SOCKET_RESOLVE_ADDR_NEEDED))
 		return -EINVAL;
-	sc->status = SMBDIRECT_SOCKET_RESOLVE_ADDR_RUNNING;
+	if (!smbdirect_socket_set_status(sc, SMBDIRECT_SOCKET_RESOLVE_ADDR_NEEDED,
+					 SMBDIRECT_SOCKET_RESOLVE_ADDR_RUNNING))
+		return sc->first_error;
 	sc->rdma.expected_event = RDMA_CM_EVENT_ADDR_RESOLVED;
 	ret = rdma_resolve_addr(sc->rdma.cm_id, src_addr, dst_addr,
 				sp->resolve_addr_timeout_msec);
@@ -112,7 +116,9 @@ static int smbdirect_connect_resolve_route(struct smbdirect_socket *sc)
 
 	if (SMBDIRECT_CHECK_STATUS_DISCONNECT(sc, SMBDIRECT_SOCKET_RESOLVE_ROUTE_NEEDED))
 		return sc->first_error;
-	sc->status = SMBDIRECT_SOCKET_RESOLVE_ROUTE_RUNNING;
+	if (!smbdirect_socket_set_status(sc, SMBDIRECT_SOCKET_RESOLVE_ROUTE_NEEDED,
+					 SMBDIRECT_SOCKET_RESOLVE_ROUTE_RUNNING))
+		return sc->first_error;
 	sc->rdma.expected_event = RDMA_CM_EVENT_ROUTE_RESOLVED;
 	ret = rdma_resolve_route(sc->rdma.cm_id, sp->resolve_route_timeout_msec);
 	if (ret) {
@@ -219,7 +225,9 @@ static int smbdirect_connect_rdma_connect(struct smbdirect_socket *sc)
 
 	if (SMBDIRECT_CHECK_STATUS_DISCONNECT(sc, SMBDIRECT_SOCKET_RDMA_CONNECT_NEEDED))
 		return sc->first_error;
-	sc->status = SMBDIRECT_SOCKET_RDMA_CONNECT_RUNNING;
+	if (!smbdirect_socket_set_status(sc, SMBDIRECT_SOCKET_RDMA_CONNECT_NEEDED,
+					 SMBDIRECT_SOCKET_RDMA_CONNECT_RUNNING))
+		return sc->first_error;
 	sc->rdma.expected_event = RDMA_CM_EVENT_ESTABLISHED;
 	ret = rdma_connect_locked(sc->rdma.cm_id, &conn_param);
 	if (ret) {
@@ -313,7 +321,9 @@ static int smbdirect_connect_rdma_event_handler(struct rdma_cm_id *id,
 	case RDMA_CM_EVENT_ADDR_RESOLVED:
 		if (SMBDIRECT_CHECK_STATUS_DISCONNECT(sc, SMBDIRECT_SOCKET_RESOLVE_ADDR_RUNNING))
 			return 0;
-		sc->status = SMBDIRECT_SOCKET_RESOLVE_ROUTE_NEEDED;
+		if (!smbdirect_socket_set_status(sc, SMBDIRECT_SOCKET_RESOLVE_ADDR_RUNNING,
+						 SMBDIRECT_SOCKET_RESOLVE_ROUTE_NEEDED))
+			return 0;
 
 		ret = smbdirect_connect_resolve_route(sc);
 		if (ret)
@@ -323,7 +333,9 @@ static int smbdirect_connect_rdma_event_handler(struct rdma_cm_id *id,
 	case RDMA_CM_EVENT_ROUTE_RESOLVED:
 		if (SMBDIRECT_CHECK_STATUS_DISCONNECT(sc, SMBDIRECT_SOCKET_RESOLVE_ROUTE_RUNNING))
 			return 0;
-		sc->status = SMBDIRECT_SOCKET_RDMA_CONNECT_NEEDED;
+		if (!smbdirect_socket_set_status(sc, SMBDIRECT_SOCKET_RESOLVE_ROUTE_RUNNING,
+						 SMBDIRECT_SOCKET_RDMA_CONNECT_NEEDED))
+			return 0;
 
 		ret = smbdirect_connect_rdma_connect(sc);
 		if (ret)
@@ -335,7 +347,9 @@ static int smbdirect_connect_rdma_event_handler(struct rdma_cm_id *id,
 
 		if (SMBDIRECT_CHECK_STATUS_DISCONNECT(sc, SMBDIRECT_SOCKET_RDMA_CONNECT_RUNNING))
 			return 0;
-		sc->status = SMBDIRECT_SOCKET_NEGOTIATE_NEEDED;
+		if (!smbdirect_socket_set_status(sc, SMBDIRECT_SOCKET_RDMA_CONNECT_RUNNING,
+						 SMBDIRECT_SOCKET_NEGOTIATE_NEEDED))
+			return 0;
 
 		/*
 		 * Here we work around an inconsistency between
@@ -392,7 +406,9 @@ static int smbdirect_connect_negotiate_start(struct smbdirect_socket *sc)
 
 	if (SMBDIRECT_CHECK_STATUS_DISCONNECT(sc, SMBDIRECT_SOCKET_NEGOTIATE_NEEDED))
 		return sc->first_error;
-	sc->status = SMBDIRECT_SOCKET_NEGOTIATE_RUNNING;
+	if (!smbdirect_socket_set_status(sc, SMBDIRECT_SOCKET_NEGOTIATE_NEEDED,
+					 SMBDIRECT_SOCKET_NEGOTIATE_RUNNING))
+		return sc->first_error;
 
 	ret = smbdirect_connection_create_mem_pools(sc);
 	if (ret) {
diff --git a/fs/smb/smbdirect/connection.c b/fs/smb/smbdirect/connection.c
index 40b45759ebb3..832aef84dfc9 100644
--- a/fs/smb/smbdirect/connection.c
+++ b/fs/smb/smbdirect/connection.c
@@ -184,11 +184,9 @@ void smbdirect_connection_negotiation_done(struct smbdirect_socket *sc)
 	/*
 	 * We are done, so we can wake up the waiter.
 	 */
-	WARN_ONCE(sc->status == SMBDIRECT_SOCKET_CONNECTED,
-		  "status=%s first_error=%1pe",
-		  smbdirect_socket_status_string(sc->status),
-		  SMBDIRECT_DEBUG_ERR_PTR(sc->first_error));
-	sc->status = SMBDIRECT_SOCKET_CONNECTED;
+	if (!smbdirect_socket_set_status(sc, SMBDIRECT_SOCKET_NEGOTIATE_RUNNING,
+					 SMBDIRECT_SOCKET_CONNECTED))
+		return;
 
 done:
 	smbdirect_log_rdma_event(sc, SMBDIRECT_LOG_INFO,
diff --git a/fs/smb/smbdirect/internal.h b/fs/smb/smbdirect/internal.h
index 3215f76302f8..ecaf95f629b2 100644
--- a/fs/smb/smbdirect/internal.h
+++ b/fs/smb/smbdirect/internal.h
@@ -57,6 +57,10 @@ void __smbdirect_socket_schedule_cleanup(struct smbdirect_socket *sc,
 					 unsigned int line,
 					 int error,
 					 enum smbdirect_socket_status *force_status);
+bool smbdirect_socket_set_status(struct smbdirect_socket *sc,
+				 enum smbdirect_socket_status old_status,
+				 enum smbdirect_socket_status new_status);
+
 #define smbdirect_socket_schedule_cleanup(__sc, __error) \
 	__smbdirect_socket_schedule_cleanup(__sc, \
 		"smbdirect_socket_schedule_cleanup", SMBDIRECT_LOG_ERR, \
diff --git a/fs/smb/smbdirect/listen.c b/fs/smb/smbdirect/listen.c
index 2c4a2f249f45..56929202041f 100644
--- a/fs/smb/smbdirect/listen.c
+++ b/fs/smb/smbdirect/listen.c
@@ -111,9 +111,9 @@ int smbdirect_socket_listen(struct smbdirect_socket *sc, int backlog)
 			"try to listen on addr: %pISpsfc\n",
 			&sc->rdma.cm_id->route.addr.src_addr);
 
-	/* already checked above */
-	WARN_ON_ONCE(sc->status != SMBDIRECT_SOCKET_CREATED);
-	sc->status = SMBDIRECT_SOCKET_LISTENING;
+	if (!smbdirect_socket_set_status(sc, SMBDIRECT_SOCKET_CREATED,
+					 SMBDIRECT_SOCKET_LISTENING))
+		return sc->first_error;
 	sc->rdma.expected_event = RDMA_CM_EVENT_CONNECT_REQUEST;
 	rdma_lock_handler(sc->rdma.cm_id);
 	sc->rdma.cm_id->event_handler = smbdirect_listen_rdma_event_handler;
diff --git a/fs/smb/smbdirect/socket.c b/fs/smb/smbdirect/socket.c
index a1c0572a79ca..0497a3483e66 100644
--- a/fs/smb/smbdirect/socket.c
+++ b/fs/smb/smbdirect/socket.c
@@ -409,6 +409,49 @@ void __smbdirect_socket_schedule_cleanup(struct smbdirect_socket *sc,
 	queue_work(sc->workqueues.cleanup, &sc->disconnect_work);
 }
 
+/*
+ * Moves sc->status from @old_status to @new_status for the next step
+ * of the connection setup, unless the teardown already started. The
+ * teardown sets first_error under cleanup_lock before it changes the
+ * status, so either it sees @new_status and handles it, or we see
+ * first_error and leave the status of the teardown alone.
+ *
+ * The callers already checked @old_status with
+ * SMBDIRECT_CHECK_STATUS_*(), only the teardown can change it
+ * concurrently, anything else is an internal error, then we start
+ * the teardown ourselves, so that first_error is always set if we
+ * return false.
+ */
+bool smbdirect_socket_set_status(struct smbdirect_socket *sc,
+				 enum smbdirect_socket_status old_status,
+				 enum smbdirect_socket_status new_status)
+{
+	enum smbdirect_socket_status status;
+	unsigned long flags;
+	bool unexpected = false;
+	bool ok = false;
+
+	spin_lock_irqsave(&sc->cleanup_lock, flags);
+	status = sc->status;
+	if (!sc->first_error) {
+		unexpected = status != old_status;
+		if (likely(!unexpected)) {
+			WRITE_ONCE(sc->status, new_status);
+			ok = true;
+		}
+	}
+	spin_unlock_irqrestore(&sc->cleanup_lock, flags);
+
+	if (WARN_ONCE(unexpected,
+		      "status=%s instead of %s before changing to %s\n",
+		      smbdirect_socket_status_string(status),
+		      smbdirect_socket_status_string(old_status),
+		      smbdirect_socket_status_string(new_status)))
+		smbdirect_socket_schedule_cleanup(sc, -EINVAL);
+
+	return ok;
+}
+
 static void smbdirect_socket_cleanup_work(struct work_struct *work)
 {
 	struct smbdirect_socket *sc =
-- 
2.43.0

