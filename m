Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=144.76.82.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797454632;
	b=YAKwTTNTEcNvkv0a/RXnGIeaMO9Pve6I+bP963qZ7yaJ8BPjIImEGqojWwF1ugfHd73n
	 2hs5N4JTF+MFCw82ujtzqhCPfum7PQJ3kY/xxzNreuWRN9sZEl2oYoCV1TSnmxpeOvsHV
	 q87f2vEm/LYqnaFdCwzbibdsEmjFB3KHX4W7C3G7kR9niQvvfjIptLWtS+Midzo60cJ24
	 WVl7QoNzWOyG50+yEHFr2IO3bhVGc0wwhJp8+I1e3wQAskac01EAc52CvAsJKriM3UG95
	 DhfyiMm/D93wwbJxVEeGKawri0ocguaUoRLCiOPATwheDZjXPcg3mi5mylfbVdhQyuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797454632;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=RBLCeSQUMBO38Wvi3o2/PBklDe5G9FkK7HOj1+hmL3Y=;
	b=N7unTb38H38H5Y4EVsuemwf1i3/DXTrBy21fL8hQ7Ps3VAEQQbEKB/J+9ST6Jg/HRhcy
	 vSSdBo+ik7uFRV0LNmYwqsyGPtSlLT41V5KAFp95eqjl0CVgwDTr4KbfHFxPPyI3irRI1
	 XwOq/Wic3MDja5wGRRpsjUEuzVaxNZO1TLlCuiehYDyArJTpkKspoxbhZbZlCEj8JdmoY
	 4WgSmB9I0kwnTtU6SzJAnE+8IrslimpEWGNn4iDLRnYfsOFHl0RFo1TysvQlM+2I0nRLq
	 U/JxQgvAk6N3ZO7SdvtPXQqO0aXZFHD2ve6F5qTUWGJZCY7Okw9Wjy+WQLN6UJzs0iQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samba.org;
	spf=pass smtp.mailfrom=samba.org;
	dkim=pass header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=HHkF+daG;
	arc=none smtp.remote-ip=144.76.82.148
Received: from hr2.samba.org (hr2.samba.org [144.76.82.148])
	(using TLSv1.3 with cipher TLS_CHACHA20_POLY1305_SHA256 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB2FA606BF7C;
	Wed, 16 Dec 2026 20:57:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB2FA606BF7C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=samba.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samba.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (3072-bit key) header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=HHkF+daG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=samba.org;
	s=42; h=Message-ID:Date:Cc:To:From;
	bh=RBLCeSQUMBO38Wvi3o2/PBklDe5G9FkK7HOj1+hmL3Y=; b=HHkF+daGOxkyMGazSIHEG0/Y+n
	wrdYtpig0Hj3PxZijy3QlZkIbW9wEEzh8hhL1F35n/F8EOBn4riu4BN36hKuM+E9mqfA1L9b8ttdt
	hHXfb/fALo5jwwMwmdmcya5jWIOOowiLvH67WjD8Nic5EcyXzE1s2NYtmZTrLqatwFx1RVN4LOTjz
	jAVb9GWLotwvjAz9QIevu1JnJ+8i/VIRx2W2YVsGh4H51xw/VXAzIlX1MAwb6HjwI26c/Di/nOUE2
	cP8FMe7N0NeCRF65O6AeS0tGDi9yjrKVWV/gM/4KJ5ou3OaoYGgGQBYmL6Z2xnMs0tY+HXdpUIep7
	nmwwnaiF9ofnB39wNStlNo0t7vyC8uXlg2Pqjwp+bB++T92TyB4fCZKB3PC6Yt+qnyTtL1CzuU44J
	zErbfLugDFPv47XUPfOnQ7rjbuCkGQAmCOrKu12nCacWzAylZJrPOrhfrmTPAOhjhZo6vHE/+zdKE
	bQajZjO3WHtFd1Ik7RH3MjeQ;
Received: from [127.0.0.2] (localhost [127.0.0.1])
	by hr2.samba.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__ECDSA_SECP256R1_SHA256__CHACHA20_POLY1305:256)
	(Exim)
	id 1xdw3d-00000003pPK-3fE4;
	Wed, 16 Dec 2026 20:57:06 +0000
