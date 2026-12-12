Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=143.255.12.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797087978;
	b=l+q8pul/fktXn0+J3gOA9pIEmwevlqtEUzB4ufLTX2oHEmaqTVJYWqComAon1RdXldL3
	 TuHFR7ZfW3WBZWpqosY1siP/S08anP3xH8fzJBZidf4F6JmtJg+7RHZ8Y/rMiSXYCPAMJ
	 VPNmGDNhvOQnWXfrTa47+ikg51ov3VtVLucLAs0bcuLqeTv4tdd8kjQFw/AAHhS1sAngY
	 bt9aB+lF2vzuhb1hdInvwOgaskI1dwZx4jX9PJ2l3wFsSc1LC8kJq1Cgnp5BlPm1FMHdl
	 3qbx52Eq4F0ytYKGkIeuWHJX6ZgVKaV7tTGaJPccJkW5kQVNLBpP7lcU+eUd/Pundjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797087978;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=PkciNWtJv9BT3OaeyFX3qKRtbr80cELZsKNYv96oJJQ=;
	b=bSmko3H77RivFiP57I+1YHPZx3XabbuwYZKz5ZwvmxSQRmwIxqO3odR/nNvfvXvaMvbR
	 H+DuLkuYPtnG9C+PC7wdWSVYGolwuwOUEz71495jECbpDkp/ubIiv3ZVeOTAz//MbPayL
	 tfBflDKXkfb70rne4CtcIfzQV81WwXkutTsjUdXOL+OPrz0sTmcAocXY5PWQbBKL7W5Ab
	 Zdld+psIibJINXc1O4CVqMyCtYfvwj7nU2pUAw4JShdotui4covgjpEOQKjjpppNngi1o
	 Nh7H3Api9Plawh0aysZ5bfQbDWURLN4oM+mZyCeSlLVGdh06/FGOyV3eehRXn4zV4Gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=manguebit.org;
	spf=pass smtp.mailfrom=manguebit.org;
	dkim=pass header.d=manguebit.org header.i=@manguebit.org header.a=rsa-sha256 header.s=dkim header.b="lOlL08Z/";
	arc=none smtp.remote-ip=143.255.12.172
Received: from mx1.manguebit.org (mx1.manguebit.org [143.255.12.172])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11ACD606A331;
	Sat, 12 Dec 2026 15:06:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11ACD606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=manguebit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=manguebit.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=manguebit.org header.i=@manguebit.org header.a=rsa-sha256 header.s=dkim header.b=lOlL08Z/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=manguebit.org; s=dkim; h=Content-Transfer-Encoding:MIME-Version:References:
	In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Content-Type:Reply-To:
	Content-ID:Content-Description;
	bh=PkciNWtJv9BT3OaeyFX3qKRtbr80cELZsKNYv96oJJQ=; b=lOlL08Z/pmX/S/6UN1pAELG2g5
	xJyP64hcvbLpsxClObDnczted3RI7MbduLr/Qrr3t9skzNwS4gDy/5yEhCk1ffTljoGa2CLhV2H1c
	8d6NyzLxe2UaBdFqmO/2+/x8p0jT7VxbgELiKQ0X6t0NdtlP+XOBygZG0IyYVw/FnrYXMB1mXwyJ8
	t+eTZTPGSS8wdgXvxpfqeRQqENyjqAP6dwFF4Yb7x86K0ZcH3yYDl0kovW/VX3hQu+lNzlpMsJnyt
	ddUJ1iLh2H2zoU7fCrywwef5Sw5BstDbzZyv19Bvy6X1KBfZWubmCUehKGsVUticXJ8CHDTVWFeCc
	QTmBXYug==;
