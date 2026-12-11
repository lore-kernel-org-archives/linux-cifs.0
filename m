Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=143.255.12.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797006469;
	b=eVOI4hxBEbQ6f//SD6cA/xCPJS3TWkQH8fTjrrtdRXyG+oAlT8+2IM6aaqOfTPg+Kw6I
	 jiDhvgSwXyKRkfvDFN9/upXqFKNmLArePNEJNU/vd3Boizo8Ywy9vl5S0iEFhmFDkpkXI
	 BfLkqBPpIFVzJMeZTUvqWf3BG7WOxcvdx4u4TBLiERjA5nmUReJRe/l65d1BO5I960s71
	 5Y4w98N+GPgmdHhdwoErhqsvAgM2t87dOSX+2WIkE7o+8boPRokBY+3V5IA/UCvWsCJwA
	 3zlxftNSbvRHjFelS5oonxT2WOaz+3KhOkeixfeUDcyI0KiEnQP2SJ5y0fEH6o+PFUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797006469;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=pHLQly0rjlzMDsb/XBqgSi9H4Z084gNRCZ/GSOgFviI=;
	b=nnFAgz0Mr0cOOT+d/3A/afe6/NhuwopZRy8uS8xjvnUPlLoCuh1EypofjCxaoDqzjy/s
	 M+4fCVddoRd2we1JXEQ9vGqgHCnyJDHm4NAfisgSn8Yo7msRUK7TtwoIvVvMd3b6X68kT
	 KRH05U/4w/t32k+sJlSRDgH+ZzgQzbkc82kRvaDV4VI6epjGBf9EKjL8BABFlzNLdLZUY
	 6MfZTbBsQ3g7PMBXhCFDoMb5vS/RSq0WR3A60wXZuO/WqDBiki/jDICOzHCeVBDXBABbk
	 9W0a7XJBiBV7FT2uIZfSnD85a43ESmCX7YTJY2QnISAe0fvmwt21va3RVPyDuRrjvsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=manguebit.org;
	spf=pass smtp.mailfrom=manguebit.org;
	dkim=pass header.d=manguebit.org header.i=@manguebit.org header.a=rsa-sha256 header.s=dkim header.b=eCSZxM5D;
	arc=none smtp.remote-ip=143.255.12.172
Received: from mx1.manguebit.org (mx1.manguebit.org [143.255.12.172])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAABE606A32F;
	Fri, 11 Dec 2026 16:27:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AAABE606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=manguebit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=manguebit.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=manguebit.org header.i=@manguebit.org header.a=rsa-sha256 header.s=dkim header.b=eCSZxM5D
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=manguebit.org; s=dkim; h=Content-Transfer-Encoding:MIME-Version:References:
	In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Content-Type:Reply-To:
	Content-ID:Content-Description;
	bh=pHLQly0rjlzMDsb/XBqgSi9H4Z084gNRCZ/GSOgFviI=; b=eCSZxM5Dz8lOwA40AmaYRWNhPR
	yIOapNREwn+XftduxFhu3oAPgf5xr9Vn3hcwmSlVcuDaVaaGiyalBABQ0RmjFEWvrUED4M7CGEwpx
	YPd/CgYLMujTIZYmwE/oNOyvfy5tAhfTWBMszwJk9zIJ8bct1vEI906Q7k5mToxoAvrmsDkRwbZjt
	wn2IsjOilQx1HwdHO+32Ca5X8lRVk3th4fgWDksRDpF6bP0bd1osJPDtVwWyPBo4Z5nE6kUD2cEr1
	2cex0zDjGjpPZQqHyd5+9nObABUQG4f+lKObRqzrpo6LqP7gNwKp3HG45IxiM/3Sd5MlZ+RPtnXxF
	hFpqpLoA==;
Received: from pc by mx1.manguebit.org with local (Exim 4.100.1)
	id 1xc3TE-00000000GKi-3LgD;
	Fri, 11 Dec 2026 13:27:44 -0300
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
Subject: [PATCH v3 03/10] netfs: Serialise unbuffered O_APPEND writes
Date: Fri, 11 Dec 2026 13:27:36 -0300
Message-ID: <20261211162743.1077989-4-pc@manguebit.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211162743.1077989-1-pc@manguebit.org>
References: <20261211162743.1077989-1-pc@manguebit.org>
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
complete, as the file size is only updated when the write is done.  An
append may still race with an asynchronous write that is already in
flight and extends the file.

Fixes: 153a9961b551 ("netfs: Implement unbuffered/DIO write support")
Cc: stable@vger.kernel.org
Signed-off-by: Paulo Alcantara <pc@manguebit.org>
---
 fs/netfs/direct_write.c | 13 ++++++++++---
 fs/netfs/internal.h     |  6 ++++++
 fs/netfs/locking.c      | 36 ++++++++++++++++++++++++++++++++++++
 3 files changed, 52 insertions(+), 3 deletions(-)

diff --git a/fs/netfs/direct_write.c b/fs/netfs/direct_write.c
index c980a473948c..861e1c33b5b7 100644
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
 	uoff_t end = pos + iov_iter_count(from) - 1;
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
index 4e3be2b81504..961394cadc45 100644
--- a/fs/netfs/locking.c
+++ b/fs/netfs/locking.c
@@ -209,6 +209,42 @@ void netfs_end_io_direct(struct inode *inode)
 }
 EXPORT_SYMBOL(netfs_end_io_direct);
 
+/**
+ * netfs_start_io_direct_append - declare the file is being used for a direct append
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

