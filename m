Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=144.76.82.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796592801;
	b=3tRiF6Mc6UUmgkfP57tzHPrHGYczIm/wCx/OTH8cNSPRrpYd14NY1BoLpOgxy4oWZY4p
	 FTgyPeSWd4PCpREsoPEGxNZut9D/+aY64gXRWW/tgejy60MPciGWYRU2oa4TP1TqaffrU
	 yVO0kEOCIWDR4AuYNFu9GYN8E1HXHNQRKSVXEx0tgHr6kB7uqkBWMLx0Qc0U9fOJTi+U4
	 I03MFlO+knWbyaBpOcDe1pIrWVXqaWxU+DvI5r7tYrr8fzVYh2zfVGAQLTXHJBJZ5yN6i
	 B+lYhqzqPh+arnM8IMSCevZ0jp5IfytmKc2odqzTMN8SBzcLxHQrtsfB51HziTt4Ykg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796592801;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=I791y8GoE2cWnomqytD5G32zYfaRiJE6ehgoKSGuTkU=;
	b=VmmhfXCkTyU284umF36C04VobXNX4IYI24D0FLPffG9b3EXL2ysq/6O46QBTnxaWii6A
	 gc+x6YpEFOh7gFOuDjJoLk+0LZByhSEl919vqWVcjbrFteh1Mq5XMNtWXzd1VTOtcq7Gn
	 1Np6xZ4i9k1PLmy4xVngnwMjYZVlV4GEIfChENz6Ollyq1LGgMeA87R3rIgMzwudSrhTJ
	 RKy46PgVXq+FIBWTk8LyZZ39x6e5U3e9UdjmNZBuSE8eQhFrddiP/1UQyOt30FjEKbJ3f
	 /Tk9AxsHKMHDBQPlCWPYHXQ4T47BADETuVL3MiovD27zOPqbvUg/kF40OEnUXKEXegg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samba.org;
	spf=pass smtp.mailfrom=samba.org;
	dkim=pass header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=Tkx1Kokq;
	arc=none smtp.remote-ip=144.76.82.148
Received: from hr2.samba.org (hr2.samba.org [144.76.82.148])
	(using TLSv1.3 with cipher TLS_CHACHA20_POLY1305_SHA256 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF77C606A324;
	Sun,  6 Dec 2026 21:33:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF77C606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=samba.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samba.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (3072-bit key) header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=Tkx1Kokq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=samba.org;
	s=42; h=Message-ID:Date:Cc:To:From;
	bh=I791y8GoE2cWnomqytD5G32zYfaRiJE6ehgoKSGuTkU=; b=Tkx1Kokq3LipI3QKzG00maX5L9
	NoYPEN+F8b1sGD7CiPUsAtEt/6AlFEzAQU2iEnQzEoXiEVJEZoOoTU66kAYSti9mSuarSPnGVgVkV
	YvzBfesqqguEY/1IDotHnvviyzhZOI6UmbTNkkmHuJMfFxRrN/h+zgk195lGWwU8IUdleWtMyacjp
	SCpphgFYEYuaethSOSwinegtdVsaeOOL/5Tam3uFCJrcs+5UOsE34nU6SYBwHILivtdjJa2Hl/mTk
	uWRniei2KTrAy4KDLXZAcMlFPt/LCx6piTQPRSjaKE2NEXpt4IUNQg23M5+0wXk3hbWvcaC0HeLoz
	C/s+1uO1YCmZQfovijpjXxyuxzT5Lni3spkF6yQM3lV0Vv7XwFrKIqvRitO/eMKtkzJZBUeIkfvTQ
	n7dnpjfeQQD7KfbUdG8U2wbCyvwPljCgciKUCk3S0JceUAHLquYrJ6uhonXG3KpZa/eWmWwv8z39L
	tiO0FIQGO9Vdb7TFBQ5mCzwg;
Received: from [127.0.0.2] (localhost [127.0.0.1])
	by hr2.samba.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__ECDSA_SECP256R1_SHA256__CHACHA20_POLY1305:256)
	(Exim)
	id 1xaJr7-00000000qHx-0jQ3;
	Sun, 06 Dec 2026 21:33:13 +0000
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
Subject: [PATCH v3 14/14] smb: client: use cifs_server_wait_for_exit_ms() for the replay back-off
Date: Sun,  6 Dec 2026 22:31:33 +0100
Message-ID: <32eb0da1ec959f446c8a22a02f8d985b09560b40.1796592506.git.metze@samba.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1796592506.git.metze@samba.org>
References: <cover.1796592506.git.metze@samba.org>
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

