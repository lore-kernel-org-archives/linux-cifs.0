Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=144.76.82.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797454616;
	b=mrcW8m0tbnAuXzq6mQyMTEenrZMXqcX1WrE/yVhHGcZRNyHL53pALWm/8mijrDbSW+Gw
	 4L32KjmQhtzs23tf8s1/BgHmhe3dWYZjxfVa1J661uwYbHfaDv58q22LKVsqAziPQRJqc
	 sldkSOxEt8IlLTn+fPJ+n/O9X2ns6FArPgOA87Bo3mbGsmtDHLL/R78aTbWP23MSd5xfz
	 CyF5mBKop1A4sASHhwQ0YlhppJjOGLIsMxACcXma9ZlV6Ajmn6nHiM/JgAxPyg51S/aRx
	 tNDZUEMTGHm8aG1OhKrlmch7Ot8QWF8kR5Yq83/YYvo6LeWxQFzauj+0Q6rF3xQEnBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797454616;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Uumn8CzA1+5+uTNq9FwvDbdcLFJ4FQeUFyA2obPve0g=;
	b=SbTEp0i88pB4BzN1hJ2Zp3Lh6xaiveFK4fk7KPbt4kgPG2fcQCftXpYcfhKilpz4R8Cg
	 uHgs+0hprh2+MKkeHGN3V9p8b003cbBv63FH2rOzqr7EAIxnK/9/rytbNH2yq83EJuz3l
	 CfQwyQHVrNmdqrYYEcAuMoghLcDj0WcMdzkuDnLlkjlwJOhahm7mUkDNGtvTpIx+gnRjL
	 VhUfmzRL7k2d6vUTwV+tiUh5ncRMWSCyOLXFUpuvKgna2spczWlcATbnSCse8XR2R1yrq
	 LpD/KpZRDeLbAVwykoIodj2RG4NH6jiXXW1gTAbk7Y4xj0hnBYs9UKhe6cJrbJ128EQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samba.org;
	spf=pass smtp.mailfrom=samba.org;
	dkim=pass header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=cq5olwb6;
	arc=none smtp.remote-ip=144.76.82.148
Received: from hr2.samba.org (hr2.samba.org [144.76.82.148])
	(using TLSv1.3 with cipher TLS_CHACHA20_POLY1305_SHA256 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E453C606BF54;
	Wed, 16 Dec 2026 20:56:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E453C606BF54
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=samba.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samba.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (3072-bit key) header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=cq5olwb6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=samba.org;
	s=42; h=Message-ID:Date:Cc:To:From;
	bh=Uumn8CzA1+5+uTNq9FwvDbdcLFJ4FQeUFyA2obPve0g=; b=cq5olwb6j3CdjNslaT71vk6Mqi
	kJycRGt7c8xwcp6qIgs34cQbke3Uyym4XgSkMw7O6g6PMQpdxdeL+4j3K8S6Re7glzAhrdeqfK5oE
	r4+23pjizdDWzV+8Zagie+TzJeN4QJ+ar2qOJsIqPqRUi0Y/6CEZP5bDVm5SAYQt62c67WJaFk0iM
	rMM0eGaS13ggWDaBNhitDOPh940ewvybtk0gZJQg99y68rJ/AeA27GrOLOISvOxH4nO90TNzMFxQY
	+J0JULXJkmz6exsiLBpL/UHxzDPQ76XffbOu7ot1MnxrN3avuDCyAc2qr0jvSXgMZIuILySVd/wI8
	phDhGyAh2C34OVG3OrxRJkBn1St0koj0PPU0C8VgoqqqcibbgN5t8RlWKgz0j2nXbgP3uNlw2kVKQ
	8Jx10IyDyXL+vnXRcXP82TLt/3dl/bcLNqGcMRQY+E5aVicsEBwa9sdbaEAtEZTdrn4ikJAi6wuAP
	30bXONztamKm+5FSdZDkDDTJ;
Received: from [127.0.0.2] (localhost [127.0.0.1])
	by hr2.samba.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__ECDSA_SECP256R1_SHA256__CHACHA20_POLY1305:256)
	(Exim)
	id 1xdw3P-00000003pMS-1u9b;
	Wed, 16 Dec 2026 20:56:51 +0000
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
Subject: [PATCH v9 19/24] smb: client: don't sleep between server close retries while reconnecting
Date: Wed, 16 Dec 2026 21:54:11 +0100
Message-ID: <ccc8d33e6a61a60b40f74605b644f5a8d67624e6.1797453368.git.metze@samba.org>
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