From: Stefan Metzmacher <metze@samba.org>
To: linux-cifs@vger.kernel.org,
	samba-technical@lists.samba.org
Cc: metze@samba.org,
	stable@vger.kernel.org,
	Paulo Alcantara <pc@manguebit.org>,
	Namjae Jeon <linkinjeon@kernel.org>,
	Ronnie Sahlberg <ronniesahlberg@gmail.com>,
	Shyam Prasad N <sprasad@microsoft.com>,
	Tom Talpey <tom@talpey.com>,
	Bharath SM <bharathsm@microsoft.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH v9 21/24] smb: client: don't let compound_send_recv() clean up after a response
Date: Wed, 16 Dec 2026 21:54:13 +0100
Message-ID: <ef21cc3b8e8dae20fb161e280bcd955b65ea4a6c.1797453368.git.metze@samba.org>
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

Like cifs_call_async(), compound_send_recv() puts the mids on
pending_mid_q before it sends the requests, and the send can fail after
the requests reached the server, e.g. smbd_send() while it waits for
the send completions. Then the demultiplex thread may already have
found a mid of a response and called its callback, which adds the
credits granted by the server and decrements in_flight. The error path
then removes the mids and returns the credits of the requests again:

CPU0                              cifsd
compound_send_recv()
  smb_send_rqst()
                                  smb2_find_mid()
                                  cifs_compound_last_callback()
                                    add_credits()
  returns an error
  revert_current_mid()
  delete_mid()
  add_credits()                   <-- in_flight decremented twice

That decrements in_flight twice, which leaves it too low and warns about
a zero in_flight in smb2_add_credits() and underflows if nothing else
is in flight.

After a failed send only remove the mids, if none of them was found or
dequeued by someone else or got an interim response, everyone else
takes a reference or dequeues them under mid_queue_lock. Otherwise wait
for the responses like after a successful send and always ask for a
reconnect, which completes the remaining mids, like it does for a
connection that breaks after a successful send, as a failed send
doesn't always ask for it itself, e.g. not for -EAGAIN from smbd_send()
after the requests were posted. Responses that are lost to that
reconnect complete their mids with MID_RETRY_NEEDED, then the caller
replays the requests, as after a successful send.

A request without a response (CIFS_NO_SRV_RSP), the SMB1 oplock
release, has the same problem also after a successful send: it returned
the credits right away and only removed the mid at the end, without
cifs_server_lock(), so a reconnect or the exit that dequeued the mid in
between called the callback, which returned the credits a second time
and let in_flight underflow. Check it in the same way under
cifs_server_lock() right after the send, so that a reconnect can't
dequeue it in between anymore, and wait for the callback of a mid that
was handed over nevertheless, e.g. found by the demultiplex thread for
a stray matching response, which returns the credits, instead of
removing the mid under the demultiplex thread. The
oplock release then returns the result of the callback, e.g. -EAGAIN or
-EHOSTDOWN instead of 0, which cifs_oplock_break() only logs.

As a handed over mid is now waited for, it must not stay in
MID_REQUEST_SUBMITTED after its callback ran: clean_demultiplex_info()
dequeues the pending mids without cifs_server_lock(), after it released
the transport under it, so a request that takes the lock afterwards
could queue a mid, have it dequeued and completed by the exit, and then
overwrite its state with MID_REQUEST_SUBMITTED before the send fails,
and wait for it forever. SMB2 doesn't queue a mid once the server is
exiting, SMB1's allocate_mid() checks that now as well.
is_smb_response() still dequeues the pending mids without
cifs_server_lock() for an RFC1002 negative session response and
completes them with MID_RC, normally only after its reconnect, which
waits for the lock, but right away if the server is exiting. So it sets
MID_RC under mid_lock now, and compound_send_recv() only moves a mid
from MID_REQUEST_ALLOCATED to MID_REQUEST_SUBMITTED and installs its
callback as long as the callback didn't run yet, both under mid_lock,
so such a mid keeps MID_RC and returns its credits through our callback,
or, if it was completed before, is not waited for in vain.
is_smb_response() also keeps the order of the mids and sets MID_RC for
all of them before calling the callbacks, like cifs_abort_connection(),
so the callback of the last mid of a compound doesn't wake up the
request while an earlier one isn't completed yet. MID_RC is stored
with smp_store_release() after mid_rc, paired with smp_load_acquire()
in cifs_sync_mid_result(), so a request woken by an unrelated wakeup
sees the matching mid_rc. The lock table documents what mid_lock
protects.

