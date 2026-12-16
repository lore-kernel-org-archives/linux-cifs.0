Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=144.76.82.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797453640;
	b=MDy/HS0xLq0aGMo9agpILOoYtKa4ZDYu9utdeZVy3zSaFkw+MT9I6EvyjHX8Vh9kFbt8
	 iRV2x9T4i6Vt2hckMld+k6NeVCW9OUww8+pNfBpQ6OPjlDnNPpu3B3tviM2e9UOvIXMwj
	 GVwZllePabK8Fw20lEJiy3kc9+kAQWQKONW4s3/L0JwoybL0UgRPZ6e/eK/HiN8w5qbBw
	 MQlrrChGdkL4y4d8oSzcNxyCpgucUWdEBfg7mzmYWpnj5TCH8E5CP36yOGyyzVlySm9qY
	 D5UkirqCS1A4FfuWEPxbKz1s21yTHz8O99hrKK8JUg8SOhsKFZAyGYnuFbtTNN9Ip2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797453640;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=r8OZXG0+NlccGZNR329YCtx2NjZnxXUOkIYkrgFsxw0=;
	b=mBGtQhsFh7fvm6CX+SyAO/n0qJQx/tIfduQFiA8sz4bmnABSYWbgEZZfeY5UIwBn23ms
	 HzXpCYYP1644ggNLFjHE6L/GbUanPOZKoTuhvZPxUl1fCLVhcrG1iYrcuYZLsHBZBGYBO
	 x/LX7RD8aorV4cooPhiikFuH5Y/X5CzTk7RiRsOPJkm8lTtCidNKnDjGvplfFd4Mx4KSm
	 C7EKiI08seaI3kXotOSP5ss4bAh4acLPgHiFZZNlx5O4uP9a5+gcg6UgxTWOF/JIp//u4
	 XYhT9QqcIO9f3kI45kShbZoXKKQtJtfXir+M3mxkKF84KZ7DAWpLU/+C7D55rUTA01Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samba.org;
	spf=pass smtp.mailfrom=samba.org;
	dkim=pass header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=HiauS2KR;
	arc=none smtp.remote-ip=144.76.82.148
Received: from hr2.samba.org (hr2.samba.org [144.76.82.148])
	(using TLSv1.3 with cipher TLS_CHACHA20_POLY1305_SHA256 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BE4D606A690;
	Wed, 16 Dec 2026 20:40:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4BE4D606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=samba.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samba.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (3072-bit key) header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=HiauS2KR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=samba.org;
	s=42; h=Message-ID:Date:Cc:To:From;
	bh=r8OZXG0+NlccGZNR329YCtx2NjZnxXUOkIYkrgFsxw0=; b=HiauS2KRx5UyOU2xffZB+bC6jM
	Tg1GN3EsYfVIkaLY1sXddHMSoe1xJ2HgTFLtW1NjSdLgdq1pQuFiECpZVKmIpq+eYDIUvDo0QBC8f
	F0sc8IubsNTeVhTunxwRkBKIbVSUok5kWsUaCq6kaxlKruK44q5RRmwR5qrSbuZRn8LYUCo/nmKm6
	w3EzRqsHSZOt6YEqYQuER2PRbs4XTkMlZhpkJNwL/RKG5LMwcBIO4kKUhKdztOdbCzkJXr67fIeFq
	8F4TJkX88iiyLe8aRq3y/Z+Ejf6jMbbi0RBQRBFWUQ2XHeBMlXRz6PDaCWoGH7EEDco67S+BTuceY
	8kJv39lpElv763fHy6Xc1Z1SttqFS/uJtVvlkHkeXqOuLSM/HfwR0C5JN32CBXxPnT7/Z9SqMmB3i
	YT+p9RhSl1pIfbSR5IELPiicPrYwh9n4046mI8cBLB8x58x/H7SZyDqTy2RtlV8HoZ4HaeYnWMas3
	FIsghIQeEMqyK2uygtTJ3TKD;
Received: from [127.0.0.2] (localhost [127.0.0.1])
	by hr2.samba.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__ECDSA_SECP256R1_SHA256__CHACHA20_POLY1305:256)
	(Exim)
	id 1xdvnd-00000003oed-0TMW;
	Wed, 16 Dec 2026 20:40:33 +0000
