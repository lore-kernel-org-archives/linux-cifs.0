Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436447;
	b=G56PDybRpR5ECIEu2C7eYPI8FB9Ji+WpsejqC39eLFgxv21Z4TkrPuYpXEcSF7GrQ6CN
	 /I25fVBKgW9Y4fFytwOsnexpMJXQpcuGE6XclK/OH37BE/ACDgLmgGlf4SkrDPuwdnCpB
	 ZRc3LMRD089vMGDtLe8AKmuoBG5iLwPTWeBSM9zFMwoK0SjPHMzYvq0RN9GqT+au7K0D3
	 CCYbP4myg6VqoD++RaNZVxny1PtSBWzlPyNuCtFL8So4AGiRNhz9L9zvw51KUNEiW1S0p
	 k02InS0rEq+n1BLodtWS2jTeYsl8kLOZ4BYdC9lhu4tUFl0CYTe06vOaodn/re32sxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436447;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=zP+rxAZXDVGoMEqooiuCHRqvVlXiJ3e/1MEAbuTW3ac=;
	b=ssmzw/ncwFf9qDygDpxGSa/J6gdprKqtPya1LGsvfmJCbzk4PGaetMT+WCfjiSyUEUQu
	 Zf+DpWtcxzdFm0uxSzjSWgqcPXP0H7YdDIGHAlCZGMzt2m5Q4qSe7doLcFeoIBt9xCnB7
	 1h/RBpOueGxmQDS6RqZlLtcY3uTOuAZmNAOiK0SCBQ4DrIE48KpU8W+RLLbGXpAj0AgKQ
	 4bU4vJ7TNO1JdeajPl4MvYVBtnnWfhuTxPaNuzltzFuehZflPgexeT7PjXWQc9uzpyZDD
	 b6XEEW/ymE98w8OrdxbTLHcrycg8s6gKFN+XayiYuc9JfA4dGhrmsQ2zK1j2SrLz/tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IWtpldEW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AC14606A31D
	for <linux-cifs@vger.kernel.org>; Wed, 16 Dec 2026 15:54:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IWtpldEW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 70C891F01567;
	Wed, 16 Dec 2026 15:54:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797436447;
	bh=zP+rxAZXDVGoMEqooiuCHRqvVlXiJ3e/1MEAbuTW3ac=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=IWtpldEW2MuPXB6OYPQSH8eqfWQ3gHP73F3XM7XwSC/2Fd8Tsqe6g+CHH+HMBIWfT
	 9U13iqj3IthAhKzbn4wSbDwSR5nN4wBGPucewaXdy1W7Nu9I0CGLt6s3ihoF12wSvN
	 iwt+UayaUtDskwuRELzlYnKAolD+hUnS1YQHcQPN5LUbRKeaNjt3klUBAl/Pg9JxY1
	 8l2Qt4SmXjaxzBTysz71UNgmsyxcs0+JUlHK+PhBP2uqgecDLXlbEljFDxQ5ZWNI5q
	 OJqdIp4gG4z5aPUpJ0jsEPdS1bTAFuPvOeOmjiOmfqez0ku8z9gZxHOzXgjPnkT8XR
	 4E4BnTkh/O10Q==
From: Sasha Levin <sashal@kernel.org>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>,
	Hyunchul Lee <hyc.lee@gmail.com>,
	linux-cifs@vger.kernel.org
Subject: [PATCH 2/2] ksmbd: drain the control work before tearing down the server at unload
Date: Wed, 16 Dec 2026 10:54:04 -0500
Message-ID: <20261216155404.897670-2-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216155404.897670-1-sashal@kernel.org>
References: <20261216155404.897670-1-sashal@kernel.org>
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
no longer stops the unload. Nothing at unload waits for either.

