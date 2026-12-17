Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797512639;
	b=OJEU2JIVAVllPse9oEClnv8+Fv1Gdcj7MerMG9mosy5fWeK0l9bqKvaq29J6y+yves0X
	 LfSTlX8JRELlPuYi4X2ElpNGAzgduJktlURqGxfWxOLFLZ1OeTiByNRUOVkYjn49iKBeJ
	 6USUGxheyEuSYQFwT670GKB/SEPa3j6aLTzuiIf/Ydda512Y19TQKeiklpnulJiEGBPzP
	 wlOAySZNyDzohQHDIXUchyaGNnjYTO7c5BPGjuFTJKZ5k/bSYk9fVVtBEYgPyjmWGLjOc
	 BR2P1/Zfw179H1T+XLFfRFJV2cBGsXYSqFGg82U/M7v3lcUqf2wtoilmHDeIVBpl/gA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797512639;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qgdMyPqdPiBbmeMwSl653qUin3VXyuLQUiHZUF7Y1u0=;
	b=gUlu5pu/LjXE2hty+wgVgfX8PAp7pEO7Op8Xn0taY3pGVQD85pDE2CIn+M+CQUWsejmo
	 +fYOFcl7YgRBJ13Q+Om++Th7FVC+zTg1jveaPZI7kGES80KyV90QDyaPRHsN/ivBJgHiw
	 4MFdJT+4OMEvddoIEzXOGxSB77cyKjoQyEH25+6ppNI1FI31XGlCzoIqj/QvpL0AkSKI8
	 HxJZ8y+jgFno0F8YbVpxeTZzM0aGLJuEUlfAVcp0XakX6MUChiMkS20fCtH0GgPs0sUOq
	 zABjhu95js+VSsodHXD2kilwzhV5ww139bhxzPI+f6nheOqcQHyJkubDZ9XxS57d2uQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="M/st2kFh";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE357606A31D
	for <linux-cifs@vger.kernel.org>; Thu, 17 Dec 2026 13:03:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M/st2kFh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B783D1F01564;
	Thu, 17 Dec 2026 13:03:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797512639;
	bh=qgdMyPqdPiBbmeMwSl653qUin3VXyuLQUiHZUF7Y1u0=;
	h=From:To:Cc:Subject:Date;
	b=M/st2kFh7wzR0QY03HffwjaTJazkzGFcrc6IA4Hn4dineB3u1w6CZwdBplbjj7zFp
	 nznL0sZabTvV3qRuyhMqRHRhMDW6ARQq84/a3rLGvIJyH+leJM5kg4zJuRzw6IYWDS
	 /2TOWgZI3RyGrRnGT/cWK7yRyajZkOXdiec8ifd67/NUHOvde7LdZzlsRPHyK+vxsB
	 XHjujrq1HyjSiuAowACFNz9Ora4mficSC7+qaIq1WmHyfHvvepNF+BfoHKoyZ1FRlZ
	 jDqM9RidSnjigE+L94zNyWsXBl3l/2KFCtaITRuX4uhZnkdAUlQOf8H9zCZFHYyTx9
	 eOn2sAsuE/kHA==
From: Sasha Levin <sashal@kernel.org>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>,
	Hyunchul Lee <hyc.lee@gmail.com>,
	linux-cifs@vger.kernel.org
Subject: [PATCH v2 1/3] ksmbd: destroy the request workqueues after the transports are stopped
Date: Thu, 17 Dec 2026 08:03:55 -0500
Message-ID: <20261217130357.2740874-1-sashal@kernel.org>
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

ksmbd_server_shutdown() calls ksmbd_workqueue_destroy() before
ksmbd_conn_transport_destroy() stops the listeners and the connection
threads. ksmbd_workqueue_destroy() sets ksmbd_req_wq to NULL and
destroys ksmbd_unbound_wq, ksmbd_wq and ksmbd_break_wq. A connection
thread that reads a request in that window passes it to
ksmbd_queue_request(), which calls queue_work() on the NULL ksmbd_req_wq
and oopses. rmmod then waits forever in stop_sessions() for the
connection that thread never releases.

