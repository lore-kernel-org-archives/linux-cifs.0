Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797512640;
	b=xaPt7jZuQOxuiYTB/hmcVmT8c9r0AQ7Pjh8gDXvKf1g/mVLmk8wFbnva2YoSa70ZQn1Y
	 CzpGg0aE8V2vkeTnnR0GBfsWiUp/kbmrTw0aAJ4nUiSeLxdoEr7MOvx+cFSeW4VZHBrPr
	 XnAFkyOpW7UYeTI1ya4IqWmgrQq0jIpm1bemZwtNWKs76glszqwDZ2EhrNjtFoE23bKYg
	 +/Z/yB0w62v87g/owAdnI9LlICo3xCUbDad5Lq/3LKPL2pExbPMpHYmnr13LS3gQg8UJ7
	 BlmbQOxA/hJqiQ69d4FaIIXjeHIvQ4CkVvv1Ql5Rmy+uPI7KPziSjCGM22Np0WEyxvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797512640;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=/UvEbaFUeX7YFGaIUjIiVA5PTo9R5UdMG9bNwDzWvH4=;
	b=JjdgNvY/7LF61zohf7bnw7yOk+LDmrJb0SJ6FpiXtPudj8pc2eky9MUlSgJB+jfPcWG8
	 rjT7NJSbopSP8NRa1LoUuHiuZUxaUJXbYJU2TsrRWX2UmHOLKAywJ9nTLhpWrxjhuPOsd
	 rDzvvDqt88VXu7+Zao9RkXawbmU7l/BrJv1mtQGian/7ZmrNY4gdv8eAhVGMghHTpVQDa
	 6QaJhIweAEZpc/EK+bidc8IzFXZxJsLyerE2GQ64AeTzZpXBlC1IE1+QqBFvWD/T9eDgT
	 juKjf6LLbmTtrd9/2N1XJADNLUUQJbC3C/3xPFB/Kr+u9w1nK8sv0aFq/Cu9Msc8f0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TdrXaIW5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAC7E606A31D
	for <linux-cifs@vger.kernel.org>; Thu, 17 Dec 2026 13:04:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TdrXaIW5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A9D331F01565;
	Thu, 17 Dec 2026 13:03:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797512640;
	bh=/UvEbaFUeX7YFGaIUjIiVA5PTo9R5UdMG9bNwDzWvH4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=TdrXaIW5bWKf1ZLk6zG2+ObORTadElySIMuRwsYDQVY8Y4dVk56fD1V5Su605Xv+d
	 cN5JedQz7ovyF3Z6KcQF/VESnofNiIqgCGFAGp+8ATf9pVmPY6iJYSC73Zw97lCl1a
	 rxuanyUGkRXhWtxmOJRmhGlTVD6oK/RM/0NPoyiXJJhs00RM13PRv5mFeJ6eqGsSRK
	 UUJ3CecTKg9G1FRaluaDRGE4CUyFFpytXUkXFHh1+z73tNswQIjbvc7oMSHrqcTT7J
	 FslwZ5IrfLWk4oo15sLmPtPalsoH1VsEwYmApCR4nz8PmYwZt6bosITIyZSH/+1aZt
	 eadbs+70fRMPw==
From: Sasha Levin <sashal@kernel.org>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>,
	Hyunchul Lee <hyc.lee@gmail.com>,
	linux-cifs@vger.kernel.org
Subject: [PATCH v2 2/3] ksmbd: drain the control work before tearing down the server at unload
Date: Thu, 17 Dec 2026 08:03:56 -0500
Message-ID: <20261217130357.2740874-2-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217130357.2740874-1-sashal@kernel.org>
References: <20261217130357.2740874-1-sashal@kernel.org>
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