The INIT work brings the listeners back up and marks the server running
in the middle of the unload. A client that connects then can have its
request queued on a request workqueue that the unload has already
destroyed:

  Oops: general protection fault, probably for non-canonical address 0xdffffc0000000038: 0000 [#1] SMP KASAN NOPTI
  KASAN: null-ptr-deref in range [0x00000000000001c0-0x00000000000001c7]
  CPU: 3 UID: 0 PID: 4525 Comm: ksmbd:::ffff:12 Not tainted 7.4.0-rc7-00014-g741be8d29b7e #1 PREEMPT(full)
  RIP: 0010:__queue_work+0xa5/0x15b0
  [...]
  Call Trace:
   queue_work_on+0xb6/0xc0
   ksmbd_server_process_request+0x302/0x540 [ksmbd]
   ksmbd_conn_handler_loop+0xb01/0xfa0 [ksmbd]
   kthread+0x32f/0x420
  [...]
  Modules linked in: ksmbd(-) nls_ucs2_utils smb_compress [last unloaded: ksmbd]

The heartbeat can queue a RESET work the same way, and if the timer or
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

Hitting this needs an administrator to start the daemon (CAP_NET_ADMIN
with the default CONFIG_SMB_SERVER_CHECK_CAP_NET_ADMIN) while another
one unloads the module (CAP_SYS_MODULE).

Queue the control work on an ordered workqueue owned by ksmbd.
Unregister the netlink family before cancelling the heartbeat, as
genl_unregister_family() waits for a running startup handler and no
handler can arm the timer after it returns. Then destroy the control
workqueue, which runs anything still queued, before the transports are
stopped, so that the rest of the shutdown undoes whatever that work
started.

Found while reading the code around a lockdep report from slockdep.

Fixes: 0626e6641f6b ("cifsd: add server handler for central processing and tranport layers")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/smb/server/server.c        | 15 +++++++++++++--
 fs/smb/server/transport_ipc.c |  3 ++-
 2 files changed, 15 insertions(+), 3 deletions(-)

diff --git a/fs/smb/server/server.c b/fs/smb/server/server.c
index b55fe69177f78..6d8c89e50eabf 100644
--- a/fs/smb/server/server.c
+++ b/fs/smb/server/server.c
@@ -42,6 +42,7 @@ struct server_ctrl_struct {
 };
 
 static DEFINE_MUTEX(ctrl_lock);
+static struct workqueue_struct *ksmbd_ctrl_wq;
 /* Protects the strings in server_conf.conf[] */
 DEFINE_MUTEX(server_conf_lock);
 
@@ -672,7 +673,7 @@ static int __queue_ctrl_work(int type)
 	__module_get(THIS_MODULE);
 	ctrl->type = type;
 	INIT_WORK(&ctrl->ctrl_work, server_ctrl_handle_work);
-	queue_work(system_long_wq, &ctrl->ctrl_work);
+	queue_work(ksmbd_ctrl_wq, &ctrl->ctrl_work);
 	return 0;
 }
 
@@ -792,6 +793,8 @@ static int ksmbd_server_shutdown(void)
 
 	class_unregister(&ksmbd_control_class);
 	ksmbd_ipc_release();
+	/* Run the control work queued before the heartbeat was cancelled. */
+	destroy_workqueue(ksmbd_ctrl_wq);
 	ksmbd_conn_transport_destroy();
 	/*
 	 * ksmbd_conn_transport_destroy() calls delete_proc_clients() and destroys
@@ -863,15 +866,23 @@ static int __init ksmbd_server_init(void)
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
index f2335145edafb..dea4afc48e53e 100644
--- a/fs/smb/server/transport_ipc.c
+++ b/fs/smb/server/transport_ipc.c
@@ -1037,8 +1037,9 @@ void ksmbd_rpc_id_free(int handle)
 
 void ksmbd_ipc_release(void)
 {
-	cancel_delayed_work_sync(&ipc_timer_work);
+	/* A startup request can arm the heartbeat until the family is gone. */
 	genl_unregister_family(&ksmbd_genl_family);
+	cancel_delayed_work_sync(&ipc_timer_work);
 }
 
 void ksmbd_ipc_soft_reset(void)
-- 
2.53.0

