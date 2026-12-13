Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=143.255.12.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797178534;
	b=CrVMKKmwgMW3VEDBrGINKbBCAHjogL2UvCzjDkyBfcuLDrlDh4u3CqYNHkWWuQOR6616
	 mH56ZlkE+VcZyQUrhnymtb3Gl5lUX2H0BkivHIftx/Um+fyWWp+qHOuAArB12pG/JjDln
	 fxnbP2C1fiy+OxQOumOVLpmCXAE2UorwJPfOOrSjjl05n7QKMZuUM3pm6+TzVQYpciTlj
	 OQ81LFYxWMMhvcqcSEumZFEetosd2KK4s7icVh+xW93aC0F+g8COuQzTs6m3aUzPcCabE
	 5hW+cWGpcokwQJonSzd06eS7DP9dysh/edCOrNm3TMUZQBynWIEuWookY2seaNfVCAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797178534;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Q6HGq0OTSOaX8F1w46N5Pg/YUxBZ6b93ihJsTosADqg=;
	b=D0tOniRsiN/XFfrgmpW1giPi/IOquGJSR9/g8l2S4cDp6+ree5zs6TVwJckIAb/53B7U
	 iRW/3iNxPikOU+b3azQYiG2vDjiHCT9zPCzRlDZ5LqJrxkEvolOg4zrHew/XhF3PyfbeG
	 iekTT7PnbnGioK9oEJaPhLsqzLQfvfR5/oaZIx593TKqBIZsWstHibhjQmLSce3YnApYE
	 EMukNPD+qJ8Zi/4D2C0x+SN03dRZXVvwUAgcI3BBGO9DgV0yDEpsjgIekYofuMjzqDM3I
	 fTZnEizJp+QazJpwFobNUrUmdhVCy6Kfad7E6nC1wi7U+veMHTUbGgu2pBsGwGyk0vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=manguebit.org;
	spf=pass smtp.mailfrom=manguebit.org;
	dkim=pass header.d=manguebit.org header.i=@manguebit.org header.a=rsa-sha256 header.s=dkim header.b=y0X96xBD;
	arc=none smtp.remote-ip=143.255.12.172
Received: from mx1.manguebit.org (mx1.manguebit.org [143.255.12.172])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25D23606A32F;
	Sun, 13 Dec 2026 16:15:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25D23606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=manguebit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=manguebit.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=manguebit.org header.i=@manguebit.org header.a=rsa-sha256 header.s=dkim header.b=y0X96xBD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=manguebit.org; s=dkim; h=Content-Transfer-Encoding:MIME-Version:References:
	In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Content-Type:Reply-To:
	Content-ID:Content-Description;
	bh=Q6HGq0OTSOaX8F1w46N5Pg/YUxBZ6b93ihJsTosADqg=; b=y0X96xBDZPz0QvSim6P5gjcafE
	YK8APK0wE2DSHdDoKhnwK3l5NIi5K/0RdIHWhxgtVGaFLiooNNR6W6Whs5pTcplOLNXE/OUkaR1qh
	lE+vURtP4XYYJmiAOUeIOzB0ZK+NMrqZOV1kNZ8SZ/RWy8bJui2X5MQ8KTlviz43VFf5aorjRJ9/+
	mvFcu0FAA3BfYJDL5YomCUjWyN0/jihewUGNy/mEdVl+EPS+Eg9Ayf2qvApuWv4KPcrdqVwUwhvVx
	8WkPZv3ljGyoBQEA62qRheUxVeaY6mGxRWb0DR6SeyuJSw7HaP9jab39WR22raqD5h5s4d1Id36rg
	XooPNN3Q==;
Received: from pc by mx1.manguebit.org with local (Exim 4.100.1)
	id 1xcmEO-00000000PQj-1aZC;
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
Subject: [PATCH v5 10/12] smb: client: add byte-range locks to the list before sending them
Date: Sun, 13 Dec 2026 13:15:18 -0300
Message-ID: <20261213161520.1603884-11-pc@manguebit.org>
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

