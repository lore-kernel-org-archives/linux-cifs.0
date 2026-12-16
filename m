Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=144.76.82.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797453649;
	b=4xeCtq2rrEV/fTV7Lj6jHBLGVAokXrOxDhbQ2O/DU+9S2NZNtvqZHWDEQaatygCIx5ls
	 hXjgweM7ffqNorARQY1ARjLhZemo66N5qBIrJdyM+C7eVqXRciZdzu2ngpiY23KdOXvDQ
	 RocCpamlOE7T9mX7IJPr9abHRuFFuNknHu77g81SLM6ILSRdqgGIAfdxLlcAKpGCqPdBq
	 1lif/3YtCRcA3mr2bOLedvcsOH45nVnmrUxgizBHKtEG1MIKCRRU5kX+9qyVsRkJglm5e
	 T4OEMkn1ow3TQrIDmiokxhh3VJQqYHUdxsS3+rnZQVbK+qabUamQfH78mRfjUbOx42w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797453649;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=BlJinJWEVEV07f/sDrz5DYufR9LrKM83OrMTwOqvpSE=;
	b=p/P++yo9INjqq4zwkF5IaHsJ+b2oXT+Jb22wcCSWk/qBlHBbq7qsU0DhoJhqmuCQhJuc
	 zQS2hiMeaUPZ3XnDCKAoGuBHr40862fRcuO2ORvjU8oq9UpjFNjVG7ZFdo3gRorlStPJf
	 qgicLnF9tuX6XFEap+d3KaexlyqSZscjIpP7dv5w3RI7VeDe5yRnpV9bwMkIqn797EM4t
	 cG5wqsIM07hDma9mUZEH2pQZAOURyVxCdf9Mg5qLB6ssZxQXshmDc++Q8CbZPSwxicASK
	 0klLjcLRsoqciCRAPiWl945t4IEy0BCCaTi2yzwO2TfJnwykxwHGaqAuDk28PxNNhRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samba.org;
	spf=pass smtp.mailfrom=samba.org;
	dkim=pass header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=vISwxdC0;
	arc=none smtp.remote-ip=144.76.82.148
Received: from hr2.samba.org (hr2.samba.org [144.76.82.148])
	(using TLSv1.3 with cipher TLS_CHACHA20_POLY1305_SHA256 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 589FE606A695;
	Wed, 16 Dec 2026 20:40:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 589FE606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=samba.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samba.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (3072-bit key) header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=vISwxdC0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=samba.org;
	s=42; h=Message-ID:Date:Cc:To:From;
	bh=BlJinJWEVEV07f/sDrz5DYufR9LrKM83OrMTwOqvpSE=; b=vISwxdC0AsPnUayfqoeE+9IYc/
	+JWN5AYFn9798omeG+9AcPYM7Fe7BEfyteEyYHmBdbf6YqFpOzE0tjlMiKLEbyaDIp3seps/a4vdh
	CD6NRAnPRWmEGYUNiVSiUCghp+rTTNGAIDbwYapU8QNMnbjfvzHd7jfPsX3BMypDHQUQoiIzcFZyr
	OJYnt4fOfj6R7pE3RJ6haXVekDs2beg/AqX5qd9yrmfpDhUauXpGybeHqKoY9qZUelLB2Blq5ub1r
	9HqsiGG25vVIVI7o/aN9YB418r3j6iMWb1tjjlKeD/5UoPKqO27vcyx/odrLqQtvI7/GWIm2SDMIT
	FB3vpSqKm7Ra2E/4M2RCdqTkxdVOrU0JFtfE6CdRbDq16bBsZDvgA1dYJopXWt8Q5LVos+6WDMUaV
	/GnN/KeC+8QiKNLGuIDBbR9elaodHaCRWdlKq5JXU2MdpsxjMKBe4dZXM6fjpwL7bt/KDxuJiVerj
	lONYhW/Dnp0m6f+C3wqJ2aLL;
Received: from [127.0.0.2] (localhost [127.0.0.1])
	by hr2.samba.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__ECDSA_SECP256R1_SHA256__CHACHA20_POLY1305:256)
	(Exim)
	id 1xdvno-00000003ofV-2SLC;
	Wed, 16 Dec 2026 20:40:44 +0000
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
Subject: [PATCH v9 04/24] smb: client: let in-flight requests hold a TCP_Server_Info reference
Date: Wed, 16 Dec 2026 21:39:35 +0100
Message-ID: <4e7be9751045aaee23a21accb580ac37cd5ae812.1797453367.git.metze@samba.org>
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

