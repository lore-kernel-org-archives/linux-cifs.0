Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.141
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797702561;
	b=CBmmYDm9auTSL5VxZbbADRvagjWbQvgAW16ScNw10/Y0gTkNck+0FNLlmICXg+4oLie7
	 s7zJsXOCZE8ICuoXDg4W71CAEeQi+4kVbXqGt28bYXjmGYEYMfXAo+MFv0n6RVYsUQt9h
	 Vj6E/KkwNn/gQ0NCK2UppJTzat0hWOpX3j6YLZn9nSxtdP+An3dqcp7lN+aXXtw6SoZpm
	 KCnYquB/ZcP8yAPVJ6Ai3n9xUS5KBid++P6GgT2YtOZ3Dicsha9hdoTBB68MqG97eBHbp
	 PWqvAywHYNtLHcnlYoIuM+4JuXy874zdP6H2PQ16gMWNM+nL05r466dmUlyLbmqSS9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797702561;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=1Hkrq0bCZ5KtrLdtVi68z9eaPa1u/AMI3bC42t4YFn8=;
	b=jI5IgxJR03DVJVy3HGl0v48bEtI5VJQ/zbuZh2n+J4YAPDoY8US7nz1zUQsVKlRFvO2b
	 gRafQKIZYM8lDXbJ47oSUKfQU55dpYqvdrh/6ZvMa8+/ETDkPKMq0WowrGV8zuafjCyep
	 akOKtIIF2s3L2M6gdOBJO5N2PnFB6t6H1gHKBWaXOIjIx2ACiPmTe/dJykZ16mMMU3pPE
	 kFAxtd1jvb/Lyb3kNFdwOHL2bDZs5ooz/CtktW3VdhAqEPmc51EcY04xtpn6xbA2BQ3F8
	 8V0b5zppi1HpeGz40IUSlx2U617KOmutvRwYcKifLwy+bDhdq9Ssc3OwW2Nqbr5b1bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chenxiaosong.com;
	spf=pass smtp.mailfrom=chenxiaosong.com;
	dkim=pass header.d=chenxiaosong.com header.i=@chenxiaosong.com header.a=rsa-sha256 header.s=key1 header.b=JlYW10qO;
	arc=none smtp.remote-ip=91.218.175.141
Received: from mta0.migadu.com (out-141.mta0.migadu.com [91.218.175.141])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFBC4606A32F
	for <linux-cifs@vger.kernel.org>; Sat, 19 Dec 2026 17:49:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFBC4606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chenxiaosong.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chenxiaosong.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=chenxiaosong.com header.i=@chenxiaosong.com header.a=rsa-sha256 header.s=key1 header.b=JlYW10qO
X-Envelope-To: linux-cifs@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=J1MSaArcR41/Wi+nBOSjgy9h3Sx/4oQOyUV8gZqp2kg=;
 c=simple/simple; d=chenxiaosong.com;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797702557; v=1; x=1798307357;
 b=JlYW10qOPZt6kcNN3TLAMeP9DzJjtBn1bo3zUwUcxXhjgw2RYiF7ofvttu5ce+FiHOuAxVHj
 Fvgu43uYPvXIv6Ti903u7H8YnVkf4RUu920JsbV+k3tIpvk/WYKmLh/7EFv/RvXoju8gbimwYhu
 lQxTb0YvWn1fLi3bedo8cKCtk3vh+LQLoXjLFdD1hAF/ooLKz4g0JhBvNaE3ESMhJP0JimRvuOp
 RTCSteFQWUiUL1AVGXpTM3SrI9MCfu1q/KndCeTUPamdOy5ZRWPzdeEr8jJ0FgXkFI7bQ/0inlG
 RLrTQEYOxEhU9n9B6bRp1NQvPf+L45eXRNmqshvxGKJjA==
X-Envelope-To: linux-cifs@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 3ee4d023e3879368;
	Sat, 19 Dec 2026 17:49:16 +0000
X-Mizu-Trace-ID: 3ee4d023e3879368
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
Subject: [RFC PATCH] smb/client: resume cached directory scans without serializing readers
Date: Sat, 19 Dec 2026 17:49:03 +0000
Message-ID: <20261219174903.707986-1-chenxiaosong@chenxiaosong.com>
X-Mailer: git-send-email 2.56.1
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
holding de_mutex.