cifs_setlk() adds a lock to the file's list only after the server has
granted it, so the conflict check of another owner locking through the
same open file misses it meanwhile.  Both locks then reach the server,
which lets a shared lock stack on an overlapping exclusive lock of the
same handle.  The stacked lock blocks writes to that range through the
handle, and unlocking an identical range may release either of them.

Add the lock to the list before sending it, marked as pending, and
remove it if the server refuses it.  A pending lock conflicts with every
overlapping lock request through the same handle, unless both are
shared, and is skipped when unlocking, pushing locks to the server and
checking I/O.  Such a request now fails, or is retried with a growing
delay until the server has answered, and F_GETLK reports the pending
lock meanwhile.

Don't let the server queue blocking locks, as the lock would then have
to wait there without an entry.  Retry them without waiting instead,
with a growing delay of up to a second, and drop the pending entry in
between, so that a lock waiting for another client doesn't hold up other
owners of the same handle.  The lock is no longer granted in the order
the server received it, nor as soon as the other client unlocks, so a
waiter may keep losing to others, and each waiter sends a request that
fails on every attempt.  Break a read oplock before each attempt, as one
may be granted while the entry is off the list.

A lock request denied for another reason than a conflicting lock fails
with -EACCES as well and would be retried forever.  Have smb2_lockv() and
CIFSSMBLock() look at the status of the response and return -EPERM for
those, which cifs_setlk() doesn't retry and still reports as -EACCES.

Fixes: 85160e03a79e ("CIFS: Implement caching mechanism for mandatory brlocks")
Cc: stable@vger.kernel.org
Signed-off-by: Paulo Alcantara <pc@manguebit.org>
---
 fs/smb/client/cifsglob.h |   1 +
 fs/smb/client/cifssmb.c  |  32 +++++++++-
 fs/smb/client/file.c     | 131 +++++++++++++++++++++++++++++----------
 fs/smb/client/smb2file.c |   4 +-
 fs/smb/client/smb2pdu.c  |  18 +++++-
 5 files changed, 146 insertions(+), 40 deletions(-)

