Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=143.255.12.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797087978;
	b=zWRXLT7mLjONUK7kyE/6azNUHPBq3+WAuQYp+F7GyKBELEIBuNGwt3Tphfdkhl8JxGvS
	 qygFMp+bXqbzpbw505xB4YSFsjoqiaNRGrSN8jdCCeW8qXz+y5AeHghkx1Hn8jXm8i/OE
	 BxUhuVD2G8ZVDWo3+rW1rOBLzg2gujd86sodwPo/cviZW3ykIBjiNM8oLWrd7h3lEmjG3
	 V+odipiSZ6Oz3aLhnkyyGAM2mxRKZ1PLUNpnSVefQFRoCn+U0JFAET73FkDthOfMZDkXR
	 LEI0cP76tThsrh4ZQ9uYjYbPG69lLGRkDwxrFPtftDngGZNMGdzg5nARv9UEIS+bfJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797087978;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=gGh3tF4jEAfx66q6UNWKwYY28T92cvG1CkIAzBO5O+Y=;
	b=WvzUOzvDRPusojdxsBxNJ0aK440XfpwmQDKxBhE0ApnViBb4VOFVCkAXRniD100o3E6f
	 gCDxXHO6wQOYJwhUeKMru5IK3x2etLuQp8Ssm+A7RJ2C4RsX5Lx0NQVJMpBtvcvSnDeJe
	 oSp/as+gZho+LgAUTLmiCxaFICmz9h2qCTq6xPlT+vDBto0FdfmgSdkrPj4iRwC0Ng22+
	 D+1bj7+dJ0P9s3lCS8Nknib/3EYWbN2YjQM3Cbikc1ZenS1irgwEbXTXK5SZnEPwoLRuD
	 NSUTPhMrjHe0yPc1TIBWAW6aGQcnTEoYkdCpztTmgJqfhaG9dLdtnswGznj7s19rkXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=manguebit.org;
	spf=pass smtp.mailfrom=manguebit.org;
	dkim=pass header.d=manguebit.org header.i=@manguebit.org header.a=rsa-sha256 header.s=dkim header.b="S0/jkO++";
	arc=none smtp.remote-ip=143.255.12.172
Received: from mx1.manguebit.org (mx1.manguebit.org [143.255.12.172])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 100AB606A329;
	Sat, 12 Dec 2026 15:06:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 100AB606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=manguebit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=manguebit.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=manguebit.org header.i=@manguebit.org header.a=rsa-sha256 header.s=dkim header.b=S0/jkO++
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=manguebit.org; s=dkim; h=Content-Transfer-Encoding:MIME-Version:References:
	In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Content-Type:Reply-To:
	Content-ID:Content-Description;
	bh=gGh3tF4jEAfx66q6UNWKwYY28T92cvG1CkIAzBO5O+Y=; b=S0/jkO++SuOkMDTCurmn45RhiC
	ykTi2tNYA/FyRvRiiGtAVXn/9cWeJ06S2E/gCxhVzJchNVsgim8Xl7CE8Z050WMIIkZW6bbTjEax8
	Pafa65cPI8WtqqJD7r5wYoFzdxVhwzcRxpsQ3poZWYrocIDiVxidchHiopjtdvCBcbLwkDNggUGHM
	qU9ekBH5waq4BEicY3Zj5RTDy3rXQ7QS78NtUyvdPEvABri+yv4wlzyS7PV8xfKiBTRxYAl9GF0Fd
	2wEcmh+9iLyyggdpx1hEYN8KYFPGTONpNaDZCf9/0GsaY+hZysDaPdXbz7c6m62sToozOGEN4L3J9
	FhduCPVQ==;
Received: from pc by mx1.manguebit.org with local (Exim 4.100.1)
	id 1xcOft-00000000Kx6-3ttP;
	Sat, 12 Dec 2026 12:06:13 -0300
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
Subject: [PATCH v4 09/12] smb: client: compare lock owners in byte-range lock conflict checks
Date: Sat, 12 Dec 2026 12:06:07 -0300
Message-ID: <20261212150610.1422288-10-pc@manguebit.org>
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

Since deferred close, independent opens of a file may share the same
cifsFileInfo and SMB handle, so comparing fids no longer tells whether
two locks belong to the same owner.  cifs_find_fid_lock_conflict()
therefore lets OFD locks from different opens, or a shared lock on top
of another owner's exclusive lock in the same process, through to the
server, and the VFS rejects them afterwards.  The entry and the server
lock are then left behind and block every later overlapping lock.

