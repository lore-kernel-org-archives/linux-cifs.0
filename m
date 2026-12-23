Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798042496;
	b=fB8fZP/iyrDLrS9Feg1tyzEcPlNWA28fTYxBgxTUJJvQzU7MmyWCIXAaljfdVwi/IgEj
	 0hEnhG3i0YLEu9WexWdkghE5EeHwSJHnpnsbeO0esVmBZKUt5OC9St3jz6qTvgV8vNsxm
	 CNzbYhAVT3sCmo5vHkexOQ6KiRytN+vWPddxuOYBqV05kxTKOGSf103wbKQOfUXhNyvWT
	 7bvhk+VfKuBtpRxK418xw1W9vvUwE3Z1F8xTRIpmTkQVpzkIIPJUiSrSgADrfEN6+oK44
	 51sf+EOHdf/apFhehZoMmCzaIaQSKigy/P61x72AMRHy0uUy5b11nP2WcI2YoppKOAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798042496;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=DwPXnTQOLcSzSSWDFl5hmKZoVUrPj8bXhVwrvfo1gq0=;
	b=L/qRrxxF1EvygBpeUe6XI0LH2ZrqX5bBQMy0W4wLFeDI1o05MYiOWj+2HFGKQPYamlDw
	 l4FXvcQUpGIdRTsVfdVrOZZXRKjHZ5cPgEFlxhl+zFXxiNNz/griZjs6j1ihCQaS5yozK
	 9hYKOF//GImlYoq2HmXIV0isasCzcgO8wlhmCdYdAf+DxYduNKgBSB3fmTBdhrhva+CLf
	 trwIZVEIzxhFgK7c1oH7FfkDjPyo4uE4vXmkMa/mfsZzJI1o4sQSaaNhXc31qmzEH5ZWk
	 lkWn9xlUsDYr7zE7c1k6HdXWJZZYQVOnDMg1SMaqRmnuL0xAOMVwaAfGYWKmiCYJ18Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aHgM5qcx;
	arc=none smtp.remote-ip=209.85.216.48
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAEF5606A31F
	for <linux-cifs@vger.kernel.org>; Wed, 23 Dec 2026 16:14:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AAEF5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aHgM5qcx
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3bbf7ca2ef8so206815a91.1
        for <linux-cifs@vger.kernel.org>; Wed, 23 Dec 2026 08:14:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798042495; x=1798647295; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=DwPXnTQOLcSzSSWDFl5hmKZoVUrPj8bXhVwrvfo1gq0=;
        b=aHgM5qcxoznx8DEeENpSgqZDn4cinEIcpX5hQ6VjNC/3vXibrmkVt2xCpPdiC5fRjZ
         Ggjrbd1IReycVtaaUcTM6s80zTIIFSFLyKNdTjzN2/Jb3/4YYAwoYGsxEHemLbVHsGzk
         xO4nqnqqtMCPcwwfGYlg0pv5jzSUs9XHp88kNnOfPrLU08oVzPBAr+1c9tEzVwUCxo4l
         E7w40WCp7kziwfLBCGerJp5IZvAenMt0xFjLgBE06h63LldNYQVdSdfZpOnAr12mdEM+
         DR2EUMwU0yo2XQkVpYidoJr2AqErD/lVn/d5w7gjDQRHBGr89wN8PaeuzZy8jGUqmoH4
         ZGIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798042495; x=1798647295;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DwPXnTQOLcSzSSWDFl5hmKZoVUrPj8bXhVwrvfo1gq0=;
        b=fi/r7RPGYilOKjBM6X7jMsDzD6Dt//ZQpRo4LXmhPqmzYW20wwKRebfWb/0kpJm+v/
         rh/IafETlD8SiZHHqr+tsiGfQ0vCHEwxsM23IW7X7COdDo7X7nyFu68hSumGF69riilW
         BLjlx/fPBoImEgTpBGUCpr3Vq9cwZfG3+ZkuJTiNlqTKPFf7bPdygzysMY2OHgvF1007
         6fndd1evsFFPLP+y3mjNJ4UaRTCe7WQa7/ZczRW5pYBH+ZQAX6nLsoaZa5p22nc6L9Re
         TvuOFc+PPFqFHsELpJ3bET+5q0X2qhFfwMbKWSvYF75KUgo2ZNgRZZ2zY/Ig8DNHZzlb
         OQ1w==
