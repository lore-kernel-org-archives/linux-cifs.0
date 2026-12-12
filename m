Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=143.255.12.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797087977;
	b=1SwkVXRAIJb4UVXBudHhE9v8qge8q5Jlfhq8Z+FUERKr3YgAAwOlERFfKd3FyKuN7dbs
	 /KT4WOLjM5W3a73mRhIFOmPytA9s5FnJJwV8TFal0XHNOfIIoxqyjvsyXdXQLbH2PrP+K
	 +a9+mTKDhEjvOKrawUjMboE1dv0d9wZc1GJ+sf1FratEDOeOo1suPLrH6xZ8IFQjVJhX8
	 wcSaLOJJ1Ymu4Sx8IkoG6qWkzn97gZOwyOVtr/Gevu1/eSrlqHgdKPmXruz8UOkq8U3NL
	 vJzQFEj+A2mAN4E5HMrzwJkossM+vYc9KnbRwmMHCakV1bUqy+wkwQ6yRlnEJYMFdKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797087977;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qaDYaAFOQMrcGr0ApIwNY+1Hoh3ccZw94aKycckqBxY=;
	b=5CmUKpIr/SXYh0ltoEuOzGMhPvK6xguE2CPL8uwaPcYt32K4F1yGUDBLoKyS+LlleJrd
	 z0kVG7X7N8nnTvn26jxQtWZZYX6Wn/E7Jr0n/27Ho4eHTbeX3/EHYzeD/qa4M1dFyty7/
	 dqOeJx2aSRIKHNqkeNJnYROu+pDnqkjwiwAqFT5civtJHHcfEqGqb0gW0ASt1XvyIddOZ
	 8DVic0juuwISYiKEkr1Gx/s24pHs1v9SdQe7gcOU0SPA8DJVXkEVKHPMtNHhUyoPrM6g+
	 Ia9kyQOXEDLar30nKlWyYuh+cKe8Vb1HNHg2e7B6z/sY3//RMiAfBdVFEnrI11vYaiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=manguebit.org;
	spf=pass smtp.mailfrom=manguebit.org;
	dkim=pass header.d=manguebit.org header.i=@manguebit.org header.a=rsa-sha256 header.s=dkim header.b=dojwQmM+;
	arc=none smtp.remote-ip=143.255.12.172
Received: from mx1.manguebit.org (mx1.manguebit.org [143.255.12.172])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12576606A334;
	Sat, 12 Dec 2026 15:06:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12576606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=manguebit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=manguebit.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=manguebit.org header.i=@manguebit.org header.a=rsa-sha256 header.s=dkim header.b=dojwQmM+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=manguebit.org; s=dkim; h=Content-Transfer-Encoding:MIME-Version:References:
	In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Content-Type:Reply-To:
	Content-ID:Content-Description;
	bh=qaDYaAFOQMrcGr0ApIwNY+1Hoh3ccZw94aKycckqBxY=; b=dojwQmM+7vMYnALraJ1+qgO+Dy
	7yBaWNpvByRtZ93dgzybzlA6cEDT94wP+/KACjx3cZnK8D4EWBYBwIMhmk1LpGe4Cdun/gC0lQzgI
	KM/s9zZJ/k9bN2OK/SOYCDR3LdRClI+uDa38EAsHsqAlMZUAwJBoYn2eDU0JF5KYA+6tFoVHR+XaZ
	dnFpsB3HCmF7sTZgINutoyMAU3YdpZ1bsDDxaP4lfBJiSBm22HkTDkSDNQa7aUuGFTlLcEvYuDUDY
	hFn7+4/rMA+HaYkb5xwQwtTCgAiskQAevHRqr95Yo/GgPBB+hatxgM/fGVcZgP8Je65+cc2dd+jT9
	uUW3OIVw==;
