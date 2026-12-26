Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798245439;
	b=oLgsIhr9oPvlndJH9/CPwRQhYmod9PL4JpLqN+uSKixUcBq5ioDz3e6IOGfZQ2LwmCoF
	 xmHZuT/l8siUH6wE5Xt9u+8ydGMFdw4YuNf77U4KjDOi10YZcPORLnzBt/f+HVhsZQHnC
	 kxt9MyUctblWSZp7w1AOK1juTcZVGv5vIRuZKlYrRf3hZDF7H8S6tztU+X8+LDYCoWA1s
	 o7XimxRzDhIBZqqLiTkQfX7u0K7PLnw95851lOTq6szwxu08dPUCiGBPIhUfh0ELGWVai
	 c9afL16yss2AWMtcmo1nLrLIh0WkaInJKBoRmvxu3X2dXcR32+gIHVatTvbCBPTfvbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798245439;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=uXxPFVSDEhSrJ5HD6DrQ/I13AE2sfTgj7MTQZU+dqKE=;
	b=XCRqyvZFmYdPlwifTiV21JMHokwpb4mKW3bUii3YzRT0vigRMwhYHNaAKDF2WqzunKSg
	 YfFbIlsTtr1QGzyEr3oFeooR8dRrMHp/y33IwK1tQDDoJ/sUQ39lgbyc5+QI/3FaUVy59
	 5R2/ATDOOrRVD6ljmhSkmxzIh1/ByamewEeu1FP6fSLJ2FvP6F5nKP/2E2QMwQZfZSNbf
	 IBAC6/0uK8CEDfmH7isGTePr7iSTCpG79dO7//xd7P0aa8yKs0RwXeui2NitmJXA5OJT4
	 6C95qishsIIe7akBNd26QTHYQtEZDEvejE4DBdVvmp0/hMSDIVmoO8KU9O8wrNgOFzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nnros7Ek;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01B8F606A31A
	for <linux-cifs@vger.kernel.org>; Sat, 26 Dec 2026 00:37:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nnros7Ek
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 237631F000D9;
	Sat, 26 Dec 2026 00:37:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798245438;
	bh=uXxPFVSDEhSrJ5HD6DrQ/I13AE2sfTgj7MTQZU+dqKE=;
	h=From:To:Cc:Subject:Date;
	b=nnros7Ekd3YjWAoXFkfLrXld3iaHjC+EjicNRJrTW6TIr8ZVcG5fSTjWu2zmhGMy2
	 LfmQSCnmdWz/vR9uAPo2nA0zDUh9ld2hR5dZJVt9OP7I7n32/fj+NddsagIzcXoVXy
	 ODPXgFQUn7bLdbUezCTDN9ATwl9WuBljOhm06SUx8vuI9MauM7883+OPb7HJnhtO/6
	 6bhGm2VbMt5cJ4QsGCKLTZVRtHjp2zuMhbXCV/5rVLUZv7qfTUu6nolpKZNLH0QFsX
	 R5fY4umK8Bj6QwEtlwJdHSaDT3cWLdfzR/2rfE1pClQPZl7JHPd2277osjXlIGc4Cx
	 pE7rKvyGjdhKA==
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
Subject: [PATCH v10 1/3] ksmbd: use file credentials for writes and copy operations
Date: Sat, 26 Dec 2026 09:36:59 +0900
Message-Id: <20261226003701.96383-1-linkinjeon@kernel.org>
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

ksmbd writes with the worker's credentials. Even without quotas,
this can let non-root users modify files without clearing the setuid
bit or consume blocks reserved for root on ext4. CAP_SYS_RESOURCE
can also let them exceed quota limits.

Drop CAP_SYS_RESOURCE where ksmbd already drops CAP_FSETID for
non-root fsuids. Use the open file's credentials for writes and
write-through syncs and the destination file's credentials for
server-side copies.

Propagate allocation errors from CREATE, report partial copy
progress and map EDQUOT to STATUS_QUOTA_EXCEEDED.

