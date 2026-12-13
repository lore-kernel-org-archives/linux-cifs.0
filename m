Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=143.255.12.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797178534;
	b=2zIx4Bf16L/rSruCVyf21W+1ICkJDdHO9xi1Vg2ScjKlMjT5TNy6iwqDGo6uW9oDy0tE
	 qWhPY5gJbnY5hPl6vxB5JUsQT6oWIN8VbqisaZrPhv0iqDDa8hoCZOnXcmV06mX2cLf6s
	 /+zcAw02PltI0OpsWo4AltYYhvfmIBvxsVVJcUsKBRPiTMi5vJD3c+wyB/qQc5wgLaOLa
	 6ItHDvE8EP+ygkEYsKShfiUBp08bzb4MbffOc9aAgE2IygR4xM41dnFSXGbpuIv9pkW4J
	 QURMkzDON2hI3lnTq5BokUWY3Do0ymcSq2dCE1GZB+LBs9gyBky0b41nlylW231vaVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797178534;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=uV2REWlfSJmpmux1vE3CUh6MvzZepMXBlNNwfBF0XAU=;
	b=fBaDHpq3Dun5XDSv+tQk2CEfhuUHiUL7qIfYeQXQBZ0SuM+87jguA0RWoSQLMfYhvQhB
	 Fpawu/5hykLFyxss8KMPf8BSvBONfzNJGoWG0l1rPR7a6EM73G+toOp9idqd/AEqLDb5c
	 WkAD3ACBAvhKAv0swo0GoUNhamt2nWbaGKmOwX+PqX9FW7Advr0mC4nDXYrxI49JJJ2rR
	 cqGFW3u7H9lX+5JdKFhRq4EMBGstsqDMAliPu7Ry/GcVwZ0GW6b55JVgOZqc7ycv5lefv
	 tZkCDrAHAvESERiEwQxwsXGaRkmarN6NQe+Thl9fmuvJcce01R2a/p6xV4vygtTDAhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=manguebit.org;
	spf=pass smtp.mailfrom=manguebit.org;
	dkim=pass header.d=manguebit.org header.i=@manguebit.org header.a=rsa-sha256 header.s=dkim header.b=Los3SzKx;
	arc=none smtp.remote-ip=143.255.12.172
Received: from mx1.manguebit.org (mx1.manguebit.org [143.255.12.172])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25F4760A2634;
	Sun, 13 Dec 2026 16:15:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25F4760A2634
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=manguebit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=manguebit.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=manguebit.org header.i=@manguebit.org header.a=rsa-sha256 header.s=dkim header.b=Los3SzKx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=manguebit.org; s=dkim; h=Content-Transfer-Encoding:MIME-Version:References:
	In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Content-Type:Reply-To:
	Content-ID:Content-Description;
	bh=uV2REWlfSJmpmux1vE3CUh6MvzZepMXBlNNwfBF0XAU=; b=Los3SzKxx8EbfQjGHRNfs/jCjE
	D0/DJncaW2GfUmj+ucNrcvY1P2W6mrZ8sXiwgpA6fF7hku6atE5AwBcMViqIYMDgBACaSGznNyCMZ
	965J3lbqNSQYAOgeu7ndg9WMNybaxdewkBuIbHOAQzeGpPfBQdOsvRxr480sbEMQkZbHOdWXZKXgU
	PVVy/QAEh8I77JbEWeg0pr4ytdvpc4qgM3mWInzLb1NqbKF8RTcG61igoDo/tBi9A8wF8yOa1c6Nz
	ni4fhxQQNnUpulRQv/wwakKrOH6QK/I0pd7SelBAkEjLvKvv3PVBdK7LJLTa68cgj1NnMExx8YyUQ
	0cMxVjGw==;
Received: from pc by mx1.manguebit.org with local (Exim 4.100.1)
	id 1xcmEM-00000000PQF-1Krz;
	Sun, 13 Dec 2026 13:15:22 -0300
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
Subject: [PATCH v5 04/12] netfs: Count unbuffered writes as direct I/O before dispatching them
Date: Sun, 13 Dec 2026 13:15:12 -0300
Message-ID: <20261213161520.1603884-5-pc@manguebit.org>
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

