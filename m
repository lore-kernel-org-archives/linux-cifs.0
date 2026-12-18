Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797597925;
	b=4d6Ds4vf1KPk0HUcLYUnRqJKj+hu1Hw2uB4o4C3PJ+08d88LGplDC1xiJSHAv1eSy4Fl
	 eq01J9o579+7b6eHCJDXoQ+p2VrMBtxbyR6P0QGBkCW5e2utBVbRB4Qa2h03CcjHpNbp0
	 KZCiGqB1VcmU43j00WRk9qiyJhLLmUHSzMc4csFbZOLbMJvCtEeqyfV5T/94LK75axCLw
	 IguqqDHLDGGyYyh22s5i3zMD1mg8ZVnmG0VQbMkVd1ORjBM0t8SvXc5EpdXAADrhLRTbv
	 420u8thM7fRtuDqXZylXL1xvIQmVY2hGu/hBSsz3IATbyesTGwmFK6Ydt2m/jNdyjWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797597925;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=u+jBFCtWO9ae5BqqdPvTSecyFb/qz4Zz8R4HXWCQoiU=;
	b=IZCYieJEGGJ67ZTYNdoDjJAna6qk8tpEI9W8n/vAzN+QcnjUSlRXWXtBIuUBgFQt00P2
	 4VcoZiIw6/34mOeQna1B4lrXXCPQ1w18TTfGdkFMxkQCKO+PQRm/ge9XzKGr+iTFPZtYC
	 wViHxzJrbyhuPlXIYLWsR9jtDtxrV7Mz9e9Sj5ETBwlLb6kSOCyOGD2VvW47yTkQndRDd
	 c3MskycNy/Xm2lGELTYBtlbeDwN2KF8hROqI8Qwq4N/5kZZ+4CgATgTw3Y+PZXMzuoBw/
	 WbM7NpihOfr7/TwHX73ORKVmsqTSyvcnF0u46xRU3f1fXP+Hygytj/1h6XijcffaXqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jzpe40Nh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3153606A6AE;
	Fri, 18 Dec 2026 12:45:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jzpe40Nh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D073F1F000D9;
	Fri, 18 Dec 2026 12:45:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797597924;
	bh=u+jBFCtWO9ae5BqqdPvTSecyFb/qz4Zz8R4HXWCQoiU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jzpe40NhsDrM5X+DMiXolZ028WQYZU7+J6PfGSF/xj4u/lGrRl9ZWNlVk7KVQEQ4H
	 UesHEcWgJipSjDfQgsGEBJE8fsRdiXVr/m0EuspbvQv+hHlHiwEUt1ieCgrr5E0as0
	 QiV8y/lgzUEl6ijmw1awc2HKbGTzMEY2BgYIs9Lljg2966YXAieyBlnVlENFByE/bv
	 KsTgKOJ0SMtzVAQi81ogkylOzpZoG2NZ5KdGSGWOz1yFP53V7HRTbD/DMuNGV/jntI
	 2VLjQohX+Oif5WD7O2D9RdmwNZvq7YR5sW0LKK6JymqDH19u+QrVq6VFd3OzQH2W/S
	 bn1VePsE8sJTw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Stefan Metzmacher <metze@samba.org>,
	Namjae Jeon <linkinjeon@kernel.org>,
	Paulo Alcantara <pc@manguebit.org>,
	Tom Talpey <tom@talpey.com>,
	linux-cifs@vger.kernel.org,
	samba-technical@lists.samba.org,
	syzbot+a989758ffc6f93223eb6@syzkaller.appspotmail.com,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y] smb: smbdirect: don't warn about a status changed by a concurrent teardown
Date: Fri, 18 Dec 2026 07:45:22 -0500
Message-ID: <20261218124438.2821843-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121639-luxury-tibia-fa05@gregkh>
References: <2026121639-luxury-tibia-fa05@gregkh>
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

From: Stefan Metzmacher <metze@samba.org>

[ Upstream commit c6173c363f6cf1d61a2182593d7d02aeac5968bf ]

syzbot reported this warning:

  expected[RESOLVE_ADDR_RUNNING] != DISCONNECTED first_error=-ERESTARTSYS local=127.0.0.1:51036 remote=127.0.0.1:445
  WARNING: fs/smb/smbdirect/connect.c:307 at smbdirect_connect_rdma_event_handler+0x1e02/0x2820 fs/smb/smbdirect/connect.c:307, CPU#1: kworker/u8:7/198
  Workqueue: rdma_cm cma_work_handler
  Call Trace:
   cma_cm_event_handler+0xac/0x2c0 drivers/infiniband/core/cma.c:2181
   cma_work_handler+0x265/0x520 drivers/infiniband/core/cma.c:3040

