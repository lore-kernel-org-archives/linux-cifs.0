Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=144.76.82.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797454610;
	b=ogk34/QgyateBzUkLyg3Cw3xctD+i4VDJmeiHCdbs+HiL3ClDOq8dQ0TxQh8BBi/X34Y
	 EX45HEAIZRio+0yajykZm49Bt1msJZplIo5cVZVaL6t1SQPnRhM5c41JTixZIRUiwaXot
	 SUVFRbSaHFQKfdx3DHbbqyjJSN2uo8K3Lxa8b007vfRelm34PaVOKy2Rj5UnLKB4fq83b
	 cCkb30d0LZmgsxH0zVeVM05zwtVn3WI66jPblw5FCF43Eh/VXdTiebDjFDivD2iazskpe
	 NHtV07u03jTQMIGoqIw9PDOAkZWASRNQO76auZcn90F3EZQVeFhtwRwTYHrXnsqwb8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797454610;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=iQsWtz3LyiJidRH8oOA+W7wHFnC2zsz2DoZZl0UmBtQ=;
	b=hW7XSXP/whW6PWPYf3Uf+Uxuq9mxB7QtxoMfD5WU+LBAdbkfP28nFT7Qjasm0Gc46kXI
	 h27L7sTrkGH4u+77WY/JWt+8CuL4Ac+0AjCC6e5Htde4UY4l3t2AKiCll+8uPaAr8+NxB
	 SURr9Ourp5NtTVbGeJCqBOpp56kC+iDpK5jfTfmcmLVvSlFeMVYIcjNvhi0O7FNTrqeEc
	 wLJs3t1Tmx5NFaroN52zKwHiunQ9WVba8cG2WQcW2245dL0rR8zc8UYj/CQjKqxpYYLns
	 tLxH2jziW8sr+qGMIklGdWrMPXgKBs2NkEweDTIrL+gxruyvUolljgnBCtqOpS8uqWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samba.org;
	spf=pass smtp.mailfrom=samba.org;
	dkim=pass header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=FmDnBcrH;
	arc=none smtp.remote-ip=144.76.82.148
Received: from hr2.samba.org (hr2.samba.org [144.76.82.148])
	(using TLSv1.3 with cipher TLS_CHACHA20_POLY1305_SHA256 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E675260A6F7B;
	Wed, 16 Dec 2026 20:56:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E675260A6F7B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=samba.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samba.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (3072-bit key) header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=FmDnBcrH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=samba.org;
	s=42; h=Message-ID:Date:Cc:To:From;
	bh=iQsWtz3LyiJidRH8oOA+W7wHFnC2zsz2DoZZl0UmBtQ=; b=FmDnBcrHFlHbV9Zu2anPZcpABK
	LbMv3c3exdf0JKy72rnx1ZWYN9r+ZauGUdudo/wjbFGgbg8qoiUjBMSKwcyT1PjvDOIMQrkNUARwb
	7cfK2mjQRpAS03x1nuetDH67b4eIT++W+yzNgHq8oX7escGRZXcLlXupf6UoH/pAvrnQ9iiTPmM16
	Z5PHvStmmSNa0PVV26TxhdZ5EzH9i93yPtrRNzGiRBeD3RYjexhTYtHlhFmIRqLYteuXCWd9LjSvU
	OQW6NSGbjO/D4FL/zSlNxg8WERnhhqhKedbTdOaPxTyoolg1VVh9HxB1aOIkKVTInyxPiaTUJZEor
	5RBRr3kN/0gv/k+KsbW7LV9AV18YKxKhYFi/WHqeqpcyjdHtuw6J8fJml3X+HO2QcUz1p532dU7sh
	JmSqUz3+g3Abv1/yrgMReUobjWC8Cb8pgGYTAoLStAtCyY8nzDWk+eq/qAzR0un+Y0eTmxVzU1+S1
	utY2t8nBOEehaVqT8u0fLWw+;
Received: from [127.0.0.2] (localhost [127.0.0.1])
	by hr2.samba.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__ECDSA_SECP256R1_SHA256__CHACHA20_POLY1305:256)
	(Exim)
	id 1xdw3J-00000003pKz-1MbD;
	Wed, 16 Dec 2026 20:56:45 +0000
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
Subject: [PATCH v9 18/24] smb: client: use cifs_server_wait_for_exit_ms() for the replay back-off
Date: Wed, 16 Dec 2026 21:54:10 +0100
Message-ID: <3b4461626dda88ae7962c9a2631f7e81b8215526.1797453368.git.metze@samba.org>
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
index 24b8071e4fa9..97f79263af0c 100644
--- a/fs/smb/client/cached_dir.c
+++ b/fs/smb/client/cached_dir.c
@@ -321,7 +321,7 @@ int open_cached_dir(unsigned int xid, struct cifs_tcon *tcon,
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
index a0e72aee38c8..610100e8de58 100644
--- a/fs/smb/client/smb2ops.c
+++ b/fs/smb/client/smb2ops.c
@@ -1363,7 +1363,7 @@ static int smb2_set_ea(const unsigned int xid, struct cifs_tcon *tcon,
 	if (retries) {
 		/* Back-off before retry */
 		if (cur_sleep)
-			msleep(cur_sleep);
+			cifs_server_wait_for_exit_ms(server, cur_sleep);
 		smb2_set_replay(server, &rqst[0]);
 		smb2_set_replay(server, &rqst[1]);
 		smb2_set_replay(server, &rqst[2]);
@@ -1782,7 +1782,7 @@ smb2_ioctl_query_info(const unsigned int xid,
 	if (retries) {
 		/* Back-off before retry */
 		if (cur_sleep)
-			msleep(cur_sleep);
+			cifs_server_wait_for_exit_ms(server, cur_sleep);
 		smb2_set_replay(server, &rqst[0]);
 		smb2_set_replay(server, &rqst[1]);
 		smb2_set_replay(server, &rqst[2]);
@@ -2675,7 +2675,7 @@ smb2_query_dir_first(const unsigned int xid, struct cifs_tcon *tcon,
 	if (retries) {
 		/* Back-off before retry */
 		if (cur_sleep)
-			msleep(cur_sleep);
+			cifs_server_wait_for_exit_ms(server, cur_sleep);
 		smb2_set_replay(server, &rqst[0]);
 		smb2_set_replay(server, &rqst[1]);
 	}
@@ -3082,7 +3082,7 @@ smb2_query_info_compound(const unsigned int xid, struct cifs_tcon *tcon,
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

