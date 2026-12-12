Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=143.255.12.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797087977;
	b=r5xTd9BLbc7Kw7wnVTj/e8qzKAK1HVqZ+HPIkzKWHLp7a1ZTPttDTXaSGNS6VLLAjZkf
	 SpwA8ij3LZ2xXjabzIKrf3C1EGB6sPz7g7JA9geYQzxSXV/VGc4jS/XIdfx1jwblpRHqD
	 H0Xn06EH+eqU8HeN6ApPH6InpXI7uqV1qTKmCvk5TWIp5VoKnUk9d3TV8FsL6rxmYF9om
	 zeVF9gpXjUcQlEXvV5pIDS4NT5CPUZ6Vg3zy0Uggxpw15XwEuovSHV/jUCGYSZEvvNLl5
	 dOZQYkU/phW9SQPQBp9GYOn4RjM/1Q4K2nh4O6MJgn9kpwumg9FZnt5IGMKg0+yM0pQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797087977;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ykPGTClF/lZgbJN1iFFZ9QTb8cEsxVARHw2V2ih79KE=;
	b=a9MpvvVdATGDy20QiFuSh+QN5z61DeCK4nZf8lpbstPcDxkKOntsktWzwZEOxMXetb53
	 iUVyHjrXXoUbPh4c+TOAQAL0mPfBcar4h7x1bzpwDKHts/tvOjv3jLlL/1nm0r5UflDC/
	 EppghPDxfnPQ5exiRAuk3PYSJodXmF6yG8zoCipCnruJFdUJMKdibkyeZ4OvcxAxeraFB
	 SSTMUYLyYBieOlvjh8zmh7QT5BEiK5bXr4MHTOuUC06cG+kaT4KfQlGnwoNlfRMnTtEcp
	 GKz1Gn4GVPiQEWRdVFhnO6QO0XNmc8wozDtAp7HCP2HjV6n3wIQVadAHqA1V2zp0twQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=manguebit.org;
	spf=pass smtp.mailfrom=manguebit.org;
	dkim=pass header.d=manguebit.org header.i=@manguebit.org header.a=rsa-sha256 header.s=dkim header.b=6xPpcws3;
	arc=none smtp.remote-ip=143.255.12.172
Received: from mx1.manguebit.org (mx1.manguebit.org [143.255.12.172])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12F08606A335;
	Sat, 12 Dec 2026 15:06:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12F08606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=manguebit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=manguebit.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=manguebit.org header.i=@manguebit.org header.a=rsa-sha256 header.s=dkim header.b=6xPpcws3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=manguebit.org; s=dkim; h=Content-Transfer-Encoding:MIME-Version:References:
	In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Content-Type:Reply-To:
	Content-ID:Content-Description;
	bh=ykPGTClF/lZgbJN1iFFZ9QTb8cEsxVARHw2V2ih79KE=; b=6xPpcws3W2+ZpBjsaxLZwCKo4e
	SFris4n2lvCpvcx8sVQdKQoJkPlXYqOWj1YZwesNecQZPgogd3DP4BqpPlaVeNA9fHuxJFdFKHD/b
	fljqvuFUUze0ntjZILB89EpkEO3mWR8KJkJekFBqal+UpNxDu4cpjkL7eXeTjVjAw4HYzmgtzZ906
	YadL++9w4591FP+9QxzP51rp6FKmzYRLYxLq+5w6fENyHV84ncks2zHzfvEBBfajj96trHEpfl6Yw
	ANQZReKdpZxSSn0Ky9gn4hV2Sldxjq+n3dp2fke9R6xDESLZyA7bB0AOiwuzR3n5Kadc4Avo+qbqP
	eIgMgTaw==;
Received: from pc by mx1.manguebit.org with local (Exim 4.100.1)
	id 1xcOfr-00000000KwX-3RxW;
	Sat, 12 Dec 2026 12:06:11 -0300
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
Subject: [PATCH v4 03/12] netfs: Serialise unbuffered O_APPEND writes
Date: Sat, 12 Dec 2026 12:06:01 -0300
Message-ID: <20261212150610.1422288-4-pc@manguebit.org>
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

netfs_unbuffered_write_iter() resolves the append position in
generic_write_checks() with i_rwsem held shared, so concurrent O_APPEND
writers may pick the same file size and overwrite each other's data.

Take i_rwsem exclusively for O_APPEND writes and wait for them to
complete, as the file size is only updated when the write is done.

Fixes: 153a9961b551 ("netfs: Implement unbuffered/DIO write support")
Cc: stable@vger.kernel.org
Signed-off-by: Paulo Alcantara <pc@manguebit.org>
---
 fs/netfs/direct_write.c | 13 ++++++++++---
 fs/netfs/internal.h     |  6 ++++++
 fs/netfs/locking.c      | 36 ++++++++++++++++++++++++++++++++++++
 3 files changed, 52 insertions(+), 3 deletions(-)