This uses the helpers from "smb: client: don't let cifs_call_async()
clean up after a handled response" and logs the case at FYI level.

Fixes: ee258d79159a ("CIFS: Move credit processing to mid callbacks for SMB3")
Cc: stable@vger.kernel.org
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
 fs/smb/client/cifsglob.h      |  12 +++-
 fs/smb/client/connect.c       |  24 ++++++-
 fs/smb/client/smb1transport.c |   9 +++
 fs/smb/client/transport.c     | 115 ++++++++++++++++++++++++++++------
 4 files changed, 136 insertions(+), 24 deletions(-)

diff --git a/fs/smb/client/cifsglob.h b/fs/smb/client/cifsglob.h
index 1860267cebe6..7a51e1277cea 100644
--- a/fs/smb/client/cifsglob.h
+++ b/fs/smb/client/cifsglob.h
@@ -2106,7 +2106,17 @@ require use of the stronger protocol */
  *				->oplock_break_cancelled
  * smbdirect_mr->mutex		RDMA memory region management	(SMBDirect only)
  * mid_q_entry->mid_lock	mid_q_entry->callback           alloc_mid
- *								smb2_mid_entry_alloc
+ *				(taken and cleared by		smb2_mid_entry_alloc
+ *				mid_execute_callback())
+ *				->mid_state MID_REQUEST_ALLOCATED to
+ *				MID_REQUEST_SUBMITTED in __compound_send_recv(),
+ *				->mid_rc and MID_RC in is_smb_response()
+ *				->wait_cancelled (read without a lock by
+ *				__release_mid())
+ *				(the other ->mid_state changes are done by
+ *				the current owner of the mid, the dequeuer
+ *				under mid_queue_lock or the callback, the
+ *				waiters read it without a lock)
  *				(Any fields of mid_q_entry that will need protection)
  ****************************************************************************/
 
diff --git a/fs/smb/client/connect.c b/fs/smb/client/connect.c
index f20407f1305b..bd281adf2ae9 100644
--- a/fs/smb/client/connect.c
+++ b/fs/smb/client/connect.c
@@ -1194,7 +1194,7 @@ is_smb_response(struct TCP_Server_Info *server, unsigned char type)
 			spin_lock(&server->mid_queue_lock);
 			list_for_each_entry_safe(mid, nmid, &server->pending_mid_q, qhead) {
 				smb_get_mid(mid);
-				list_move(&mid->qhead, &dispose_list);
+				list_move_tail(&mid->qhead, &dispose_list);
 				mid->deleted_from_q = true;
 			}
 			spin_unlock(&server->mid_queue_lock);
@@ -1222,10 +1222,28 @@ is_smb_response(struct TCP_Server_Info *server, unsigned char type)
 			 * callback. Use MID_RC state which indicates that the
 			 * return code should be read from mid_rc member.
 			 */
+			/*
+			 * Set the state of all mids before the callbacks,
+			 * like cifs_abort_connection(), so the callback of
+			 * the last mid of a compound doesn't wake up the
+			 * request while an earlier one isn't completed yet.
+			 * Under mid_lock, compound_send_recv() may still be
+			 * setting up the mids, if the server is exiting, see
+			 * __compound_send_recv().
+			 */
+			list_for_each_entry(mid, &dispose_list, qhead) {
+				spin_lock(&mid->mid_lock);
+				mid->mid_rc = mid_rc;
+				/*
+				 * A waiter woken by an unrelated wakeup must
+				 * see mid_rc with MID_RC, pairs with the
+				 * smp_load_acquire() in cifs_sync_mid_result().
+				 */
+				smp_store_release(&mid->mid_state, MID_RC);
+				spin_unlock(&mid->mid_lock);
+			}
 			list_for_each_entry_safe(mid, nmid, &dispose_list, qhead) {
 				list_del_init(&mid->qhead);
-				mid->mid_rc = mid_rc;
-				mid->mid_state = MID_RC;
 				mid_execute_callback(server, mid);
 				release_mid(server, mid);
 			}
