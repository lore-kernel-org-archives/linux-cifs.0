Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=143.255.12.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797087978;
	b=VDlHdafMdN/0NmH264JG371KWPObQzqF2J6novZxWOYoLu0ggZkP3r2TyhM6CACFe73U
	 koHceopOizN+ky6bEEgzZyAoL5WmG4r8Tuc8PN+E3ioP7hM+HJ5rhTvo6Np8zWz/gZaOb
	 tNeVlT7y+RIW1AdAHKhIqyNvS/X0hRdMMV++cATS55s0x0JIOw8ECgg6BMAQ12UaATZQB
	 2AVZTgG3tovhDdX9ImMMzWQYORaKgphnJqDP44UcZ2fU8U9kDTfhao5tQS9kTdkp6hMrd
	 AvRJO6zGXiPK3QTuQHUEGggiznZn7nf/81x+gghWSDUPmwZw0bIz1SrMo7UXXEQvOzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797087978;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=IxvFgbP1wik/EjF3qinzS/sSZkvUkxYbOBp4rDz0FA0=;
	b=eaT2aWIGTfEWWagTZuPG6zhxlEfVQGiEg6o7sunBvN0wvfbUI3mvfjtuy2/xtWNAq2WC
	 ZYMZVBQxJemFKOASEgAjJUpM1IVCmvFLHKexwOkOJEmmb9Bu0JpZG/rBYNT+sI4ZbzjoE
	 0F8Q/gwycdnCOQB8+mAmVSAaHt7w1sT9UhExD5w7zPQaMGGj6uxNaDhMXS+NrW7+7aMzB
	 k0wupBnzGtezoYVtXvRyIdeTC7zCw9NwKYqPJS/uD9TIXZgtHrL3tZyvUMn87nYPxmqtM
	 cDnZvF5U6ag6N8H52+iuUpet8Xy8vnGQAsmwRWD5hbGvsy75BQ27muW0/Cu5gyuOziA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=manguebit.org;
	spf=pass smtp.mailfrom=manguebit.org;
	dkim=pass header.d=manguebit.org header.i=@manguebit.org header.a=rsa-sha256 header.s=dkim header.b=9O4oea3k;
	arc=none smtp.remote-ip=143.255.12.172
Received: from mx1.manguebit.org (mx1.manguebit.org [143.255.12.172])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10F2A606A330;
	Sat, 12 Dec 2026 15:06:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10F2A606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=manguebit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=manguebit.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=manguebit.org header.i=@manguebit.org header.a=rsa-sha256 header.s=dkim header.b=9O4oea3k
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=manguebit.org; s=dkim; h=Content-Transfer-Encoding:MIME-Version:References:
	In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Content-Type:Reply-To:
	Content-ID:Content-Description;
	bh=IxvFgbP1wik/EjF3qinzS/sSZkvUkxYbOBp4rDz0FA0=; b=9O4oea3k3DHW3bs0+1+GLSeUHk
	M8Bk2sjPUcheCeZOVfvnjDO/yUCxROJzklzNeuOAY1EagjMQQl9jkNeR+kl7cFIUJSDAIwMlmGSAh
	uayCqPEofdvocS4ETBMmDHlG8RTLhmohE3UyjvmsDlVoAGyrbur0xZYbE2kn/e/oc3b5v13wX23iy
	mK2BhQ9NpjilCpoBbdV35m5yOeZWM0IkhS6TXADcDcNHjmmnZ1/1YMNDfggzYexSj2A+vIwNk4AT6
	zOhxcC3gISoghhWxyWNImDtIGGeFk1RlMxLPO4jjS1wsHkoRWcDp2zXBwuPfvVmSWcRM4EKejPFjw
	qfsdJc8g==;
Received: from pc by mx1.manguebit.org with local (Exim 4.100.1)
	id 1xcOfu-00000000KxG-2Vvf;
	Sat, 12 Dec 2026 12:06:14 -0300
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
Subject: [PATCH v4 11/12] smb: client: drop the byte-range lock if the VFS rejects it
Date: Sat, 12 Dec 2026 12:06:09 -0300
Message-ID: <20261212150610.1422288-12-pc@manguebit.org>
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
the lock is held by the current open.  Send both the lock and the unlock
under fh_mutex, so that a reopen can't change the handle meanwhile, and
reopen the handle if it was invalidated or the server reports it closed.
Don't unlock the range if the handle holds a lock of another type on it,
which the server could release instead.

If the lock can't be released, keep it, but only let it conflict while
the current open holds it, and don't push it again.  Let its owner
unlock it, or take it again without asking the server.  Have waiters
poll for it to go away, as a reopen drops it without waking them.  Drop
it if the server reports the range as not locked.