Received: from pc by mx1.manguebit.org with local (Exim 4.100.1)
	id 1xcOfu-00000000KxB-16zW;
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
Subject: [PATCH v4 10/12] smb: client: add byte-range locks to the list before sending them
Date: Sat, 12 Dec 2026 12:06:08 -0300
Message-ID: <20261212150610.1422288-11-pc@manguebit.org>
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
checking I/O.  Such a request now fails or waits until the server has
answered, and F_GETLK reports the pending lock meanwhile.  Once the
server grants the lock, wake the waiters of the same owner and the
shared ones that may stack on it, and all of them if the server
refuses it.

Don't let the server queue blocking locks, as the lock would then have
to wait there without an entry.  Retry them without waiting instead,
with a growing delay, and drop the pending entry in between, so that a
lock waiting for another client doesn't hold up other owners of the same
handle.

Fixes: 85160e03a79e ("CIFS: Implement caching mechanism for mandatory brlocks")
Cc: stable@vger.kernel.org
Signed-off-by: Paulo Alcantara <pc@manguebit.org>
---
 fs/smb/client/cifsglob.h |   1 +
 fs/smb/client/file.c     | 115 +++++++++++++++++++++++++++++++++------
 fs/smb/client/smb2file.c |   4 +-
 3 files changed, 103 insertions(+), 17 deletions(-)

