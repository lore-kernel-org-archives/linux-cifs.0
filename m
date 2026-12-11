Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=143.255.12.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797006469;
	b=SUvG1AGTpbTPzkSjtJkc8uUWl6jqVdtU8Y8TFRDzCQMKtwDe7hR29kJCKJg9blU8uson
	 8i411jkejTlMVUHbbIugCzeYVS7ErlSqBvaOgee98TskVcQr08OUeLuTV1Z946Bqpphnb
	 XrTQ6AzYmlIaFvv7QbQzucUvuX7d+FAHLQ7PMc3AUuFHbAtQ7CyHfCWxnoqnaycMPJjax
	 deMp8+tDNI5FHO7u6qdOaFPjV/jJco23uW68iphpG9/xngqVYsPTfhIP42tsnUCEVVidq
	 xFM4wRI3ibvwPB8OLsHeTd3IuHVd7IVlbH0IEE7ZeI7BgN4wNZ/ORSzYRl3k1MARcgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797006469;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=OHlXO2YMnxErBsfCIQrcRTrilTUzEqSr1vgGHE6TI3U=;
	b=kk/FDntRQ/136xulYLZczRmV3SJSAMD81j7UbxbjK+NyExbkw5ZFUpcY3oYejVjzlTLU
	 OEC10QeDakQnqIBlWKaqXTweliPp+mHLxJovI879GkmLFeHvCUb8i2l0tOMhu8i0eK4QY
	 KOaG12HIqsMF3Em+G8S4W/62i5qjU8MdlKrb3CcI7vOGqFw653/or31VZQ7yOMar5/buz
	 bHFIIWgf49kYcb2/DLg/lMy4m1SPfvSHSQyynz/9H+nuCdwfXAL2M2Co2MwMsW5uW0OSu
	 hvRXan84IuOdTBrPC04LBneXTrqO8ueHNzeLzrHN353twV1CEJRXl2O2FZVTSx5deUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=manguebit.org;
	spf=pass smtp.mailfrom=manguebit.org;
	dkim=pass header.d=manguebit.org header.i=@manguebit.org header.a=rsa-sha256 header.s=dkim header.b=lM0vJ4kR;
	arc=none smtp.remote-ip=143.255.12.172
Received: from mx1.manguebit.org (mx1.manguebit.org [143.255.12.172])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAA2C606A325;
	Fri, 11 Dec 2026 16:27:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AAA2C606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=manguebit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=manguebit.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=manguebit.org header.i=@manguebit.org header.a=rsa-sha256 header.s=dkim header.b=lM0vJ4kR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=manguebit.org; s=dkim; h=Content-Transfer-Encoding:MIME-Version:References:
	In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Content-Type:Reply-To:
	Content-ID:Content-Description;
	bh=OHlXO2YMnxErBsfCIQrcRTrilTUzEqSr1vgGHE6TI3U=; b=lM0vJ4kRvJYzSJX+u0RGjwNra4
	i3P/1SNrXjlm6KAu0pzI6EuRfFkQJ2CBkDIxymdFPGxj0L8KqDfn5My+9mD8nAQDrNGVrylRBjb8k
	N2Hx5oGAwxGYz1b2OvKeX3AszwWASW5+lUGji47ULM8uJI5rMbxUz/W3cx7SL3cErDFzL8nmmYeed
	9G/CxZTZNjPYFgWQrL3oieNJpW5NC2ce6+TOFAo+MFVE4xImYwfMwd5S8wy/eKBiAnJlsWwA9EBxp
	3WOa+kujJfbc5tRNjqwp6koLd5/sYtSJhpat2D/HYAiYqD+oDR7TTNbmeWW/fLY9oBTUWO58SiQBm
	gFOgXxrA==;
Received: from pc by mx1.manguebit.org with local (Exim 4.100.1)
	id 1xc3TF-00000000GKx-3PsH;
	Fri, 11 Dec 2026 13:27:45 -0300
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
Subject: [PATCH v3 06/10] smb: client: match byte-range unlocks by lock owner
Date: Fri, 11 Dec 2026 13:27:39 -0300
Message-ID: <20261211162743.1077989-7-pc@manguebit.org>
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
index 593c70dd4dc2..0fee8b57bb4a 100644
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

