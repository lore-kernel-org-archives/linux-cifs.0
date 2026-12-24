Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798075153;
	b=rhi5U4jCMZD0H/BuRWm7ivbuuiQ03HUrrx83RNQks85zXKU+WumPTYI+mM4Oo7/1lYS1
	 G7U5EKCubE60n5iW67PGVKbQiShdZvR3r2iHfhOObrf85dfyB/+i2t9Ve40bf+Mw3TiQt
	 F9ohKYT11Cuo7R6fevQTngkPdg7iS/gexjO8us+N7HnUYmut9shu89us72xokKPiVpnh7
	 7eY7cBMBEEF3S/8WMyGpLPi+K2y1CS1cGSd0nHL027Xqw2dVaObUKcx5lB8zyxBVgqyc6
	 cYuBjRr+NzyVNLKU499kLuDtIhjTwiSNXvE8pALdufQedOBFccICkOStV6DiTtRw5ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798075153;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=h/7QHXnavdITCLCVKb3hIPLAWKCtjHT5KbH8RGYm9rw=;
	b=3VtoSYlp5ktNEvMZA2GPBg89zqoMoKyj3zXN7RIhu6XXBQgumDuNKkQSVapnjpjkiWPt
	 NYT9hv51ToSdl2onuSl0meSilU3KU17mUPJFatXt99DZYXpegnvXUgoa6IQGNrNMM/2eo
	 jn7VxFFkqpPHRi1/rQXjTfhNH9Qmt0FTSBcuceGUkBWkgMytewMheKrb+XHReU6Ay9xz6
	 Vs5l6UZCbEFPve1kj4HOzX+ioiofHD4I/ABCzQLee8ph2vau0TnpxB17IKKJiZ+kNlsn9
	 BmxSzcecelXFJwEha4I7NEBist7KDU76CEcV7zI/7iEsgTPm3gCuXOxE0yeSEz9i2Gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=78researchlab.com;
	spf=none smtp.mailfrom=78researchlab.com;
	dkim=pass header.d=78researchlab-com.20260707.gappssmtp.com header.i=@78researchlab-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=rzsKIKTU;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7ABEA606A31A
	for <linux-cifs@vger.kernel.org>; Thu, 24 Dec 2026 01:19:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7ABEA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=78researchlab.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=78researchlab.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=78researchlab-com.20260707.gappssmtp.com header.i=@78researchlab-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=rzsKIKTU
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38431138772so2850810eec.1
        for <linux-cifs@vger.kernel.org>; Wed, 23 Dec 2026 17:19:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=78researchlab-com.20260707.gappssmtp.com; s=20260707; t=1798075153; x=1798679953; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=h/7QHXnavdITCLCVKb3hIPLAWKCtjHT5KbH8RGYm9rw=;
        b=rzsKIKTU188Ka/ZWdApPqiw+nEaWds/GN5mumn8VTHVCTZ/AlKKWjhAjxbAZZZMaSy
         kmc5QSEAqAhAvWrYTf4iwV2NDgKFlD0USmCzl+vXW9dfwb9a7HDliFpJvxELLnvWIfb1
         nHV7ct9gXulJ1cmr0CRNwto37AT14MDp2G4iQzIysXrXj1hXE/en7NS+OttDcrv07Ik6
         lokHIf1I3KpCE0Hu4U4Ob4+R5TaoUFdL7Um6ziCWkcskgznVAVlp+P+GXZX3zI01Jk++
         iTwONhuUAswjn6CeJJ1CAp49xv/rq7bN0Np/TIuw/d5GJDei17a79lzJl9DuT/Y3npLX
         PTnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798075153; x=1798679953;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=h/7QHXnavdITCLCVKb3hIPLAWKCtjHT5KbH8RGYm9rw=;
        b=sJlCQoS+heT3ycymzvoIsVggvno6bm4OWcQEQptXl/PrmpWNqzj3oO3dYO+KWQS3Mu
         fKtzEqHvHvNcPVrRvESiVQ4J7PzNZ8hHW2gaotFjllTsf1RFFxrd0E4s1oBy9Vm9PCya
         TX2U6bFqE+AOhJU8RyB9irQ0FgXSBgDPFg41qQIJByJepzSBiNeslDK57TvJTG5Uk9Sq
         ntTK47HBMoWU0nz4a0i/I411aHa0ZRMl/1O4oBQPAKq5b6dMMv2NC4/YdRfkk8nmPVbm
         iQzu/6/xosRQxzZs1sTwtI9ZDUL68rr+S+2mjPCr9bnkiSGFFgwD5nbairyA5COC385A
         nHFA==
