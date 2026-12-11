Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=144.76.82.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797017963;
	b=KfV3irLmi6+ARYIpEBSfFA4jPPN/7MsKlGS5ctQPSWGqsQ49ftSsNBSHC9YqY/NWmb22
	 xOn5yuguBZpDdRm+/E/MWzpVTSM9WEFHam29wtkkIsrAIFvWOGXCdm4+lWBhkK95TwDB7
	 VMBk7oBv+45LulX9WPSp6lxpcPzoHWyUNjwPPanzHPUFiLrdj8mwulCozgMLLk6rVcBfY
	 QJBet1L3jcWStILmGOqEJMJWBi73DxIEcPfoR3hgs+GChVIh1+0wIMo7px2B3/Zav+4s5
	 PN8wSbt3WB3AwuxmcYocGDZm5oQTYbozGxE5lbJfiVVmOutrKv2jI9I18+OzCNxuP5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797017963;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=f05L0FXyLraOndRfHhfvRpX53LWqDG2I8X/mTPzD7o0=;
	b=jA5nFqqrimr9POFMFZJ6WkCdIpP3KVtEXHU4tzswzbZdiyc6lKfBmbzsDVoKPvTA6jtH
	 mmeUtl/sloRm1YDe4XR1yY4eheB6osdzqNMNG1BxxDR1sZTyidEF1oH8jc2c9Ina2Nrw7
	 V0soiKK2D3fLJ3NP2pebtXuJClu+sT0ilfXTJwfxytlVvkzVDmc4MWTTzE89afZN2n7Vy
	 Bp9KnChH40SM8MOLpo+IkYYuMdtmfDwJhDx4/6gJL/VRkj/4tQublCUvk9Ks3MdDOEWTY
	 SWSkTH8jp/v+5h4Uo819W4wpGSri4E1tgt03N95sx1JzfFaPjoCa5tgLfm0FR4QAB0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samba.org;
	spf=pass smtp.mailfrom=samba.org;
	dkim=pass header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=jD5wb2yE;
	arc=none smtp.remote-ip=144.76.82.148
Received: from hr2.samba.org (hr2.samba.org [144.76.82.148])
	(using TLSv1.3 with cipher TLS_CHACHA20_POLY1305_SHA256 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4826606A31D;
	Fri, 11 Dec 2026 19:39:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4826606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=samba.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samba.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (3072-bit key) header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=jD5wb2yE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=samba.org;
	s=42; h=Message-ID:Date:Cc:To:From;
	bh=f05L0FXyLraOndRfHhfvRpX53LWqDG2I8X/mTPzD7o0=; b=jD5wb2yEpfXVmiTkucR+iM8lBn
	7KY8tv94ZMOEWraakYYBkt/MvxrOlGom3KG3DlzI03iURvU0b1R0zRwFqPmx6+7d08zUm0Sqh1wis
	evRXtTc2xBk9/SR6P3Wy2om9DfwdNU/cC+C9/9mpMbIAgyR5jL9AZi6Zul3Mdf36Ls0ojhoNq91aQ
	n3hxRyJ6BeFKriwpPTsvraJoxl0N9bNodXJ5mHeoKkf7ORshGaV6K7ZdrDgaL24bbs2eQFcuCyHHr
	nWltF7Egw3+dZxoYp+s6RHyCJTKQSqLQEvWdzrfBDoq0nEoNMcFPk98sZqlKfD8Oqzz9u04MsTydv
	kG5+/T8ZVzwx9o2MlVTZ9yCo/gXFphNtc00kEY+VNTmar1RWhuMOdHZA4iRwI20weXnWi5i4APO33
	/LA1cbOZvaLF77NJLlpTh3BzEq2vPXKvFw2Ou0M0So92pYuU0havc1TssYlQvYEo9rE8OrkOtwz6t
	bKzSPNBYD0I1uCn/Ym0zbEeY;
Received: from [127.0.0.2] (localhost [127.0.0.1])
	by hr2.samba.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__ECDSA_SECP256R1_SHA256__CHACHA20_POLY1305:256)
	(Exim)
	id 1xc6SY-00000002HkY-2W0H;
	Fri, 11 Dec 2026 19:39:15 +0000
From: Stefan Metzmacher <metze@samba.org>
To: linux-cifs@vger.kernel.org,
	samba-technical@lists.samba.org
Cc: metze@samba.org,
	Sashiko <sashiko-bot@kernel.org>,
	stable@vger.kernel.org,
	Paulo Alcantara <pc@manguebit.org>,
	Namjae Jeon <linkinjeon@kernel.org>,
	Ronnie Sahlberg <ronniesahlberg@gmail.com>,
	Shyam Prasad N <sprasad@microsoft.com>,
	Tom Talpey <tom@talpey.com>,
	Bharath SM <bharathsm@microsoft.com>,
	Jeff Layton <jlayton@kernel.org>,
	linux-kernel@vger.kernel.org
