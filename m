Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=143.255.12.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797178534;
	b=sHV0s8DSwZyjhalJTRlKvGKk4e4bT4RIJVXSqienlDNM7pXgqgqwljEZCuIhbABSpf4+
	 xLYwFk/rh0ypfu5SjIpQA7LjTe/iNlghxDfRe3GOi/myWqD3SUuFU8DUPoNmumLz/KN47
	 83vXuQ7xb+fxWDEUrBOYDNFxVSj9lNn725HNW9NrE2PZ9LeFvOpqPG8BSl6WAp5Mp5CTg
	 ltuJB7KOOccuK/Ir7O6mLjHne+2xNodIu+noCDMsnPvMzXQxtTYyohRfclx0SqXlAfjKK
	 NqRpjpRGO+XuINgngNTYPcOjcVvuBT77wqomEklobk91kDocw2Oelwp7p/skYUKNEYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797178534;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/t0bL7JXWayaOK4GO5WbQehSOOilXKV47Fq2coKnZnc=;
	b=xOtXlUXkEDAm+LeM9508gGoOrOn4Y8QJIg921zQSl9mnaF3I9aCuAofCX8GI7ziCb/DR
	 BOq2dLxqamFWcjuVEjiBN9GRw2JTlgEuTEbw47Giycf3EKq7YlZe29BkVxYyIsrtk/hyo
	 4MEstpPw7gTjEkyndUxQ+czUsVgT1p6yGQ6Dkn3b2LmjAUAzXfsso1LsAiSb86NgUr/sm
	 cHtKEG9jzXYJSQXAOOlYFXz22RISPYVXamnG7Jpco1+qz+Lo9czT3y4vpRXUAuUsBy5rf
	 6CtcBiOTDjIAJVSLdgXmXEYjuyLYcfvPeN3zOhb7WsH8o24+DvKOM+Kk0TRgVCVEXDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=manguebit.org;
	spf=pass smtp.mailfrom=manguebit.org;
	dkim=pass header.d=manguebit.org header.i=@manguebit.org header.a=rsa-sha256 header.s=dkim header.b=4Qam0oNe;
	arc=none smtp.remote-ip=143.255.12.172
Received: from mx1.manguebit.org (mx1.manguebit.org [143.255.12.172])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25E05606A68C;
	Sun, 13 Dec 2026 16:15:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25E05606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=manguebit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=manguebit.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=manguebit.org header.i=@manguebit.org header.a=rsa-sha256 header.s=dkim header.b=4Qam0oNe
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=manguebit.org; s=dkim; h=Content-Transfer-Encoding:MIME-Version:References:
	In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Content-Type:Reply-To:
	Content-ID:Content-Description;
	bh=/t0bL7JXWayaOK4GO5WbQehSOOilXKV47Fq2coKnZnc=; b=4Qam0oNewuqxosAqxLk/lS3jg5
	k9n7ap0SrD1rvTASk/6Mum1mCxMCTOJxTMiGL51HdX6YtyMefGIBP6wIwN1y8hOGho84bAvgsOQoi
	+f80iagY5F/6Vp+4MiZfGmmXuI9jJyJHX0WQXqL45+ivE/rDCdFbelx6sc5phoiNuZOQrnXPypJjf
	C6WnbEqNwvDqArC8IrFp8Unq2MnEcyxXSzVQ0bUNmIMJ8YkWwUmxZXOQQBxRIWSB+kH9h45IHYsKM
	bVT+GJ/qQRZ86HkM+/Cnfq3mQtXTxn/o45jp/M05jOFuFFlFpWBPd5jTZjCPtB6nSDSrACS9ITW28
	Ii4sG+UA==;
Received: from pc by mx1.manguebit.org with local (Exim 4.100.1)
	id 1xcmEP-00000000PSF-0E5E;
	Sun, 13 Dec 2026 13:15:25 -0300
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
Subject: [PATCH v5 12/12] smb: client: don't drop own exclusive lock when testing for conflicts
Date: Sun, 13 Dec 2026 13:15:20 -0300
Message-ID: <20261213161520.1603884-13-pc@manguebit.org>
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

When no local lock conflicts, cifs_getlk() probes the server by taking
and releasing a lock on the tested range.  If the handle already holds
an exclusive lock on that exact range, the shared probe is stacked on
it and the server releases the first lock matching the range, i.e. the
exclusive one.  F_GETLK or F_OFD_GETLK on a range locked by the same
owner thus drops that lock on the server.

If the current open holds such a lock on the server, no other client
can hold an overlapping lock, and the caller's own lock doesn't conflict
with it, so report F_UNLCK without probing.  Probe anyway if the handle
was invalidated, as the server may have lost the lock.

