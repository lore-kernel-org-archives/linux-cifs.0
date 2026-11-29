Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=144.76.82.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795943359;
	b=v973MLg61Q0hthqxjD+e7Ny+DEosLVYSy3jKgwCQkYwbtCL4ebSHKela/KHAYifoAyce
	 mQDrYTRKK1WXdEp4XHOgZfr0y8BQlZxCwyc7hYB4N0l9I1lkjTQbmGKYNl0i+jAzlStNM
	 T7pyv+F+SLjSS09o+JQ/f3SKIrOq3DrFQ6poPqqQfajsUgxMKzraQ4KUoVeyhS2N/typU
	 cvz+TBdWS+UJZG/ENhOiwdlOAJhfTOzBymR3Cf8sxG0DNnIFCUbz1OjLz1HMUlthXLdEH
	 vG8sV7ocMSYz7cm5XEg9En8aKWnojaxag5+9g3lp3HeOSffTd9ugrH19pBB307oelFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795943359;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=kEvr8yzDmJ9PdRBJnFeSR9m6mn74KPMBAVQeqYFV9a8=;
	b=dMSFpbQZxvLvXxVkiq6q22HTaEWpmvgiUXKoOGlmNbfN8mLRInSRj9sl9TRmIUWUmnH3
	 n4Pool7YASVvhknKUE4xTOfBCLv6Xp1/vegq1e0bu7cz1dG96xX6xaB5OMuA3iZd90hNx
	 OmUmor06kPgNi74ZEK0GheXoLVlUKbbeCqnwSXszuuuCR5n9/tWX+nyFabs4j8B919e6N
	 HMA661wYyDYkzmjTH9tROh08BGWEUVXEKwG5cDhMkQ3yyGVZPAcXH1UJ6vcmawXmWbxLZ
	 i8xZm0zWEN/MXrBTRYGvYadF9wqCwCyWeSFezmg5zFW+rgHr+s8OdGMQVnueFIR+ptg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samba.org;
	spf=pass smtp.mailfrom=samba.org;
	dkim=pass header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=EF2Sj9Sh;
	arc=none smtp.remote-ip=144.76.82.148
Received: from hr2.samba.org (hr2.samba.org [144.76.82.148])
	(using TLSv1.3 with cipher TLS_CHACHA20_POLY1305_SHA256 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4448E606A31C;
	Sun, 29 Nov 2026 09:09:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4448E606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=samba.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samba.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (3072-bit key) header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=EF2Sj9Sh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=samba.org;
	s=42; h=Message-ID:Date:Cc:To:From;
	bh=kEvr8yzDmJ9PdRBJnFeSR9m6mn74KPMBAVQeqYFV9a8=; b=EF2Sj9ShDDczkVADAJXrVV+56n
	avI7SuJ3QoKL0P5D7TUrhJrVFaHpoGUpxojvsCaK3lQf9ZEK/fwBI78ZiegIpbKSljKSV3iQmS4a1
	DxRZ13aP7qsM4dsaUuNVyVy7I5HbAbLiDQ2QSU/w8PneN65DffAviJ+uQsF77o+1ZA2v71IYwaZcE
	VaAckWCvc3ITeY1gAc6aLmJXHZ+IYCssWV77xyuAKZjXXJzUrzE/rADEnlkDFHkZaIdy+s1V6n8qK
	X+epDUXiOe/jp7rtvnk9DrW6piGkbwFzRfA0AXK2CWhoCcDLeB/tcNsqdMZFkj8FPRVFdllp0cvT8
	vWvWiQAk61k4t4tf58CV/tJoGAnfZnViV2V2kc92OHCDyjeq8eGFn0sowEMBH0Qzs+1uhRmvVC2+P
	ZuxSqEUcgZMVh281KQo6cId5Jsv4IzcEg5NH2YQZY5e+ak5ywg4P9bYFMJEGM5cfZQviYwJxJmmfm
	zw64XoZ4cZuuX92pvypo2DA6;
Received: from [127.0.0.2] (localhost [127.0.0.1])
	by hr2.samba.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__ECDSA_SECP256R1_SHA256__CHACHA20_POLY1305:256)
	(Exim)
	id 1xXar8-00000001mhl-1lqv;
	Sun, 29 Nov 2026 09:05:59 +0000