From: Stefan Metzmacher <metze@samba.org>
To: linux-cifs@vger.kernel.org,
	samba-technical@lists.samba.org
Cc: metze@samba.org,
	stable@vger.kernel.org,
	Eduard Zateev <hackerowskiy@gmail.com>,
	Paulo Alcantara <pc@manguebit.org>,
	Namjae Jeon <linkinjeon@kernel.org>,
	Ronnie Sahlberg <ronniesahlberg@gmail.com>,
	Shyam Prasad N <sprasad@microsoft.com>,
	Tom Talpey <tom@talpey.com>,
	Bharath SM <bharathsm@microsoft.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH v9 02/24] smb: client: use kref for the TCP_Server_Info object references
Date: Wed, 16 Dec 2026 21:39:33 +0100
Message-ID: <6d2fe5867173ae6c7b59657eb248275d4f933ef4.1797453367.git.metze@samba.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1797453367.git.metze@samba.org>
References: <cover.1797453367.git.metze@samba.org>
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

The struct TCP_Server_Info lifetime references (obj_refs) currently
have exactly two holders, the session side and the cifsd thread, both
in connect.c.

Convert obj_refs to struct kref, move the free code into a release
function and add cifs_tcp_server_get() and cifs_tcp_server_put(), so
that the next commit can let in-flight requests hold a reference from
other files.

As the next commit lets every request and mid take a reference, move
obj_refs next to credits, in_flight and req_lock, which are written for
each request anyway, so the per-request get and put don't bounce the
cacheline with tcpStatus, ops and vals, which cifsd reads for every
received PDU. It fits into the hole after req_lock, so the size of the
struct doesn't change.

No functional change. This is a prerequisite for "smb: client: let
in-flight requests hold a TCP_Server_Info reference", so it carries its
Fixes tag.

Fixes: 482c117c6dbe ("smb: client: hold server info until cifsd exits")
Cc: stable@vger.kernel.org
Cc: Eduard Zateev <hackerowskiy@gmail.com>
Cc: Paulo Alcantara <pc@manguebit.org>
Cc: Namjae Jeon <linkinjeon@kernel.org>
Cc: Ronnie Sahlberg <ronniesahlberg@gmail.com>
Cc: Shyam Prasad N <sprasad@microsoft.com>
Cc: Tom Talpey <tom@talpey.com>
Cc: Bharath SM <bharathsm@microsoft.com>
Cc: linux-cifs@vger.kernel.org
Cc: samba-technical@lists.samba.org
Cc: linux-kernel@vger.kernel.org
Signed-off-by: Stefan Metzmacher <metze@samba.org>
---
 fs/smb/client/cifsglob.h  |  9 ++++++++-
 fs/smb/client/cifsproto.h |  2 ++
 fs/smb/client/connect.c   | 27 ++++++++++++++++++++++-----
 3 files changed, 32 insertions(+), 6 deletions(-)

diff --git a/fs/smb/client/cifsglob.h b/fs/smb/client/cifsglob.h
index 3bfa9b1bacf5..9a6834f633cd 100644
--- a/fs/smb/client/cifsglob.h
+++ b/fs/smb/client/cifsglob.h
@@ -16,6 +16,7 @@
 #include <linux/scatterlist.h>
 #include <linux/mm.h>
 #include <linux/mempool.h>
+#include <linux/kref.h>
 #include <linux/refcount.h>
 #include <linux/workqueue.h>
 #include <linux/utsname.h>