X-Forwarded-Encrypted: i=1; AL+hErEGDKT4mwHs+7goOJR0dj2A+uFiyByf4EMG6G0y22aJZLXX/IF6z81XCITnL5st0aLNc2gFPQXcF6W8@vger.kernel.org
X-Gm-Message-State: AB4q+uHLgpDlsD26M11+tM/HWjck6cwEBNxOJY0k7aGDc7Oq3nJ0TO9T
	5ikZWaxDtnb+/vSZiGShtx/tAVLf1/ZLcNbzWEKjqSbT17BN1QdferSg+s7RwZOY1n8=
X-Gm-Gg: AZFdTZcFJ/oEznvEmGnJK74TRGJLdqBsUogDzQ4UlUgNo763wWQmQB/kup8AyVzFoth
	fkGqFfvpKGywjQXA91KLPzsHPhQepI+R8lZgrJKX6K4CKwlZIYMzxWzFNsfjpAhyVqKgjDE+iFc
	IY5QshBxnEJQGxlYdH19pt+qohEVbBOu6kWcJFRphYblrRORnqWXQNT+auKAcRwY2ofcmFT+H7r
	KdWKDaTyh1tj5zQ5Wf62Q1uoTa2ne9g1d/Yve5cyxGw9YVNHocxZLv7hwPRmGnscdkqq7Zers2X
	JlghfdYcDNk3WPn1Neu9nu6p4y4ZLJ/TIFRH5VnDSTCbN+uRXXjJZR4lIy9VLqCFXzBH/kk/5N7
	NHzBYbqSQ2UJ54OGVSpBrfosy+B5X1eFQ+pWvc7nw0p+OpA1f1KQpJd1iU3IKZ1GNebBsn7hejp
	g8PfV9jT5p8wo0ALpNQdDyKFEf3Gs22+KkrIyJKrHQAne/1zevv2hig3jGUp97nDiCBS/ntVydh
	vYADd/NAH3rZhN5tidATvCVcIN6atHiDgL+Toa+CGFQhoxWhgSR0z5cRTS5XsW1VQ3zhn2tlB/T
	Kd6q7rIdWUULXYOjvd3LdTv97Q502FLtcWCqqSXAEZPVe6KReySwIJdV19rbZHEStBkEGbhFWNI
	1RezqPUnLd2UqRrPyM+feEA==
X-Received: by 2002:a05:701a:8157:10b0:1b5:b04:139 with SMTP id a92af1059eb24-1c9ac57aa6dmr6420632c88.0.1798075152444;
        Wed, 23 Dec 2026 17:19:12 -0800 (PST)
Received: from Dellsktop.tail980dc7.ts.net (mail.purplehound.io. [59.15.227.117])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c160189a4csm44232724c88.13.2026.12.23.17.19.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 17:19:12 -0800 (PST)
From: Yonghun Shin <choam2426@78researchlab.com>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>,
	linux-cifs@vger.kernel.org,
	stable@vger.kernel.org,
	Yonghun Shin <choam2426@78researchlab.com>
Subject: [PATCH v2] ksmbd: apply the remaining byte-range lock checks per open
Date: Thu, 24 Dec 2026 10:19:03 +0900
Message-ID: <20261224011903.712-1-choam2426@78researchlab.com>
X-Mailer: git-send-email 2.47.3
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

Commit bfefe7354319 ("ksmbd: apply byte-range lock checks per open")
made SMB2 READ and WRITE check byte-range locks unless the file itself
was opened with an SMB3.1.1 POSIX create context. The other callers of
check_lock_range() were left as they were: truncate (end-of-file and
allocation information), FSCTL_SET_ZERO_DATA, FSCTL_FILE_LEVEL_TRIM and
FSCTL_SRV_COPYCHUNK(_WRITE) still skip the check whenever the tree
connection has POSIX extensions enabled.

