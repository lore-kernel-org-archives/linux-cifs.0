Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=143.255.12.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912695;
	b=mnjgENCUjigyuafrs8voW5seU+aPqL+SWAFufxaN7yXJtPRdnHH6NwV09GTi2HYqFuSi
	 eAYQPrPAHMEOa2sAQTbPlavvny2uU3QO+KtaS51dpK0gYsn6hvgN5+VKVt8c3VcBOyCOY
	 KPgMiGfE7WLIhag+TXnCf8ku5KquCadHE33mohnTpxhdBOyZcOJYY7gWYjtON8v8XiL6h
	 N+iAPVXrtrnW5ipK5WLdLKGKt00D0VNvCmyKscGxP2zNyoq8JXJzqXq0NKKynOLyLsNM2
	 LvkTO/NJpIvgFCfbyN4ypNxFB34iNtMFKvqFfj2S7ExrU4iLsUnSBfGI1j6au9s2qbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912695;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=bdgExdtg1yRS+qyIFpd1SH/bMo1PTD08PHMLe/81I2U=;
	b=jXp4WZrdJyjQk39P6p9stuVztPQ4nXkg31bzAPtxpY9ek8zUqwgVEA+cYyA9eb6M5lm5
	 a/+y2g8CbAOLASNGbyHbNJVOls397Z6HlToy+46yGoyIdJGGk65JD7QIDqk1bSp0tOgfM
	 Q0ZwOX2qXqVQ6CcsWkhG8MIvteLq1djexSJ4Z2ebemY0oSfQ5DOf4oaCynNadRUNvDE92
	 E174Vlwd6MlkO61AKCJXnJB3e//5n8j3W7de3GItsc1UNlXPuin4pZ0JyQ0bvgEfLOb8u
	 /I7xsTCHy/9iw0Y9FthhDwKUKnYtOYxAlb31b/zmqEcm2uaf9O3oExOcv1eWrWSffgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=manguebit.org;
	spf=pass smtp.mailfrom=manguebit.org;
	dkim=pass header.d=manguebit.org header.i=@manguebit.org header.a=rsa-sha256 header.s=dkim header.b=bn72QDwz;
	arc=none smtp.remote-ip=143.255.12.172
Received: from mx1.manguebit.org (mx1.manguebit.org [143.255.12.172])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D278606A325;
	Thu, 10 Dec 2026 14:24:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D278606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=manguebit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=manguebit.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=manguebit.org header.i=@manguebit.org header.a=rsa-sha256 header.s=dkim header.b=bn72QDwz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=manguebit.org; s=dkim; h=Content-Transfer-Encoding:MIME-Version:References:
	In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Content-Type:Reply-To:
	Content-ID:Content-Description;
	bh=bdgExdtg1yRS+qyIFpd1SH/bMo1PTD08PHMLe/81I2U=; b=bn72QDwzHvAwKOGtcyTehBhXLq
	aWlRZiEzbfw2I/4BkVJU2yw3bUzgToRurawtGnhZCdkPIVJTZwtq2L8jeSvr5J4Qpx4l2/f4NpmdU
	AL0rvdGeuG5elbPnEb9/uBZj7aCPcgmwlWhDiMlre+tmPDdGWxcLJScUMUNCs6LLXetMy3h+vZM/B
	Uwl2ApYZqD02EeuvbrpFoA1Aj0IupCh8mkqploJ50g/xVlDCRBdxPv63puW5xTIGAFKo5j6jwYYYP
	/udhpQ6AJIokOtf278O/XnZg5DnhPFXu80YNW3QbezEIM9DeFKVayCTK/5p5SRhiDwitisLKVRAfe
	FQpbcSGg==;
Received: from pc by mx1.manguebit.org with local (Exim 4.100.1)
	id 1xbf4k-000000009X5-1aya;
	Thu, 10 Dec 2026 11:24:50 -0300
From: Paulo Alcantara <pc@manguebit.org>
To: linux-cifs@vger.kernel.org
Cc: David Howells <dhowells@redhat.com>,
	Namjae Jeon <linkinjeon@kernel.org>,
	Ronnie Sahlberg <ronniesahlberg@gmail.com>,
	Shyam Prasad N <sprasad@microsoft.com>,
	Tom Talpey <tom@talpey.com>,
	Bharath SM <bharathsm@microsoft.com>,
	Rob Swindell <rob@synchro.net>,
	stable@vger.kernel.org