The replay of a request after smb2_should_replay() backs off with
msleep(cur_sleep), up to CIFS_MAX_SLEEP per retry. Use
cifs_server_wait_for_exit_ms() instead, so the back-off ends once the
server is exiting and the replay fails right away instead of
sleeping first. The server waited on is the one the request uses,
which cifs_pick_channel() returns with a reference since the previous
patch, so it can't be freed during the back-off, also if its channel
is removed meanwhile. A removed channel ends the back-off right away.

The back-off of a write retry pass is shared by its subrequests, it is
only recorded in req->slept if it wasn't ended early, so the
subrequests on other channels still back off. The reopen in
cifs_reopen_file_retry() picks a channel of the session for each
attempt, so its back-off waits on the primary server of the session,
which exits together with the session, instead of the channel of the
subrequest.

Fixes: 4f1fffa23769 ("cifs: commands that are retried should have replay flag set")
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
 fs/smb/client/cached_dir.c |  2 +-
 fs/smb/client/file.c       | 20 +++++++++++++++-----
 fs/smb/client/link.c       |  2 +-
 fs/smb/client/smb2inode.c  |  6 +++---
 fs/smb/client/smb2ops.c    |  8 ++++----
 fs/smb/client/smb2pdu.c    | 28 ++++++++++++++--------------
 6 files changed, 38 insertions(+), 28 deletions(-)

diff --git a/fs/smb/client/cached_dir.c b/fs/smb/client/cached_dir.c
index 5e0e33d28815..43353cee215a 100644
--- a/fs/smb/client/cached_dir.c
+++ b/fs/smb/client/cached_dir.c
@@ -315,7 +315,7 @@ int open_cached_dir(unsigned int xid, struct cifs_tcon *tcon,
 	if (retries) {
 		/* Back-off before retry */
 		if (cur_sleep)
-			msleep(cur_sleep);
+			cifs_server_wait_for_exit_ms(server, cur_sleep);
 
 		smb2_set_replay(server, &rqst[0]);
 		smb2_set_replay(server, &rqst[1]);
diff --git a/fs/smb/client/file.c b/fs/smb/client/file.c
index 46da7b8d5525..65c8f086e17c 100644
--- a/fs/smb/client/file.c
+++ b/fs/smb/client/file.c
@@ -188,7 +188,12 @@ static int cifs_reopen_file_retry(struct cifsFileInfo *cfile, bool can_flush,
 		}
 		if (!cifs_io_should_replay(subreq))
 			return rc;
-		msleep(subreq->cur_sleep);
+		/*
+		 * The reopen picks a channel of the session for each
+		 * attempt, so wait on the primary server, which exits
+		 * together with the session.
+		 */
+		cifs_server_wait_for_exit_ms(ses->server, subreq->cur_sleep);
 	}
 }
 
@@ -473,10 +478,15 @@ static void cifs_issue_write(struct netfs_io_subrequest *subreq)
 		container_of(subreq, struct cifs_io_subrequest, subreq);
 	struct cifs_io_request *req = wdata->req;
 
