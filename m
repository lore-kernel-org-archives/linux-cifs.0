Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=144.76.82.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796996480;
	b=iNVtPnqzEc1mge16QDXB04PQPdbDfQYbf4qqTO79NrDg+Qt4Da42iJjivunUTOpf/YO2
	 ZVHKq7+oUJxJG/dlKcWT5/x7ZbHupL7YkEqJRbohT0lnjbcT8hMwZCI6j+OGQTm0Hj+vT
	 6/iGlyzfJanxqtgW8r1KV6H14iCe3abQXCm3zijgRg0Q9HiBpgl+ksSVMB/Lzky2E/S8Z
	 Ws3msgHE+S3T9QV/83CjR+NOFDn+I+Y6cW+N0M3Buid7CVuRnla1LZ0hKKWAigvwaG0o+
	 dfYeEgNPVtgg7W5vnkiGL14KywkheNAfqJDR6kvrXIrOGVR63CuRHqC7m7FrW+cfWtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796996480;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/JPwXDwAPY7+TfXnyW40dUH8dIVD1vIMy1xJzuRtB3g=;
	b=InV3rq0i+tsBcGjJj6FDZxegPZbGqkrF/J2gRTYRFmje6XXoh26vDnKn9H30PzBIjs8T
	 VRzA5Hr9eg7tI5BQfmPZiGvN4gRRPbt8FozXirAU7y36nOjxrZgfjJ/8kOYhKo0YPMq2s
	 CnEAAP9v6gNVEQt44w8ReF4ZvIi4/OnuQWCJBaGCGTjF6RtA2YkdSJ52xsgTw1dlExMun
	 XLgvikolqqBZPNPg77LFjvUnw1ELr5IwDbZ9UV211ZH6swMw2eO+6PsGGMQm6lQdtJ9kT
	 v58u/OvTHhRNPmSP+iuVKOwUZB/yKUCblkhBvPw67jdRcOHA9q9N/aG7CLVV/0faXpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samba.org;
	spf=pass smtp.mailfrom=samba.org;
	dkim=pass header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=NhnpLjPg;
	arc=none smtp.remote-ip=144.76.82.148
Received: from hr2.samba.org (hr2.samba.org [144.76.82.148])
	(using TLSv1.3 with cipher TLS_CHACHA20_POLY1305_SHA256 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5E8B606A329;
	Fri, 11 Dec 2026 13:41:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5E8B606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=samba.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samba.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (3072-bit key) header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=NhnpLjPg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=samba.org;
	s=42; h=Message-ID:Date:Cc:To:From;
	bh=/JPwXDwAPY7+TfXnyW40dUH8dIVD1vIMy1xJzuRtB3g=; b=NhnpLjPgeQ2pByu03qNGyffr1p
	ijvGoHP76fYzK/TO/mQGHG+DR+Ig0OJRPRe+nQIurvmUGKJ3Xy3feGQU2QTSU0jYLqrvl+631O9sk
	tCKDRYQ7Wa/yBW1mKw3yCuBA6VbbrraKHSqbHldTl8VonuuFTtCxLzNKWNWT3Gyao2NEs3Yxtu6A1
	18qqbiBAr4U4LJI7XFu3BeQsdKx46G9NmJiEG4x3dXmS29JGiRYxlJYGIg7FhJtxoW9gWPMZ1HZKP
	6wLa+Ti4kKrB0dNKFA/UpUYfY+rT4Q4++uR7J4qdxE/eMQctHoQ19ZbEjs49iqF1RAjjaIDh5S1uh
	rfH+kjmNehzujXRwwH26P2iGynnA5E5N+/lqe3nEOEFZVbIXG884owER5qy98mrn0ZCU2DW3bT4ax
	rWFECV3GPzZ0fQ94/JDqVbN31xEYv76MtcvF1NU9EQjigLA9i664mUKTmLTI4uTclPlzMJzMCtDse
	5q3L4/inV9G/NOLcGl1iqQFq;
Received: from [127.0.0.2] (localhost [127.0.0.1])
	by hr2.samba.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__ECDSA_SECP256R1_SHA256__CHACHA20_POLY1305:256)
	(Exim)
	id 1xc0s4-00000002DU6-0SyL;
	Fri, 11 Dec 2026 13:41:12 +0000
From: Stefan Metzmacher <metze@samba.org>
To: linux-cifs@vger.kernel.org,
	samba-technical@lists.samba.org
