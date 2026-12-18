Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797584155;
	b=Rh6gNyEooSy0MqwKaPii5YodiQy4b7a6mhi3IyIo0syoWlL17ZmDaZKtr/sslR0//U9G
	 x8dpswlCVcY6g5Ty2r5z7nhMVDnhytDikMNLT3CUMeVwog6i8iCSw6OdDFfxtonhicn60
	 6U/DPGWHIgkCmtxbyfAiHMHUp3txIP+zkygWrUSLKl4msm6nRiphrnTE8+A4+2UFxGgHk
	 iBIRBLxKedRicw5oh8J7gZrBmS6oglSi47AwHDr3gUtPzMUYOPOsVNg5vLwJjD2lG3xQH
	 4lT23kJpPk5NpxFUY7oKXyWpGRAKniPoxfzzSFoziVk+DBJ5bdx4GY9AZWBp8NqeqYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797584155;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=K4lJS+hGCtaIwdklktaCR0lcywiL6psEhJIzTTEw0Us=;
	b=gpKVAd41vuJL7Yinl2GLL69rjldy5KoT9c6ny4BKxABEU9yslafW5Vlz/FNuHlG981gf
	 SZNnthZL61VVdG3VKcqrp4Y69Id5fVIRjHPSEPOWJmMctBmbIP2JMsrmPX7Map6pgC1wA
	 VKzTC1sIcH5Yz4FCZkT7h/t5gMFoSU0HLHqcebbCwEU4dpo0OPFTKrDhDkY2I8H380tNc
	 63uGCOMfPLJ3jmZnArZSV0BRS+tHADtzf/EhRkVIixjayIyCHBQVMqd5RtqdiOBeTu49d
	 1ObVeetXkXzImCDslOk8imf0R35kAZ7252aZClU5+DI3XHWqLZnyBcgdQwU6BH9KcZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BjtBLXHA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BE8E606A32E
	for <linux-cifs@vger.kernel.org>; Fri, 18 Dec 2026 08:55:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BjtBLXHA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 060AB1F000DA;
	Fri, 18 Dec 2026 08:55:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797584155;
	bh=K4lJS+hGCtaIwdklktaCR0lcywiL6psEhJIzTTEw0Us=;
	h=From:To:Cc:Subject:Date;
	b=BjtBLXHAMQVEKFmJUQ3gVd/Y6OCUtpLipRzcBqnSfhI/Z5SgoHlcvHHTpYq7cMaQY
	 fpTkOftYsPguFJDlFs39VhgPTPw5l+G41xE93F00ckjHvkgYzxH14TSbw8Ac7iMvIO
	 6CmYHabwY9yG80ImY5j1Z/6mTYNSzN3Yp9DjD8DgjJESqer6ciy+QPvQ4AmgthdIjb
	 gtDQlN8Kn2uIJQf666gB80yMuwZSYYeKWis6oiw8dv6Fi4Nc7YCdc2Et+iUZnMdHXF
	 PoBBwom55olzSXn6PdvnWMiMkO1zlcZMlXVYReb7Fj8dgzfKLxTw4cdKKGyNttyQIN
	 iJ0UKXZzQSbCQ==
From: Namjae Jeon <linkinjeon@kernel.org>
To: linux-cifs@vger.kernel.org
Cc: senozhatsky@chromium.org,
	tom@talpey.com,
	atteh.mailbox@gmail.com,
	chenxiaosong@chenxiaosong.com,
	chenxiaosong@kylinos.cn,
	icb@fastmail.org,
	mike.michalo@gmail.com,
	wangzhaolong633@gmail.com,
	Namjae Jeon <linkinjeon@kernel.org>
Subject: [PATCH v8 1/3] ksmbd: use file credentials for writes and copy operations
Date: Fri, 18 Dec 2026 17:55:40 +0900
Message-Id: <20261218085542.105328-1-linkinjeon@kernel.org>
X-Mailer: git-send-email 2.25.1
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

ksmbd workers can retain CAP_SYS_RESOURCE while allocating blocks for
a non-root user. The quota code checks this capability when deciding
whether to allow an allocation over the user's limit.

Drop CAP_SYS_RESOURCE for non-root filesystem credentials. Use the
open file's credentials for writes and write-through syncs, and the
destination file's credentials for COPYCHUNK and duplicate extents,
including the copy fallback.

A clone can fail with EDQUOT before the duplicate extents fallback
starts copying data. Return the quota error immediately. If a copy
makes partial progress, continue from the first uncopied byte so a
subsequent EDQUOT reaches the client.

Propagate EDQUOT from truncation and report STATUS_QUOTA_EXCEEDED
for create, write, set-info and copy operations. These changes also
apply when ksmbd.mountd has no quota support.

Fixes: e2f34481b24d ("cifsd: add server-side procedures for SMB3")
Fixes: f44158485826 ("cifsd: add file operations")
Fixes: 96db370817d5 ("ksmbd: fall back to copy for duplicate extents")
Tested-by: Michail Andreas Michalopoulos <mike.michalo@gmail.com>
Signed-off-by: Namjae Jeon <linkinjeon@kernel.org>
---
v8:
- Propagate EDQUOT from a failed clone. Resume short copies at the
  first uncopied byte so a later quota error reaches the client.
