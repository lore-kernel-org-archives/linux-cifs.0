Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=143.255.12.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797178533;
	b=ItVlUfHrOEA8W4RlGYG90/VKTWNUgbY9RzkYJygxwX9ztC9PPy2y6KIP1Ek16Zvv/Biy
	 Fz41kBfV3EVoz1YcB7x6eVJbAFBj3/lpJzyD9l4vPwdX9b3rXPc5/8qDxvcghw57Quk0b
	 hWnasrNH4R8ZnLx0Kj1KC5zWBS1egaAZgXdc+FVEmxJdQqdSbltqDhGdYyhIjAnu3LjHu
	 c10Lc1xzQLGS//x4y0ve+sJw9wEMYi7wBSdzeiYA4gATlXZnERAQyuy9Qbu/DTV5KPEzE
	 iVro+24IWj6SdmdLmcYjs44XzHG0q06BhrlsFvrBbdTkdlZZfw1eFzfT7CZh60b1w9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797178533;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=yBOnyn6uknIADvatQ4dlPx99jMVkY3wLltLk4DgXU6k=;
	b=yA80SpMFVQT2BtPD19TdVOoE4GxKucoA9WovdiBg34IsBa3HcQn/b45CE//qyYzIjtqa
	 hId4y1Nq6sBJ56Z7AnSPj7e5eSacohTNcGXolczoUyX6UexGXpcEEh0YT4xDJLxN97bQa
	 3eY0IDXSOoMqUwgpDS/92Mf3dLt75a0KRS4BlR2wkX/j6Ny+eW8W6WsqXhzuSRQTA+bTH
	 nAkFHvWt6OX9UDiQ9dTx62LZ8V0ZMNY5qE+my3g/qGSD6L34Ub6MDd9pmLqn00HDPK4TE
	 fHubvhVPPfV536oxxLJJ4Y4jumicgZJkppOq6Fb/XBVrLa4RLMT8DpVYSU+00Vi55EA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=manguebit.org;
	spf=pass smtp.mailfrom=manguebit.org;
	dkim=pass header.d=manguebit.org header.i=@manguebit.org header.a=rsa-sha256 header.s=dkim header.b=XqTPxPtq;
	arc=none smtp.remote-ip=143.255.12.172
Received: from mx1.manguebit.org (mx1.manguebit.org [143.255.12.172])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25D07606A327;
	Sun, 13 Dec 2026 16:15:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25D07606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=manguebit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=manguebit.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=manguebit.org header.i=@manguebit.org header.a=rsa-sha256 header.s=dkim header.b=XqTPxPtq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=manguebit.org; s=dkim; h=Content-Transfer-Encoding:MIME-Version:References:
	In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Content-Type:Reply-To:
	Content-ID:Content-Description;
	bh=yBOnyn6uknIADvatQ4dlPx99jMVkY3wLltLk4DgXU6k=; b=XqTPxPtq4KKSn5W+JaFkkhHwl0
	SceyxJZw/5Elqg1SIsE9vp1i9k9mKPUfi2vXR6bvDK9jsLdjY29aof0HLKjYaizOB/OnGTwdxhoPQ
	CZm8cwhK/Dap4fFYW24wV3RATBye9nAQ4E6eCHyfqkoHZFlx2lohsGEzbZY2wLfMj/T3oxiAlYXuc
	uzGFRcm5CbI+iSkoZOY8ZRwRoxSyli2lPcflXtHT8xU+cLFw0Yh/94SRZ1yoDLAJD8ZLVM9kiQz3E
	zm2JNE7SM9AczUwYRY+Nxs7TVKqtpdiFthbX8HglpSWIP2g1HG+YAPsN1aaIWJo1wlBnf9sOT6xP5
	awBRPSdQ==;
Received: from pc by mx1.manguebit.org with local (Exim 4.100.1)
	id 1xcmEO-00000000PQe-09Wc;
	Sun, 13 Dec 2026 13:15:24 -0300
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
Subject: [PATCH v5 09/12] smb: client: compare lock owners in byte-range lock conflict checks
Date: Sun, 13 Dec 2026 13:15:17 -0300
Message-ID: <20261213161520.1603884-10-pc@manguebit.org>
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

