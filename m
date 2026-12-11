Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=143.255.12.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797006469;
	b=JIHwqIdG63p7BunpMa/zYDHB/t+MZytjJWQ/vCLMUvxs342HFgSCAVWHWrjgpjQDX//A
	 h5oj1kRxKbWuTqp7uO6K3B2po8le4rMSudXAE+TZbJ9r9OvdSQuqiQIOatgEoIUcqHzWw
	 MgvfLXJeu7Hr5i28/HAKOICics142E4kXHEF+EVPpNCuX49Um+yRBPWA/6Gh2Vghk+bpM
	 ygbynTdtIfhp/ans6Rs+2XVSRlCETyAdvYgCTnXNb1etK2Dk/06ikXCYO5PRNvuNKvU7D
	 Tv3KXWTQrx0da2f75DZTKjAnaThL3if0zoRTdUENRtLDcl5sY6CSUrsbeGzfN5ucTUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797006469;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=fHz0GUiZ6ViyAM8SAR219n999/8rASFyJqdrz11WX68=;
	b=bJmb6oaQlKUMpVEVkAPx3LyvGv9VYxAn0gDUWR5al5pdJfEX+hCegDZ5gAzQQTvK2GnD
	 ylcUn1CW0sWnA36kV/cMVSxgjDpg0R3zCe1oDzfZNLfhI5IAsjxBhNnxMINyp5xzYEVd8
	 xSobf9F6t04MrgLGLopSxf3LK+iGkahpjxXJnJY7qkLEbdNyN0UhqZTyQGQyRBJNJIMx7
	 j3PJ32LDDKAAnqslUh/DA9T1auxQZSL3YOhs/1p2gIJkiH5OYMp7T7skmD6imaNpkWlTk
	 073Gq6uoaq92x+AdLJxZpcnTWJ/CMVp3/DrvltYOYH73ywXfAfTB+u6Yna7xIuGpUTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=manguebit.org;
	spf=pass smtp.mailfrom=manguebit.org;
	dkim=pass header.d=manguebit.org header.i=@manguebit.org header.a=rsa-sha256 header.s=dkim header.b=koGGsyjw;
	arc=none smtp.remote-ip=143.255.12.172
Received: from mx1.manguebit.org (mx1.manguebit.org [143.255.12.172])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAB0E606A331;
	Fri, 11 Dec 2026 16:27:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AAB0E606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=manguebit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=manguebit.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=manguebit.org header.i=@manguebit.org header.a=rsa-sha256 header.s=dkim header.b=koGGsyjw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=manguebit.org; s=dkim; h=Content-Transfer-Encoding:MIME-Version:References:
	In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Content-Type:Reply-To:
	Content-ID:Content-Description;
	bh=fHz0GUiZ6ViyAM8SAR219n999/8rASFyJqdrz11WX68=; b=koGGsyjw0SqRVSa/cyXde2lCqj
	LaJuEEzdHh7xMpL51bFGumnTQtrz+Q/GWLO1tfc9Qj0gLQsfpI2MmHT9oANpgheBW0mGMaBLnHF2J
	m+XdvSWHU9JT2Hzhi+07X8r8wD8fgDs2JKsB515NFhyt2vwWELYx40XrpdLi5X0YqCjzwSOSOp1HW
	LH+AFBGZF9NHxXgoEJ43cOh2MkAd+iseCNHXjoWFzl3WsR3Ty0cGKuDOFPtGJe3SUEnG24CcZwhPO
	UUYuvdCsIBW/qoSVhVE0wDrz2ZYn7sg6r9ygqNkmkfVMHaMgBKtaKw3SVTFnf1eF5k2/J3WM6IxRg
	JD09f2Aw==;
Received: from pc by mx1.manguebit.org with local (Exim 4.100.1)
	id 1xc3TG-00000000GME-3VjK;
	Fri, 11 Dec 2026 13:27:46 -0300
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
Subject: [PATCH v3 09/10] smb: client: drop the byte-range lock if the VFS rejects it
Date: Fri, 11 Dec 2026 13:27:42 -0300
Message-ID: <20261211162743.1077989-10-pc@manguebit.org>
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

cifs_setlk() adds the lock to the client's list, and sends it to the
server when brlocks can't be cached, before calling
locks_lock_file_wait().  If the VFS then fails the request, the entry
and the server lock are left behind and block every later overlapping
lock.

Remove the entry, wake its waiters and unlock the range on the server
when locks_lock_file_wait() fails.  Identify the entry by a unique id,
as it may be freed and its memory reused meanwhile, and record whether
it has reached the server, as can_cache_brlcks may have changed since.
Unlock from a worker, as a signal pending on the task could fail the
request, and wait for it unless the task is killed.  Mark the entry as
pending meanwhile, so that lock_sem isn't held across the request.  Keep
the entry if the unlock fails with the handle still open, or if the
handle holds a lock of another type on the same range, which the server
could release instead.

