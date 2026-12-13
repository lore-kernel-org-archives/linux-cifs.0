Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=143.255.12.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797178534;
	b=r3GYQ5xR3sd1NVd5GImwNr3SaRMp5z7XsANRo18t2fBVopgtoMZBkRb606lu9nN4a4GB
	 DqLH8tgv5yYbXvFqjbCpc0qIdlHp13slltxaVMBkns9MFwTGePLVhpP5oS2uU+oup4uYq
	 tXbnfRWrpl9qU1kdYhTugwJiYwmHcqNN5+04yNyWT693BKedxhiqsoNkloNQ7OOxfzHan
	 GLwZB6I2frQ4ed+h9euT50rS7wfLXlB7v5B++nvZqSLS6pY7eGn7iFMTSRY/zq3nsJFrV
	 9opKkYikOZQAa7LbkqaafidHGeDdERd2idZCOAQZKaaEW7xI2t9VIVpl/BBiA9PPBDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797178534;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=6iBlj/Fk9nbXK4XfYMJaAcjtNqxurn732AqC825bR8U=;
	b=RYE3mGo4Pj1aIz7+zMXjuckvE5+TNgdPgODsBNnJueD7FlZHkaU0uR92Ss0EtXhZsoFL
	 JIzZUbMo5Mw/Vx/P9SJ7Dl+B9biQTLjI/DGUPQAltboSVo35whvIGdPkAaSTVAufgxs9S
	 Ws5VwNJVpYn7VH64SAh0INqywmgi+IFPaZXhss/m2Mcrsh1NJpj9CixSBe61kFM9TirJz
	 DYQMXggoIkS2BeLsrdbUavAX8o3QWP9cQXeLI/eL9qo7O5UUn0A6vOzcjLKPn8j2XXkt0
	 jgHsO56rxhqzISOdaQImBK+zpRb07FOvIs/w/aW/KML/Yn6r9DXZDpYABlbTAzuTrBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=manguebit.org;
	spf=pass smtp.mailfrom=manguebit.org;
	dkim=pass header.d=manguebit.org header.i=@manguebit.org header.a=rsa-sha256 header.s=dkim header.b=xDOki2y4;
	arc=none smtp.remote-ip=143.255.12.172
Received: from mx1.manguebit.org (mx1.manguebit.org [143.255.12.172])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25D47606A331;
	Sun, 13 Dec 2026 16:15:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25D47606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=manguebit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=manguebit.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=manguebit.org header.i=@manguebit.org header.a=rsa-sha256 header.s=dkim header.b=xDOki2y4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=manguebit.org; s=dkim; h=Content-Transfer-Encoding:MIME-Version:References:
	In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Content-Type:Reply-To:
	Content-ID:Content-Description;
	bh=6iBlj/Fk9nbXK4XfYMJaAcjtNqxurn732AqC825bR8U=; b=xDOki2y4ZD9cfeYK+xz28sZ+pK
	lLedzMUDxBBqjYDnka/NWYai/isMlHLDvAHsyCwr1znHPLLG2x31EaBBoiasUEbkIbVQXPzxP/1YD
	MkZ5ORKrTTcXyoTfmX6UogapeBsapsP5aBaaMxYXkLJYbqRfUjzF5Tp6P6XNVyX7z4/I/EI1umu53
	P5kHpTTxW1GF5F+iU9IXMx3BskXeai2B1dKfJSxe+iC8wQZFJ5Ghm74WmbeezvF2ixh7z3vTxHv7l
	UHh7iI4+FmhZWvX2EAzSxD+/mMatT5PMwzmFVZIsf+XSnwpYE2ZhMogNEFkGbGrgoWgoGwGJVztEQ
	cxEpTBIA==;
Received: from pc by mx1.manguebit.org with local (Exim 4.100.1)
	id 1xcmEN-00000000PQU-1T5s;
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
Subject: [PATCH v5 07/12] smb: client: send non-cached strict writes directly to the server
Date: Sun, 13 Dec 2026 13:15:15 -0300
Message-ID: <20261213161520.1603884-8-pc@manguebit.org>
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

Since the switch to netfslib, cifs_strict_writev() writes through the
page cache when the inode has no write oplock or lease, although the
comment above it still says the data must go to the server exactly as
written.  Writes to different parts of a folio then get merged or force
a flush of other dirty data, and writeback sends that data through any
open handle.  With mandatory byte-range locks held through other
handles, the server rejects those writes, so pwrite() and fsync() fail
with EIO or EACCES, and the dirty data is lost.