diff --git a/fs/smb/client/cifsglob.h b/fs/smb/client/cifsglob.h
index 6f0f3cd7ce8c..26fc5cf39461 100644
--- a/fs/smb/client/cifsglob.h
+++ b/fs/smb/client/cifsglob.h
@@ -1391,6 +1391,7 @@ struct cifsLockInfo {
 	__u32 pid;
 	__u16 type;
 	__u16 flags;
+	bool pending;
 };
 
 /*
diff --git a/fs/smb/client/cifssmb.c b/fs/smb/client/cifssmb.c
index c97fc1400c68..e70adab9416f 100644
--- a/fs/smb/client/cifssmb.c
+++ b/fs/smb/client/cifssmb.c
@@ -30,6 +30,8 @@
 #include "cifsglob.h"
 #include "cifsproto.h"
 #include "smb1proto.h"
+#include "nterr.h"
+#include "smberr.h"
 #include "../common/smbfsctl.h"
 #include "cifsfs.h"
 #include "cifsacl.h"
@@ -2226,6 +2228,20 @@ int cifs_lockv(const unsigned int xid, struct cifs_tcon *tcon,
 	return rc;
 }
 
+static bool smb1_lock_conflict(struct smb_hdr *smb)
+{
+	if (!smb)
+		return false;
+	if (smb->Flags2 & SMBFLG2_ERR_STATUS) {
+		__u32 err = le32_to_cpu(smb->Status.CifsError);
+
+		return err == NT_STATUS_LOCK_NOT_GRANTED ||
+		       err == NT_STATUS_FILE_LOCK_CONFLICT;
+	}
+	return smb->Status.DosError.ErrorClass == ERRDOS &&
+	       le16_to_cpu(smb->Status.DosError.Error) == ERRlock;
+}
+
 int
 CIFSSMBLock(const unsigned int xid, struct cifs_tcon *tcon,
 	    const __u16 smb_file_id, const __u32 netpid, const __u64 len,
@@ -2238,6 +2254,8 @@ CIFSSMBLock(const unsigned int xid, struct cifs_tcon *tcon,
 	unsigned int in_len;
 	int bytes_returned;
 	int flags = CIFS_WINDOWS_LOCK | CIFS_INTERRUPTIBLE_WAIT;
+	int resp_buf_type = CIFS_NO_BUFFER;
+	struct kvec iov, rsp_iov = { };
 	__u16 count;
 
 	cifs_dbg(FYI, "CIFSSMBLock timeout %d numLock %d\n",
@@ -2281,12 +2299,20 @@ CIFSSMBLock(const unsigned int xid, struct cifs_tcon *tcon,
 	in_len += count;
 	pSMB->ByteCount = cpu_to_le16(count);
 
-	if (waitFlag)
+	if (waitFlag) {
 		rc = SendReceive(xid, tcon->ses, (struct smb_hdr *) pSMB, in_len,
 				 (struct smb_hdr *) pSMB, &bytes_returned,
 				 flags);
-	else
-		rc = SendReceiveNoRsp(xid, tcon->ses, (char *)pSMB, in_len, flags);
+	} else {
+		iov.iov_base = pSMB;
+		iov.iov_len = in_len;
+		rc = SendReceive2(xid, tcon->ses, &iov, 1, &resp_buf_type,
+				  flags, &rsp_iov);
+		if (rc == -EACCES && numLock &&
+		    !smb1_lock_conflict(rsp_iov.iov_base))
+			rc = -EPERM;
+		free_rsp_buf(resp_buf_type, rsp_iov.iov_base);
+	}
 	cifs_small_buf_release(pSMB);
 	cifs_stats_inc(&tcon->stats.cifs_stats.num_locks);
 	if (rc)
diff --git a/fs/smb/client/file.c b/fs/smb/client/file.c
index cbedad77415a..14e1ece93614 100644
--- a/fs/smb/client/file.c
+++ b/fs/smb/client/file.c
@@ -2198,6 +2198,7 @@ cifs_lock_init(__u64 offset, __u64 length, __u8 type, __u16 flags,
 	lock->pid = current->tgid;
 	lock->owner = owner;
 	lock->flags = flags;
+	lock->pending = false;
 	INIT_LIST_HEAD(&lock->blist);
 	init_waitqueue_head(&lock->block_q);
 	return lock;
@@ -2217,6 +2218,9 @@ cifs_del_lock_waiters(struct cifsLockInfo *lock)
 #define CIFS_READ_OP	1
 #define CIFS_WRITE_OP	2
 
+#define CIFS_LOCK_RETRY_MIN_MS	10
+#define CIFS_LOCK_RETRY_MAX_MS	1000
+
 static inline bool may_stack_lock(struct cifsLockInfo *li, fl_owner_t owner,
 				  __u16 flags, int rw_check)
 {
@@ -2241,6 +2245,11 @@ cifs_find_fid_lock_conflict(struct cifs_fid_locks *fdlocks, __u64 offset,
 		if (offset + length <= li->offset ||
 		    offset >= li->offset + li->length)
 			continue;
+		if (li->pending && rw_check != CIFS_LOCK_OP)
+			continue;
+		if (li->pending &&
+		    !server->ops->compare_fids(cfile, cur_cfile))
+			continue;
 		if (rw_check != CIFS_LOCK_OP && current->tgid == li->pid &&
 		    server->ops->compare_fids(cfile, cur_cfile)) {
 			/* shared lock prevents write op through the same fid */