A startup request from ksmbd.mountd checks the server state under
startup_lock, but ksmbd_server_shutdown() sets SERVER_STATE_SHUTTING_DOWN
without that lock. A startup that passed the check just before rmmod set
the state goes on after ksmbd_ipc_release() has cancelled the heartbeat:
it arms ipc_timer_work again when an IPC timeout is configured, and it
queues INIT control work on system_long_wq with a module reference that
no longer stops the unload. The heartbeat can queue a RESET work the
same way. Nothing at unload waits for any of them, and if the timer or
a work item runs after the module is freed the kernel crashes:

  BUG: unable to handle page fault for address: fffffbfff802b626
  #PF: supervisor read access in kernel mode
  #PF: error_code(0x0000) - not-present page
  Oops: Oops: 0000 [#1] SMP KASAN NOPTI
  CPU: 1 UID: 0 PID: 3290 Comm: bash Not tainted 7.4.0-rc7-00014-g741be8d29b7e #1 PREEMPT(full)
  RIP: 0010:__run_timer_base.part.0+0x353/0xa50
  [...]
  Call Trace:
   run_timer_softirq+0x127/0x270
   handle_softirqs+0x1fa/0x840
   __irq_exit_rcu+0x15b/0x210
   irq_exit_rcu+0x9/0x20
   sysvec_apic_timer_interrupt+0x36/0x80
  [...]
  Modules linked in: nls_ucs2_utils smb_compress [last unloaded: ksmbd]

The INIT work does nothing once it sees SERVER_STATE_SHUTTING_DOWN, but
it still brings the listeners up in the middle of the unload if its own
check ran before rmmod set the state, or if a reset has put the state
back to SERVER_STATE_STARTING_UP since. A client that connects then can
have its request queued on a request workqueue that the unload has
already destroyed.

Hitting this needs an administrator to start the daemon (CAP_NET_ADMIN
with the default CONFIG_SMB_SERVER_CHECK_CAP_NET_ADMIN) while another
one unloads the module (CAP_SYS_MODULE).

Queue the control work on an ordered workqueue owned by ksmbd.
Unregister the netlink family before cancelling the heartbeat, as
genl_unregister_family() waits for a running startup handler and no
handler can arm the timer after it returns. Then destroy the control
workqueue, which runs anything still queued, before the transports are
stopped, so that the rest of the shutdown tears down the listeners and
the request workqueue that work may have set up.

Found while reading the code around a lockdep report from slockdep.

Fixes: 0626e6641f6b ("cifsd: add server handler for central processing and tranport layers")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
Changes in v2:
- Rebased on ksmbd-for-next and over the ksmbd_ipc_release() change in
  patch 1.
- With "ksmbd: don't start the server from an init work that a reset
  overtook" applied, the INIT work checks the state and brings the
  listeners up at unload only in narrower cases. Say so, and drop the
  oops that showed the old behavior.
- The message no longer says that the rest of the shutdown undoes
  whatever the drained work started. It tears down the listeners and the
  request workqueue, but not the state that work wrote, which patch 3
  deals with (review feedback). The drain only bounds control work that
  could already run at any point of an unload.

v1: https://lore.kernel.org/all/20261216155404.897670-2-sashal@kernel.org/

 fs/smb/server/server.c        | 15 +++++++++++++--
 fs/smb/server/transport_ipc.c |  3 ++-
 2 files changed, 15 insertions(+), 3 deletions(-)

diff --git a/fs/smb/server/server.c b/fs/smb/server/server.c
index 2c4936f4a9d8f..33ab8bab18cb5 100644
--- a/fs/smb/server/server.c
+++ b/fs/smb/server/server.c
@@ -42,6 +42,7 @@ struct server_ctrl_struct {
 };
 
 static DEFINE_MUTEX(ctrl_lock);
+static struct workqueue_struct *ksmbd_ctrl_wq;
 /* Protects the strings in server_conf.conf[] */
 DEFINE_MUTEX(server_conf_lock);
 
@@ -680,7 +681,7 @@ static int __queue_ctrl_work(int type)
 	__module_get(THIS_MODULE);
 	ctrl->type = type;
 	INIT_WORK(&ctrl->ctrl_work, server_ctrl_handle_work);
-	queue_work(system_long_wq, &ctrl->ctrl_work);
+	queue_work(ksmbd_ctrl_wq, &ctrl->ctrl_work);
 	return 0;
 }
 
@@ -800,6 +801,8 @@ static int ksmbd_server_shutdown(void)
 
 	class_unregister(&ksmbd_control_class);
 	ksmbd_ipc_release();
+	/* Run the control work queued before the heartbeat was cancelled. */
+	destroy_workqueue(ksmbd_ctrl_wq);
 	ksmbd_conn_transport_destroy();
 	/*
 	 * ksmbd_conn_transport_destroy() calls delete_proc_clients() and destroys
@@ -871,15 +874,23 @@ static int __init ksmbd_server_init(void)
 	if (ret)
 		goto err_workqueue_destroy;
 
+	ksmbd_ctrl_wq = alloc_ordered_workqueue("ksmbd-ctrl", 0);
+	if (!ksmbd_ctrl_wq) {
+		ret = -ENOMEM;
+		goto err_conn_wq_destroy;
+	}
+
 	ret = ksmbd_ipc_init();
 	if (ret)
-		goto err_conn_wq_destroy;
+		goto err_ctrl_wq_destroy;
 
 	if (create_proc_files())
 		pr_warn("Unable to create files procfs entry\n");
 
 	return 0;
 
+err_ctrl_wq_destroy:
+	destroy_workqueue(ksmbd_ctrl_wq);
 err_conn_wq_destroy:
 	ksmbd_conn_wq_destroy();
 err_workqueue_destroy:
diff --git a/fs/smb/server/transport_ipc.c b/fs/smb/server/transport_ipc.c
index c633fa0991a81..da807f1e9b5bb 100644
--- a/fs/smb/server/transport_ipc.c
+++ b/fs/smb/server/transport_ipc.c
@@ -1048,8 +1048,9 @@ void ksmbd_ipc_release(void)
 	struct ipc_msg_table_entry *entry;
 	int bkt;
 
-	cancel_delayed_work_sync(&ipc_timer_work);
+	/* A startup request can arm the heartbeat until the family is gone. */
 	genl_unregister_family(&ksmbd_genl_family);
+	cancel_delayed_work_sync(&ipc_timer_work);
 
 	/* No response can arrive any more; fail the pending requests. */
 	guard(rwsem_write)(&ipc_msg_table_lock);
-- 
2.53.0

