Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797344902;
	b=SYz7G/j++2B2rimKXdQRIrD32SFXVdatGDQsmlNtZSNzx3LAVXvalJ0cQ3500nCjh8T8
	 2XrfhjETsa2ZZMEs7nPKGaXDhKjBdLH6lk4ZqTd2Bmqht6omZKvu590rIErKJmD+0qVmn
	 LKJk+hf91PeiPOCAMUhpXn5n3QpZQBfMZeRYuYTsmwSJBA0Nke51XF3XDu69jkzfue7JT
	 KGy1mSbcJsnyuQNrDJnSBaKwz5uBPSV7D9jjeSVzucKhNHovnqANKEsJgVm3AhIgVyI1o
	 crgGuoFHw6pkqJZ0XFNDOSZhkkHESvCKiUJN9/V9KGYEjyDCtu9Vj3b5TTUc4NY8PJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797344902;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=IZwN5ZszPrl74cMPnzz3yJKeEmsX5zwRw8El4BU42sQ=;
	b=Thy+ZNiYM8CxIFY9ARtLFskriGxy3t+FK7Ykv5iQA6/pweVXu+FE1Afwo6en9BhR4F5P
	 JG2MR/zzCEKVKWRlIF9CG1FypjyvC4E1Ci7NxgwWNLQM19DeIvZ+JJmX/OoViUKHJ8pCy
	 Qaj+BszHxTSe3idtuB1tt08M8v9msFBAHmqDETp/rUpdR1pY9cDoMyg+k9oYSJhUUwW4m
	 mI+5XshtsUwsLi1jGTWu+qy66c0nM6/Oquq2pIr/l/fEceBrLpoBOfBN5rSUYN17hV5Vv
	 boum+StV3cu2g+gtaAxJuGcnb86SFiB1m4bWy254Odbu/LnZNtix9cJYQMb//jj/E5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=ckNLZIXh;
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A397606A31D
	for <linux-cifs@vger.kernel.org>; Tue, 15 Dec 2026 14:28:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A397606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=ckNLZIXh
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=IZ
	wN5ZszPrl74cMPnzz3yJKeEmsX5zwRw8El4BU42sQ=; b=ckNLZIXhtBFMEf9CsY
	wmTTl6+1kYp+Mkz9FqMPbnpv+Ygg5W0fsM7u8EJ8q5xFRTY1zWZ48zUw5uCI0TC7
	IRe7nE06kBnAkHVYawnQziwCZzmSVztQM2VLUX4N/inBIRqX/+BMs+YdoNSFa4oM
	V59SyZI6ha19VV9YNMTaWyySY=
Received: from shaos.localdomain (unknown [])
	by gzga-smtp-mtada-g0-0 (Coremail) with SMTP id _____wD3n0w9TiFr60OcPw--.23067S2;
	Tue, 15 Dec 2026 22:27:09 +0800 (CST)
From: Shawn Shao <shawnq1@163.com>
To: linkinjeon@kernel.org,
	pc@manguebit.org
Cc: senozhatsky@chromium.org,
	tom@talpey.com,
	chenxiaosong@chenxiaosong.com,
	metze@samba.org,
	linux-cifs@vger.kernel.org
Subject: [PATCH v2] smb: server: enforce max_connections for SMB Direct
Date: Tue, 15 Dec 2026 14:27:09 +0000
Message-Id: <20261215142709.1841987-1-shawnq1@163.com>
X-Mailer: git-send-email 2.34.1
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
X-CM-TRANSID:_____wD3n0w9TiFr60OcPw--.23067S2
X-Coremail-Antispam: 1Uf129KBjvJXoW3GFyftw1rZryrKw13uFWfZrb_yoWfGF45pF
	ZF9rWxCrZ8Xr13GFykJFWDu3WYkFWkWFy7Kr97W3WxZws7tw4FyF4ktwn0gr1kGr95Gry0
	vr4j939Fka15ArJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07URWl9UUUUU=
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbC8R7F02shTj7DsgAA3y


ksmbd enforces the global max_connections limit in the TCP accept path, but
the SMB Direct listener creates connections without reserving a slot. Thus,
independent RDMA connections can exceed the configured server limit.

The shared admission helper must not increment the active count and then
undo the increment when the limit is reached. During that rollback window, a
concurrent connection can observe a temporary overcount and be rejected even
after another connection has freed a slot.

Reserve a slot with atomic_try_cmpxchg() only while the current count is
below the configured limit. When the count appears full, compare-exchange it
against itself to confirm the value is still current; retry if a concurrent
disconnect changed it. Rejected attempts do not transiently consume a slot.

Signed-off-by: Shawn Shao <shawnq1@163.com>
---
Changes in v2:
- Reserve a slot with cmpxchg instead of incrementing and rolling back an
  over-limit attempt. Retry if a disconnect changes the observed full count.