diff --git a/fs/smb/client/smb1transport.c b/fs/smb/client/smb1transport.c
index ded475ab8fd7..cd2caa8a71b9 100644
--- a/fs/smb/client/smb1transport.c
+++ b/fs/smb/client/smb1transport.c
@@ -94,6 +94,15 @@ static int allocate_mid(struct cifs_ses *ses, struct smb_hdr *in_buf,
 	}
 	spin_unlock(&ses->ses_lock);
 
+	/*
+	 * Like smb2_get_mid_entry(), clean_demultiplex_info() sets
+	 * CifsExiting before it takes cifs_server_lock(), which we hold,
+	 * and then dequeues the pending mids without it, a mid queued
+	 * afterwards would never be completed.
+	 */
+	if (READ_ONCE(ses->server->tcpStatus) == CifsExiting)
+		return -ENOENT;
+
 	*ppmidQ = alloc_mid(in_buf, ses->server);
 	if (*ppmidQ == NULL)
 		return -ENOMEM;
diff --git a/fs/smb/client/transport.c b/fs/smb/client/transport.c
index 744e26d55286..50dfaa915a3a 100644
--- a/fs/smb/client/transport.c
+++ b/fs/smb/client/transport.c
@@ -960,7 +960,11 @@ int cifs_sync_mid_result(struct mid_q_entry *mid, struct TCP_Server_Info *server
 		 __func__, le16_to_cpu(mid->command), mid->mid, mid->mid_state);
 
 	spin_lock(&server->mid_queue_lock);
