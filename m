Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=144.76.82.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797454624;
	b=mKjLlt9XyVmgCE40VuPcQLeftJ0UsRdIfrcfgdHdEl+mIStMfukg26w5GFzWRdRi5S36
	 lIuF5YKin64r1dQHHVZxbCZOwjVsDEvLcBuyA1wDdmWaMEH++1qg1mWEPfyz+YVk81coQ
	 aCMPkOZ4xq1uplWmzZY22iTNDsv01xXhcaN3lZ77VDI3H7ZKhzz8ooCNk5gMY/5BJtTEI
	 T/fycf0s0QwU0/D9WeG0dELEkQJwlvePKvSnaZUFJCjD1OWZpA7fvQPzR9v082mm6glVi
	 6+7UAl/4MgjLJcVIdjQisCXoI/N2rjwrl15UKi7WQGGVkGKqguDmI8TN+toqHU4I7eQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797454624;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=gPXst/hVOzYL1HB4wvdAi04flchEe00aZpPEoS9XRIk=;
	b=5WrQXxkau7plXwGizzPgSGWXc3xVZHbQrA9ig88dfQoFHTR8GT+yg0pXvMCEA0F0XDxb
	 F68Q8JV1glDReYGdAzLa54WUNoxFJH4DEymuFnHpXRjuD8MTjFQoHSNxPUDls4goKJpZX
	 J5ZtMBYB2t4cb4oErEtR7pxl6S7yVkCsFmtxPgjeJJHCB8ARiSdo8kMiWg84DusdCzn4S
	 e3GcQzsoI7wd8XXJ+4HA9TkkthAxYWsvEDejMPjaU8xzZTibmcv12Ne2ZqVNamVuPpRZa
	 sEvqeUjEiSoQCyyLcf+A/9355a5KyNjz9wGtWz0VKSinx/ljHuZHXjJ9HtH7+1bbqzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samba.org;
	spf=pass smtp.mailfrom=samba.org;
	dkim=pass header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=TFj32roL;
	arc=none smtp.remote-ip=144.76.82.148
Received: from hr2.samba.org (hr2.samba.org [144.76.82.148])
	(using TLSv1.3 with cipher TLS_CHACHA20_POLY1305_SHA256 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F0C8606BF7C;
	Wed, 16 Dec 2026 20:57:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F0C8606BF7C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=samba.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samba.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (3072-bit key) header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=TFj32roL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=samba.org;
	s=42; h=Message-ID:Date:Cc:To:From;
	bh=gPXst/hVOzYL1HB4wvdAi04flchEe00aZpPEoS9XRIk=; b=TFj32roLQ8dv5geQdt4NkrMK7R
	YkXSDyShFlnrm1tTjlIS7ZDCzr/7+cgonjNcGSY92UPFJqQBxmGv3ZaWkHqftF4yBAxQlwl/YXkEC
	Div5/OnIPxwv79wohFcNfrMJEKIfH243JNH8/QXpGOrbLCYCLqq1cn/n//fDAM+r4xr4E/qFX0yhL
	nHxqRVida4H1f+atTuxluul3ciUzJ8WvVmey3iv3muSYBO0uBLJ4XR2ay3P0LmgWaAqPh+B+juLb3
	fjHJbZhi5Z8FqpX6LwPSi5gegOGINzC3S9a+jt/qCXJgmSbyrLDKs68LW9l2M2e3EhUj/A+k8VQrs
	RcKi+bVmuEBzouFAdZYdAebItZyzjMvvL1XwUNhe/tafEPQszef+HP1+N1XMcKFvxDsP55ja7kGv3
	Oe8omJiazj/xsj1D5vqeRfDRXft0pdpz8pmlkOggnLyw1hSTHuBAImTPuxx68Az7WuiR8xvuFniOq
	CWBtGfKH+azxIFG+/mQVd9ls;
Received: from [127.0.0.2] (localhost [127.0.0.1])
	by hr2.samba.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__ECDSA_SECP256R1_SHA256__CHACHA20_POLY1305:256)
	(Exim)
	id 1xdw3V-00000003pNX-1PhR;
	Wed, 16 Dec 2026 20:56:59 +0000
