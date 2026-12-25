Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798208288;
	b=dsIfgZ1KNSue35U3NykMeqJzTO6ksSuTpCSR6UMuGai9tEqSxlxzD+P84nOOMsc9n2K3
	 DbG1yleWfzW84acKhJL1I/PBxAHcYizO5NakypYQiRaTqrPi8vfZ+aY+I/JK93/i3Wjsp
	 tjNTcuUqHZ2DIavTcuQGVkcz9rc1hYwoIomscG6ttTYUrwW+ghN8MmofS+OCOvNDMRtra
	 IioY2IRwQMmkSNCCSqaMM9KrWrIRIz6eJDIb47xeBHteEoLO7ud4dUuNRmkC1/mISayIb
	 shHjiJnQaPU1y0uUQ29YksXnvvbyuPnqfFCHQ79o3EzREaGCIpNlIZh82L3GLPbOuiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798208288;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=MhWALzjDWsXcpWJlT+pEyOCcLKUaIU5UVLpiMBq/1Ts=;
	b=Fvk1Jhvl14n4AGTrBlqYDI90cFwd40UH3wNF/uB/P/z7bWBuOdRordC+13zef8m94Fwi
	 YO4u8WhaX/lxKklM7tdJVO1EF1uUeOwS3gv4bGg5WTGnU5conjCchDbmlKwiK+0D2veUk
	 KsKR8jwcutxRUze5pLn4EB/XoSKZyQQcG9tFCZIuaNp5HHyDHXnktA9pTJTk8NVGEXthY
	 9FzCYsQbQ850TywO98g7XRRi+ulDD6MCUNPsMn2HnXLgrE1pJHk2IJJsxp4Kgfxw1Njyb
	 lv7lZFZ5/GK2L7AIywPJAeAIIfDCKydpDa6NwL6uMRyAyWYVSpHVbrfhMpbHC09Npvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jg10suYQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88C49606A31A
	for <linux-cifs@vger.kernel.org>; Fri, 25 Dec 2026 14:18:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jg10suYQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A6CBF1F000DA;
	Fri, 25 Dec 2026 14:18:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798208288;
	bh=MhWALzjDWsXcpWJlT+pEyOCcLKUaIU5UVLpiMBq/1Ts=;
	h=From:To:Cc:Subject:Date;
	b=jg10suYQcB+l08sqvncWrmBGoAxTT2cnmKLC+sYwTUAgqifASLtD3htJCf3t0IyQW
	 AiI/89neuRXcMF9JpvVSgS+nT6yRf0CB5pqyHMPL3wUUgSDgQE5zpDm13JFA5Hhvl3
	 lsTIyQ7ctzP7MMkYwWNoNYxGRES9RUxvYY2n+Y+c2m4DKloFz37ON1hd7leHRY9Psq
	 /3Qu+M21dZUZaEbg0qslNyk8eWON2t5rDYYvDp3i8c0DDlJHejAUGPR09XjOdZXA8H
	 nOtmqB30o1zGhQ4/kLSGbOc5JD6CbBpemW8jZ8El32R0wPsV4vkH2pweq8ut5kLfRq
	 nDhTseBH/aCpw==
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
Subject: [PATCH v9 1/3] ksmbd: use file credentials for writes and copy operations
Date: Fri, 25 Dec 2026 23:17:48 +0900
Message-Id: <20261225141750.55994-1-linkinjeon@kernel.org>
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
v9:
- Explain how worker credentials affect setuid clearing, ext4 reserved
  blocks and quota enforcement.
- Return allocation errors from CREATE when the user runs out of
  quota or the filesystem runs out of space.
- Continue short COPYCHUNK writes and report partial progress on
  failure. Use the same copy loop for duplicate extents.
- Limit the duplicate extents fallback to the server copy limit,
  use COPY_FILE_SPLICE and check for cancellation and disconnect
  between 1 MiB copies.

v8:
- Propagate EDQUOT from a failed clone. Resume short copies at the
  first uncopied byte so a later quota error reaches the client.
- Add a Fixes tag for the duplicate extents fallback.

v7:
- No changes since v6.

v6:
- Add both Fixes tags. No code changes.

v5:
- Split the credential changes and EDQUOT handling out of the quota patch.
- Use the open file's credentials for write-through syncs as well as writes.

 fs/smb/server/ksmbd_work.c | 13 +++++++
 fs/smb/server/ksmbd_work.h |  1 +
 fs/smb/server/smb2pdu.c    | 76 +++++++++++++++++++++++++++++---------
 fs/smb/server/smb_common.c |  4 +-
 fs/smb/server/vfs.c        | 71 +++++++++++++++++++++++++----------
 fs/smb/server/vfs.h        |  3 ++
 6 files changed, 129 insertions(+), 39 deletions(-)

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
index da42fab68feb..19f1dfd9b614 100644
--- a/fs/smb/server/smb2pdu.c
+++ b/fs/smb/server/smb2pdu.c
@@ -5680,14 +5680,18 @@ int smb2_open(struct ksmbd_work *work)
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
 