-	switch (mid->mid_state) {
+	/*
+	 * Pairs with the smp_store_release() of MID_RC in
+	 * is_smb_response(), which sets mid_rc before.
+	 */
+	switch (smp_load_acquire(&mid->mid_state)) {
 	case MID_RESPONSE_READY:
 		spin_unlock(&server->mid_queue_lock);
 		return rc;
@@ -1104,6 +1108,7 @@ __compound_send_recv(const unsigned int xid, struct cifs_ses *ses,
 		{ .value = 0, .instance = 0 }
 	};
 	unsigned int instance;
+	bool handed_over = false;
 	char *buf;
 
 	optype = flags & CIFS_OP_MASK;
@@ -1178,40 +1183,110 @@ __compound_send_recv(const unsigned int xid, struct cifs_ses *ses,
 		}
 
 		mid[i]->sr_flags = flags;
-		mid[i]->mid_state = MID_REQUEST_SUBMITTED;
 		mid[i]->optype = optype;
-		/*
-		 * Invoke callback for every part of the compound chain
-		 * to calculate credits properly. Wake up this thread only when
-		 * the last element is received.
-		 */
-		if (i < num_rqst - 1)
-			mid[i]->callback = cifs_compound_callback;
-		else
-			mid[i]->callback = cifs_compound_last_callback;
+	}
+
+	/*
+	 * The mids are already on pending_mid_q. An exiting
+	 * clean_demultiplex_info() and cifs_abort_connection() only
+	 * dequeue them after they took cifs_server_lock(), which we hold
+	 * since the setup, and the setup doesn't queue them once the
+	 * server is exiting. But is_smb_response() dequeues the pending
+	 * mids without that lock for an RFC1002 negative session
+	 * response and completes them with MID_RC, normally only after
+	 * its reconnect took the lock, but right away if the server is
+	 * exiting. It sets MID_RC under mid_lock, and the callback is
+	 * cleared under mid_lock before it's called, see
+	 * mid_execute_callback(). So only move a mid that is still
+	 * MID_REQUEST_ALLOCATED to MID_REQUEST_SUBMITTED, and install
+	 * our callback as long as the callback didn't run yet, so that
+	 * it returns the credits. If an exiting is_smb_response()
+	 * already ran the default callback, the credit of that mid is
+	 * lost, which doesn't matter on a server that goes away.
+	 */
+	for (i = 0; i < num_rqst; i++) {
+		spin_lock(&mid[i]->mid_lock);
+		if (mid[i]->mid_state == MID_REQUEST_ALLOCATED)
+			mid[i]->mid_state = MID_REQUEST_SUBMITTED;
+		if (mid[i]->callback) {
+			/*
+			 * Invoke callback for every part of the compound
+			 * chain to calculate credits properly. Wake up
+			 * this thread only when the last element is
+			 * received.
+			 */
+			if (i < num_rqst - 1)
+				mid[i]->callback = cifs_compound_callback;
+			else
+				mid[i]->callback = cifs_compound_last_callback;
+		}
+		spin_unlock(&mid[i]->mid_lock);
 	}
 	rc = smb_send_rqst(server, num_rqst, rqst, flags);
 
 	for (i = 0; i < num_rqst; i++)
 		cifs_save_when_sent(mid[i]);
 
-	if (rc < 0) {
-		revert_current_mid(server, num_rqst);
-		server->sequence_number -= 2;
+	if (rc < 0 || (flags & CIFS_NO_SRV_RSP)) {
+		bool send_failed = rc < 0;
+
+		/*
+		 * Like in __cifs_call_async(), the send may fail after
+		 * the requests reached the server, e.g. -EAGAIN from
+		 * smbd_send() after they were posted, then the
+		 * demultiplex thread may already have found or dequeued
+		 * a mid and called its callback, which returns the
+		 * credits of the response, or got an interim response.
+		 * The same can happen to an oplock release without a
+		 * response (CIFS_NO_SRV_RSP, only used by SMB1, where
+		 * the demultiplex thread always dequeues a mid it found
+		 * or reconnects) after a successful send. Only if that
+		 * didn't happen for any of them, we remove them and
+		 * return the credits below. Otherwise we wait for the
+		 * callbacks, which return them, like after a successful
+		 * send, after a failed send the reconnect we ask for
+		 * completes the remaining mids.
+		 */
+		spin_lock(&server->mid_queue_lock);
 		for (i = 0; i < num_rqst; i++) {
-			delete_mid(server, mid[i]);
-			cancelled_mid[i] = true;
+			/* only the reference of the request */
+			if (cifs_mid_handed_over_locked(server, mid[i], 1))
+				handed_over = true;
 		}
-		cond_sock_shutdown(server);
+		if (!handed_over) {
+			for (i = 0; i < num_rqst; i++)
+				__delete_mid_locked(server, mid[i]);
+		}
+		spin_unlock(&server->mid_queue_lock);
+
+		if (handed_over) {
+			cifs_server_dbg(FYI, "send returned %d, but a mid was already handed over\n",
+					rc);
+			if (send_failed)
+				cifs_signal_cifsd_for_reconnect(server, false);
+			rc = 0;
+		} else {
+			if (send_failed) {
+				revert_current_mid(server, num_rqst);
+				server->sequence_number -= 2;
+			}
+			for (i = 0; i < num_rqst; i++) {
+				release_mid(server, mid[i]);
+				cancelled_mid[i] = true;
+			}
+		}
+		if (send_failed)
+			cond_sock_shutdown(server);
 	}
 
 	cifs_server_unlock(server);
 
 	/*
-	 * If sending failed for some reason or it is an oplock break that we
-	 * will not receive a response to - return credits back
+	 * Return the credits of the removed mids, after a failed send or
+	 * for an oplock release that we will not receive a response to,
+	 * the callbacks of handed over mids return them.
 	 */
-	if (rc < 0 || (flags & CIFS_NO_SRV_RSP)) {
+	if (rc < 0 || (!handed_over && (flags & CIFS_NO_SRV_RSP))) {
 		for (i = 0; i < num_rqst; i++)
 			add_credits(server, &credits[i], optype);
 		goto out;
-- 
2.43.0