Received: from pc by mx1.manguebit.org with local (Exim 4.100.1)
	id 1xcOfs-00000000Kwm-3WkN;
	Sat, 12 Dec 2026 12:06:12 -0300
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
Subject: [PATCH v4 06/12] smb: client: copy signed unbuffered writes before sending them
Date: Sat, 12 Dec 2026 12:06:04 -0300
Message-ID: <20261212150610.1422288-7-pc@manguebit.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261212150610.1422288-1-pc@manguebit.org>
References: <20261212150610.1422288-1-pc@manguebit.org>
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
buffer of its own, once credits have sized it, and free the copy with
the subrequest.  Encrypted requests, which are copied anyway, RDMA
transfers, which don't carry the data in the signed request, O_DIRECT
and swap writes are left as they are.

Fixes: 3ee1a1fc3981 ("cifs: Cut over to using netfslib")
Cc: stable@vger.kernel.org
Signed-off-by: Paulo Alcantara <pc@manguebit.org>
---
 fs/smb/client/cifsglob.h  |  1 +
 fs/smb/client/cifsproto.h |  2 ++
 fs/smb/client/cifssmb.c   |  7 ++++++-
 fs/smb/client/file.c      | 44 +++++++++++++++++++++++++++++++++++++++
 fs/smb/client/smb2pdu.c   |  7 +++++++
 5 files changed, 60 insertions(+), 1 deletion(-)

diff --git a/fs/smb/client/cifsglob.h b/fs/smb/client/cifsglob.h
index 3bfa9b1bacf5..3510350319f1 100644
--- a/fs/smb/client/cifsglob.h
+++ b/fs/smb/client/cifsglob.h
@@ -1534,6 +1534,7 @@ struct cifs_io_subrequest {
 	unsigned int			cur_sleep;	/* time to sleep before replay */
 	unsigned long			retry_deadline;
 	struct kvec			iov[2];
+	void				*copy;
 	struct TCP_Server_Info		*server;
 #ifdef CONFIG_CIFS_SMB_DIRECT
 	struct smbdirect_mr_io		*mr;
diff --git a/fs/smb/client/cifsproto.h b/fs/smb/client/cifsproto.h
index 15123c7b9373..54cd61ca3c9f 100644
--- a/fs/smb/client/cifsproto.h
+++ b/fs/smb/client/cifsproto.h
@@ -136,6 +136,8 @@ void smb2_add_credits_from_hdr(char *buffer, struct TCP_Server_Info *server);
 bool backup_cred(struct cifs_sb_info *cifs_sb);
 bool is_size_safe_to_change(struct cifsInodeInfo *cifsInode, __u64 end_of_file,
 			    bool from_readdir);
+int cifs_copy_write_data(struct cifs_io_subrequest *wdata, struct kvec *iov,
+			 struct iov_iter *iter);
 void cifs_write_subrequest_terminated(struct cifs_io_subrequest *wdata,
 				      ssize_t result);
 bool cifs_io_stopped(struct cifs_io_subrequest *subreq);
diff --git a/fs/smb/client/cifssmb.c b/fs/smb/client/cifssmb.c
index 3905e76a2f64..b806b6ac1a40 100644
--- a/fs/smb/client/cifssmb.c
+++ b/fs/smb/client/cifssmb.c
@@ -1989,7 +1989,7 @@ cifs_async_writev(struct cifs_io_subrequest *wdata)
 	WRITE_REQ *req = NULL;
 	int wct;
 	struct cifs_tcon *tcon = tlink_tcon(wdata->req->cfile->tlink);
-	struct kvec iov[1];
+	struct kvec iov[1], data_iov;
 	struct smb_rqst rqst = { };
 	unsigned int in_len;
 
@@ -2030,6 +2030,11 @@ cifs_async_writev(struct cifs_io_subrequest *wdata)
 	rqst.rq_iov = iov;
 	rqst.rq_nvec = 1;
 	rqst.rq_iter = wdata->subreq.io_iter;
+	if (tcon->ses->server->sign) {
+		rc = cifs_copy_write_data(wdata, &data_iov, &rqst.rq_iter);
+		if (rc)
+			goto async_writev_out;
+	}
 
 	cifs_dbg(FYI, "async write at %llu %zu bytes\n",
 		 wdata->subreq.start, wdata->subreq.len);
diff --git a/fs/smb/client/file.c b/fs/smb/client/file.c
index 2cc54cc15556..dc60328d91ce 100644
--- a/fs/smb/client/file.c
+++ b/fs/smb/client/file.c
@@ -401,6 +401,49 @@ static void cifs_prepare_write(struct netfs_io_subrequest *subreq)
 #endif
 }
 