@@ -6077,6 +6081,10 @@ int smb2_open(struct ksmbd_work *work)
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
@@ -9470,7 +9478,7 @@ static int set_end_of_file_info(struct ksmbd_work *work, struct ksmbd_file *fp,
 		rc = ksmbd_vfs_truncate(work, fp, newsize);
 		if (rc) {
 			ksmbd_debug(SMB, "truncate failed!, err %d\n", rc);
-			if (rc != -EAGAIN)
+			if (rc != -EAGAIN && rc != -EDQUOT)
 				rc = -EBADF;
 			return rc;
 		}
@@ -9817,6 +9825,8 @@ int smb2_set_info(struct ksmbd_work *work)
 		rsp->hdr.Status = STATUS_INFO_LENGTH_MISMATCH;
 	else if (rc == -ENOSPC || rc == -EFBIG || rc == -E2BIG)
 		rsp->hdr.Status = STATUS_DISK_FULL;
+	else if (rc == -EDQUOT)
+		rsp->hdr.Status = STATUS_QUOTA_EXCEEDED;
 	else if (rc == -ENOMEM)
 		rsp->hdr.Status = STATUS_INSUFFICIENT_RESOURCES;
 	else if (rc == -ESHARE)
@@ -10956,6 +10966,8 @@ int smb2_write(struct ksmbd_work *work)
 
 	if (err == -EAGAIN && !chseq_err)
 		rsp->hdr.Status = STATUS_FILE_LOCK_CONFLICT;
+	else if (err == -EDQUOT)
+		rsp->hdr.Status = STATUS_QUOTA_EXCEEDED;
 	else if (err == -ENOSPC || err == -EFBIG)
 		rsp->hdr.Status = STATUS_DISK_FULL;
 	else if (err == -ENOENT)
@@ -11732,6 +11744,7 @@ static int fsctl_copychunk(struct ksmbd_work *work,
 			   unsigned long long persistent_id,
 			   struct smb2_ioctl_rsp *rsp)
 {
+	const struct cred *saved_cred;
 	struct copychunk_ioctl_rsp *ci_rsp;
 	struct ksmbd_file *src_fp = NULL, *dst_fp = NULL;
 	struct srv_copychunk *chunks;
@@ -11823,11 +11836,13 @@ static int fsctl_copychunk(struct ksmbd_work *work,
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
@@ -11837,6 +11852,12 @@ static int fsctl_copychunk(struct ksmbd_work *work,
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
@@ -12799,7 +12820,7 @@ int smb2_ioctl(struct ksmbd_work *work)
 	{
 		struct ksmbd_file *fp_in, *fp_out = NULL;
 		struct duplicate_extents_to_file *dup_ext;
-		loff_t src_off, dst_off, length, cloned;
+		loff_t src_off, dst_off, length;
 
 		if (in_buf_len < sizeof(struct duplicate_extents_to_file)) {
 			ret = -EINVAL;
@@ -12867,18 +12888,31 @@ int smb2_ioctl(struct ksmbd_work *work)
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
+			if (done == -EDQUOT) {
+				ret = -EDQUOT;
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
+							   length - done, COPY_FILE_SPLICE,
+							   &copied);
 		}
 
 dup_ext_out:
@@ -12908,6 +12942,12 @@ int smb2_ioctl(struct ksmbd_work *work)
 		rsp->hdr.Status = STATUS_NOT_SUPPORTED;
 	else if (ret == -ENOSPC)
 		rsp->hdr.Status = STATUS_BUFFER_TOO_SMALL;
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
index 47681d3f3be2..237c6ad7cb60 100644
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
 
@@ -2178,6 +2180,33 @@ static bool ksmbd_vfs_copy_range_valid(loff_t offset, size_t len)
 	return offset >= 0 && (loff_t)len <= MAX_LFS_FILESIZE - offset;
 }
 
+int ksmbd_vfs_copy_range(struct ksmbd_work *work, struct file *src, loff_t src_off,
+			 struct file *dst, loff_t dst_off, unsigned int len,
+			 unsigned int flags, unsigned int *written)
+{
+	*written = 0;
+	while (*written < len) {
+		size_t count = min_t(size_t, len - *written, SZ_1M);
+		ssize_t ret;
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
@@ -2347,13 +2376,15 @@ int ksmbd_vfs_copy_file_ranges(struct ksmbd_work *work,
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

