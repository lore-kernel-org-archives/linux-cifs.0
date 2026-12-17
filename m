Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797516147;
	b=u3apP7RYvQMyKRcaVIGtjvDIK5POUWskDrFWekpHdO6OuvUgYfwB/MwppsGUSJ5oAlUo
	 ErcmN0MIkzpl6BtW7DefocksBfM9rlVdYSD7KaKGJlBwQ6PYELFHR+hk6pZPFjz3XeU7z
	 EJhRDtujk76iHnNWlwl3dCRFnQVBTo+E5seaswmPUB1/NA+xkms1bQtieAIjz5sPrtiSu
	 +lQr3ffykWrrumFUZ+sYZPtMDPM2NIJ0X6DXrlwfBNid0rWUziZH7D3AVKGjAgZDcQ3CX
	 BUaLXn6ijJw2KFYb/VJiVakRd8cHeG2psXyFS7x1Aa7vOicvF0YEbs/6AUlDh+IThzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797516147;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Xp4e+/JjB0XSvUyhQQmsIucg5yYEnjFe1MYfp1W0HzA=;
	b=jOBBvv0AjzmvktaaRZy1Uy3wvvP4VfEYZoOS1PAXR3h5Pk15dWoXrIm3xHABsXYi55Tl
	 hNfz1SviN/s1fvgQIpqiTOTri8g00BAqLcRPaqdAnY3APgxGoHqTGkzrG3v2I6PBA8+QU
	 +VyuEUtqmwcFe5Mav/P9lftD8SImFOVeGTqmp86Fv3CYqHZfS19DykMCgB/AxO3Cz9G+Z
	 RtVDmkVGyJSj9ev0WINoMpxmbXbtHuMzBkSyxSPoKyDvcWX0rGY/+Baw7dMSoQ5tbTv0j
	 GTuIAKkfHFHeFTiKBSIVY6dglLHg8xWT8P4QTjAChPZX1VYkFcfXDDN+py/esA+DJWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EGuMYPqy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93A2C606A338
	for <linux-cifs@vger.kernel.org>; Thu, 17 Dec 2026 14:02:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EGuMYPqy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8548B1F00936;
	Thu, 17 Dec 2026 14:02:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797516147;
	bh=Xp4e+/JjB0XSvUyhQQmsIucg5yYEnjFe1MYfp1W0HzA=;
	h=From:To:Cc:Subject:Date;
	b=EGuMYPqyxr1L8br1lsHjB+GPAFuEx79MIkHJjrHKizXslQBoCW0srB+q4mgwQ4wEM
	 19Wh66cEUlkzZ3czhBDp6zg0rb34gwp9MuhsfYZXS89AdS5+PkYSGV78zimSlEw4sh
	 nB61sAEORSCjQy1l0OlLe7bKZPi4Q9K9bewMMP2JydBuneVfVDlAA32GWPUwDEM5fA
	 KLCkarll8isC0Re7rGS1P0VjpgLMnxjFQTRsSG5gqZzj/SWrjqgIX8oF7mxFKJpF7c
	 u62RhaOey5bGmcnQXc8SH/8e07sLuv1fKKtqauzT+tcl8jDIzId7c16i1w1jzWoFxx
	 wOv+y/dlKg1cg==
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
Subject: [PATCH v7 1/3] ksmbd: use file credentials for writes and copy operations
Date: Thu, 17 Dec 2026 23:02:21 +0900
Message-Id: <20261217140223.337686-1-linkinjeon@kernel.org>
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

Propagate EDQUOT from truncation and report STATUS_QUOTA_EXCEEDED
for create, write, set-info and copy operations. These changes also
apply when ksmbd.mountd has no quota support.

Fixes: e2f34481b24d ("cifsd: add server-side procedures for SMB3")
Fixes: f44158485826 ("cifsd: add file operations")
Tested-by: Michail Andreas Michalopoulos <mike.michalo@gmail.com>
Signed-off-by: Namjae Jeon <linkinjeon@kernel.org>
---
v6:
- Add both Fixes tags suggested by Sashiko. No code changes.

v5:
- Split the credential changes and EDQUOT handling out of the quota patch.
- Use the open file's credentials for write-through syncs as well as writes.

 fs/smb/server/smb2pdu.c    | 18 +++++++++++++++++-
 fs/smb/server/smb_common.c |  4 +++-
 fs/smb/server/vfs.c        | 28 +++++++++++++++-------------
 3 files changed, 35 insertions(+), 15 deletions(-)

diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
index da42fab68feb..6fbe3a3301ac 100644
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
@@ -12797,6 +12808,7 @@ int smb2_ioctl(struct ksmbd_work *work)
 	}
 	case FSCTL_DUPLICATE_EXTENTS_TO_FILE:
 	{
+		const struct cred *saved_cred;
 		struct ksmbd_file *fp_in, *fp_out = NULL;
 		struct duplicate_extents_to_file *dup_ext;
 		loff_t src_off, dst_off, length, cloned;
@@ -12867,6 +12879,7 @@ int smb2_ioctl(struct ksmbd_work *work)
 			goto dup_ext_out;
 		}
 
+		saved_cred = override_creds(fp_out->filp->f_cred);
 		cloned = vfs_clone_file_range(fp_in->filp, src_off,
 					      fp_out->filp, dst_off, length, 0);
 		if (cloned != length) {
@@ -12880,6 +12893,7 @@ int smb2_ioctl(struct ksmbd_work *work)
 					ret = -EINVAL;
 			}
 		}
+		revert_creds(saved_cred);
 
 dup_ext_out:
 		ksmbd_fd_put(work, fp_in);
@@ -12908,6 +12922,8 @@ int smb2_ioctl(struct ksmbd_work *work)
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

