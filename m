Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797687674;
	b=DP3rKDX+eXLO210qLNL5dqAii+aiZbUISP05mW5Erzs+Do3o1t3Ktnn5OJnhcOrrxq0K
	 dawWlzwpBl0UCLHa6I59qis732Tlak3rvHQ4/gl4euyY5LTxxL3B1iQTOm1tMWfnilKtB
	 7YSIQK/+rYXCQwCyJ7YGtbCK1l/iePZAgN9dOlYGB1ImhpOgorHTEszaRDaKVd31o/9Ln
	 zSKTCS03kSGfB7wCkM0vjwkzoAP2WxYvoU/cAl/pzqJk7oedIgly8pQJxzQphrPSTAHpC
	 WteBnPJg2gskEj9R5XtuX8RKAfw0kBpn6yHvg3huAu5EzsKpYvZ6/HGnyc4z5WAxZGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797687674;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=MpWQcXkKkmJ2ap2bYgiTxwy4ggY/CSD38N8zWcpmW+0=;
	b=WeyKsWRNvj+iZAWJwPVJJltly7zcbsJvbn6j0vjYkYXbsYffjfWfTSaejClMEkCuRs2Z
	 Z1BX7OQsZMPsACI+w6xwHV8HPzPFHg0dt4TOXsO2Uvxc9iS9PtkHjS+6M4hugyK2swL/V
	 wptyK7+1TGcpu6NUVWKA0YrhS+czuCay4PhyXJjLaPDw8z2kgHf6kZ3DOkGB/HEwa5b8L
	 RSumaV1WYlU7SJ7jQ1RaIhD6LeD0eBMWBghSHGSVLNicLs8tTsROHcGoJ8uENEE3maqz2
	 DjTmNGEutcTGEzMsJTxQhB0XmTbJlCPJgf5rzPJ6FHYyt8Q/c1mGFFCY/i0GKyTJKSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ltrTPoib;
	arc=none smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C4F5606A332
	for <linux-cifs@vger.kernel.org>; Sat, 19 Dec 2026 13:41:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C4F5606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ltrTPoib
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3b9ad194012so242335a91.0
        for <linux-cifs@vger.kernel.org>; Sat, 19 Dec 2026 05:41:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797687673; x=1798292473; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=MpWQcXkKkmJ2ap2bYgiTxwy4ggY/CSD38N8zWcpmW+0=;
        b=ltrTPoibUpzbyAAJTlmSq2NUDA6aZMsDHHCNWJpA8xDjJZynGI59iSTGZSlEHQEEf8
         wYZxLdc1XZPztPPc7G9JL/sijb69fNLmmgLSHnLeq3Yr5wD6mrXjb3xhgXNpGrG1cJEt
         OZmWsfF6Cs1l/XBWQREl89iHYxQ1ro4NEItPHM8TJ1vDrxpg7EMu23ZsySckAnGm9g7q
         7kSmIMXeklhlglyi79G8biRYEsP4HTvyKcGNJvaudBUU0kJNSNbKKId7EsbdjuQq7jvs
         yqMNeJ2CSYVd76K1NjeOTr8IkLFS0FOlYa6z7e7VFgwRwoB76rPMYlJst0FtWTu8eb5C
         Yr9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797687673; x=1798292473;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MpWQcXkKkmJ2ap2bYgiTxwy4ggY/CSD38N8zWcpmW+0=;
        b=rF8uCRqZsQzdWyUwVgCR9DFivOxKQDmDbYwVrdfR7btohFsdbBJJOL7RIakgQ1xVFx
         iJgjlQ7ISBIJt73SUouCVRAfTKDo9QX2ySu61tTBoYKBat8tFtZclY2XZkEdEpZGNAvg
         SLnrV6ZrT9W0YYbPN4QavtRsuuMglpG2NSutaaWeP/IZSQjcxtydr1WVLue7wSX2YtVL
         D9w5F9HUlLVltlab6WCbQNK1t5iHlfPgh+Rs6PnMATM0GZ8TMN+5DioXTfEEUBoQX+T/
         ydUVXKESI5saZlRVGnU4NDitMWnFpEhWgmv/f8e9NFaxZ7s8pcX89MDZVNwdoW6t7Kr4
         ROew==
X-Forwarded-Encrypted: i=1; AL+hErFOw8jkyih/SJ/HiB8J34wPUG0wvRuUJ2ZMbNS8VcalUl03i4hYSNjYMdlYRmQTeMZun8DGV241JLzK@vger.kernel.org
X-Gm-Message-State: AB4q+uFaBk8AD3uyQMGf6ynSBZImk7Bhz7yfASX2VObyq7+qOF78EB8N
	Jtl2oQE2c+vf/aRd3RChy2SgP65TjvPGb4TxvZFOdiM22hCLZ6Qj21gR