Since commit 482c117c6dbe ("smb: client: hold server info until cifsd
exits") struct TCP_Server_Info is freed by the last of two holders:
the session side (srv_count) and the cifsd demultiplex thread at the
end of clean_demultiplex_info().

But in-flight requests don't hold a reference. clean_demultiplex_info()
completes the pending mids, sleeps 46 seconds if pending_mid_q is still
not empty and then drops its reference, normally the last one. A
request can still use the server at that point, e.g. a thread that just
removed its mid from pending_mid_q, so that the unlocked list_empty()
check skips the 46 second sleep:

  CPU0 (request)                     CPU1 (cifsd)
  compound_send_recv()
   delete_mid()
    spin_lock(&mid_queue_lock)
    list_del_init(&mid->qhead)
                                     clean_demultiplex_info()
                                      list_empty(&pending_mid_q) == true
                                      cifs_tcp_server_put(server)
                                       kfree_sensitive(server)
    spin_unlock(&mid_queue_lock)     <- use after free
    release_mid()
     __release_mid()
      server->vals, server->ops      <- use after free

The same applies to everything a request does after removing its mid:
cifs_server_unlock(), cond_sock_shutdown() and add_credits() in
compound_send_recv() and cifs_call_async(), and to requests that are
still running after the 46 seconds.

No time based wait can be correct here, it only makes the race window
smaller. struct TCP_Server_Info has to stay alive as long as anything
still uses it.

So let each mid hold a server reference: alloc_mid() and
smb2_mid_entry_alloc() take one and __release_mid() drops it as its
very last action. The mid callbacks and their callers dereference the
server after the callback released its mid reference, but all callers
of mid_execute_callback() hold their own mid reference across the
callback, so that is covered by the mid reference as well.

compound_send_recv() and cifs_call_async() use the server after
deleting their mids (on send failure) and after the response of an
async request may already have been processed, so they hold their own
reference across the whole request.

Now the struct lives until the last request using it is done, so
clean_demultiplex_info() dropping its reference is no longer a problem.
The 46 second sleep is kept for now.

Fixes: 482c117c6dbe ("smb: client: hold server info until cifsd exits")
Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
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
 fs/smb/client/smb1transport.c |  2 +
 fs/smb/client/smb2transport.c |  2 +
 fs/smb/client/transport.c     | 82 +++++++++++++++++++++++++++++------
 3 files changed, 72 insertions(+), 14 deletions(-)

diff --git a/fs/smb/client/smb1transport.c b/fs/smb/client/smb1transport.c
index 42e95cc1bd89..4ba3a3316288 100644
--- a/fs/smb/client/smb1transport.c
+++ b/fs/smb/client/smb1transport.c
@@ -47,6 +47,8 @@ alloc_mid(const struct smb_hdr *smb_buffer, struct TCP_Server_Info *server)
 	memset(temp, 0, sizeof(struct mid_q_entry));
 	refcount_set(&temp->refcount, 1);
 	spin_lock_init(&temp->mid_lock);
+	/* dropped as the very last step of __release_mid() */
+	cifs_tcp_server_get(server);
 	temp->mid = get_mid(smb_buffer);
 	temp->pid = current->pid;
 	temp->command = cpu_to_le16(smb_buffer->Command);
diff --git a/fs/smb/client/smb2transport.c b/fs/smb/client/smb2transport.c
index 7c4b5faf9de6..53ef87091f47 100644
--- a/fs/smb/client/smb2transport.c
+++ b/fs/smb/client/smb2transport.c
@@ -627,6 +627,8 @@ smb2_mid_entry_alloc(const struct smb2_hdr *shdr,
 	memset(temp, 0, sizeof(struct mid_q_entry));
 	refcount_set(&temp->refcount, 1);
 	spin_lock_init(&temp->mid_lock);
+	/* dropped as the very last step of __release_mid() */
+	cifs_tcp_server_get(server);
 	temp->mid = le64_to_cpu(shdr->MessageId);
 	temp->credits = credits > 0 ? credits : 1;
 	temp->pid = current->pid;
diff --git a/fs/smb/client/transport.c b/fs/smb/client/transport.c
index a17316d977e6..6b42d7b44085 100644
--- a/fs/smb/client/transport.c
+++ b/fs/smb/client/transport.c
@@ -111,6 +111,13 @@ void __release_mid(struct TCP_Server_Info *server, struct mid_q_entry *midEntry)
 	put_task_struct(midEntry->creator);
 
 	mempool_free(midEntry, &cifs_mid_pool);
+
+	/*
+	 * Drop the server reference taken when the mid was allocated.
+	 * This might be the last reference, so @server must not be
+	 * touched after this.
+	 */
+	cifs_tcp_server_put(server);
 }
 
 void
@@ -694,15 +701,11 @@ static void cond_sock_shutdown(struct TCP_Server_Info *server)
 		kernel_sock_shutdown(server->ssocket, SHUT_RDWR);
 }
 