Cc: metze@samba.org,
	stable@vger.kernel.org,
	Namjae Jeon <linkinjeon@kernel.org>,
	Paulo Alcantara <pc@manguebit.org>,
	Ronnie Sahlberg <ronniesahlberg@gmail.com>,
	Shyam Prasad N <sprasad@microsoft.com>,
	Tom Talpey <tom@talpey.com>,
	Bharath SM <bharathsm@microsoft.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH v6 10/18] smb: smbdirect: don't let the initial rdma_cm handler free the cm_id
Date: Fri, 11 Dec 2026 14:39:46 +0100
Message-ID: <f6cdf2796311d951478b7ded88a9bffcc075ac85.1796995435.git.metze@samba.org>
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

Until the connect or the accept replaces it, a socket uses
smbdirect_socket_rdma_event_handler(), which was meant to never be
called. It cleared sc->rdma.cm_id without a lock and returned -ESTALE,
which makes the rdma_cm destroy the cm_id.

But after smbdirect_socket_bind() to a specific address the cm_id is
attached to an RDMA device, so a device removal or an address change
can arrive before the connect or listen. The rdma_cm then freed the
cm_id, while the socket still used it in smbdirect_connect() or
smbdirect_socket_destroy(), a use-after-free or NULL dereference.

Keep the cm_id, it belongs to the socket, which destroys it when it's
released, and return 0. Record the error with
smbdirect_socket_schedule_cleanup(), like the other handlers do, which
also changes the status, an address change with -ECONNABORTED like the
connect and listen handlers. Only warn about other events, the expected
ones are logged at INFO level with smbdirect_log_rdma_event(), like in
the other handlers, instead of pr_err(). As the status of a bound
socket can change that way, smbdirect_socket_set_initial_parameters()
and smbdirect_socket_set_kernel_settings() return the recorded error
instead of warning about the status, it's set before the status.

The initial handler runs under the handler lock until
smbdirect_connect() or smbdirect_socket_listen() replace it, so check
the error and the status, change the status and replace the handler
under the handler lock in both, nothing reaches the initial handler
after that:

  - smbdirect_connect() returns the recorded error instead of
    -ENOTCONN. It only keeps its early check of first_error, which
    can't return a wrong error, the status check moves into
    smbdirect_connect_setup_connection(), which returns -EALREADY for
    a socket that isn't new anymore instead of a warning. Otherwise an
    event just after the check would let the connect fail with
    -EALREADY instead of the recorded error, so e.g. a soft mount of
    cifs wouldn't see a local error and would wait for the next
    reconnect attempt.

  - smbdirect_socket_listen() checks again under the handler lock
    before it changes the status to LISTENING, otherwise an event in
    between would disconnect the listener right after
    smbdirect_socket_listen() returned success.

This is a prerequisite for "smb: client: let SMB Direct connections
use the srcaddr= mount option", which binds the socket before the
connect.

Events that arrive after the handler was replaced go to the connect or
listen handler, which record them, so smbdirect_connect_resolve_addr()
returns that recorded error instead of -EINVAL, also if it made
rdma_resolve_addr() fail, and smbdirect_socket_listen() returns it
instead of -EINVAL or success, also if it made rdma_listen() fail or
tore the listener down before rdma_listen() returned. After a failed
rdma_resolve_addr() or rdma_listen() both look at the error under the
handler lock with the new smbdirect_socket_wait_handler_error(), as the
rdma_cm changes the state of the cm_id under it before it calls the
handler, which records the error only after that.

Fixes: dce268ffcddc ("smb: smbdirect: introduce smbdirect_socket_init_{new,accepting}() and helpers")
Cc: stable@vger.kernel.org
Cc: Namjae Jeon <linkinjeon@kernel.org>
Cc: Paulo Alcantara <pc@manguebit.org>
Cc: Ronnie Sahlberg <ronniesahlberg@gmail.com>
Cc: Shyam Prasad N <sprasad@microsoft.com>
Cc: Tom Talpey <tom@talpey.com>
Cc: Bharath SM <bharathsm@microsoft.com>
Cc: linux-cifs@vger.kernel.org
Cc: samba-technical@lists.samba.org
Cc: linux-kernel@vger.kernel.org
Signed-off-by: Stefan Metzmacher <metze@samba.org>
---
 fs/smb/smbdirect/accept.c   | 10 ++--
 fs/smb/smbdirect/connect.c  | 60 ++++++++++++++++-------
 fs/smb/smbdirect/internal.h |  1 +
 fs/smb/smbdirect/listen.c   | 37 +++++++++++----
 fs/smb/smbdirect/socket.c   | 94 +++++++++++++++++++++++++++----------
 5 files changed, 147 insertions(+), 55 deletions(-)

