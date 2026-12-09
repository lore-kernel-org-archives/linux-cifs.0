Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=144.76.82.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796820861;
	b=5owrVrPwsylxoZkeZ3KLHn/TGYTTADrATgSbebfAJQ5QSLks53HoFIEq/847EvDFiSNd
	 agbqNvCx+BLYg1ADMvUZBlU9VEF+544/8KhIzZiPwnirPNFNgG9opdjt2pM80x0yvjzJz
	 HSzllSkFsGz8J/BddI9Q6JDuwScDNoWOTV8A6Hxt+6Lk4EOZhwpWrRX4MuLI+ypy0qiGQ
	 KJ6hnLDO7hSKXpluypNMOd4zRwDs4/jalHdyFWuD1BBOPXjDBZUIAKwaDHev0m+1Vdezh
	 Mql9ADDkKslOrBeufq64TkCjSSd3JSRmxrFheUi5Npe+WhB6hDkl6X7IhrXNm9Mkp4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796820861;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=JOLfZfbkXJTmC7E6kAuSczt0/DydWRHHlBf6VVgZBt8=;
	b=fFyZAIUULqf6ssUqkG6Pt2WmV4P6DJYrYXMiTn7/T/6oWJz6wdMfVu2d3uFhablvOKpu
	 y5GxzYysJwkS5N3HXPtTeqroXEWAtDhFqrnG9EKnB0xscSDhLVWAd8JhV6gbRneqc0nUv
	 mkrzoDJCSRPRAZYSE2mXHN9Lq6sau/icdVRC0FMUAVBIoC5eK9SgMX/fWlLCKDb52/o2F
	 vts2aRtVbkvz/gFk24wAoIQ6G+iJ4lliGQeoPkx2XNZpWT064V8s38Ckb/ruHM61oBIea
	 3XM+ctiOJ3B6mzkiCwdBDAm4NpLD5K7ghmHgwTo9NlShtmZ0r1CeSX/MRAL+wJrW83Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samba.org;
	spf=pass smtp.mailfrom=samba.org;
	dkim=pass header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=VyqVCwrU;
	arc=none smtp.remote-ip=144.76.82.148