Fixes: 00b8c95b6807 ("cifs: potential missing check for posix_lock_file_wait")
Cc: stable@vger.kernel.org
Signed-off-by: Paulo Alcantara <pc@manguebit.org>
---
 fs/smb/client/cifsglob.h |   2 +
 fs/smb/client/file.c     | 168 ++++++++++++++++++++++++++++++++++++++-
 fs/smb/client/smb2file.c |  17 +++-
 3 files changed, 183 insertions(+), 4 deletions(-)

diff --git a/fs/smb/client/cifsglob.h b/fs/smb/client/cifsglob.h
index 10a281357910..8922e857106c 100644
--- a/fs/smb/client/cifsglob.h
+++ b/fs/smb/client/cifsglob.h
@@ -1385,11 +1385,13 @@ struct cifsLockInfo {
 	wait_queue_head_t block_q;
 	__u64 offset;
 	__u64 length;
+	u64 id;
 	fl_owner_t owner;
 	__u32 pid;
 	__u16 type;
 	__u16 flags;
 	bool pending;
+	bool on_server;
 };
 
 /*
diff --git a/fs/smb/client/file.c b/fs/smb/client/file.c
index edaaa762b6e6..c03a11544a61 100644
--- a/fs/smb/client/file.c
+++ b/fs/smb/client/file.c
@@ -2138,6 +2138,8 @@ int cifs_closedir(struct inode *inode, struct file *file)
 	return rc;
 }
 
+static atomic64_t lock_id_seq = ATOMIC64_INIT(0);
+
 static struct cifsLockInfo *
 cifs_lock_init(__u64 offset, __u64 length, __u8 type, __u16 flags,
 	       fl_owner_t owner)
@@ -2151,8 +2153,10 @@ cifs_lock_init(__u64 offset, __u64 length, __u8 type, __u16 flags,
 	lock->type = type;
 	lock->pid = current->tgid;
 	lock->owner = owner;
+	lock->id = atomic64_inc_return(&lock_id_seq);
 	lock->flags = flags;
 	lock->pending = false;
+	lock->on_server = false;
 	INIT_LIST_HEAD(&lock->blist);
 	init_waitqueue_head(&lock->block_q);
 	return lock;
@@ -2294,10 +2298,12 @@ static void cifs_lock_settle(struct cifsFileInfo *cfile,
 	struct cifsInodeInfo *cinode = CIFS_I(d_inode(cfile->dentry));
 
 	cifs_down_write(&cinode->lock_sem);
-	if (rc)
+	if (rc) {
 		list_del(&lock->llist);
-	else
+	} else {
 		lock->pending = false;
+		lock->on_server = true;
+	}
 	cifs_del_lock_waiters(lock);
 	up_write(&cinode->lock_sem);
 	if (rc)
@@ -2360,6 +2366,142 @@ cifs_lock_add_if(struct cifsFileInfo *cfile, struct cifsLockInfo *lock,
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
+		if (li == lock || li->type == lock->type ||
+		    !(li->on_server || li->pending))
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
+	if (is_smb1(server))
+		return CIFSSMBLock(xid, tcon, cfile->fid.netfid, li->pid,
+				   li->length, li->offset, 1, 0, (__u8)li->type,
+				   false, 0);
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
+static bool cifs_lock_handle_lost(struct cifsFileInfo *cfile, int rc,
+				  __u64 vfid, __u16 nfid)
+{
+	return rc == -EAGAIN || rc == -EHOSTDOWN || cfile->invalidHandle ||
+	       cfile->fid.volatile_fid != vfid || cfile->fid.netfid != nfid;
+}
+
+static void cifs_lock_remove(struct cifsFileInfo *cfile, u64 id)
+{
+	struct cifsInodeInfo *cinode = CIFS_I(d_inode(cfile->dentry));
+	struct cifsLockInfo *li;
+	unsigned int xid;
+	__u64 vfid;
+	__u16 nfid;
+	int rc = 0;
+
+	xid = get_xid();
+	cifs_down_write(&cinode->lock_sem);
+	li = cifs_lock_find(cfile, id);
+	if (li && li->on_server) {
+		if (lock_range_stacked(cfile, li)) {
+			li = NULL;
+		} else {
+			li->pending = true;
+			vfid = cfile->fid.volatile_fid;
+			nfid = cfile->fid.netfid;
+			up_write(&cinode->lock_sem);
+			rc = cifs_lock_undo_unlock(cfile, li, xid);
+			cifs_down_write(&cinode->lock_sem);
+			li->pending = false;
+			if (rc &&
+			    !cifs_lock_handle_lost(cfile, rc, vfid, nfid)) {
+				cifs_del_lock_waiters(li);
+				li = NULL;
+			}
+		}
+	}
+	if (li) {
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
@@ -2417,12 +2559,23 @@ cifs_posix_lock_set(struct file *file, struct file_lock *flock)
 	return rc;
 }
 
+static void cifs_locks_pushed(struct cifsLockInfo *li, int type,
+			      unsigned int num)
+{
+	for (; num; li = list_prev_entry(li, llist)) {
+		if (li->type != type || li->pending)
+			continue;
+		li->on_server = true;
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
@@ -2463,6 +2616,7 @@ cifs_push_mandatory_locks(struct cifsFileInfo *cfile)
 		list_for_each_entry_safe(li, tmp, &cfile->llist->locks, llist) {
 			if (li->type != types[i] || li->pending)
 				continue;
+			last = li;
 			cur->Pid = cpu_to_le16(li->pid);
 			cur->LengthLow = cpu_to_le32((u32)li->length);
 			cur->LengthHigh = cpu_to_le32((u32)(li->length>>32));
@@ -2475,6 +2629,8 @@ cifs_push_mandatory_locks(struct cifsFileInfo *cfile)
 						       buf);
 				if (stored_rc)
 					rc = stored_rc;
+				else
+					cifs_locks_pushed(last, types[i], num);
 				cur = buf;
 				num = 0;
 			} else
@@ -2486,6 +2642,8 @@ cifs_push_mandatory_locks(struct cifsFileInfo *cfile)
 					       (__u8)types[i], 0, num, buf);
 			if (stored_rc)
 				rc = stored_rc;
+			else
+				cifs_locks_pushed(last, types[i], num);
 		}
 	}
 
@@ -2918,6 +3076,7 @@ cifs_setlk(struct file *file, struct file_lock *flock, __u32 type,
 	struct cifs_tcon *tcon = tlink_tcon(cfile->tlink);
 	struct TCP_Server_Info *server = tcon->ses->server;
 	struct inode *inode = d_inode(cfile->dentry);
+	u64 lock_id = 0;
 
 #ifdef CONFIG_CIFS_ALLOW_INSECURE_LEGACY
 	if (posix_lck) {
@@ -2949,6 +3108,7 @@ cifs_setlk(struct file *file, struct file_lock *flock, __u32 type,
 				      flock->c.flc_flags, flock->c.flc_owner);
 		if (!lock)
 			return -ENOMEM;
+		lock_id = lock->id;
 
 		rc = cifs_lock_add_if(cfile, lock, wait_flag, xid);
 		if (rc < 0) {
@@ -2995,6 +3155,8 @@ cifs_setlk(struct file *file, struct file_lock *flock, __u32 type,
 				return rc;
 		}
 		rc = locks_lock_file_wait(file, flock);
+		if (rc && lock_id)
+			cifs_lock_undo(cfile, lock_id);
 	}
 	return rc;
 }
diff --git a/fs/smb/client/smb2file.c b/fs/smb/client/smb2file.c
index 12027931c0c8..243ed539420f 100644
--- a/fs/smb/client/smb2file.c
+++ b/fs/smb/client/smb2file.c
@@ -390,13 +390,23 @@ smb2_unlock_range(struct cifsFileInfo *cfile, struct file_lock *flock,
 	return rc;
 }
 
+static void smb2_locks_pushed(struct cifsLockInfo *li, unsigned int num)
+{
+	for (; num; li = list_prev_entry(li, llist)) {
+		if (li->pending)
+			continue;
+		li->on_server = true;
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
@@ -404,6 +414,7 @@ smb2_push_mand_fdlocks(struct cifs_fid_locks *fdlocks, const unsigned int xid,
 	list_for_each_entry(li, &fdlocks->locks, llist) {
 		if (li->pending)
 			continue;
+		last = li;
 		cur->Length = cpu_to_le64(li->length);
 		cur->Offset = cpu_to_le64(li->offset);
 		cur->Flags = cpu_to_le32(li->type |
@@ -415,6 +426,8 @@ smb2_push_mand_fdlocks(struct cifs_fid_locks *fdlocks, const unsigned int xid,
 					       current->tgid, num, buf);
 			if (stored_rc)
 				rc = stored_rc;
+			else
+				smb2_locks_pushed(last, num);
 			cur = buf;
 			num = 0;
 		} else
@@ -427,6 +440,8 @@ smb2_push_mand_fdlocks(struct cifs_fid_locks *fdlocks, const unsigned int xid,
 				       current->tgid, num, buf);
 		if (stored_rc)
 			rc = stored_rc;
+		else
+			smb2_locks_pushed(last, num);
 	}
 
 	return rc;
-- 
2.56.1