The waiter in smbdirect_connection_wait_for_connected() was interrupted
by a signal, so it called smbdirect_socket_schedule_cleanup(), which
sets first_error and changes the status, without the handler lock of
the rdma cm id, while smbdirect_connect_rdma_event_handler() was
running.

SMBDIRECT_CHECK_STATUS_{WARN,DISCONNECT}() check first_error before
the status, but there was nothing that made sure the first_error
written before the status is also seen before it, the compiler could
even reuse the value of the first_error check at the start of the
event handler. So the handler saw first_error == 0 and the status
changed by the teardown, which is not unexpected.

Now __smbdirect_socket_schedule_cleanup() and, if it sets first_error
itself, smbdirect_socket_cleanup_work() write first_error with
WRITE_ONCE() and order it before the status changes with smp_wmb() and
__SMBDIRECT_CHECK_STATUS_FAILED() reads both with READ_ONCE() and
checks first_error again, after smp_rmb(), if the status is not the
expected one, so such a status change is handled like an error
without a warning.

Fixes: 1adb2dab9727 ("smb: smbdirect: introduce SMBDIRECT_CHECK_STATUS_{WARN,DISCONNECT}()")
Fixes: d1f187656797 ("smb: smbdirect: introduce smbdirect_connect[_sync]()")
Cc: stable@vger.kernel.org
Cc: Namjae Jeon <linkinjeon@kernel.org>
Cc: Paulo Alcantara <pc@manguebit.org>
Cc: Tom Talpey <tom@talpey.com>
Cc: linux-cifs@vger.kernel.org
Cc: samba-technical@lists.samba.org
Reported-by: syzbot+a989758ffc6f93223eb6@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=a989758ffc6f93223eb6
Reviewed-by: Paulo Alcantara <pc@manguebit.org>
Signed-off-by: Stefan Metzmacher <metze@samba.org>
Signed-off-by: Namjae Jeon <linkinjeon@kernel.org>
[ sashal: Adapted shared SMB Direct teardown to separate client and server routines using READ_ONCE() for error checks because the cleanup lock is absent. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/smb/client/smbdirect.c                  | 14 ++++++++++----
 fs/smb/common/smbdirect/smbdirect_socket.h | 16 +++++++++++++---
 fs/smb/server/transport_rdma.c             | 14 ++++++++++----
 3 files changed, 33 insertions(+), 11 deletions(-)

diff --git a/fs/smb/client/smbdirect.c b/fs/smb/client/smbdirect.c
index e2b20219ba2c7..bc56faea61ec9 100644
--- a/fs/smb/client/smbdirect.c
+++ b/fs/smb/client/smbdirect.c
@@ -206,8 +206,8 @@ static void smbd_disconnect_rdma_work(struct work_struct *work)
 	struct smbdirect_socket *sc =
 		container_of(work, struct smbdirect_socket, disconnect_work);
 
-	if (sc->first_error == 0)
-		sc->first_error = -ECONNABORTED;
+	if (READ_ONCE(sc->first_error) == 0)
+		WRITE_ONCE(sc->first_error, -ECONNABORTED);
 
 	/*
 	 * make sure this and other work is not queued again
@@ -220,6 +220,9 @@ static void smbd_disconnect_rdma_work(struct work_struct *work)
 	disable_work(&sc->idle.immediate_work);
 	disable_delayed_work(&sc->idle.timer_work);
 
+	/* Pairs with smp_rmb() in __SMBDIRECT_CHECK_STATUS_FAILED(). */
+	smp_wmb();
+
 	switch (sc->status) {
 	case SMBDIRECT_SOCKET_NEGOTIATE_NEEDED:
 	case SMBDIRECT_SOCKET_NEGOTIATE_RUNNING:
@@ -262,8 +265,8 @@ static void smbd_disconnect_rdma_work(struct work_struct *work)
 
 static void smbd_disconnect_rdma_connection(struct smbdirect_socket *sc)
 {
-	if (sc->first_error == 0)
-		sc->first_error = -ECONNABORTED;
+	if (READ_ONCE(sc->first_error) == 0)
+		WRITE_ONCE(sc->first_error, -ECONNABORTED);
 
 	/*
 	 * make sure other work (than disconnect_work) is
@@ -275,6 +278,9 @@ static void smbd_disconnect_rdma_connection(struct smbdirect_socket *sc)
 	disable_work(&sc->idle.immediate_work);
 	disable_delayed_work(&sc->idle.timer_work);
 
+	/* Pairs with smp_rmb() in __SMBDIRECT_CHECK_STATUS_FAILED(). */
+	smp_wmb();
+
 	switch (sc->status) {
 	case SMBDIRECT_SOCKET_RESOLVE_ADDR_FAILED:
 	case SMBDIRECT_SOCKET_RESOLVE_ROUTE_FAILED:
diff --git a/fs/smb/common/smbdirect/smbdirect_socket.h b/fs/smb/common/smbdirect/smbdirect_socket.h
index ca22b7c2d3a7f..81e490bef90df 100644
--- a/fs/smb/common/smbdirect/smbdirect_socket.h
+++ b/fs/smb/common/smbdirect/smbdirect_socket.h
@@ -410,14 +410,24 @@ static __always_inline void smbdirect_socket_init(struct smbdirect_socket *sc)
 	init_waitqueue_head(&sc->mr_io.cleanup.wait_queue);
 }
 
+/*
+ * A concurrent disconnect sets first_error before changing the status.
+ * If the status is unexpected, check first_error again after smp_rmb()
+ * so we don't warn about a status change caused by teardown.
+ */
 #define __SMBDIRECT_CHECK_STATUS_FAILED(__sc, __expected_status, __error_cmd, __unexpected_cmd) ({ \
 	bool __failed = false; \
-	if (unlikely((__sc)->first_error)) { \
+	if (unlikely(READ_ONCE((__sc)->first_error))) { \
 		__failed = true; \
 		__error_cmd \
-	} else if (unlikely((__sc)->status != (__expected_status))) { \
+	} else if (unlikely(READ_ONCE((__sc)->status) != (__expected_status))) { \
 		__failed = true; \
-		__unexpected_cmd \
+		smp_rmb(); /* pairs with smp_wmb() in the cleanup functions */ \
+		if (READ_ONCE((__sc)->first_error)) { \
+			__error_cmd \
+		} else { \
+			__unexpected_cmd \
+		} \
 	} \
 	__failed; \
 })
diff --git a/fs/smb/server/transport_rdma.c b/fs/smb/server/transport_rdma.c
index fed0c7db224f1..09922b096e3e2 100644
--- a/fs/smb/server/transport_rdma.c
+++ b/fs/smb/server/transport_rdma.c
@@ -234,8 +234,8 @@ static void smb_direct_disconnect_rdma_work(struct work_struct *work)
 	struct smbdirect_socket *sc =
 		container_of(work, struct smbdirect_socket, disconnect_work);
 
-	if (sc->first_error == 0)
-		sc->first_error = -ECONNABORTED;
+	if (READ_ONCE(sc->first_error) == 0)
+		WRITE_ONCE(sc->first_error, -ECONNABORTED);
 
 	/*
 	 * make sure this and other work is not queued again
@@ -247,6 +247,9 @@ static void smb_direct_disconnect_rdma_work(struct work_struct *work)
 	disable_delayed_work(&sc->idle.timer_work);
 	disable_work(&sc->idle.immediate_work);
 
+	/* Pairs with smp_rmb() in __SMBDIRECT_CHECK_STATUS_FAILED(). */
+	smp_wmb();
+
 	switch (sc->status) {
 	case SMBDIRECT_SOCKET_NEGOTIATE_NEEDED:
 	case SMBDIRECT_SOCKET_NEGOTIATE_RUNNING:
@@ -290,8 +293,8 @@ static void smb_direct_disconnect_rdma_work(struct work_struct *work)
 static void
 smb_direct_disconnect_rdma_connection(struct smbdirect_socket *sc)
 {
-	if (sc->first_error == 0)
-		sc->first_error = -ECONNABORTED;
+	if (READ_ONCE(sc->first_error) == 0)
+		WRITE_ONCE(sc->first_error, -ECONNABORTED);
 
 	/*
 	 * make sure other work (than disconnect_work) is
@@ -302,6 +305,9 @@ smb_direct_disconnect_rdma_connection(struct smbdirect_socket *sc)
 	disable_work(&sc->idle.immediate_work);
 	disable_delayed_work(&sc->idle.timer_work);
 
+	/* Pairs with smp_rmb() in __SMBDIRECT_CHECK_STATUS_FAILED(). */
+	smp_wmb();
+
 	switch (sc->status) {
 	case SMBDIRECT_SOCKET_RESOLVE_ADDR_FAILED:
 	case SMBDIRECT_SOCKET_RESOLVE_ROUTE_FAILED:
-- 
2.53.0