Hold lock_sem for writing across the test and the probe, as the unlock
path does, so that such a lock can't be granted, or pushed again after a
reopen, in between.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Paulo Alcantara <pc@manguebit.org>
---
 fs/smb/client/file.c | 34 +++++++++++++++++++++++++++-------
 1 file changed, 27 insertions(+), 7 deletions(-)

diff --git a/fs/smb/client/file.c b/fs/smb/client/file.c
index d842e26e9a1b..158a3701d1d0 100644
--- a/fs/smb/client/file.c
+++ b/fs/smb/client/file.c
@@ -2320,6 +2320,22 @@ cifs_find_lock_conflict(struct cifsFileInfo *cfile, __u64 offset, __u64 length,
 	return rc;
 }
 
+static bool excl_lock_same_range(struct cifsFileInfo *cfile, __u64 offset,
+				 __u64 length, __u32 shared_type)
+{
+	struct cifsLockInfo *li;
+
+	if (READ_ONCE(cfile->invalidHandle))
+		return false;
+	list_for_each_entry(li, &cfile->llist->locks, llist) {
+		if (li->offset == offset && li->length == length &&
+		    !(li->type & shared_type) && !li->pending &&
+		    cifs_lock_held(cfile, li))
+			return true;
+	}
+	return false;
+}
+
 /*
  * Check if there is another lock that prevents us to set the lock (mandatory
  * style). If such a lock exists, update the flock structure with its
@@ -2337,8 +2353,7 @@ cifs_lock_test(struct cifsFileInfo *cfile, __u64 offset, __u64 length,
 	struct TCP_Server_Info *server = tlink_tcon(cfile->tlink)->ses->server;
 	bool exist;
 
-	down_read(&cinode->lock_sem);
-
+	lockdep_assert_held_write(&cinode->lock_sem);
 	exist = cifs_find_lock_conflict(cfile, offset, length, type,
 					flock->c.flc_flags, flock->c.flc_owner,
 					&conf_lock, CIFS_LOCK_OP);
@@ -2350,12 +2365,13 @@ cifs_lock_test(struct cifsFileInfo *cfile, __u64 offset, __u64 length,
 			flock->c.flc_type = F_RDLCK;
 		else
 			flock->c.flc_type = F_WRLCK;
-	} else if (!cinode->can_cache_brlcks)
+	} else if (!cinode->can_cache_brlcks &&
+		   !excl_lock_same_range(cfile, offset, length,
+					 server->vals->shared_lock_type))
 		rc = 1;
 	else
 		flock->c.flc_type = F_UNLCK;
 
-	up_read(&cinode->lock_sem);
 	return rc;
 }
 
@@ -3045,6 +3061,7 @@ cifs_getlk(struct file *file, struct file_lock *flock, __u32 type,
 	int rc = 0;
 	__u64 length = cifs_flock_len(flock);
 	struct cifsFileInfo *cfile = (struct cifsFileInfo *)file->private_data;
+	struct cifsInodeInfo *cinode = CIFS_I(d_inode(cfile->dentry));
 	struct cifs_tcon *tcon = tlink_tcon(cfile->tlink);
 	struct TCP_Server_Info *server = tcon->ses->server;
 #ifdef CONFIG_CIFS_ALLOW_INSECURE_LEGACY
@@ -3069,9 +3086,10 @@ cifs_getlk(struct file *file, struct file_lock *flock, __u32 type,
 	}
 #endif /* CONFIG_CIFS_ALLOW_INSECURE_LEGACY */
 
+	cifs_down_write(&cinode->lock_sem);
 	rc = cifs_lock_test(cfile, flock->fl_start, length, type, flock);
 	if (!rc)
-		return rc;
+		goto out;
 
 	/* BB we could chain these into one lock request BB */
 	rc = server->ops->mand_lock(xid, cfile, flock->fl_start, length, type,
@@ -3083,12 +3101,12 @@ cifs_getlk(struct file *file, struct file_lock *flock, __u32 type,
 		if (rc != 0)
 			cifs_dbg(VFS, "Error unlocking previously locked range %d during test of lock\n",
 				 rc);
-		return 0;
+		goto out;
 	}
 
 	if (type & server->vals->shared_lock_type) {
 		flock->c.flc_type = F_WRLCK;
-		return 0;
+		goto out;
 	}
 
 	type &= ~server->vals->exclusive_lock_type;
@@ -3106,6 +3124,8 @@ cifs_getlk(struct file *file, struct file_lock *flock, __u32 type,
 	} else
 		flock->c.flc_type = F_WRLCK;
 
+out:
+	up_write(&cinode->lock_sem);
 	return 0;
 }
 
-- 
2.56.1

