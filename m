Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=143.255.12.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796935936;
	b=UyrASw94YLcz37r00SBZPgkWnl1xbFGwGrgN3uTuCo/HWWHmQlGM+BjU1TUO5kBavIeM
	 hdjSdp5wKHitcFhyLr9BMRSfRH1iM3GB/0MVEnZwA/F8LsSclCjaKuLxtB/h4WbRKkxjn
	 NMgw05pmdR+fzgu5rM66MiprFG638REZDpUKmGMl8gY5x/hg3yPnmcPWN97DL/QekZyUk
	 PH6EaTwGAe1C3wDmZu2BmixFNHfPZXX20S9biVq1HVOTay7RlgZ0vsU1QFJQrcVlnbCdE
	 LY2B3qUEl8nlfHfIKchI+E+bfCft991TtMwmQashEEMy39AnR0zZKHozEd3wxiQbgYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796935936;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ImqTB9FxaMYBhsQIR/4lFCLBBGs3FPKSb7B/fJNq8zI=;
	b=If3zXgyx/eMDI47S/r2BpHMYF7AHh0hU/QLbWHBbDXGIEpZqvfKTsuG5+mlkerq4uxC7
	 vZoP7QgVAYUqYbrze7GAoyH/rLR0IR7P7UKNkoRlPtRY2a6VdO7KtxhH2dCHEFQ6pAqxx
	 VoquWegQAvVvksJKRMgmetkr/tHZyRJ0XIN380EzbeJdUyVy40wb9WBtFe07ouNiXg4O+
	 MLkuynEiHTevWAlkJNdvJcPKSzUbNEsycqsGupssu5RTeQCI9aalgYmJu/Pr9biKLZC+C
	 UjzuNOBG3jzTO4n63cZggLX94GsS7MbJ51GAE/RSAGXJ7IzDHXxe+scBpXCCrNWcQcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=manguebit.org;
	spf=pass smtp.mailfrom=manguebit.org;
	dkim=pass header.d=manguebit.org header.i=@manguebit.org header.a=rsa-sha256 header.s=dkim header.b=nISgIEv7;
	arc=none smtp.remote-ip=143.255.12.172
Received: from mx1.manguebit.org (mx1.manguebit.org [143.255.12.172])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8F1F606A31A;
	Thu, 10 Dec 2026 20:52:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8F1F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=manguebit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=manguebit.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=manguebit.org header.i=@manguebit.org header.a=rsa-sha256 header.s=dkim header.b=nISgIEv7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=manguebit.org; s=dkim; h=Content-Transfer-Encoding:MIME-Version:References:
	In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Content-Type:Reply-To:
	Content-ID:Content-Description;
	bh=ImqTB9FxaMYBhsQIR/4lFCLBBGs3FPKSb7B/fJNq8zI=; b=nISgIEv7g3o7MP6FO19F4eF3rD
	/kJaGkbKXchdtAsQkxhljV7aRflYYe6+25ax6JlJ9MBAqAtexMTUkKrNWfLLWvsOLwMsXGYgHHwRM
	byibrOTsocD9lKvTqjXPujJxMxYCYL1NP6gwXCQ/0lh+2pjL5pkmDqKegkQ+coKcJuUJ4sjWIU06x
	45rUnh9OWHdwwfsN2gKPMrhKtRe+FOdbYr6CRJcy3nqPuYp9phtiRqk/Eoj9sEL/cuaz9ggbofWa8
	iDkd/sH+kR0zolDW1+R2ZZ2cCZBZGnR0ck5x0cm/6R9qMdHyKNlQJclqZyqTfHwZ0GUnQZkp34Vih
	tdOyV1og==;
Received: from pc by mx1.manguebit.org with local (Exim 4.100.1)
	id 1xbl7W-00000000BEi-0G1T;
	Thu, 10 Dec 2026 17:52:06 -0300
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
Subject: [PATCH v2 4/5] smb: client: drop the byte-range lock if the VFS rejects it
Date: Thu, 10 Dec 2026 17:52:03 -0300
Message-ID: <20261210205204.811155-5-pc@manguebit.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210205204.811155-1-pc@manguebit.org>
References: <20261210205204.811155-1-pc@manguebit.org>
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
taken before the entry is published, as it may be freed and its memory
reused meanwhile.  Keep the entry if the unlock fails, or if the same
owner holds another lock on the same range, which the server would
release instead.

Fixes: 00b8c95b6807 ("cifs: potential missing check for posix_lock_file_wait")
Cc: stable@vger.kernel.org
Signed-off-by: Paulo Alcantara <pc@manguebit.org>
---
 fs/smb/client/cifsglob.h |  1 +
 fs/smb/client/file.c     | 49 ++++++++++++++++++++++++++++++++++++++++
 2 files changed, 50 insertions(+)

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
index 21047ea4eaba..b3d30f9a6191 100644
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
@@ -2343,6 +2346,48 @@ cifs_lock_add_if(struct cifsFileInfo *cfile, struct cifsLockInfo *lock,
 	return rc;
 }
 
+static bool lock_range_stacked(struct cifsFileInfo *cfile,
+			      struct cifsLockInfo *lock)
+{
+	struct cifsLockInfo *li;
+
+	list_for_each_entry(li, &cfile->llist->locks, llist) {
+		if (li != lock && li->owner == lock->owner &&
+		    li->offset == lock->offset && li->length == lock->length)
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
+	int rc;
+
+	server = tlink_tcon(cfile->tlink)->ses->server;
+	cifs_down_write(&cinode->lock_sem);
+	list_for_each_entry(li, &cfile->llist->locks, llist) {
+		if (li->id != id)
+			continue;
+		if (!cinode->can_cache_brlcks) {
+			if (lock_range_stacked(cfile, li))
+				break;
+			rc = server->ops->mand_lock(xid, cfile, li->offset,
+						    li->length, li->type, 0, 1,
+						    false);
+			if (rc)
+				break;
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
@@ -2901,6 +2946,7 @@ cifs_setlk(struct file *file, struct file_lock *flock, __u32 type,
 	struct cifs_tcon *tcon = tlink_tcon(cfile->tlink);
 	struct TCP_Server_Info *server = tcon->ses->server;
 	struct inode *inode = d_inode(cfile->dentry);
+	u64 lock_id = 0;
 
 #ifdef CONFIG_CIFS_ALLOW_INSECURE_LEGACY
 	if (posix_lck) {
@@ -2932,6 +2978,7 @@ cifs_setlk(struct file *file, struct file_lock *flock, __u32 type,
 				      flock->c.flc_flags, flock->c.flc_owner);
 		if (!lock)
 			return -ENOMEM;
+		lock_id = lock->id;
 
 		rc = cifs_lock_add_if(cfile, lock, wait_flag, xid);
 		if (rc < 0) {
@@ -2981,6 +3028,8 @@ cifs_setlk(struct file *file, struct file_lock *flock, __u32 type,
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