serverclose_work() retries a server close that failed with -EBUSY or
-EAGAIN up to 4 times with msleep(250) in between, also after the last
attempt, and the umount flushes serverclose_wq, so it waits for these
sleeps as well. A close that is already in flight fails with -EAGAIN
e.g. when the connection breaks and the session is reconnected, then a
soft mount slept about one second in total, although the close can't
succeed anymore: the handle being closed can't be used after the
reconnect, the server closes it with the old tcon or session or, for a
durable or persistent handle, after its timeout. __SMB2_close() also
replays such a close itself: on a hard mount smb2_should_replay()
doesn't count the retries, so there's no back-off at all and each
replay gets -EAGAIN from smb2_reconnect() at once, the close spins a CPU
for the whole reconnect, indefinitely while the server is down. With
retrans it sleeps in the replay back-off through the reconnect instead.
Either way it may then reconnect the session inside the close, only to
fail with the stale handle.

So don't try a close again when the tcon or the whole session needs a
reconnect, i.e. the tcon needs a reconnect or all channels of the
session do, like SMB2_tdis() and CIFSSMBTDis() check it, but ignoring
stale bits above the channel count, the new cifs_tcon_opens_dropped().
smb2_reconnect() already fails a CLOSE with -EAGAIN during the
reconnect, as it's implicitly done when the session drops, it now also
does that when the tcon or the whole session needs a reconnect, before
and after waiting for the TCP reconnect and after getting the
session_mutex, so a close that starts after the TCP reconnect, but
before the session and the tcon are set up again, doesn't set them up
for a stale handle. With retrans __SMB2_close() checks it again right
before sending a replay, after the back-off, so a replay doesn't send
the stale handle with the old session. Such a close counts as failed,
isn't replayed and isn't handed to the cancelled close worker when it
was interrupted. It isn't offloaded to serverclose_work() either, and
_cifsFileInfo_put() doesn't try the first close then. serverclose_work()
checks it before each attempt and after a failed one, in case the
session broke during the wait. A single broken channel of a multichannel
session doesn't count, the session is still valid on the other channels,
which the next attempt or the replay uses. If the session is set up
again between the check and the close, the stale handle is still sent
once and the close fails, as before.

Otherwise serverclose_work() waits on server->response_q for up to
250 ms like before, a dying tcon only ends the wait early, it doesn't
stop the attempts, as the tcon may be shared with a superblock that
stays mounted and still needs the handle closed. It doesn't wait after
the last attempt anymore and doesn't warn about giving up when the tcon
or the whole session needs a reconnect. The number of attempts stays
the same.

Fixes: 173217bd7336 ("smb3: retrying on failed server close")
Fixes: 4f1fffa23769 ("cifs: commands that are retried should have replay flag set")
Fixes: 16d480ed4990 ("cifs: on replayable errors back-off before replay, not after")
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
 fs/smb/client/cifsglob.h | 36 ++++++++++++++++++++++++
 fs/smb/client/file.c     | 60 ++++++++++++++++++++++++++++++++--------
 fs/smb/client/smb2pdu.c  | 52 ++++++++++++++++++++++++++++++++--
 3 files changed, 135 insertions(+), 13 deletions(-)

diff --git a/fs/smb/client/cifsglob.h b/fs/smb/client/cifsglob.h
index cdc531e64d47..1860267cebe6 100644
--- a/fs/smb/client/cifsglob.h
+++ b/fs/smb/client/cifsglob.h
@@ -2431,6 +2431,42 @@ static inline bool cifs_tcon_dying(struct cifs_tcon *tcon)
 	       (!tcon->ipc && !tcon->dummy && !READ_ONCE(tcon->mnt_refs));
 }
 
+/*
+ * Whether the tcon or the whole session needs a reconnect, so a handle
+ * of the tcon that is being closed can't be used anymore: the tcon
+ * needs a reconnect, e.g. the network name was deleted, or the client
+ * lost all transports of the session, i.e. all channels need a
+ * reconnect. The client doesn't reclaim a handle it's closing, the
+ * server closes it with the old tcon or session, durable or persistent
+ * ones after their timeout. Durable or persistent handles of files that
+ * stay open are reclaimed after the reconnect, this is only about
+ * closing. With multichannel a single broken channel doesn't count, the
+ * session is still valid on the others.
+ *
+ * Like SMB2_tdis() and CIFSSMBTDis() check it with
+ * CIFS_ALL_CHANS_NEED_RECONNECT(), but bits above the current channel
+ * count, e.g. while cifs_decrease_secondary_channels() clears them, are
+ * ignored, so they don't hide a whole session that needs a reconnect.
+ *
+ * The result is only advisory, it may change right after the check, so
+ * it's read without locks, data_race() as the writers update
+ * need_reconnect, the bitmap and the channel count under their locks.
+ */
+static inline bool cifs_tcon_opens_dropped(struct cifs_tcon *tcon)
+{
+	struct cifs_ses *ses = tcon->ses;
+	unsigned long all;
+
+	/* advisory, written under other locks, see above */
+	if (data_race(!!tcon->need_reconnect))
+		return true;
+
+	/* advisory, written under chan_lock, see above */
+	all = data_race(CIFS_ALL_CHANNELS_SET(ses));
+	/* advisory, written under chan_lock, see above */
+	return (data_race(ses->chans_need_reconnect) & all) == all;
+}
+
 static inline bool cifs_tcon_retry(struct cifs_tcon *tcon, int aborts)
 {
 	return tcon->retry && atomic_read(&tcon->umount_aborts) == aborts &&
diff --git a/fs/smb/client/file.c b/fs/smb/client/file.c
index 16d0e4726eb0..4004c3d80ec9 100644
--- a/fs/smb/client/file.c
+++ b/fs/smb/client/file.c
@@ -1266,6 +1266,20 @@ static void cifsFileInfo_put_work(struct work_struct *work)
 	cifsFileInfo_put_final(cifs_file);
 }
 
