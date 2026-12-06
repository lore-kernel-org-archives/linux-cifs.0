Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=144.76.82.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796592764;
	b=rsWOvoXgWyD4wO4lnWLdwEu6nQvz2CsoonLNun47Xs4S9uZGPMO3Q/JHTnGQJIr0C7k6
	 TLK6800NKXeeL2LDYWhgZ+hEfYGnUhBZxBkx1kDGD3E2fq1wssoZsLCGvBLR/99ry31CM
	 +VIBu4SklUzX4YItBFHmZmQxFMrJn3J+U+EIR/eeGdSksuWJ34QG0cRyXBLFYIuxDyh7B
	 EslHAbIEhOlUJnh6pq9siTDjj1LX69l5ElztrBAVO1InPaF43OipaVBKW9iRU7xbUtDuT
	 NuypIHM4S6VEgD/UEOXDj6rNsv1nmNYjhyDVmxCFQHX9zb51ZJT9HvtczcK9O6W4Egw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796592764;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=cMqNYL0Re21H5Ib/wXRB4MnF4uPpT8IlsICDdr129is=;
	b=2Lc0BGJb326ny2xStGyKM7SzkV8cfwwsMlqVL1/VJzBzUbbZqEcSqGXZxdjTPT/xIt1y
	 Y3ZWfnsQN2GaTJ5vl2Ot/KbF6abVOchh0Cnrz1+IZEqvpVcK4KgpRUMpxCvcwD0Zsxm3G
	 DpLnfbzPD+Z5eUvwRC/Tl9dAqJq2DLqO9MH10TItNqeuyb0NfaYwg7Q8rXlkQeoRYclWC
	 XXZ0iIsy4SKXHWzLYoK4xqAxChpvABYewYAPeFvfftEZgnmzuAXi4A57oaYv8nGbM3DTk
	 WEndVF12aLDppzNQ+P9UrppgYRRZ14kp0jF76MmFv0TgD4Q92yZNFZU4U5N94H/AySg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samba.org;
	spf=pass smtp.mailfrom=samba.org;
	dkim=pass header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=Ffs4dVPn;
	arc=none smtp.remote-ip=144.76.82.148
Received: from hr2.samba.org (hr2.samba.org [144.76.82.148])
	(using TLSv1.3 with cipher TLS_CHACHA20_POLY1305_SHA256 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1527E606A326;
	Sun,  6 Dec 2026 21:32:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1527E606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=samba.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samba.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (3072-bit key) header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=Ffs4dVPn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=samba.org;
	s=42; h=Message-ID:Date:Cc:To:From;
	bh=cMqNYL0Re21H5Ib/wXRB4MnF4uPpT8IlsICDdr129is=; b=Ffs4dVPnLADVRGPfJbIxMij+BQ
	B/X1MyK1Bx8XBYMEWclT4SjMutRLq1JzGUrSXeFVAbULnNG8Q3S+lvoZMKQzLEsaQCBJUjGG+wZQx
	JtGN6l3wwx44avj30JZZwciSrlnbznO+FYShU/UPjV4/x96g4aSbJNSd2vue9K2SuSli/+YqTu2pr
	S+Hbj7BF3ll7kBS/NlJpONoISrc+mnYJSQORTkKcTCnMPhRqfp/t3HeB0IwttYH7pxdWAPfeDqcwm
	OLeVZ0sLCqRWhjMhyPaFbiQ2zc9V9uGNO6/W2pE9InTN3SKEfVXYije1aHBRzwJ+cRjfCgQGAS8FA
	Qse+WNlVv72taQsWc5XC5EBWvOa6YEBDGwBx9XdWnGPL7Q56RGzjH1upoLRwXhOU6qJAEU0rK89SU
	H40U5XdvUAR8qyPOH6H58zY09ysOr4RzNn0qLA2uWzKr8moqUzXeArBfkKw+/ZAQ5w1FegpOpy+IU
	nUID2UBLf8TVR77XsB7KmVho;
Received: from [127.0.0.2] (localhost [127.0.0.1])
	by hr2.samba.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__ECDSA_SECP256R1_SHA256__CHACHA20_POLY1305:256)
	(Exim)
	id 1xaJqX-00000000qAr-1fxM;
	Sun, 06 Dec 2026 21:32:38 +0000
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
Subject: [PATCH v3 09/14] smb: smbdirect: don't let the initial rdma_cm handler free the cm_id
Date: Sun,  6 Dec 2026 22:31:28 +0100
Message-ID: <65dd90521f5b9e73d6110ecdea8459b30ea28369.1796592506.git.metze@samba.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1796592506.git.metze@samba.org>
References: <cover.1796592506.git.metze@samba.org>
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
smbdirect_socket_schedule_cleanup(), like the other handlers do, and
let smbdirect_connect() return that error, also if it was recorded
just before smbdirect_connect_setup_connection() replaced the handler
under the handler lock, instead of -ENOTCONN or a warning about the
changed status. Only warn about other events.