Tested: Built fs/smb/server/ and a full x86_64 kernel with
CONFIG_SMB_SERVER_SMBDIRECT=y, CONFIG_SMBDIRECT=y, and CONFIG_RDMA_RXE=y on
Linux 7.4-rc7. A two-guest Soft-RoCE test with max_connections=1 accepted the
first mount, rejected a second concurrent mount, and accepted a new mount after
the first disconnected. A KASAN-enabled test kernel ran the shared admission
helper from 16 kernel threads for 4096 acquire/release attempts each. It
reported zero simultaneous-holder violations and a final counter of zero. A
deterministic C11 model checks the v1 false-rejection ordering and v2 retry.
The kernel stress run does not deterministically force that exact ordering.
Test logs and the stress harness are in the Gist.
Reproduction: https://gist.github.com/shaos26/60de23143a498595370a187a85fc5180

 fs/smb/server/connection.c     | 32 ++++++++++++++++++++++++++++++++
 fs/smb/server/connection.h     |  2 ++
 fs/smb/server/proc.c           |  3 ++-
 fs/smb/server/transport_ipc.c  |  2 +-
 fs/smb/server/transport_rdma.c | 10 ++++++++++
 fs/smb/server/transport_tcp.c  | 14 ++++----------
 6 files changed, 51 insertions(+), 12 deletions(-)

diff --git a/fs/smb/server/connection.c b/fs/smb/server/connection.c
index 0fcf90b877ae4..e9ae35bc13bcb 100644
--- a/fs/smb/server/connection.c
+++ b/fs/smb/server/connection.c
@@ -6,6 +6,7 @@
 
 #include <linux/mutex.h>
 #include <linux/freezer.h>
+#include <linux/limits.h>
 #include <linux/module.h>
 
 #include "server.h"
@@ -24,6 +25,8 @@ static DEFINE_MUTEX(init_lock);
 static struct ksmbd_conn_ops default_conn_ops;
 static struct delayed_work session_expiration_work;
 static bool stopping_session_expiration_work;
+/* Shared by TCP and SMB Direct admission control. */
+static atomic_t active_num_conn = ATOMIC_INIT(0);
 
 DEFINE_HASHTABLE(conn_list, CONN_HASH_BITS);
 DECLARE_RWSEM(conn_list_lock);
@@ -277,6 +280,35 @@ void ksmbd_conn_free(struct ksmbd_conn *conn)
 	ksmbd_conn_put(conn);
 }
 