Since deferred close, independent opens of a file may share the same
cifsFileInfo and SMB handle, so comparing fids no longer tells whether
two locks belong to the same owner.  cifs_find_fid_lock_conflict()
therefore lets OFD locks from different opens, or a shared lock on top
of another owner's exclusive lock in the same process, through to the
server, and the VFS rejects them afterwards.  The entry and the server
lock are then left behind and block every later overlapping lock.

Compare lock owners as well as tgids when checking lock requests, as
SMB1 locks are held by pid on the server.  A flock lock and a POSIX or
OFD lock never conflict in the VFS, so keep letting a shared one stack
on the other through the same handle in the same process.

Fixes: c3f207ab29f7 ("cifs: Deferred close for files")
Reported-by: Rob Swindell <rob@synchro.net>
Closes: https://lore.kernel.org/linux-cifs/7a4fe014-a4c8-469c-83bf-17f3b8669920@synchro.net/
Cc: stable@vger.kernel.org
Signed-off-by: Paulo Alcantara <pc@manguebit.org>
---
 fs/smb/client/cifsproto.h |  3 ++-
 fs/smb/client/file.c      | 35 +++++++++++++++++++++++------------
 2 files changed, 25 insertions(+), 13 deletions(-)

diff --git a/fs/smb/client/cifsproto.h b/fs/smb/client/cifsproto.h
index a4b2d3ab90b3..df5837ace319 100644
--- a/fs/smb/client/cifsproto.h
+++ b/fs/smb/client/cifsproto.h
@@ -250,7 +250,8 @@ bool cifs_reopen_persistent_handles(struct cifs_tcon *tcon);
 
 bool cifs_find_lock_conflict(struct cifsFileInfo *cfile, __u64 offset,
 			     __u64 length, __u8 type, __u16 flags,
-			     struct cifsLockInfo **conf_lock, int rw_check);
+			     fl_owner_t owner, struct cifsLockInfo **conf_lock,
+			     int rw_check);
 void cifs_add_pending_open(struct cifs_fid *fid, struct tcon_link *tlink,
 			   struct cifs_pending_open *open);
 void cifs_add_pending_open_locked(struct cifs_fid *fid,
diff --git a/fs/smb/client/file.c b/fs/smb/client/file.c
index 072f593de3ed..cbedad77415a 100644
--- a/fs/smb/client/file.c
+++ b/fs/smb/client/file.c
@@ -2217,11 +2217,20 @@ cifs_del_lock_waiters(struct cifsLockInfo *lock)
 #define CIFS_READ_OP	1
 #define CIFS_WRITE_OP	2
 
+static inline bool may_stack_lock(struct cifsLockInfo *li, fl_owner_t owner,
+				  __u16 flags, int rw_check)
+{
+	if (current->tgid != li->pid)
+		return false;
+	return rw_check != CIFS_LOCK_OP || li->owner == owner ||
+	       ((li->flags ^ flags) & FL_FLOCK);
+}
+
 /* @rw_check : 0 - no op, 1 - read, 2 - write */
 static bool
 cifs_find_fid_lock_conflict(struct cifs_fid_locks *fdlocks, __u64 offset,
 			    __u64 length, __u8 type, __u16 flags,
-			    struct cifsFileInfo *cfile,
+			    fl_owner_t owner, struct cifsFileInfo *cfile,
 			    struct cifsLockInfo **conf_lock, int rw_check)
 {
 	struct cifsLockInfo *li;
@@ -2241,10 +2250,12 @@ cifs_find_fid_lock_conflict(struct cifs_fid_locks *fdlocks, __u64 offset,
 		}
 		if ((type & server->vals->shared_lock_type) &&
 		    ((server->ops->compare_fids(cfile, cur_cfile) &&
-		     current->tgid == li->pid) || type == li->type))
+		      may_stack_lock(li, owner, flags, rw_check)) ||
+		     type == li->type))
 			continue;
 		if (rw_check == CIFS_LOCK_OP &&
 		    (flags & FL_OFDLCK) && (li->flags & FL_OFDLCK) &&
+		    li->owner == owner &&
 		    server->ops->compare_fids(cfile, cur_cfile))
 			continue;
 		if (conf_lock)