Fixes: e2f34481b24d ("cifsd: add server-side procedures for SMB3")
Fixes: f44158485826 ("cifsd: add file operations")
Fixes: 96db370817d5 ("ksmbd: fall back to copy for duplicate extents")
Tested-by: Michail Andreas Michalopoulos <mike.michalo@gmail.com>
Signed-off-by: Namjae Jeon <linkinjeon@kernel.org>
---
v10:
- Set delete-on-close after CREATE succeeds and remove newly created
  files on failure after the file is opened.
- Return hard clone errors. Use filesystem copy offload when available
  and bound the splice fallback to 1 MiB per call.

v9:
- Explain how worker credentials affect setuid clearing, ext4 reserved
 fs/smb/server/ksmbd_work.c | 13 ++++++
 fs/smb/server/ksmbd_work.h |  1 +
 fs/smb/server/smb2pdu.c    | 95 ++++++++++++++++++++++++++++----------
 fs/smb/server/smb_common.c |  4 +-
 fs/smb/server/vfs.c        | 74 +++++++++++++++++++++--------
 fs/smb/server/vfs.h        |  3 ++
 6 files changed, 145 insertions(+), 45 deletions(-)

diff --git a/fs/smb/server/ksmbd_work.c b/fs/smb/server/ksmbd_work.c
index 33e930a62b56..a305ed5190bb 100644
--- a/fs/smb/server/ksmbd_work.c
+++ b/fs/smb/server/ksmbd_work.c
@@ -21,6 +21,19 @@ static struct workqueue_struct *ksmbd_break_wq;
 static struct workqueue_struct *ksmbd_unbound_wq;
 static struct workqueue_struct *ksmbd_req_wq;
 
+int ksmbd_work_status(const struct ksmbd_work *work)
+{
+	if (!work)
+		return 0;
+	if (READ_ONCE(work->state) != KSMBD_WORK_ACTIVE)
+		return -ECANCELED;
+	if (!ksmbd_server_running() || ksmbd_conn_exiting(work->conn) ||
+	    ksmbd_conn_releasing(work->conn) ||
+	    ksmbd_conn_need_reconnect(work->conn))
+		return -ESHUTDOWN;
+	return 0;
+}
+
 static int ksmbd_reserve_iov(struct ksmbd_work *work, int need_iov_cnt)
 {
 	struct kvec *new;
diff --git a/fs/smb/server/ksmbd_work.h b/fs/smb/server/ksmbd_work.h
index ef9fd66f3f7f..4e12ac4e171f 100644
--- a/fs/smb/server/ksmbd_work.h
+++ b/fs/smb/server/ksmbd_work.h
@@ -158,6 +158,7 @@ static inline void *ksmbd_req_buf_next(struct ksmbd_work *work)
 	return work->request_buf + work->next_smb2_rcv_hdr_off + 4;
 }
 
+int ksmbd_work_status(const struct ksmbd_work *work);
 struct ksmbd_work *ksmbd_alloc_work_struct(void);
 void ksmbd_free_work_struct(struct ksmbd_work *work);
 
diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
index da42fab68feb..c5fb6632bb15 100644
--- a/fs/smb/server/smb2pdu.c
+++ b/fs/smb/server/smb2pdu.c
@@ -5641,11 +5641,6 @@ int smb2_open(struct ksmbd_work *work)
 			goto err_out1;
 	}
 