Received: from hr2.samba.org (hr2.samba.org [144.76.82.148])
	(using TLSv1.3 with cipher TLS_CHACHA20_POLY1305_SHA256 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 399DE606A330;
	Wed,  9 Dec 2026 12:54:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 399DE606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=samba.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samba.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (3072-bit key) header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=VyqVCwrU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=samba.org;
	s=42; h=Message-ID:Date:Cc:To:From;
	bh=JOLfZfbkXJTmC7E6kAuSczt0/DydWRHHlBf6VVgZBt8=; b=VyqVCwrUqHbYC+MtUrFiOsisIS
	rj8Kk8cJK5XuLyb0mDPMX/W7RTws9P6xIPFwe34p+eueKEPJwFN3fjp6llk2doTLhGhFi01ACkgNq
	Ish+jenB46GKiwjFJGeF5A7U9W5T+BDf4WPMEGk5wj9sFh42S/YgsC1eDNIsaPCEveRCeTBmcuzXS
	DhsboIx1rnf6hh/+Ijo2o0TvpAfK87mNrUMcgXoNgfTce2UKZYkSjUTt+huZG8y+ciTxLgS8QI7+9
	9ags5BdPzgJwRGhp/rkSLO/YqqPxr/dsX27abQlNVJ1VU+SQeEdCeDx35lQRtcvESPlDQhCla7tBh
	bkHhBvfX66j4MXjoWe1uIEJs8WmG+qGShMwNvmbNxkVcmS/dIL8354YDg7J4Ls8rmkbeXFHeBKBsM
	YA0Pyyaq7l3jnC6TZw33ri4ka58NBr/MAb449Nuyrr0VkrcneSgG/51QpgB7lWOlrD4JuSv0A+DOv
	8R9VsKDAzilkgIy7Xyx69xHd;
Received: from [127.0.0.2] (localhost [127.0.0.1])
	by hr2.samba.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__ECDSA_SECP256R1_SHA256__CHACHA20_POLY1305:256)
	(Exim)
	id 1xbHBV-00000001aJ8-2mJH;
	Wed, 09 Dec 2026 12:54:14 +0000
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
Subject: [PATCH v4 09/14] smb: smbdirect: don't let the initial rdma_cm handler free the cm_id
Date: Wed,  9 Dec 2026 13:53:09 +0100
Message-ID: <a12e7890a06670cf3e7bf3ec3e37a23c5c2ee88f.1796819475.git.metze@samba.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1796819475.git.metze@samba.org>
References: <cover.1796819475.git.metze@samba.org>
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
also changes the status. Only warn about other events.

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
instead of success, if it tore the listener down before rdma_listen()
returned.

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
 fs/smb/smbdirect/accept.c  | 10 ++++----
 fs/smb/smbdirect/connect.c | 50 ++++++++++++++++++++++++++++----------
 fs/smb/smbdirect/listen.c  | 24 ++++++++++++++++--
 fs/smb/smbdirect/socket.c  | 33 ++++++++++++++++++-------
 4 files changed, 88 insertions(+), 29 deletions(-)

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
index 98ee25c0c334..d12ab06b6113 100644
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
@@ -64,17 +67,27 @@ EXPORT_SYMBOL_GPL(smbdirect_connect);
 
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
@@ -91,8 +104,13 @@ static int smbdirect_connect_resolve_addr(struct smbdirect_socket *sc,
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
@@ -100,6 +118,12 @@ static int smbdirect_connect_resolve_addr(struct smbdirect_socket *sc,
 	ret = rdma_resolve_addr(sc->rdma.cm_id, src_addr, dst_addr,
 				sp->resolve_addr_timeout_msec);
 	if (ret) {
+		/*
+		 * A recorded event, e.g. a device removal, is the
+		 * reason rdma_resolve_addr() failed, return its error.
+		 */
+		if (READ_ONCE(sc->first_error))
+			ret = sc->first_error;
 		smbdirect_log_rdma_event(sc, SMBDIRECT_LOG_ERR,
 			"rdma_resolve_addr() failed %1pe\n",
 			SMBDIRECT_DEBUG_ERR_PTR(ret));
diff --git a/fs/smb/smbdirect/listen.c b/fs/smb/smbdirect/listen.c
index 30b730540e5f..29c3c948d831 100644
--- a/fs/smb/smbdirect/listen.c
+++ b/fs/smb/smbdirect/listen.c
@@ -111,11 +111,23 @@ int smbdirect_socket_listen(struct smbdirect_socket *sc, int backlog)
 			"try to listen on addr: %pISpsfc\n",
 			&sc->rdma.cm_id->route.addr.src_addr);
 
+	/*
+	 * The initial rdma_cm handler runs under the handler lock, it may
+	 * have recorded an error and changed the status since the checks
+	 * above, e.g. for a device removal after smbdirect_socket_bind(),
+	 * so check again and replace it under the same lock.
+	 */
+	rdma_lock_handler(sc->rdma.cm_id);
+	if (sc->first_error || sc->status != SMBDIRECT_SOCKET_CREATED) {
+		rdma_unlock_handler(sc->rdma.cm_id);
+		return -EINVAL;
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
 
@@ -181,6 +193,14 @@ int smbdirect_socket_listen(struct smbdirect_socket *sc, int backlog)
 			"listening on addr: %pISpsfc\n",
 			&sc->rdma.cm_id->route.addr.src_addr);
 
+	/*
+	 * An event after the handler was replaced, e.g. an address
+	 * change of a bound listener, may already have torn it down,
+	 * while rdma_listen() still succeeded.
+	 */
+	if (READ_ONCE(sc->first_error))
+		return sc->first_error;
+
 	/*
 	 * The rest happens async via smbdirect_listen_rdma_event_handler()
 	 */
diff --git a/fs/smb/smbdirect/socket.c b/fs/smb/smbdirect/socket.c
index 2a21eeebe466..983c4cf021a3 100644
--- a/fs/smb/smbdirect/socket.c
+++ b/fs/smb/smbdirect/socket.c
@@ -28,17 +28,33 @@ static int smbdirect_socket_rdma_event_handler(struct rdma_cm_id *id,
 					       struct rdma_cm_event *event)
 {
 	struct smbdirect_socket *sc = id->context;
-	int ret = -ESTALE;
+	int ret = -ECONNABORTED;
 
 	/*
-	 * This should be replaced before any real work
-	 * starts! So it should never be called!
+	 * This is the handler until the connect or accept replaces it.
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
+		break;
+	case RDMA_CM_EVENT_ADDR_CHANGE:
+		ret = -ENETUNREACH;
+		break;
+	default:
+		if (IS_ERR(SMBDIRECT_DEBUG_ERR_PTR(event->status)))
+			ret = event->status;
+		WARN_ONCE(1, "%s: unexpected event %s\n",
+			  __func__, rdma_event_msg(event->event));
+		break;
+	}
+
 	pr_err("%s (first_error=%1pe, expected=%s) => event=%s status=%d => ret=%1pe\n",
 		smbdirect_socket_status_string(sc->status),
 		SMBDIRECT_DEBUG_ERR_PTR(sc->first_error),
@@ -46,9 +62,8 @@ static int smbdirect_socket_rdma_event_handler(struct rdma_cm_id *id,
 		rdma_event_msg(event->event),
 		event->status,
 		SMBDIRECT_DEBUG_ERR_PTR(ret));
-	WARN_ONCE(1, "%s should not be called!\n", __func__);
-	sc->rdma.cm_id = NULL;
-	return -ESTALE;
+	smbdirect_socket_schedule_cleanup(sc, ret);
+	return 0;
 }
 
 int smbdirect_socket_init_new(struct net *net, struct smbdirect_socket *sc)
-- 
2.43.0

