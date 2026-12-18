Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797612448;
	b=l+odx59fqitTjbMFpgrduEp51ddP+NLkAL4SBWoeg5LuVrQqFRBpRFlOeVs3lfy7mOou
	 GHzS9Vt48KJ3g94P8/fQvcSSIQkwIpaC2HU9Qzg828IFWGE6Gynjez/PBO1biVw0F+whi
	 9nc/A7OZ5lD+zI8AuKZYgiZDv72UeHBHaUg+40OBpNkMkg9mNWyOrqkTZhA4cuNKkWKhW
	 UJk6jq9Mg9Cw/9nEisHYYC6DkzP7VLOgiKj8C0gSGs/5fOViUObQcEfWPw3RXy7YqU16E
	 hdK9R8PP0lRygCSIivnIXpdcVVcsgbocOLwuPzJxXQYTYe1Y3hHdwsIEj/ugtQ6Dppw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797612448;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=L5Eta2lCFtc2BKk0FszBXQwibZdyAVlnub5Dgu9eXWw=;
	b=ybzI99wb66QZj3mTKJknGwFUutLg1ccw1qlrIkswfszM0Tx19UnhmEaEJFBtqRc5C8Ww
	 sglCoQPJfxEUGPF9aZghTafLvIxmE70gKmgaUiZ19IOzglOdB6WZeqma3FhZ6nT7s8nq2
	 HjpbS0SIlP8kBf2wJQPrSehnPyGlW1/504uwFXvqe138iSewbgEywLnr+PurwhfQTSuHO
	 i5SBWKpmwTmx4pu58PX5yNs7TG684Fx/3lKPNAHgK7wKx0gjS934KP/mHCH4S9BQixt//
	 wc3cJr3VSHpTibeSTXIzHP6HKZ2qyFkgDjKQNXAFFdkwVf4Pvs0SN+oMv8g7x9uzo/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZsJG6jTC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F224E606A69A
	for <linux-cifs@vger.kernel.org>; Fri, 18 Dec 2026 16:47:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZsJG6jTC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EB5ED1F000DB;
	Fri, 18 Dec 2026 16:47:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797612447;
	bh=L5Eta2lCFtc2BKk0FszBXQwibZdyAVlnub5Dgu9eXWw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZsJG6jTC+95msFcLeUFlSv2rx69zFOH1FsJJzGpdA1do4pqyaDuCNOzNf8ceo42SB
	 Ndak7TBCPumPWHS/lFvcoMfPieuULdZa4An1T5ZWPvEe4OnZEQQs4ukkglTyNeT6ua
	 suE16pKRm8yEC9a8M/JEYsLPpppXdsCDdoOmn5ufj8OY1doo2f5b+oh+v/+sPHt6dO
	 ouB9NgBj6X5tlUHAX50DgpW+jv2GOACh9Ciyhz8WfZNEkMOpiBvm7pqn4jIsV2GTBN
	 NMQvGEEAmgJ52oLXN6Q3rdQO30OlEozlwFLqkqa4ro5lyPLKMr/NxFB7+KPKf+ERMn
	 5lOSQjzeaHZpg==
From: Sasha Levin <sashal@kernel.org>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>,
	Hyunchul Lee <hyc.lee@gmail.com>,
	linux-cifs@vger.kernel.org
Subject: [PATCH 2/3] ksmbd: take the connection thread's module reference before starting it
Date: Fri, 18 Dec 2026 11:47:23 -0500
Message-ID: <20261218164724.3543767-2-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218164724.3543767-1-sashal@kernel.org>
References: <20261218164724.3543767-1-sashal@kernel.org>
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

A connection handler thread takes its reference on the ksmbd module
with __module_get() from inside the new thread. The TCP and RDMA
listeners keep accepting connections after rmmod has committed to the
unload, until ksmbd_server_exit() stops them. A thread started for
such a connection takes a reference that no longer keeps the module
loaded, and the unload waits for it only until it has removed its
connection from conn_list. The thread then still runs module code: it
frees the connection's buffers and drops its reference, which can queue
the release work on ksmbd_conn_wq after the unload has destroyed that
workqueue, and it goes on in module text that the unload can free under
it.

Take the reference with try_module_get() before the thread is started,
and drop the connection when that fails. A connection thread then
always holds a reference that keeps the module loaded until the thread
exits, and none is started once the unload has begun.

Found while reviewing a fix for a report from slockdep.

Fixes: 0626e6641f6b ("cifsd: add server handler for central processing and tranport layers")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/smb/server/connection.c     |  1 -
 fs/smb/server/transport_rdma.c |  8 ++++++++
 fs/smb/server/transport_tcp.c  | 10 ++++++++++
 3 files changed, 18 insertions(+), 1 deletion(-)

diff --git a/fs/smb/server/connection.c b/fs/smb/server/connection.c
index 093d7cfd7191a..0535019d9f4e1 100644
--- a/fs/smb/server/connection.c
+++ b/fs/smb/server/connection.c
@@ -768,7 +768,6 @@ int ksmbd_conn_handler_loop(void *p)
 	int size;
 
 	mutex_init(&conn->srv_mutex);
-	__module_get(THIS_MODULE);
 
 	max_req = server_conf.max_inflight_req;
 	conn->last_active = jiffies;
diff --git a/fs/smb/server/transport_rdma.c b/fs/smb/server/transport_rdma.c
index 8f44e5c3c3734..86e575d9ca056 100644
--- a/fs/smb/server/transport_rdma.c
+++ b/fs/smb/server/transport_rdma.c
@@ -306,9 +306,16 @@ static int smb_direct_new_connection(struct smb_direct_listener *listener,
 	struct task_struct *handler;
 	int ret;
 
+	/* The connection thread drops this reference when it exits. */
+	if (!try_module_get(THIS_MODULE)) {
+		smbdirect_socket_release(client_sc);
+		return -ENODEV;
+	}
+
 	t = alloc_transport(client_sc);
 	if (!t) {
 		smbdirect_socket_release(client_sc);
+		module_put(THIS_MODULE);
 		return -ENOMEM;
 	}
 
@@ -324,6 +331,7 @@ static int smb_direct_new_connection(struct smb_direct_listener *listener,
 	return 0;
 out_err:
 	free_transport(t);
+	module_put(THIS_MODULE);
 	return ret;
 }
 
diff --git a/fs/smb/server/transport_tcp.c b/fs/smb/server/transport_tcp.c
index 8456ad35a5dcd..09ec711996259 100644
--- a/fs/smb/server/transport_tcp.c
+++ b/fs/smb/server/transport_tcp.c
@@ -236,11 +236,20 @@ static int ksmbd_tcp_new_connection(struct socket *client_sk)
 	struct tcp_transport *t;
 	struct task_struct *handler;
 
+	/* The connection thread drops this reference when it exits. */
+	if (!try_module_get(THIS_MODULE)) {
+		sock_release(client_sk);
+		if (server_conf.max_connections)
+			atomic_dec(&active_num_conn);
+		return -ENODEV;
+	}
+
 	t = alloc_transport(client_sk);
 	if (!t) {
 		sock_release(client_sk);
 		if (server_conf.max_connections)
 			atomic_dec(&active_num_conn);
+		module_put(THIS_MODULE);
 		return -ENOMEM;
 	}
 
@@ -262,6 +271,7 @@ static int ksmbd_tcp_new_connection(struct socket *client_sk)
 		pr_err("cannot start conn thread\n");
 		rc = PTR_ERR(handler);
 		ksmbd_tcp_disconnect(KSMBD_TRANS(t));
+		module_put(THIS_MODULE);
 	}
 	return rc;
 }
-- 
2.53.0