- Add a Fixes tag for the duplicate extents fallback.

v7:
- No changes since v6.

v6:
- Add both Fixes tags suggested by Sashiko. No code changes.

v5:
- Split the credential changes and EDQUOT handling out of the quota patch.
- Use the open file's credentials for write-through syncs as well as writes.

 fs/smb/server/smb2pdu.c    | 53 ++++++++++++++++++++++++++++----------
 fs/smb/server/smb_common.c |  4 ++-
 fs/smb/server/vfs.c        | 28 ++++++++++----------
 3 files changed, 58 insertions(+), 27 deletions(-)

diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
index da42fab68feb..724a09bbeda9 100644
--- a/fs/smb/server/smb2pdu.c
+++ b/fs/smb/server/smb2pdu.c
@@ -6077,6 +6077,8 @@ int smb2_open(struct ksmbd_work *work)
 			rsp->hdr.Status = STATUS_OBJECT_NAME_COLLISION;
 		else if (rc == -EMFILE)
 			rsp->hdr.Status = STATUS_INSUFFICIENT_RESOURCES;
+		else if (rc == -EDQUOT)
+			rsp->hdr.Status = STATUS_QUOTA_EXCEEDED;
 		else if (rc == -EINPROGRESS)
 			rsp->hdr.Status = STATUS_FILE_NOT_AVAILABLE;
 		else if (rc == -EAGAIN)