Subject: [PATCH v7 08/19] smb: client: don't let cifs_call_async() clean up after a handled response
Date: Fri, 11 Dec 2026 20:38:06 +0100
Message-ID: <0016632bc42cca80a11841f50f2b98e4753f1fa3.1797017646.git.metze@samba.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1797017646.git.metze@samba.org>
References: <cover.1797017646.git.metze@samba.org>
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

cifs_call_async() puts the mid on pending_mid_q and sends the request.
The send can fail after the request reached the server, e.g.
smbd_send() while it waits for the send completions, or a TCP send of
a large write, if the server answered the partly received request,
e.g. with an error, and reset the connection. Then the
demultiplex thread may already have found the mid of the response, or
clean_demultiplex_info() dequeued it, and called the callback, which
terminates the netfs subrequest, returns the credits and drops the
reference of the request on the mid:

CPU0                              cifsd
smb2_async_writev()
  cifs_call_async()
    list_add_tail(&mid->qhead, &server->pending_mid_q)
    smb_send_rqst()
                                  smb2_find_mid()
                                  mid_execute_callback()
                                    smb2_writev_callback()
                                      cifs_write_subrequest_terminated()
                                      release_mid()
                                  release_mid()
    returns an error
    revert_current_mid(server, mid->credits)  <-- use-after-free
    delete_mid(server, mid)                   <-- use-after-free
  cifs_write_subrequest_terminated()          <-- terminated twice

delete_mid() may also remove another mid that reused the memory of
the freed one from pending_mid_q.

Take a reference on the mid before it's put on pending_mid_q. After a
failed send only remove it, if nobody else has it, i.e. it's still
queued and only the reference of the request and ours exist, everyone
else takes a reference or dequeues it under mid_queue_lock. Then the
callback never runs and the caller cleans up after the error as before.
Otherwise return 0, the callback reports the result like for a request
sent without an error, so the caller must not clean up what the
callback does. The locked part of delete_mid() moves into
__delete_mid_locked() and the check into cifs_mid_handed_over_locked(),
so that compound_send_recv() can use them as well.

An interim response (STATUS_PENDING) also shows that the request reached
the server, but the demultiplex thread drops its reference again without
dequeuing the mid, so note that in the mid with the new
cifs_mid_handle_status_pending() and count it as handed over as well.
Such a mid, or one that was only looked up, gets its callback on the
reconnect, so always ask for it then, a failed send doesn't always do
it, e.g. not for -EAGAIN from smbd_send() after the request was posted.

Fixes: a6827c184ea9 ("cifs: add cifs_call_async")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/bug/linux-88069c2c-57a0-47b1-b8bf-0ee08bfb0c5a
Cc: stable@vger.kernel.org
Cc: Paulo Alcantara <pc@manguebit.org>
Cc: Namjae Jeon <linkinjeon@kernel.org>
Cc: Ronnie Sahlberg <ronniesahlberg@gmail.com>
Cc: Shyam Prasad N <sprasad@microsoft.com>
Cc: Tom Talpey <tom@talpey.com>
Cc: Bharath SM <bharathsm@microsoft.com>
Cc: Jeff Layton <jlayton@kernel.org>
Cc: linux-cifs@vger.kernel.org
Cc: samba-technical@lists.samba.org
Cc: linux-kernel@vger.kernel.org
Signed-off-by: Stefan Metzmacher <metze@samba.org>
---
 fs/smb/client/cifsglob.h  |   3 +
 fs/smb/client/cifsproto.h |   2 +
 fs/smb/client/connect.c   |   3 +-
 fs/smb/client/smb2ops.c   |   3 +-
 fs/smb/client/transport.c | 114 +++++++++++++++++++++++++++++++++++---
 5 files changed, 112 insertions(+), 13 deletions(-)

