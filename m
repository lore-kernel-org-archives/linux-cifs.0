Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.119
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797756179;
	b=gjXqatl2h+tRffoB3w3/I8Qx0WfXcVVL3yVWwooUIwZOzfkMXYyOWoMJKMZEYMQmSu0d
	 hNavle9Mvc05gf2xgPcX52+LhVDUjRqspWPUDpXxkKEb7F+a1FchfDlEWp56ATPB0vSpH
	 133njkv+/mXzs+4fCH9X0GVpXxjuP65x1ADIZfs4Twr1WXI+9gzlAMogxzSpgmhflyDRy
	 3cPImeaMLxmeVFKtgh8bpdsm5y6BRCl9p4EmAzNr46tYg9CIEnt6aiSmuIuJK1itj/FX4
	 HXeiEs/yOApzFLQ9nfn1ithyC3UpStVKlWxOVWyWgOSdkR2bss/GODDVNDvwZYzWq2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797756179;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Mh+nQ4+H0ViQw9jsTMlRD0zvzcGpguBP9vDKUHQo3Cs=;
	b=DajsAoiXyc/wdg1sgNaJKAL6jM+ehBzLOum3ZKvXSqT5clba1fa6daIwX2SdeeqLqG61
	 5lCSMZ08E7+PzT5uz9EthrzOjQdCGVAcmfXAOLaTAijC05jaQceCuLSx4G9zS9YXnX8pA
	 SWdY5qhOKuGpQM1LwMkL7Y71YsmTN1kLl2w5iDWahaJDTLDLpmu9FmpAHENDowHvGV4L5
	 lltEhHBZoMOAVwBDlzY0/a32YXu1r6R7PookwHvH3eKTaNDBoKyCoWsrI7Ratu6anOTeQ
	 VL6vGhcS1YAXGEKZTFei8oLMR9lEXJ+7/v9h+UdGsHpigARQwyAckAJjbcYFap/L5Iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chenxiaosong.com;
	spf=pass smtp.mailfrom=chenxiaosong.com;
	dkim=pass header.d=chenxiaosong.com header.i=@chenxiaosong.com header.a=rsa-sha256 header.s=key1 header.b=PtpXI8u8;
	arc=none smtp.remote-ip=95.215.58.119
Received: from mta1.migadu.com (out-119.mta1.migadu.com [95.215.58.119])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BF61606A31A
	for <linux-cifs@vger.kernel.org>; Sun, 20 Dec 2026 08:42:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2BF61606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chenxiaosong.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chenxiaosong.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=chenxiaosong.com header.i=@chenxiaosong.com header.a=rsa-sha256 header.s=key1 header.b=PtpXI8u8
X-Envelope-To: linux-cifs@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=vkZPvxkz5it1zII8kCSTzLB3U/pXTPnj4reAgPEyHdk=;
 c=simple/simple; d=chenxiaosong.com;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797756176; v=1; x=1798360976;
 b=PtpXI8u8pOFAxZWVocbDhp/HH/6U1082+5ya1DjiI8IcYdYqP6q6VZtXxX7/UyM8AFc6kcxs
 wXyaBufHM1F0YX1m+dGoco9WDTxc13n06+dUrAgDrybI4hyuW+4/aPTXympwpZksjPRykyBTbYC
 kziCKBN7CQJfvIQd3KrEXSb0O+ZhCVigsyLEmTubnTafteKk6hgCMgSV95WeVzM61Xar4wxALoF
 3ubScjowT0ED9NqIzI7AmCfbNzQpSfrGwe18awKDdwy8pMC0MMSXPL5SHbGqJNQPkHc8+KQuyKt
 bAQEG5r9dh2NQ/5VEXL+WO6DRiXe1qHdCK9AHSD7d8Ltw==
X-Envelope-To: linux-cifs@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 9cc30fd4b6af9bd9;
	Sun, 20 Dec 2026 08:42:56 +0000
