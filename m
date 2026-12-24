Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798084398;
	b=Ov3pyEORVLWvtzUfD1faj4wkbr3ouN7CTIQ2dcr/Htd6FUYH4AIeay94FuH15CI5N/sL
	 hgEkh6gfZdHZN3xfJxCzPxapLsLpCmSMkfROA6naz58A2nM4SQ/Fbbjqr+/Dylmmu0ITm
	 rZzxmXzH7Xg6ETAGRXs41wjOyLV/DuhlL1FHxyM//DmlQzvqbNYedkNOAQNrQEzZl49+3
	 ft27X06t1DIhSc7MUE01vdxpKHVjrvSkztev+aIgwqtDnrLOR1a0jOF/zLwp2DiHnqXl2
	 KkRMegmz176IDMyPD0L/L98xhjO1UWKRx2obusIoi0ZrFPQjqfGGCXeHPmBRW8WLj0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798084398;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Q59OTv5vHvlr4HbS9FmvlUCBnEirjQ2kku2CkqDbCBo=;
	b=lmKX2o8olwuDJcpRKHaN5o97oYIo1E7ehxIqiuHdfmxLJMcML7WLvECbZ95lMhNh/TMb
	 hcaSl4Q/9MWR8qJIs7qSMuKk31Mh/eoOvM3ZAwm447R1ntH+VOPyNg/LZwUQ2wLeoJyAA
	 Dwa1qQ7wKDdB0V4i1AVjshuB7QHgM31ZHeTMAcDAGjksXnQ8NSOhyXwMrKo26wh5gwTn5
	 YYjiC8ICSnkjOOhBqRfoEWK5bzKLdlxAe1ehF5749ZqLlzloS+p/xlN92hSs+lPun3DpU
	 c3VGg97D46eUD9pHJ72beAcS3uca33vfWyEweHLyEZ7uLqqTUjuJFxV9UaG3ZvOTlEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HvIRM+nA;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1580606A31A
	for <linux-cifs@vger.kernel.org>; Thu, 24 Dec 2026 03:53:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1580606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HvIRM+nA
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38ab58f2d41so5751827eec.0
        for <linux-cifs@vger.kernel.org>; Wed, 23 Dec 2026 19:53:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798084397; x=1798689197; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Q59OTv5vHvlr4HbS9FmvlUCBnEirjQ2kku2CkqDbCBo=;
        b=HvIRM+nA9D/vnXx+HdieX5Ykrz11x7N2xlPZ6YTPg0Jqg26s4PmHj7Q9ddrvs3xj6Q
         WfNw6+TmFsaMwGH8qaQFoA6oV4zV5V3e9RDf3W2p3VP7yfT7AN6glnNQe0m3FTQoE0IP
         65XADuIUt7T+C7dAbjw6jMOJXNVK1lcg4l8S8LW51KoYot8G6z+SW38S8kJXsVzoQmxo
         uo/iA47/2AIxWWaE+RaK/oqwHwIuepGx42AJkgMeUiv4cZ+uXSFh/pvwjHQllr6+2PnP
         Jk/jeJFb+d0tzqwnpr5Cs3V376QC80wu0bI5DpbxnekQ6cWfOllGO2G5UDy8HbC2WKXU
         Wd5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798084397; x=1798689197;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Q59OTv5vHvlr4HbS9FmvlUCBnEirjQ2kku2CkqDbCBo=;
        b=f7L3HICy57jXZso2ygCVfMn3ptd4VgGl3FO5D2do+bEB+amC6ALSIWFXGWU5g7YDlt
         IAc7SpFi9QIk336sncPi9KlTDC8OQwfawNjNdw93+lBV2WBP7yCG010bBgWud+thdzVP
         NMUG47pBqsgxER7qkzXeHlQEEkRW3tXtKW6NyC8X4F1DzXZKKwEVey+aKwYSUDPRqmeT
         iPP8xlus7MUNGov+NQ0s6NDjXPZrpA9vL/2eeGmv3byIXvcxTMPQC2Vq+7MUz2SJ7D5t
         HWv+TbqzIRXHVoxDucGOJirwJhxtcnd3pfFN+HHSQft0zAECJhbUOla/Nrq7rji1Ol/o
         eIiA==