X-Forwarded-Encrypted: i=1; AL+hErFT3M//dK9eKA8QY2ezKAelHM4PUqlirLaWEQQ+YJfRaVMhl5hhQmsCLr+MuNrAYOVsqeJNBPMpwIz7@vger.kernel.org
X-Gm-Message-State: AB4q+uEEK3M3+cUXy6G4R3tnZXIWV4HSpPBDckhJ89nHZ+mb+c1mkFhe
	NhEYde1g6kIygsA79qA7WHdgv0Y5nt9bVriY2DBX5z6iJNhLonZXcU1L
X-Gm-Gg: AZFdTZdG9zojvG5OEwkd+taV7AtO6wgP+KPiP/jSHGPUlqlU1Cnk3KaUS3+Iapuvwja
	tB/HC+qcmq5Dfi6QKxHQlAGW4ouhrSDxsMNNQEQsmahugHfRT7mLB/bw6pWszRPwUGvVBXG7bn6
	fmZNbqFzVwgbLF0xXLIcexw4T94UnZyctUyECY5LZKkWBHCHGPOpOsTZ8eoXqqojw66LIE3rls2
	MjMuX6/rgAJCbMbhnAEdJx60L0+uSPatKMjjJCml9pBV+95wPtIA1ViB3aRzXQGTzSR2QxR1DRg
	I9jTCkZkLAu0n3b5xm8QutrIcUdx2ollS6isRB7wHoUuCajG0aQPWFk0xNQ1UfHe13muQKMeH1O
	zYQ6ltm/xtT0EFlTNq8tNEWUMQbLLiZRxOX1VAUzRrNCoNeXuc82apQZeYEmKP5D2xHulJPT3z/
	HM4D/0FvTLL8Xj2Qls489hlTLbueyRrkKK61jS5uXa+uxmQS73KI4zVGWUUwF8hMMAcOLYIC3ZW
	WHeCgaGmmreQdJ4QEimdQIrxQ3qxOV9vq+CSeRnWWrHp+4Y/XIv1TURY12r71QVKStTwcZyVnkP
	cnWP003Ath8dOeWkA9JFWkd/kU5oJEjFsSV8dIsMmdFjRJEyZQnHZ8DglZe+r8j0aEdXNrauXms
	=
X-Received: by 2002:a17:90a:d890:b0:3b9:7f98:ba1f with SMTP id 98e67ed59e1d1-3bbbb8dd4f5mr5470145a91.52.1798042494882;
        Wed, 23 Dec 2026 08:14:54 -0800 (PST)
Received: from w2lab-server.comp.nus.edu.sg ([137.132.218.132])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9c41db686sm21236528a91.10.2026.12.23.08.14.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 08:14:54 -0800 (PST)
From: Zong Cao <zong.carry@gmail.com>
To: Paulo Alcantara <pc@manguebit.org>,
	Namjae Jeon <linkinjeon@kernel.org>
Cc: Ronnie Sahlberg <ronniesahlberg@gmail.com>,
	Shyam Prasad N <sprasad@microsoft.com>,
	Tom Talpey <tom@talpey.com>,
	Bharath SM <bharathsm@microsoft.com>,
	linux-cifs@vger.kernel.org,
	Zong Cao <zong.carry@gmail.com>
Subject: [PATCH] smb: client: do not add duplicate cached byte-range locks
Date: Thu, 24 Dec 2026 00:14:50 +0800
Message-ID: <20261223161450.2826810-1-zong.carry@gmail.com>
X-Mailer: git-send-email 2.49.0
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

When cinode->can_cache_brlcks is set, cifs_lock_add_if() appends a new
cifsLockInfo entry to cfile->llist->locks whenever
cifs_find_lock_conflict() returns false, without checking whether the
same owner already holds an identical lock on that handle.