Subject: [PATCH 4/5] smb: client: drop the byte-range lock if the VFS rejects it
Date: Thu, 10 Dec 2026 11:24:47 -0300
Message-ID: <20261210142448.733335-5-pc@manguebit.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210142448.733335-1-pc@manguebit.org>
References: <20261210142448.733335-1-pc@manguebit.org>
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
as it may be freed and its memory reused while waiting, and keep it if
another lock on the handle has the same range, as the server would
release that one instead.

Fixes: 00b8c95b6807 ("cifs: potential missing check for posix_lock_file_wait")
Cc: stable@vger.kernel.org
Signed-off-by: Paulo Alcantara <pc@manguebit.org>
---
 fs/smb/client/cifsglob.h |  1 +
 fs/smb/client/file.c     | 46 ++++++++++++++++++++++++++++++++++++++++
 2 files changed, 47 insertions(+)

diff --git a/fs/smb/client/cifsglob.h b/fs/smb/client/cifsglob.h
index b5ef4d7dc189..e3983d3496d6 100644
--- a/fs/smb/client/cifsglob.h
+++ b/fs/smb/client/cifsglob.h
@@ -1385,6 +1385,7 @@ struct cifsLockInfo {
 	wait_queue_head_t block_q;
 	__u64 offset;
 	__u64 length;
+	u64 id;
 	fl_owner_t owner;
 	__u32 pid;
 	__u16 type;
diff --git a/fs/smb/client/file.c b/fs/smb/client/file.c
index d20655fae6ba..c359ad5f1be4 100644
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
@@ -2151,6 +2153,7 @@ cifs_lock_init(__u64 offset, __u64 length, __u8 type, __u16 flags,
 	lock->type = type;
 	lock->pid = current->tgid;
 	lock->owner = owner;
+	lock->id = atomic64_inc_return(&lock_id_seq);
 	lock->flags = flags;
 	INIT_LIST_HEAD(&lock->blist);
 	init_waitqueue_head(&lock->block_q);
@@ -2343,6 +2346,45 @@ cifs_lock_add_if(struct cifsFileInfo *cfile, struct cifsLockInfo *lock,
 	return rc;
 }
 
+static bool lock_range_stacked(struct cifsFileInfo *cfile,
+			      struct cifsLockInfo *lock)
+{
+	struct cifsLockInfo *li;
+
+	list_for_each_entry(li, &cfile->llist->locks, llist) {
+		if (li != lock && li->offset == lock->offset &&
+		    li->length == lock->length)
+			return true;
+	}
+	return false;
+}
+
+static void cifs_lock_undo(struct cifsFileInfo *cfile, u64 id, unsigned int xid)
+{
+	struct cifsInodeInfo *cinode = CIFS_I(d_inode(cfile->dentry));
+	struct TCP_Server_Info *server;
+	struct cifsLockInfo *li;
+
+	server = tlink_tcon(cfile->tlink)->ses->server;
+	cifs_down_write(&cinode->lock_sem);
+	list_for_each_entry(li, &cfile->llist->locks, llist) {
+		if (li->id != id)
+			continue;
+		if (!cinode->can_cache_brlcks) {
+			if (lock_range_stacked(cfile, li))
+				break;
+			server->ops->mand_lock(xid, cfile, li->offset,
+					       li->length, li->type, 0, 1,
+					       false);
+		}
+		list_del(&li->llist);
+		cifs_del_lock_waiters(li);
+		kfree(li);
+		break;
+	}
+	up_write(&cinode->lock_sem);
+}
+
 #ifdef CONFIG_CIFS_ALLOW_INSECURE_LEGACY
 /*
  * Check if there is another lock that prevents us to set the lock (posix
@@ -2901,6 +2943,7 @@ cifs_setlk(struct file *file, struct file_lock *flock, __u32 type,
 	struct cifs_tcon *tcon = tlink_tcon(cfile->tlink);
 	struct TCP_Server_Info *server = tcon->ses->server;
 	struct inode *inode = d_inode(cfile->dentry);
+	u64 lock_id = 0;
 
 #ifdef CONFIG_CIFS_ALLOW_INSECURE_LEGACY
 	if (posix_lck) {
@@ -2938,6 +2981,7 @@ cifs_setlk(struct file *file, struct file_lock *flock, __u32 type,
 			kfree(lock);
 			return rc;
 		}
+		lock_id = lock->id;
 		if (!rc)
 			goto out;
 
@@ -2981,6 +3025,8 @@ cifs_setlk(struct file *file, struct file_lock *flock, __u32 type,
 				return rc;
 		}
 		rc = locks_lock_file_wait(file, flock);
+		if (rc && lock_id)
+			cifs_lock_undo(cfile, lock_id, xid);
 	}
 	return rc;
 }
-- 
2.56.1

