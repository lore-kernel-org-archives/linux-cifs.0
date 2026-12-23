Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797991157;
	b=idyIoBxmPMNRYyCQCcrRveXn4A1wg2/wqnDfW6dxkPm4bMCKUeVHHc03GQYHamnNtvsA
	 Cg0oGWrDqpSmPNt5K26wiRNy6QfKNe3u4pLpgDzRZX18wU05kF6ojttjnd5EfDAIWaIAr
	 nCyU0V+wjzj58TiCBnjJ7OEuTdYjXp2rcuLOsKYjluMZndwjZuO857RzqiuZs3cKcq+D6
	 iHTg79MVxxijw/T3lwHGHwFm++Eo/ftJ4yQrMQhPeH7d1m2TF6W3yY1IJmzPh59B7rMYU
	 V7qi9cBCMpnwWtXi3FvX7j2iZrLOOJ+q/ttpT4AHkUJ10hiuc2+EjqZVr+ZopwXEaQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797991157;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=D4QA2GWmbgFH4xE0jk8JBdWcxmDRWL6bzWAaW7xnGZI=;
	b=hTqrnawi32l52nz1Fuo1DrpjNDHe8qP+GpR9GJ/u2KQU2yX3uwaJe9LzCgPxecP39uwi
	 h6HImhntA0R848HtZN2XOzVGb9YwD6k1yuImXlcK8PWPv0Va1sWe0Bs0aWsl29hxvLYOQ
	 7rR+G9hb3n9PCfxyDc7xavPIrnBjc3+GgJSuD5LD1PccJbyBrDye9dy4N7FBMbJWsDbId
	 rXXINdjQhoKOLQgXJUPG05CorSbuoY43xShYfiovWBHNddrbpeGlY7q7/s7uJl0LbFCaM
	 12SXvZgoxWni7PDqZz5yuB5oKwd+c3rdJ1Uz+d6bVa7zeIInf1sgtg34JNWfTGxxtwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=78researchlab.com;
	spf=none smtp.mailfrom=78researchlab.com;
	dkim=pass header.d=78researchlab-com.20260707.gappssmtp.com header.i=@78researchlab-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=X0JlOYW3;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BF3B606A31A
	for <linux-cifs@vger.kernel.org>; Wed, 23 Dec 2026 01:59:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5BF3B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=78researchlab.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=78researchlab.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=78researchlab-com.20260707.gappssmtp.com header.i=@78researchlab-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=X0JlOYW3
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38a456f1491so815050eec.1
        for <linux-cifs@vger.kernel.org>; Tue, 22 Dec 2026 17:59:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=78researchlab-com.20260707.gappssmtp.com; s=20260707; t=1797991156; x=1798595956; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=D4QA2GWmbgFH4xE0jk8JBdWcxmDRWL6bzWAaW7xnGZI=;
        b=X0JlOYW3EJdq6INBUGvK69rLPHWhRRodfnoaIyt8A4bdRqCdYrBsJCeIumYjQuwJ57
         hS4hA1CEt40Q+6hR3XwtfnxMmdIbDnkNSkeDgTuS6gvYqcswtGvx2KwL+xBlVmVpabwR
         rVseQW8qDoiUAfqQey71A5YNonv+1itHvYS0guDH9MKd3SwB4COXuoROSjGQdw1MPIY7
         ua4GnVFz71NYXZAqrgug/DbLDIdQg3s1ojfnq2CwthshjZOVXEy9Djdt9b2Q3Tk/pRQc
         NaGj18u07/yJE0238rB7TvSTLr9IrFXUIzig97ITYL6T+3UjTU0pGtJRh6NalYjA0tsw
         Xckg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797991156; x=1798595956;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=D4QA2GWmbgFH4xE0jk8JBdWcxmDRWL6bzWAaW7xnGZI=;
        b=nwEH+H372+RBF/OQScAYS4SAY7UWKEn84dnYEUBuVrxxbvczXtQTxh8yahfvUNCNZY
         39U5vN3WaAFbSYbx1gtQ24EEy10VCWGz7SUl8mdRbkUdQ6ourDPH3bf1OhJvzRXbdj+S
         H8ZAeclXRrc5iiGpYqPWYTM7Qiu5CJnMB9fSnAQNsMcHWwDj7t1FmXgstYBKOzu3T54a
         1kjjm11/CFrsdTjQ48rvOVsKYFOFPSHgnQPvWePzJ9JpAqS6E1Hi5W/gG20GV4vsUb/+
         bHTN7SljY861nMYpfO1gqvcjMq/zR8XbB4soQsz9KdvE2Qg7JMwFa555EuaEydyUsUfa
         oAxg==
