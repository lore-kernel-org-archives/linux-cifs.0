Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=143.255.12.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797006469;
	b=XsN7kYPk0LLbLnE+J7K9MvajEEqzbEGailwrmdJMP6B3nQy23LKz/pPQ1D63dDnGGE6v
	 0ARnfPk1oCTWyVjF6+cpVfVkYBGy1LB4j81p/8xDImMFkVJWaUH5UFnJgwlVlThthKn9x
	 AthAVFLsAMFWO3l0v41da5r90CVEvP1VYQCEOCimoGimguDBlrIwDhMaXTlKtkJTlruOJ
	 TKvyz7nwGZ0N3+ikbcXPyelNurrcLGCx8Y3vXQqE5bp/yuSsSJtJTFNWhGYJ3k9HLV+hk
	 uKS5nDgEzN5WAmdeAOegmH7P3/tUDEmeGW2xPojpdYQPSZWflvxZNWKakMRIn4Q6nYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797006469;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=aa2nY6dHoJ8prV2J16dlFHtLB6eoFrWA+oFXLJHhIfs=;
	b=UKj+7M66VcAEnFDjUvZNjozhkNWN2hQHGW0hOZ/wPBUZuYR5wKcALdUAv/PNOiqetdLN
	 aIby4HIL7JSaazLeWipHfcac6xExk18vEZBmIoH4K+UM7aSVdgO6yHKu9AJBlsM9Rl5BC
	 WnBotElf5KPt8Y5MQ6O2MsoZ30dcL+vZrimYC+tKgLuyEu+l8plOKAJMYBE4U1dD7zZOz
	 l/dV0UF8FvwG7sXH8lIVkUuE1h1RxNkLjjfCts2VmOmOZMCOrQdVmPJxjUCphYf7L7ywm
	 70Us/iFLZygdddAosO05uGYmFYspDpB7HASXwPstf7C29z6I3xDXhD2J2+pSNQmuSnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=manguebit.org;
	spf=pass smtp.mailfrom=manguebit.org;
	dkim=pass header.d=manguebit.org header.i=@manguebit.org header.a=rsa-sha256 header.s=dkim header.b=6N4jIqY3;
	arc=none smtp.remote-ip=143.255.12.172
Received: from mx1.manguebit.org (mx1.manguebit.org [143.255.12.172])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAA5E606A32D;
	Fri, 11 Dec 2026 16:27:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AAA5E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=manguebit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=manguebit.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=manguebit.org header.i=@manguebit.org header.a=rsa-sha256 header.s=dkim header.b=6N4jIqY3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=manguebit.org; s=dkim; h=Content-Transfer-Encoding:MIME-Version:References:
	In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Content-Type:Reply-To:
	Content-ID:Content-Description;
	bh=aa2nY6dHoJ8prV2J16dlFHtLB6eoFrWA+oFXLJHhIfs=; b=6N4jIqY3ZxmtU4C0IUdlPVlXzp
	+f9dorR+81lmfE/c2fhPEooYMAb3RDSUnnEWZ5pHVka8NligNGMo562YHJIe71XI8GgefW992DMdl
	LG9r0fs0d/wqflOWDulHj19aSA4Q2wGuDshsEWPFyG1NP7e50rJbDJb0FxAAdLnNL68GjFjY72ueV
	pweBuNDleHJo5WGwwKPqB4JFWWxaVuIyLg/WM0EpkMk6sIpGy3pQL90KzBQ1cLDTmpt5uzKuo4rge
	lBzg3C6V8fc4JD0F21aG5YhbyW42cy5zHVR6/fMnNkMzs0r1bY9NEPZ/BUSSGJWfSJwsdQeoVOr84
	W8KXA+LA==;
Received: from pc by mx1.manguebit.org with local (Exim 4.100.1)
	id 1xc3TG-00000000GL2-0f9E;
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
Subject: [PATCH v3 07/10] smb: client: compare lock owners in byte-range lock conflict checks
Date: Fri, 11 Dec 2026 13:27:40 -0300
Message-ID: <20261211162743.1077989-8-pc@manguebit.org>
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

Since deferred close, independent opens of a file may share the same
cifsFileInfo and SMB handle, so comparing fids no longer tells whether
two locks belong to the same owner.  cifs_find_fid_lock_conflict()
therefore lets OFD locks from different opens, or a shared lock on top
of another owner's exclusive lock in the same process, through to the
server, and the VFS rejects them afterwards.  The entry and the server
lock are then left behind and block every later overlapping lock.

Compare lock owners rather than fids/tgids when checking lock requests.

Fixes: c3f207ab29f7 ("cifs: Deferred close for files")
Reported-by: Rob Swindell <rob@synchro.net>
Closes: https://lore.kernel.org/linux-cifs/7a4fe014-a4c8-469c-83bf-17f3b8669920@synchro.net/
Cc: stable@vger.kernel.org
Signed-off-by: Paulo Alcantara <pc@manguebit.org>
---
 fs/smb/client/cifsproto.h |  3 ++-
 fs/smb/client/file.c      | 34 ++++++++++++++++++++++------------
 2 files changed, 24 insertions(+), 13 deletions(-)