-/*
- * Send a SMB request and set the callback function in the mid to handle
- * the result. Caller is responsible for dealing with timeouts.
- */
-int
-cifs_call_async(struct TCP_Server_Info *server, struct smb_rqst *rqst,
-		mid_receive_t receive, mid_callback_t callback,
-		mid_handle_t handle, void *cbdata, const int flags,
-		const struct cifs_credits *exist_credits)
+static int
+__cifs_call_async(struct TCP_Server_Info *server, struct smb_rqst *rqst,
+		  mid_receive_t receive, mid_callback_t callback,
+		  mid_handle_t handle, void *cbdata, const int flags,
+		  const struct cifs_credits *exist_credits)
 {
 	int rc;
 	struct mid_q_entry *mid;
@@ -776,6 +779,31 @@ cifs_call_async(struct TCP_Server_Info *server, struct smb_rqst *rqst,
 	return rc;
 }
 
+/*
+ * Send a SMB request and set the callback function in the mid to handle
+ * the result. Caller is responsible for dealing with timeouts.
+ */
+int
+cifs_call_async(struct TCP_Server_Info *server, struct smb_rqst *rqst,
+		mid_receive_t receive, mid_callback_t callback,
+		mid_handle_t handle, void *cbdata, const int flags,
+		const struct cifs_credits *exist_credits)
+{
+	int rc;
+
+	/*
+	 * Once the request is sent, the response can be processed and
+	 * the mid released before we return. Hold our own reference,
+	 * as we still unlock the server and return credits after that.
+	 */
+	cifs_tcp_server_get(server);
+	rc = __cifs_call_async(server, rqst, receive, callback, handle,
+			       cbdata, flags, exist_credits);
+	cifs_tcp_server_put(server);
+
+	return rc;
+}
+
 int cifs_sync_mid_result(struct mid_q_entry *mid, struct TCP_Server_Info *server)
 {
 	int rc = 0;
@@ -911,11 +939,11 @@ struct TCP_Server_Info *cifs_pick_channel(struct cifs_ses *ses)
 	return server;
 }
 
-int
-compound_send_recv(const unsigned int xid, struct cifs_ses *ses,
-		   struct TCP_Server_Info *server,
-		   const int flags, const int num_rqst, struct smb_rqst *rqst,
-		   int *resp_buf_type, struct kvec *resp_iov)
+static int
+__compound_send_recv(const unsigned int xid, struct cifs_ses *ses,
+		     struct TCP_Server_Info *server,
+		     const int flags, const int num_rqst, struct smb_rqst *rqst,
+		     int *resp_buf_type, struct kvec *resp_iov)
 {
 	int i, j, optype, rc = 0;
 	int num_processed = 0;
@@ -1195,6 +1223,32 @@ compound_send_recv(const unsigned int xid, struct cifs_ses *ses,
 }
 
 int
+compound_send_recv(const unsigned int xid, struct cifs_ses *ses,
+		   struct TCP_Server_Info *server,
+		   const int flags, const int num_rqst, struct smb_rqst *rqst,
+		   int *resp_buf_type, struct kvec *resp_iov)
+{
+	int rc;
+
+	/*
+	 * The mids hold server references, but we still use the server
+	 * after deleting them (e.g. unlock, cond_sock_shutdown() and
+	 * add_credits() on send failure) and cancelled mids are
+	 * released by the demultiplex thread. Hold our own reference.
+	 *
+	 * __compound_send_recv() reports a NULL server.
+	 */
+	if (server)
+		cifs_tcp_server_get(server);
+	rc = __compound_send_recv(xid, ses, server, flags, num_rqst, rqst,
+				  resp_buf_type, resp_iov);
+	if (server)
+		cifs_tcp_server_put(server);
+
+	return rc;
+}
+
+int
 cifs_send_recv(const unsigned int xid, struct cifs_ses *ses,
 	       struct TCP_Server_Info *server,
 	       struct smb_rqst *rqst, int *resp_buf_type, const int flags,
-- 
2.43.0