diff --git a/fs/smb/client/cifsglob.h b/fs/smb/client/cifsglob.h
index 9a6834f633cd..a07d8e9be637 100644
--- a/fs/smb/client/cifsglob.h
+++ b/fs/smb/client/cifsglob.h
@@ -1774,6 +1774,8 @@ struct mid_q_entry {
 	__le16 command;		/* smb command code */
 	unsigned int optype;	/* operation type */
 	spinlock_t mid_lock;
+	/* got an interim response, under mid_queue_lock */
+	bool interim_received;
 	bool wait_cancelled:1;  /* Cancelled while waiting for response */
 	bool deleted_from_q:1;  /* Whether Mid has been dequeued frem pending_mid_q */
 	bool large_buf:1;	/* if valid response, is pointer to large buf */
@@ -2068,6 +2070,7 @@ require use of the stronger protocol */
  * TCP_Server_Info->srv_lock	(anything in struct not protected by another lock and can change)
  * TCP_Server_Info->mid_queue_lock	TCP_Server_Info->pending_mid_q	cifs_get_tcp_session
  *				mid_q_entry->deleted_from_q
+ *				mid_q_entry->interim_received
  * TCP_Server_Info->mid_counter_lock    TCP_Server_Info->current_mid    cifs_get_tcp_session
  * TCP_Server_Info->req_lock	TCP_Server_Info->in_flight	cifs_get_tcp_session
  *				->credits
diff --git a/fs/smb/client/cifsproto.h b/fs/smb/client/cifsproto.h
index 402446435105..0981e7bb9e11 100644
--- a/fs/smb/client/cifsproto.h
+++ b/fs/smb/client/cifsproto.h
@@ -82,6 +82,8 @@ char *cifs_build_path_to_root(struct smb3_fs_context *ctx,
 			      struct cifs_tcon *tcon, int add_treename);
 char *cifs_build_devname(char *nodename, const char *prepath);
 void delete_mid(struct TCP_Server_Info *server, struct mid_q_entry *mid);
+bool cifs_mid_handle_status_pending(struct TCP_Server_Info *server,
+				    struct mid_q_entry *mid, char *buf);
 void cifs_wake_up_mid_queue_empty_locked(struct TCP_Server_Info *server);
 void __release_mid(struct TCP_Server_Info *server,
 		   struct mid_q_entry *midEntry);
diff --git a/fs/smb/client/connect.c b/fs/smb/client/connect.c
index 0f57ca74c249..31d37ec8c5d1 100644
--- a/fs/smb/client/connect.c
+++ b/fs/smb/client/connect.c
@@ -1285,8 +1285,7 @@ cifs_handle_standard(struct TCP_Server_Info *server, struct mid_q_entry *mid)
 		return -1;
 	}
 
-	if (server->ops->is_status_pending &&
-	    server->ops->is_status_pending(buf, server))
+	if (cifs_mid_handle_status_pending(server, mid, buf))
 		return -1;
 
 	if (!mid)
diff --git a/fs/smb/client/smb2ops.c b/fs/smb/client/smb2ops.c
index 7120822bf6ff..94f5d180ff69 100644
--- a/fs/smb/client/smb2ops.c
+++ b/fs/smb/client/smb2ops.c
@@ -5212,8 +5212,7 @@ handle_read_data(struct TCP_Server_Info *server, struct mid_q_entry *mid,
 		return -1;
 	}
 
-	if (server->ops->is_status_pending &&
-			server->ops->is_status_pending(buf, server))
+	if (cifs_mid_handle_status_pending(server, mid, buf))
 		return -1;
 
 	/* set up first two iov to get credits */
diff --git a/fs/smb/client/transport.c b/fs/smb/client/transport.c
index 04e1e0f668e8..02206eab9c31 100644
--- a/fs/smb/client/transport.c
+++ b/fs/smb/client/transport.c
@@ -142,16 +142,66 @@ cifs_wake_up_mid_queue_empty_locked(struct TCP_Server_Info *server)
 		wake_up_all(&server->response_q);
 }
 