X-Forwarded-Encrypted: i=1; AL+hErFf9MSI2tHYtWmRVFJpWsZOcMiJGpmH3n5rAbBLIlHUP6C0b9FQ8k1bg+u5xkQRRXIwqq04WqIOTevX@vger.kernel.org
X-Gm-Message-State: AB4q+uHH0wH6jxknaqrwDRdDSYJlPYojBjMvuWMTV5hWmtMMURCxd8Bj
	HUThsXu+6w41AipObbkVSe1TPO6DlMjJ19M9SJBYzQFgfpPwDkHzh5N2
X-Gm-Gg: AZFdTZcDBqrovGqoXlSzFQFqCRo8cKrfzGFzL6mb6n8+M0Zjhr2OoBMbjCxFGMdcmts
	Nx3IkOLPTuIo/rM3NdEcdMkW3xDJwl5CbcAzVmXmFdNIJaN37iUNgrmwaMcjeAr5VFFskx5sed2
	CnUCkIDx3e7MrzvohCqNv/u/tGBfxS4dr0bcoQvpSsLnFduSYFOZBjsJ1KImZ48Ro5uUZWGPQXH
	24qTXA+AK0sXJ44ziJ5jILqXD2DYofVWwdK/Y3zPPRn40i3/GeOuZS6w8gNe3UtYn8I2i0J+qxB
	UkvqZ8tyHK0uJWK/iwLhCY8GrZKT8C7mBwHDTaAulClMcWpbmPls7A8iUDEv4p+xiCqIdXKSAAj
	CQnBR28mPYbIq4e42jkD8IV7IRXfrvru4CMU9UWquXln8tJaBQmZvg7byiacT4cFN6j7646a6vr
	kpB+AljGRTH51Yo5ylLQQmKyY/XmJ/VXUax2wqYuAFlP6ScLIKeA/U8IXDb2UAfMdyA65GM+Qw3
	LD4i0Z7p4TxtiJpzhikSuGNWJBlguVgtW0w5I8F0bxdewUUc+uMuCPFxqvt9Pf/zxX0AnApI3Rm
	7x69IMnoyqlL0lqajzhNruvhjV7ptD8esUQx1uZ9hCx1fhMz/TT5TWV2BBdDL1T1FoCa/EYeuOk
	=
X-Received: by 2002:a05:7300:546:b0:369:d8e1:7bb6 with SMTP id 5a478bee46e88-38b2795e9admr9319665eec.25.1798084396802;
        Wed, 23 Dec 2026 19:53:16 -0800 (PST)
Received: from w2lab-server.comp.nus.edu.sg ([137.132.220.132])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38ab4b131c0sm42728861eec.4.2026.12.23.19.53.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 19:53:16 -0800 (PST)
From: Zong Cao <zong.carry@gmail.com>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>,
	linux-cifs@vger.kernel.org,
	Zong Cao <zong.carry@gmail.com>
Subject: [PATCH v2] ksmbd: allow overlapping shared locks in a single SMB2_LOCK request
Date: Thu, 24 Dec 2026 11:53:12 +0800
Message-ID: <20261224035312.190122-1-zong.carry@gmail.com>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <CAKYAXd8AR878RTAw9QAuzpU97XVKmmNkHTkP7w+oxC7hiTsZ2A@mail.gmail.com>
References: <CAKYAXd8AR878RTAw9QAuzpU97XVKmmNkHTkP7w+oxC7hiTsZ2A@mail.gmail.com>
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

