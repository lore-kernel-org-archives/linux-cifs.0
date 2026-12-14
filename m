Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797249406;
	b=P8gmVS8H3pDS+6JhcWZPdoemQPyFiAHAhHDzWvn/0TGfE+GkNygfJj9yKtAN05Zbz6jS
	 iv8EFRkV8dQ+TsY106f0LkbJ9Y2W7EyBMyr71zKqR18ymbI8hN1VbbfMb+MHkRCLg/Qzm
	 n/fkBfr8oH2VmpxwiYnUxeN/bDpToWlET/TmgP8LsNgcUDtDpDNZogaRCAr7Khw4lIhV+
	 eI+Jx0Lvwoddq/y84NwU0w6qerR4c3KTxxWxJox/zuMGDEf7zectciaxbWv+8ioeKy654
	 uSh0WGEj58uF4U3WhYn2tJbBwOZrHCN10Hr5nzd7VGY+5RBVobvaPT+6RZT3B/ssmmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797249406;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=8EFriMyayVn2gBY0JJhtwmFlRNrP3+RTwzN2zHr3QiY=;
	b=2IcVsQtTRvZISXW6vIl/pV2xVFEDKMzWeUQOxHlDQ53f3fVcHB5TBLLF4Z2zwViTjF92
	 BhSDl+O5Z2TEsIA+GWkBUX0ykrQxuctStwsqVQZOuf4b/pLAC+LtLufTUqrYj0WrO4bHj
	 UXMD4IcIvr36bNIjptxk95tfdbOhs4xiu2J4Xv4MeaKbl05qmo7rZY7OP+aErjGaVmqUt
	 1NP2hbZTa/RKP+g14pC6nZYkNrb1c2AJxryDY4PMPh0LbKM9jscYaZd/ewE6LfBzcr5IU
	 xz+PwmR92jGPOlTGz/WjT+q6n2YXyIwt/poriVDVYE5f3llyPL62MkOHrl5kkBx86Mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b="Me8/1d1K";
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F38A6606A31D
	for <linux-cifs@vger.kernel.org>; Mon, 14 Dec 2026 11:56:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F38A6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Me8/1d1K
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=8E
	FriMyayVn2gBY0JJhtwmFlRNrP3+RTwzN2zHr3QiY=; b=Me8/1d1K4Bd9677QMd
	M/dAv0H2oIiZAGHRsKXxo6ead3R2W2Y+ad1kixTVzCyR2NST2TUqzFaXXjh3AmOz
	1aqgxdBwbzaPJ4aSJ7+cRJPFeDcZZfPUE0vtqI4juExGSshdlxm0v11eQ7rBDUVV
	p4d1Tb9vXDiePRS2x6sNc0nmM=
Received: from shaos.localdomain (unknown [])
	by gzga-smtp-mtada-g0-4 (Coremail) with SMTP id _____wD33+5K2R9r9FciPw--.27467S2;
	Mon, 14 Dec 2026 19:55:55 +0800 (CST)
From: Shawn Shao <shawnq1@163.com>
To: linkinjeon@kernel.org,
	pc@manguebit.org
Cc: senozhatsky@chromium.org,
	tom@talpey.com,
	chenxiaosong@chenxiaosong.com,
	metze@samba.org,
	linux-cifs@vger.kernel.org
Subject: [PATCH] smb: server: enforce max_connections for SMB Direct
Date: Mon, 14 Dec 2026 11:55:54 +0000
Message-Id: <20261214115554.1001459-1-shawnq1@163.com>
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
X-CM-TRANSID:_____wD33+5K2R9r9FciPw--.27467S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxuFW5CFyDKr4ruF1DAr1UZFb_yoWxKr1rpF
	yUurWxCrZ8Xr13GFykJFWDu3WYkF4kWF17KryxW3W2vws7tws0yF4ktwn0grn7Gr95Gry0
	vr4jv39F93W5ArJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UpwZcUUUUU=
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbCzwsrOWsf2UuDIQAA3S

ksmbd enforces the global max_connections limit in the TCP accept path, but
the SMB Direct listener creates connections without reserving a slot. Thus,
independent RDMA connections can exceed the configured server limit.

The option is documented as the maximum number of simultaneous server
connections. Maintain the active count in the common connection code and
acquire and release a slot from both transport paths, including their error
paths.

Signed-off-by: Shawn Shao <shawnq1@163.com>
---
Tested: With max_connections=1, a Soft-RoCE/QEMU baseline admitted two
simultaneous RDMA mounts. The patched server rejected the second and accepted
a new mount after the first connection disconnected.
Reproduction: https://gist.github.com/shaos26/60de23143a498595370a187a85fc5180

 fs/smb/server/connection.c     |  20 ++++++++++++++++++++
 fs/smb/server/connection.h     |   2 ++
 fs/smb/server/proc.c           |   3 ++-
 fs/smb/server/transport_ipc.c  |   2 +-
 fs/smb/server/transport_rdma.c |  10 ++++++++++
 fs/smb/server/transport_tcp.c  |  14 ++++----------
 6 files changed, 39 insertions(+), 12 deletions(-)

diff --git a/fs/smb/server/connection.c b/fs/smb/server/connection.c
index 0fcf90b877ae4..61fc7e9b399b6 100644
--- a/fs/smb/server/connection.c
+++ b/fs/smb/server/connection.c
@@ -24,6 +24,8 @@ static DEFINE_MUTEX(init_lock);
 static struct ksmbd_conn_ops default_conn_ops;
 static struct delayed_work session_expiration_work;
 static bool stopping_session_expiration_work;
+/* Shared by TCP and SMB Direct admission control. */
+static atomic_t active_num_conn = ATOMIC_INIT(0);
 
 DEFINE_HASHTABLE(conn_list, CONN_HASH_BITS);
 DECLARE_RWSEM(conn_list_lock);
@@ -277,6 +279,24 @@ void ksmbd_conn_free(struct ksmbd_conn *conn)
 	ksmbd_conn_put(conn);
 }
 
+bool ksmbd_conn_limit_acquire(void)
+{
+	int active = atomic_inc_return(&active_num_conn);
+	unsigned int limit = READ_ONCE(server_conf.max_connections);
+
+	if (limit && active > limit) {
+		atomic_dec(&active_num_conn);
+		return false;
+	}
+
+	return true;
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