-void
-delete_mid(struct TCP_Server_Info *server, struct mid_q_entry *mid)
+static void
+__delete_mid_locked(struct TCP_Server_Info *server, struct mid_q_entry *mid)
 {
-	spin_lock(&server->mid_queue_lock);
+	lockdep_assert_held(&server->mid_queue_lock);
 
 	if (!mid->deleted_from_q) {
 		list_del_init(&mid->qhead);
 		mid->deleted_from_q = true;
 		cifs_wake_up_mid_queue_empty_locked(server);
 	}
+}
+
+/*
+ * Whether someone else, e.g. the demultiplex thread for the response,
+ * already found or dequeued the mid of a request whose send failed,
+ * or got an interim response for it, which shows that the request
+ * reached the server, even if the demultiplex thread dropped its
+ * reference again. Everyone else only takes a reference or dequeues
+ * a mid under mid_queue_lock while it's queued, so besides the
+ * @own_refs of the sender, including the one of the request, there
+ * are no others, unless someone else has it.
+ */
+static bool
+cifs_mid_handed_over_locked(struct TCP_Server_Info *server,
+			    struct mid_q_entry *mid, unsigned int own_refs)
+{
+	lockdep_assert_held(&server->mid_queue_lock);
+
+	return mid->deleted_from_q || mid->interim_received ||
+	       refcount_read(&mid->refcount) > own_refs;
+}
+
+/*
+ * Whether @buf is an interim response (STATUS_PENDING), then
+ * ->is_status_pending() adds the granted credits and it's noted in
+ * @mid, if there is one, see cifs_mid_handed_over_locked(). Call it
+ * only once per response.
+ */
+bool
+cifs_mid_handle_status_pending(struct TCP_Server_Info *server,
+			       struct mid_q_entry *mid, char *buf)
+{
+	if (!server->ops->is_status_pending ||
+	    !server->ops->is_status_pending(buf, server))
+		return false;
+
+	if (mid) {
+		spin_lock(&server->mid_queue_lock);
+		mid->interim_received = true;
+		spin_unlock(&server->mid_queue_lock);
+	}
+
+	return true;
+}
+
+void
+delete_mid(struct TCP_Server_Info *server, struct mid_q_entry *mid)
+{
+	spin_lock(&server->mid_queue_lock);
+	__delete_mid_locked(server, mid);
 	spin_unlock(&server->mid_queue_lock);
 
 	release_mid(server, mid);
@@ -774,6 +824,15 @@ __cifs_call_async(struct TCP_Server_Info *server, struct smb_rqst *rqst,
 	mid->handle = handle;
 	mid->mid_state = MID_REQUEST_SUBMITTED;
 
+	/*
+	 * Keep the mid alive until we checked it below after a failed
+	 * send. Once it's on the pending_mid_q, e.g.
+	 * clean_demultiplex_info() may dequeue it and call the callback,
+	 * which drops the reference of the request, so take ours before
+	 * it's published.
+	 */
+	smb_get_mid(mid);
+
 	/* put it on the pending_mid_q */
 	spin_lock(&server->mid_queue_lock);
 	list_add_tail(&mid->qhead, &server->pending_mid_q);
@@ -781,19 +840,57 @@ __cifs_call_async(struct TCP_Server_Info *server, struct smb_rqst *rqst,
 
 	/*
 	 * Need to store the time in mid before calling I/O. For call_async,
-	 * I/O response may come back and free the mid entry on another thread.
+	 * I/O response may come back on another thread, our reference keeps
+	 * the mid alive.
 	 */
 	cifs_save_when_sent(mid);
 	rc = smb_send_rqst(server, 1, rqst, flags);
 
 	if (rc < 0) {
-		revert_current_mid(server, mid->credits);
-		server->sequence_number -= 2;
-		delete_mid(server, mid);
+		bool handed_over;
+
+		/*
+		 * The send may fail after the request reached the server,
+		 * e.g. while waiting for the send completions. Then the
+		 * demultiplex thread may already have found the mid for
+		 * the response (with a reference) or dequeued it, and it
+		 * calls the callback, which also drops the reference of
+		 * the request.
+		 *
+		 * Only if nobody else has it, we remove it, then the
+		 * callback never runs and the caller cleans up after
+		 * the error. Otherwise the callback reports the result
+		 * like for a request sent without an error, so we
+		 * return 0, the caller must not clean up what the
+		 * callback does, e.g. the netfs subrequest, its
+		 * credits or the MRs of an RDMA read/write.
+		 *
+		 * A mid that was only looked up or got an interim
+		 * response gets its callback when the connection is
+		 * reconnected, so always ask for that, a failed send
+		 * doesn't always do it, e.g. not for -EAGAIN from
+		 * smbd_send() after the request was posted.
+		 */
+		spin_lock(&server->mid_queue_lock);
+		/* the reference of the request and ours */
+		handed_over = cifs_mid_handed_over_locked(server, mid, 2);
+		if (!handed_over)
+			__delete_mid_locked(server, mid);
+		spin_unlock(&server->mid_queue_lock);
+
+		if (handed_over) {
+			cifs_signal_cifsd_for_reconnect(server, false);
+			rc = 0;
+		} else {
+			revert_current_mid(server, mid->credits);
+			server->sequence_number -= 2;
+			release_mid(server, mid);
+		}
 		cond_sock_shutdown(server);
 	}
 
 	cifs_server_unlock(server);
+	release_mid(server, mid);
 
 	if (rc == 0)
 		return 0;
@@ -1356,8 +1453,7 @@ cifs_readv_receive(struct TCP_Server_Info *server, struct mid_q_entry *mid)
 		return -1;
 	}
 
-	if (server->ops->is_status_pending &&
-	    server->ops->is_status_pending(buf, server)) {
+	if (cifs_mid_handle_status_pending(server, mid, buf)) {
 		cifs_discard_remaining_data(server);
 		return -1;
 	}
-- 
2.43.0

