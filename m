Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=143.255.12.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797178534;
	b=KGSSFGitQiSm0mcURiaWnWEz2SuL6qbq0A7DYLDmDO2Mt/TB2C+sYF1GCyEP2mE8+PcZ
	 ioIMiDs7cTL4tD/cgWdnp3Z6TvD/MiXg7Vr9ILOUYVLiVVRL2abVuijr27l8TwhW2CyQa
	 YBmSJzsfrpa47xpPOVpsBv/vQbV/lmFDL9TRJbBld/L3izqIPUDfKhXLEQW1hyLOz9x2J
	 eyjq1zDKNQ3SWrS5glBccez1yrlgooH1fpna/6XGqHvoVYmZhqRK4jsn3bbjH/l1VssUW
	 AVLPVhQ1LpT/D0GpkhHU6gSePE0fV7SXfHoSd/6LwqctOGLmu10GBlOE3+0PimS3gKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797178534;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=6YizZxO2VUVOokE8um2+6fKt0f9zO1CNLDTi7tXGRzc=;
	b=2QY0dqUKJd3UQdDHSo2ZdgUajImQ9b1k7RnwKprhrD3M1CwALTnYrqunz4XH8jooRZSA
	 l52TFeVCTfz4roJj84Dv/7xzMjHd1LkEU3HzdKSqI54N0F0SPDDAV/QdX+qyHgUVktiuj
	 wY6FTHw17PQ5kKu9osnemvKczSn4hTHY46xXhFkNf03TMWngQb2f+5mgSFr5ex+q/VR6+
	 cashm4LsGgqUVmTdHfUushYCMmyfEpFmAVqGgCDXOTLCI29sl/3pJ4Gc4ot341k4CaGPf
	 cE6Q+Sa/Ty94Vla+U2nw8szSaXebPvdp3JEnhHXjSElR0MdMf4NUizduIQm9nZxnjwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=manguebit.org;
	spf=pass smtp.mailfrom=manguebit.org;
	dkim=pass header.d=manguebit.org header.i=@manguebit.org header.a=rsa-sha256 header.s=dkim header.b=ey8c9LpR;
	arc=none smtp.remote-ip=143.255.12.172
Received: from mx1.manguebit.org (mx1.manguebit.org [143.255.12.172])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25E1E606A695;
	Sun, 13 Dec 2026 16:15:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25E1E606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=manguebit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=manguebit.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=manguebit.org header.i=@manguebit.org header.a=rsa-sha256 header.s=dkim header.b=ey8c9LpR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=manguebit.org; s=dkim; h=Content-Transfer-Encoding:MIME-Version:References:
	In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Content-Type:Reply-To:
	Content-ID:Content-Description;
	bh=6YizZxO2VUVOokE8um2+6fKt0f9zO1CNLDTi7tXGRzc=; b=ey8c9LpRklk//Gh/ewqFm1pfYq
	nYoQMaX0QBNv+popFJy/Uul0jrhwf5xNmfgir/cyXVG247wRRZ3hxXF493vgUqnCt3rBmR4lAyXfy
	LT8ATIa+za+qfBSv5ZDHnm0/P8KJy1ot0d9jgHZIHAM5iCvTMAiSs2OOATmy8kKMto2qesFVKPqOV
	bBMcNIevrFVsygA5tGEd0KIO+U3dq5J6g4dGa3Pxej9ARI0l6u/1EJMK94wTmqCy4FhePEAQbAlgR
	zWJCejIiMmp5HGeTN7DGOjYA4yzUWwFv08z0wfKGdAE+SdUrj1hHVtFhLSxOomW2gBPKCXwpLBaZj
	Lamhqh5A==;
Received: from pc by mx1.manguebit.org with local (Exim 4.100.1)
	id 1xcmEO-00000000PQo-319t;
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
Subject: [PATCH v5 11/12] smb: client: drop the byte-range lock if the VFS rejects it
Date: Sun, 13 Dec 2026 13:15:19 -0300
Message-ID: <20261213161520.1603884-12-pc@manguebit.org>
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

cifs_setlk() adds the lock to the client's list, and sends it to the
server when brlocks can't be cached, before calling
locks_lock_file_wait().  If the VFS then fails the request, the entry
and the server lock are left behind and block every later overlapping
lock.