diff --git a/fs/smb/client/cifsglob.h b/fs/smb/client/cifsglob.h
index 97474e4b01ae..ff4ee5c2af32 100644
--- a/fs/smb/client/cifsglob.h
+++ b/fs/smb/client/cifsglob.h
@@ -1389,6 +1389,7 @@ struct cifsLockInfo {
 	__u32 pid;
 	__u16 type;
 	__u16 flags;
+	bool pending;
 };
 
 /*
diff --git a/fs/smb/client/file.c b/fs/smb/client/file.c
index 10390c7c3d35..9122ade0c707 100644
--- a/fs/smb/client/file.c
+++ b/fs/smb/client/file.c
@@ -2200,6 +2200,7 @@ cifs_lock_init(__u64 offset, __u64 length, __u8 type, __u16 flags,
 	lock->pid = current->tgid;
 	lock->owner = owner;
 	lock->flags = flags;
+	lock->pending = false;
 	INIT_LIST_HEAD(&lock->blist);
 	init_waitqueue_head(&lock->block_q);
 	return lock;
@@ -2219,6 +2220,9 @@ cifs_del_lock_waiters(struct cifsLockInfo *lock)
 #define CIFS_READ_OP	1
 #define CIFS_WRITE_OP	2
 
+#define CIFS_LOCK_RETRY_MIN_MS	10
+#define CIFS_LOCK_RETRY_MAX_MS	1000
+
 static inline bool may_stack_lock(struct cifsLockInfo *li, fl_owner_t owner,
 				  __u16 flags, int rw_check)
 {
@@ -2243,6 +2247,11 @@ cifs_find_fid_lock_conflict(struct cifs_fid_locks *fdlocks, __u64 offset,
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
@@ -2251,11 +2260,12 @@ cifs_find_fid_lock_conflict(struct cifs_fid_locks *fdlocks, __u64 offset,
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
@@ -2329,13 +2339,48 @@ cifs_lock_test(struct cifsFileInfo *cfile, __u64 offset, __u64 length,
 	return rc;
 }
 
-static void
-cifs_lock_add(struct cifsFileInfo *cfile, struct cifsLockInfo *lock)
+static inline bool may_stack_waiter(struct cifsLockInfo *lock,
+				    struct cifsLockInfo *li, u32 shared)
+{
+	if (li->owner == lock->owner)
+		return true;
+	if (!(li->type & shared))
+		return false;
+	return li->type == lock->type ||
+	       (((li->flags ^ lock->flags) & FL_FLOCK) && li->pid == lock->pid);
+}
+
+static void cifs_wake_granted_waiters(struct cifsLockInfo *lock, u32 shared)
+{
+	struct cifsLockInfo *li, *tmp;
+
+	list_for_each_entry_safe(li, tmp, &lock->blist, blist) {
+		if (!may_stack_waiter(lock, li, shared))
+			continue;
+		list_del_init(&li->blist);
+		wake_up(&li->block_q);
+	}
+}
+
+static void cifs_lock_settle(struct cifsFileInfo *cfile,
+			     struct cifsLockInfo *lock, int rc)
 {
 	struct cifsInodeInfo *cinode = CIFS_I(d_inode(cfile->dentry));
+	struct TCP_Server_Info *server;
+
+	server = tlink_tcon(cfile->tlink)->ses->server;
 	cifs_down_write(&cinode->lock_sem);
-	list_add_tail(&lock->llist, &cfile->llist->locks);
+	if (rc) {
+		list_del(&lock->llist);
+		cifs_del_lock_waiters(lock);
+	} else {
+		lock->pending = false;
+		cifs_wake_granted_waiters(lock,
+					  server->vals->shared_lock_type);
+	}
 	up_write(&cinode->lock_sem);
+	if (rc)
+		kfree(lock);
 }
 
 /*
@@ -2372,11 +2417,13 @@ cifs_lock_add_if(struct cifsFileInfo *cfile, struct cifsLockInfo *lock,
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
+	} else {
 		list_add_tail(&lock->blist, &conf_lock->blist);
 		up_write(&cinode->lock_sem);
 		rc = wait_event_interruptible(lock->block_q,
@@ -2392,6 +2439,42 @@ cifs_lock_add_if(struct cifsFileInfo *cfile, struct cifsLockInfo *lock,
 	return rc;
 }
 
+static int cifs_lock_wait(struct cifsFileInfo *cfile,
+			  struct cifsLockInfo *lock, unsigned int xid)
+{
+	struct cifsInodeInfo *cinode = CIFS_I(d_inode(cfile->dentry));
+	unsigned int delay = CIFS_LOCK_RETRY_MIN_MS;
+	struct TCP_Server_Info *server;
+	int rc;
+
+	server = tlink_tcon(cfile->tlink)->ses->server;
+	do {
+		cifs_down_write(&cinode->lock_sem);
+		list_del(&lock->llist);
+		lock->pending = false;
+		cifs_del_lock_waiters(lock);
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
+		rc = server->ops->mand_lock(xid, cfile, lock->offset,
+					    lock->length, lock->type, 1, 0,
+					    false);
+	} while (rc == -EACCES);
+	cifs_lock_settle(cfile, lock, rc);
+	return rc;
+}
+
 #ifdef CONFIG_CIFS_ALLOW_INSECURE_LEGACY
 /*
  * Check if there is another lock that prevents us to set the lock (posix
@@ -2493,7 +2576,7 @@ cifs_push_mandatory_locks(struct cifsFileInfo *cfile)
 		cur = buf;
 		num = 0;
 		list_for_each_entry_safe(li, tmp, &cfile->llist->locks, llist) {
-			if (li->type != types[i])
+			if (li->type != types[i] || li->pending)
 				continue;
 			cur->Pid = cpu_to_le16(li->pid);
 			cur->LengthLow = cpu_to_le32((u32)li->length);
@@ -2872,7 +2955,7 @@ cifs_unlock_range(struct cifsFileInfo *cfile, struct file_lock *flock,
 			    (flock->fl_start + length) <
 			    (li->offset + li->length))
 				continue;
-			if (li->owner != flock->c.flc_owner)
+			if (li->owner != flock->c.flc_owner || li->pending)
 				continue;
 			if (types[i] != li->type)
 				continue;
@@ -3006,13 +3089,13 @@ cifs_setlk(struct file *file, struct file_lock *flock, __u32 type,
 		}
 
 		rc = server->ops->mand_lock(xid, cfile, flock->fl_start, length,
-					    type, 1, 0, wait_flag);
-		if (rc) {
-			kfree(lock);
+					    type, 1, 0, false);
+		if (rc == -EACCES && wait_flag)
+			rc = cifs_lock_wait(cfile, lock, xid);
+		else
+			cifs_lock_settle(cfile, lock, rc);
+		if (rc)
 			return rc;
-		}
-
-		cifs_lock_add(cfile, lock);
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
-- 
2.56.1