-	if (wdata->cur_sleep > req->slept) {
-		msleep(wdata->cur_sleep - req->slept);
+	/*
+	 * Only record the back-off for the other subrequests of this
+	 * pass if it really happened, not if it ended early, because
+	 * the server of this subrequest is exiting.
+	 */
+	if (wdata->cur_sleep > req->slept &&
+	    !cifs_server_wait_for_exit_ms(wdata->server,
+					  wdata->cur_sleep - req->slept))
 		req->slept = wdata->cur_sleep;
-	}
 
 	if (unlikely(wdata->deferred || cifs_writeback_dying(subreq))) {
 		subreq->work.func = cifs_issue_write_worker;
@@ -649,7 +659,7 @@ static void cifs_issue_read(struct netfs_io_subrequest *subreq)
 		goto not_sent;
 
 	if (rdata->replay && rdata->cur_sleep) {
-		msleep(rdata->cur_sleep);
+		cifs_server_wait_for_exit_ms(server, rdata->cur_sleep);
 		rc = -EIO;
 		if (cifs_io_aborted(rdata))
 			goto failed;
diff --git a/fs/smb/client/link.c b/fs/smb/client/link.c
index 133b9e1bebe8..de49cf130ef2 100644
--- a/fs/smb/client/link.c
+++ b/fs/smb/client/link.c
@@ -422,7 +422,7 @@ int smb2_query_mf_symlink(const unsigned int xid,
 
 	if (retries) {
 		if (cur_sleep)
-			msleep(cur_sleep);
+			cifs_server_wait_for_exit_ms(server, cur_sleep);
 		for (int i = 0; i < num_rqst; i++)
 			smb2_set_replay(server, &rqst[i]);
 	}
diff --git a/fs/smb/client/smb2inode.c b/fs/smb/client/smb2inode.c
index 6a4d9ace9ece..5b0ee2efc302 100644
--- a/fs/smb/client/smb2inode.c
+++ b/fs/smb/client/smb2inode.c
@@ -541,7 +541,7 @@ static int smb2_compound_op(const unsigned int xid, struct cifs_tcon *tcon,
 		if (retries) {
 			/* Back-off before retry */
 			if (cur_sleep)
-				msleep(cur_sleep);
+				cifs_server_wait_for_exit_ms(server, cur_sleep);
 			for (i = 1; i < num_rqst - 2; i++)
 				smb2_set_replay(server, &rqst[i]);
 		}
@@ -554,7 +554,7 @@ static int smb2_compound_op(const unsigned int xid, struct cifs_tcon *tcon,
 		if (retries) {
 			/* Back-off before retry */
 			if (cur_sleep)
-				msleep(cur_sleep);
+				cifs_server_wait_for_exit_ms(server, cur_sleep);
 			for (i = 0; i < num_rqst; i++)
 				smb2_set_replay(server, &rqst[i]);
 		}
@@ -1176,7 +1176,7 @@ smb2_unlink(const unsigned int xid, struct cifs_tcon *tcon, const char *name,
 	if (retries) {
 		/* Back-off before retry */
 		if (cur_sleep)
-			msleep(cur_sleep);
+			cifs_server_wait_for_exit_ms(server, cur_sleep);
 		for (int i = 0; i < ARRAY_SIZE(rqst);  i++)
 			smb2_set_replay(server, &rqst[i]);
 	}
diff --git a/fs/smb/client/smb2ops.c b/fs/smb/client/smb2ops.c
index 37cba39274f1..01066ca3ce76 100644
--- a/fs/smb/client/smb2ops.c
+++ b/fs/smb/client/smb2ops.c
@@ -1362,7 +1362,7 @@ static int smb2_set_ea(const unsigned int xid, struct cifs_tcon *tcon,
 	if (retries) {
 		/* Back-off before retry */
 		if (cur_sleep)
-			msleep(cur_sleep);
+			cifs_server_wait_for_exit_ms(server, cur_sleep);
 		smb2_set_replay(server, &rqst[0]);
 		smb2_set_replay(server, &rqst[1]);
 		smb2_set_replay(server, &rqst[2]);
@@ -1781,7 +1781,7 @@ smb2_ioctl_query_info(const unsigned int xid,
 	if (retries) {
 		/* Back-off before retry */
 		if (cur_sleep)
-			msleep(cur_sleep);
+			cifs_server_wait_for_exit_ms(server, cur_sleep);
 		smb2_set_replay(server, &rqst[0]);
 		smb2_set_replay(server, &rqst[1]);
 		smb2_set_replay(server, &rqst[2]);
@@ -2674,7 +2674,7 @@ smb2_query_dir_first(const unsigned int xid, struct cifs_tcon *tcon,
 	if (retries) {
 		/* Back-off before retry */
 		if (cur_sleep)
-			msleep(cur_sleep);
+			cifs_server_wait_for_exit_ms(server, cur_sleep);
 		smb2_set_replay(server, &rqst[0]);
 		smb2_set_replay(server, &rqst[1]);
 	}
@@ -3081,7 +3081,7 @@ smb2_query_info_compound(const unsigned int xid, struct cifs_tcon *tcon,
 	if (retries) {
 		/* Back-off before retry */
 		if (cur_sleep)
-			msleep(cur_sleep);
+			cifs_server_wait_for_exit_ms(server, cur_sleep);
 		if (!cfid) {
 			smb2_set_replay(server, &rqst[0]);
 			smb2_set_replay(server, &rqst[2]);
diff --git a/fs/smb/client/smb2pdu.c b/fs/smb/client/smb2pdu.c
index 2a7cbb7e5387..61e732f01483 100644
--- a/fs/smb/client/smb2pdu.c
+++ b/fs/smb/client/smb2pdu.c
@@ -3126,7 +3126,7 @@ int smb311_posix_mkdir(const unsigned int xid, struct inode *inode,
 	if (retries) {
 		/* Back-off before retry */
 		if (cur_sleep)
-			msleep(cur_sleep);
+			cifs_server_wait_for_exit_ms(server, cur_sleep);
 		smb2_set_replay(server, &rqst);
 	}
 
@@ -3427,7 +3427,7 @@ SMB2_open(const unsigned int xid, struct cifs_open_parms *oparms, __le16 *path,
 
 	/* Back-off before retry */
 	if (cur_sleep)
-		msleep(cur_sleep);
+		cifs_server_wait_for_exit_ms(server, cur_sleep);
 	if (oparms->replay)
 		smb2_set_replay(server, &rqst);
 
@@ -3692,7 +3692,7 @@ SMB2_ioctl(const unsigned int xid, struct cifs_tcon *tcon, u64 persistent_fid,
 	if (retries) {
 		/* Back-off before retry */
 		if (cur_sleep)
-			msleep(cur_sleep);
+			cifs_server_wait_for_exit_ms(server, cur_sleep);
 		smb2_set_replay(server, &rqst);
 	}
 
@@ -3887,7 +3887,7 @@ __SMB2_close(const unsigned int xid, struct cifs_tcon *tcon,
 	if (retries) {
 		/* Back-off before retry */
 		if (cur_sleep)
-			msleep(cur_sleep);
+			cifs_server_wait_for_exit_ms(server, cur_sleep);
 		smb2_set_replay(server, &rqst);
 	}
 
@@ -4098,7 +4098,7 @@ query_info(const unsigned int xid, struct cifs_tcon *tcon,
 	if (retries) {
 		/* Back-off before retry */
 		if (cur_sleep)
-			msleep(cur_sleep);
+			cifs_server_wait_for_exit_ms(server, cur_sleep);
 		smb2_set_replay(server, &rqst);
 	}
 
@@ -4283,7 +4283,7 @@ SMB2_change_notify(const unsigned int xid, struct cifs_tcon *tcon,
 	if (retries) {
 		/* Back-off before retry */
 		if (cur_sleep)
-			msleep(cur_sleep);
+			cifs_server_wait_for_exit_ms(server, cur_sleep);
 		smb2_set_replay(server, &rqst);
 	}
 
@@ -4625,7 +4625,7 @@ SMB2_flush(const unsigned int xid, struct cifs_tcon *tcon, u64 persistent_fid,
 	if (retries) {
 		/* Back-off before retry */
 		if (cur_sleep)
-			msleep(cur_sleep);
+			cifs_server_wait_for_exit_ms(server, cur_sleep);
 		smb2_set_replay(server, &rqst);
 	}
 
@@ -5559,7 +5559,7 @@ __SMB2_write(const unsigned int xid, struct cifs_io_parms *io_parms,
 	if (retries) {
 		/* Back-off before retry */
 		if (cur_sleep)
-			msleep(cur_sleep);
+			cifs_server_wait_for_exit_ms(server, cur_sleep);
 		smb2_set_replay(server, &rqst);
 	}
 
@@ -5968,7 +5968,7 @@ SMB2_query_directory(const unsigned int xid, struct cifs_tcon *tcon,
 	if (retries) {
 		/* Back-off before retry */
 		if (cur_sleep)
-			msleep(cur_sleep);
+			cifs_server_wait_for_exit_ms(server, cur_sleep);
 		smb2_set_replay(server, &rqst);
 	}
 
@@ -6115,7 +6115,7 @@ send_set_info(const unsigned int xid, struct cifs_tcon *tcon,
 	if (retries) {
 		/* Back-off before retry */
 		if (cur_sleep)
-			msleep(cur_sleep);
+			cifs_server_wait_for_exit_ms(server, cur_sleep);
 		smb2_set_replay(server, &rqst);
 	}
 
@@ -6248,7 +6248,7 @@ SMB2_oplock_break(const unsigned int xid, struct cifs_tcon *tcon,
 	if (retries) {
 		/* Back-off before retry */
 		if (cur_sleep)
-			msleep(cur_sleep);
+			cifs_server_wait_for_exit_ms(server, cur_sleep);
 		smb2_set_replay(server, &rqst);
 	}
 
@@ -6376,7 +6376,7 @@ SMB311_posix_qfs_info(const unsigned int xid, struct cifs_tcon *tcon,
 	if (retries) {
 		/* Back-off before retry */
 		if (cur_sleep)
-			msleep(cur_sleep);
+			cifs_server_wait_for_exit_ms(server, cur_sleep);
 		smb2_set_replay(server, &rqst);
 	}
 
@@ -6461,7 +6461,7 @@ SMB2_QFS_attr(const unsigned int xid, struct cifs_tcon *tcon,
 	if (retries) {
 		/* Back-off before retry */
 		if (cur_sleep)
-			msleep(cur_sleep);
+			cifs_server_wait_for_exit_ms(server, cur_sleep);
 		smb2_set_replay(server, &rqst);
 	}
 
@@ -6564,7 +6564,7 @@ smb2_lockv(const unsigned int xid, struct cifs_tcon *tcon,
 	if (retries) {
 		/* Back-off before retry */
 		if (cur_sleep)
-			msleep(cur_sleep);
+			cifs_server_wait_for_exit_ms(server, cur_sleep);
 		smb2_set_replay(server, &rqst);
 	}
 
-- 
2.43.0

