Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=143.255.12.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796935936;
	b=BB27QDOw0jgJjMJQYxQRgDtlYs/WTAf5E8somXHsM/rPOu5u3gsyvElia5EJxMAGfpAS
	 23LTFQHMu1cv9knMn5dxrh3l2dKmZrbEjI2wSzG623DqNqSixOIg0QhPZdvgK7PvlJw53
	 4eLr6571eIQPghLb3IvNfCexepatpsEb2zxMvWHhkylzH+tPvQhKlglcGux2PpfbX7kVl
	 7L7PKrz+IQuvnc9gilm9rFi6Y3prbzlYChKSPnEUOkLoiKEgHBVDHdY7LvZjarE4VtiRD
	 GSfzbhSZJGNuAghrbQEM+qWJSOzo2IXZLTr+wAGH9+0a1OyC/eWg0QMR2iTyxotycMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796935936;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4WXpTgJ+AQbs4Ybcz15dn1avNQbQF1as/eJ/W42nijw=;
	b=Ngpn0GVO/ogZIw6khFKbuuV9IAzFSRa/G3mRJazVKcOHAxHFmcqAl1Tx7JGA9BaDz2kh
	 O8fHCn8ctZAJubbVYLeN8uBmV0/E3tyPXQmnDfu4w9XlO0uIyHqjTGYmsuw3T/jYdrY5o
	 9KIyv57rA9cv/4ARyucaMrX+fkdBa6Z30bNPsQAsvV0lR9LsqUZ+7Jw/sJOC+3L27Ngkc
	 X8aGGAhB/Bf89K5FY7IB4eSbuDswTCFjTtuTobJ1jycXRNmmyMREyf+uUypKsCeWAdgoG
	 GDtswB4zhpM8+hIMC9kZhCJNS3DpgvHEE81FSxVV929F5gkEXj2FuqEex2V5Je7nXhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=manguebit.org;
	spf=pass smtp.mailfrom=manguebit.org;
	dkim=pass header.d=manguebit.org header.i=@manguebit.org header.a=rsa-sha256 header.s=dkim header.b=OpDcZx2A;
	arc=none smtp.remote-ip=143.255.12.172
Received: from mx1.manguebit.org (mx1.manguebit.org [143.255.12.172])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9106606A329;
	Thu, 10 Dec 2026 20:52:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9106606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=manguebit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=manguebit.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=manguebit.org header.i=@manguebit.org header.a=rsa-sha256 header.s=dkim header.b=OpDcZx2A
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=manguebit.org; s=dkim; h=Content-Transfer-Encoding:MIME-Version:References:
	In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Content-Type:Reply-To:
	Content-ID:Content-Description;
	bh=4WXpTgJ+AQbs4Ybcz15dn1avNQbQF1as/eJ/W42nijw=; b=OpDcZx2AEhyPkg4v0CXwzBTodz
	K94b0ZMkcnDkXyDoIb7YHAbfoDwhkrBYvFbe2xpc6e/bKR6KBa903YReVcoQOMAY5kxjd1+LmDsBl
	K36vhvJEnoGuvAXb4c+z8AqNZ4EVitpkZZhkguHfp/MesgHMgmpVXKK8DCmaGtL2OIuceQu2JaBqw
	lxEcWTR9szsklUziNl9MSFQEpUVFaI8gu0DUlQUC5AZWdiaNXycTtTdwEQJXrStRCT1+yKcGkBNk6
	fXkpupaihPRs1StWLdGHTl5lBRkQOg9N8W9JPErrNiGtDESnrikV0gXd0ACTRIw2zA+jkFr3ul0JR
	3+StmVyQ==;
Received: from pc by mx1.manguebit.org with local (Exim 4.100.1)
	id 1xbl7V-00000000BEY-1Vq8;
	Thu, 10 Dec 2026 17:52:05 -0300
From: Paulo Alcantara <pc@manguebit.org>
To: linux-cifs@vger.kernel.org
Cc: David Howells <dhowells@redhat.com>,
	Namjae Jeon <linkinjeon@kernel.org>,
	Ronnie Sahlberg <ronniesahlberg@gmail.com>,
	Shyam Prasad N <sprasad@microsoft.com>,
	Tom Talpey <tom@talpey.com>,
	Bharath SM <bharathsm@microsoft.com>,
	Rob Swindell <rob@synchro.net>,
	Zorro Lang <zlang@redhat.com>,
	stable@vger.kernel.org
Subject: [PATCH v2 2/5] smb: client: match byte-range unlocks by lock owner
Date: Thu, 10 Dec 2026 17:52:01 -0300
Message-ID: <20261210205204.811155-3-pc@manguebit.org>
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