In smb2_lock(), the per-request conflict check rejects a lock element
whose range lies within the range of an earlier non-unlock element of
the same request with -EINVAL (STATUS_INVALID_PARAMETER, "conflict two
locks in one request"), even when both elements are shared locks
(SMB2_LOCKFLAG_SHARED / F_RDLCK).

Shared byte-range locks do not conflict with each other under the
MS-FSA byte-range lock rules (section 2.1.4.10), and
ksmbd_file_lock_check() already permits overlapping shared locks when
submitted in separate SMB2_LOCK requests.  Rejecting batched shared
locks breaks clients that push multiple shared locks in a single
SMB2_LOCK request on lease break (for example, two processes sharing an
open file or repeated shared locks pushed via
smb2_push_mand_fdlocks()), causing the entire lock batch to fail and
leaving no locks held on the server.

Because the VFS merges overlapping and adjacent POSIX locks belonging
to the same open (flc_owner == filp) while ksmbd tracks each lock entry
separately on fp->lock_list, unlocking one of two identical or
overlapping shared locks (or rolling back a failed lock batch over an
existing shared lock) previously passed the full range to
vfs_lock_file(F_UNLCK) and dropped the VFS lock for bytes still covered
by remaining ksmbd lock entries on that open.

Reproduced on v7.4-rc5+ (d14d00a5fea1, Linux SMB3 client against ksmbd,
vers=3.1.1 and otherwise default mount options, no out-of-tree modules
loaded, with local coverage instrumentation enabled) by taking the same
shared byte-range lock on [0, 4095] twice on a leased file and then
reading the file from a second client: the lease break pushes both
locks in one SMB2_LOCK request, which this check refuses, and the
server ends up holding neither lock while the client still reports
both as held.

Fix both sides:
- In smb2_lock(), only treat such a pair of lock elements in the same
  SMB2_LOCK request as conflicting when at least one of them is an
  exclusive lock (F_WRLCK).
- Keep fp->lock_list ordered by lock start offset and add
  ksmbd_file_lock_release_range() so normal unlocks, virtual unlocks,
  and failed-batch rollbacks only release VFS sub-ranges not covered
  by remaining committed VFS-backed locks on fp->lock_list (and
  downgrade sub-ranges covered only by remaining shared locks to
  F_RDLCK when removing an exclusive lock, serialized across
  concurrent unlocks).  Each lock's VFS range is derived from its own
  start and end rather than from lock->fl, which vfs_lock_file()
  widens to the extent of an adjacent or overlapping lock it merges
  with.

Fixes: e2f34481b24d ("cifsd: add server-side procedures for SMB3")
Cc: stable@vger.kernel.org
Signed-off-by: Zong Cao <zong.carry@gmail.com>
---
Changes since v1:
- Thanks to Namjae Jeon for pointing out that the VFS merges overlapping
  POSIX locks on the same open while ksmbd tracks each lock separately.
- Added ksmbd_file_lock_release_range() (with fp->lock_list kept sorted
  by lock start offset, deriving VFS ranges from lock->start/end since
  vfs_lock_file() widens lock->fl on merge) so unlocks and rollbacks
  only release uncovered VFS sub-ranges and downgrade remaining shared
  sub-ranges when removing an exclusive lock.
- Rebased onto ksmbd-for-next (be8a00e8dd1c).

v1: https://lore.kernel.org/all/20261223161444.2826706-1-zong.carry@gmail.com/

 fs/smb/server/smb2pdu.c   |  24 ++++--
 fs/smb/server/vfs_cache.c | 152 ++++++++++++++++++++++++++++++++++++--
 fs/smb/server/vfs_cache.h |  21 +++++-
 3 files changed, 183 insertions(+), 14 deletions(-)

diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
index 54c955c40..fee5e42fa 100644
--- a/fs/smb/server/smb2pdu.c
+++ b/fs/smb/server/smb2pdu.c
@@ -11456,7 +11456,9 @@ int smb2_lock(struct ksmbd_work *work)
 			if (cmp_lock->start <= lock_start &&
 			    cmp_lock->end >= lock_end) {
 				if (cmp_lock->fl->c.flc_type != F_UNLCK &&
-				    flock->c.flc_type != F_UNLCK) {
+				    flock->c.flc_type != F_UNLCK &&
+				    (cmp_lock->fl->c.flc_type == F_WRLCK ||
+				     flock->c.flc_type == F_WRLCK)) {
 					pr_err("conflict two locks in one request\n");
 					err = -EINVAL;
 					locks_free_lock(flock);
@@ -11476,6 +11478,8 @@ int smb2_lock(struct ksmbd_work *work)
 	}
 
 	list_for_each_entry_safe(smb_lock, tmp, &lock_list, llist) {
+		bool was_excl = false;
+
 		if (lock_count > 1 &&
 		    !(le32_to_cpu(lock_ele[0].Flags) & SMB2_LOCKFLAG_UNLOCK) &&
 		    !(smb_lock->flags & SMB2_LOCKFLAG_FAIL_IMMEDIATELY)) {
@@ -11509,7 +11513,7 @@ int smb2_lock(struct ksmbd_work *work)
 			goto no_check_cl;
 		if (smb_lock->virtual_lock &&
 		    (smb_lock->flags & SMB2_LOCKFLAG_UNLOCK)) {
-			err = ksmbd_file_lock_unlock(smb_lock);
+			err = ksmbd_file_lock_unlock(fp, smb_lock);
 			if (err) {
 				rsp->hdr.Status = STATUS_RANGE_NOT_LOCKED;
 				goto out;
@@ -11523,7 +11527,7 @@ int smb2_lock(struct ksmbd_work *work)
 		    !(smb_lock->flags & SMB2_LOCKFLAG_FAIL_IMMEDIATELY))
 			goto no_check_cl;
 
-		err = ksmbd_file_lock_check(smb_lock);
+		err = ksmbd_file_lock_check(smb_lock, &was_excl);
 		if (err) {
 			if (err == -ENOENT)
 				rsp->hdr.Status = STATUS_RANGE_NOT_LOCKED;
@@ -11552,6 +11556,10 @@ int smb2_lock(struct ksmbd_work *work)
 			err = 0;
 			goto skip;
 		}
+		if (smb_lock->flags & SMB2_LOCKFLAG_UNLOCK) {
+			rc = ksmbd_file_lock_release_range(fp, flock, was_excl);
+			goto skip;
+		}
 retry:
 		rc = vfs_lock_file(filp, smb_lock->cmd, flock, NULL);
 skip:
@@ -11704,11 +11712,15 @@ int smb2_lock(struct ksmbd_work *work)
 		if (smb_lock->vfs_locked) {
 			rlock = smb_flock_init(filp);
 			if (rlock) {
+				bool is_excl = smb_lock->flags &
+					       SMB2_LOCKFLAG_EXCLUSIVE;
+
 				rlock->c.flc_type = F_UNLCK;
-				rlock->fl_start = smb_lock->fl->fl_start;
-				rlock->fl_end = smb_lock->fl->fl_end;
+				rlock->fl_start = ksmbd_lock_vfs_start(smb_lock);
+				rlock->fl_end = ksmbd_lock_vfs_end(smb_lock);
 
-				rc = vfs_lock_file(filp, F_SETLK, rlock, NULL);
+				rc = ksmbd_file_lock_release_range(fp, rlock,
+								   is_excl);
 				if (rc)
 					pr_err("rollback unlock fail : %d\n", rc);
 			} else {
diff --git a/fs/smb/server/vfs_cache.c b/fs/smb/server/vfs_cache.c
index 72ef420de..10bb79ebd 100644
--- a/fs/smb/server/vfs_cache.c
+++ b/fs/smb/server/vfs_cache.c
@@ -771,6 +771,21 @@ bool ksmbd_file_lock_conflict(struct ksmbd_lock *lock)
 	return conflict;
 }
 
+/* Caller must hold file_locks_lock.  Keep fp->lock_list sorted by start. */
+static void ksmbd_file_lock_list_add(struct ksmbd_file *fp,
+				     struct ksmbd_lock *lock)
+{
+	struct ksmbd_lock *cmp;
+
+	list_for_each_entry_reverse(cmp, &fp->lock_list, flist) {
+		if (cmp->start <= lock->start) {
+			list_add(&lock->flist, &cmp->flist);
+			return;
+		}
+	}
+	list_add(&lock->flist, &fp->lock_list);
+}
+
 int ksmbd_file_lock_reserve(struct ksmbd_file *fp, struct ksmbd_lock *lock)
 {
 	int ret = 0;
@@ -783,7 +798,7 @@ int ksmbd_file_lock_reserve(struct ksmbd_file *fp, struct ksmbd_lock *lock)
 		lock->pending = true;
 		hash_add(file_locks, &lock->hlist,
 			 (unsigned long)file_inode(fp->filp));
-		list_add_tail(&lock->flist, &fp->lock_list);
+		ksmbd_file_lock_list_add(fp, lock);
 	}
 	spin_unlock(&file_locks_lock);
 	return ret;
@@ -800,8 +815,126 @@ void ksmbd_file_lock_remove(struct ksmbd_lock *lock)
 	wake_up_all(&ksmbd_lock_wait);
 }
 
+/*
+ * Serialize VFS range updates across concurrent unlocks so an F_RDLCK
+ * downgrade cannot run after another unlock has already released the range.
+ */
+static DEFINE_MUTEX(file_locks_unlock_mutex);
+
+/*
+ * Find the next sub-range inside [cur, end] that needs a VFS update after a
+ * lock has been removed from @fp.  Because fp->lock_list is sorted by start,
+ * this is a single forward pass under file_locks_lock.  Uncovered gaps return
+ * F_UNLCK; when @downgrade is true, ranges covered only by remaining shared
+ * locks return F_RDLCK so a released exclusive lock is downgraded in the VFS.
+ */
+static bool ksmbd_file_lock_next_segment(struct ksmbd_file *fp, loff_t cur,
+					 loff_t end, bool downgrade,
+					 loff_t *seg_start, loff_t *seg_end,
+					 unsigned char *seg_type)
+{
+	struct ksmbd_lock *cmp;
+	loff_t gap_hi = end;
+	loff_t shared_end = 0;
+	bool has_shared = false;
+
+	spin_lock(&file_locks_lock);
+	list_for_each_entry(cmp, &fp->lock_list, flist) {
+		loff_t start, fl_end;
+		bool is_excl;
+
+		if (cmp->pending || !cmp->vfs_locked)
+			continue;
+		start = ksmbd_lock_vfs_start(cmp);
+		if (start > end)
+			break;
+		fl_end = ksmbd_lock_vfs_end(cmp);
+		is_excl = !downgrade || (cmp->flags & SMB2_LOCKFLAG_EXCLUSIVE);
+
+		if (start > cur) {
+			if (!has_shared) {
+				if (start <= gap_hi)
+					gap_hi = start - 1;
+				break;
+			}
+			if (is_excl) {
+				if (start - 1 < shared_end)
+					shared_end = start - 1;
+				break;
+			}
+			if (start - 1 > shared_end)
+				break;
+			if (fl_end > shared_end)
+				shared_end = fl_end;
+			continue;
+		}
+
+		if (fl_end < cur)
+			continue;
+		if (is_excl) {
+			if (fl_end >= end) {
+				spin_unlock(&file_locks_lock);
+				return false;
+			}
+			cur = fl_end + 1;
+			if (has_shared && shared_end < cur)
+				has_shared = false;
+		} else if (!has_shared || fl_end > shared_end) {
+			shared_end = fl_end;
+			has_shared = true;
+		}
+	}
+	spin_unlock(&file_locks_lock);
+
+	*seg_start = cur;
+	if (has_shared) {
+		*seg_end = min(end, shared_end);
+		*seg_type = F_RDLCK;
+	} else {
+		*seg_end = gap_hi;
+		*seg_type = F_UNLCK;
+	}
+	return true;
+}
+
+/**
+ * ksmbd_file_lock_release_range() - release VFS ranges not covered by remaining locks
+ * @fp: open whose VFS lock range is being released
+ * @fl: POSIX file_lock describing the range to release
+ * @downgrade: true when an exclusive lock was removed and remaining shared
+ *             ranges should be downgraded to F_RDLCK
+ *
+ * Context: May sleep.
+ * Return: 0 on success or negative errno from vfs_lock_file().
+ */
+int ksmbd_file_lock_release_range(struct ksmbd_file *fp, struct file_lock *fl,
+				  bool downgrade)
+{
+	loff_t cur = fl->fl_start;
+	loff_t end = fl->fl_end;
+	loff_t seg_start, seg_end;
+	unsigned char seg_type;
+	int ret = 0;
+
+	mutex_lock(&file_locks_unlock_mutex);
+	while (ksmbd_file_lock_next_segment(fp, cur, end, downgrade,
+					    &seg_start, &seg_end, &seg_type)) {
+		fl->c.flc_type = seg_type;
+		fl->fl_start = seg_start;
+		fl->fl_end = seg_end;
+		ret = vfs_lock_file(fp->filp, F_SETLK, fl, NULL);
+		if (ret)
+			break;
+		if (seg_end >= end)
+			break;
+		cur = seg_end + 1;
+	}
+	mutex_unlock(&file_locks_unlock_mutex);
+	return ret;
+}
+
 /* Unlock a large range, including any portion represented by a VFS lock. */
-int ksmbd_file_lock_unlock(struct ksmbd_lock *lock)
+int ksmbd_file_lock_unlock(struct ksmbd_file *fp, struct ksmbd_lock *lock)
 {
 	struct inode *inode = file_inode(lock->fl->c.flc_file);
 	struct ksmbd_lock *cmp, *match = NULL;
@@ -825,8 +958,11 @@ int ksmbd_file_lock_unlock(struct ksmbd_lock *lock)
 	if (!match)
 		return -ENOENT;
 
-	if (match->vfs_locked)
-		ret = vfs_lock_file(lock->fl->c.flc_file, F_SETLK, lock->fl, NULL);
+	if (match->vfs_locked) {
+		bool is_excl = match->flags & SMB2_LOCKFLAG_EXCLUSIVE;
+
+		ret = ksmbd_file_lock_release_range(fp, lock->fl, is_excl);
+	}
 	if (ret) {
 		spin_lock(&file_locks_lock);
 		match->pending = false;
@@ -844,10 +980,11 @@ int ksmbd_file_lock_unlock(struct ksmbd_lock *lock)
 /**
  * ksmbd_file_lock_check() - check conflicts or remove an exact unlock match
  * @lock: unregistered lock from the current request
+ * @was_excl: optional output set to true if an exclusive lock was removed
  *
  * Return: 0 on success, -ENOENT for an unmatched unlock, or -EAGAIN on conflict.
  */
-int ksmbd_file_lock_check(struct ksmbd_lock *lock)
+int ksmbd_file_lock_check(struct ksmbd_lock *lock, bool *was_excl)
 {
 	struct inode *inode = file_inode(lock->fl->c.flc_file);
 	struct ksmbd_lock *cmp, *lock_to_remove = NULL;
@@ -891,6 +1028,9 @@ int ksmbd_file_lock_check(struct ksmbd_lock *lock)
 		}
 	}
 	if (lock_to_remove) {
+		if (was_excl)
+			*was_excl = lock_to_remove->flags &
+				    SMB2_LOCKFLAG_EXCLUSIVE;
 		hash_del(&lock_to_remove->hlist);
 		list_del_init(&lock_to_remove->flist);
 		ret = 0;
@@ -924,7 +1064,7 @@ void ksmbd_file_lock_add(struct ksmbd_file *fp, struct list_head *locks)
 		}
 		hash_add(file_locks, &lock->hlist,
 			 (unsigned long)file_inode(fp->filp));
-		list_add_tail(&lock->flist, &fp->lock_list);
+		ksmbd_file_lock_list_add(fp, lock);
 	}
 	spin_unlock(&file_locks_lock);
 }
diff --git a/fs/smb/server/vfs_cache.h b/fs/smb/server/vfs_cache.h
index 3abe70de2..0f64f10ec 100644
--- a/fs/smb/server/vfs_cache.h
+++ b/fs/smb/server/vfs_cache.h
@@ -52,12 +52,29 @@ struct ksmbd_lock {
 	unsigned long long end;
 };
 
-int ksmbd_file_lock_check(struct ksmbd_lock *lock);
+/*
+ * Byte range a VFS-backed lock holds in the VFS.  vfs_lock_file() may widen
+ * lock->fl to the extent of a POSIX lock it merged with, so derive the range
+ * from the request instead of reading lock->fl back.
+ */
+static inline loff_t ksmbd_lock_vfs_start(const struct ksmbd_lock *lock)
+{
+	return lock->start;
+}
+
+static inline loff_t ksmbd_lock_vfs_end(const struct ksmbd_lock *lock)
+{
+	return min_t(u64, lock->end, OFFSET_MAX);
+}
+
+int ksmbd_file_lock_check(struct ksmbd_lock *lock, bool *was_excl);
 void ksmbd_file_lock_add(struct ksmbd_file *fp, struct list_head *locks);
 bool ksmbd_file_lock_conflict(struct ksmbd_lock *lock);
 int ksmbd_file_lock_reserve(struct ksmbd_file *fp, struct ksmbd_lock *lock);
 void ksmbd_file_lock_remove(struct ksmbd_lock *lock);
-int ksmbd_file_lock_unlock(struct ksmbd_lock *lock);
+int ksmbd_file_lock_release_range(struct ksmbd_file *fp, struct file_lock *fl,
+				  bool downgrade);
+int ksmbd_file_lock_unlock(struct ksmbd_file *fp, struct ksmbd_lock *lock);
 extern wait_queue_head_t ksmbd_lock_wait;
 
 struct stream {

base-commit: be8a00e8dd1c0891210bb01d1b2f2ae626e52571
-- 
2.49.0