diff --git a/fs/netfs/direct_write.c b/fs/netfs/direct_write.c
index 6e696b55d12c..7f808f76496b 100644
--- a/fs/netfs/direct_write.c
+++ b/fs/netfs/direct_write.c
@@ -229,7 +229,7 @@ ssize_t netfs_unbuffered_write_iter_locked(struct kiocb *iocb, struct iov_iter *
 	uoff_t start = iocb->ki_pos;
 	uoff_t end = start + iov_iter_count(iter);
 	size_t len = iov_iter_count(iter);
-	bool async = !is_sync_kiocb(iocb);
+	bool async = !is_sync_kiocb(iocb) && !(iocb->ki_flags & IOCB_APPEND);
 
 	_enter("");
 
@@ -344,6 +344,7 @@ ssize_t netfs_unbuffered_write_iter(struct kiocb *iocb, struct iov_iter *from)
 	ssize_t ret;
 	uoff_t pos = iocb->ki_pos;
 	uoff_t end;
+	bool append = iocb->ki_flags & IOCB_APPEND;
 
 	_enter("%llx,%zx,%llx", pos, iov_iter_count(from), i_size_read(inode));
 
@@ -353,7 +354,10 @@ ssize_t netfs_unbuffered_write_iter(struct kiocb *iocb, struct iov_iter *from)
 	trace_netfs_write_iter(iocb, from);
 	netfs_stat(&netfs_n_wh_dio_write);
 
-	ret = netfs_start_io_direct(inode);
+	if (append)
+		ret = netfs_start_io_direct_append(inode);
+	else
+		ret = netfs_start_io_direct(inode);
 	if (ret < 0)
 		return ret;
 	ret = generic_write_checks(iocb, from);
@@ -407,7 +411,10 @@ ssize_t netfs_unbuffered_write_iter(struct kiocb *iocb, struct iov_iter *from)
 			   FSCACHE_INVAL_DIO_WRITE);
 	ret = netfs_unbuffered_write_iter_locked(iocb, from, NULL);
 out:
-	netfs_end_io_direct(inode);
+	if (append)
+		netfs_end_io_direct_append(inode);
+	else
+		netfs_end_io_direct(inode);
 	return ret;
 }
 EXPORT_SYMBOL(netfs_unbuffered_write_iter);
diff --git a/fs/netfs/internal.h b/fs/netfs/internal.h
index 6b583152132f..b9d3e560be91 100644
--- a/fs/netfs/internal.h
+++ b/fs/netfs/internal.h
@@ -37,6 +37,12 @@ int netfs_prefetch_for_write(struct file *file, struct folio *folio,
 void netfs_update_i_size(struct netfs_inode *ctx, struct inode *inode,
 			 uoff_t pos, size_t copied);
 
+/*
+ * locking.c
+ */
+int netfs_start_io_direct_append(struct inode *inode);
+void netfs_end_io_direct_append(struct inode *inode);
+
 /*
  * main.c
  */
diff --git a/fs/netfs/locking.c b/fs/netfs/locking.c
index 4e3be2b81504..8edd8c1ea23c 100644
--- a/fs/netfs/locking.c
+++ b/fs/netfs/locking.c
@@ -209,6 +209,42 @@ void netfs_end_io_direct(struct inode *inode)
 }
 EXPORT_SYMBOL(netfs_end_io_direct);
 
+/**
+ * netfs_start_io_direct_append - declare the file is used for a direct append
+ * @inode: file inode
+ *
+ * Declare that an unbuffered O_APPEND write is about to start, and ensure
+ * that we block all buffered I/O.
+ * On exit, the function ensures that the NETFS_ICTX_ODIRECT flag is set,
+ * and holds an exclusive lock on inode->i_rwsem, so that no other write
+ * can start until this one is done.
+ */
+int netfs_start_io_direct_append(struct inode *inode)
+	__acquires(inode->i_rwsem)
+{
+	int ret;
+
+	if (down_write_killable(&inode->i_rwsem) < 0)
+		return -ERESTARTSYS;
+	ret = netfs_block_buffered(inode);
+	if (ret < 0)
+		up_write(&inode->i_rwsem);
+	return ret;
+}
+
+/**
+ * netfs_end_io_direct_append - declare that the direct append is done
+ * @inode: file inode
+ *
+ * Declare that an unbuffered O_APPEND write is done, and release the
+ * exclusive lock on inode->i_rwsem.
+ */
+void netfs_end_io_direct_append(struct inode *inode)
+	__releases(inode->i_rwsem)
+{
+	up_write(&inode->i_rwsem);
+}
+
 /*
  * Wait to have exclusive access to writeback.
  */
-- 
2.56.1