X-Gm-Gg: AZFdTZcwNMTqj/zqm31AfVvBkmPcG7KKOVOxdrNISqPtjPv4YVThcBJi8xRioEalX4h
	co2UN8Wu/4hobZ+EeXQZwqGkqjAvHNgZcUq9PkYkVLxwX8X0gJZ9F9Duo2aE1W9Yx9g3icCynth
	G5+QcVY/ssgmWsO6a+fbZMzbDjjJR7lHe2ngn2RATTt7rW06GM4iK49idOue6MNGLLoAPBaekTX
	r0yvB0/1PLtPFZZxUfBNjzUnX3S+x+6kImGMbX2+asFI5yiCgO2lGlX0Sm/AkQYfV1fnlwNZ3u0
	TQshs6CyuC4Myy/L5lYtNVevbBNgTPoHGQR6hwZzi7z4E8a/9YTCG2JkZ9xXGnhU+lV4C3jHo8n
	2EP8/IU1qn712xR6F8Fg6a6M/uuMxR0fRhnaUGAbkea3Rps+9rtfg/gL5GsZO/nmaGfE6zdKPzc
	S5I1GHQSUQR3ioZr4PrWLXWTgPEVsMDEt/b4t4qaTdbESVvECjjel6Xz6hFPpGxO563sSWM/9VF
	NWy8oxAbvCE4i/NtyFHxBN28AyzIYrkzvO9SbDPsH3VEWkvVbD0dQBo8RP+PxXF1rME1qvj8mtv
	Os/N/+84u2Nre/sOm60dG3OQtVyQg88pFh5GfgJGZgx3urpQ0cLyaz5q8o357ihx9xcEoQbTY2i
	K16MddpT3JHkK9e0fa5hk
X-Received: by 2002:a17:90a:108f:b0:3b9:b67e:5f27 with SMTP id 98e67ed59e1d1-3b9b67e6289mr667483a91.40.1797687672868;
        Sat, 19 Dec 2026 05:41:12 -0800 (PST)
Received: from w2lab-server.comp.nus.edu.sg ([137.132.218.132])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9a6b23d1esm3908891a91.9.2026.12.19.05.41.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 05:41:12 -0800 (PST)
From: Zong Cao <zong.carry@gmail.com>
To: Paulo Alcantara <pc@manguebit.org>,
	Namjae Jeon <linkinjeon@kernel.org>
Cc: Ronnie Sahlberg <ronniesahlberg@gmail.com>,
	Shyam Prasad N <sprasad@microsoft.com>,
	Tom Talpey <tom@talpey.com>,
	Bharath SM <bharathsm@microsoft.com>,
	linux-cifs@vger.kernel.org,
	Zong Cao <zong.carry@gmail.com>
Subject: [PATCH] smb: client: fix lock_sem recursion in cifs_writev() on reopen
Date: Sat, 19 Dec 2026 21:41:08 +0800
Message-ID: <20261219134108.3863983-1-zong.carry@gmail.com>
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

In cifs_writev() (called from cifs_strict_writev()), cinode->lock_sem
is acquired with down_read() across netfs_buffered_write_iter_locked().
If the source buffer is a MAP_SHARED mapping of an SMB file whose page
must be faulted in after a reconnect (cfile->invalidHandle == true),
fault_in_iov_iter_readable() enters filemap_fault() (taking
mapping.invalidate_lock) -> netfs_read_folio() -> cifs_prepare_read()
-> cifs_reopen_file() -> cifs_has_mand_locks(), which calls plain
down_read(&cinode->lock_sem).

lockdep reports this as recursive locking, and as a circular dependency
with mapping.invalidate_lock once a direct write or another mmap fault
is involved.

Reproduced against an unpatched v7.4-rc5+ (d14d00a5fea1, lockdep) by
writing to a file from a MAP_SHARED mapping of the same file after
forcing a reconnect:

  WARNING: possible recursive locking detected
  7.4.0-rc5-gd14d00a5fea1 #1 Not tainted
  --------------------------------------------
  python3/337 is trying to acquire lock:
  ffff88810077a8a0 (&cifsi->lock_sem){++++}-{4:4}, at: cifs_reopen_file+0x1966/0x2d50

  but task is already holding lock:
  ffff88810077a8a0 (&cifsi->lock_sem){++++}-{4:4}, at: cifs_strict_writev+0x6aa/0xf60
  ...
  Call Trace:
   down_read+0x96/0x4b0
   cifs_reopen_file+0x1966/0x2d50
   cifs_reopen_file_retry+0x204/0x760
   cifs_prepare_read+0x867/0xea0
   ...
   filemap_fault+0x3e3/0x2640
   ...
   fault_in_iov_iter_readable+0x101/0x2c0
   netfs_perform_write+0x194/0x18c0
   cifs_strict_writev+0x749/0xf60

