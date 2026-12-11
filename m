Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=143.255.12.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797006470;
	b=s0r8bsU4V5SUMCjHveZu+XNPPNNNbiS7A+uGlYh0yWVkw+0VFPmXB++Y+uveFHRozD2S
	 tabAmjZlOQZZSUCEmX4ushcOzMtn/5m/0dw77CFbqtnpkr4l8IkryKZJyZDs/eU14gtoj
	 IqhxqUwb5N6ho0Hpei51Ixfdy8KlM1Mm195X5p9OxZos/M7Foy/PbU+EY9YlGimuQtz4d
	 yqHJtt1Y3RE9yFNVE4R9BdltaGd/xCizAuvV5l1HFUDdQeKvGJiy6KOPCBcSHxTuYKEC1
	 tga6ZGaWCN5F9sZbGEI8HWjyRqWsoF9TO5z31+7B9ir+ScC6YFiG7msU+fyRNUDSFCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797006470;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=IWkTNHyc6ENZcJIvkFUbySog0aLMOOYfekEiDINdyJI=;
	b=nLOxsQp7RIEy19RU6xzSZwaHUGs1zJJAihmKWkdNOc0vkssi+2/rVa1VzXFPxWDUlAdY
	 BTV1x6BmwxD2OVRgs4zeSoMSXz+b2WuTlXbRYz7z5Uuw7p1jU9wbf3aDOJkYv5lsX5kUD
	 2V8M1qgFxDHh591C6DiVUzprgF2iBeggN6hVJGEefYVvDetJawcVtJpjADR+hMKwnxjfE
	 yeYj+ijr8Ua4BlOvgRPrN8yQwYb/bYvg9mgILSAaVraTGg9+MVayfEOVrrSNukUs48SVP
	 vsIt6iO08kFLKilSUG6nmvazzVQntxBCkFFv4VGZsbCBdI9ZWj9AKs5BB6eFmDHamXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=manguebit.org;
	spf=pass smtp.mailfrom=manguebit.org;
	dkim=pass header.d=manguebit.org header.i=@manguebit.org header.a=rsa-sha256 header.s=dkim header.b=f85xyI6G;
	arc=none smtp.remote-ip=143.255.12.172
Received: from mx1.manguebit.org (mx1.manguebit.org [143.255.12.172])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAB36606A334;
	Fri, 11 Dec 2026 16:27:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AAB36606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=manguebit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=manguebit.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=manguebit.org header.i=@manguebit.org header.a=rsa-sha256 header.s=dkim header.b=f85xyI6G
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=manguebit.org; s=dkim; h=Content-Transfer-Encoding:MIME-Version:References:
	In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Content-Type:Reply-To:
	Content-ID:Content-Description;
	bh=IWkTNHyc6ENZcJIvkFUbySog0aLMOOYfekEiDINdyJI=; b=f85xyI6GbFgwwvCtTp/OlMQ51F
	cXrzWvTCMbRNOr22/NtFVggugo8J6wFvT3EJQkqsIul6hbNybTlkO+mMWu8ZRbt5hMJ7Vu/di03IN
	YlkdgWP6WsSQkfIFlUNvlBw733M80mJhyaSYsicohRtu9KLbkTmwf8N62YOje/6tx5CueB0Jz3G0b
	r0HqcJbz9RCO53L/wp9+Tbuvu2rWfJydMhonw5wPaHOQ8az61cSZrlcBu/4112uHyIwH4mSkENv42
	Iqpp/lkN/XiVQsfCcd/zlomsfbKGQp0m4ep+fUuBJkTYxyxDrI+xhqS8p776Po7+O/kCDUguMhEFA
	VafsKeTg==;
Received: from pc by mx1.manguebit.org with local (Exim 4.100.1)
	id 1xc3TG-00000000GM2-25kO;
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
Subject: [PATCH v3 08/10] smb: client: add byte-range locks to the list before sending them
Date: Fri, 11 Dec 2026 13:27:41 -0300
Message-ID: <20261211162743.1077989-9-pc@manguebit.org>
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

cifs_setlk() adds a lock to the file's list only after the server has
granted it, so the conflict check of another owner locking through the
same open file misses it meanwhile.  Both locks then reach the server,
which lets a shared lock stack on an exclusive lock of the same handle,
and unlocking that range may release either of them.

Add the lock to the list before sending it, marked as pending, and
remove it if the server refuses it.  A pending lock conflicts with every
lock request for the same range through the same handle, unless both are
shared, and is skipped when unlocking, pushing locks to the server and
checking I/O.  Wake its waiters once the server has answered, so that
they check again.  Such a request now fails or waits until the server
has answered, rather than possibly stacking on the pending lock, and
F_GETLK reports the pending lock meanwhile.