Remove the entry, wake its waiters and unlock the range on the server
when locks_lock_file_wait() fails.  Identify the entry by a unique id,
as it may be freed and its memory reused meanwhile.  Unlock from a
worker, as a signal pending on the task could fail the request, and wait
for it unless the task is killed.  Mark the entry as pending meanwhile,
so that lock_sem isn't held across the request.

Record in each lock the generation of the open it was granted or pushed
through, bumping it when a reopen gets a new open on the server rather
than reconnecting the durable one, so that the unlock only goes out when
the lock is held by the current open.  Send locks, pushed locks and the
unlock under fh_mutex, so that a reopen can't change the handle
meanwhile, and reopen the handle if it was invalidated or the server
reports it closed.  This serialises the lock requests of an open file,
which no longer wait for a conflicting lock on the server but may wait
for a reconnect, and has a reopen that only tries the mutex back off
meanwhile.  Don't push the locks of an invalid handle, nor wait for its
mutex, as its reopen may be waiting for the oplock break that pushes
them.  Don't unlock the range if the handle holds a lock of another type
on it, which the server could release instead.

If the lock can't be released, keep it, but only let it conflict while
the current open holds it and its handle is valid, and don't push it
again.  Let its owner unlock it, or take it again without asking the
server.  Have waiters poll for it to go away, as a reopen drops it
without waking them.  Drop it if the server reports the range as not
locked, mapping STATUS_RANGE_NOT_LOCKED to -ENOLCK as SMB1 does to tell
it from other failures, or once the open that held it is gone, so that
it doesn't keep read oplocks from being used.  An unlock of a range the
server doesn't have thus returns -ENOLCK rather than -EIO now.

Fixes: 00b8c95b6807 ("cifs: potential missing check for posix_lock_file_wait")
Cc: stable@vger.kernel.org
Signed-off-by: Paulo Alcantara <pc@manguebit.org>
---
 fs/smb/client/cifsglob.h   |  10 ++
 fs/smb/client/cifsproto.h  |   1 +
 fs/smb/client/file.c       | 293 ++++++++++++++++++++++++++++++++++---
 fs/smb/client/smb2file.c   |  40 +++--
 fs/smb/common/smb2status.h |   2 +-
 5 files changed, 313 insertions(+), 33 deletions(-)

diff --git a/fs/smb/client/cifsglob.h b/fs/smb/client/cifsglob.h
index 26fc5cf39461..f73d2d7f81ba 100644
--- a/fs/smb/client/cifsglob.h
+++ b/fs/smb/client/cifsglob.h
@@ -1387,11 +1387,14 @@ struct cifsLockInfo {
 	wait_queue_head_t block_q;
 	__u64 offset;
 	__u64 length;
+	u64 id;
 	fl_owner_t owner;
 	__u32 pid;
 	__u16 type;
 	__u16 flags;
+	unsigned int epoch;
 	bool pending;
+	bool rejected;
 };
 
 /*
@@ -1481,6 +1484,7 @@ struct cifsFileInfo {
 	spinlock_t file_info_lock; /* protects four flag/count fields above */
 	struct mutex fh_mutex; /* prevents reopen race after dead ses*/
 	unsigned int reopens;
+	unsigned int lock_epoch;
 	bool reopen_fresh; /* durable handle gone: reopen opens afresh */
 	bool reopen_replay; /* reopen replays its last create */
 	int reopen_access; /* desired access of that create */
@@ -1493,6 +1497,12 @@ struct cifsFileInfo {
 	char *symlink_target;
 };
 