From: Stefan Metzmacher <metze@samba.org>
To: linux-cifs@vger.kernel.org,
	samba-technical@lists.samba.org
Cc: metze@samba.org,
	Sashiko <sashiko-bot@kernel.org>,
	stable@vger.kernel.org,
	Paulo Alcantara <pc@manguebit.org>,
	Namjae Jeon <linkinjeon@kernel.org>,
	Ronnie Sahlberg <ronniesahlberg@gmail.com>,
	Shyam Prasad N <sprasad@microsoft.com>,
	Tom Talpey <tom@talpey.com>,
	Bharath SM <bharathsm@microsoft.com>,
	Aaditya Kansal <aadityakansal390@gmail.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH v9 20/24] smb: client: don't release the transport under a sending request on exit
Date: Wed, 16 Dec 2026 21:54:12 +0100
Message-ID: <988c159b9b9e637c44282d26e74a7879246d3364.1797453368.git.metze@samba.org>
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

clean_demultiplex_info() releases server->ssocket and destroys the
SMB Direct connection without cifs_server_lock(), after just giving the
requests 125 ms to exit. But the senders use the transport under that
lock: __smb_send_rqst() and cond_sock_shutdown() use server->ssocket,
smbd_send() relies on server->smbd_conn not being destroyed while the
lock is held. A request that already passed the status checks can still
be sending, e.g. blocked in sock_sendmsg() for up to the send timeout,
when the server goes away, e.g. on umount or when a channel is removed:

CPU0                              cifsd
compound_send_recv()
  cifs_server_lock(server)
  __smb_send_rqst()
    smb_send_kvec()
      sock_sendmsg(ssocket)
                                  clean_demultiplex_info()
                                    msleep(125)
                                    sock_release(server->ssocket)
                                    server->ssocket = NULL
    tcp_sock_set_cork(ssocket->sk)  <-- use-after-free

The same happens with smbd_send() and smbd_destroy().

Release the transport under cifs_server_lock(), like
cifs_abort_connection() does, which waits for a request that is still
sending. But such a request may wait until the connection breaks: an
SMB Direct send for send credits, which can take minutes, as cifsd no
longer processes the received messages that would grant them, a TCP
send for up to the send timeout, again after each partial progress.
So disconnect the transport first with the new
cifs_shutdown_transport(), which wakes up such a sender, before waiting
for the lock.

For SMB Direct it uses the new smbd_shutdown(), which holds the
smbdirect socket via a reference. For TCP it calls
kernel_sock_shutdown() on server->ssocket, which is safe, as only cifsd
changes it once the server is visible (see below), under
cifs_server_lock(), and the other callers hold that lock.

The reconnect has the same problem: cifs_abort_connection() took
cifs_server_lock() before the transport was shut down or destroyed, so
it shuts it down first now as well, the extra shutdown in
cifs_tcp_ses_needs_reconnect() right before isn't needed anymore.
cond_sock_shutdown() only shut down a TCP socket, so a failed
smbd_send() that left the connection up didn't trigger the reconnect,
it uses cifs_shutdown_transport() now as well.

A send that fails as the transport was shut down on purpose isn't
logged as an error anymore, if the reconnect or the exit was started by
the time the send failed. smb_send_kvec() also gives up on an error
once the server is exiting, like during a reconnect, instead of retrying
the send, which can wait for the send timeout again, while cifsd waits
for the server mutex.

SMB1 reconnected from cifs_check_receive() after a failed signature
check, mostly in the context of a request, which could replace or
release server->ssocket while cifsd still used it without a lock, or
create a new socket after clean_demultiplex_info() released the old one,
which nobody would release. Let cifsd do the reconnect instead, like for
all other errors, by marking the server for a reconnect and shutting the
transport down with cond_sock_shutdown(), which doesn't shut down a new
socket, if cifsd already reconnected meanwhile, so that only cifsd
changes the transport.

The 125 ms sleep, which only gave the requests time to stop using the
transport, is not needed anymore. cifsd now waits for every holder of
cifs_server_lock() before it releases the transport, also e.g. for a
DNS upcall of the DFS target matching, which is bounded by its timeout.

