Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=143.255.12.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797178533;
	b=wBsRqpraHlgWLUbaN0BmBNN9u1O+f3VIiUa3VR25tYm63pfA8HFGOiaJGihPvUn/sc82
	 ABi/cnDlvgb1fkQDBgkCqFg4ed8z5WciyygBvS9GvFs3tUvtQymJhLhhVUtlc5kU654Ad
	 g4ko9Dp8u2Uh7svHsaLMFJ8S50JEEoN7oiQTjAyfQAlW+KEPo/NetdcDrV8KAs4Gu1ETM
	 5eFK46enad33fNvEAZZGe2aF+FhDLzWHk+Vu/ECTQDiFPhavProRgUZ/R84oXT120e/Fs
	 PxrTKmGLZft/O4y/uSWauIHjK6i6xnGY/Vq32g/sryp4GtsvGiHO3GrWI8niiSGwt0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797178533;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=JvBDNl+NfI6yV88Pw+HgVxbKolntJxciVDIXQDvSoJo=;
	b=TKwCY2yd3NLAi6hDDRa7YlntOW+OXpKAPCRHYJIC6Tre3OMPPXO/OG8ibV3CSDMChj7a
	 uxPqndp8B278jkF969gNdYchtvKVKUzzVRbaiWZ54x8Vgvx7M+X72pPEx7QlTEttIJMX/
	 mFgjr/UKhg5y+sWdFZOow2LbOXEpPNrYr+rbGe2rS7zoyj8k+FATIIdJjKQL9tpOT5d4Y
	 tk+h+ZrFDZAL6M8/q1jB1w6bhBRMez6r48JC9nK9JKuA1Wqngs8YewPff4iOV1Hr16ztn
	 hQW+r5/V+C9mTG20ddMwvwX5q88swgsTaO6kkOx0/Dv9WF2hnCmxviwVuNOlLmH1JcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=manguebit.org;
	spf=pass smtp.mailfrom=manguebit.org;
	dkim=pass header.d=manguebit.org header.i=@manguebit.org header.a=rsa-sha256 header.s=dkim header.b=D0maZY4s;
	arc=none smtp.remote-ip=143.255.12.172
Received: from mx1.manguebit.org (mx1.manguebit.org [143.255.12.172])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25E7860A2603;
	Sun, 13 Dec 2026 16:15:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25E7860A2603
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=manguebit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=manguebit.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=manguebit.org header.i=@manguebit.org header.a=rsa-sha256 header.s=dkim header.b=D0maZY4s
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=manguebit.org; s=dkim; h=Content-Transfer-Encoding:MIME-Version:References:
	In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Content-Type:Reply-To:
	Content-ID:Content-Description;
	bh=JvBDNl+NfI6yV88Pw+HgVxbKolntJxciVDIXQDvSoJo=; b=D0maZY4s5DpK2oXfTo++1/oPMu
	Dq3pLgvNmADhF7n8zgEYybVaiu39UrjH9QPZzn/39vDbQbZ4d8dzqOcWIYEmT+3kA6O4mSX7H3Uv0
	EIZNQKT/F7gh4NYo3dOYCFPTS855NRMtYXN5wF2AY81aEcw7KBKLKFIMRGnYN2GmEyz1yC0HKDZyK
	uGxBpl8hbzJ9BbKucIDa+Y93e0VrgyCoI7QU/Hf7rjBlh6j3TNWmUG2loY0fa8RGiIVWvPAYZhFjT
	GEV2ax+emll9AL3prfGNlcLqOFKrRwdQe7GHXAvUrq0+TirZi76klnUNViSPb1Gzga1z/ydq5S1Sk
	7ZItik1Q==;
Received: from pc by mx1.manguebit.org with local (Exim 4.100.1)
	id 1xcmEN-00000000PQP-01nS;
	Sun, 13 Dec 2026 13:15:23 -0300
From: Paulo Alcantara <pc@manguebit.org>
To: linux-cifs@vger.kernel.org,
	netfs@lists.linux.dev
Cc: David Howells <dhowells@redhat.com>,
	Namjae Jeon <linkinjeon@kernel.org>,
	Ronnie Sahlberg <ronniesahlberg@gmail.com>,
	Shyam Prasad N <sprasad@microsoft.com>,
	Tom Talpey <tom@talpey.com>,
	Bharath SM <bharathsm@microsoft.com>,
	Rob Swindell <rob@synchro.net>,
	stable@vger.kernel.org
Subject: [PATCH v5 06/12] smb: client: copy signed unbuffered writes before sending them
Date: Sun, 13 Dec 2026 13:15:14 -0300
Message-ID: <20261213161520.1603884-7-pc@manguebit.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213161520.1603884-1-pc@manguebit.org>
References: <20261213161520.1603884-1-pc@manguebit.org>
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