@@ -2249,11 +2258,12 @@ cifs_find_fid_lock_conflict(struct cifs_fid_locks *fdlocks, __u64 offset,
 				continue;
 		}
 		if ((type & server->vals->shared_lock_type) &&
-		    ((server->ops->compare_fids(cfile, cur_cfile) &&
+		    ((!li->pending &&
+		      server->ops->compare_fids(cfile, cur_cfile) &&
 		      may_stack_lock(li, owner, flags, rw_check)) ||
 		     type == li->type))
 			continue;
-		if (rw_check == CIFS_LOCK_OP &&
+		if (!li->pending && rw_check == CIFS_LOCK_OP &&
 		    (flags & FL_OFDLCK) && (li->flags & FL_OFDLCK) &&
 		    li->owner == owner &&
 		    server->ops->compare_fids(cfile, cur_cfile))
@@ -2327,13 +2337,19 @@ cifs_lock_test(struct cifsFileInfo *cfile, __u64 offset, __u64 length,
 	return rc;
 }
 
-static void
-cifs_lock_add(struct cifsFileInfo *cfile, struct cifsLockInfo *lock)
+static void cifs_lock_settle(struct cifsFileInfo *cfile,
+			     struct cifsLockInfo *lock, int rc)
 {
 	struct cifsInodeInfo *cinode = CIFS_I(d_inode(cfile->dentry));
+
 	cifs_down_write(&cinode->lock_sem);
-	list_add_tail(&lock->llist, &cfile->llist->locks);
+	if (rc)
+		list_del(&lock->llist);
+	else
+		lock->pending = false;
 	up_write(&cinode->lock_sem);
+	if (rc)
+		kfree(lock);
 }
 
 /*
@@ -2348,6 +2364,7 @@ cifs_lock_add_if(struct cifsFileInfo *cfile, struct cifsLockInfo *lock,
 {
 	struct cifsLockInfo *conf_lock;
 	struct cifsInodeInfo *cinode = CIFS_I(d_inode(cfile->dentry));
+	unsigned int delay = CIFS_LOCK_RETRY_MIN_MS;
 	bool exist;
 	int rc = 0;
 
@@ -2370,11 +2387,19 @@ cifs_lock_add_if(struct cifsFileInfo *cfile, struct cifsLockInfo *lock,
 		return rc;
 	}
 
-	if (!exist)
+	if (!exist) {
+		lock->pending = true;
+		list_add_tail(&lock->llist, &cfile->llist->locks);
 		rc = 1;
-	else if (!wait)
+	} else if (!wait) {
 		rc = -EACCES;
-	else {
+	} else if (conf_lock->pending) {
+		up_write(&cinode->lock_sem);
+		if (msleep_interruptible(delay))
+			return -ERESTARTSYS;
+		delay = umin(delay * 2, CIFS_LOCK_RETRY_MAX_MS);
+		goto try_again;
+	} else {
 		list_add_tail(&lock->blist, &conf_lock->blist);
 		up_write(&cinode->lock_sem);
 		rc = wait_event_interruptible(lock->block_q,
@@ -2390,6 +2415,61 @@ cifs_lock_add_if(struct cifsFileInfo *cfile, struct cifsLockInfo *lock,
 	return rc;
 }
 
+static int cifs_lock_send(struct cifsFileInfo *cfile,
+			  struct cifsLockInfo *lock, unsigned int xid)
+{
+	struct cifsInodeInfo *cinode = CIFS_I(d_inode(cfile->dentry));
+	struct TCP_Server_Info *server;
+
+	server = tlink_tcon(cfile->tlink)->ses->server;
+	/*
+	 * Windows 7 server can delay breaking lease from read to None
+	 * if we set a byte-range lock on a file - break it explicitly
+	 * before sending the lock to the server to be sure the next
+	 * read won't conflict with non-overlapted locks due to
+	 * pagereading.
+	 */
+	if (!CIFS_CACHE_WRITE(cinode) && CIFS_CACHE_READ(cinode)) {
+		cifs_zap_mapping(&cinode->netfs.inode);
+		cifs_dbg(FYI, "Set no oplock for inode=%p due to mand locks\n",
+			 &cinode->netfs.inode);
+		cifs_reset_oplock(cinode);
+	}
+	return server->ops->mand_lock(xid, cfile, lock->offset, lock->length,
+				      lock->type, 1, 0, false);
+}
+
+static int cifs_lock_wait(struct cifsFileInfo *cfile,
+			  struct cifsLockInfo *lock, unsigned int xid)
+{
+	struct cifsInodeInfo *cinode = CIFS_I(d_inode(cfile->dentry));
+	unsigned int delay = CIFS_LOCK_RETRY_MIN_MS;
+	int rc;
+
+	do {
+		cifs_down_write(&cinode->lock_sem);
+		list_del(&lock->llist);
+		lock->pending = false;
+		up_write(&cinode->lock_sem);
+
+		if (msleep_interruptible(delay)) {
+			kfree(lock);
+			return -ERESTARTSYS;
+		}
+		delay = umin(delay * 2, CIFS_LOCK_RETRY_MAX_MS);
+
+		rc = cifs_lock_add_if(cfile, lock, true, xid);
+		if (rc <= 0) {
+			if (rc)
+				kfree(lock);
+			return rc;
+		}
+		rc = cifs_lock_send(cfile, lock, xid);
+	} while (rc == -EACCES);
+	cifs_lock_settle(cfile, lock, rc);
+	return rc;
+}
+
 #ifdef CONFIG_CIFS_ALLOW_INSECURE_LEGACY
 /*
  * Check if there is another lock that prevents us to set the lock (posix
@@ -2491,7 +2571,7 @@ cifs_push_mandatory_locks(struct cifsFileInfo *cfile)
 		cur = buf;
 		num = 0;
 		list_for_each_entry_safe(li, tmp, &cfile->llist->locks, llist) {
-			if (li->type != types[i])
+			if (li->type != types[i] || li->pending)
 				continue;
 			cur->Pid = cpu_to_le16(li->pid);
 			cur->LengthLow = cpu_to_le32((u32)li->length);
@@ -2870,7 +2950,7 @@ cifs_unlock_range(struct cifsFileInfo *cfile, struct file_lock *flock,
 			    (flock->fl_start + length) <
 			    (li->offset + li->length))
 				continue;
-			if (li->owner != flock->c.flc_owner)
+			if (li->owner != flock->c.flc_owner || li->pending)
 				continue;
 			if (types[i] != li->type)
 				continue;
@@ -2947,7 +3027,6 @@ cifs_setlk(struct file *file, struct file_lock *flock, __u32 type,
 	struct cifsFileInfo *cfile = (struct cifsFileInfo *)file->private_data;
 	struct cifs_tcon *tcon = tlink_tcon(cfile->tlink);
 	struct TCP_Server_Info *server = tcon->ses->server;
-	struct inode *inode = d_inode(cfile->dentry);
 
 #ifdef CONFIG_CIFS_ALLOW_INSECURE_LEGACY
 	if (posix_lck) {
@@ -2988,29 +3067,13 @@ cifs_setlk(struct file *file, struct file_lock *flock, __u32 type,
 		if (!rc)
 			goto out;
 
-		/*
-		 * Windows 7 server can delay breaking lease from read to None
-		 * if we set a byte-range lock on a file - break it explicitly
-		 * before sending the lock to the server to be sure the next
-		 * read won't conflict with non-overlapted locks due to
-		 * pagereading.
-		 */
-		if (!CIFS_CACHE_WRITE(CIFS_I(inode)) &&
-					CIFS_CACHE_READ(CIFS_I(inode))) {
-			cifs_zap_mapping(inode);
-			cifs_dbg(FYI, "Set no oplock for inode=%p due to mand locks\n",
-				 inode);
-			cifs_reset_oplock(CIFS_I(inode));
-		}
-
-		rc = server->ops->mand_lock(xid, cfile, flock->fl_start, length,
-					    type, 1, 0, wait_flag);
-		if (rc) {
-			kfree(lock);
-			return rc;
-		}
-
-		cifs_lock_add(cfile, lock);
+		rc = cifs_lock_send(cfile, lock, xid);
+		if (rc == -EACCES && wait_flag)
+			rc = cifs_lock_wait(cfile, lock, xid);
+		else
+			cifs_lock_settle(cfile, lock, rc);
+		if (rc)
+			return rc == -EPERM ? -EACCES : rc;
 	} else if (unlock)
 		rc = server->ops->mand_unlock_range(cfile, flock, xid);
 
diff --git a/fs/smb/client/smb2file.c b/fs/smb/client/smb2file.c
index 31a327d72d33..12027931c0c8 100644
--- a/fs/smb/client/smb2file.c
+++ b/fs/smb/client/smb2file.c
@@ -329,7 +329,7 @@ smb2_unlock_range(struct cifsFileInfo *cfile, struct file_lock *flock,
 		    (flock->fl_start + length) <
 		    (li->offset + li->length))
 			continue;
-		if (li->owner != flock->c.flc_owner)
+		if (li->owner != flock->c.flc_owner || li->pending)
 			continue;
 		if (cinode->can_cache_brlcks) {
 			/*
@@ -402,6 +402,8 @@ smb2_push_mand_fdlocks(struct cifs_fid_locks *fdlocks, const unsigned int xid,
 	struct cifs_tcon *tcon = tlink_tcon(cfile->tlink);
 
 	list_for_each_entry(li, &fdlocks->locks, llist) {
+		if (li->pending)
+			continue;
 		cur->Length = cpu_to_le64(li->length);
 		cur->Offset = cpu_to_le64(li->offset);
 		cur->Flags = cpu_to_le32(li->type |
diff --git a/fs/smb/client/smb2pdu.c b/fs/smb/client/smb2pdu.c
index 3fad7fef88ce..a95de70d1e5f 100644
--- a/fs/smb/client/smb2pdu.c
+++ b/fs/smb/client/smb2pdu.c
@@ -6489,6 +6489,15 @@ SMB2_QFS_attr(const unsigned int xid, struct cifs_tcon *tcon,
 	return rc;
 }
 
+static bool smb2_lock_conflict(struct smb2_hdr *shdr,
+			       struct smb2_lock_element *buf)
+{
+	if (buf->Flags & cpu_to_le32(SMB2_LOCKFLAG_UNLOCK))
+		return true;
+	return shdr && (shdr->Status == STATUS_LOCK_NOT_GRANTED ||
+			shdr->Status == STATUS_FILE_LOCK_CONFLICT);
+}
+
 int
 smb2_lockv(const unsigned int xid, struct cifs_tcon *tcon,
 	   const __u64 persist_fid, const __u64 volatile_fid, const __u32 pid,
@@ -6501,14 +6510,16 @@ smb2_lockv(const unsigned int xid, struct cifs_tcon *tcon,
 	struct kvec rsp_iov;
 	int resp_buf_type;
 	unsigned int count;
-	int flags = CIFS_NO_RSP_BUF;
+	int flags = 0;
 	unsigned int total_len;
 	struct TCP_Server_Info *server;
 	int retries = 0, cur_sleep = 0;
 
 replay_again:
 	/* reinitialize for possible replay */
-	flags = CIFS_NO_RSP_BUF;
+	flags = 0;
+	rsp_iov = (struct kvec) { };
+	resp_buf_type = CIFS_NO_BUFFER;
 	server = cifs_pick_channel(tcon->ses);
 
 	cifs_dbg(FYI, "smb2_lockv num lock %d\n", num_lock);
@@ -6556,6 +6567,9 @@ smb2_lockv(const unsigned int xid, struct cifs_tcon *tcon,
 			    &rqst, &resp_buf_type, flags,
 			    &rsp_iov);
 	cifs_small_buf_release(req);
+	if (rc == -EACCES && !smb2_lock_conflict(rsp_iov.iov_base, buf))
+		rc = -EPERM;
+	free_rsp_buf(resp_buf_type, rsp_iov.iov_base);
 	if (rc) {
 		cifs_dbg(FYI, "Send error in smb2_lockv = %d\n", rc);
 		cifs_stats_fail_inc(tcon, SMB2_LOCK_HE);
-- 
2.56.1