An iWARP connection is only disconnected gracefully, so a send that
already waits for its send completions still waits until the
connection breaks, e.g. the provider timeout if the peer is gone. An
abortive disconnect needs support in smbdirect, that's left for a later
change.

With multichannel the channel server of a request can also go away
while it's still sending, when the channel is removed. Together with
"smb: client: let in-flight requests hold a TCP_Server_Info reference"
and "smb: client: let cifs_pick_channel() return the channel server
with a reference", which keep the struct of the server alive, the
request no longer uses freed memory then.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Fixes: 050b8c374019 ("smbd: Make upper layer decide when to destroy the transport")
Fixes: dc96f01d54cc ("smb: client: terminate session upon failed client required signing")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/bug/linux-b2a5f33e-1077-4269-bc27-c519be418784
Cc: stable@vger.kernel.org
Cc: Paulo Alcantara <pc@manguebit.org>
Cc: Namjae Jeon <linkinjeon@kernel.org>
Cc: Ronnie Sahlberg <ronniesahlberg@gmail.com>
Cc: Shyam Prasad N <sprasad@microsoft.com>
Cc: Tom Talpey <tom@talpey.com>
Cc: Bharath SM <bharathsm@microsoft.com>
Cc: Aaditya Kansal <aadityakansal390@gmail.com>
Cc: linux-cifs@vger.kernel.org
Cc: samba-technical@lists.samba.org
Cc: linux-kernel@vger.kernel.org
Signed-off-by: Stefan Metzmacher <metze@samba.org>
---
 fs/smb/client/cifsproto.h     |  2 ++
 fs/smb/client/connect.c       | 61 ++++++++++++++++++-----------------
 fs/smb/client/smb1transport.c | 12 ++++++-
 fs/smb/client/smbdirect.c     | 15 +++++++++
 fs/smb/client/smbdirect.h     |  2 ++
 fs/smb/client/transport.c     | 42 +++++++++++++++++-------
 6 files changed, 92 insertions(+), 42 deletions(-)