+bool ksmbd_conn_limit_acquire(void)
+{
+	unsigned int limit = READ_ONCE(server_conf.max_connections);
+	int active = atomic_read(&active_num_conn);
+
+	if (!limit) {
+		atomic_inc(&active_num_conn);
+		return true;
+	}
+
+	/* Reject only if the count is still full at the cmpxchg. */
+	for (;;) {
+		if (active >= 0 && (unsigned int)active < limit &&
+		    active < INT_MAX) {
+			if (atomic_try_cmpxchg(&active_num_conn, &active,
+					       active + 1))
+				return true;
+		} else if (atomic_try_cmpxchg(&active_num_conn, &active,
+					     active)) {
+			return false;
+		}
+	}
+}
+
+void ksmbd_conn_limit_release(void)
+{
+	atomic_dec(&active_num_conn);
+}
+
 /**
  * ksmbd_conn_alloc() - initialize a new connection instance
  *
diff --git a/fs/smb/server/connection.h b/fs/smb/server/connection.h
index e202bf7f3b981..0fabd856c075d 100644
--- a/fs/smb/server/connection.h
+++ b/fs/smb/server/connection.h
@@ -223,6 +223,8 @@ void ksmbd_conn_wait_idle(struct ksmbd_conn *conn);
 int ksmbd_conn_wait_idle_sess(struct ksmbd_conn *curr_conn,
 			      struct ksmbd_session *sess);
 struct ksmbd_conn *ksmbd_conn_alloc(void);
+bool ksmbd_conn_limit_acquire(void);
+void ksmbd_conn_limit_release(void);
 void ksmbd_conn_free(struct ksmbd_conn *conn);
 struct ksmbd_conn *ksmbd_conn_get(struct ksmbd_conn *conn);
 void ksmbd_conn_put(struct ksmbd_conn *conn);
diff --git a/fs/smb/server/proc.c b/fs/smb/server/proc.c
index e5a9158c09bd5..30291429d16e8 100644
--- a/fs/smb/server/proc.c
+++ b/fs/smb/server/proc.c
@@ -158,7 +158,8 @@ static int proc_show_ksmbd_stats(struct seq_file *m, void *v)
 		   server_conf.enforced_signing ? "yes" : "no");
 	seq_printf(m, "bind_interfaces_only:\t%s\n",
 		   server_conf.bind_interfaces_only ? "yes" : "no");
-	seq_printf(m, "max_connections:\t%u\n", server_conf.max_connections);
+	seq_printf(m, "max_connections:\t%u\n",
+		   READ_ONCE(server_conf.max_connections));
 	seq_printf(m, "max_connections_per_ip:\t%u\n",
 		   server_conf.max_ip_connections);
 	seq_printf(m, "max_sessions_per_connection:\t%u\n",
diff --git a/fs/smb/server/transport_ipc.c b/fs/smb/server/transport_ipc.c
index e8dfc42a1d081..ef497ac549e41 100644
--- a/fs/smb/server/transport_ipc.c
+++ b/fs/smb/server/transport_ipc.c
@@ -348,7 +348,7 @@ static int ipc_server_config_on_startup(struct ksmbd_startup_request *req)
 		init_smbd_max_io_size(req->smbd_max_io_size);
 
 	if (req->max_connections)
-		server_conf.max_connections = req->max_connections;
+		WRITE_ONCE(server_conf.max_connections, req->max_connections);
 
 	if (req->max_ip_connections)
 		server_conf.max_ip_connections = req->max_ip_connections;
diff --git a/fs/smb/server/transport_rdma.c b/fs/smb/server/transport_rdma.c
index ee28a4d1cc869..90191c3b1d77e 100644
--- a/fs/smb/server/transport_rdma.c
+++ b/fs/smb/server/transport_rdma.c
@@ -15,6 +15,7 @@
 
 #include "glob.h"
 #include "connection.h"
+#include "server.h"
 #include "smb_common.h"
 #include "../common/smb2status.h"
 #include "transport_rdma.h"
@@ -218,6 +219,7 @@ static void free_transport(struct smb_direct_transport *t)
 {
 	smbdirect_socket_shutdown(t->socket);
 	ksmbd_conn_free(KSMBD_TRANS(t)->conn);
+	ksmbd_conn_limit_release();
 }
 
 static int smb_direct_read(struct ksmbd_transport *t, char *buf,
@@ -306,9 +308,17 @@ static int smb_direct_new_connection(struct smb_direct_listener *listener,
 	struct task_struct *handler;
 	int ret;
 
+	if (!ksmbd_conn_limit_acquire()) {
+		pr_info_ratelimited("Limit the maximum number of connections(%u)\n",
+				    READ_ONCE(server_conf.max_connections));
+		smbdirect_socket_release(client_sc);
+		return -EAGAIN;
+	}
+
 	t = alloc_transport(client_sc);
 	if (!t) {
 		smbdirect_socket_release(client_sc);
+		ksmbd_conn_limit_release();
 		return -ENOMEM;
 	}
 
diff --git a/fs/smb/server/transport_tcp.c b/fs/smb/server/transport_tcp.c
index 870f3cf0c2278..15abd9901d4d8 100644
--- a/fs/smb/server/transport_tcp.c
+++ b/fs/smb/server/transport_tcp.c
@@ -16,8 +16,6 @@
 #define IFACE_STATE_DOWN		BIT(0)
 #define IFACE_STATE_CONFIGURED		BIT(1)
 
-static atomic_t active_num_conn;
-
 struct interface {
 	struct task_struct	*ksmbd_kthread;
 	struct socket		*ksmbd_socket;
@@ -227,8 +225,7 @@ static int ksmbd_tcp_new_connection(struct socket *client_sk)
 	t = alloc_transport(client_sk);
 	if (!t) {
 		sock_release(client_sk);
-		if (server_conf.max_connections)
-			atomic_dec(&active_num_conn);
+		ksmbd_conn_limit_release();
 		return -ENOMEM;
 	}
 
@@ -324,11 +321,9 @@ static int ksmbd_kthread_fn(void *p)
 		}
 
 skip_max_ip_conns_limit:
-		if (server_conf.max_connections &&
-		    atomic_inc_return(&active_num_conn) > server_conf.max_connections) {
+		if (!ksmbd_conn_limit_acquire()) {
 			pr_info_ratelimited("Limit the maximum number of connections(%u)\n",
-					    atomic_read(&active_num_conn));
-			atomic_dec(&active_num_conn);
+					    READ_ONCE(server_conf.max_connections));
 			sock_release(client_sk);
 			continue;
 		}
@@ -724,8 +719,7 @@ static bool ksmbd_tcp_is_acked(struct ksmbd_transport *t,
 static void ksmbd_tcp_disconnect(struct ksmbd_transport *t)
 {
 	free_transport(TCP_TRANS(t));
-	if (server_conf.max_connections)
-		atomic_dec(&active_num_conn);
+	ksmbd_conn_limit_release();
 }
 
 static void ksmbd_tcp_shutdown(struct ksmbd_transport *t)
-- 
2.43.0

