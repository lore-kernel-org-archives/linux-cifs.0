Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=143.255.12.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797087978;
	b=YLmsECscH+GVi1mb6Nv+vKlBMLba+Q27sxlgJYZY4nx5DvygzpEXkxdS3v7VBJjC4C2N
	 KjSoTomSUKNNgotBS5doT4gpzJcKMi1YSvr6kqol/Skt02dUb2HIZCLvv1xpyrTWwlGlS
	 q6zK1cW05bcWXfWwWp4hxJKuIxyzC9fCuCmwiT7mHbWG9oiTxW6QZzWiLM9A0A3+mGxVg
	 XEwKZcdms3wXUjnSxb6aGaFwp1btvAFtpIgCvsg59jfr48pr8Uu+vBT+IKUdfpw7g77eN
	 VHctiJ/GWCJ1nZKfdIMpRBNU50C0rHJJni27/tecEWyyjzi5hF9Kq48xStnX0FR3Wuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797087978;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=uV2REWlfSJmpmux1vE3CUh6MvzZepMXBlNNwfBF0XAU=;
	b=O+SS2YpBaCvJOCjikHxBqfpJXCOxMjM1rSczAbNXN2WpWBGqSeSCVvFGDUN+/2XEcI6u
	 89ptqtjr0gGqd+jiYO3qftlb/N33xMGbMrzygXJ83Y5Q23b+ouCFmU7zimxLEwtQ0g6RN
	 A/Z85yLj4Rt3AetnOlbIgdi+vxV988Kac2QBoO3WK8qOFaYdt2DWNz22vHECNvJEtTfp6
	 FJWTqPPtQSBCeKjcmfwujcuF0osHx2rWKwWVZ+rEBiuW/UmMLsZAHJ6qD98fryDfkSh2a
	 SNZOh6qfpZfW1+vh15eiybEeommHEbJHyp3S3QSHmt3xBQ8eyD8re3tcxRncQvaqixQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=manguebit.org;
	spf=pass smtp.mailfrom=manguebit.org;
	dkim=pass header.d=manguebit.org header.i=@manguebit.org header.a=rsa-sha256 header.s=dkim header.b="g6/2ATbP";
	arc=none smtp.remote-ip=143.255.12.172
Received: from mx1.manguebit.org (mx1.manguebit.org [143.255.12.172])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FFD8606A327;
	Sat, 12 Dec 2026 15:06:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0FFD8606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=manguebit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=manguebit.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=manguebit.org header.i=@manguebit.org header.a=rsa-sha256 header.s=dkim header.b=g6/2ATbP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=manguebit.org; s=dkim; h=Content-Transfer-Encoding:MIME-Version:References:
	In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Content-Type:Reply-To:
	Content-ID:Content-Description;
	bh=uV2REWlfSJmpmux1vE3CUh6MvzZepMXBlNNwfBF0XAU=; b=g6/2ATbPTV99tfv+DG7GG7vSzw
	lp1NM7tHoD5mh9dJ/RpeUlLAVu+07v3eckBCAjv46AvkRrCuicTGSuaFzkkNIS1m7M4cKIvCa/Gin
	X9WSp6bSSZAYvjJ4SzSNkg7s7GDbV7aTmsYB8QcRqvx7Lu/OO1NzlgopK3jzdw62Ist0vQryHbXbB
	kFl6l2pvkwiA7bpaAQcK12G2HodOipRQWPwHRrvSkqEXl7fsCKBleBwjK/aADJY8yVrwgK0zARB7O
	yoQJZFm5HBNri+43h3j865nevkmHiwoKSkFNP2uPbUE3dAJBF9yzXX2eBfP0PJkEGbwmHxJBbgHRA
	p+gf29cA==;
Received: from pc by mx1.manguebit.org with local (Exim 4.100.1)
	id 1xcOfs-00000000Kwc-0gxn;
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
Subject: [PATCH v4 04/12] netfs: Count unbuffered writes as direct I/O before dispatching them
Date: Sat, 12 Dec 2026 12:06:02 -0300
Message-ID: <20261212150610.1422288-5-pc@manguebit.org>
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

Only O_DIRECT writes are counted in i_dio_count, and an asynchronous one
only once its worker runs, after i_rwsem has been dropped.  A buffered
read may then start without waiting for an unbuffered write still in
flight and cache the data being overwritten, a buffered write may get
older data to the server last, and an O_APPEND write may take the file
size before an earlier write that extends the file is done.

Count every unbuffered write, before dispatching it, and have O_APPEND
writes wait for those in flight.

Fixes: 153a9961b551 ("netfs: Implement unbuffered/DIO write support")
Cc: stable@vger.kernel.org
Signed-off-by: Paulo Alcantara <pc@manguebit.org>
---
 fs/netfs/direct_write.c | 7 ++-----
 fs/netfs/locking.c      | 4 +++-
 2 files changed, 5 insertions(+), 6 deletions(-)

diff --git a/fs/netfs/direct_write.c b/fs/netfs/direct_write.c
index 7f808f76496b..61bbd0df78ec 100644
--- a/fs/netfs/direct_write.c
+++ b/fs/netfs/direct_write.c
@@ -38,8 +38,7 @@ static void netfs_unbuffered_write_done(struct netfs_io_request *wreq)
 		invalidate_inode_pages2_range(wreq->mapping, first, last);
 	}
 
-	if (wreq->origin == NETFS_DIO_WRITE)
-		inode_dio_end(wreq->inode);
+	inode_dio_end(wreq->inode);
 
 	_debug("finished");
 	netfs_wake_rreq_flag(wreq, NETFS_RREQ_IN_PROGRESS, netfs_rreq_trace_wake_ip);
@@ -99,9 +98,6 @@ static int netfs_unbuffered_write(struct netfs_io_request *wreq)
 
 	_enter("%llx", wreq->len);
 
-	if (wreq->origin == NETFS_DIO_WRITE)
-		inode_dio_begin(wreq->inode);
-
 	stream->collected_to = wreq->start;
 
 	for (;;) {
@@ -289,6 +285,7 @@ ssize_t netfs_unbuffered_write_iter_locked(struct kiocb *iocb, struct iov_iter *
 
 	/* Dispatch the write. */
 	__set_bit(NETFS_RREQ_UPLOAD_TO_SERVER, &wreq->flags);
+	inode_dio_begin(wreq->inode);
 
 	if (async) {
 		INIT_WORK(&wreq->work, netfs_unbuffered_write_async);
diff --git a/fs/netfs/locking.c b/fs/netfs/locking.c
index 8edd8c1ea23c..8dade446a00e 100644
--- a/fs/netfs/locking.c
+++ b/fs/netfs/locking.c
@@ -214,7 +214,7 @@ EXPORT_SYMBOL(netfs_end_io_direct);
  * @inode: file inode
  *
  * Declare that an unbuffered O_APPEND write is about to start, and ensure
- * that we block all buffered I/O.
+ * that we block all buffered I/O and wait for any direct I/O in flight.
  * On exit, the function ensures that the NETFS_ICTX_ODIRECT flag is set,
  * and holds an exclusive lock on inode->i_rwsem, so that no other write
  * can start until this one is done.
@@ -227,6 +227,8 @@ int netfs_start_io_direct_append(struct inode *inode)
 	if (down_write_killable(&inode->i_rwsem) < 0)
 		return -ERESTARTSYS;
 	ret = netfs_block_buffered(inode);
+	if (!ret)
+		ret = netfs_inode_dio_wait_interruptible(inode);
 	if (ret < 0)
 		up_write(&inode->i_rwsem);
 	return ret;
-- 
2.56.1