X-Mizu-Trace-ID: 9cc30fd4b6af9bd9
X-Migadu-Flow: FLOW_OUT
From: ChenXiaoSong <chenxiaosong@chenxiaosong.com>
To: linkinjeon@kernel.org,
	pc@manguebit.org,
	ronniesahlberg@gmail.com,
	sprasad@microsoft.com,
	tom@talpey.com,
	bharathsm@microsoft.com,
	metze@samba.org,
	chenxiaosong@chenxiaosong.com
Cc: linux-cifs@vger.kernel.org,
	ChenXiaoSong <chenxiaosong@kylinos.cn>
Subject: [RFC PATCH v2 2/2] smb/client: resume cached directory scans without serializing readers
Date: Sun, 20 Dec 2026 08:42:41 +0000
Message-ID: <20261220084241.817091-3-chenxiaosong@chenxiaosong.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261220084241.817091-1-chenxiaosong@chenxiaosong.com>
References: <20261220084241.817091-1-chenxiaosong@chenxiaosong.com>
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

From: ChenXiaoSong <chenxiaosong@kylinos.cn>

Each getdents64() call walks the cached list from the start while
holding de_mutex. With small buffers, readers skip the same entries
many times and block each other.

Index every 64th entry so each call can start near ctx->pos. Check
the last entry for EOF. Once the list is complete, it is read-only.
Drop de_mutex before copying entries so readers can run in parallel.

Key Test Steps:

  # Server (ksmbd exports /tmp/s_test on tmpfs as "test")
  python: d = Path("/tmp/s_test/dir-bench")
          d.mkdir()
          for i in range(32768):
              (d / f"{i:08d}").touch()

  # Client (nounix, GNU coreutils 9.4, same directory per reader)
  opts=vers=3.1.1,username=root,nosharesock,cache=none
  mount -t cifs "//$server_ip/test" /mnt -o "$opts"
  export LC_ALL=C
  ls /mnt/dir-bench >/dev/null
  ls -U /mnt/dir-bench >/dev/null

  # For getdents64, use the listed buffer size. In the mixed case
  # give each reader one of 4, 8, 12, 16, 24, 32, 48 and 64 KiB.
  C program: int fd = open("/mnt/dir-bench", O_RDONLY | O_DIRECTORY);
             while (syscall(SYS_getdents64, fd, buf, size) > 0)
                     /* consume records */;
             close(fd);
  umount /mnt

Test Results (two 4-vCPU VMs):

  Operation  Readers  Runs  Before (scans/s)  After (scans/s)  Gain
  ls         1        10    42.25             49.62            +17.44%
  ls         4        10    162.36            298.21           +83.67%
  ls -U      1        6     77.14             82.56            +7.02%
  ls -U      4        10    491.68            560.92           +14.08%
  ls -U      8        6     455.80            595.11           +30.56%
  4 KiB      1        6     39.05             771.89           +1876.58%
  4 KiB      4        6     39.08             2624.40          +6614.75%
  32 KiB     1        6     229.77            871.95           +279.48%
  32 KiB     4        6     231.25            3259.72          +1309.58%
  1 MiB      4        6     669.70            3262.22          +387.12%
  mixed      8        6     192.01            3111.54          +1520.51%

Signed-off-by: ChenXiaoSong <chenxiaosong@kylinos.cn>
---
 fs/smb/client/cached_dir.c |   4 +-
 fs/smb/client/cached_dir.h |   1 +
 fs/smb/client/readdir.c    | 108 ++++++++++++++++++++++++++++++-------
 3 files changed, 92 insertions(+), 21 deletions(-)

diff --git a/fs/smb/client/cached_dir.c b/fs/smb/client/cached_dir.c
index 50217f47a0ed..ee18077d7fe1 100644
--- a/fs/smb/client/cached_dir.c
+++ b/fs/smb/client/cached_dir.c
@@ -758,9 +758,7 @@ static void free_cached_dir(struct cached_fid *cfid)
 	dput(cfid->dentry);
 	cfid->dentry = NULL;
 