@@ -9470,7 +9472,7 @@ static int set_end_of_file_info(struct ksmbd_work *work, struct ksmbd_file *fp,
 		rc = ksmbd_vfs_truncate(work, fp, newsize);
 		if (rc) {
 			ksmbd_debug(SMB, "truncate failed!, err %d\n", rc);
-			if (rc != -EAGAIN)
+			if (rc != -EAGAIN && rc != -EDQUOT)
 				rc = -EBADF;
 			return rc;
 		}
@@ -9817,6 +9819,8 @@ int smb2_set_info(struct ksmbd_work *work)
 		rsp->hdr.Status = STATUS_INFO_LENGTH_MISMATCH;
 	else if (rc == -ENOSPC || rc == -EFBIG || rc == -E2BIG)
 		rsp->hdr.Status = STATUS_DISK_FULL;
+	else if (rc == -EDQUOT)
+		rsp->hdr.Status = STATUS_QUOTA_EXCEEDED;
 	else if (rc == -ENOMEM)
 		rsp->hdr.Status = STATUS_INSUFFICIENT_RESOURCES;
 	else if (rc == -ESHARE)
@@ -10956,6 +10960,8 @@ int smb2_write(struct ksmbd_work *work)
 
 	if (err == -EAGAIN && !chseq_err)
 		rsp->hdr.Status = STATUS_FILE_LOCK_CONFLICT;
+	else if (err == -EDQUOT)
+		rsp->hdr.Status = STATUS_QUOTA_EXCEEDED;
 	else if (err == -ENOSPC || err == -EFBIG)
 		rsp->hdr.Status = STATUS_DISK_FULL;
 	else if (err == -ENOENT)
@@ -11732,6 +11738,7 @@ static int fsctl_copychunk(struct ksmbd_work *work,
 			   unsigned long long persistent_id,
 			   struct smb2_ioctl_rsp *rsp)
 {
+	const struct cred *saved_cred;
 	struct copychunk_ioctl_rsp *ci_rsp;
 	struct ksmbd_file *src_fp = NULL, *dst_fp = NULL;
 	struct srv_copychunk *chunks;
@@ -11823,11 +11830,13 @@ static int fsctl_copychunk(struct ksmbd_work *work,
 		goto out;
 	}
 
+	saved_cred = override_creds(dst_fp->filp->f_cred);
 	ret = ksmbd_vfs_copy_file_ranges(work, src_fp, dst_fp,
 					 chunks, chunk_count,
 					 &chunk_count_written,
 					 &chunk_size_written,
 					 &total_size_written);
+	revert_creds(saved_cred);
 	if (ret < 0) {
 		if (ret == -EACCES)
 			rsp->hdr.Status = STATUS_ACCESS_DENIED;
@@ -11837,6 +11846,8 @@ static int fsctl_copychunk(struct ksmbd_work *work,
 			rsp->hdr.Status = STATUS_INVALID_HANDLE;
 		else if (ret == -EFBIG || ret == -ENOSPC)
 			rsp->hdr.Status = STATUS_DISK_FULL;
+		else if (ret == -EDQUOT)
+			rsp->hdr.Status = STATUS_QUOTA_EXCEEDED;
 		else if (ret == -EINVAL)
 			rsp->hdr.Status = STATUS_INVALID_PARAMETER;
 		else if (ret == -EISDIR)
@@ -12799,7 +12810,7 @@ int smb2_ioctl(struct ksmbd_work *work)
 	{
 		struct ksmbd_file *fp_in, *fp_out = NULL;
 		struct duplicate_extents_to_file *dup_ext;
-		loff_t src_off, dst_off, length, cloned;
+		loff_t src_off, dst_off, length;
 
 		if (in_buf_len < sizeof(struct duplicate_extents_to_file)) {
 			ret = -EINVAL;
@@ -12867,17 +12878,31 @@ int smb2_ioctl(struct ksmbd_work *work)
 			goto dup_ext_out;
 		}
 
-		cloned = vfs_clone_file_range(fp_in->filp, src_off,
-					      fp_out->filp, dst_off, length, 0);
-		if (cloned != length) {
-			cloned = vfs_copy_file_range(fp_in->filp, src_off,
-						     fp_out->filp, dst_off,
-						     length, 0);
-			if (cloned != length) {
-				if (cloned < 0)
-					ret = cloned;
-				else
-					ret = -EINVAL;
+		scoped_with_creds(fp_out->filp->f_cred) {
+			loff_t done;
+
+			done = vfs_clone_file_range(fp_in->filp, src_off,
+						    fp_out->filp, dst_off, length, 0);
+			if (done == -EDQUOT) {
+				ret = -EDQUOT;
+				goto dup_ext_out;
+			}
+			if (done < 0)
+				done = 0;
+
+			/* A short copy can hide a quota error after partial progress. */
+			while (done < length) {
+				size_t len = min_t(loff_t, length - done, MAX_RW_COUNT);
+				ssize_t copied;
+
+				copied = vfs_copy_file_range(fp_in->filp, src_off + done,
+							     fp_out->filp, dst_off + done,
+							     len, 0);
+				if (copied <= 0) {
+					ret = copied ?: -EINVAL;
+					break;
+				}
+				done += copied;
 			}
 		}
 
@@ -12908,6 +12933,8 @@ int smb2_ioctl(struct ksmbd_work *work)
 		rsp->hdr.Status = STATUS_NOT_SUPPORTED;
 	else if (ret == -ENOSPC)
 		rsp->hdr.Status = STATUS_BUFFER_TOO_SMALL;
+	else if (ret == -EDQUOT)
+		rsp->hdr.Status = STATUS_QUOTA_EXCEEDED;
 	else if (!chseq_err && (ret < 0 || rsp->hdr.Status == 0))
 		rsp->hdr.Status = STATUS_INVALID_PARAMETER;
 
diff --git a/fs/smb/server/smb_common.c b/fs/smb/server/smb_common.c
index 6595d40b06bc..59a8102e9113 100644
--- a/fs/smb/server/smb_common.c
+++ b/fs/smb/server/smb_common.c
@@ -862,8 +862,10 @@ int __ksmbd_override_fsids(struct ksmbd_work *work,
 	set_groups(cred, gi);
 	put_group_info(gi);
 
-	if (!uid_eq(cred->fsuid, GLOBAL_ROOT_UID))
+	if (!uid_eq(cred->fsuid, GLOBAL_ROOT_UID)) {
 		cred->cap_effective = cap_drop_fs_set(cred->cap_effective);
+		cap_lower(cred->cap_effective, CAP_SYS_RESOURCE);
+	}
 
 	WARN_ON(work->saved_cred);
 	work->saved_cred = override_creds(cred);
diff --git a/fs/smb/server/vfs.c b/fs/smb/server/vfs.c
index 47681d3f3be2..2b7536f77686 100644
--- a/fs/smb/server/vfs.c
+++ b/fs/smb/server/vfs.c
@@ -586,20 +586,22 @@ int ksmbd_vfs_write(struct ksmbd_work *work, struct ksmbd_file *fp,
 	/* Do we need to break any of a levelII oplock? */
 	smb_break_all_levII_oplock(work, fp, 1);
 
-	err = kernel_write(filp, buf, count, pos);
-	if (err < 0) {
-		ksmbd_debug(VFS, "smb write failed, err = %d\n", err);
-		goto out;
-	}
+	scoped_with_creds(filp->f_cred) {
+		err = kernel_write(filp, buf, count, pos);
+		if (err < 0) {
+			ksmbd_debug(VFS, "smb write failed, err = %d\n", err);
+			goto out;
+		}
 
-	filp->f_pos = *pos;
-	*written = err;
-	err = 0;
-	if (sync) {
-		err = vfs_fsync_range(filp, *pos - *written, *pos, 0);
-		if (err < 0)
-			pr_err("fsync failed for filename = %pD, err = %d\n",
-			       fp->filp, err);
+		filp->f_pos = *pos;
+		*written = err;
+		err = 0;
+		if (sync) {
+			err = vfs_fsync_range(filp, *pos - *written, *pos, 0);
+			if (err < 0)
+				pr_err("fsync failed for filename = %pD, err = %d\n",
+				       fp->filp, err);
+		}
 	}
 	ksmbd_counter_add(KSMBD_COUNTER_WRITE_BYTES, (s64)*written);
 
-- 
2.25.1