With an msleep() added at the start of ksmbd_server_shutdown(), so that
clients can connect after the unload has started, smbclient loops
running against a load and unload loop hit it:

  Oops: general protection fault, probably for non-canonical address 0xdffffc0000000038: 0000 [#1] SMP KASAN NOPTI
  KASAN: null-ptr-deref in range [0x00000000000001c0-0x00000000000001c7]
  CPU: 0 UID: 0 PID: 2347 Comm: ksmbd:::ffff:12 Not tainted 7.4.0-rc6+ #1 PREEMPT(full)
  RIP: 0010:__queue_work+0x50/0xe10
  [...]
  Call Trace:
   queue_work_on+0xc4/0x100
   ksmbd_server_process_request+0x216/0x3b0 [ksmbd]
   ksmbd_conn_handler_loop+0x6b6/0xe70 [ksmbd]
   kthread+0x316/0x3e0
  [...]
  Modules linked in: ksmbd(-) smb_compress nls_ucs2_utils [last unloaded: ksmbd]

Each connection thread holds a module reference, so rmmod is refused
while clients are connected, but that reference does not stop an unload
that has already started: a connection thread that was created just
before the unload and takes its reference after it is not waited for.
Unloading the module needs CAP_SYS_MODULE; the client needs no
privileges.

Destroy the request workqueues after the transports are stopped and the
procfs entries are removed. The listeners can also come back up during
the unload when a daemon startup races with it; the next patch deals
with that.

Request work can now run after ksmbd_ipc_release() has unregistered the
netlink family. The daemon's reply to an IPC request sent after that,
or just before it, is dropped, so the request waits IPC_WAIT_TIMEOUT
(2 seconds) and stop_sessions() waits for its connection. Once the
family is unregistered, mark the IPC as stopped, wake the waiting
requests and fail new ones at once.

Found while reading the code around a lockdep report from slockdep.

Fixes: 0626e6641f6b ("cifsd: add server handler for central processing and tranport layers")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
Changes in v2:
- Request work can now run after the netlink family is unregistered,
  where an IPC request waited 2 seconds for a reply that could no longer
  arrive. ksmbd_ipc_release() now fails the waiting and later IPC
  requests (review feedback).
- Quote the oops, hit with a delay added at the start of
  ksmbd_server_shutdown().
- Rebased on ksmbd-for-next.

v1: https://lore.kernel.org/all/20261216155404.897670-1-sashal@kernel.org/

Patch 2 relies on "ksmbd: register the netlink family last in module
init", which is already in ksmbd-for-next.

 fs/smb/server/server.c        |  2 +-
 fs/smb/server/transport_ipc.c | 18 +++++++++++++++++-
 2 files changed, 18 insertions(+), 2 deletions(-)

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
index c108828262381..c633fa0991a81 100644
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
@@ -619,6 +621,10 @@ static void *ipc_msg_send_request(struct ksmbd_ipc_msg *msg, unsigned int handle
 	init_waitqueue_head(&entry.wait);
 
 	down_write(&ipc_msg_table_lock);
+	if (ipc_msg_stopped) {
+		up_write(&ipc_msg_table_lock);
+		return NULL;
+	}
 	entry.handle = handle;
 	hash_add(ipc_msg_table, &entry.ipc_table_hlist, entry.handle);
 	up_write(&ipc_msg_table_lock);
@@ -630,7 +636,8 @@ static void *ipc_msg_send_request(struct ksmbd_ipc_msg *msg, unsigned int handle
 	}
 
 	ret = wait_event_interruptible_timeout(entry.wait,
-					       entry.response != NULL,
+					       entry.response ||
+					       READ_ONCE(ipc_msg_stopped),
 					       IPC_WAIT_TIMEOUT);
 
 	down_write(&ipc_msg_table_lock);
@@ -1038,8 +1045,17 @@ void ksmbd_rpc_id_free(int handle)
 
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