diff --git a/fs/smb/smbdirect/accept.c b/fs/smb/smbdirect/accept.c
index d9e2fea73e38..671c7f6d6998 100644
--- a/fs/smb/smbdirect/accept.c
+++ b/fs/smb/smbdirect/accept.c
@@ -34,11 +34,11 @@ int smbdirect_accept_connect_request(struct smbdirect_socket *sc,
 	 * cleanup and returns 0 to the rdma_cm core, which keeps the cm_id, so
 	 * the cm_id must already carry smbdirect_accept_rdma_event_handler():
 	 * it turns any unexpected event (e.g. RDMA_CM_EVENT_DEVICE_REMOVAL)
-	 * into a clean smbdirect_socket_schedule_cleanup(). Otherwise the
-	 * placeholder smbdirect_socket_rdma_event_handler() installed by
-	 * smbdirect_socket_init_accepting() stays in place and returns -ESTALE,
-	 * which makes the rdma_cm core destroy the cm_id behind the back of our
-	 * pending teardown.
+	 * into a clean smbdirect_socket_schedule_cleanup(), with the
+	 * error handling of the accept. The placeholder
+	 * smbdirect_socket_rdma_event_handler() installed by
+	 * smbdirect_socket_init_accepting() would also keep the cm_id, but
+	 * only knows the generic error.
 	 */
 	sc->rdma.expected_event = RDMA_CM_EVENT_ESTABLISHED;
 	sc->rdma.cm_id->event_handler = smbdirect_accept_rdma_event_handler;
diff --git a/fs/smb/smbdirect/connect.c b/fs/smb/smbdirect/connect.c
index 98ee25c0c334..e7db80587e8d 100644
--- a/fs/smb/smbdirect/connect.c
+++ b/fs/smb/smbdirect/connect.c
@@ -29,11 +29,14 @@ int smbdirect_connect(struct smbdirect_socket *sc, const struct sockaddr *dst)
 	};
 	int ret;
 
+	/*
+	 * E.g. the initial rdma_cm handler recorded a device removal
+	 * after smbdirect_socket_bind(). The status is only checked by
+	 * smbdirect_connect_setup_connection() under the handler lock,
+	 * as the initial handler may change it at any time before.
+	 */
 	if (sc->first_error)
-		return -ENOTCONN;
-
-	if (sc->status != SMBDIRECT_SOCKET_CREATED)
-		return -EALREADY;
+		return sc->first_error;
 
 	if (WARN_ON_ONCE(!sc->rdma.cm_id))
 		return -EINVAL;
@@ -42,14 +45,14 @@ int smbdirect_connect(struct smbdirect_socket *sc, const struct sockaddr *dst)
 	if (src_addr.sa.sa_family != AF_UNSPEC)
 		src = &src_addr.sa;
 
-	smbdirect_log_rdma_event(sc, SMBDIRECT_LOG_INFO,
-		"connect: src: %pISpsfc dst: %pISpsfc\n",
-		src, dst);
-
 	ret = smbdirect_connect_setup_connection(sc);
 	if (ret)
 		return ret;
 
+	smbdirect_log_rdma_event(sc, SMBDIRECT_LOG_INFO,
+		"connect: src: %pISpsfc dst: %pISpsfc\n",
+		src, dst);
+
 	ret = smbdirect_connect_resolve_addr(sc, src, dst);
 	if (ret)
 		return ret;
