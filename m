Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=144.76.82.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796899733;
	b=E3cCNxMsF8s8dLDFP+mr78I3j4w/HIXBAC2qm1i3pXa9Wdk6DuwSr2ub/ACBDOKKgEgo
	 xiEeawciJzSk40K0latHXpsWeDSuqCiq9x8LpYuMNRBfYLZo3j+EOx8cj2zFivsh6BVsR
	 x3b/Lw8qwqmuK/EfjEv71/5r36j/VIpvy6AyH2Z02BcAyvItJohYVkzScmgPcIoDzoqG2
	 xrqCm74vWdnFJjYd+cwqDg4Ypc7ymJVTVDUww5GXzZ3ywEvFQyTcPdx/PLkVivolhLAlx
	 AXBtDQRszzyVO3BbRHgVWD7UCuDICw0SHuSR7sWE3aQOP94JxlA1CxFR7PHzsB6ddIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796899733;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=UZZYjsd30hLUUFWkRsuFs6GkEVqsWst0nVP5avu+WVc=;
	b=s3OY1ARpswXQ8Qgocy29psv8U1i3JC204dq0MNZwAHiuZJFfdB2EbB3bsBA28Jc05zvX
	 RgxW4b0lMEB0srGH/Tm7rx91Cmh+1+Tu7Z5Rfm2qryFDMXF/3VdLOLW5Osqg0cTzAQTF6
	 8PGhyHf6S2Kr8y2tKXKXDyfZ89ljt34RZd+O9zYQQciBOCkUL3DkZXOqMtmcs3NQ/xz1U
	 +YDeZRDqIhLESpYRH65WHmCPyCRICzoryL2kLyz1rQGtop3WECa/CmMBQbSzQgTtBwy15
	 qyD+YIgQLYlKNpuTXFuQQ2UkNK74cR6WfDzB0uez7JNlxvxPUQrpMrTMNd7LSQ1PR8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samba.org;
	spf=pass smtp.mailfrom=samba.org;
	dkim=pass header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=2RED4Uw4;
	arc=none smtp.remote-ip=144.76.82.148
Received: from hr2.samba.org (hr2.samba.org [144.76.82.148])
	(using TLSv1.3 with cipher TLS_CHACHA20_POLY1305_SHA256 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 772AE606A329;
	Thu, 10 Dec 2026 10:48:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 772AE606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=samba.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samba.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (3072-bit key) header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=2RED4Uw4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=samba.org;
	s=42; h=Message-ID:Date:Cc:To:From;
	bh=UZZYjsd30hLUUFWkRsuFs6GkEVqsWst0nVP5avu+WVc=; b=2RED4Uw4S1Xzf92kYAUuqUBcLa
	7yT+vNBLnrEjeq3vGOsPnhId3dSzxZ6IwWy2peFzTbJqkPAtln1TSgVqVocTmv95KnSxppc+AmztR
	2q5TluJEvTdKgGXOTj8xsvu26/P+J3tjFRvTx2Ux/ynT61DObK/ltq6+mXu3Appb27NXvYg0phnix
	bXAv33LK8BNoisW3ZIjmHSZ2KGpWDQVwGg+BRVUdWl4DsO2uwITwNtXCG6rjjrMffy66obL7V7yVF
	t3kukDWqzp1hbz2A3FhujguY6BZckTAohTKzPmhO1mlbLqjxqXMNvkLbl9pmnNxHCiTYFLdVNQn3g
	Va0SRartXh/CUMcDH+OSgh1WsK+Wp6EBK2DJ96oLCHCjFfD+7EG89j4UV6GPvHBwvFlWPG9WwIArr
	DGZJIYxPszTV7OiUXKWnvHkHtXyqpAGJFDJgP9h/vUGgL5i44/aUV3wWh0gGmgD9obj3ie9jSp8xy
	9xTgh3TBdw9Ri/atsUV0RWwb;
Received: from [127.0.0.2] (localhost [127.0.0.1])
	by hr2.samba.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__ECDSA_SECP256R1_SHA256__CHACHA20_POLY1305:256)
	(Exim)
	id 1xbbhe-00000001qUq-2qBG;
	Thu, 10 Dec 2026 10:48:47 +0000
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
Subject: [PATCH v5 14/14] smb: client: use cifs_server_wait_for_exit_ms() for the replay back-off
Date: Thu, 10 Dec 2026 11:47:12 +0100
Message-ID: <fd8705e7b8ee58ff48518a2b2227d5ae163a2abe.1796897634.git.metze@samba.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1796897634.git.metze@samba.org>
References: <cover.1796897634.git.metze@samba.org>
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
index 91ed012b4972..16d0e4726eb0 100644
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
index f7a52b0d7996..671103ec38e1 100644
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
index eaafcc53ab68..1f6b9c69c08b 100644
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
 
@@ -5560,7 +5560,7 @@ __SMB2_write(const unsigned int xid, struct cifs_io_parms *io_parms,
 	if (retries) {
 		/* Back-off before retry */
 		if (cur_sleep)
-			msleep(cur_sleep);
+			cifs_server_wait_for_exit_ms(server, cur_sleep);
 		smb2_set_replay(server, &rqst);
 	}
 
@@ -5970,7 +5970,7 @@ SMB2_query_directory(const unsigned int xid, struct cifs_tcon *tcon,
 	if (retries) {
 		/* Back-off before retry */
 		if (cur_sleep)
-			msleep(cur_sleep);
+			cifs_server_wait_for_exit_ms(server, cur_sleep);
 		smb2_set_replay(server, &rqst);
 	}
 
@@ -6117,7 +6117,7 @@ send_set_info(const unsigned int xid, struct cifs_tcon *tcon,
 	if (retries) {
 		/* Back-off before retry */
 		if (cur_sleep)
-			msleep(cur_sleep);
+			cifs_server_wait_for_exit_ms(server, cur_sleep);
 		smb2_set_replay(server, &rqst);
 	}
 
@@ -6250,7 +6250,7 @@ SMB2_oplock_break(const unsigned int xid, struct cifs_tcon *tcon,
 	if (retries) {
 		/* Back-off before retry */
 		if (cur_sleep)
-			msleep(cur_sleep);
+			cifs_server_wait_for_exit_ms(server, cur_sleep);
 		smb2_set_replay(server, &rqst);
 	}
 
@@ -6378,7 +6378,7 @@ SMB311_posix_qfs_info(const unsigned int xid, struct cifs_tcon *tcon,
 	if (retries) {
 		/* Back-off before retry */
 		if (cur_sleep)
-			msleep(cur_sleep);
+			cifs_server_wait_for_exit_ms(server, cur_sleep);
 		smb2_set_replay(server, &rqst);
 	}
 
@@ -6463,7 +6463,7 @@ SMB2_QFS_attr(const unsigned int xid, struct cifs_tcon *tcon,
 	if (retries) {
 		/* Back-off before retry */
 		if (cur_sleep)
-			msleep(cur_sleep);
+			cifs_server_wait_for_exit_ms(server, cur_sleep);
 		smb2_set_replay(server, &rqst);
 	}
 
@@ -6566,7 +6566,7 @@ smb2_lockv(const unsigned int xid, struct cifs_tcon *tcon,
 	if (retries) {
 		/* Back-off before retry */
 		if (cur_sleep)
-			msleep(cur_sleep);
+			cifs_server_wait_for_exit_ms(server, cur_sleep);
 		smb2_set_replay(server, &rqst);
 	}
 
-- 
2.43.0