diff --git a/fs/smb/client/cifsproto.h b/fs/smb/client/cifsproto.h
index 15123c7b9373..dc27614c4e60 100644
--- a/fs/smb/client/cifsproto.h
+++ b/fs/smb/client/cifsproto.h
@@ -248,7 +248,8 @@ bool cifs_reopen_persistent_handles(struct cifs_tcon *tcon);
 
 bool cifs_find_lock_conflict(struct cifsFileInfo *cfile, __u64 offset,
 			     __u64 length, __u8 type, __u16 flags,
-			     struct cifsLockInfo **conf_lock, int rw_check);
+			     fl_owner_t owner, struct cifsLockInfo **conf_lock,
+			     int rw_check);
 void cifs_add_pending_open(struct cifs_fid *fid, struct tcon_link *tlink,
 			   struct cifs_pending_open *open);
 void cifs_add_pending_open_locked(struct cifs_fid *fid,
diff --git a/fs/smb/client/file.c b/fs/smb/client/file.c
index 0fee8b57bb4a..dd787bc82b48 100644
--- a/fs/smb/client/file.c
+++ b/fs/smb/client/file.c
@@ -2171,11 +2171,19 @@ cifs_del_lock_waiters(struct cifsLockInfo *lock)
 #define CIFS_READ_OP	1
 #define CIFS_WRITE_OP	2
 
+static inline bool same_lock_owner(struct cifsLockInfo *li,
+				   fl_owner_t owner, int rw_check)
+{
+	if (rw_check == CIFS_LOCK_OP)
+		return li->owner == owner;
+	return current->tgid == li->pid;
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
@@ -2195,10 +2203,12 @@ cifs_find_fid_lock_conflict(struct cifs_fid_locks *fdlocks, __u64 offset,
 		}
 		if ((type & server->vals->shared_lock_type) &&
 		    ((server->ops->compare_fids(cfile, cur_cfile) &&
-		     current->tgid == li->pid) || type == li->type))
+		      same_lock_owner(li, owner, rw_check)) ||
+		     type == li->type))
 			continue;
 		if (rw_check == CIFS_LOCK_OP &&
 		    (flags & FL_OFDLCK) && (li->flags & FL_OFDLCK) &&
+		    li->owner == owner &&
 		    server->ops->compare_fids(cfile, cur_cfile))
 			continue;
 		if (conf_lock)
@@ -2213,7 +2223,7 @@ cifs_find_fid_lock_conflict(struct cifs_fid_locks *fdlocks, __u64 offset,
 
 bool
 cifs_find_lock_conflict(struct cifsFileInfo *cfile, __u64 offset, __u64 length,
-			__u8 type, __u16 flags,
+			__u8 type, __u16 flags, fl_owner_t owner,
 			struct cifsLockInfo **conf_lock, int rw_check)
 {
 	bool rc = false;
@@ -2222,8 +2232,8 @@ cifs_find_lock_conflict(struct cifsFileInfo *cfile, __u64 offset, __u64 length,
 
 	list_for_each_entry(cur, &cinode->llist, llist) {
 		rc = cifs_find_fid_lock_conflict(cur, offset, length, type,
-						 flags, cfile, conf_lock,
-						 rw_check);
+						 flags, owner, cfile,
+						 conf_lock, rw_check);
 		if (rc)
 			break;
 	}
@@ -2251,8 +2261,8 @@ cifs_lock_test(struct cifsFileInfo *cfile, __u64 offset, __u64 length,
 	down_read(&cinode->lock_sem);
 
 	exist = cifs_find_lock_conflict(cfile, offset, length, type,
-					flock->c.flc_flags, &conf_lock,
-					CIFS_LOCK_OP);
+					flock->c.flc_flags, flock->c.flc_owner,
+					&conf_lock, CIFS_LOCK_OP);
 	if (exist) {
 		flock->fl_start = conf_lock->offset;
 		flock->fl_end = conf_lock->offset + conf_lock->length - 1;
@@ -2299,8 +2309,8 @@ cifs_lock_add_if(struct cifsFileInfo *cfile, struct cifsLockInfo *lock,
 	cifs_down_write(&cinode->lock_sem);
 
 	exist = cifs_find_lock_conflict(cfile, lock->offset, lock->length,
-					lock->type, lock->flags, &conf_lock,
-					CIFS_LOCK_OP);
+					lock->type, lock->flags, lock->owner,
+					&conf_lock, CIFS_LOCK_OP);
 	if (!exist && cinode->can_cache_brlcks) {
 		struct cifs_tcon *tcon = tlink_tcon(cfile->tlink);
 
@@ -3585,7 +3595,7 @@ cifs_writev(struct kiocb *iocb, struct iov_iter *from)
 	if ((cifs_sb_flags(cifs_sb) & CIFS_MOUNT_NOPOSIXBRL) &&
 	    (cifs_find_lock_conflict(cfile, iocb->ki_pos, iov_iter_count(from),
 				     server->vals->exclusive_lock_type, 0,
-				     NULL, CIFS_WRITE_OP))) {
+				     NULL, NULL, CIFS_WRITE_OP))) {
 		rc = -EACCES;
 		goto out;
 	}
@@ -3768,7 +3778,7 @@ cifs_strict_readv(struct kiocb *iocb, struct iov_iter *to)
 		if (!cifs_find_lock_conflict(
 			    cfile, iocb->ki_pos, iov_iter_count(to),
 			    tcon->ses->server->vals->shared_lock_type,
-			    0, NULL, CIFS_READ_OP))
+			    0, NULL, NULL, CIFS_READ_OP))
 			rc = netfs_unbuffered_read_iter_locked(iocb, to);
 		up_read(&cinode->lock_sem);
 		netfs_end_io_direct(inode);
@@ -3781,7 +3791,7 @@ cifs_strict_readv(struct kiocb *iocb, struct iov_iter *to)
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