Repeating the same lock request on the same range, such as taking the
same F_RDLCK range twice, or the same F_OFD_SETLK F_WRLCK range twice
on one open file description, therefore accumulates duplicate
cifsLockInfo entries in cfile->llist->locks, even though the VFS lock
table coalesces them into a single lock.  When a lease break later
flushes cached locks via smb2_push_mand_fdlocks(), all duplicate
entries are packed into a single SMB2_LOCK request:

- For duplicate exclusive OFD locks, a server that follows the MS-FSA
  lock rules refuses the second exclusive element and fails the
  request as a whole, so the lock is lost on the server;
  cifs_oplock_break() only logs the push error.
- For duplicate shared locks, ksmbd currently rejects the request with
  -EINVAL ("conflict two locks in one request"), likewise dropping all
  locks in the batch on the server while the local VFS still reports
  them held.

Reproduced on v7.4-rc5+ (d14d00a5fea1, SMB3 against ksmbd, vers=3.1.1
and otherwise default mount options, no out-of-tree modules loaded,
with local coverage instrumentation enabled) by locking [0, 4095] with
F_RDLCK twice on a leased file and having a second client read the
file to trigger a lease break; the lock push fails and no lock remains
on the server.

Check cfile->llist->locks for an existing cached lock with the same
range, type, owner, and lock class (FL_POSIX / FL_FLOCK / FL_OFDLCK)
before appending; if one is already present, free the redundant
cifsLockInfo and return 0.  Distinct owners sharing the same open file
continue to keep separate entries so unlocking by one owner does not
drop another owner's lock.

Fixes: 85160e03a79e ("CIFS: Implement caching mechanism for mandatory brlocks")
Cc: stable@vger.kernel.org
Signed-off-by: Zong Cao <zong.carry@gmail.com>
---
 fs/smb/client/file.c | 27 ++++++++++++++++++++++++++-
 1 file changed, 26 insertions(+), 1 deletion(-)

diff --git a/fs/smb/client/file.c b/fs/smb/client/file.c
index 151832351..6ac641f4c 100644
--- a/fs/smb/client/file.c
+++ b/fs/smb/client/file.c
@@ -2294,6 +2294,24 @@ cifs_find_lock_conflict(struct cifsFileInfo *cfile, __u64 offset, __u64 length,
 	return rc;
 }
 
+static bool
+cifs_cached_lock_exists(struct cifsFileInfo *cfile,
+			const struct cifsLockInfo *lock)
+{
+	struct cifsLockInfo *li;
+
+	list_for_each_entry(li, &cfile->llist->locks, llist) {
+		if (li->offset == lock->offset &&
+		    li->length == lock->length &&
+		    li->type == lock->type &&
+		    li->owner == lock->owner &&
+		    !((li->flags ^ lock->flags) &
+		      (FL_POSIX | FL_FLOCK | FL_OFDLCK)))
+			return true;
+	}
+	return false;
+}
+
 /*
  * Check if there is another lock that prevents us to set the lock (mandatory
  * style). If such a lock exists, update the flock structure with its
@@ -2344,7 +2362,8 @@ cifs_lock_add(struct cifsFileInfo *cfile, struct cifsLockInfo *lock)
 
 /*
  * Set the byte-range lock (mandatory style). Returns:
- * 1) 0, if we set the lock and don't need to request to the server;
+ * 1) 0, if we set the lock and don't need to request to the server
+ *    (frees @lock if an identical lock is already cached);
  * 2) 1, if no locks prevent us but we need to request to the server;
  * 3) -EACCES, if there is a lock that prevents us and wait is false.
  */
@@ -2367,6 +2386,12 @@ cifs_lock_add_if(struct cifsFileInfo *cfile, struct cifsLockInfo *lock,
 	if (!exist && cinode->can_cache_brlcks) {
 		struct cifs_tcon *tcon = tlink_tcon(cfile->tlink);
 
+		if (cifs_cached_lock_exists(cfile, lock)) {
+			up_write(&cinode->lock_sem);
+			kfree(lock);
+			return 0;
+		}
+
 		list_add_tail(&lock->llist, &cfile->llist->locks);
 		trace_smb3_lock_cached(xid, cfile->fid.persistent_fid,
 				       tcon->tid, tcon->ses->Suid,

base-commit: 19a5241d15ae20c422520e241d77c6bf4ce1f675
-- 
2.49.0