Save the first entry that did not fit so the next call can resume
there. The completed list is read-only, so readers can walk it in
parallel without holding de_mutex.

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
  ls         1        10    41.24             44.48            +7.85%
  ls         4        10    151.30            283.75           +87.54%
  ls -U      1        6     71.66             79.48            +10.90%
  ls -U      4        10    412.84            568.90           +37.80%
  ls -U      8        6     399.71            569.47           +42.47%
  4 KiB      1        6     42.53             817.83           +1822.76%
  4 KiB      4        6     39.96             1379.21          +3351.42%
  32 KiB     1        6     211.92            831.51           +292.37%
  32 KiB     4        6     187.49            2762.18          +1373.22%
  1 MiB      4        6     482.15            3219.82          +567.80%
  mixed      8        6     154.28            1981.71          +1184.47%

Signed-off-by: ChenXiaoSong <chenxiaosong@kylinos.cn>
---
 fs/smb/client/cached_dir.h |  1 +
 fs/smb/client/readdir.c    | 46 ++++++++++++++++++++++++--------------
 2 files changed, 30 insertions(+), 17 deletions(-)

diff --git a/fs/smb/client/cached_dir.h b/fs/smb/client/cached_dir.h
index fc756836da95..5da2f835087b 100644
--- a/fs/smb/client/cached_dir.h
+++ b/fs/smb/client/cached_dir.h
@@ -27,6 +27,7 @@ struct cached_dirents {
 	struct mutex de_mutex;
 	loff_t pos;		 /* Expected ctx->pos */
 	struct list_head entries;
+	struct cached_dirent *resume;	/* First entry left by dir_emit() */
 	/* accounting for cached entries in this directory */
 	unsigned long entries_count;
 	unsigned long bytes_used;
diff --git a/fs/smb/client/readdir.c b/fs/smb/client/readdir.c
index 5d335f12eb24..57fa65dc90cb 100644
--- a/fs/smb/client/readdir.c
+++ b/fs/smb/client/readdir.c
@@ -871,13 +871,25 @@ find_cifs_entry(const unsigned int xid, struct cifs_tcon *tcon, loff_t pos,
 	return rc;
 }
 
-static bool emit_cached_dirents(struct cached_dirents *cde,
+static void emit_cached_dirents(struct cached_dirents *cde,
 				struct dir_context *ctx)
 {
 	struct cached_dirent *dirent;
 	bool rc;
 
-	list_for_each_entry(dirent, &cde->entries, entry) {
+	dirent = list_last_entry_or_null(&cde->entries, struct cached_dirent, entry);
+	if (!dirent || ctx->pos > dirent->pos)
+		return;
+
+	/*
+	 * Readers share the hint.  If a seek or another reader put it
+	 * ahead of the requested position, restart at the head.
+	 */
+	dirent = READ_ONCE(cde->resume);
+	if (!dirent || ctx->pos < dirent->pos)
+		dirent = list_first_entry(&cde->entries, struct cached_dirent, entry);
+
+	list_for_each_entry_from(dirent, &cde->entries, entry) {
 		/*
 		 * Skip all early entries prior to the current lseek()
 		 * position.
@@ -900,11 +912,12 @@ static bool emit_cached_dirents(struct cached_dirents *cde,
 		rc = dir_emit(ctx, dirent->name, dirent->namelen,
 			      dirent->fattr.cf_uniqueid,
 			      dirent->fattr.cf_dtype);
-		if (!rc)
-			return rc;
+		if (!rc) {
+			WRITE_ONCE(cde->resume, dirent);
+			return;
+		}
 		ctx->pos++;
 	}
-	return true;
 }
 
 static void update_cached_dirents_count(struct cached_dirents *cde,
@@ -928,6 +941,8 @@ static void finished_cached_dirents_count(struct cached_dirents *cde,
 	if (ctx->pos != cde->pos)
 		return;
 
+	/* No more entries may be appended once readers see this list. */
+	cde->file = NULL;
 	cde->is_valid = 1;
 }
 
@@ -1133,31 +1148,27 @@ int cifs_readdir(struct file *file, struct dir_context *ctx)
 	}
 
 	rc = open_cached_dir(xid, tcon, full_path, cifs_sb, false, &cfid);
-	cifs_put_tlink(tlink);
 	if (rc)
 		goto cache_not_found;
 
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
@@ -1273,6 +1284,7 @@ int cifs_readdir(struct file *file, struct dir_context *ctx)
 rddir2_exit:
 	if (cfid)
 		close_cached_dir(cfid);
+	cifs_put_tlink(tlink);
 	free_dentry_path(page);
 	free_xid(xid);
 	return rc;
-- 
2.56.1