-	if (req->CreateOptions & FILE_DELETE_ON_CLOSE_LE) {
-		smb_break_all_levII_oplock_for_delete(work, fp);
-		ksmbd_fd_set_delete_on_close(fp, file_info);
-	}
-
 	if (need_truncate) {
 		rc = smb2_create_truncate(&fp->filp->f_path);
 		if (rc)
@@ -5680,14 +5675,18 @@ int smb2_open(struct ksmbd_work *work)
 			 * stream and would otherwise pre-allocate storage on
 			 * the base file's data instead.
 			 */
-			if (!ksmbd_stream_fd(fp)) {
+			if (alloc_size && !ksmbd_stream_fd(fp)) {
 				smb_break_all_levII_oplock(work, fp, 1);
 				err = vfs_fallocate(fp->filp, FALLOC_FL_KEEP_SIZE, 0,
 						    alloc_size);
-				if (err < 0)
-					ksmbd_debug(SMB,
-						    "vfs_fallocate is failed : %d\n",
-						    err);
+				if (err == -EDQUOT || err == -ENOSPC) {
+					rc = err;
+					goto err_out1;
+				}
+				if (err) {
+					alloc_size = 0;
+					fp->allocation_size_set = false;
+				}
 			}
 		}
 
@@ -6048,6 +6047,10 @@ int smb2_open(struct ksmbd_work *work)
 		if (!rc)
 			rc = ksmbd_iov_pin_rsp(work, (void *)rsp, iov_len);
 	}