+/*
+ * Wait 250 ms before trying a failed server close again, a dying tcon
+ * ends the wait early, set_tcons_dying() wakes up response_q via the
+ * session waiters. It doesn't stop the attempts, the tcon may be shared
+ * with a superblock that stays mounted, which still needs the handle
+ * closed, and they're bounded anyway.
+ */
+static void cifs_serverclose_wait(struct TCP_Server_Info *server,
+				  struct cifs_tcon *tcon)
+{
+	wait_event_timeout(server->response_q, cifs_tcon_dying(tcon),
+			   msecs_to_jiffies(250));
+}
+
 void serverclose_work(struct work_struct *work)
 {
 	struct cifsFileInfo *cifs_file = container_of(work,
@@ -1278,21 +1292,36 @@ void serverclose_work(struct work_struct *work)
 	int retries = 0;
 	int MAX_RETRIES = 4;
 
-	do {
+	for (;;) {
+		/*
+		 * If the tcon or the whole session needs a reconnect, the
+		 * handle being closed can't be used anymore, the server
+		 * closes it with the old tcon or session or, for a durable
+		 * or persistent handle, after its timeout. So don't try
+		 * it again, also not after a reconnect that started during
+		 * the wait, which the next attempt would run first.
+		 */
+		if (cifs_tcon_opens_dropped(tcon))
+			break;
+
 		if (server->ops->close_getattr)
 			rc = server->ops->close_getattr(0, tcon, cifs_file);
 		else if (server->ops->close)
 			rc = server->ops->close(0, tcon, &cifs_file->fid);
 
-		if (rc == -EBUSY || rc == -EAGAIN) {
-			retries++;
-			msleep(250);
+		if (rc != -EBUSY && rc != -EAGAIN)
+			break;
+		/* no wait and no warning then */
+		if (cifs_tcon_opens_dropped(tcon))
+			break;
+		retries++;
+		if (retries >= MAX_RETRIES) {
+			pr_warn("Serverclose failed %d times, giving up\n",
+				MAX_RETRIES);
+			break;
 		}
-	} while ((rc == -EBUSY || rc == -EAGAIN) && (retries < MAX_RETRIES)
-	);
-
-	if (retries == MAX_RETRIES)
-		pr_warn("Serverclose failed %d times, giving up\n", MAX_RETRIES);
+		cifs_serverclose_wait(server, tcon);
+	}
 
 	if (cifs_file->offload)
 		queue_work(fileinfo_put_wq, &cifs_file->put);
@@ -1393,7 +1422,11 @@ void _cifsFileInfo_put(struct cifsFileInfo *cifs_file,
 	oplock_break_cancelled = wait_oplock_handler ?
 		cancel_work_sync(&cifs_file->oplock_break) : false;
 
-	if (!tcon->need_reconnect && !cifs_file->invalidHandle) {
+	/*
+	 * If the tcon or the whole session needs a reconnect, the handle
+	 * being closed can't be used anymore, see serverclose_work().
+	 */
+	if (!cifs_tcon_opens_dropped(tcon) && !cifs_file->invalidHandle) {
 		struct TCP_Server_Info *server = tcon->ses->server;
 		unsigned int xid;
 		int rc = 0;
@@ -1405,7 +1438,12 @@ void _cifsFileInfo_put(struct cifsFileInfo *cifs_file,
 			rc = server->ops->close(xid, tcon, &cifs_file->fid);
 		_free_xid(xid);
 
-		if (rc == -EBUSY || rc == -EAGAIN) {
+		/*
+		 * Also if that happened during the close, see
+		 * serverclose_work().
+		 */
+		if ((rc == -EBUSY || rc == -EAGAIN) &&
+		    !cifs_tcon_opens_dropped(tcon)) {
 			// Server close failed, hence offloading it as an async op
 			queue_work(serverclose_wq, &cifs_file->serverclose);
 			serverclose_offloaded = true;
diff --git a/fs/smb/client/smb2pdu.c b/fs/smb/client/smb2pdu.c
index 1f6b9c69c08b..16913813a3fb 100644
--- a/fs/smb/client/smb2pdu.c
+++ b/fs/smb/client/smb2pdu.c
@@ -296,6 +296,13 @@ smb2_reconnect(__le16 smb2_command, struct cifs_tcon *tcon,
 	if (!ses->server || !server)
 		return smb_EIO(smb_eio_trace_null_pointers);
 
+	/*
+	 * A CLOSE for the tcon or the whole session that needs a reconnect
+	 * fails at once, see below.
+	 */
+	if (smb2_command == SMB2_CLOSE && cifs_tcon_opens_dropped(tcon))
+		return -EAGAIN;
+
 	spin_lock(&server->srv_lock);
 	if (server->tcpStatus == CifsNeedReconnect) {
 		/*
@@ -331,6 +338,18 @@ smb2_reconnect(__le16 smb2_command, struct cifs_tcon *tcon,
 	if (rc)
 		return rc;
 
+	/*
+	 * Also return for a CLOSE when the tcon or the whole session needs
+	 * a reconnect, before and after waiting for the TCP reconnect and
+	 * after getting the session_mutex: the handle being closed can't be
+	 * used anymore, the server closes it with the old tcon or session
+	 * or, for a durable or persistent handle, after its timeout.
+	 * Reconnecting the session and the tcon for it would only fail with
+	 * the stale handle.
+	 */
+	if (smb2_command == SMB2_CLOSE && cifs_tcon_opens_dropped(tcon))
+		return -EAGAIN;
+
 	spin_lock(&ses->chan_lock);
 	if (!cifs_chan_needs_reconnect(ses, server) && !tcon->need_reconnect) {
 		spin_unlock(&ses->chan_lock);
@@ -342,6 +361,11 @@ smb2_reconnect(__le16 smb2_command, struct cifs_tcon *tcon,
 		      tcon->need_reconnect);
 
 	mutex_lock(&ses->session_mutex);
+	/* see above */
+	if (smb2_command == SMB2_CLOSE && cifs_tcon_opens_dropped(tcon)) {
+		mutex_unlock(&ses->session_mutex);
+		return -EAGAIN;
+	}
 	/*
 	 * Handle the case where a concurrent thread failed to negotiate or
 	 * killed a channel.
@@ -3891,6 +3915,21 @@ __SMB2_close(const unsigned int xid, struct cifs_tcon *tcon,
 		smb2_set_replay(server, &rqst);
 	}
 
+	/*
+	 * smb2_reconnect() fails a close when the tcon or the whole
+	 * session needs a reconnect, but for a replay with retrans that may
+	 * have happened since then, during the back-off. Then the handle
+	 * being closed can't be used anymore and the request would use the
+	 * old session or tree, don't send it.
+	 */
+	if (retries && cifs_tcon_opens_dropped(tcon)) {
+		rc = -EAGAIN;
+		cifs_stats_fail_inc(tcon, SMB2_CLOSE_HE);
+		trace_smb3_close_err(xid, persistent_fid, tcon->tid, ses->Suid,
+				     rc);
+		goto close_exit;
+	}
+
 	rc = cifs_send_recv(xid, ses, server,
 			    &rqst, &resp_buftype, flags, &rsp_iov);
 	rsp = (struct smb2_close_rsp *)rsp_iov.iov_base;
@@ -3914,8 +3953,11 @@ __SMB2_close(const unsigned int xid, struct cifs_tcon *tcon,
 	SMB2_close_free(&rqst);
 	free_rsp_buf(resp_buftype, rsp);
 
-	/* retry close in a worker thread if this one is interrupted */
-	if (is_interrupt_error(rc)) {
+	/*
+	 * Retry close in a worker thread if this one is interrupted,
+	 * unless the handle can't be used anymore, see above.
+	 */
+	if (is_interrupt_error(rc) && !cifs_tcon_opens_dropped(tcon)) {
 		int tmp_rc;
 
 		tmp_rc = smb2_handle_cancelled_close(tcon, persistent_fid,
@@ -3925,7 +3967,13 @@ __SMB2_close(const unsigned int xid, struct cifs_tcon *tcon,
 				 persistent_fid, tmp_rc);
 	}
 
+	/*
+	 * Don't replay a close when the tcon or the whole session needs a
+	 * reconnect, the handle being closed can't be used anymore, see
+	 * smb2_reconnect().
+	 */
 	if (is_replayable_error(rc) &&
+	    !cifs_tcon_opens_dropped(tcon) &&
 	    smb2_should_replay(tcon, &retries, &cur_sleep))
 		goto replay_again;
 
-- 
2.43.0