From: Stefan Metzmacher <metze@samba.org>
To: linux-cifs@vger.kernel.org,
	samba-technical@lists.samba.org
Cc: metze@samba.org,
	stable@vger.kernel.org,
	Namjae Jeon <linkinjeon@kernel.org>,
	Paulo Alcantara <pc@manguebit.org>,
	Tom Talpey <tom@talpey.com>,
	Sashiko <sashiko-bot@kernel.org>
Subject: [PATCH v3 11/16] smb: smbdirect: don't let MR work requests miss the QP drain
Date: Sun, 29 Nov 2026 10:04:28 +0100
Message-ID: <677bb6820ecd99d30b9f85cae6aa239e37c32c34.1795891083.git.metze@samba.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1795891083.git.metze@samba.org>
References: <cover.1795891083.git.metze@samba.org>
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

smbdirect_connection_register_mr_io() and
smbdirect_connection_deregister_mr_io() check sc->status under
mr->mutex and then post IB_WR_REG_MR or IB_WR_LOCAL_INV.
smbdirect_socket_destroy() changes the status and drains the QP
without that mutex, it only waits for it later in
smbdirect_connection_destroy_mr_list():

CPU0                     CPU1
register_mr_io()
  mutex_lock(&mr->mutex)
  status == CONNECTED
                         smbdirect_socket_destroy()
                           status = DISCONNECTED
                           ib_drain_qp()
                           destroy_mr_list()
                             mutex_lock(&mr->mutex) [waits]
  ib_post_send(REG_MR)
  mutex_unlock(&mr->mutex)
                             disable_locked(mr)
                             mr->socket = NULL
                             kref_put(&mr->kref)
<send cq>
mr_io_register_done()
  schedule_cleanup(mr->socket == NULL)

The work request posted after the drain is flushed asynchronously, so
its completion handler passes the NULL mr->socket to
smbdirect_socket_schedule_cleanup(), and if the caller already dropped
the last reference of the mr, the cqe is part of freed memory. The
same happens with IB_WR_LOCAL_INV from
smbdirect_connection_deregister_mr_io().

Take and release each mr->mutex in smbdirect_socket_destroy() after
the status changed and before ib_drain_qp(), so a work request posted
after a status check that still saw CONNECTED is posted before the
drain, which then also runs its completion while the mr is still
attached. Later callers see the new status under the mutex and don't
post anything.

Fixes: b0432201a11b ("smb: client: let destroy_mr_list() keep smbdirect_mr_io memory if registered")
Fixes: de5ef8ec3c46 ("smb: smbdirect: introduce smbdirect_mr.c with client mr code")
Cc: stable@vger.kernel.org
Cc: Namjae Jeon <linkinjeon@kernel.org>
Cc: Paulo Alcantara <pc@manguebit.org>
Cc: Tom Talpey <tom@talpey.com>
Cc: linux-cifs@vger.kernel.org
Cc: samba-technical@lists.samba.org
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/bug/linux-4461fbd8-a522-43ee-81d1-651432a55de9
Signed-off-by: Stefan Metzmacher <metze@samba.org>
---
 fs/smb/smbdirect/internal.h |  2 ++
 fs/smb/smbdirect/mr.c       | 31 ++++++++++++++++++++++++++++++-
 fs/smb/smbdirect/socket.c   | 10 ++++++++++
 3 files changed, 42 insertions(+), 1 deletion(-)

diff --git a/fs/smb/smbdirect/internal.h b/fs/smb/smbdirect/internal.h
index a1e6a6ec64ec..3215f76302f8 100644
--- a/fs/smb/smbdirect/internal.h
+++ b/fs/smb/smbdirect/internal.h
@@ -136,6 +136,8 @@ void smbdirect_connection_invalidate_rkey(struct smbdirect_socket *sc, u32 rkey)
 
 int smbdirect_connection_create_mr_list(struct smbdirect_socket *sc);
 