Fixes: 00b8c95b6807 ("cifs: potential missing check for posix_lock_file_wait")
Cc: stable@vger.kernel.org
Signed-off-by: Paulo Alcantara <pc@manguebit.org>
---
 fs/smb/client/cifsglob.h |  10 ++
 fs/smb/client/file.c     | 262 ++++++++++++++++++++++++++++++++++++---
 fs/smb/client/smb2file.c |  25 +++-
 3 files changed, 279 insertions(+), 18 deletions(-)

diff --git a/fs/smb/client/cifsglob.h b/fs/smb/client/cifsglob.h
index ff4ee5c2af32..d489ad622786 100644
--- a/fs/smb/client/cifsglob.h
+++ b/fs/smb/client/cifsglob.h
@@ -1385,11 +1385,14 @@ struct cifsLockInfo {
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
@@ -1479,6 +1482,7 @@ struct cifsFileInfo {
 	spinlock_t file_info_lock; /* protects four flag/count fields above */
 	struct mutex fh_mutex; /* prevents reopen race after dead ses*/
 	unsigned int reopens;
+	unsigned int lock_epoch;
 	bool reopen_fresh; /* durable handle gone: reopen opens afresh */
 	bool reopen_replay; /* reopen replays its last create */
 	int reopen_access; /* desired access of that create */
@@ -1491,6 +1495,12 @@ struct cifsFileInfo {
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
diff --git a/fs/smb/client/file.c b/fs/smb/client/file.c
index 9122ade0c707..1e26c19b5961 100644
--- a/fs/smb/client/file.c
+++ b/fs/smb/client/file.c
@@ -1209,6 +1209,7 @@ struct cifsFileInfo *cifs_new_fileinfo(struct cifs_fid *fid, struct file *file,
 	INIT_DELAYED_WORK(&cfile->deferred, smb2_deferred_work_close);
 	mutex_init(&cfile->fh_mutex);
 	spin_lock_init(&cfile->file_info_lock);
+	cfile->lock_epoch = 1;
 
 	/*
 	 * If the server returned a read oplock and we have mandatory brlocks,
@@ -1953,6 +1954,8 @@ cifs_reopen_file(struct cifsFileInfo *cfile, bool can_flush, unsigned int flags)
 #endif /* CONFIG_CIFS_ALLOW_INSECURE_LEGACY */
 	/* pairs with smp_load_acquire() in __cifs_issue_write() */
 	smp_store_release(&cfile->reopens, cfile->reopens + 1);
+	if (oparms.reconnect)
+		WRITE_ONCE(cfile->lock_epoch, cfile->lock_epoch + 1);
 	cfile->invalidHandle = false;
 	mutex_unlock(&cfile->fh_mutex);
 	cinode = CIFS_I(inode);
@@ -2186,6 +2189,8 @@ int cifs_closedir(struct inode *inode, struct file *file)
 	return rc;
 }
 
+static atomic64_t lock_id_seq = ATOMIC64_INIT(0);
+
 static struct cifsLockInfo *
 cifs_lock_init(__u64 offset, __u64 length, __u8 type, __u16 flags,
 	       fl_owner_t owner)
@@ -2199,8 +2204,11 @@ cifs_lock_init(__u64 offset, __u64 length, __u8 type, __u16 flags,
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
@@ -2247,6 +2255,8 @@ cifs_find_fid_lock_conflict(struct cifs_fid_locks *fdlocks, __u64 offset,
 		if (offset + length <= li->offset ||
 		    offset >= li->offset + li->length)
 			continue;
+		if (li->rejected && !cifs_lock_held(cur_cfile, li))
+			continue;
 		if (li->pending && rw_check != CIFS_LOCK_OP)
 			continue;
 		if (li->pending &&
@@ -2363,7 +2373,8 @@ static void cifs_wake_granted_waiters(struct cifsLockInfo *lock, u32 shared)
 }
 
 static void cifs_lock_settle(struct cifsFileInfo *cfile,
-			     struct cifsLockInfo *lock, int rc)
+			     struct cifsLockInfo *lock, int rc,
+			     unsigned int epoch)
 {
 	struct cifsInodeInfo *cinode = CIFS_I(d_inode(cfile->dentry));
 	struct TCP_Server_Info *server;
@@ -2375,6 +2386,7 @@ static void cifs_lock_settle(struct cifsFileInfo *cfile,
 		cifs_del_lock_waiters(lock);
 	} else {
 		lock->pending = false;
+		lock->epoch = epoch;
 		cifs_wake_granted_waiters(lock,
 					  server->vals->shared_lock_type);
 	}
@@ -2383,6 +2395,23 @@ static void cifs_lock_settle(struct cifsFileInfo *cfile,
 		kfree(lock);
 }
 
+static struct cifsLockInfo *cifs_lock_find_rejected(struct cifsFileInfo *cfile,
+						    struct cifsLockInfo *lock)
+{
+	struct cifsLockInfo *li;
+
+	list_for_each_entry(li, &cfile->llist->locks, llist) {
+		if (li->rejected && li->owner == lock->owner &&
+		    !((li->flags ^ lock->flags) &
+		      (FL_POSIX | FL_FLOCK | FL_OFDLCK)) &&
+		    li->offset == lock->offset &&
+		    li->length == lock->length && li->type == lock->type &&
+		    cifs_lock_held(cfile, li))
+			return li;
+	}
+	return NULL;
+}
+
 /*
  * Set the byte-range lock (mandatory style). Returns:
  * 1) 0, if we set the lock and don't need to request to the server;
@@ -2393,8 +2422,8 @@ static int
 cifs_lock_add_if(struct cifsFileInfo *cfile, struct cifsLockInfo *lock,
 		 bool wait, unsigned int xid)
 {
-	struct cifsLockInfo *conf_lock;
 	struct cifsInodeInfo *cinode = CIFS_I(d_inode(cfile->dentry));
+	struct cifsLockInfo *conf_lock, *old;
 	bool exist;
 	int rc = 0;
 
@@ -2402,6 +2431,17 @@ cifs_lock_add_if(struct cifsFileInfo *cfile, struct cifsLockInfo *lock,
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
@@ -2423,6 +2463,11 @@ cifs_lock_add_if(struct cifsFileInfo *cfile, struct cifsLockInfo *lock,
 		rc = 1;
 	} else if (!wait) {
 		rc = -EACCES;
+	} else if (conf_lock->rejected) {
+		up_write(&cinode->lock_sem);
+		if (msleep_interruptible(MSEC_PER_SEC))
+			return -ERESTARTSYS;
+		goto try_again;
 	} else {
 		list_add_tail(&lock->blist, &conf_lock->blist);
 		up_write(&cinode->lock_sem);
@@ -2439,15 +2484,27 @@ cifs_lock_add_if(struct cifsFileInfo *cfile, struct cifsLockInfo *lock,
 	return rc;
 }
 
+static int cifs_lock_send(struct cifsFileInfo *cfile,
+			  struct cifsLockInfo *lock, unsigned int xid,
+			  unsigned int *epoch)
+{
+	struct TCP_Server_Info *server;
+
+	server = tlink_tcon(cfile->tlink)->ses->server;
+	guard(mutex)(&cfile->fh_mutex);
+	*epoch = cfile->lock_epoch;
+	return server->ops->mand_lock(xid, cfile, lock->offset, lock->length,
+				      lock->type, 1, 0, false);
+}
+
 static int cifs_lock_wait(struct cifsFileInfo *cfile,
 			  struct cifsLockInfo *lock, unsigned int xid)
 {
 	struct cifsInodeInfo *cinode = CIFS_I(d_inode(cfile->dentry));
 	unsigned int delay = CIFS_LOCK_RETRY_MIN_MS;
-	struct TCP_Server_Info *server;
+	unsigned int epoch;
 	int rc;
 
-	server = tlink_tcon(cfile->tlink)->ses->server;
 	do {
 		cifs_down_write(&cinode->lock_sem);
 		list_del(&lock->llist);
@@ -2467,14 +2524,162 @@ static int cifs_lock_wait(struct cifsFileInfo *cfile,
 				kfree(lock);
 			return rc;
 		}
-		rc = server->ops->mand_lock(xid, cfile, lock->offset,
-					    lock->length, lock->type, 1, 0,
-					    false);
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
+			if (rc == -EIO || rc == -ENOLCK)
+				rc = 0;
+		}
+	}
+	if (li && rc) {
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
@@ -2532,12 +2737,26 @@ cifs_posix_lock_set(struct file *file, struct file_lock *flock)
 	return rc;
 }
 
+static void cifs_locks_pushed(struct cifsFileInfo *cfile,
+			      struct cifsLockInfo *li, int type,
+			      unsigned int num)
+{
+	unsigned int epoch = READ_ONCE(cfile->lock_epoch);
+
+	for (; num; li = list_prev_entry(li, llist)) {
+		if (li->type != type || li->pending || li->rejected)
+			continue;
+		WRITE_ONCE(li->epoch, epoch);
+		num--;
+	}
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
@@ -2576,8 +2795,10 @@ cifs_push_mandatory_locks(struct cifsFileInfo *cfile)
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
@@ -2588,8 +2809,12 @@ cifs_push_mandatory_locks(struct cifsFileInfo *cfile)
 						       cfile->fid.netfid,
 						       (__u8)li->type, 0, num,
 						       buf);
-				if (stored_rc)
+				if (stored_rc) {
 					rc = stored_rc;
+				} else {
+					cifs_locks_pushed(cfile, last,
+							  types[i], num);
+				}
 				cur = buf;
 				num = 0;
 			} else
@@ -2601,6 +2826,8 @@ cifs_push_mandatory_locks(struct cifsFileInfo *cfile)
 					       (__u8)types[i], 0, num, buf);
 			if (stored_rc)
 				rc = stored_rc;
+			else
+				cifs_locks_pushed(cfile, last, types[i], num);
 		}
 	}
 
@@ -2959,7 +3186,8 @@ cifs_unlock_range(struct cifsFileInfo *cfile, struct file_lock *flock,
 				continue;
 			if (types[i] != li->type)
 				continue;
-			if (cinode->can_cache_brlcks) {
+			if (cinode->can_cache_brlcks ||
+			    (li->rejected && !cifs_lock_held(cfile, li))) {
 				/*
 				 * We can cache brlock requests - simply remove
 				 * a lock from the file's list.
@@ -3033,6 +3261,7 @@ cifs_setlk(struct file *file, struct file_lock *flock, __u32 type,
 	struct cifs_tcon *tcon = tlink_tcon(cfile->tlink);
 	struct TCP_Server_Info *server = tcon->ses->server;
 	struct inode *inode = d_inode(cfile->dentry);
+	u64 lock_id = 0;
 
 #ifdef CONFIG_CIFS_ALLOW_INSECURE_LEGACY
 	if (posix_lck) {
@@ -3059,11 +3288,13 @@ cifs_setlk(struct file *file, struct file_lock *flock, __u32 type,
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
@@ -3088,12 +3319,11 @@ cifs_setlk(struct file *file, struct file_lock *flock, __u32 type,
 			cifs_reset_oplock(CIFS_I(inode));
 		}
 
-		rc = server->ops->mand_lock(xid, cfile, flock->fl_start, length,
-					    type, 1, 0, false);
+		rc = cifs_lock_send(cfile, lock, xid, &epoch);
 		if (rc == -EACCES && wait_flag)
 			rc = cifs_lock_wait(cfile, lock, xid);
 		else
-			cifs_lock_settle(cfile, lock, rc);
+			cifs_lock_settle(cfile, lock, rc, epoch);
 		if (rc)
 			return rc;
 	} else if (unlock)
@@ -3113,6 +3343,8 @@ cifs_setlk(struct file *file, struct file_lock *flock, __u32 type,
 				return rc;
 		}
 		rc = locks_lock_file_wait(file, flock);
+		if (rc && lock_id)
+			cifs_lock_undo(cfile, lock_id);
 	}
 	return rc;
 }
diff --git a/fs/smb/client/smb2file.c b/fs/smb/client/smb2file.c
index 12027931c0c8..0684055ef396 100644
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
@@ -390,20 +391,34 @@ smb2_unlock_range(struct cifsFileInfo *cfile, struct file_lock *flock,
 	return rc;
 }
 
+static void smb2_locks_pushed(struct cifsFileInfo *cfile,
+			      struct cifsLockInfo *li, unsigned int num)
+{
+	unsigned int epoch = READ_ONCE(cfile->lock_epoch);
+
+	for (; num; li = list_prev_entry(li, llist)) {
+		if (li->pending || li->rejected)
+			continue;
+		WRITE_ONCE(li->epoch, epoch);
+		num--;
+	}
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
 	struct cifs_tcon *tcon = tlink_tcon(cfile->tlink);
 
 	list_for_each_entry(li, &fdlocks->locks, llist) {
-		if (li->pending)
+		if (li->pending || li->rejected)
 			continue;
+		last = li;
 		cur->Length = cpu_to_le64(li->length);
 		cur->Offset = cpu_to_le64(li->offset);
 		cur->Flags = cpu_to_le32(li->type |
@@ -415,6 +430,8 @@ smb2_push_mand_fdlocks(struct cifs_fid_locks *fdlocks, const unsigned int xid,
 					       current->tgid, num, buf);
 			if (stored_rc)
 				rc = stored_rc;
+			else
+				smb2_locks_pushed(cfile, last, num);
 			cur = buf;
 			num = 0;
 		} else
@@ -427,6 +444,8 @@ smb2_push_mand_fdlocks(struct cifs_fid_locks *fdlocks, const unsigned int xid,
 				       current->tgid, num, buf);
 		if (stored_rc)
 			rc = stored_rc;
+		else
+			smb2_locks_pushed(cfile, last, num);
 	}
 
 	return rc;
-- 
2.56.1