Fixes: 85160e03a79e ("CIFS: Implement caching mechanism for mandatory brlocks")
Cc: stable@vger.kernel.org
Signed-off-by: Paulo Alcantara <pc@manguebit.org>
---
 fs/smb/client/cifsglob.h |  1 +
 fs/smb/client/file.c     | 44 ++++++++++++++++++++++++++--------------
 fs/smb/client/smb2file.c |  4 +++-
 3 files changed, 33 insertions(+), 16 deletions(-)

diff --git a/fs/smb/client/cifsglob.h b/fs/smb/client/cifsglob.h
index b5ef4d7dc189..10a281357910 100644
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
index dd787bc82b48..edaaa762b6e6 100644
--- a/fs/smb/client/file.c
+++ b/fs/smb/client/file.c
@@ -2152,6 +2152,7 @@ cifs_lock_init(__u64 offset, __u64 length, __u8 type, __u16 flags,
 	lock->pid = current->tgid;
 	lock->owner = owner;
 	lock->flags = flags;
+	lock->pending = false;
 	INIT_LIST_HEAD(&lock->blist);
 	init_waitqueue_head(&lock->block_q);
 	return lock;
@@ -2194,6 +2195,12 @@ cifs_find_fid_lock_conflict(struct cifs_fid_locks *fdlocks, __u64 offset,
 		if (offset + length <= li->offset ||
 		    offset >= li->offset + li->length)
 			continue;
+		if (li->pending && rw_check != CIFS_LOCK_OP)
+			continue;
+		if (li->pending &&
+		    (li->offset != offset || li->length != length ||
+		     !server->ops->compare_fids(cfile, cur_cfile)))
+			continue;
 		if (rw_check != CIFS_LOCK_OP && current->tgid == li->pid &&
 		    server->ops->compare_fids(cfile, cur_cfile)) {
 			/* shared lock prevents write op through the same fid */
@@ -2202,11 +2209,12 @@ cifs_find_fid_lock_conflict(struct cifs_fid_locks *fdlocks, __u64 offset,
 				continue;
 		}
 		if ((type & server->vals->shared_lock_type) &&
-		    ((server->ops->compare_fids(cfile, cur_cfile) &&
+		    ((!li->pending &&
+		      server->ops->compare_fids(cfile, cur_cfile) &&
 		      same_lock_owner(li, owner, rw_check)) ||
 		     type == li->type))
 			continue;
-		if (rw_check == CIFS_LOCK_OP &&
+		if (!li->pending && rw_check == CIFS_LOCK_OP &&
 		    (flags & FL_OFDLCK) && (li->flags & FL_OFDLCK) &&
 		    li->owner == owner &&
 		    server->ops->compare_fids(cfile, cur_cfile))
@@ -2280,13 +2288,20 @@ cifs_lock_test(struct cifsFileInfo *cfile, __u64 offset, __u64 length,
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
+	cifs_del_lock_waiters(lock);
 	up_write(&cinode->lock_sem);
+	if (rc)
+		kfree(lock);
 }
 
 /*
@@ -2323,11 +2338,13 @@ cifs_lock_add_if(struct cifsFileInfo *cfile, struct cifsLockInfo *lock,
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
@@ -2444,7 +2461,7 @@ cifs_push_mandatory_locks(struct cifsFileInfo *cfile)
 		cur = buf;
 		num = 0;
 		list_for_each_entry_safe(li, tmp, &cfile->llist->locks, llist) {
-			if (li->type != types[i])
+			if (li->type != types[i] || li->pending)
 				continue;
 			cur->Pid = cpu_to_le16(li->pid);
 			cur->LengthLow = cpu_to_le32((u32)li->length);
@@ -2823,7 +2840,7 @@ cifs_unlock_range(struct cifsFileInfo *cfile, struct file_lock *flock,
 			    (flock->fl_start + length) <
 			    (li->offset + li->length))
 				continue;
-			if (li->owner != flock->c.flc_owner)
+			if (li->owner != flock->c.flc_owner || li->pending)
 				continue;
 			if (types[i] != li->type)
 				continue;
@@ -2958,12 +2975,9 @@ cifs_setlk(struct file *file, struct file_lock *flock, __u32 type,
 
 		rc = server->ops->mand_lock(xid, cfile, flock->fl_start, length,
 					    type, 1, 0, wait_flag);
-		if (rc) {
-			kfree(lock);
+		cifs_lock_settle(cfile, lock, rc);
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

