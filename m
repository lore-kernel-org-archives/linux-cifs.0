Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=143.255.12.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912695;
	b=C7lKWZe4o6jLrRxh2cT2Lxw+VulV6103SZ+H7ESDfYokQ0kRVZTwwp11SeH2UVFdrly/
	 siIuf7hkLss5ZMB13U41SySGs1GJH3vkxXvpTFWWomRiplDmx3ZOyqv+gJ5SEMDvCU4xP
	 LxTH8u4yrtCg8Bt7N5j84N/3NW8r6hBgoiKS1bXMkZTKejFFmnsOhRGeU65JUe8rUpoCt
	 D9rrmh0Ey3CVzAzNPvsFZfmJRANEdf6QLFZ+TnM6uIu9faUeFziXpaOz9HdVWU84nzPIQ
	 AsKTz8Y4qBt/GdDybde+2bKm7pIeujzsshkuacpMhat/FcroGiH8BPOBkaEhtvWQUBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912695;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Iy5Oo9wwosUumnq6bQru1vWE+fXqGs0EsQs6NIjXUwU=;
	b=D192eksEkVJGoDS69oSWUOUd7/MavrNQb7tC4NgONz3gkVC9wj7CYVkJAT0r1YY0Djlt
	 CirxEjlQfgIPdSh4VlAmUpSM6eyrzr0o5TfARt4kdbshrOeZh2N7lepKEzFc90ZbR10YM
	 H7o1JhpseeFvdv67fcf9Zej9dPtaO1pFEaRMCzAI9bfH8PyXR42ymRu1ta9ONVyA75Uah
	 5fR7qPvvG41zgu4im7JIYsMtrnBHVpXu9VrZFHJPAaJb2hcWjm8pHDqFo8o2b4kO2HoqQ
	 xmVzY2lVAODcWUO8/Y0NwQSpy0ww3VGrDTzJpjz9Iyj2EkU4fiJQSXwItIHRdUS/GLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=manguebit.org;
	spf=pass smtp.mailfrom=manguebit.org;
	dkim=pass header.d=manguebit.org header.i=@manguebit.org header.a=rsa-sha256 header.s=dkim header.b=SLM+RptC;
	arc=none smtp.remote-ip=143.255.12.172
Received: from mx1.manguebit.org (mx1.manguebit.org [143.255.12.172])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D1E0606A31A;
	Thu, 10 Dec 2026 14:24:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D1E0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=manguebit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=manguebit.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=manguebit.org header.i=@manguebit.org header.a=rsa-sha256 header.s=dkim header.b=SLM+RptC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=manguebit.org; s=dkim; h=Content-Transfer-Encoding:MIME-Version:References:
	In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Content-Type:Reply-To:
	Content-ID:Content-Description;
	bh=Iy5Oo9wwosUumnq6bQru1vWE+fXqGs0EsQs6NIjXUwU=; b=SLM+RptCkAgx9UWGjnNmYvWhM4
	/Uy3kGZm3wctlTbVjPpIvW3+cA5tVv9cIVnfb1939Pvv7EIH0jaNEE0I1EFWkGdHYVyuRHIQpSUvo
	jJToKThBtP4pJkeKJJw/k36YTEOVm0E5kJHFRNqbsWiwxEbtcLSx/T46RjIjpaCIpq2vASxORmTih
	ZJmwO0Embx/lOv/FC8Fkpi3gHwhbHg3wjKwRptfHymb0hOhnwiuTGjevM7ipNgJK0mIOBx/tloU3x
	HBcm/wzBfel8oKZOzTwHgert7srDJzHjH1g/WICf3CUkyM06pAnACignwCGJCVnOreRXUMeiHblKN
	Zq129jUg==;
Received: from pc by mx1.manguebit.org with local (Exim 4.100.1)
	id 1xbf4j-000000009Wv-2tTr;
	Thu, 10 Dec 2026 11:24:49 -0300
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
Subject: [PATCH 2/5] smb: client: match byte-range unlocks by lock owner
Date: Thu, 10 Dec 2026 11:24:45 -0300
Message-ID: <20261210142448.733335-3-pc@manguebit.org>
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
index 3ca9d976d5a1..961ae0155a97 100644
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

