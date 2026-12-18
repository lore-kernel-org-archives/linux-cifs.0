Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797612443;
	b=snhkdMy6K5AsFMhRm7dxwNBcV2DWcuX5eZ5qNKbQvfbqPQY/EfHlkmN5RJI+rVJazmZp
	 6cn+m1tfHV/vnz6zqNDXr7tHKRLyd6GJIFBhsLOWfWAM0hjCn5VpUpvnXaRxYsMjtPsRi
	 m7s1kRQm7kp9EfYFXc8o4fqrsCrLYtYr9iifD3zUm1JDVT2QdejnBxoKAH9zgfljuZWjw
	 w/iUnV+OHjYXi9OdRagkILx3G+m7cwXUhSbhemRV8ogG7PJoR2Pbs2DaBmpnbha1aWUUp
	 nQ8sJys1CQB3L46r2InNsga/NpMqm9VsvoTzoOloqYaPUqrQpreO4vNH5Fq64fkt97g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797612443;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=D2W4Fh7uCA4CeX0SQH5KDCxS3ChJ32nDU8x/D3VRd5g=;
	b=OgzSayggzUGLdNcVrftbmQKR3IeI1JUr0EC+LvCzryXb/hskomKLot0FU5+45JnZOlj0
	 FOPWB3MxCYa5bWXfa92sE0KJtYkD3yRdd/AtJcCYnquSHGRYTxbauCork+kMJm91owB+p
	 iEYynaB22CpEBzAMnR9ZxiC7wJ3BYVMsD4qZHjEqj6gX1CS9dDh0yoto0we/0po7h7X5F
	 dlMoTb2Wst1WxMX73CTk3MXj0v2+O8SHZsNhx/Kjc9KYTyYWsT8a/8xk6g9vY7qC5z+Td
	 e68N1owfd7nxGCwyRYlDABvBquGcZZs5dfXRNosliN7jN+wKzBLOM7p0cSdztSD2skw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZJMnsuyA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCCA9606A33A
	for <linux-cifs@vger.kernel.org>; Fri, 18 Dec 2026 16:47:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZJMnsuyA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EDCDE1F008B0;
	Fri, 18 Dec 2026 16:47:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797612443;
	bh=D2W4Fh7uCA4CeX0SQH5KDCxS3ChJ32nDU8x/D3VRd5g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZJMnsuyAtB6luSHBpMuSYIwCPrHSWpj1QMlBFC7dBPWP1FB3dIqGseroSBiPC7byG
	 QMsDIvMiZGkYVC1HdgF8odSZvkjqzZaN2DZKrS2qiVdpIWOsNRYF+iSupkDONzC104
	 tJRnYDt2gnkpXa2Oni5SuHX9LfC9Q+mkWDCOV7LXz6V4VHyJdzyLjqw9/v2E/9H6PC
	 UZ8jkCFFIKOKo7toXKyffUHWecE/0b0HjOngnYUH3dXN9US9FU/ijy40pVfPnzIdX0
	 kVhkRBy4FUe/qIdfJ6V4UHg8/bVeaAH9ggNY2/jOV79jmiJO4snJjcjylj35GRheay
	 EOIVMyNqQPg8Q==
From: Sasha Levin <sashal@kernel.org>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>,
	Hyunchul Lee <hyc.lee@gmail.com>,
	linux-cifs@vger.kernel.org
Subject: [PATCH v3 2/3] ksmbd: drain the control work before tearing down the server at unload
Date: Fri, 18 Dec 2026 11:47:19 -0500
Message-ID: <20261218164720.3543720-2-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218164720.3543720-1-sashal@kernel.org>
References: <20261218164720.3543720-1-sashal@kernel.org>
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

A startup request from ksmbd.mountd that passed its state check just
before rmmod set SERVER_STATE_SHUTTING_DOWN goes on after
ksmbd_ipc_release() has cancelled the heartbeat. It can arm
ipc_timer_work again, whose heartbeat can queue RESET control work, and
it queues INIT control work on system_long_wq. Nothing at unload waits
for any of them, so the timer or the work can run after the module is
freed:

  BUG: unable to handle page fault for address: fffffbfff802b626
  RIP: 0010:__run_timer_base.part.0+0x353/0xa50
  Call Trace:
   run_timer_softirq+0x127/0x270
   handle_softirqs+0x1fa/0x840
  Modules linked in: nls_ucs2_utils smb_compress [last unloaded: ksmbd]

Queue the control work on an ordered workqueue owned by ksmbd, cancel
the heartbeat after the netlink family is unregistered, as
genl_unregister_family() waits for a running startup handler, and
destroy the control workqueue before the transports are stopped.

Found while reading the code around a lockdep report from slockdep.

Fixes: 0626e6641f6b ("cifsd: add server handler for central processing and tranport layers")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
v3: shorter message, no code change
v2: rebase on ksmbd-for-next and over 1/3; correct the message (review)
v2: https://lore.kernel.org/all/20261217130357.2740874-2-sashal@kernel.org/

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
index 0000cd4892653..88eef462db16a 100644
--- a/fs/smb/server/transport_ipc.c
+++ b/fs/smb/server/transport_ipc.c
@@ -1053,8 +1053,9 @@ void ksmbd_ipc_release(void)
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