It is not a real deadlock: every writer takes lock_sem through
cifs_down_write(), which loops on down_write_trylock(), so a nested
reader never waits behind a queued writer.  cifs_relock_file(), which
runs right after cifs_has_mand_locks() in cifs_reopen_file(), already
tells lockdep so with down_read_nested().  Still, the first splat
disables lockdep for the rest of the boot.

Also, since commit 836bb3268db4 ("smb3: fix lock breakage for cached
writes"), cifs_writev() only looks for lock conflicts when
CIFS_MOUNT_NOPOSIXBRL is set, yet it still takes lock_sem on every
mount, unlike cifs_strict_readv().

Use down_read_nested(&cinode->lock_sem, SINGLE_DEPTH_NESTING) in
cifs_has_mand_locks() to match cifs_relock_file(), and only acquire
cinode->lock_sem in cifs_writev() when CIFS_MOUNT_NOPOSIXBRL is set.

Tested against the reproducer on v7.4-rc5+ (d14d00a5fea1), on default
and forcemandatorylock mounts; compile-tested on cifs-next
(c1a388a3cbab).

An AI assistant was used to help draft this patch and changelog.

Fixes: 836bb3268db4 ("smb3: fix lock breakage for cached writes")
Cc: stable@vger.kernel.org
Signed-off-by: Zong Cao <zong.carry@gmail.com>
---
Note: based on cifs-next (c1a388a3cbab).  This touches the same lines as
Paulo Alcantara's v5 byte-range lock series; happy to rebase on top of it.

 fs/smb/client/file.c | 17 ++++++++++-------
 1 file changed, 10 insertions(+), 7 deletions(-)

diff --git a/fs/smb/client/file.c b/fs/smb/client/file.c
index d32f14b6c579..b52a18279a88 100644
--- a/fs/smb/client/file.c
+++ b/fs/smb/client/file.c
@@ -1094,7 +1094,7 @@ cifs_has_mand_locks(struct cifsInodeInfo *cinode)
 	struct cifs_fid_locks *cur;
 	bool has_locks = false;
 
-	down_read(&cinode->lock_sem);
+	down_read_nested(&cinode->lock_sem, SINGLE_DEPTH_NESTING);
 	list_for_each_entry(cur, &cinode->llist, llist) {
 		if (!list_empty(&cur->locks)) {
 			has_locks = true;
@@ -3568,6 +3568,7 @@ cifs_writev(struct kiocb *iocb, struct iov_iter *from)
 	struct cifsInodeInfo *cinode = CIFS_I(inode);
 	struct TCP_Server_Info *server = tlink_tcon(cfile->tlink)->ses->server;
 	struct cifs_sb_info *cifs_sb = CIFS_SB(inode);
+	bool check_brl = cifs_sb_flags(cifs_sb) & CIFS_MOUNT_NOPOSIXBRL;
 	ssize_t rc;
 
 	rc = netfs_start_io_write(inode);
@@ -3578,16 +3579,17 @@ cifs_writev(struct kiocb *iocb, struct iov_iter *from)
 	 * We need to hold the sem to be sure nobody modifies lock list
 	 * with a brlock that prevents writing.
 	 */
-	down_read(&cinode->lock_sem);
+	if (check_brl)
+		down_read(&cinode->lock_sem);
 
 	rc = generic_write_checks(iocb, from);
 	if (rc <= 0)
 		goto out;
 
-	if ((cifs_sb_flags(cifs_sb) & CIFS_MOUNT_NOPOSIXBRL) &&
-	    (cifs_find_lock_conflict(cfile, iocb->ki_pos, iov_iter_count(from),
-				     server->vals->exclusive_lock_type, 0,
-				     NULL, CIFS_WRITE_OP))) {
+	if (check_brl &&
+	    cifs_find_lock_conflict(cfile, iocb->ki_pos, iov_iter_count(from),
+				    server->vals->exclusive_lock_type, 0,
+				    NULL, CIFS_WRITE_OP)) {
 		rc = -EACCES;
 		goto out;
 	}
@@ -3596,7 +3598,8 @@ cifs_writev(struct kiocb *iocb, struct iov_iter *from)
 	cifs_update_i_blocks_after_write(iocb, rc);
 
 out:
-	up_read(&cinode->lock_sem);
+	if (check_brl)
+		up_read(&cinode->lock_sem);
 	netfs_end_io_write(inode);
 	if (rc > 0)
 		rc = generic_write_sync(iocb, rc);

base-commit: c1a388a3cbab277bd5751f6782b075611de59fc2
-- 
2.49.0