+	if (!rc && req->CreateOptions & FILE_DELETE_ON_CLOSE_LE) {
+		smb_break_all_levII_oplock_for_delete(work, fp);
+		ksmbd_fd_set_delete_on_close(fp, file_info);
+	}
 	if (rc) {
 		if (rc == -EINVAL)
 			rsp->hdr.Status = STATUS_INVALID_PARAMETER;
@@ -6077,6 +6080,10 @@ int smb2_open(struct ksmbd_work *work)
 			rsp->hdr.Status = STATUS_OBJECT_NAME_COLLISION;
 		else if (rc == -EMFILE)
 			rsp->hdr.Status = STATUS_INSUFFICIENT_RESOURCES;
+		else if (rc == -ENOSPC)
+			rsp->hdr.Status = STATUS_DISK_FULL;
+		else if (rc == -EDQUOT)
+			rsp->hdr.Status = STATUS_QUOTA_EXCEEDED;
 		else if (rc == -EINPROGRESS)
 			rsp->hdr.Status = STATUS_FILE_NOT_AVAILABLE;
 		else if (rc == -EAGAIN)
@@ -6085,6 +6092,8 @@ int smb2_open(struct ksmbd_work *work)
 			rsp->hdr.Status = STATUS_UNEXPECTED_IO_ERROR;
 
 		if (fp && !dh_info.replay) {
+			if (created)
+				ksmbd_vfs_unlink(fp->filp);
 			if (work->request_open == fp) {
 				ksmbd_close_fd(work, fp->volatile_id);
 				smb2_complete_request_open(work);
@@ -9470,7 +9479,7 @@ static int set_end_of_file_info(struct ksmbd_work *work, struct ksmbd_file *fp,
 		rc = ksmbd_vfs_truncate(work, fp, newsize);
 		if (rc) {
 			ksmbd_debug(SMB, "truncate failed!, err %d\n", rc);
-			if (rc != -EAGAIN)
+			if (rc != -EAGAIN && rc != -EDQUOT)
 				rc = -EBADF;
 			return rc;
 		}
@@ -9817,6 +9826,8 @@ int smb2_set_info(struct ksmbd_work *work)
 		rsp->hdr.Status = STATUS_INFO_LENGTH_MISMATCH;
 	else if (rc == -ENOSPC || rc == -EFBIG || rc == -E2BIG)
 		rsp->hdr.Status = STATUS_DISK_FULL;
+	else if (rc == -EDQUOT)
+		rsp->hdr.Status = STATUS_QUOTA_EXCEEDED;
 	else if (rc == -ENOMEM)
 		rsp->hdr.Status = STATUS_INSUFFICIENT_RESOURCES;
 	else if (rc == -ESHARE)
@@ -10956,6 +10967,8 @@ int smb2_write(struct ksmbd_work *work)
 
 	if (err == -EAGAIN && !chseq_err)
 		rsp->hdr.Status = STATUS_FILE_LOCK_CONFLICT;
+	else if (err == -EDQUOT)
+		rsp->hdr.Status = STATUS_QUOTA_EXCEEDED;
 	else if (err == -ENOSPC || err == -EFBIG)
 		rsp->hdr.Status = STATUS_DISK_FULL;
 	else if (err == -ENOENT)
@@ -11732,6 +11745,7 @@ static int fsctl_copychunk(struct ksmbd_work *work,
 			   unsigned long long persistent_id,
 			   struct smb2_ioctl_rsp *rsp)
 {
+	const struct cred *saved_cred;
 	struct copychunk_ioctl_rsp *ci_rsp;
 	struct ksmbd_file *src_fp = NULL, *dst_fp = NULL;
 	struct srv_copychunk *chunks;
@@ -11823,11 +11837,13 @@ static int fsctl_copychunk(struct ksmbd_work *work,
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
@@ -11837,6 +11853,12 @@ static int fsctl_copychunk(struct ksmbd_work *work,
 			rsp->hdr.Status = STATUS_INVALID_HANDLE;
 		else if (ret == -EFBIG || ret == -ENOSPC)
 			rsp->hdr.Status = STATUS_DISK_FULL;
+		else if (ret == -ECANCELED)
+			rsp->hdr.Status = STATUS_CANCELLED;
+		else if (ret == -ESHUTDOWN)
+			rsp->hdr.Status = STATUS_CONNECTION_DISCONNECTED;
+		else if (ret == -EDQUOT)
+			rsp->hdr.Status = STATUS_QUOTA_EXCEEDED;
 		else if (ret == -EINVAL)
 			rsp->hdr.Status = STATUS_INVALID_PARAMETER;
 		else if (ret == -EISDIR)
@@ -12799,7 +12821,7 @@ int smb2_ioctl(struct ksmbd_work *work)
 	{
 		struct ksmbd_file *fp_in, *fp_out = NULL;
 		struct duplicate_extents_to_file *dup_ext;
-		loff_t src_off, dst_off, length, cloned;
+		loff_t src_off, dst_off, length;
 
 		if (in_buf_len < sizeof(struct duplicate_extents_to_file)) {
 			ret = -EINVAL;
@@ -12867,18 +12889,32 @@ int smb2_ioctl(struct ksmbd_work *work)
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
+		if (!length)
+			goto dup_ext_out;
+		scoped_with_creds(fp_out->filp->f_cred) {
+			unsigned int copied;
+			loff_t done;
+
+			done = vfs_clone_file_range(fp_in->filp, src_off,
+						    fp_out->filp, dst_off, length, 0);
+			if (done < 0 && done != -EOPNOTSUPP &&
+			    done != -EXDEV && done != -EINVAL) {
+				ret = done;
+				goto dup_ext_out;
+			}
+			if (done < 0)
+				done = 0;
+
+			/* Bound the physical copy, not the filesystem clone. */
+			if (length - done > ksmbd_server_side_copy_max_total_size()) {
+				ret = -EOPNOTSUPP;
+				goto dup_ext_out;
 			}
+			if (done < length)
+				ret = ksmbd_vfs_copy_range(work, fp_in->filp, src_off + done,
+							   fp_out->filp, dst_off + done,
+							   length - done, 0,
+							   &copied);
 		}
 
 dup_ext_out:
@@ -12907,7 +12943,18 @@ int smb2_ioctl(struct ksmbd_work *work)
 	else if (ret == -EOPNOTSUPP)
 		rsp->hdr.Status = STATUS_NOT_SUPPORTED;
 	else if (ret == -ENOSPC)
-		rsp->hdr.Status = STATUS_BUFFER_TOO_SMALL;
+		rsp->hdr.Status = cnt_code == FSCTL_DUPLICATE_EXTENTS_TO_FILE ?
+			STATUS_DISK_FULL : STATUS_BUFFER_TOO_SMALL;
+	else if (ret == -EROFS && cnt_code == FSCTL_DUPLICATE_EXTENTS_TO_FILE)
+		rsp->hdr.Status = STATUS_MEDIA_WRITE_PROTECTED;
+	else if (ret == -EIO && cnt_code == FSCTL_DUPLICATE_EXTENTS_TO_FILE)
+		rsp->hdr.Status = STATUS_IO_DEVICE_ERROR;
+	else if (ret == -ECANCELED)
+		rsp->hdr.Status = STATUS_CANCELLED;
+	else if (ret == -ESHUTDOWN)
+		rsp->hdr.Status = STATUS_CONNECTION_DISCONNECTED;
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
index 47681d3f3be2..8566f598c7f7 100644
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
 
@@ -2178,6 +2180,36 @@ static bool ksmbd_vfs_copy_range_valid(loff_t offset, size_t len)
 	return offset >= 0 && (loff_t)len <= MAX_LFS_FILESIZE - offset;
 }
 
+int ksmbd_vfs_copy_range(struct ksmbd_work *work, struct file *src, loff_t src_off,
+			 struct file *dst, loff_t dst_off, unsigned int len,
+			 unsigned int flags, unsigned int *written)
+{
+	*written = 0;
+	while (*written < len) {
+		size_t count = len - *written;
+		ssize_t ret;
+
+		if (flags & COPY_FILE_SPLICE)
+			count = min_t(size_t, count, SZ_1M);
+
+		ret = ksmbd_work_status(work);
+		if (ret)
+			return ret;
+		ret = vfs_copy_file_range(src, src_off + *written, dst, dst_off + *written,
+					  count, flags);
+		if (!flags && (ret == -EOPNOTSUPP || ret == -EXDEV)) {
+			flags = COPY_FILE_SPLICE;
+			continue;
+		}
+		if (ret <= 0)
+			return ret ?: -EIO;
+
+		/* Retry a short copy to surface errors such as EDQUOT. */
+		*written += ret;
+	}
+	return 0;
+}
+
 int ksmbd_vfs_copy_file_ranges(struct ksmbd_work *work,
 			       struct ksmbd_file *src_fp,
 			       struct ksmbd_file *dst_fp,
@@ -2347,13 +2379,15 @@ int ksmbd_vfs_copy_file_ranges(struct ksmbd_work *work,
 							  dst_fp, src_off,
 							  dst_off, copy_len);
 		} else {
-			ret = vfs_copy_file_range(src_fp->filp, src_off,
-					dst_fp->filp, dst_off, copy_len, 0);
-			if (ret == -EOPNOTSUPP || ret == -EXDEV)
-				ret = vfs_copy_file_range(src_fp->filp, src_off,
-							  dst_fp->filp, dst_off,
-							  copy_len,
-							  COPY_FILE_SPLICE);
+			ret = ksmbd_vfs_copy_range(work, src_fp->filp, src_off,
+						   dst_fp->filp, dst_off, copy_len,
+						   0, chunk_size_written);
+			if (ret) {
+				*total_size_written += *chunk_size_written;
+				return ret;
+			}
+			ret = *chunk_size_written;
+			*chunk_size_written = 0;
 		}
 		if (ret < 0)
 			return ret;
diff --git a/fs/smb/server/vfs.h b/fs/smb/server/vfs.h
index 7d522aa65786..b7b083a6cdcc 100644
--- a/fs/smb/server/vfs.h
+++ b/fs/smb/server/vfs.h
@@ -94,6 +94,9 @@ int ksmbd_vfs_rename(struct ksmbd_work *work, struct ksmbd_file *old_fp,
 int ksmbd_vfs_check_rename_share(const struct path *old_path);
 int ksmbd_vfs_truncate(struct ksmbd_work *work,
 		       struct ksmbd_file *fp, loff_t size);
+int ksmbd_vfs_copy_range(struct ksmbd_work *work, struct file *src, loff_t src_off,
+			 struct file *dst, loff_t dst_off, unsigned int len,
+			 unsigned int flags, unsigned int *written);
 struct srv_copychunk;
 int ksmbd_vfs_copy_file_ranges(struct ksmbd_work *work,
 			       struct ksmbd_file *src_fp,
-- 
2.25.1