-	/*
-	 * Delete all cached dirent names
-	 */
+	kvfree(cfid->dirents.index);
 	list_for_each_entry_safe(dirent, q, &cfid->dirents.entries, entry) {
 		list_del(&dirent->entry);
 		kfree(dirent->name);
diff --git a/fs/smb/client/cached_dir.h b/fs/smb/client/cached_dir.h
index fc756836da95..5eb3a8135d56 100644
--- a/fs/smb/client/cached_dir.h
+++ b/fs/smb/client/cached_dir.h
@@ -27,6 +27,7 @@ struct cached_dirents {
 	struct mutex de_mutex;
 	loff_t pos;		 /* Expected ctx->pos */
 	struct list_head entries;
+	struct cached_dirent **index;	/* Sparse index of the completed list */
 	/* accounting for cached entries in this directory */
 	unsigned long entries_count;
 	unsigned long bytes_used;
diff --git a/fs/smb/client/readdir.c b/fs/smb/client/readdir.c
index 91b977131e82..9c5f048c02eb 100644
--- a/fs/smb/client/readdir.c
+++ b/fs/smb/client/readdir.c
@@ -871,13 +871,84 @@ find_cifs_entry(const unsigned int xid, struct cifs_tcon *tcon, loff_t pos,
 	return rc;
 }
 
-static bool emit_cached_dirents(struct cached_dirents *cde,
+#define CIFS_DIRENT_INDEX_STRIDE 64
+
+/* Index the last entry of each full block before publishing the list. */
+static void index_cached_dirents(struct cached_fid *cfid)
+{
+	struct cached_dirents *cde = &cfid->dirents;
+	unsigned long nr = cde->entries_count / CIFS_DIRENT_INDEX_STRIDE;
+	struct cached_dirent *dirent;
+	unsigned long i = 0;
+	size_t bytes;
+
+	if (cde->entries_count <= CIFS_DIRENT_INDEX_STRIDE)
+		return;
+
+	/* The list remains usable if the optional index cannot be allocated. */
+	cde->index = kvmalloc_objs(*cde->index, nr, GFP_NOFS | __GFP_NOWARN);
+	if (!cde->index)
+		return;
+
+	list_for_each_entry(dirent, &cde->entries, entry) {
+		if (++i % CIFS_DIRENT_INDEX_STRIDE)
+			continue;
+		cde->index[i / CIFS_DIRENT_INDEX_STRIDE - 1] = dirent;
+		cond_resched();
+	}
+
+	bytes = nr * sizeof(*cde->index);
+	cde->bytes_used += bytes;
+	atomic64_add(bytes, &cfid->cfids->total_dirents_bytes);
+	atomic64_add(bytes, &cifs_dircache_bytes_used);
+}
+
+static struct cached_dirent *cached_dirent_start(struct cached_dirents *cde, loff_t pos)
+{
+	struct cached_dirent *first, *last;
+	unsigned long lo = 0, hi = cde->entries_count / CIFS_DIRENT_INDEX_STRIDE;
+
+	last = list_last_entry_or_null(&cde->entries, struct cached_dirent, entry);
+	if (!last || pos > last->pos)
+		return NULL;
+
+	first = list_first_entry(&cde->entries, struct cached_dirent, entry);
+	if (!cde->index || pos <= first->pos)
+		return first;
+
+	/* Positions may have holes. Keep first->pos < pos <= last->pos. */
+	while (lo < hi) {
+		unsigned long mid = lo + (hi - lo) / 2;
+		struct cached_dirent *de = cde->index[mid];
+
+		if (de->pos < pos) {
+			first = de;
+			lo = mid + 1;
+		} else {
+			last = de;
+			hi = mid;
+		}
+	}
+
+	/* Walk back from the upper bound if it is closer to the target. */
+	if (pos - first->pos <= last->pos - pos)
+		return first;
+	while (last->pos > pos)
+		last = list_prev_entry(last, entry);
+	return last;
+}
+
+static void emit_cached_dirents(struct cached_dirents *cde,
 				struct dir_context *ctx)
 {
 	struct cached_dirent *dirent;
 	bool rc;
 
-	list_for_each_entry(dirent, &cde->entries, entry) {
+	dirent = cached_dirent_start(cde, ctx->pos);
+	if (!dirent)
+		return;
+
+	list_for_each_entry_from(dirent, &cde->entries, entry) {
 		/*
 		 * Skip all early entries prior to the current lseek()
 		 * position.
@@ -901,10 +972,9 @@ static bool emit_cached_dirents(struct cached_dirents *cde,
 			      dirent->fattr.cf_uniqueid,
 			      dirent->fattr.cf_dtype);
 		if (!rc)
-			return rc;
+			return;
 		ctx->pos++;
 	}
-	return true;
 }
 
 static void update_cached_dirents_count(struct cached_dirents *cde,
@@ -918,9 +988,11 @@ static void update_cached_dirents_count(struct cached_dirents *cde,
 	cde->pos++;
 }
 
-static void finished_cached_dirents_count(struct cached_dirents *cde,
-					struct dir_context *ctx, struct file *file)
+static void finish_cached_dirents(struct cached_fid *cfid,
+				  struct dir_context *ctx, struct file *file)
 {
+	struct cached_dirents *cde = &cfid->dirents;
+
 	if (cde->file != file)
 		return;
 	if (cde->is_valid || cde->is_failed)
@@ -928,6 +1000,9 @@ static void finished_cached_dirents_count(struct cached_dirents *cde,
 	if (ctx->pos != cde->pos)
 		return;
 
+	/* No more entries may be appended once readers see this list. */
+	cde->file = NULL;
+	index_cached_dirents(cfid);
 	cde->is_valid = 1;
 }
 
@@ -1138,25 +1213,22 @@ int cifs_readdir(struct file *file, struct dir_context *ctx)
 
 	mutex_lock(&cfid->dirents.de_mutex);
 	/*
-	 * If this was reading from the start of the directory
-	 * we need to initialize scanning and storing the
-	 * directory content.
+	 * Only the first scan may populate this cache.  The builder
+	 * drops its file pointer on completion, but pos stays nonzero.
 	 */
-	if (ctx->pos == 0 && cfid->dirents.file == NULL) {
+	if (ctx->pos == 0 && !cfid->dirents.pos) {
 		cfid->dirents.file = file;
 		cfid->dirents.pos = 2;
 	}
 	/*
-	 * If we already have the entire directory cached then
-	 * we can just serve the cache.
+	 * Once complete, the list is immutable.  Invalidation prevents
+	 * new lookups but leaves the entries in place until the last
+	 * reference to cfid is dropped.
 	 */
 	if (cfid->dirents.is_valid) {
-		if (!dir_emit_dots(file, ctx)) {
-			mutex_unlock(&cfid->dirents.de_mutex);
-			goto rddir2_exit;
-		}
-		emit_cached_dirents(&cfid->dirents, ctx);
 		mutex_unlock(&cfid->dirents.de_mutex);
+		if (dir_emit_dots(file, ctx))
+			emit_cached_dirents(&cfid->dirents, ctx);
 		goto rddir2_exit;
 	}
 	mutex_unlock(&cfid->dirents.de_mutex);
@@ -1211,7 +1283,7 @@ int cifs_readdir(struct file *file, struct dir_context *ctx)
 	} else {
 		if (cfid) {
 			mutex_lock(&cfid->dirents.de_mutex);
-			finished_cached_dirents_count(&cfid->dirents, ctx, file);
+			finish_cached_dirents(cfid, ctx, file);
 			mutex_unlock(&cfid->dirents.de_mutex);
 		}
 		cifs_dbg(FYI, "Could not find entry\n");
-- 
2.56.1