@@ -64,17 +67,28 @@ EXPORT_SYMBOL_GPL(smbdirect_connect);
 
 static int smbdirect_connect_setup_connection(struct smbdirect_socket *sc)
 {
+	int ret = 0;
+
+	/*
+	 * The initial handler runs under the handler lock, it may have
+	 * recorded an error and changed the status, so check both and
+	 * replace it under the same lock, nothing reaches it after that.
+	 */
 	rdma_lock_handler(sc->rdma.cm_id);
-	sc->rdma.cm_id->event_handler = smbdirect_connect_rdma_event_handler;
+	if (sc->first_error) {
+		ret = sc->first_error;
+	} else if (sc->status != SMBDIRECT_SOCKET_CREATED) {
+		ret = -EALREADY;
+	} else if (!smbdirect_socket_set_status(sc, SMBDIRECT_SOCKET_CREATED,
+						SMBDIRECT_SOCKET_RESOLVE_ADDR_NEEDED)) {
+		ret = sc->first_error;
+	} else {
+		sc->rdma.expected_event = RDMA_CM_EVENT_ADDR_RESOLVED;
+		sc->rdma.cm_id->event_handler = smbdirect_connect_rdma_event_handler;
+	}
 	rdma_unlock_handler(sc->rdma.cm_id);
 
-	if (SMBDIRECT_CHECK_STATUS_WARN(sc, SMBDIRECT_SOCKET_CREATED))
-		return -EINVAL;
-	if (!smbdirect_socket_set_status(sc, SMBDIRECT_SOCKET_CREATED,
-					 SMBDIRECT_SOCKET_RESOLVE_ADDR_NEEDED))
-		return sc->first_error;
-
-	return 0;
+	return ret;
 }
 
 static int smbdirect_connect_resolve_addr(struct smbdirect_socket *sc,
@@ -91,15 +105,25 @@ static int smbdirect_connect_resolve_addr(struct smbdirect_socket *sc,
 		src_addr = NULL;
 	dst_addr = (struct sockaddr *)dst;
 
+	/*
+	 * After smbdirect_connect_setup_connection() replaced the
+	 * initial handler, smbdirect_connect_rdma_event_handler()
+	 * records events, e.g. a device removal, return that error.
+	 */
 	if (SMBDIRECT_CHECK_STATUS_WARN(sc, SMBDIRECT_SOCKET_RESOLVE_ADDR_NEEDED))
-		return -EINVAL;
+		return READ_ONCE(sc->first_error) ?: -EINVAL;
 	if (!smbdirect_socket_set_status(sc, SMBDIRECT_SOCKET_RESOLVE_ADDR_NEEDED,
 					 SMBDIRECT_SOCKET_RESOLVE_ADDR_RUNNING))
 		return sc->first_error;
-	sc->rdma.expected_event = RDMA_CM_EVENT_ADDR_RESOLVED;
+	/* expected_event was set with the handler */
 	ret = rdma_resolve_addr(sc->rdma.cm_id, src_addr, dst_addr,
 				sp->resolve_addr_timeout_msec);
 	if (ret) {
+		/*
+		 * A recorded event, e.g. a device removal, is the
+		 * reason rdma_resolve_addr() failed, return its error.
+		 */
+		ret = smbdirect_socket_wait_handler_error(sc, ret);
 		smbdirect_log_rdma_event(sc, SMBDIRECT_LOG_ERR,
 			"rdma_resolve_addr() failed %1pe\n",
 			SMBDIRECT_DEBUG_ERR_PTR(ret));
diff --git a/fs/smb/smbdirect/internal.h b/fs/smb/smbdirect/internal.h
index ecaf95f629b2..426f40e79da8 100644
--- a/fs/smb/smbdirect/internal.h
+++ b/fs/smb/smbdirect/internal.h
@@ -60,6 +60,7 @@ void __smbdirect_socket_schedule_cleanup(struct smbdirect_socket *sc,
 bool smbdirect_socket_set_status(struct smbdirect_socket *sc,
 				 enum smbdirect_socket_status old_status,
 				 enum smbdirect_socket_status new_status);
+int smbdirect_socket_wait_handler_error(struct smbdirect_socket *sc, int error);
 
 #define smbdirect_socket_schedule_cleanup(__sc, __error) \
 	__smbdirect_socket_schedule_cleanup(__sc, \
diff --git a/fs/smb/smbdirect/listen.c b/fs/smb/smbdirect/listen.c
index 30b730540e5f..435ba09d8f54 100644
--- a/fs/smb/smbdirect/listen.c
+++ b/fs/smb/smbdirect/listen.c
@@ -91,12 +91,6 @@ int smbdirect_socket_listen(struct smbdirect_socket *sc, int backlog)
 	if (!backlog)
 		backlog = 1; /* use 1 as default for now */
 
-	if (sc->first_error)
-		return -EINVAL;
-
-	if (sc->status != SMBDIRECT_SOCKET_CREATED)
-		return -EINVAL;
-
 	if (WARN_ON_ONCE(!sc->rdma.cm_id))
 		return -EINVAL;
 
@@ -111,11 +105,24 @@ int smbdirect_socket_listen(struct smbdirect_socket *sc, int backlog)
 			"try to listen on addr: %pISpsfc\n",
 			&sc->rdma.cm_id->route.addr.src_addr);
 
+	/*
+	 * The initial rdma_cm handler runs under the handler lock, it may
+	 * have recorded an error and changed the status, e.g. for a device
+	 * removal after smbdirect_socket_bind(), so check both and replace
+	 * it under the same lock.
+	 */
+	rdma_lock_handler(sc->rdma.cm_id);
+	if (sc->first_error || sc->status != SMBDIRECT_SOCKET_CREATED) {
+		ret = sc->first_error ?: -EINVAL;
+		rdma_unlock_handler(sc->rdma.cm_id);
+		return ret;
+	}
 	if (!smbdirect_socket_set_status(sc, SMBDIRECT_SOCKET_CREATED,
-					 SMBDIRECT_SOCKET_LISTENING))
+					 SMBDIRECT_SOCKET_LISTENING)) {
+		rdma_unlock_handler(sc->rdma.cm_id);
 		return sc->first_error;
+	}
 	sc->rdma.expected_event = RDMA_CM_EVENT_CONNECT_REQUEST;
-	rdma_lock_handler(sc->rdma.cm_id);
 	sc->rdma.cm_id->event_handler = smbdirect_listen_rdma_event_handler;
 	rdma_unlock_handler(sc->rdma.cm_id);
 
@@ -137,6 +144,12 @@ int smbdirect_socket_listen(struct smbdirect_socket *sc, int backlog)
 	ret = rdma_listen(sc->rdma.cm_id, backlog);
 	if (ret) {
 		/*
+		 * A recorded event, e.g. a device removal, is the
+		 * reason rdma_listen() failed, return its error.
+		 */
+		ret = smbdirect_socket_wait_handler_error(sc, ret);
+
+		/*
 		 * This sets first_error under cleanup_lock,
 		 * changes the status to SMBDIRECT_SOCKET_DISCONNECTED
 		 * and queues disconnect_work.
@@ -182,6 +195,14 @@ int smbdirect_socket_listen(struct smbdirect_socket *sc, int backlog)
 			&sc->rdma.cm_id->route.addr.src_addr);
 
 	/*
+	 * An event after the handler was replaced, e.g. an address
+	 * change of a bound listener, may already have torn it down,
+	 * while rdma_listen() still succeeded.
+	 */
+	if (READ_ONCE(sc->first_error))
+		return sc->first_error;
+
+	/*
 	 * The rest happens async via smbdirect_listen_rdma_event_handler()
 	 */
 	return 0;
diff --git a/fs/smb/smbdirect/socket.c b/fs/smb/smbdirect/socket.c
index 2a21eeebe466..cf893436579d 100644
--- a/fs/smb/smbdirect/socket.c
+++ b/fs/smb/smbdirect/socket.c
@@ -28,27 +28,63 @@ static int smbdirect_socket_rdma_event_handler(struct rdma_cm_id *id,
 					       struct rdma_cm_event *event)
 {
 	struct smbdirect_socket *sc = id->context;
-	int ret = -ESTALE;
+	unsigned int lvl = SMBDIRECT_LOG_INFO;
+	int ret = -ECONNABORTED;
 
 	/*
-	 * This should be replaced before any real work
-	 * starts! So it should never be called!
+	 * This is the handler until the connect, listen or accept
+	 * replaces it.
+	 * After smbdirect_socket_bind() a device removal or an address
+	 * change can already arrive here. The cm_id still belongs to the
+	 * socket, which destroys it when it's released, so it must not
+	 * be cleared and 0 must be returned, any other value would let
+	 * the rdma_cm destroy the cm_id while the socket still uses it.
+	 * The error is recorded, so that the following connect fails.
 	 */
 
-	if (event->event == RDMA_CM_EVENT_DEVICE_REMOVAL)
+	switch (event->event) {
+	case RDMA_CM_EVENT_DEVICE_REMOVAL:
 		ret = -ENETDOWN;
-	if (IS_ERR(SMBDIRECT_DEBUG_ERR_PTR(event->status)))
-		ret = event->status;
-	pr_err("%s (first_error=%1pe, expected=%s) => event=%s status=%d => ret=%1pe\n",
+		break;
+	case RDMA_CM_EVENT_ADDR_CHANGE:
+		/* the same as the connect and listen handlers */
+		break;
+	default:
+		if (IS_ERR(SMBDIRECT_DEBUG_ERR_PTR(event->status)))
+			ret = event->status;
+		WARN_ONCE(1, "%s: unexpected event %s\n",
+			  __func__, rdma_event_msg(event->event));
+		lvl = SMBDIRECT_LOG_ERR;
+		break;
+	}
+
+	smbdirect_log_rdma_event(sc, lvl,
+		"%s (first_error=%1pe, expected=%s) => event=%s status=%d => ret=%1pe\n",
 		smbdirect_socket_status_string(sc->status),
 		SMBDIRECT_DEBUG_ERR_PTR(sc->first_error),
 		rdma_event_msg(sc->rdma.expected_event),
 		rdma_event_msg(event->event),
 		event->status,
 		SMBDIRECT_DEBUG_ERR_PTR(ret));
-	WARN_ONCE(1, "%s should not be called!\n", __func__);
-	sc->rdma.cm_id = NULL;
-	return -ESTALE;
+	smbdirect_socket_schedule_cleanup_lvl(sc, lvl, ret);
+	return 0;
+}
+
+/*
+ * The rdma_cm changes the state of the cm_id under the handler lock
+ * before it calls the event handler, which records the error only
+ * after that. So after an rdma_cm call failed, e.g. because of a
+ * device removal, wait for such a handler under the same lock and
+ * return the error it recorded instead of the one of the call.
+ */
+int smbdirect_socket_wait_handler_error(struct smbdirect_socket *sc, int error)
+{
+	rdma_lock_handler(sc->rdma.cm_id);
+	if (sc->first_error)
+		error = sc->first_error;
+	rdma_unlock_handler(sc->rdma.cm_id);
+
+	return error;
 }
 
 int smbdirect_socket_init_new(struct net *net, struct smbdirect_socket *sc)
@@ -154,14 +190,19 @@ int smbdirect_socket_set_initial_parameters(struct smbdirect_socket *sc,
 					    const struct smbdirect_socket_parameters *sp)
 {
 	/*
-	 * This is only allowed before connect or accept
+	 * This is only allowed before connect or accept, it's not a
+	 * warning, as the initial rdma_cm handler changes the status of
+	 * a bound socket, e.g. for a device removal, then return the
+	 * error it recorded.
 	 */
-	WARN_ONCE(sc->status != SMBDIRECT_SOCKET_CREATED,
-		  "status=%s first_error=%1pe",
-		  smbdirect_socket_status_string(sc->status),
-		  SMBDIRECT_DEBUG_ERR_PTR(sc->first_error));
-	if (sc->status != SMBDIRECT_SOCKET_CREATED)
-		return -EINVAL;
+	if (sc->status != SMBDIRECT_SOCKET_CREATED) {
+		/*
+		 * first_error is set before the status, pairs with the
+		 * smp_wmb() in __smbdirect_socket_schedule_cleanup().
+		 */
+		smp_rmb();
+		return READ_ONCE(sc->first_error) ?: -EINVAL;
+	}
 
 	if (sp->flags & ~SMBDIRECT_FLAG_PORT_RANGE_MASK)
 		return -EINVAL;
@@ -203,14 +244,19 @@ int smbdirect_socket_set_kernel_settings(struct smbdirect_socket *sc,
 					 gfp_t gfp_mask)
 {
 	/*
-	 * This is only allowed before connect or accept
+	 * This is only allowed before connect or accept, it's not a
+	 * warning, as the initial rdma_cm handler changes the status of
+	 * a bound socket, e.g. for a device removal, then return the
+	 * error it recorded.
 	 */
-	WARN_ONCE(sc->status != SMBDIRECT_SOCKET_CREATED,
-		  "status=%s first_error=%1pe",
-		  smbdirect_socket_status_string(sc->status),
-		  SMBDIRECT_DEBUG_ERR_PTR(sc->first_error));
-	if (sc->status != SMBDIRECT_SOCKET_CREATED)
-		return -EINVAL;
+	if (sc->status != SMBDIRECT_SOCKET_CREATED) {
+		/*
+		 * first_error is set before the status, pairs with the
+		 * smp_wmb() in __smbdirect_socket_schedule_cleanup().
+		 */
+		smp_rmb();
+		return READ_ONCE(sc->first_error) ?: -EINVAL;
+	}
 
 	sc->ib.poll_ctx = poll_ctx;
 
-- 
2.43.0