The status checks of smbdirect_connect() before replacing the handler
and of smbdirect_socket_listen() are still done without the handler
lock. An event arriving just between them and the replacement lets the
connect fail with -EALREADY instead of the recorded error, and a
listener can end up disconnected right after smbdirect_socket_listen()
returned. Both windows are tiny and only cost a soft mount the full
reconnect wait, they are closed by a separate change, which builds on
the status handling rework of the smbdirect code.

This is a prerequisite for "smb: client: let SMB Direct connections
use the srcaddr= mount option", which binds the socket before the
connect.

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
 fs/smb/smbdirect/accept.c  | 10 +++++-----
 fs/smb/smbdirect/connect.c | 14 +++++++++++++-
 fs/smb/smbdirect/socket.c  | 33 ++++++++++++++++++++++++---------
 3 files changed, 42 insertions(+), 15 deletions(-)

diff --git a/fs/smb/smbdirect/accept.c b/fs/smb/smbdirect/accept.c
index 85e37d11f43d..756c37c8c9e5 100644
--- a/fs/smb/smbdirect/accept.c
+++ b/fs/smb/smbdirect/accept.c
@@ -33,11 +33,11 @@ int smbdirect_accept_connect_request(struct smbdirect_socket *sc,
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
index 0d02f03063ac..5a95ee80e69d 100644
--- a/fs/smb/smbdirect/connect.c
+++ b/fs/smb/smbdirect/connect.c
@@ -29,8 +29,12 @@ int smbdirect_connect(struct smbdirect_socket *sc, const struct sockaddr *dst)
 	};
 	int ret;
 
+	/*
+	 * E.g. the initial rdma_cm handler recorded a device removal
+	 * after smbdirect_socket_bind().
+	 */
 	if (sc->first_error)
-		return -ENOTCONN;
+		return sc->first_error;
 
 	if (sc->status != SMBDIRECT_SOCKET_CREATED)
 		return -EALREADY;
@@ -68,6 +72,14 @@ static int smbdirect_connect_setup_connection(struct smbdirect_socket *sc)
 	sc->rdma.cm_id->event_handler = smbdirect_connect_rdma_event_handler;
 	rdma_unlock_handler(sc->rdma.cm_id);
 
+	/*
+	 * The initial handler may have recorded an error before the
+	 * handler was replaced under the handler lock, nothing reaches
+	 * it after that.
+	 */
+	if (sc->first_error)
+		return sc->first_error;
+
 	if (SMBDIRECT_CHECK_STATUS_WARN(sc, SMBDIRECT_SOCKET_CREATED))
 		return -EINVAL;
 	sc->status = SMBDIRECT_SOCKET_RESOLVE_ADDR_NEEDED;
diff --git a/fs/smb/smbdirect/socket.c b/fs/smb/smbdirect/socket.c
index 13cf50b96bc9..9ab0b2a69c47 100644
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