+void smbdirect_connection_wait_mr_io_posts(struct smbdirect_socket *sc);
+
 void smbdirect_connection_destroy_mr_list(struct smbdirect_socket *sc);
 
 int smbdirect_accept_connect_request(struct smbdirect_socket *sc,
diff --git a/fs/smb/smbdirect/mr.c b/fs/smb/smbdirect/mr.c
index dd64ec50bec1..c839bae0d81b 100644
--- a/fs/smb/smbdirect/mr.c
+++ b/fs/smb/smbdirect/mr.c
@@ -145,6 +145,33 @@ static void smbdirect_mr_io_free_locked(struct kref *kref)
 	kfree(mr);
 }
 
+/*
+ * smbdirect_connection_register_mr_io() and
+ * smbdirect_connection_deregister_mr_io() check the status under
+ * mr->mutex before they post IB_WR_REG_MR or IB_WR_LOCAL_INV.
+ * smbdirect_socket_destroy() calls this once the status is no longer
+ * CONNECTED and before ib_drain_qp(), so every work request posted
+ * after a check that still saw CONNECTED is posted before the drain
+ * and its completion runs while the mr is still attached to the
+ * socket. Later callers see the new status and don't post anything.
+ *
+ * The list is only changed by smbdirect_connection_create_mr_list(),
+ * from connect.work, which smbdirect_socket_destroy() already disabled
+ * and waited for, and by smbdirect_connection_destroy_mr_list() after
+ * us. Each mr on the list also holds a reference of the socket until
+ * smbdirect_connection_destroy_mr_list(), so we can walk it without
+ * sc->mr_io.all.lock and sleep on the mutexes.
+ */
+void smbdirect_connection_wait_mr_io_posts(struct smbdirect_socket *sc)
+{
+	struct smbdirect_mr_io *mr;
+
+	list_for_each_entry(mr, &sc->mr_io.all.list, list) {
+		mutex_lock(&mr->mutex);
+		mutex_unlock(&mr->mutex);
+	}
+}
+
 void smbdirect_connection_destroy_mr_list(struct smbdirect_socket *sc)
 {
 	struct smbdirect_mr_io *mr, *tmp;
@@ -351,7 +378,9 @@ smbdirect_connection_register_mr_io(struct smbdirect_socket *sc,
 	 * smbdirect_connection_destroy_mr_list() (which runs before
 	 * smbdirect_connection_destroy_qp() zeroes sc->ib.qp) blocks on
 	 * this mutex, so the QP can't be destroyed under the
-	 * ib_post_send() below.
+	 * ib_post_send() below. smbdirect_socket_destroy() also waits
+	 * for this mutex before it drains the QP, see
+	 * smbdirect_connection_wait_mr_io_posts().
 	 *
 	 * If the teardown already disabled this mr, it also detached it
 	 * from the socket and dropped its reference, so we only drop
diff --git a/fs/smb/smbdirect/socket.c b/fs/smb/smbdirect/socket.c
index 384cf152d40f..a1c0572a79ca 100644
--- a/fs/smb/smbdirect/socket.c
+++ b/fs/smb/smbdirect/socket.c
@@ -649,6 +649,16 @@ static void smbdirect_socket_destroy(struct smbdirect_socket *sc)
 		smbdirect_socket_wake_up_all(sc);
 	}
 
+	/*
+	 * An IB_WR_REG_MR or IB_WR_LOCAL_INV posted after a status check
+	 * that still saw SMBDIRECT_SOCKET_CONNECTED needs to be posted
+	 * before the drain below, so that its completion runs while the
+	 * mr is still attached to the socket. An earlier drain from the
+	 * rdma cm event handler doesn't cover that, as such a post can
+	 * still happen after it.
+	 */
+	smbdirect_connection_wait_mr_io_posts(sc);
+
 	if (sc->ib.qp) {
 		smbdirect_log_rdma_event(sc, SMBDIRECT_LOG_INFO,
 			"drain qp\n");
-- 
2.43.0

