Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=144.76.82.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796996465;
	b=LvzryOn8TSHJtmlSz+xjP4I/6ZWMowPwVAZxDhEvX/Y4Qfdu8CVzvKUv7chIzzjpVXsB
	 J24lKvBBDfKkyCoo6nKRxK97484t9WatVaEdcW/i1Bf5uKw6gTl601Pnv5AT6mQe5KQDJ
	 cRgRS7oPzF1Of6LmSN8l+/CUQPQsnVE/Vzr5pS9SGKc2NIN08r2S+gqRFzdBa+ir0shpw
	 VBKUAIV4qNyB1n8z4sCC/4PediwzapqY3Gnge9KQPhdCvLaIUtxI8Mkm2OuQIugxX1H1e
	 gybTA6qJAPxQvEcyHwbcQnITi6vyFD+7CdOqUc9LrSLT/CCoytYqVLxyiZknj7Gh4kQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796996465;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=nUiCG6qGKYpYG+QsRT2ClymfTpPqG0mQ4DbAGYFcn14=;
	b=paPMmHL73Lvi7ZUBJyNjq45ji9da0CV4ixYMKr+F+FHYlHvTeuB2PObakgbpHeu9LKFw
	 mo/he7aVo0bCmY8FO5l6x4GRR/ydnA9OX+Ym0k8zy/FSxxzGY26dk1NvIyrVw596UD3ER
	 H/a1is4Rk7bI/s7STIeuKtSZhX9M2BaLbXbQ0Bpt6VbF2C7C6IqwJhHiMN96EGBfKROuy
	 DFU2AHxFE3wd43QtROLR3M6PexVJyKAoWsIWUoAJ58gSH3ynoPunJF+T02FvyAWevOy0F
	 Vp4HxZxYDkJpWDLveGgxzyUBKAmt6er1RQcWIyA/5IyttSAbDIb35exeyX8J/a6nNBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samba.org;
	spf=pass smtp.mailfrom=samba.org;
	dkim=pass header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=zs2vAR3K;
	arc=none smtp.remote-ip=144.76.82.148
Received: from hr2.samba.org (hr2.samba.org [144.76.82.148])
	(using TLSv1.3 with cipher TLS_CHACHA20_POLY1305_SHA256 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97687606A32F;
	Fri, 11 Dec 2026 13:41:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97687606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=samba.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samba.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (3072-bit key) header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=zs2vAR3K
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=samba.org;
	s=42; h=Message-ID:Date:Cc:To:From;
	bh=nUiCG6qGKYpYG+QsRT2ClymfTpPqG0mQ4DbAGYFcn14=; b=zs2vAR3KIKfy1731Jrxg1FwDX6
	BYpQHyi9jWFtmTr8KBcIEKFWQS2ONjou+O91J0+DnlCm5TmE+K8qxOZgItLwKujEuWxqSwKPwQPh0
	MOQW9b3diydz7yuOYcpZEdA8jIuYLfFNPev/hyH/5nGY0gBgLIvuLl42XEAoJwVWEe4EsEXhqDYQ5
	P0ySuNyzOn26RpB5v3C6LJek7EexGxAScjDzsetaKT8YNUuy/n9oQiOGJwHCJin9/GPSPcNVssr/w
	K3fUwzjPHphkg+G5fnBMECmQe4uIabgyUGJLK+IdWR+paLyOdn+Ey7NMoKcfar52j3v977/ifULBG
	IRJocXP6hIdYczMzHRyGEY9TosQHlGsn9SWFxKgw8QaoFvRifX2s65HmO2oRIsMDDBvXQxczq/0jz
	3QPzMWBt+A4EEkJ5nEWDN6qrnkrEI5LIRIN+N/07sOwjH/CHbcIUE/pkN+Xe8oUhNP4+jeRBRxFhE
	7j42GqYiNGRe0vAlHxEKbyLF;
Received: from [127.0.0.2] (localhost [127.0.0.1])
	by hr2.samba.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__ECDSA_SECP256R1_SHA256__CHACHA20_POLY1305:256)
	(Exim)
	id 1xc0rr-00000002DR7-4953;
	Fri, 11 Dec 2026 13:41:00 +0000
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
Subject: [PATCH v6 08/18] smb: client: don't let cifs_call_async() clean up after a handled response
Date: Fri, 11 Dec 2026 14:39:44 +0100
Message-ID: <28c077d7c1c944b444aaeec021f44282b4cddef2.1796995435.git.metze@samba.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1796995434.git.metze@samba.org>
References: <cover.1796995434.git.metze@samba.org>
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
The send can fail after the request reached the server, e.g. a TCP
send of a large write that fails after the server already answered,
or smbd_send() while it waits for the send completions. Then the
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
callback does. A mid that was only looked up, e.g. for an interim
response, gets its callback on the reconnect, which always follows a
failed send of a request that reached the server. The locked part of
delete_mid() moves into __delete_mid_locked() and the check into
cifs_mid_handed_over_locked(), so that compound_send_recv() can use
them as well.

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
 fs/smb/client/transport.c | 84 +++++++++++++++++++++++++++++++++++----
 1 file changed, 77 insertions(+), 7 deletions(-)

diff --git a/fs/smb/client/transport.c b/fs/smb/client/transport.c
index 04e1e0f668e8..4f1f91217819 100644
--- a/fs/smb/client/transport.c
+++ b/fs/smb/client/transport.c
@@ -142,16 +142,41 @@ cifs_wake_up_mid_queue_empty_locked(struct TCP_Server_Info *server)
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
+ * already found or dequeued the mid of a request whose send failed.
+ * Everyone else only takes a reference or dequeues a mid under
+ * mid_queue_lock while it's queued, so besides the @own_refs of the
+ * sender, including the one of the request, there are no others,
+ * unless someone else has it.
+ */
+static bool
+cifs_mid_handed_over_locked(struct TCP_Server_Info *server,
+			    struct mid_q_entry *mid, unsigned int own_refs)
+{
+	lockdep_assert_held(&server->mid_queue_lock);
+
+	return mid->deleted_from_q ||
+	       refcount_read(&mid->refcount) > own_refs;
+}
+
+void
+delete_mid(struct TCP_Server_Info *server, struct mid_q_entry *mid)
+{
+	spin_lock(&server->mid_queue_lock);
+	__delete_mid_locked(server, mid);
 	spin_unlock(&server->mid_queue_lock);
 
 	release_mid(server, mid);
@@ -774,6 +799,15 @@ __cifs_call_async(struct TCP_Server_Info *server, struct smb_rqst *rqst,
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
@@ -781,19 +815,55 @@ __cifs_call_async(struct TCP_Server_Info *server, struct smb_rqst *rqst,
 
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
+		 * A mid that was only looked up, e.g. for an interim
+		 * response, gets its callback when the connection is
+		 * reconnected, which always happens after a failed send
+		 * of a request that reached the server.
+		 */
+		spin_lock(&server->mid_queue_lock);
+		/* the reference of the request and ours */
+		handed_over = cifs_mid_handed_over_locked(server, mid, 2);
+		if (!handed_over)
+			__delete_mid_locked(server, mid);
+		spin_unlock(&server->mid_queue_lock);
+
+		if (handed_over) {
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
-- 
2.43.0

