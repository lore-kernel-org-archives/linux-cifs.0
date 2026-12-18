Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797612443;
	b=wM2f+dlbnxF09uAv0LxS4l7Kub6swEA7wVyz3haOiDJYLNNEq6lSL4kDylP6GJk9x4W2
	 4WujLfihREy11AfgWiNUJRX+woPHoVFnYwXsDur42jz7s4UZbNQzLLSvbHW6rwfn7ziVA
	 uzC+iuiBqaXmibGNQVeETM8Xp/OUAufq66X2fa5xGMKJczNiP9RzCF5GJ9KEMyXqVb+A7
	 jV3HxL25GCAF0etvDvuQ9nLsAQPdztHb9Yln+elBnGIBHnhiilLxl3x2xW/jcSByQ0eIU
	 U8OjsQR83iNcXimItHFnVLCVD18WWTVsMChPzTu6DSO/KhY5eR62m3pmT2iT5s3omjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797612443;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=biY127TtRrA/HJV6kWWPEm/x5QR2QTlIMMZkh+y+drg=;
	b=ldZhylAGnHKpORVLg3BT/SE/vqWIydJidUMGTVOgBMrDVTOtkExHKw7z3MVnCIY0k1CP
	 zkArFxFMP2QTgYVzsXF+99ddyn/AfzUw6JRcznisN/6VKGGqKaAVPPY3Rs1MEieq+Tlo9
	 kSziSChp285sIVgSA+WliUag6oilSU4WvV8Y29LejeaXX2SgMtN1kHWkq0R/INcw8WLeo
	 7fJ5vhu0LQpNrteuwGa5ZSQc9hRnWN1z1S8Bv8BOxruvvbsHAoEEcbBP2nu+U0KtAPiuZ
	 5mFPUNY5oc0fITvayONm3KmrvjZ8uDPgPCSKAyCtx05LafskXnLqAXinSZoR4x4n3HA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fKG7EBON;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 145BB606A699
	for <linux-cifs@vger.kernel.org>; Fri, 18 Dec 2026 16:47:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fKG7EBON
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 075AD1F000E7;
	Fri, 18 Dec 2026 16:47:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797612442;
	bh=biY127TtRrA/HJV6kWWPEm/x5QR2QTlIMMZkh+y+drg=;
	h=From:To:Cc:Subject:Date;
	b=fKG7EBONXgf1f3M2B+ZLQx4e8NzpOClvFjb+oDtMW+wr04H7MryAhPAZ/vB498pYI
	 LBUT7DlGQJGeL4tauN4Ke3vjSWXopsfL/IuNU9F4os+VxO4NF3t072Cwq01YTzGzL8
	 AYBSB7ppaLdjyv38VwssXgV+PJQZ7F9jy8fsnTvibueJLGDEgq+ybTjDZneUDSWpDx
	 b/C3J9mGrvVfjJ40oER4lwkt2pUP0d4+jxI1aYrE/FTnXwOayvWrkXpo9F9NhXe59E
	 gN5ZoBbpOpWEdPP7cle2RvG6X3De23mO6XrQypwU48xWgtHlpDtPPdTcz180MJuID+
	 5xQ5WWKosn+LQ==
From: Sasha Levin <sashal@kernel.org>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>,
	Hyunchul Lee <hyc.lee@gmail.com>,
	linux-cifs@vger.kernel.org
Subject: [PATCH v3 1/3] ksmbd: destroy the request workqueues after the transports are stopped
Date: Fri, 18 Dec 2026 11:47:18 -0500
Message-ID: <20261218164720.3543720-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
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