+/**
+ * cifs_copy_write_data - Copy the data of a signed unbuffered write
+ * @wdata: The write subrequest
+ * @iov: The kvec to describe the copy with
+ * @iter: The iterator over the data to be sent
+ *
+ * The buffer of an unbuffered write may be changed by userspace while the
+ * request is being signed and sent, which would make the signature not match
+ * the data that went out and cause the server to reject the write.  Copy the
+ * data into a private buffer and repoint @iter at it so that the signature
+ * and the payload are computed from the same bytes.
+ *
+ * This is done per subrequest, once its size has been fixed by the credits
+ * obtained for it, so only the amount being sent is held at any one time.
+ * The buffer is kept in @wdata and freed with it, or replaced if the
+ * subrequest is reissued.  O_DIRECT and swap writes and empty subrequests are
+ * left alone.
+ *
+ * Return: 0 on success or if no copy is needed, -ENOMEM if the buffer cannot
+ * be allocated, or -EFAULT if the data cannot be copied.
+ */
+int cifs_copy_write_data(struct cifs_io_subrequest *wdata, struct kvec *iov,
+			 struct iov_iter *iter)
+{
+	struct netfs_io_request *wreq = wdata->rreq;
+	size_t len = iov_iter_count(iter);
+	struct iov_iter src = *iter;
+
+	if (wreq->origin != NETFS_UNBUFFERED_WRITE ||
+	    IS_SWAPFILE(wreq->inode) || !len)
+		return 0;
+	kvfree(wdata->copy);
+	wdata->copy = kvmalloc(len, GFP_KERNEL);
+	if (!wdata->copy)
+		return -ENOMEM;
+	if (copy_from_iter(wdata->copy, len, &src) != len)
+		return -EFAULT;
+	iov->iov_base = wdata->copy;
+	iov->iov_len = len;
+	iov_iter_kvec(iter, ITER_SOURCE, iov, 1, len);
+	return 0;
+}
+
 /*
  * Issue a subrequest to upload to the server.
  */
@@ -770,6 +813,7 @@ static void cifs_free_subrequest(struct netfs_io_subrequest *subreq)
 		container_of(subreq, struct cifs_io_subrequest, subreq);
 	int rc = subreq->error;
 
+	kvfree(rdata->copy);
 	if (rdata->subreq.source == NETFS_DOWNLOAD_FROM_SERVER) {
 #ifdef CONFIG_CIFS_SMB_DIRECT
 		if (rdata->mr) {
diff --git a/fs/smb/client/smb2pdu.c b/fs/smb/client/smb2pdu.c
index a109a03914b8..b8b751c6e0c7 100644
--- a/fs/smb/client/smb2pdu.c
+++ b/fs/smb/client/smb2pdu.c
@@ -5301,6 +5301,7 @@ smb2_async_writev(struct cifs_io_subrequest *wdata)
 	unsigned int total_len, xid = wdata->xid;
 	struct cifs_io_parms _io_parms;
 	struct cifs_io_parms *io_parms = NULL;
+	struct kvec data_iov;
 	int credit_request;
 
 	/*
@@ -5401,6 +5402,12 @@ smb2_async_writev(struct cifs_io_subrequest *wdata)
 	}
 #endif
 
+	if (server->sign && !(flags & CIFS_TRANSFORM_REQ)) {
+		rc = cifs_copy_write_data(wdata, &data_iov, &rqst.rq_iter);
+		if (rc)
+			goto async_writev_out;
+	}
+
 	if (wdata->replay)
 		smb2_set_replay(server, &rqst);
 
-- 
2.56.1