The tree flag only says that the client negotiated the POSIX extensions.
On such a tree an ordinary open from one client can still truncate,
zero, trim or copychunk-overwrite a range that another client holds an
exclusive byte-range lock on, and a copychunk can read from a locked
source range. A WRITE of the same range through the same handle is
correctly refused with STATUS_FILE_LOCK_CONFLICT.

Make these checks depend on the open, as READ and WRITE already do:
skip them only when the open itself carries the POSIX create context.
For copychunk, check the source and destination opens separately, and
always validate the chunk ranges before the lock checks. The copy loop
repeated the range check only because the first loop could be skipped;
as that loop now always runs, drop the copy loop's check.

Tested on a KASAN build with a test client that takes an exclusive lock
on one connection and modifies the range from a second connection that
negotiated the POSIX extensions. Before this patch truncate, zero data,
trim, and copychunk with a locked destination or source succeeded in
10/10 runs each. After it they return STATUS_FILE_LOCK_CONFLICT in 10/10
runs each, and the target file (for copychunk, the destination) is
unchanged. Opens with the POSIX create context still skip the lock
checks, and trees without POSIX extensions behave as before.

The problem was found, and this patch written and tested, with the
help of an AI assistant.

Fixes: c36fca8630dd ("cifsd: add the check to work file lock and rename behaviors like Windows unless POSIX extensions are negotiated")
Fixes: 8b57448a147d ("ksmbd: honor byte-range locks for zero data")
Fixes: a72692c5bcab ("ksmbd: support file level trim")
Cc: stable@vger.kernel.org # 6.18.x: bfefe7354319: ksmbd: apply byte-range lock checks per open
Cc: stable@vger.kernel.org # 6.18.x
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Yonghun Shin <choam2426@78researchlab.com>
---
Changes in v2, after Sashiko's review of v1:
https://lore.kernel.org/linux-cifs/sashiko-outbox-285252@kernel.org/

- Drop the range check from the copy loop of
  ksmbd_vfs_copy_file_ranges(). With v1 the first loop validates every
  chunk before anything is copied, and nothing changes the chunks in
  between, so that check could no longer fail.
- Tested on mainline 204d9a62039b instead of db76e4b3b62c.

v1: https://lore.kernel.org/linux-cifs/20261223015903.18353-1-choam2426@78researchlab.com/

This covers the callers that [PATCH 15/22] "ksmbd: apply byte-range
lock checks per open" left on the tree flag:
https://lore.kernel.org/linux-cifs/20261017010344.11478-15-linkinjeon@kernel.org/

Tests in QEMU with KASAN on mainline 204d9a62039b alone, with v1 and
with v2, each case with an ordinary open on a tree with and without the
POSIX extensions, and with a POSIX open:
- The lock cases of the changelog plus WRITE as a control, 10 runs
  each: v1 and v2 gave the results in the changelog.
- A copychunk of three 1 KiB chunks with the first, middle or last one
  out of range, 5 runs each: v1 and v2 returned
  STATUS_INVALID_VIEW_SIZE with nothing copied. Without the patch, on
  the tree with the POSIX extensions, the chunks before the bad one
  were copied first.
- Three valid chunks (all copied), and a middle chunk starting past
  the end of the source (first chunk copied, then
  STATUS_INVALID_VIEW_SIZE), 5 runs each: the same on all three
  kernels.
- A cifs mount with and without the posix option worked on all three.

No KASAN report or warning on any kernel.

The patch is against ksmbd-for-next (14be9d75aaad) and applies to
mainline 204d9a62039b as is. 7.3.y needs bfefe7354319 first; after it
the patch applies to 7.3.10 with offsets (not built or tested there).
6.18.y needs it as well and a manual backport: it has no
ksmbd_vfs_trim_data() and no ksmbd_vfs_copy_range_valid(). 6.12.y has
no is_posix_ctxt.

A reproducer is available on request.

 fs/smb/server/vfs.c | 40 ++++++++++++++++++----------------------
 1 file changed, 18 insertions(+), 22 deletions(-)