@@ -682,7 +683,6 @@ struct TCP_Server_Info {
 	spinlock_t srv_lock;  /* protect anything here that is not protected */
 	__u64 conn_id; /* connection identifier (useful for debugging) */
 	int srv_count; /* reference counter */
-	refcount_t obj_refs; /* struct lifetime: srv_count users + cifsd */
 	int rfc1001_sessinit; /* whether to estasblish netbios session */
 	bool with_rfc1001; /* if netbios session is used */
 	/* 15 character server name + 0x20 16th byte indicating type = srv */
@@ -713,6 +713,13 @@ struct TCP_Server_Info {
 	unsigned int in_flight;  /* number of requests on the wire to server */
 	unsigned int max_in_flight; /* max number of requests that were on wire */
 	spinlock_t req_lock;  /* protect the two values above */
+	/*
+	 * struct lifetime, see cifs_tcp_server_get(), every request and
+	 * mid takes a reference, so it's next to the other fields written
+	 * for each request, not in the read-mostly cacheline with
+	 * tcpStatus, ops and vals
+	 */
+	struct kref obj_refs;
 	struct mutex _srv_mutex;
 	unsigned int nofs_flag;
 	struct task_struct *tsk;
diff --git a/fs/smb/client/cifsproto.h b/fs/smb/client/cifsproto.h
index 15123c7b9373..f6c95a47525b 100644
--- a/fs/smb/client/cifsproto.h
+++ b/fs/smb/client/cifsproto.h
@@ -278,6 +278,8 @@ void cifs_mark_open_handles_for_deleted_file(struct inode *inode,
 struct TCP_Server_Info *cifs_get_tcp_session(struct smb3_fs_context *ctx,
 					     struct TCP_Server_Info *primary_server);
 void cifs_put_tcp_session(struct TCP_Server_Info *server, int from_reconnect);
+void cifs_tcp_server_get(struct TCP_Server_Info *server);
+void cifs_tcp_server_put(struct TCP_Server_Info *server);
 void cifs_put_tcon(struct cifs_tcon *tcon, enum smb3_tcon_ref_trace trace);
 
 void cifs_release_automount_timer(void);
diff --git a/fs/smb/client/connect.c b/fs/smb/client/connect.c
index 064b70bf1fdf..3766f486727a 100644
--- a/fs/smb/client/connect.c
+++ b/fs/smb/client/connect.c
@@ -1084,10 +1084,10 @@ cifs_enable_signing(struct TCP_Server_Info *server, bool mnt_sign_required)
 	return 0;
 }
 
-static void cifs_tcp_server_put(struct TCP_Server_Info *server)
+static void cifs_tcp_server_release(struct kref *kref)
 {
-	if (!refcount_dec_and_test(&server->obj_refs))
-		return;
+	struct TCP_Server_Info *server =
+		container_of(kref, struct TCP_Server_Info, obj_refs);
 
 	cifs_crypto_secmech_release(server);
 	kfree_sensitive(server->session_key.response);
@@ -1097,6 +1097,23 @@ static void cifs_tcp_server_put(struct TCP_Server_Info *server)
 	kfree_sensitive(server);
 }
 
+/*
+ * References of the struct TCP_Server_Info memory, unlike srv_count,
+ * which controls the connection and the cifsd thread. Holders are the
+ * session side (dropped by cifs_put_tcp_session()), the cifsd thread
+ * (dropped at the end of clean_demultiplex_info()) and anything else
+ * that may still use the struct without holding srv_count.
+ */
+void cifs_tcp_server_get(struct TCP_Server_Info *server)
+{
+	kref_get(&server->obj_refs);
+}
+
+void cifs_tcp_server_put(struct TCP_Server_Info *server)
+{
+	kref_put(&server->obj_refs, cifs_tcp_server_release);
+}
+
 static noinline_for_stack void
 clean_demultiplex_info(struct TCP_Server_Info *server)
 {
@@ -1796,7 +1813,7 @@ cifs_get_tcp_session(struct smb3_fs_context *ctx,
 		rc = -ENOMEM;
 		goto out_err;
 	}
-	refcount_set(&tcp_ses->obj_refs, 1);
+	kref_init(&tcp_ses->obj_refs);
 
 	tcp_ses->hostname = kstrdup(ctx->server_hostname, GFP_KERNEL);
 	if (!tcp_ses->hostname) {
@@ -1939,7 +1956,7 @@ cifs_get_tcp_session(struct smb3_fs_context *ctx,
 		goto out_err_crypto_release;
 	}
 	/* Keep the server alive until the demultiplex thread has exited */
-	refcount_inc(&tcp_ses->obj_refs);
+	cifs_tcp_server_get(tcp_ses);
 	/* thread created, put it on the list */
 	spin_lock(&cifs_tcp_ses_lock);
 	list_add(&tcp_ses->tcp_ses_list, &cifs_tcp_ses_list);
-- 
2.43.0