diff --git a/fs/smb/client/cifsproto.h b/fs/smb/client/cifsproto.h
index 5d9486d650cd..c7f006cfbb0e 100644
--- a/fs/smb/client/cifsproto.h
+++ b/fs/smb/client/cifsproto.h
@@ -88,6 +88,8 @@ void __delete_mid_locked(struct TCP_Server_Info *server,
 bool cifs_pending_mids_empty(struct TCP_Server_Info *server);
 bool cifs_mid_handle_status_pending(struct TCP_Server_Info *server,
 				    struct mid_q_entry *mid, char *buf);
+void cifs_shutdown_transport(struct TCP_Server_Info *server);
+void cond_sock_shutdown(struct TCP_Server_Info *server);
 void __release_mid(struct TCP_Server_Info *server,
 		   struct mid_q_entry *midEntry);
 void cifs_wake_up_task(struct TCP_Server_Info *server,
diff --git a/fs/smb/client/connect.c b/fs/smb/client/connect.c
index a51fcf56d955..f20407f1305b 100644
--- a/fs/smb/client/connect.c
+++ b/fs/smb/client/connect.c
@@ -305,6 +305,22 @@ cifs_mark_tcp_ses_conns_for_reconnect(struct TCP_Server_Info *server,
 	spin_unlock(&cifs_tcp_ses_lock);
 }
 
+/*
+ * Disconnect the transport without releasing it, which wakes up a
+ * request that is still sending on it under cifs_server_lock().
+ */
+void cifs_shutdown_transport(struct TCP_Server_Info *server)
+{
+	smbd_shutdown(server);
+
+	/*
+	 * Once the server is visible, only cifsd changes server->ssocket,
+	 * under cifs_server_lock(), which the other callers hold.
+	 */
+	if (server->ssocket)
+		kernel_sock_shutdown(server->ssocket, SHUT_RDWR);
+}
+
 static void
 cifs_abort_connection(struct TCP_Server_Info *server)
 {
@@ -316,13 +332,10 @@ cifs_abort_connection(struct TCP_Server_Info *server)
 
 	/* do not want to be sending data on a socket we are freeing */
 	cifs_dbg(FYI, "%s: tearing down socket\n", __func__);
+	/* wake up a request that is still sending, see clean_demultiplex_info() */
+	cifs_shutdown_transport(server);
 	cifs_server_lock(server);
 	if (server->ssocket) {
-		cifs_dbg(FYI, "State: 0x%x Flags: 0x%lx\n", server->ssocket->state,
-			 server->ssocket->flags);
-		kernel_sock_shutdown(server->ssocket, SHUT_WR);
-		cifs_dbg(FYI, "Post shutdown state: 0x%x Flags: 0x%lx\n", server->ssocket->state,
-			 server->ssocket->flags);
 		sock_release(server->ssocket);
 		server->ssocket = NULL;
 	} else if (cifs_rdma_enabled(server)) {
@@ -360,8 +373,6 @@ cifs_abort_connection(struct TCP_Server_Info *server)
 
 static bool cifs_tcp_ses_needs_reconnect(struct TCP_Server_Info *server, int num_targets)
 {
-	bool shutdown;
-
 	spin_lock(&server->srv_lock);
 	server->nr_targets = num_targets;
 	if (server->tcpStatus == CifsExiting) {
@@ -375,24 +386,11 @@ static bool cifs_tcp_ses_needs_reconnect(struct TCP_Server_Info *server, int num
 	trace_smb3_reconnect(server->current_mid, server->conn_id,
 			     server->hostname);
 
-	/*
-	 * Cover cases where sender tasks didn't manage to shutdown the socket
-	 * for some reason.
-	 */
-	shutdown = server->tcpStatus != CifsNeedReconnect ||
-		   server->need_sock_shutdown;
+	/* cifs_abort_connection() shuts the transport down right after */
 	server->need_sock_shutdown = false;
 	server->tcpStatus = CifsNeedReconnect;
 	spin_unlock(&server->srv_lock);
 
-	if (shutdown) {
-		cifs_server_lock(server);
-		if (server->ssocket)
-			/* Don't release it here/yet! */
-			kernel_sock_shutdown(server->ssocket, SHUT_RDWR);
-		cifs_server_unlock(server);
-	}
-
 	return true;
 }
 
@@ -401,9 +399,8 @@ static bool cifs_tcp_ses_needs_reconnect(struct TCP_Server_Info *server, int num
  * server is exiting, cifs_put_tcp_session() wakes up response_q after
  * setting CifsExiting.
  *
- * It's not interruptible on purpose, as cifs_reconnect() is also called
- * from user processes and a pending signal would remove the delay
- * between the attempts.
+ * It's not interruptible, only cifsd reconnects and its wait ends
+ * once the server is exiting, see above.
  */
 static void cifs_reconnect_wait_before_retry(struct TCP_Server_Info *server)
 {
@@ -649,10 +646,6 @@ static void cifs_reconnect_failed(struct TCP_Server_Info *server, bool local)
 	if (!local)
 		return;
 
-	/*
-	 * Not only cifsd, SMB1 also reconnects from cifs_check_receive()
-	 * in the context of a request.
-	 */
 	atomic_inc(&server->reconnect_local_failures);
 	wake_up_all(&server->response_q);
 }
@@ -1434,14 +1427,22 @@ clean_demultiplex_info(struct TCP_Server_Info *server)
 	 * out of SendReceive.
 	 */
 	wake_up_all(&server->request_q);
-	/* give those requests time to exit */
-	msleep(125);
+	/*
+	 * The senders use the transport under cifs_server_lock(), so
+	 * wait for a request that is still sending before releasing it,
+	 * like cifs_abort_connection() does. It may wait until the
+	 * connection breaks, e.g. an SMB Direct send for send credits,
+	 * so disconnect it first.
+	 */
+	cifs_shutdown_transport(server);
+	cifs_server_lock(server);
 	if (cifs_rdma_enabled(server))
 		smbd_destroy(server);
 	if (server->ssocket) {
 		sock_release(server->ssocket);
 		server->ssocket = NULL;
 	}
+	cifs_server_unlock(server);
 
 	if (!list_empty(&server->pending_mid_q)) {
 		struct mid_q_entry *mid_entry;
diff --git a/fs/smb/client/smb1transport.c b/fs/smb/client/smb1transport.c
index 4ba3a3316288..ded475ab8fd7 100644
--- a/fs/smb/client/smb1transport.c
+++ b/fs/smb/client/smb1transport.c
@@ -179,7 +179,17 @@ cifs_check_receive(struct mid_q_entry *mid, struct TCP_Server_Info *server,
 				 rc);
 
 			if (!(server->sec_mode & SECMODE_SIGN_REQUIRED)) {
-				cifs_reconnect(server, true);
+				/*
+				 * Let cifsd reconnect, it's the only one that
+				 * changes the transport.
+				 * cond_sock_shutdown() only shuts it down, if
+				 * cifsd didn't start the reconnect meanwhile,
+				 * which may already use a new socket.
+				 */
+				cifs_signal_cifsd_for_reconnect(server, false);
+				cifs_server_lock(server);
+				cond_sock_shutdown(server);
+				cifs_server_unlock(server);
 				return rc;
 			}
 		}
diff --git a/fs/smb/client/smbdirect.c b/fs/smb/client/smbdirect.c
index df49788d5d65..34f9db96ad78 100644
--- a/fs/smb/client/smbdirect.c
+++ b/fs/smb/client/smbdirect.c
@@ -411,6 +411,21 @@ static void smbd_put_socket(struct smbdirect_socket *sc)
 }
 
 /*
+ * Disconnect the connection without destroying it, this wakes up a
+ * sender that waits in smbd_send(), e.g. for send credits.
+ */
+void smbd_shutdown(struct TCP_Server_Info *server)
+{
+	struct smbdirect_socket *sc = smbd_get_socket(server);
+
+	if (!sc)
+		return;
+
+	smbdirect_socket_shutdown(sc);
+	smbd_put_socket(sc);
+}
+
+/*
  * Copy the current smbdirect socket parameters into *sp, so each caller
  * gets its own stable snapshot. server->smbd_conn and its socket can be
  * destroyed at any time, so we can't return a pointer into the socket,
diff --git a/fs/smb/client/smbdirect.h b/fs/smb/client/smbdirect.h
index ba67bddf5907..ae8ac65fb32c 100644
--- a/fs/smb/client/smbdirect.h
+++ b/fs/smb/client/smbdirect.h
@@ -40,6 +40,7 @@ int smbd_get_parameters(struct TCP_Server_Info *server,
 int smbd_reconnect(struct TCP_Server_Info *server);
 /* Destroy SMBDirect session */
 void smbd_destroy(struct TCP_Server_Info *server);
+void smbd_shutdown(struct TCP_Server_Info *server);
 
 /* Interface for carrying upper layer I/O through send/recv */
 int smbd_recv(struct smbd_connection *info, struct msghdr *msg);
@@ -65,6 +66,7 @@ static inline void smbd_set_connection(struct TCP_Server_Info *server,
 				       struct smbd_connection *info) {}
 static inline int smbd_reconnect(struct TCP_Server_Info *server) {return -1; }
 static inline void smbd_destroy(struct TCP_Server_Info *server) {}
+static inline void smbd_shutdown(struct TCP_Server_Info *server) {}
 static inline int smbd_recv(struct smbd_connection *info, struct msghdr *msg) {return -1; }
 static inline int smbd_send(struct TCP_Server_Info *server, int num_rqst, struct smb_rqst *rqst) {return -1; }
 #endif
diff --git a/fs/smb/client/transport.c b/fs/smb/client/transport.c
index 077630e9d062..744e26d55286 100644
--- a/fs/smb/client/transport.c
+++ b/fs/smb/client/transport.c
@@ -237,6 +237,7 @@ smb_send_kvec(struct TCP_Server_Info *server, struct msghdr *smb_msg,
 	int rc = 0;
 	int retries = 0;
 	struct socket *ssocket = server->ssocket;
+	enum statusEnum status;
 
 	*sent = 0;
 
@@ -266,13 +267,21 @@ smb_send_kvec(struct TCP_Server_Info *server, struct msghdr *smb_msg,
 			rc = sock_sendmsg(ssocket, smb_msg);
 
 		/*
-		 * If need to reconnect, blame it for any non-interrupt error
-		 * and bail out early, even if -EAGAIN;  reconnect will never
-		 * happen in parallel as cifs_reconnect() needs server mutex
-		 * (which we're already holding), so it's pointless to retry.
+		 * If need to reconnect or the server is exiting, blame it
+		 * for any non-interrupt error and bail out early, even if
+		 * -EAGAIN; the transport may have been shut down for the
+		 * reconnect or the exit on purpose, which doesn't need the
+		 * server mutex, while releasing and replacing it does, which
+		 * we're holding, so it's pointless to retry, cifsd may wait
+		 * for the mutex. The exception is ip_rfc1001_connect(), which
+		 * cifsd calls during the reconnect on a new socket, which
+		 * isn't shut down, there an -EAGAIN after the send timeout
+		 * isn't retried either.
 		 */
+		status = READ_ONCE(server->tcpStatus);
 		if (unlikely(rc <= 0 && !is_interrupt_error(rc) &&
-			     READ_ONCE(server->tcpStatus) == CifsNeedReconnect))
+			     (status == CifsNeedReconnect ||
+			      status == CifsExiting)))
 			return -ECONNRESET;
 
 		if (rc == -EAGAIN) {
@@ -341,6 +350,7 @@ int __smb_send_rqst(struct TCP_Server_Info *server, int num_rqst,
 	struct socket *ssocket = server->ssocket;
 	struct msghdr smb_msg = {};
 	__be32 rfc1002_marker;
+	enum statusEnum status;
 
 	cifs_in_send_inc(server);
 	if (cifs_rdma_enabled(server)) {
@@ -348,6 +358,7 @@ int __smb_send_rqst(struct TCP_Server_Info *server, int num_rqst,
 		rc = -EAGAIN;
 		if (server->smbd_conn)
 			rc = smbd_send(server, num_rqst, rqst);
+		status = READ_ONCE(server->tcpStatus);
 		goto smbd_done;
 	}
 
@@ -445,6 +456,9 @@ int __smb_send_rqst(struct TCP_Server_Info *server, int num_rqst,
 	/* uncork it */
 	tcp_sock_set_cork(ssocket->sk, false);
 
+	/* after the send, before the partial send below signals cifsd */
+	status = READ_ONCE(server->tcpStatus);
+
 	if ((total_len > 0) && (total_len != send_length)) {
 		cifs_dbg(FYI, "partial send (wanted=%u sent=%zu): terminating session\n",
 			 send_length, total_len);
@@ -464,8 +478,14 @@ int __smb_send_rqst(struct TCP_Server_Info *server, int num_rqst,
 	 * to retry the connection and hope it goes away.
 	 */
 	if (rc < 0 && rc != -EINTR && rc != -EAGAIN) {
-		cifs_server_dbg(VFS, "Error %d sending data on socket to server\n",
-			 rc);
+		/*
+		 * If a reconnect or the exit was started by the time the
+		 * send failed, the transport was most likely shut down on
+		 * purpose, that's not worth an error message.
+		 */
+		if (status != CifsNeedReconnect && status != CifsExiting)
+			cifs_server_dbg(VFS, "Error %d sending data on socket to server\n",
+					rc);
 		rc = -ECONNABORTED;
 		cifs_signal_cifsd_for_reconnect(server, false);
 	} else if (rc > 0)
@@ -762,7 +782,7 @@ int wait_for_response(struct TCP_Server_Info *server, struct mid_q_entry *mid)
 	return 0;
 }
 
-static void cond_sock_shutdown(struct TCP_Server_Info *server)
+void cond_sock_shutdown(struct TCP_Server_Info *server)
 {
 	bool shutdown;
 
@@ -773,13 +793,13 @@ static void cond_sock_shutdown(struct TCP_Server_Info *server)
 	 * No need to check status, ->need_sock_shutdown is only set when it's
 	 * CifsNeedReconnect.
 	 */
-	shutdown = server->need_sock_shutdown && server->ssocket;
+	shutdown = server->need_sock_shutdown;
 	server->need_sock_shutdown = false;
 	spin_unlock(&server->srv_lock);
 
+	/* Don't release it here/yet! */
 	if (shutdown)
-		/* Don't release it here/yet! */
-		kernel_sock_shutdown(server->ssocket, SHUT_RDWR);
+		cifs_shutdown_transport(server);
 }
 
 static int
-- 
2.43.0