cifs_unlock_range() and smb2_unlock_range() only drop the client's lock
entries taken by current->tgid, and commit 0667059d0b4a ("cifs: allow
unlock flock and OFD lock across fork") only exempted explicit flock/OFD
unlocks.  When the last close comes from another task, e.g. a child
closing an inherited fd under an OFD lock or a CLONE_FILES sibling
closing an fd under a POSIX lock, the VFS releases the lock but cifs
keeps the entry.  Later lockers conflict with it and an F_SETLKW waiter
sleeps forever in cifs_lock_add_if(), as seen with generic/478.

Record the VFS lock owner and match unlocks against it.

Reported-by: Zorro Lang <zlang@redhat.com>
Closes: https://lore.kernel.org/linux-cifs/20250817141309.bqoti4r2s57d3zkc@dell-per750-06-vm-08.rhts.eng.pek2.redhat.com/
Fixes: f7ba7fe685bc ("CIFS: Add brlock support for SMB2")
Fixes: 03776f4516bc ("CIFS: Simplify byte range locking code")
Cc: stable@vger.kernel.org
Signed-off-by: Paulo Alcantara <pc@manguebit.org>
---
 fs/smb/client/cifsglob.h | 1 +
 fs/smb/client/file.c     | 8 +++++---
 fs/smb/client/smb2file.c | 9 ++-------
 3 files changed, 8 insertions(+), 10 deletions(-)

diff --git a/fs/smb/client/cifsglob.h b/fs/smb/client/cifsglob.h
index 3bfa9b1bacf5..b5ef4d7dc189 100644
--- a/fs/smb/client/cifsglob.h
+++ b/fs/smb/client/cifsglob.h
@@ -1385,6 +1385,7 @@ struct cifsLockInfo {
 	wait_queue_head_t block_q;
 	__u64 offset;
 	__u64 length;
+	fl_owner_t owner;
 	__u32 pid;
 	__u16 type;
 	__u16 flags;
diff --git a/fs/smb/client/file.c b/fs/smb/client/file.c
index 3ccf7716eec4..86ff74624645 100644
--- a/fs/smb/client/file.c
+++ b/fs/smb/client/file.c
@@ -2139,7 +2139,8 @@ int cifs_closedir(struct inode *inode, struct file *file)
 }
 
 static struct cifsLockInfo *
-cifs_lock_init(__u64 offset, __u64 length, __u8 type, __u16 flags)
+cifs_lock_init(__u64 offset, __u64 length, __u8 type, __u16 flags,
+	       fl_owner_t owner)
 {
 	struct cifsLockInfo *lock =
 		kmalloc_obj(struct cifsLockInfo);
@@ -2149,6 +2150,7 @@ cifs_lock_init(__u64 offset, __u64 length, __u8 type, __u16 flags)
 	lock->length = length;
 	lock->type = type;
 	lock->pid = current->tgid;
+	lock->owner = owner;
 	lock->flags = flags;
 	INIT_LIST_HEAD(&lock->blist);
 	init_waitqueue_head(&lock->block_q);
@@ -2811,7 +2813,7 @@ cifs_unlock_range(struct cifsFileInfo *cfile, struct file_lock *flock,
 			    (flock->fl_start + length) <
 			    (li->offset + li->length))
 				continue;
-			if (current->tgid != li->pid)
+			if (li->owner != flock->c.flc_owner)
 				continue;
 			if (types[i] != li->type)
 				continue;
@@ -2917,7 +2919,7 @@ cifs_setlk(struct file *file, struct file_lock *flock, __u32 type,
 		struct cifsLockInfo *lock;
 
 		lock = cifs_lock_init(flock->fl_start, length, type,
-				      flock->c.flc_flags);
+				      flock->c.flc_flags, flock->c.flc_owner);
 		if (!lock)
 			return -ENOMEM;
 
diff --git a/fs/smb/client/smb2file.c b/fs/smb/client/smb2file.c
index 764cfd894ad0..31a327d72d33 100644
--- a/fs/smb/client/smb2file.c
+++ b/fs/smb/client/smb2file.c
@@ -329,13 +329,8 @@ smb2_unlock_range(struct cifsFileInfo *cfile, struct file_lock *flock,
 		    (flock->fl_start + length) <
 		    (li->offset + li->length))
 			continue;
-		if (current->tgid != li->pid)
-			/*
-			 * flock and OFD lock are associated with an open
-			 * file description, not the process.
-			 */
-			if (!(flock->c.flc_flags & (FL_FLOCK | FL_OFDLCK)))
-				continue;
+		if (li->owner != flock->c.flc_owner)
+			continue;
 		if (cinode->can_cache_brlcks) {
 			/*
 			 * We can cache brlock requests - simply remove a lock
-- 
2.56.1