ksmbd_server_shutdown() destroys the request workqueues before
ksmbd_conn_transport_destroy() stops the connection threads. A request
read in that window is queued on the NULL ksmbd_req_wq, and rmmod then
waits forever in stop_sessions(). With an msleep() added at the start of
ksmbd_server_shutdown(), so that clients can connect after the unload
has started:

  Oops: general protection fault, probably for non-canonical address 0xdffffc0000000038: 0000 [#1] SMP KASAN NOPTI
  KASAN: null-ptr-deref in range [0x00000000000001c0-0x00000000000001c7]
  RIP: 0010:__queue_work+0x50/0xe10
  Call Trace:
   queue_work_on+0xc4/0x100
   ksmbd_server_process_request+0x216/0x3b0 [ksmbd]
   ksmbd_conn_handler_loop+0x6b6/0xe70 [ksmbd]
   kthread+0x316/0x3e0

Destroy the request workqueues after the transports are stopped. Request
work can then run after the netlink family is unregistered, when no
response can arrive, so mark the IPC as stopped there: waiting requests
are woken, new ones fail at once, and an RPC_CLOSE is still sent to the
daemon without waiting for a response.

Found while reading the code around a lockdep report from slockdep.

Fixes: 0626e6641f6b ("cifsd: add server handler for central processing and tranport layers")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
v3: send RPC_CLOSE without waiting once IPC is stopped; shorter message
v2: fail IPC requests once the netlink family is gone; quote the oops
v2: https://lore.kernel.org/all/20261217130357.2740874-1-sashal@kernel.org/

 fs/smb/server/server.c        |  2 +-
 fs/smb/server/transport_ipc.c | 23 ++++++++++++++++++++++-
 2 files changed, 23 insertions(+), 2 deletions(-)

diff --git a/fs/smb/server/server.c b/fs/smb/server/server.c
index b2108aecbafaf..2c4936f4a9d8f 100644
--- a/fs/smb/server/server.c
+++ b/fs/smb/server/server.c
@@ -799,7 +799,6 @@ static int ksmbd_server_shutdown(void)
 	WRITE_ONCE(server_conf.state, SERVER_STATE_SHUTTING_DOWN);
 
 	class_unregister(&ksmbd_control_class);
-	ksmbd_workqueue_destroy();
 	ksmbd_ipc_release();
 	ksmbd_conn_transport_destroy();
 	/*
@@ -808,6 +807,7 @@ static int ksmbd_server_shutdown(void)
 	 * Keep the procfs tree alive until these entries have been removed.
 	 */
 	ksmbd_proc_cleanup();
+	ksmbd_workqueue_destroy();
 	ksmbd_crypto_destroy();
 	ksmbd_free_global_file_table();
 	destroy_lease_table();
diff --git a/fs/smb/server/transport_ipc.c b/fs/smb/server/transport_ipc.c
index c108828262381..0000cd4892653 100644
--- a/fs/smb/server/transport_ipc.c
+++ b/fs/smb/server/transport_ipc.c
@@ -34,6 +34,8 @@
 #define IPC_MSG_HASH_BITS	3
 static DEFINE_HASHTABLE(ipc_msg_table, IPC_MSG_HASH_BITS);
 static DECLARE_RWSEM(ipc_msg_table_lock);
+/* Set under ipc_msg_table_lock once the netlink family is unregistered */
+static bool ipc_msg_stopped;
 static DEFINE_MUTEX(startup_lock);
 
 static DEFINE_IDA(ipc_ida);
@@ -619,6 +621,15 @@ static void *ipc_msg_send_request(struct ksmbd_ipc_msg *msg, unsigned int handle
 	init_waitqueue_head(&entry.wait);
 
 	down_write(&ipc_msg_table_lock);
+	if (ipc_msg_stopped) {
+		up_write(&ipc_msg_table_lock);
+		/* The daemon still has to free the pipe; no reply can arrive. */
+		if (msg->type == KSMBD_EVENT_RPC_REQUEST &&
+		    (((struct ksmbd_rpc_command *)msg->payload)->flags &
+		     KSMBD_RPC_CLOSE_METHOD))
+			ipc_msg_send(msg);
+		return NULL;
+	}
 	entry.handle = handle;
 	hash_add(ipc_msg_table, &entry.ipc_table_hlist, entry.handle);
 	up_write(&ipc_msg_table_lock);
@@ -630,7 +641,8 @@ static void *ipc_msg_send_request(struct ksmbd_ipc_msg *msg, unsigned int handle
 	}
 
 	ret = wait_event_interruptible_timeout(entry.wait,
-					       entry.response != NULL,
+					       entry.response ||
+					       READ_ONCE(ipc_msg_stopped),
 					       IPC_WAIT_TIMEOUT);
 
 	down_write(&ipc_msg_table_lock);
@@ -1038,8 +1050,17 @@ void ksmbd_rpc_id_free(int handle)
 
 void ksmbd_ipc_release(void)
 {
+	struct ipc_msg_table_entry *entry;
+	int bkt;
+
 	cancel_delayed_work_sync(&ipc_timer_work);
 	genl_unregister_family(&ksmbd_genl_family);
+
+	/* No response can arrive any more; fail the pending requests. */
+	guard(rwsem_write)(&ipc_msg_table_lock);
+	WRITE_ONCE(ipc_msg_stopped, true);
+	hash_for_each(ipc_msg_table, bkt, entry, ipc_table_hlist)
+		wake_up_interruptible(&entry->wait);
 }
 
 void ksmbd_ipc_soft_reset(void)
-- 
2.53.0