diff --git a/fs/smb/server/vfs.c b/fs/smb/server/vfs.c
index 47681d3f3be2..f695420de996 100644
--- a/fs/smb/server/vfs.c
+++ b/fs/smb/server/vfs.c
@@ -889,7 +889,7 @@ int ksmbd_vfs_truncate(struct ksmbd_work *work,
 	/* Do we need to break any of a levelII oplock? */
 	smb_break_all_levII_oplock(work, fp, 1);
 
-	if (!work->tcon->posix_extensions) {
+	if (!fp->is_posix_ctxt) {
 		struct inode *inode = file_inode(filp);
 
 		if (size < inode->i_size) {
@@ -1067,7 +1067,7 @@ int ksmbd_vfs_zero_data(struct ksmbd_work *work, struct ksmbd_file *fp,
 		return -EINVAL;
 
 	smb_break_all_levII_oplock(work, fp, 1);
-	if (!work->tcon->posix_extensions) {
+	if (!fp->is_posix_ctxt) {
 		loff_t size = i_size_read(file_inode(fp->filp));
 
 		if (off < size) {
@@ -1201,7 +1201,7 @@ int ksmbd_vfs_trim_data(struct ksmbd_work *work, struct ksmbd_file *fp,
 	int err;
 
 	smb_break_all_levII_oplock(work, fp, 1);
-	if (!work->tcon->posix_extensions) {
+	if (!fp->is_posix_ctxt) {
 		loff_t size = i_size_read(file_inode(fp->filp));
 
 		if (off < size) {
@@ -2207,23 +2207,23 @@ int ksmbd_vfs_copy_file_ranges(struct ksmbd_work *work,
 
 	smb_break_all_levII_oplock(work, dst_fp, 1);
 
-	if (!work->tcon->posix_extensions) {
-		for (i = 0; i < chunk_count; i++) {
-			src_off = le64_to_cpu(chunks[i].SourceOffset);
-			dst_off = le64_to_cpu(chunks[i].TargetOffset);
-			len = le32_to_cpu(chunks[i].Length);
+	for (i = 0; i < chunk_count; i++) {
+		src_off = le64_to_cpu(chunks[i].SourceOffset);
+		dst_off = le64_to_cpu(chunks[i].TargetOffset);
+		len = le32_to_cpu(chunks[i].Length);
 
-			if (!ksmbd_vfs_copy_range_valid(src_off, len) ||
-			    !ksmbd_vfs_copy_range_valid(dst_off, len))
-				return -E2BIG;
+		if (!ksmbd_vfs_copy_range_valid(src_off, len) ||
+		    !ksmbd_vfs_copy_range_valid(dst_off, len))
+			return -E2BIG;
 
-			if (check_lock_range(src_fp->filp, src_off,
-					     src_off + len - 1, READ))
-				return -EAGAIN;
-			if (check_lock_range(dst_fp->filp, dst_off,
-					     dst_off + len - 1, WRITE))
-				return -EAGAIN;
-		}
+		if (!src_fp->is_posix_ctxt &&
+		    check_lock_range(src_fp->filp, src_off,
+				     src_off + len - 1, READ))
+			return -EAGAIN;
+		if (!dst_fp->is_posix_ctxt &&
+		    check_lock_range(dst_fp->filp, dst_off,
+				     dst_off + len - 1, WRITE))
+			return -EAGAIN;
 	}
 
 	if (ksmbd_stream_fd(src_fp)) {
@@ -2309,10 +2309,6 @@ int ksmbd_vfs_copy_file_ranges(struct ksmbd_work *work,
 		len = le32_to_cpu(chunks[i].Length);
 		copy_len = len;
 
-		if (!ksmbd_vfs_copy_range_valid(src_off, len) ||
-		    !ksmbd_vfs_copy_range_valid(dst_off, len))
-			return -E2BIG;
-
 		if (src_off > src_file_size || len > src_file_size - src_off) {
 			/*
 			 * macOS can reuse the main file's chunk list when copying

base-commit: 14be9d75aaada119c6bf73595816040417a742dc
-- 
2.47.3