An unbuffered write sends the caller's pages as they are.  When the
request is signed, the payload is read once to compute the signature
and again to send or compress it, so if the caller changes the buffer
meanwhile, the data no longer matches the signature and the server
rejects the write.  Writes through the pagecache aren't affected, as
the folios are kept stable while they're written back.

Copy the payload of each signed unbuffered write subrequest into a
folio queue of its own, as done for encrypted requests, once credits
have sized it, and free the copy as soon as the request has been sent.
Allocate it with GFP_NOFS, as the subrequest holds credits that
writeback may be waiting for.  Encrypted requests, which are copied
anyway, RDMA transfers, which don't carry the data in the signed
request, O_DIRECT and swap writes are left as they are.

netfslib still pins the caller's pages for such a write, and allocates
the array describing them, as it can't tell that the filesystem is going
to copy them.

Fixes: 3ee1a1fc3981 ("cifs: Cut over to using netfslib")
Cc: stable@vger.kernel.org
Signed-off-by: Paulo Alcantara <pc@manguebit.org>
---
 fs/smb/client/cifsglob.h  |  4 +++-
 fs/smb/client/cifsproto.h |  2 ++
 fs/smb/client/cifssmb.c   |  6 ++++++
 fs/smb/client/file.c      | 42 +++++++++++++++++++++++++++++++++++++++
 fs/smb/client/smb2ops.c   |  4 ++--
 fs/smb/client/smb2pdu.c   |  7 +++++++
 6 files changed, 62 insertions(+), 3 deletions(-)

diff --git a/fs/smb/client/cifsglob.h b/fs/smb/client/cifsglob.h
index 3bfa9b1bacf5..700c880091ff 100644
--- a/fs/smb/client/cifsglob.h
+++ b/fs/smb/client/cifsglob.h
@@ -290,7 +290,7 @@ struct smb_rqst {
 	struct kvec	*rq_iov;	/* array of kvecs */
 	unsigned int	rq_nvec;	/* number of kvecs in array */
 	struct iov_iter	rq_iter;	/* Data iterator */
-	struct folio_queue *rq_buffer;	/* Buffer for encryption */
+	struct folio_queue *rq_buffer;	/* Buffer for encryption or signing */
 };
 
 struct mid_q_entry;
