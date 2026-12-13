Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=143.255.12.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797178534;
	b=1lOEXf+RVwmzFpeAE7FlepH4wugOp/S6vIoT8Yv5Wa1rZAer7uwB3uVK4uqwokL637AL
	 XTpCOFWudwchUkRGuTmDfMy4de63ET8Z+Nz1JekRISJryyycNJxD7EjVd/Ae9m5iS8PDv
	 D/j1pmArclhINo3geR8CE6fJWgc0M8uhvFYtwtZr0IXIcyMtXDH+PsmIaT7ZaBCA5cRRU
	 jXywLH0KrEt70aSUYUTht+JeF5VCBcULU6ks21OfYzLxuS5cZEwquQ6Y/ZiwLhYkLcbqF
	 LTDjKSNuCZAaX8LyxBoQaVTdrjDAmlz/OF3M5g7UO6hSI5M99lBvLBzxfBYKT/zDE8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797178534;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0tVQNJYiZqUZ7NhYYyiIHHjaz6dMfBC9rsBgArIIpz8=;
	b=bNfWuOBjLpqorKdQCsiJl7SbCuOfaXE5Bz0yEA43he7ax78liRLAZQKrRe26s7SxrV3O
	 OE09+4ytOJVzOXZyEEKyR37B6mAqpDHYwGyf4RYgQ0Rcf4AlDovzyJxFjkl4QxeRxwCgs
	 KOqBAcnmoasXhVl9v1pC1vqtYdgP5Tlz6fM26zozqDZt6GvCWBDxlyVZQttSN54QYTV6x
	 tYhqdZK/oIEKOG1zUM7xKl/Frmm9vmEvFcLgyK9p/KEV4eUBzD42CdNogctpW68NRAr32
	 cLvDrjQ/XP75Erm41+YdEOzH4fZOu31NsOzSqtnZMrgvzvsW7C8qcOZo3fsg7647HXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=manguebit.org;
	spf=pass smtp.mailfrom=manguebit.org;
	dkim=pass header.d=manguebit.org header.i=@manguebit.org header.a=rsa-sha256 header.s=dkim header.b="htWVgzJ/";
	arc=none smtp.remote-ip=143.255.12.172
Received: from mx1.manguebit.org (mx1.manguebit.org [143.255.12.172])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25E3F606A6A0;
	Sun, 13 Dec 2026 16:15:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25E3F606A6A0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=manguebit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=manguebit.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=manguebit.org header.i=@manguebit.org header.a=rsa-sha256 header.s=dkim header.b=htWVgzJ/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=manguebit.org; s=dkim; h=Content-Transfer-Encoding:MIME-Version:References:
	In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Content-Type:Reply-To:
	Content-ID:Content-Description;
	bh=0tVQNJYiZqUZ7NhYYyiIHHjaz6dMfBC9rsBgArIIpz8=; b=htWVgzJ/HyI8G+eHWuMsBLSOya
	OOZzvFy+MzJtmh6eo3jKML91Z68N9EcEetzicNm9pgmFTvOlWEwUBynw6StiBbqLSESNZoz4buZ5J
	yTA8u9GYi+BQfqXZq98Nv36gtSJXJvpJyVZeNBoPW7rIUe9ksm3QdVzjs/a1zRdPugcXrRiQ7uPt8
	+kUmGENBtYIX3JIWLJrMMizufhqFd3kbrhCr4MQ9Vhhrs/3Zzi0sM9MH9owJISZfgD2zBvqC7cloW
	60rtCxJ/k7U1Eq9tHT4m2BDvscq/+VJg/oRUn5PRATREwlFUhl983bB3OfrVEK6DRb3rNSycDVvUO
	niniz7SQ==;
Received: from pc by mx1.manguebit.org with local (Exim 4.100.1)
	id 1xcmEN-00000000PQZ-2uBa;
	Sun, 13 Dec 2026 13:15:23 -0300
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
	Zorro Lang <zlang@redhat.com>,
	stable@vger.kernel.org
Subject: [PATCH v5 08/12] smb: client: match byte-range unlocks by lock owner
Date: Sun, 13 Dec 2026 13:15:16 -0300
Message-ID: <20261213161520.1603884-9-pc@manguebit.org>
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
index 700c880091ff..6f0f3cd7ce8c 100644
--- a/fs/smb/client/cifsglob.h
+++ b/fs/smb/client/cifsglob.h
@@ -1387,6 +1387,7 @@ struct cifsLockInfo {
 	wait_queue_head_t block_q;
 	__u64 offset;
 	__u64 length;
+	fl_owner_t owner;
 	__u32 pid;
 	__u16 type;
 	__u16 flags;
diff --git a/fs/smb/client/file.c b/fs/smb/client/file.c
index 12e337b3da7a..072f593de3ed 100644
--- a/fs/smb/client/file.c
+++ b/fs/smb/client/file.c
@@ -2185,7 +2185,8 @@ int cifs_closedir(struct inode *inode, struct file *file)
 }
 
 static struct cifsLockInfo *
-cifs_lock_init(__u64 offset, __u64 length, __u8 type, __u16 flags)
+cifs_lock_init(__u64 offset, __u64 length, __u8 type, __u16 flags,
+	       fl_owner_t owner)
 {
 	struct cifsLockInfo *lock =
 		kmalloc_obj(struct cifsLockInfo);
@@ -2195,6 +2196,7 @@ cifs_lock_init(__u64 offset, __u64 length, __u8 type, __u16 flags)
 	lock->length = length;
 	lock->type = type;
 	lock->pid = current->tgid;
+	lock->owner = owner;
 	lock->flags = flags;
 	INIT_LIST_HEAD(&lock->blist);
 	init_waitqueue_head(&lock->block_q);
@@ -2857,7 +2859,7 @@ cifs_unlock_range(struct cifsFileInfo *cfile, struct file_lock *flock,
 			    (flock->fl_start + length) <
 			    (li->offset + li->length))
 				continue;
-			if (current->tgid != li->pid)
+			if (li->owner != flock->c.flc_owner)
 				continue;
 			if (types[i] != li->type)
 				continue;
@@ -2963,7 +2965,7 @@ cifs_setlk(struct file *file, struct file_lock *flock, __u32 type,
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