+static inline bool cifs_lock_held(struct cifsFileInfo *cfile,
+				  struct cifsLockInfo *li)
+{
+	return READ_ONCE(li->epoch) == READ_ONCE(cfile->lock_epoch);
+}
+
 struct cifs_io_parms {
 	__u16 netfid;
 	__u64 persistent_fid;	/* persist file id for smb2 */
diff --git a/fs/smb/client/cifsproto.h b/fs/smb/client/cifsproto.h
index df5837ace319..0eee255bc164 100644
--- a/fs/smb/client/cifsproto.h
+++ b/fs/smb/client/cifsproto.h
@@ -171,6 +171,7 @@ void cifs_done_oplock_break(struct cifsInodeInfo *cinode);
 int cifs_unlock_range(struct cifsFileInfo *cfile, struct file_lock *flock,
 		      unsigned int xid);
 int cifs_push_mandatory_locks(struct cifsFileInfo *cfile);
+bool cifs_fh_lock_valid(struct cifsFileInfo *cfile);
 
 void cifs_down_write(struct rw_semaphore *sem);
 struct cifsFileInfo *cifs_new_fileinfo(struct cifs_fid *fid, struct file *file,
diff --git a/fs/smb/client/file.c b/fs/smb/client/file.c
index 14e1ece93614..d842e26e9a1b 100644
--- a/fs/smb/client/file.c
+++ b/fs/smb/client/file.c
@@ -1130,6 +1130,17 @@ static int cifs_nt_open(const char *full_path, struct inode *inode, struct cifs_
 	return rc;
 }
 
+static bool fid_has_mand_locks(struct cifs_fid_locks *fdlocks)
+{
+	struct cifsLockInfo *li;
+
+	list_for_each_entry(li, &fdlocks->locks, llist) {
+		if (!li->rejected || cifs_lock_held(fdlocks->cfile, li))
+			return true;
+	}
+	return false;
+}
+
 static bool
 cifs_has_mand_locks(struct cifsInodeInfo *cinode)
 {
@@ -1138,7 +1149,7 @@ cifs_has_mand_locks(struct cifsInodeInfo *cinode)
 
 	down_read(&cinode->lock_sem);
 	list_for_each_entry(cur, &cinode->llist, llist) {
-		if (!list_empty(&cur->locks)) {
+		if (fid_has_mand_locks(cur)) {
 			has_locks = true;
 			break;
 		}
@@ -1207,6 +1218,7 @@ struct cifsFileInfo *cifs_new_fileinfo(struct cifs_fid *fid, struct file *file,
 	INIT_DELAYED_WORK(&cfile->deferred, smb2_deferred_work_close);
 	mutex_init(&cfile->fh_mutex);
 	spin_lock_init(&cfile->file_info_lock);
+	cfile->lock_epoch = 1;
 
 	/*
 	 * If the server returned a read oplock and we have mandatory brlocks,
@@ -1951,6 +1963,8 @@ cifs_reopen_file(struct cifsFileInfo *cfile, bool can_flush, unsigned int flags)
 #endif /* CONFIG_CIFS_ALLOW_INSECURE_LEGACY */
 	/* pairs with smp_load_acquire() in __cifs_issue_write() */
 	smp_store_release(&cfile->reopens, cfile->reopens + 1);
+	if (oparms.reconnect)
+		WRITE_ONCE(cfile->lock_epoch, cfile->lock_epoch + 1);
 	cfile->invalidHandle = false;
 	mutex_unlock(&cfile->fh_mutex);
 	cinode = CIFS_I(inode);
@@ -2184,6 +2198,8 @@ int cifs_closedir(struct inode *inode, struct file *file)
 	return rc;
 }
 
+static atomic64_t lock_id_seq = ATOMIC64_INIT(0);
+
 static struct cifsLockInfo *
 cifs_lock_init(__u64 offset, __u64 length, __u8 type, __u16 flags,
 	       fl_owner_t owner)
@@ -2197,8 +2213,11 @@ cifs_lock_init(__u64 offset, __u64 length, __u8 type, __u16 flags,
 	lock->type = type;
 	lock->pid = current->tgid;
 	lock->owner = owner;
+	lock->id = atomic64_inc_return(&lock_id_seq);
 	lock->flags = flags;
 	lock->pending = false;
+	lock->epoch = 0;
+	lock->rejected = false;
 	INIT_LIST_HEAD(&lock->blist);
 	init_waitqueue_head(&lock->block_q);
 	return lock;
@@ -2245,6 +2264,9 @@ cifs_find_fid_lock_conflict(struct cifs_fid_locks *fdlocks, __u64 offset,
 		if (offset + length <= li->offset ||
 		    offset >= li->offset + li->length)
 			continue;
+		if (li->rejected && (READ_ONCE(cur_cfile->invalidHandle) ||
+				     !cifs_lock_held(cur_cfile, li)))
+			continue;
 		if (li->pending && rw_check != CIFS_LOCK_OP)
 			continue;
 		if (li->pending &&
@@ -2338,20 +2360,48 @@ cifs_lock_test(struct cifsFileInfo *cfile, __u64 offset, __u64 length,
 }
 
 static void cifs_lock_settle(struct cifsFileInfo *cfile,
-			     struct cifsLockInfo *lock, int rc)
+			     struct cifsLockInfo *lock, int rc,
+			     unsigned int epoch)
 {
 	struct cifsInodeInfo *cinode = CIFS_I(d_inode(cfile->dentry));
 
 	cifs_down_write(&cinode->lock_sem);
-	if (rc)
+	if (rc) {
 		list_del(&lock->llist);
-	else
+	} else {
 		lock->pending = false;
+		lock->epoch = epoch;
+	}
 	up_write(&cinode->lock_sem);
 	if (rc)
 		kfree(lock);
 }
 
+static struct cifsLockInfo *cifs_lock_find_rejected(struct cifsFileInfo *cfile,
+						    struct cifsLockInfo *lock)
+{
+	struct cifsLockInfo *li, *tmp;
+
+	list_for_each_entry_safe(li, tmp, &cfile->llist->locks, llist) {
+		if (!li->rejected)
+			continue;
+		if (!cifs_lock_held(cfile, li)) {
+			list_del(&li->llist);
+			cifs_del_lock_waiters(li);
+			kfree(li);
+			continue;
+		}
+		if (!READ_ONCE(cfile->invalidHandle) &&
+		    li->owner == lock->owner &&
+		    !((li->flags ^ lock->flags) &
+		      (FL_POSIX | FL_FLOCK | FL_OFDLCK)) &&
+		    li->offset == lock->offset &&
+		    li->length == lock->length && li->type == lock->type)
+			return li;
+	}
+	return NULL;
+}
+
 /*
  * Set the byte-range lock (mandatory style). Returns:
  * 1) 0, if we set the lock and don't need to request to the server;
@@ -2362,9 +2412,9 @@ static int
 cifs_lock_add_if(struct cifsFileInfo *cfile, struct cifsLockInfo *lock,
 		 bool wait, unsigned int xid)
 {
-	struct cifsLockInfo *conf_lock;
 	struct cifsInodeInfo *cinode = CIFS_I(d_inode(cfile->dentry));
 	unsigned int delay = CIFS_LOCK_RETRY_MIN_MS;
+	struct cifsLockInfo *conf_lock, *old;
 	bool exist;
 	int rc = 0;
 
@@ -2372,6 +2422,17 @@ cifs_lock_add_if(struct cifsFileInfo *cfile, struct cifsLockInfo *lock,
 	exist = false;
 	cifs_down_write(&cinode->lock_sem);
 
+	old = cifs_lock_find_rejected(cfile, lock);
+	if (old) {
+		lock->pid = old->pid;
+		lock->epoch = old->epoch;
+		list_replace(&old->llist, &lock->llist);
+		cifs_del_lock_waiters(old);
+		up_write(&cinode->lock_sem);
+		kfree(old);
+		return 0;
+	}
+
 	exist = cifs_find_lock_conflict(cfile, lock->offset, lock->length,
 					lock->type, lock->flags, lock->owner,
 					&conf_lock, CIFS_LOCK_OP);
@@ -2393,7 +2454,7 @@ cifs_lock_add_if(struct cifsFileInfo *cfile, struct cifsLockInfo *lock,
 		rc = 1;
 	} else if (!wait) {
 		rc = -EACCES;
-	} else if (conf_lock->pending) {
+	} else if (conf_lock->pending || conf_lock->rejected) {
 		up_write(&cinode->lock_sem);
 		if (msleep_interruptible(delay))
 			return -ERESTARTSYS;
@@ -2416,7 +2477,8 @@ cifs_lock_add_if(struct cifsFileInfo *cfile, struct cifsLockInfo *lock,
 }
 
 static int cifs_lock_send(struct cifsFileInfo *cfile,
-			  struct cifsLockInfo *lock, unsigned int xid)
+			  struct cifsLockInfo *lock, unsigned int xid,
+			  unsigned int *epoch)
 {
 	struct cifsInodeInfo *cinode = CIFS_I(d_inode(cfile->dentry));
 	struct TCP_Server_Info *server;
@@ -2435,6 +2497,8 @@ static int cifs_lock_send(struct cifsFileInfo *cfile,
 			 &cinode->netfs.inode);
 		cifs_reset_oplock(cinode);
 	}
+	guard(mutex)(&cfile->fh_mutex);
+	*epoch = cfile->lock_epoch;
 	return server->ops->mand_lock(xid, cfile, lock->offset, lock->length,
 				      lock->type, 1, 0, false);
 }
@@ -2444,6 +2508,7 @@ static int cifs_lock_wait(struct cifsFileInfo *cfile,
 {
 	struct cifsInodeInfo *cinode = CIFS_I(d_inode(cfile->dentry));
 	unsigned int delay = CIFS_LOCK_RETRY_MIN_MS;
+	unsigned int epoch;
 	int rc;
 
 	do {
@@ -2464,12 +2529,173 @@ static int cifs_lock_wait(struct cifsFileInfo *cfile,
 				kfree(lock);
 			return rc;
 		}
-		rc = cifs_lock_send(cfile, lock, xid);
+		rc = cifs_lock_send(cfile, lock, xid, &epoch);
 	} while (rc == -EACCES);
-	cifs_lock_settle(cfile, lock, rc);
+	cifs_lock_settle(cfile, lock, rc, epoch);
 	return rc;
 }
 
+struct cifs_lock_undo {
+	struct work_struct	work;
+	struct completion	done;
+	struct cifsFileInfo	*cfile;
+	refcount_t		ref;
+	u64			id;
+};
+
+static bool lock_range_stacked(struct cifsFileInfo *cfile,
+			       struct cifsLockInfo *lock)
+{
+	struct cifsLockInfo *li;
+
+	list_for_each_entry(li, &cfile->llist->locks, llist) {
+		if (li == lock || li->type == lock->type)
+			continue;
+		if (!cifs_lock_held(cfile, li) &&
+		    (!li->pending || li->rejected))
+			continue;
+		if (li->offset == lock->offset && li->length == lock->length)
+			return true;
+	}
+	return false;
+}
+
+static int cifs_lock_undo_unlock(struct cifsFileInfo *cfile,
+				 struct cifsLockInfo *li, unsigned int xid)
+{
+	struct cifs_tcon *tcon = tlink_tcon(cfile->tlink);
+	struct TCP_Server_Info *server;
+
+	server = tcon->ses->server;
+#ifdef CONFIG_CIFS_ALLOW_INSECURE_LEGACY
+	if (is_smb1(server)) {
+		return CIFSSMBLock(xid, tcon, cfile->fid.netfid, li->pid,
+				   li->length, li->offset, 1, 0, (__u8)li->type,
+				   false, 0);
+	}
+#endif /* CONFIG_CIFS_ALLOW_INSECURE_LEGACY */
+	return server->ops->mand_lock(xid, cfile, li->offset, li->length,
+				      li->type, 0, 1, false);
+}
+
+static struct cifsLockInfo *cifs_lock_find(struct cifsFileInfo *cfile, u64 id)
+{
+	struct cifsLockInfo *li;
+
+	list_for_each_entry(li, &cfile->llist->locks, llist) {
+		if (li->id == id)
+			return li;
+	}
+	return NULL;
+}
+
+bool cifs_fh_lock_valid(struct cifsFileInfo *cfile)
+{
+	while (!mutex_trylock(&cfile->fh_mutex)) {
+		if (READ_ONCE(cfile->invalidHandle))
+			return false;
+		msleep(20);
+	}
+	if (!READ_ONCE(cfile->invalidHandle))
+		return true;
+	mutex_unlock(&cfile->fh_mutex);
+	return false;
+}
+
+static int cifs_lock_release(struct cifsFileInfo *cfile,
+			     struct cifsLockInfo *li, unsigned int xid)
+{
+	int rc = -EAGAIN;
+
+	for (int i = 0; i < 2; i++) {
+		if (i && cifs_reopen_file(cfile, false, CIFS_REOPEN_NOWAIT))
+			break;
+		guard(mutex)(&cfile->fh_mutex);
+		if (READ_ONCE(cfile->invalidHandle))
+			continue;
+		if (!cifs_lock_held(cfile, li))
+			return 0;
+		rc = cifs_lock_undo_unlock(cfile, li, xid);
+		if (rc == -EBADF)
+			WRITE_ONCE(cfile->invalidHandle, true);
+		if (!rc || !READ_ONCE(cfile->invalidHandle))
+			break;
+	}
+	return rc;
+}
+
+static void cifs_lock_remove(struct cifsFileInfo *cfile, u64 id)
+{
+	struct cifsInodeInfo *cinode = CIFS_I(d_inode(cfile->dentry));
+	struct cifsLockInfo *li;
+	unsigned int xid;
+	int rc = 0;
+
+	xid = get_xid();
+	cifs_down_write(&cinode->lock_sem);
+	li = cifs_lock_find(cfile, id);
+	if (li && cifs_lock_held(cfile, li)) {
+		if (lock_range_stacked(cfile, li)) {
+			rc = -EBUSY;
+		} else {
+			li->pending = true;
+			up_write(&cinode->lock_sem);
+			rc = cifs_lock_release(cfile, li, xid);
+			cifs_down_write(&cinode->lock_sem);
+		}
+	}
+	if (li && rc && rc != -ENOLCK && cifs_lock_held(cfile, li)) {
+		li->pending = false;
+		li->rejected = true;
+		cifs_del_lock_waiters(li);
+	} else if (li) {
+		list_del(&li->llist);
+		cifs_del_lock_waiters(li);
+		kfree(li);
+	}
+	up_write(&cinode->lock_sem);
+	free_xid(xid);
+}
+
+static void cifs_lock_undo_put(struct cifs_lock_undo *undo)
+{
+	if (refcount_dec_and_test(&undo->ref))
+		kfree(undo);
+}
+
+static void cifs_lock_undo_work(struct work_struct *work)
+{
+	struct cifs_lock_undo *undo;
+
+	undo = container_of(work, struct cifs_lock_undo, work);
+	cifs_lock_remove(undo->cfile, undo->id);
+	_cifsFileInfo_put(undo->cfile, false, true);
+	complete(&undo->done);
+	cifs_lock_undo_put(undo);
+}
+
+static void cifs_lock_undo(struct cifsFileInfo *cfile, u64 id)
+{
+	struct cifs_lock_undo *undo;
+
+	undo = kmalloc_obj(*undo);
+	if (!undo) {
+		cifs_lock_remove(cfile, id);
+		return;
+	}
+	*undo = (struct cifs_lock_undo) {
+		.cfile	= cifsFileInfo_get(cfile),
+		.id	= id,
+	};
+	INIT_WORK(&undo->work, cifs_lock_undo_work);
+	init_completion(&undo->done);
+	refcount_set(&undo->ref, 2);
+	queue_work(cifsoplockd_wq, &undo->work);
+	wait_for_completion_state(&undo->done,
+				  TASK_KILLABLE | TASK_FREEZABLE);
+	cifs_lock_undo_put(undo);
+}
+
 #ifdef CONFIG_CIFS_ALLOW_INSECURE_LEGACY
 /*
  * Check if there is another lock that prevents us to set the lock (posix
@@ -2527,12 +2753,32 @@ cifs_posix_lock_set(struct file *file, struct file_lock *flock)
 	return rc;
 }
 
+static int cifs_push_lockv(struct cifsFileInfo *cfile, struct cifsLockInfo *li,
+			   int type, unsigned int num, LOCKING_ANDX_RANGE *buf,
+			   unsigned int xid)
+{
+	struct cifs_tcon *tcon = tlink_tcon(cfile->tlink);
+	int rc;
+
+	if (!cifs_fh_lock_valid(cfile))
+		return -EBADF;
+	rc = cifs_lockv(xid, tcon, cfile->fid.netfid, (__u8)type, 0, num, buf);
+	for (; !rc && num; li = list_prev_entry(li, llist)) {
+		if (li->type != type || li->pending || li->rejected)
+			continue;
+		WRITE_ONCE(li->epoch, cfile->lock_epoch);
+		num--;
+	}
+	mutex_unlock(&cfile->fh_mutex);
+	return rc;
+}
+
 int
 cifs_push_mandatory_locks(struct cifsFileInfo *cfile)
 {
 	unsigned int xid;
 	int rc = 0, stored_rc;
-	struct cifsLockInfo *li, *tmp;
+	struct cifsLockInfo *li, *tmp, *last;
 	struct cifs_tcon *tcon;
 	unsigned int num, max_num, max_buf;
 	LOCKING_ANDX_RANGE *buf, *cur;
@@ -2571,18 +2817,19 @@ cifs_push_mandatory_locks(struct cifsFileInfo *cfile)
 		cur = buf;
 		num = 0;
 		list_for_each_entry_safe(li, tmp, &cfile->llist->locks, llist) {
-			if (li->type != types[i] || li->pending)
+			if (li->type != types[i] || li->pending ||
+			    li->rejected)
 				continue;
+			last = li;
 			cur->Pid = cpu_to_le16(li->pid);
 			cur->LengthLow = cpu_to_le32((u32)li->length);
 			cur->LengthHigh = cpu_to_le32((u32)(li->length>>32));
 			cur->OffsetLow = cpu_to_le32((u32)li->offset);
 			cur->OffsetHigh = cpu_to_le32((u32)(li->offset>>32));
 			if (++num == max_num) {
-				stored_rc = cifs_lockv(xid, tcon,
-						       cfile->fid.netfid,
-						       (__u8)li->type, 0, num,
-						       buf);
+				stored_rc = cifs_push_lockv(cfile, last,
+							    types[i], num, buf,
+							    xid);
 				if (stored_rc)
 					rc = stored_rc;
 				cur = buf;
@@ -2592,8 +2839,8 @@ cifs_push_mandatory_locks(struct cifsFileInfo *cfile)
 		}
 
 		if (num) {
-			stored_rc = cifs_lockv(xid, tcon, cfile->fid.netfid,
-					       (__u8)types[i], 0, num, buf);
+			stored_rc = cifs_push_lockv(cfile, last, types[i], num,
+						    buf, xid);
 			if (stored_rc)
 				rc = stored_rc;
 		}
@@ -2954,7 +3201,8 @@ cifs_unlock_range(struct cifsFileInfo *cfile, struct file_lock *flock,
 				continue;
 			if (types[i] != li->type)
 				continue;
-			if (cinode->can_cache_brlcks) {
+			if (cinode->can_cache_brlcks ||
+			    (li->rejected && !cifs_lock_held(cfile, li))) {
 				/*
 				 * We can cache brlock requests - simply remove
 				 * a lock from the file's list.
@@ -3027,6 +3275,7 @@ cifs_setlk(struct file *file, struct file_lock *flock, __u32 type,
 	struct cifsFileInfo *cfile = (struct cifsFileInfo *)file->private_data;
 	struct cifs_tcon *tcon = tlink_tcon(cfile->tlink);
 	struct TCP_Server_Info *server = tcon->ses->server;
+	u64 lock_id = 0;
 
 #ifdef CONFIG_CIFS_ALLOW_INSECURE_LEGACY
 	if (posix_lck) {
@@ -3053,11 +3302,13 @@ cifs_setlk(struct file *file, struct file_lock *flock, __u32 type,
 #endif /* CONFIG_CIFS_ALLOW_INSECURE_LEGACY */
 	if (lock) {
 		struct cifsLockInfo *lock;
+		unsigned int epoch;
 
 		lock = cifs_lock_init(flock->fl_start, length, type,
 				      flock->c.flc_flags, flock->c.flc_owner);
 		if (!lock)
 			return -ENOMEM;
+		lock_id = lock->id;
 
 		rc = cifs_lock_add_if(cfile, lock, wait_flag, xid);
 		if (rc < 0) {
@@ -3067,11 +3318,11 @@ cifs_setlk(struct file *file, struct file_lock *flock, __u32 type,
 		if (!rc)
 			goto out;
 
-		rc = cifs_lock_send(cfile, lock, xid);
+		rc = cifs_lock_send(cfile, lock, xid, &epoch);
 		if (rc == -EACCES && wait_flag)
 			rc = cifs_lock_wait(cfile, lock, xid);
 		else
-			cifs_lock_settle(cfile, lock, rc);
+			cifs_lock_settle(cfile, lock, rc, epoch);
 		if (rc)
 			return rc == -EPERM ? -EACCES : rc;
 	} else if (unlock)
@@ -3091,6 +3342,8 @@ cifs_setlk(struct file *file, struct file_lock *flock, __u32 type,
 				return rc;
 		}
 		rc = locks_lock_file_wait(file, flock);
+		if (rc && lock_id)
+			cifs_lock_undo(cfile, lock_id);
 	}
 	return rc;
 }
diff --git a/fs/smb/client/smb2file.c b/fs/smb/client/smb2file.c
index 12027931c0c8..bf331b54952e 100644
--- a/fs/smb/client/smb2file.c
+++ b/fs/smb/client/smb2file.c
@@ -331,7 +331,8 @@ smb2_unlock_range(struct cifsFileInfo *cfile, struct file_lock *flock,
 			continue;
 		if (li->owner != flock->c.flc_owner || li->pending)
 			continue;
-		if (cinode->can_cache_brlcks) {
+		if (cinode->can_cache_brlcks ||
+		    (li->rejected && !cifs_lock_held(cfile, li))) {
 			/*
 			 * We can cache brlock requests - simply remove a lock
 			 * from the file's list.
@@ -390,29 +391,47 @@ smb2_unlock_range(struct cifsFileInfo *cfile, struct file_lock *flock,
 	return rc;
 }
 
+static int smb2_push_lockv(struct cifsFileInfo *cfile, struct cifsLockInfo *li,
+			   unsigned int num, struct smb2_lock_element *buf,
+			   const unsigned int xid)
+{
+	struct cifs_tcon *tcon = tlink_tcon(cfile->tlink);
+	int rc;
+
+	if (!cifs_fh_lock_valid(cfile))
+		return -EBADF;
+	rc = smb2_lockv(xid, tcon, cfile->fid.persistent_fid,
+			cfile->fid.volatile_fid, current->tgid, num, buf);
+	for (; !rc && num; li = list_prev_entry(li, llist)) {
+		if (li->pending || li->rejected)
+			continue;
+		WRITE_ONCE(li->epoch, cfile->lock_epoch);
+		num--;
+	}
+	mutex_unlock(&cfile->fh_mutex);
+	return rc;
+}
+
 static int
 smb2_push_mand_fdlocks(struct cifs_fid_locks *fdlocks, const unsigned int xid,
 		       struct smb2_lock_element *buf, unsigned int max_num)
 {
 	int rc = 0, stored_rc;
 	struct cifsFileInfo *cfile = fdlocks->cfile;
-	struct cifsLockInfo *li;
+	struct cifsLockInfo *li, *last;
 	unsigned int num = 0;
 	struct smb2_lock_element *cur = buf;
-	struct cifs_tcon *tcon = tlink_tcon(cfile->tlink);
 
 	list_for_each_entry(li, &fdlocks->locks, llist) {
-		if (li->pending)
+		if (li->pending || li->rejected)
 			continue;
+		last = li;
 		cur->Length = cpu_to_le64(li->length);
 		cur->Offset = cpu_to_le64(li->offset);
 		cur->Flags = cpu_to_le32(li->type |
 						SMB2_LOCKFLAG_FAIL_IMMEDIATELY);
 		if (++num == max_num) {
-			stored_rc = smb2_lockv(xid, tcon,
-					       cfile->fid.persistent_fid,
-					       cfile->fid.volatile_fid,
-					       current->tgid, num, buf);
+			stored_rc = smb2_push_lockv(cfile, last, num, buf, xid);
 			if (stored_rc)
 				rc = stored_rc;
 			cur = buf;
@@ -421,10 +440,7 @@ smb2_push_mand_fdlocks(struct cifs_fid_locks *fdlocks, const unsigned int xid,
 			cur++;
 	}
 	if (num) {
-		stored_rc = smb2_lockv(xid, tcon,
-				       cfile->fid.persistent_fid,
-				       cfile->fid.volatile_fid,
-				       current->tgid, num, buf);
+		stored_rc = smb2_push_lockv(cfile, last, num, buf, xid);
 		if (stored_rc)
 			rc = stored_rc;
 	}
diff --git a/fs/smb/common/smb2status.h b/fs/smb/common/smb2status.h
index 2989c3a5cb67..8b5b60254f1d 100644
--- a/fs/smb/common/smb2status.h
+++ b/fs/smb/common/smb2status.h
@@ -356,7 +356,7 @@ struct ntstatus {
 #define STATUS_INVALID_IMAGE_FORMAT		cpu_to_le32(0xC000007B) // -EIO
 #define STATUS_NO_TOKEN				cpu_to_le32(0xC000007C) // -EIO
 #define STATUS_BAD_INHERITANCE_ACL		cpu_to_le32(0xC000007D) // -EIO
-#define STATUS_RANGE_NOT_LOCKED			cpu_to_le32(0xC000007E) // -EIO
+#define STATUS_RANGE_NOT_LOCKED			cpu_to_le32(0xC000007E) // -ENOLCK
 #define STATUS_DISK_FULL			cpu_to_le32(0xC000007F) // -ENOSPC
 #define STATUS_SERVER_DISABLED			cpu_to_le32(0xC0000080) // -EIO
 #define STATUS_SERVER_NOT_DISABLED		cpu_to_le32(0xC0000081) // -EIO
-- 
2.56.1