Compare lock owners rather than fids/tgids when checking lock requests.
A flock lock and a POSIX or OFD lock never conflict in the VFS, so keep
letting a shared one stack on the other through the same handle in the
same process.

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
index 54cd61ca3c9f..c4e98bac8654 100644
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
index b4f3fd9a3d02..10390c7c3d35 100644
--- a/fs/smb/client/file.c
+++ b/fs/smb/client/file.c
@@ -2219,11 +2219,20 @@ cifs_del_lock_waiters(struct cifsLockInfo *lock)
 #define CIFS_READ_OP	1
 #define CIFS_WRITE_OP	2
 
+static inline bool may_stack_lock(struct cifsLockInfo *li, fl_owner_t owner,
+				  __u16 flags, int rw_check)
+{
+	if (rw_check != CIFS_LOCK_OP)
+		return current->tgid == li->pid;
+	return li->owner == owner ||
+	       (((li->flags ^ flags) & FL_FLOCK) && li->pid == current->tgid);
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
@@ -2243,10 +2252,12 @@ cifs_find_fid_lock_conflict(struct cifs_fid_locks *fdlocks, __u64 offset,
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
@@ -2261,7 +2272,7 @@ cifs_find_fid_lock_conflict(struct cifs_fid_locks *fdlocks, __u64 offset,
 
 bool
 cifs_find_lock_conflict(struct cifsFileInfo *cfile, __u64 offset, __u64 length,
-			__u8 type, __u16 flags,
+			__u8 type, __u16 flags, fl_owner_t owner,
 			struct cifsLockInfo **conf_lock, int rw_check)
 {
 	bool rc = false;
@@ -2270,8 +2281,8 @@ cifs_find_lock_conflict(struct cifsFileInfo *cfile, __u64 offset, __u64 length,
 
 	list_for_each_entry(cur, &cinode->llist, llist) {
 		rc = cifs_find_fid_lock_conflict(cur, offset, length, type,
-						 flags, cfile, conf_lock,
-						 rw_check);
+						 flags, owner, cfile,
+						 conf_lock, rw_check);
 		if (rc)
 			break;
 	}
@@ -2299,8 +2310,8 @@ cifs_lock_test(struct cifsFileInfo *cfile, __u64 offset, __u64 length,
 	down_read(&cinode->lock_sem);
 
 	exist = cifs_find_lock_conflict(cfile, offset, length, type,
-					flock->c.flc_flags, &conf_lock,
-					CIFS_LOCK_OP);
+					flock->c.flc_flags, flock->c.flc_owner,
+					&conf_lock, CIFS_LOCK_OP);
 	if (exist) {
 		flock->fl_start = conf_lock->offset;
 		flock->fl_end = conf_lock->offset + conf_lock->length - 1;
@@ -2347,8 +2358,8 @@ cifs_lock_add_if(struct cifsFileInfo *cfile, struct cifsLockInfo *lock,
 	cifs_down_write(&cinode->lock_sem);
 
 	exist = cifs_find_lock_conflict(cfile, lock->offset, lock->length,
-					lock->type, lock->flags, &conf_lock,
-					CIFS_LOCK_OP);
+					lock->type, lock->flags, lock->owner,
+					&conf_lock, CIFS_LOCK_OP);
 	if (!exist && cinode->can_cache_brlcks) {
 		struct cifs_tcon *tcon = tlink_tcon(cfile->tlink);
 
@@ -3633,7 +3644,7 @@ cifs_writev(struct kiocb *iocb, struct iov_iter *from)
 	if ((cifs_sb_flags(cifs_sb) & CIFS_MOUNT_NOPOSIXBRL) &&
 	    (cifs_find_lock_conflict(cfile, iocb->ki_pos, iov_iter_count(from),
 				     server->vals->exclusive_lock_type, 0,
-				     NULL, CIFS_WRITE_OP))) {
+				     NULL, NULL, CIFS_WRITE_OP))) {
 		rc = -EACCES;
 		goto out;
 	}
@@ -3814,7 +3825,7 @@ cifs_strict_readv(struct kiocb *iocb, struct iov_iter *to)
 		if (!cifs_find_lock_conflict(
 			    cfile, iocb->ki_pos, iov_iter_count(to),
 			    tcon->ses->server->vals->shared_lock_type,
-			    0, NULL, CIFS_READ_OP))
+			    0, NULL, NULL, CIFS_READ_OP))
 			rc = netfs_unbuffered_read_iter_locked(iocb, to);
 		up_read(&cinode->lock_sem);
 		netfs_end_io_direct(inode);
@@ -3827,7 +3838,7 @@ cifs_strict_readv(struct kiocb *iocb, struct iov_iter *to)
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