@@ -1332,6 +1332,8 @@ struct tcon_link {
 
 struct tcon_link *cifs_sb_tlink(struct cifs_sb_info *cifs_sb);
 void smb3_free_compound_rqst(int num_rqst, struct smb_rqst *rqst);
+bool cifs_copy_iter_to_folioq(struct iov_iter *iter, size_t size,
+			      struct folio_queue *buffer);
 
 static inline struct cifs_tcon *
 tlink_tcon(struct tcon_link *tlink)
diff --git a/fs/smb/client/cifsproto.h b/fs/smb/client/cifsproto.h
index 15123c7b9373..a4b2d3ab90b3 100644
--- a/fs/smb/client/cifsproto.h
+++ b/fs/smb/client/cifsproto.h
@@ -136,6 +136,8 @@ void smb2_add_credits_from_hdr(char *buffer, struct TCP_Server_Info *server);
 bool backup_cred(struct cifs_sb_info *cifs_sb);
 bool is_size_safe_to_change(struct cifsInodeInfo *cifsInode, __u64 end_of_file,
 			    bool from_readdir);
+int cifs_copy_write_data(struct cifs_io_subrequest *wdata,
+			 struct smb_rqst *rqst);
 void cifs_write_subrequest_terminated(struct cifs_io_subrequest *wdata,
 				      ssize_t result);
 bool cifs_io_stopped(struct cifs_io_subrequest *subreq);
diff --git a/fs/smb/client/cifssmb.c b/fs/smb/client/cifssmb.c
index 3905e76a2f64..c97fc1400c68 100644
--- a/fs/smb/client/cifssmb.c
+++ b/fs/smb/client/cifssmb.c
@@ -2030,6 +2030,11 @@ cifs_async_writev(struct cifs_io_subrequest *wdata)
 	rqst.rq_iov = iov;
 	rqst.rq_nvec = 1;
 	rqst.rq_iter = wdata->subreq.io_iter;
+	if (tcon->ses->server->sign) {
+		rc = cifs_copy_write_data(wdata, &rqst);
+		if (rc)
+			goto async_writev_out;
+	}
 
 	cifs_dbg(FYI, "async write at %llu %zu bytes\n",
 		 wdata->subreq.start, wdata->subreq.len);
@@ -2056,6 +2061,7 @@ cifs_async_writev(struct cifs_io_subrequest *wdata)
 		cifs_stats_inc(&tcon->stats.cifs_stats.num_writes);
 
 async_writev_out:
+	netfs_free_folioq_buffer(rqst.rq_buffer);
 	cifs_small_buf_release(req);
 out:
 	if (rc) {
diff --git a/fs/smb/client/file.c b/fs/smb/client/file.c
index 2cc54cc15556..90e700c24dbb 100644
--- a/fs/smb/client/file.c
+++ b/fs/smb/client/file.c
@@ -401,6 +401,48 @@ static void cifs_prepare_write(struct netfs_io_subrequest *subreq)
 #endif
 }
 
+/**
+ * cifs_copy_write_data - Copy the data of a signed unbuffered write
+ * @wdata: The write subrequest
+ * @rqst: The request to be sent
+ *
+ * The buffer of an unbuffered write may be changed by userspace while the
+ * request is being signed and sent, which would make the signature not match
+ * the data that went out and cause the server to reject the write.  Copy the
+ * data into a private buffer and repoint @rqst at it so that the signature
+ * and the payload are computed from the same bytes.
+ *
+ * This is done per subrequest, once its size has been fixed by the credits
+ * obtained for it, so only the amount being sent is held at any one time.
+ * The buffer is left in @rqst->rq_buffer for the caller to free once the
+ * request has been sent.  O_DIRECT and swap writes and empty subrequests are
+ * left alone.
+ *
+ * Return: 0 on success or if no copy is needed, -ENOMEM if the buffer cannot
+ * be allocated, or -EIO if the data cannot be copied.
+ */
+int cifs_copy_write_data(struct cifs_io_subrequest *wdata,
+			 struct smb_rqst *rqst)
+{
+	struct netfs_io_request *wreq = wdata->rreq;
+	size_t len = iov_iter_count(&rqst->rq_iter);
+	size_t size = 0;
+	int rc;
+
+	if (wreq->origin != NETFS_UNBUFFERED_WRITE ||
+	    IS_SWAPFILE(wreq->inode) || !len)
+		return 0;
+	rc = netfs_alloc_folioq_buffer(NULL, &rqst->rq_buffer, &size, len,
+				       GFP_NOFS);
+	if (rc < 0)
+		return rc;
+	if (!cifs_copy_iter_to_folioq(&rqst->rq_iter, len, rqst->rq_buffer))
+		return smb_EIO1(smb_eio_trace_tx_copy_iter_to_buf, len);
+	iov_iter_folio_queue(&rqst->rq_iter, ITER_SOURCE, rqst->rq_buffer, 0, 0,
+			     len);
+	return 0;
+}
+
 /*
  * Issue a subrequest to upload to the server.
  */
diff --git a/fs/smb/client/smb2ops.c b/fs/smb/client/smb2ops.c
index 4a5a2f2dd6e7..3bd247640719 100644
--- a/fs/smb/client/smb2ops.c
+++ b/fs/smb/client/smb2ops.c
@@ -4997,8 +4997,8 @@ crypt_message(struct TCP_Server_Info *server, int num_rqst,
 /*
  * Copy data from an iterator to the folios in a folio queue buffer.
  */
-static bool cifs_copy_iter_to_folioq(struct iov_iter *iter, size_t size,
-				     struct folio_queue *buffer)
+bool cifs_copy_iter_to_folioq(struct iov_iter *iter, size_t size,
+			      struct folio_queue *buffer)
 {
 	for (; buffer; buffer = buffer->next) {
 		for (int s = 0; s < folioq_count(buffer); s++) {
diff --git a/fs/smb/client/smb2pdu.c b/fs/smb/client/smb2pdu.c
index a109a03914b8..3fad7fef88ce 100644
--- a/fs/smb/client/smb2pdu.c
+++ b/fs/smb/client/smb2pdu.c
@@ -5401,6 +5401,12 @@ smb2_async_writev(struct cifs_io_subrequest *wdata)
 	}
 #endif
 
+	if (server->sign && !(flags & CIFS_TRANSFORM_REQ)) {
+		rc = cifs_copy_write_data(wdata, &rqst);
+		if (rc)
+			goto async_writev_out;
+	}
+
 	if (wdata->replay)
 		smb2_set_replay(server, &rqst);
 
@@ -5446,6 +5452,7 @@ smb2_async_writev(struct cifs_io_subrequest *wdata)
 	}
 
 async_writev_out:
+	netfs_free_folioq_buffer(rqst.rq_buffer);
 	cifs_small_buf_release(req);
 out:
 	/* if the send error is retryable, let netfs know about it */
-- 
2.56.1