@@ -2259,7 +2270,7 @@ cifs_find_fid_lock_conflict(struct cifs_fid_locks *fdlocks, __u64 offset,
 
 bool
 cifs_find_lock_conflict(struct cifsFileInfo *cfile, __u64 offset, __u64 length,
-			__u8 type, __u16 flags,
+			__u8 type, __u16 flags, fl_owner_t owner,
 			struct cifsLockInfo **conf_lock, int rw_check)
 {
 	bool rc = false;
@@ -2268,8 +2279,8 @@ cifs_find_lock_conflict(struct cifsFileInfo *cfile, __u64 offset, __u64 length,
 
 	list_for_each_entry(cur, &cinode->llist, llist) {
 		rc = cifs_find_fid_lock_conflict(cur, offset, length, type,
-						 flags, cfile, conf_lock,
-						 rw_check);
+						 flags, owner, cfile,
+						 conf_lock, rw_check);
 		if (rc)
 			break;
 	}
@@ -2297,8 +2308,8 @@ cifs_lock_test(struct cifsFileInfo *cfile, __u64 offset, __u64 length,
 	down_read(&cinode->lock_sem);
 
 	exist = cifs_find_lock_conflict(cfile, offset, length, type,
-					flock->c.flc_flags, &conf_lock,
-					CIFS_LOCK_OP);
+					flock->c.flc_flags, flock->c.flc_owner,
+					&conf_lock, CIFS_LOCK_OP);
 	if (exist) {
 		flock->fl_start = conf_lock->offset;
 		flock->fl_end = conf_lock->offset + conf_lock->length - 1;
@@ -2345,8 +2356,8 @@ cifs_lock_add_if(struct cifsFileInfo *cfile, struct cifsLockInfo *lock,
 	cifs_down_write(&cinode->lock_sem);
 
 	exist = cifs_find_lock_conflict(cfile, lock->offset, lock->length,
-					lock->type, lock->flags, &conf_lock,
-					CIFS_LOCK_OP);
+					lock->type, lock->flags, lock->owner,
+					&conf_lock, CIFS_LOCK_OP);
 	if (!exist && cinode->can_cache_brlcks) {
 		struct cifs_tcon *tcon = tlink_tcon(cfile->tlink);
 
@@ -3631,7 +3642,7 @@ cifs_writev(struct kiocb *iocb, struct iov_iter *from)
 	if ((cifs_sb_flags(cifs_sb) & CIFS_MOUNT_NOPOSIXBRL) &&
 	    (cifs_find_lock_conflict(cfile, iocb->ki_pos, iov_iter_count(from),
 				     server->vals->exclusive_lock_type, 0,
-				     NULL, CIFS_WRITE_OP))) {
+				     NULL, NULL, CIFS_WRITE_OP))) {
 		rc = -EACCES;
 		goto out;
 	}
@@ -3812,7 +3823,7 @@ cifs_strict_readv(struct kiocb *iocb, struct iov_iter *to)
 		if (!cifs_find_lock_conflict(
 			    cfile, iocb->ki_pos, iov_iter_count(to),
 			    tcon->ses->server->vals->shared_lock_type,
-			    0, NULL, CIFS_READ_OP))
+			    0, NULL, NULL, CIFS_READ_OP))
 			rc = netfs_unbuffered_read_iter_locked(iocb, to);
 		up_read(&cinode->lock_sem);
 		netfs_end_io_direct(inode);
@@ -3825,7 +3836,7 @@ cifs_strict_readv(struct kiocb *iocb, struct iov_iter *to)
 		if (!cifs_find_lock_conflict(
 			    cfile, iocb->ki_pos, iov_iter_count(to),
 			    tcon->ses->server->vals->shared_lock_type,
-			    0, NULL, CIFS_READ_OP))
+			    0, NULL, NULL, CIFS_READ_OP))
 			rc = filemap_read(iocb, to, 0);
 		up_read(&cinode->lock_sem);
 		netfs_end_io_read(inode);
-- 
2.56.1