X-Forwarded-Encrypted: i=1; AL+hErF/DpIR46awmiFOq+QWTOm+7srwgbqW2DQrDoyM79WMdVDayOCRt47Z5ILHO0nrQk4v/O/RwX6FZozB@vger.kernel.org
X-Gm-Message-State: AB4q+uHC8FkVWGwmV+AVPyZMGo2pUMxpHDRN0r2YrRfRbwPr3nMRtr8i
	+2K9OQ9GmyqAwUCCT6LLcCcj0GDDeE8dhc+mhv6LKNNs+UvesOVfbOHG0LA26NTICeI=
X-Gm-Gg: AZFdTZc+4pwwMh6CMa6pE/x48S6BijnKCFrKgygtrPQ9Xw3ZCBZ9/S3sL2i5ybamPkA
	4o4iXaLHIQCmmtPW6HSW9p75VI25IpNAxR/5IulthioTwntkoDBZpWBK5wsQq7ds/tssqQ+hOh8
	hOcdQWk+hW7PbNCviBpzE5bmvJLq/ZTy/GLdmiJwl51IIpP/PbBu+9g3Pc4q2CtzBNbIvmpRCS2
	4Usy4CHppzkjdv3BtMZ3eBMnIHGKN5w/AB+B4i0R6tQF2oLh9MLac+nxNQeX1y5c942enw87vem
	DFr7kDUUoh1lU4XcExUxh2I/akbkL6hEn3rH5FdYWArS+huP+6IqX4E9LoDIDiZTkl4hKpiYeqr
	Af6Vebq7JXUTYch82rYp72wR3FUjuRFx+qiixnB82nHjT2vdM4j2GiHypjvAsyzEPwuvHY1Xxf6
	+iVBImdLI3sXqPigXwrVKpkgaVyMkn+CHqyMm7G/yq4AX5xUz0JzlZN2qecvzQg5w65AJmYxDUS
	FnTmkv8Alq7C36N9/C9DZP+V41xfo5fl0HhdoMJx5NAp8b1Dz1NfzNhzUa2X/QnMqFb9qYvAivD
	cvf7vMkk5LCqjD9QK+4KGbpHzvIKBY9QU+AXy3+22iOmRS6PMA4lUXrcX7UwjaigtmWKr+vpRSR
	4Cyie5/XrJIN9hrTIBuXdXw==
X-Received: by 2002:a05:7300:d0c:b0:38a:59bd:592d with SMTP id 5a478bee46e88-38b1429a18emr5789585eec.0.1797991156349;
        Tue, 22 Dec 2026 17:59:16 -0800 (PST)
Received: from Dellsktop.tail980dc7.ts.net (mail.purplehound.io. [59.15.227.117])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38bfd67a38asm10615288eec.3.2026.12.22.17.59.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 17:59:16 -0800 (PST)
From: Yonghun Shin <choam2426@78researchlab.com>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>,
	linux-cifs@vger.kernel.org,
	stable@vger.kernel.org,
	Yonghun Shin <choam2426@78researchlab.com>
Subject: [PATCH] ksmbd: apply the remaining byte-range lock checks per open
Date: Wed, 23 Dec 2026 10:59:03 +0900
Message-ID: <20261223015903.18353-1-choam2426@78researchlab.com>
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
always validate the chunk ranges before the lock checks.

Tested on a KASAN build with a test client that takes an exclusive lock
on one connection and modifies the range from a second connection that
negotiated the POSIX extensions. Before this patch truncate, zero data,
trim, and copychunk with a locked destination or source succeeded in
10/10 runs each. After it they return STATUS_FILE_LOCK_CONFLICT in 10/10
runs each and the file is unchanged. Opens with the POSIX create context
still skip the lock checks, and trees without POSIX extensions behave
as before.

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
This covers the callers that [PATCH 15/22] "ksmbd: apply byte-range
lock checks per open" left on the tree flag:
https://lore.kernel.org/linux-cifs/20261017010344.11478-15-linkinjeon@kernel.org/

The patch is against ksmbd-for-next (14be9d75aaad). It was tested on
mainline (db76e4b3b62c), where it applies with offsets only. 7.3.y
needs bfefe7354319 first. 6.18.y needs it as well and a manual
backport: it has no ksmbd_vfs_trim_data() and no
ksmbd_vfs_copy_range_valid(). 6.12.y has no is_posix_ctxt.

A reproducer is available on request.

 fs/smb/server/vfs.c | 36 ++++++++++++++++++------------------
 1 file changed, 18 insertions(+), 18 deletions(-)

diff --git a/fs/smb/server/vfs.c b/fs/smb/server/vfs.c
index 47681d3f3..6926c284f 100644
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

base-commit: 14be9d75aaada119c6bf73595816040417a742dc
-- 
2.47.3

