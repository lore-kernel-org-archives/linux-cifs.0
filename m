Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=143.255.12.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797087978;
	b=LBeXaj3zuEGuSOJHFWf6Ec7ornCLE53gaxR9M9AsEC1iFfOdMxJ6/us57rJOGH1quypT
	 2/h5TGsa3tE//mekpuOYLJJp8QUGFv4wQAUhI1fX2+pziZXDY6fH6KFn23995f5Xj9xfn
	 L6dGNtLVghT2ydZRgcuWoHJv2VQaYNvPXVepQAr1xcpPzXOiqYpgKmCFZPUjIJzp+c0PJ
	 SVVVwcOujcmPHyDW+oJiado140fgZu0UFdzyDX+BTPRYhDZAqRYgHghDKXbCp/zkiek2c
	 gA4CXJubVI/ZffniBdQF+9wmdkj4rF+vNqz5GELwkmr/R80L5oTE3Y5dEzhsiZYei0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797087978;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ogHgoIgb8OrbHb8JmCn4dni2rHVHLEsSS1cgcD5sR5A=;
	b=XUXXWWbkviz6kvpzEZ4xg1PV9ZIa+AbLAXVrwf8Lx06yYy2T/dMgGe8EMR8hnAERBoZY
	 d0hq8KBiWm5899DifQgf5ZgtiN+if/jqvhDJmLEy0zgngVrhBJ4Dhk4PKnt2WH2TgKtVc
	 oChnv5YQeOr3ytn63lSVtNrQBAgU4bZIIXgZSEIYoTXbNMQOoDQYkdTMvLskfTADrxnOc
	 HWg7eq38uh30up2LEff8wPua/CM342wdQgzARdokl01ROs6UD8Hy439rFyZr4APgLxmyJ
	 c2xqYLVj4UiSeb5TVSuRp9obEVFuJo3//sBk+Zu8uMutOq92cP4g6QcmVfjw+x+1vYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=manguebit.org;
	spf=pass smtp.mailfrom=manguebit.org;
	dkim=pass header.d=manguebit.org header.i=@manguebit.org header.a=rsa-sha256 header.s=dkim header.b=gJ2Kn3Ds;
	arc=none smtp.remote-ip=143.255.12.172
Received: from mx1.manguebit.org (mx1.manguebit.org [143.255.12.172])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1011E606A32F;
	Sat, 12 Dec 2026 15:06:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1011E606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=manguebit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=manguebit.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=manguebit.org header.i=@manguebit.org header.a=rsa-sha256 header.s=dkim header.b=gJ2Kn3Ds
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=manguebit.org; s=dkim; h=Content-Transfer-Encoding:MIME-Version:References:
	In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Content-Type:Reply-To:
	Content-ID:Content-Description;
	bh=ogHgoIgb8OrbHb8JmCn4dni2rHVHLEsSS1cgcD5sR5A=; b=gJ2Kn3DsAdV/kVdf1FUCXtlNZz
	mNobHAwU6T/ciqt8GF2vDfVGEP3rWy09Otj45iHys3wcnsT+3xAG63+Mka7+PW6w1g/nAj2bILdPP
	vo8/E4wrjEHcBmTIcOn5fyDkGf2fm35f8rjz68Ql7CysnjTkpnitMzRTIMpYI6gzjIzKBR3R1YQjP
	asgqcLhTwpBKWHrq2AlO5PAHhSuBEBEjy3HQ1usbbIyrTJJ8YDf/GgSkScootOhTIjtJzxIFGi++x
	TWACwmK7U4KsPgSXPDYNZTB1QLfbYG61QMWBifomkElO/EvAgfCdAMH07gMyV8tGYGt+E/Z08Zohq
	aamQIafA==;
Received: from pc by mx1.manguebit.org with local (Exim 4.100.1)
	id 1xcOft-00000000Kx1-2Tg3;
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
	Zorro Lang <zlang@redhat.com>,
	stable@vger.kernel.org
Subject: [PATCH v4 08/12] smb: client: match byte-range unlocks by lock owner
Date: Sat, 12 Dec 2026 12:06:06 -0300
Message-ID: <20261212150610.1422288-9-pc@manguebit.org>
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
index 3510350319f1..97474e4b01ae 100644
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
index c8b2949b4bfa..b4f3fd9a3d02 100644
--- a/fs/smb/client/file.c
+++ b/fs/smb/client/file.c
@@ -2187,7 +2187,8 @@ int cifs_closedir(struct inode *inode, struct file *file)
 }
 
 static struct cifsLockInfo *
-cifs_lock_init(__u64 offset, __u64 length, __u8 type, __u16 flags)
+cifs_lock_init(__u64 offset, __u64 length, __u8 type, __u16 flags,
+	       fl_owner_t owner)
 {
 	struct cifsLockInfo *lock =
 		kmalloc_obj(struct cifsLockInfo);
@@ -2197,6 +2198,7 @@ cifs_lock_init(__u64 offset, __u64 length, __u8 type, __u16 flags)
 	lock->length = length;
 	lock->type = type;
 	lock->pid = current->tgid;
+	lock->owner = owner;
 	lock->flags = flags;
 	INIT_LIST_HEAD(&lock->blist);
 	init_waitqueue_head(&lock->block_q);
@@ -2859,7 +2861,7 @@ cifs_unlock_range(struct cifsFileInfo *cfile, struct file_lock *flock,
 			    (flock->fl_start + length) <
 			    (li->offset + li->length))
 				continue;
-			if (current->tgid != li->pid)
+			if (li->owner != flock->c.flc_owner)
 				continue;
 			if (types[i] != li->type)
 				continue;
@@ -2965,7 +2967,7 @@ cifs_setlk(struct file *file, struct file_lock *flock, __u32 type,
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