Use netfs_unbuffered_write_iter(), as before the switch, and keep
syncing O_SYNC and O_DSYNC writes.  When the write must be synced or the
cache invalidated, issue it on a synchronous copy of the kiocb, so that
aio and io_uring writes complete first.  Don't zap the cache while a
queued write is still in flight, if a lease came in meanwhile; netfs
invalidates the pagecache once the write completes.  Wait for unbuffered
writes in flight before changing the file size, so that a truncate can't
be overtaken by one.

Other asynchronous writes are still handed to a workqueue by netfslib,
as they are with cache=none, rather than being made synchronous, which
would serialise aio and io_uring writers.

Fixes: 3ee1a1fc3981 ("cifs: Cut over to using netfslib")
Reported-by: Rob Swindell <rob@synchro.net>
Closes: https://lore.kernel.org/linux-cifs/7a4fe014-a4c8-469c-83bf-17f3b8669920@synchro.net/
Cc: stable@vger.kernel.org
Signed-off-by: Paulo Alcantara <pc@manguebit.org>
---
 fs/smb/client/file.c  | 16 +++++++++++++---
 fs/smb/client/inode.c |  6 ++++++
 2 files changed, 19 insertions(+), 3 deletions(-)

diff --git a/fs/smb/client/file.c b/fs/smb/client/file.c
index 90e700c24dbb..12e337b3da7a 100644
--- a/fs/smb/client/file.c
+++ b/fs/smb/client/file.c
@@ -3654,6 +3654,7 @@ cifs_strict_writev(struct kiocb *iocb, struct iov_iter *from)
 	struct cifsFileInfo *cfile = (struct cifsFileInfo *)
 						iocb->ki_filp->private_data;
 	struct cifs_tcon *tcon = tlink_tcon(cfile->tlink);
+	struct kiocb sync_iocb;
 	ssize_t written;
 
 	written = cifs_get_writer(cinode);
@@ -3677,9 +3678,18 @@ cifs_strict_writev(struct kiocb *iocb, struct iov_iter *from)
 	 * affected pages because it may cause a error with mandatory locks on
 	 * these pages but not on the region from pos to ppos+len-1.
 	 */
-	written = netfs_file_write_iter(iocb, from);
-	cifs_update_i_blocks_after_write(iocb, written);
-	if (CIFS_CACHE_READ(cinode)) {
+	if (iocb_is_dsync(iocb) || CIFS_CACHE_READ(cinode)) {
+		kiocb_clone(&sync_iocb, iocb, iocb->ki_filp);
+		written = netfs_unbuffered_write_iter(&sync_iocb, from);
+		iocb->ki_pos = sync_iocb.ki_pos;
+	} else {
+		written = netfs_unbuffered_write_iter(iocb, from);
+	}
+	if (written > 0) {
+		cifs_update_i_blocks_after_write(iocb, written);
+		written = generic_write_sync(iocb, written);
+	}
+	if (written != -EIOCBQUEUED && CIFS_CACHE_READ(cinode)) {
 		/*
 		 * We have read level caching and we have just sent a write
 		 * request to the server thus making data in the cache stale.
diff --git a/fs/smb/client/inode.c b/fs/smb/client/inode.c
index 70f3a86014a5..6df2b6aa2db1 100644
--- a/fs/smb/client/inode.c
+++ b/fs/smb/client/inode.c
@@ -3211,6 +3211,9 @@ cifs_setattr_unix(struct dentry *direntry, struct iattr *attrs)
 		goto out;
 	}
 
+	if (attrs->ia_valid & ATTR_SIZE)
+		inode_dio_wait(inode);
+
 	/*
 	 * Attempt to flush data before changing attributes. We need to do
 	 * this for ATTR_SIZE and ATTR_MTIME for sure, and if we change the
@@ -3391,6 +3394,9 @@ cifs_setattr_nounix(struct dentry *direntry, struct iattr *attrs)
 		goto cifs_setattr_exit;
 	}
 
+	if (attrs->ia_valid & ATTR_SIZE)
+		inode_dio_wait(inode);
+
 	/*
 	 * Attempt to flush data before changing attributes. We need to do
 	 * this for ATTR_SIZE and ATTR_MTIME.  If the flush of the data
-- 
2.56.1

