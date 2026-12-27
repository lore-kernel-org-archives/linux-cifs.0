Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798414531;
	b=fNxBQDUESAF53iRf9+qV4ivxHoUj3cBD7K7qNrbo0eoSbgUx9Qs3s4eV+siAj3mNCzPX
	 Tnhr4+wdvm/kreugf9yQqPtbmlhi/JHbvQ3lUKSa0WG2muoNSlp96is07L9mWrCpZcwCY
	 Dn/JN1JNAjvROiw0Ox1Ipzwsmdw+liIp7gp4ojSMqHkfvgfl45oEH/7hLKlqXwauDN2zR
	 OxQfC427U5D4crmQjZWfW+I11Aff8UDJXxE4Vz1ttYMTuY4A6UMHju8lskzlCMLPEED5s
	 qUAq8x47Uhia2VQGL9nqmvZObf9qGV/4iXAT4M5P1H5lPorzmrtzuBoDZ/bfTfzRC4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798414531;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=a92tfIU6/i1PTWa99eHiGbZ/utkl4biv0aRVOq8uyHA=;
	b=th6VLGbO96DQoHK+ZiyOylTUSLPQrJOxsQglDz9Ffw+1n45/jy23lrHRrG3TDWmcpMwa
	 zcQpWUd8BWl8zLLJ0S/BhmdV86RqZD8a87VEnygufaSDfu5J8TQt2jnl4v/pAblq4ool5
	 7+XP7GxUCsBDFpl+AO1NGRFVMY9ChZiDwyeaoMyrmX1wth28cqa3ShMN6XnmwG0HAzdwv
	 uC9sNVUZPHNdGDTD33C64GwvqylOTpPtmNnTRgiM9UMMKz7DSt3/2QydUYyC2IslUODlV
	 du6LdOn/PrH2dgJbVyHgpWDcHCnFFFwgxmnI2nnF9Rr7YXF8mVUMkziDqjysEKXOzLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="iRe6qGz/";
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CA63606A32A
	for <linux-cifs@vger.kernel.org>; Sun, 27 Dec 2026 23:35:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0CA63606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iRe6qGz/
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bc37c1b6deso43333455e9.3
        for <linux-cifs@vger.kernel.org>; Sun, 27 Dec 2026 15:35:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798414529; x=1799019329; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=a92tfIU6/i1PTWa99eHiGbZ/utkl4biv0aRVOq8uyHA=;
        b=iRe6qGz/xXWXs2piXLU4pPybYN54LmUW9t5sqUNgls7lLDGVH01/PBYiWXPMUX5eWX
         6+S4FUbXsbaSEMOTl/4g94gsm1KK30XrRy6meJ4FU1xqgwca+EcJi3JHpn/rGIh64cFg
         c3AInKDxv+0s3X9PpLjoMhu1YMhYqgY+Nt+5gnUj+sI0iJDNEh0V4Tmx/QvOcx/aK+Wz
         ClAogQSs4r3G7jXvYq1EVy/7pAy6Akcg4n1mdVqgGUF7fvp7jfDGQ8Tdrhm0D9vAJJhO
         DQERYXyUbPTsR4To8/8jtlthsTaNE5DMbi5ruL6JDHyzxE3VYBhsGVdhbSCisAMwjgo7
         YvyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798414529; x=1799019329;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=a92tfIU6/i1PTWa99eHiGbZ/utkl4biv0aRVOq8uyHA=;
        b=zeg3mE5eC+R6P4lnxcEst2zu0nvIdE8mBWREfEAbNBt+v21K1pRTxGe+/TTFF2HKwH
         7n7+Ghzgv6m7WHVnkm0BE+pNQ9mJcvSSkdJGxcR4E7qPV9NF+rH6JNCPn+poZzO3kUjQ
         hpYeiF+ZhFTsHNAay3MHYHhdmrwQ1GMOMmt/oDs/xioZikHTYj2SDqFzqi7dnvxI6c6w
         whWwlSfhfZ2qjyMjgC7OTQi5DbQnD/Q/qekS/zuCjV767/hZdQB8tCT6j1HZmerd/+1B
         eQfrL1oSr+6ZBZd5IzLnlN53DWQU0VA7yOUO9Aq2nhAGhoevZNhs8rPkylqrHP9glYWW
         jCRw==
X-Forwarded-Encrypted: i=1; AL+hErGmrErmjnFwJsLBcvn/tmeMnuY8SF0EJSpUK9P948noPh0x2xdahXeUWdfyqDqSLxEMtwJz8jovCQ1L@vger.kernel.org
X-Gm-Message-State: AB4q+uFut6xA/ftz17f0t2Yn/kAGhzEH47d7uttGS6/BuoEIRmsPngkj
	1AxIR3oScHFpjJpS4Fy3vHYztvaBkLKnGB28ZfdOvcr9WiXVUckKthVX
X-Gm-Gg: AZFdTZc+PlxlTP5zkxwmKGhrt+ene/OeJxxd+mU1Z0cQ3Tm1XG9GYKAorQPcLx9ztcM
	QzJbx3hpMU9jWzJIPyWPX8CdLncS+ogW5W5QMgb6TmA8jd+r+rEqFvK/XpxdUgv7qzq4AJtRoiq
	NRtFWuFBeCeycGrZsdv4HrNbzeKgRictvkRonkH8oiwEosqm2jBQwnBeqwmk5N9PxInyQ/Sbp2s
	wu9ZoT4ddnWgltShfgfuG6aAx8fENaZk+vwNQLb3IVu2ael3DN/eiye/NhcgraModatYR5NybMa
	RBkDFSPx0lUqSD/r6y7i134pWktqguhKwz+ughTDiFYtd5X+JUiwZXA5ObjFrNZJtwzdZWlg0U5
	+HGDEmVrfqCZ3GfstrZiV0sq9KuQX/1hDWQbxDVJC6/txkZpAoq5ByY6OO08KdOEhrnFvr1pCk2
	x+8fAedpca9m2MT5QhfbvxEnqc5g/jtdp1iCJc4sTMzISu1+/1Nl/VB6BDkSDrUhDu5LiL7XUny
	N1RE/yL8auqkF5lPv5pmx7flN+/WFrPtWgUq81glHgRHhPy2xqhI6sH/MBymg+18rAV0g9CtHvL
	RMUrbkUqwx+nqt7RKFEHqrkOApdvNJNTaCuQ6sjUqw9fx30+Kf1aqgPklJDvR5iP8hpEKutvXVN
	vUo95x0l1PRV3oqkjVA/7qdrYmyuucRfZJz4cuWiVsbSJcw==
X-Received: by 2002:a05:600c:4e91:b0:4bd:b6b5:6a33 with SMTP id 5b1f17b1804b1-4bdcf8bd5f0mr299466055e9.7.1798414529321;
        Sun, 27 Dec 2026 15:35:29 -0800 (PST)
Received: from localhost.localdomain ([2a02:587:9815:7f00:c1c3:8b4a:a4dd:8fd])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdadf61d5esm687077955e9.0.2026.12.27.15.35.26
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 27 Dec 2026 15:35:29 -0800 (PST)
From: Michail Andreas Michalopoulos <mike.michalo@gmail.com>
To: linkinjeon@kernel.org
Cc: senozhatsky@chromium.org,
	tom@talpey.com,
	chenxiaosong@chenxiaosong.com,
	icb@fastmail.org,
	linux-cifs@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] ksmbd: do not copy a stream or overwrite another one on rename
Date: Mon, 28 Dec 2026 01:35:16 +0200
Message-ID: <20261227233516.85846-1-mike.michalo@gmail.com>
X-Mailer: git-send-email 2.56.0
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

A rename of a named stream writes its data to the xattr of the new name
and leaves it at that. The old stream stays, so the rename is a copy. The
xattr is written with flags 0, so an existing stream of that name is lost,
even if the client did not set ReplaceIfExists, if the stream has data, or
if another client has it open. The handle also keeps the old name, so
later writes and a delete on close go to the old stream.

Follow the stream rename algorithm in MS-FSA 2.1.5.15.12.1. Fail with
STATUS_OBJECT_NAME_COLLISION if the target exists and ReplaceIfExists is
not set, and with STATUS_INVALID_PARAMETER if the target is open or not
empty. Otherwise write the target, remove the source, and give all handles
of the source the new name. If the source cannot be removed, undo the
change of the target.

Requests use the stream name of a handle without a lock, and a write to a
stream reads and rewrites the whole xattr. Add m_stream_lock, which the
rename holds for write, and m_stream_list with the open stream handles. An
open holds the lock for read until its handle is in the list. A handle
that is closed leaves m_fp_list early, but stays in this list until its
delete on close is done. Otherwise, a rename to that name could lose the
data.

Fixes: e2f34481b24d ("cifsd: add server-side procedures for SMB3")
Cc: stable@vger.kernel.org
Signed-off-by: Michail Andreas Michalopoulos <mike.michalo@gmail.com>
---
This is the separate patch Namjae asked for in the thread of Ian's
"ksmbd: delete only the stream whose handle has delete-on-close".

It is based on ksmbd-for-next (77633aa6d1c) and does not need Ian's patch,
which is not applied there. Both add a lock for streams to ksmbd_inode, so
whichever lands second needs a rebase. I can do that.

A stream is still copied before the old one is removed, so that a failure
cannot lose it. On ext4 the rename of a large stream can therefore still
fail with STATUS_DISK_FULL. The stream is unchanged then.

Tested on ext4 in a VM with KASAN and lockdep, with and without the patch:
a rename to a new name, to an existing empty, non-empty or open stream with
and without ReplaceIfExists, a second handle of the source, delete on close
after a rename, and renames in parallel with reads, writes and opens. Also
renames while another handle of the source or target is in a delete on
close, with a delay added there, and name queries during renames. The
smb2.streams and smb2.delete-on-close-perms tests of smbtorture give the
same results as before. Not tested with a Windows client.

 fs/smb/server/smb2pdu.c   |  57 +++++++----------
 fs/smb/server/vfs.c       | 128 ++++++++++++++++++++++++++++++++++++++
 fs/smb/server/vfs.h       |   2 +
 fs/smb/server/vfs_cache.c |  15 ++++-
 fs/smb/server/vfs_cache.h |   9 +++
 5 files changed, 176 insertions(+), 35 deletions(-)

diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
index 3d4045176db..eff599f00a6 100644
--- a/fs/smb/server/smb2pdu.c
+++ b/fs/smb/server/smb2pdu.c
@@ -3928,10 +3928,14 @@ static noinline int smb2_set_stream_name_xattr(const struct path *path,
  */
 static loff_t ksmbd_stream_eof(struct ksmbd_file *fp)
 {
-	ssize_t slen = ksmbd_vfs_casexattr_len(file_mnt_idmap(fp->filp),
-					       fp->filp->f_path.dentry,
-					       fp->stream.name,
-					       fp->stream.size, NULL);
+	ssize_t slen;
+
+	down_read(&fp->f_ci->m_stream_lock);
+	slen = ksmbd_vfs_casexattr_len(file_mnt_idmap(fp->filp),
+				       fp->filp->f_path.dentry,
+				       fp->stream.name,
+				       fp->stream.size, NULL);
+	up_read(&fp->f_ci->m_stream_lock);
 	return slen < 0 ? 0 : (loff_t)slen;
 }
 
@@ -4591,10 +4595,12 @@ static int smb2_app_instance_stream_matches(struct ksmbd_file *fp,
 	if (rc)
 		return rc;
 
+	down_read(&fp->f_ci->m_stream_lock);
 	*matches = fp->stream.name && fp->stream.size >= 0 &&
 		   (size_t)fp->stream.size == xattr_stream_size &&
 		   !strncasecmp(fp->stream.name, xattr_stream_name,
 				xattr_stream_size);
+	up_read(&fp->f_ci->m_stream_lock);
 	kfree(xattr_stream_name);
 	return 0;
 }
@@ -5538,6 +5544,8 @@ int smb2_open(struct ksmbd_work *work)
 	if (stream_name) {
 		struct stream stream = {};
 
+		/* A rename changes stream.name only of handles in m_stream_list */
+		down_read(&fp->f_ci->m_stream_lock);
 		rc = smb2_set_stream_name_xattr(&path,
 						fp,
 						stream_name,
@@ -5545,6 +5553,7 @@ int smb2_open(struct ksmbd_work *work)
 						&stream,
 						&stream_created);
 		if (rc) {
+			up_read(&fp->f_ci->m_stream_lock);
 			kfree(stream.name);
 			goto err_out;
 		}
@@ -5580,7 +5589,11 @@ int smb2_open(struct ksmbd_work *work)
 	 */
 	down_write(&fp->f_ci->m_lock);
 	list_add(&fp->node, &fp->f_ci->m_fp_list);
+	if (stream_name)
+		list_add(&fp->stream_node, &fp->f_ci->m_stream_list);
 	up_write(&fp->f_ci->m_lock);
+	if (stream_name)
+		up_read(&fp->f_ci->m_stream_lock);
 
 	/* Check delete pending among previous fp before oplock break */
 	if (ksmbd_inode_pending_delete(fp)) {
@@ -7769,6 +7782,8 @@ static char *smb2_get_normalized_stream_name(struct ksmbd_file *fp)
 	if (!ksmbd_stream_fd(fp))
 		return NULL;
 
+	/* A rename must not come between the list and the name of fp */
+	down_read(&fp->f_ci->m_stream_lock);
 	xattr_list_len = ksmbd_vfs_listxattr(fp->filp->f_path.dentry,
 					     &xattr_list);
 	if (xattr_list_len <= 0)
@@ -7790,6 +7805,7 @@ static char *smb2_get_normalized_stream_name(struct ksmbd_file *fp)
 		break;
 	}
 out:
+	up_read(&fp->f_ci->m_stream_lock);
 	kvfree(xattr_list);
 	return stream_name;
 }
@@ -9125,9 +9141,7 @@ static int smb2_rename(struct ksmbd_work *work,
 	if (fp->is_posix_ctxt == false && strchr(new_name, ':')) {
 		int s_type = 0;
 		char *xattr_stream_name, *stream_name = NULL;
-		char *stream_buf = NULL;
 		size_t xattr_stream_size;
-		ssize_t stream_buf_len = 0;
 		int len;
 
 		rc = parse_stream_name(new_name, &stream_name, &s_type);
@@ -9152,34 +9166,9 @@ static int smb2_rename(struct ksmbd_work *work,
 		if (rc)
 			goto out;
 
-		/* A handle opened without a stream has no source to copy. */
-		if (ksmbd_stream_fd(fp)) {
-			if (!strcasecmp(xattr_stream_name, fp->stream.name)) {
-				kfree(xattr_stream_name);
-				goto out;
-			}
-
-			stream_buf_len = ksmbd_vfs_getcasexattr(file_mnt_idmap(fp->filp),
-								fp->filp->f_path.dentry,
-								fp->stream.name,
-								fp->stream.size,
-								&stream_buf);
-			if (stream_buf_len < 0) {
-				rc = stream_buf_len;
-				kfree(xattr_stream_name);
-				goto out;
-			}
-		}
-
-		rc = ksmbd_vfs_setxattr(file_mnt_idmap(fp->filp),
-					&fp->filp->f_path,
-					xattr_stream_name,
-					stream_buf, stream_buf_len, 0, true);
-		kfree(stream_buf);
-		if (rc < 0)
-			pr_err("failed to store stream name in xattr: %d\n",
-			       rc);
-
+		rc = ksmbd_vfs_stream_rename(fp, xattr_stream_name,
+					     xattr_stream_size,
+					     file_info->ReplaceIfExists);
 		kfree(xattr_stream_name);
 		goto out;
 	}
diff --git a/fs/smb/server/vfs.c b/fs/smb/server/vfs.c
index f630c459a1d..06334996a7a 100644
--- a/fs/smb/server/vfs.c
+++ b/fs/smb/server/vfs.c
@@ -274,11 +274,13 @@ static int ksmbd_vfs_stream_read(struct ksmbd_file *fp, char *buf, loff_t *pos,
 		    *pos, count);
 
 	saved_cred = override_creds(fp->filp->f_cred);
+	down_read(&fp->f_ci->m_stream_lock);
 	v_len = ksmbd_vfs_getcasexattr(file_mnt_idmap(fp->filp),
 				       fp->filp->f_path.dentry,
 				       fp->stream.name,
 				       fp->stream.size,
 				       &stream_buf);
+	up_read(&fp->f_ci->m_stream_lock);
 	revert_creds(saved_cred);
 	if ((int)v_len <= 0)
 		return (int)v_len;
@@ -424,6 +426,7 @@ static int ksmbd_vfs_stream_write(struct ksmbd_file *fp, char *buf, loff_t *pos,
 	write_end = *pos + count;
 
 	saved_cred = override_creds(fp->filp->f_cred);
+	down_read(&fp->f_ci->m_stream_lock);
 	v_len = ksmbd_vfs_getcasexattr(idmap,
 				       fp->filp->f_path.dentry,
 				       fp->stream.name,
@@ -460,6 +463,7 @@ static int ksmbd_vfs_stream_write(struct ksmbd_file *fp, char *buf, loff_t *pos,
 				 0,
 				 true);
 out_revert:
+	up_read(&fp->f_ci->m_stream_lock);
 	revert_creds(saved_cred);
 	if (err < 0)
 		goto out;
@@ -494,6 +498,7 @@ int ksmbd_vfs_stream_truncate(struct ksmbd_file *fp, loff_t newsize)
 		return -EFBIG;
 
 	saved_cred = override_creds(fp->filp->f_cred);
+	down_read(&fp->f_ci->m_stream_lock);
 	v_len = ksmbd_vfs_getcasexattr(idmap, fp->filp->f_path.dentry,
 				       fp->stream.name, fp->stream.size,
 				       &stream_buf);
@@ -522,11 +527,132 @@ int ksmbd_vfs_stream_truncate(struct ksmbd_file *fp, loff_t newsize)
 	if (new_buf != stream_buf)
 		kvfree(new_buf);
 out:
+	up_read(&fp->f_ci->m_stream_lock);
 	kvfree(stream_buf);
 	revert_creds(saved_cred);
 	return err;
 }
 
+/**
+ * ksmbd_vfs_stream_rename() - rename a named stream of a file
+ * @fp:		handle of the stream, or of the file itself
+ * @name:	xattr name of the new stream
+ * @size:	size of @name, including the terminating NUL
+ * @replace:	whether an existing empty stream may be replaced
+ *
+ * See MS-FSA 2.1.5.15.12.1. For a handle of the file itself, this only
+ * creates an empty stream, as ksmbd has always done. The caller has overridden
+ * the credentials.
+ *
+ * Return:	0 on success, otherwise error
+ */
+int ksmbd_vfs_stream_rename(struct ksmbd_file *fp, char *name, size_t size,
+			    bool replace)
+{
+	const struct mnt_idmap *idmap = file_mnt_idmap(fp->filp);
+	const struct path *path = &fp->filp->f_path;
+	struct ksmbd_inode *ci = fp->f_ci;
+	char **names = NULL, *buf = NULL;
+	ssize_t target_len, len = 0;
+	unsigned int i, nr = 1;
+	struct ksmbd_file *lfp;
+	int err = 0;
+
+	down_write(&ci->m_stream_lock);
+	if (ksmbd_stream_fd(fp) && !strcasecmp(name, fp->stream.name))
+		goto out;
+
+	/* An existing stream keeps the case of its name */
+	target_len = ksmbd_vfs_casexattr_len(idmap, path->dentry, name, size,
+					     name);
+	if (target_len >= 0 && !replace)
+		err = -EEXIST;
+	else if (target_len > 0)
+		err = -EINVAL;
+	else if (target_len < 0 && target_len != -ENOENT &&
+		 target_len != -ENODATA)
+		err = target_len;
+	if (err)
+		goto out;
+
+	/* The target must not be open. Count fp and other source handles. */
+	down_read(&ci->m_lock);
+	list_for_each_entry(lfp, &ci->m_stream_list, stream_node) {
+		if (!strcasecmp(lfp->stream.name, name))
+			err = -EINVAL;
+		else if (lfp != fp && ksmbd_stream_fd(fp) &&
+			 !strcasecmp(lfp->stream.name, fp->stream.name))
+			nr++;
+	}
+	up_read(&ci->m_lock);
+	if (err)
+		goto out;
+
+	if (!ksmbd_stream_fd(fp)) {
+		err = ksmbd_vfs_setxattr(idmap, path, name, NULL, 0, 0, true);
+		goto out;
+	}
+
+	/* m_stream_lock keeps out new handles, so nr names are enough */
+	names = kcalloc(nr, sizeof(*names), KSMBD_DEFAULT_GFP);
+	if (!names) {
+		err = -ENOMEM;
+		goto out;
+	}
+	for (i = 0; i < nr; i++) {
+		names[i] = kmemdup(name, size, KSMBD_DEFAULT_GFP);
+		if (!names[i]) {
+			err = -ENOMEM;
+			goto out;
+		}
+	}
+
+	len = ksmbd_vfs_getcasexattr(idmap, path->dentry, fp->stream.name,
+				     fp->stream.size, &buf);
+	if (len < 0) {
+		err = len;
+		goto out;
+	}
+
+	err = ksmbd_vfs_setxattr(idmap, path, name, buf, len,
+				 target_len < 0 ? XATTR_CREATE : 0, true);
+	if (err)
+		goto out;
+
+	err = ksmbd_vfs_remove_xattr(idmap, path, fp->stream.name, true);
+	if (err) {
+		/* The source is still there, undo the change of the target */
+		if (target_len < 0)
+			ksmbd_vfs_remove_xattr(idmap, path, name, true);
+		else
+			ksmbd_vfs_setxattr(idmap, path, name, NULL, 0, 0, true);
+		goto out;
+	}
+
+	down_write(&ci->m_lock);
+	i = 0;
+	list_for_each_entry(lfp, &ci->m_stream_list, stream_node) {
+		if (lfp == fp ||
+		    strcasecmp(lfp->stream.name, fp->stream.name))
+			continue;
+		swap(lfp->stream.name, names[i]);
+		lfp->stream.size = size;
+		i++;
+	}
+	/* The others were compared with the name of fp, so fp comes last */
+	swap(fp->stream.name, names[i]);
+	fp->stream.size = size;
+	up_write(&ci->m_lock);
+out:
+	up_write(&ci->m_stream_lock);
+	/* Names that were not used, or that have been replaced */
+	for (i = 0; names && i < nr; i++)
+		kfree(names[i]);
+	kfree(names);
+	kfree(buf);
+	return err;
+}
+
 /**
  * ksmbd_vfs_write() - vfs helper for smb file write
  * @work:	work
@@ -2244,10 +2370,12 @@ int ksmbd_vfs_copy_file_ranges(struct ksmbd_work *work,
 		const struct cred *saved_cred;
 
 		saved_cred = override_creds(src_fp->filp->f_cred);
+		down_read(&src_fp->f_ci->m_stream_lock);
 		src_file_size = ksmbd_vfs_casexattr_len(
 				file_mnt_idmap(src_fp->filp),
 				src_fp->filp->f_path.dentry,
 				src_fp->stream.name, src_fp->stream.size, NULL);
+		up_read(&src_fp->f_ci->m_stream_lock);
 		revert_creds(saved_cred);
 		if (src_file_size < 0)
 			return src_file_size;
diff --git a/fs/smb/server/vfs.h b/fs/smb/server/vfs.h
index 7d522aa6578..e88042a995f 100644
--- a/fs/smb/server/vfs.h
+++ b/fs/smb/server/vfs.h
@@ -84,6 +84,8 @@ int ksmbd_vfs_write(struct ksmbd_work *work, struct ksmbd_file *fp,
 		    char *buf, size_t count, loff_t *pos, bool sync,
 		    ssize_t *written);
 int ksmbd_vfs_stream_truncate(struct ksmbd_file *fp, loff_t newsize);
+int ksmbd_vfs_stream_rename(struct ksmbd_file *fp, char *name, size_t size,
+			    bool replace);
 int ksmbd_vfs_fsync(struct ksmbd_work *work, u64 fid, u64 p_id);
 int ksmbd_vfs_remove_file(struct ksmbd_work *work, const struct path *path);
 int ksmbd_vfs_link(struct ksmbd_work *work,
diff --git a/fs/smb/server/vfs_cache.c b/fs/smb/server/vfs_cache.c
index 72ef420de8e..271f383d8a1 100644
--- a/fs/smb/server/vfs_cache.c
+++ b/fs/smb/server/vfs_cache.c
@@ -550,7 +550,9 @@ static int ksmbd_inode_init(struct ksmbd_inode *ci, struct ksmbd_file *fp)
 	ci->m_fattr = 0;
 	INIT_LIST_HEAD(&ci->m_fp_list);
 	INIT_LIST_HEAD(&ci->m_op_list);
+	INIT_LIST_HEAD(&ci->m_stream_list);
 	init_rwsem(&ci->m_lock);
+	init_rwsem(&ci->m_stream_lock);
 	ci->m_de = fp->filp->f_path.dentry;
 	return 0;
 }
@@ -659,6 +661,12 @@ static void __ksmbd_inode_close(struct ksmbd_file *fp)
 		}
 		spin_unlock(&fp->f_lock);
 
+		/*
+		 * fp has left m_fp_list already. Keep it in m_stream_list until
+		 * the stream is removed, so that a rename cannot move another
+		 * stream to its name in between.
+		 */
+		down_read(&ci->m_stream_lock);
 		if (remove_stream_xattr) {
 			const struct cred *saved_cred;
 
@@ -667,11 +675,15 @@ static void __ksmbd_inode_close(struct ksmbd_file *fp)
 						     &filp->f_path,
 						     fp->stream.name,
 						     true);
-			revert_creds(saved_cred);
 			if (err)
 				pr_err("remove xattr failed : %s\n",
 				       fp->stream.name);
+			revert_creds(saved_cred);
 		}
+		down_write(&ci->m_lock);
+		list_del_init(&fp->stream_node);
+		up_write(&ci->m_lock);
+		up_read(&ci->m_stream_lock);
 	}
 
 	down_write(&ci->m_lock);
@@ -1625,6 +1637,7 @@ struct ksmbd_file *ksmbd_open_fd(struct ksmbd_work *work, struct file *filp)
 
 	INIT_LIST_HEAD(&fp->blocked_works);
 	INIT_LIST_HEAD(&fp->node);
+	INIT_LIST_HEAD(&fp->stream_node);
 	INIT_LIST_HEAD(&fp->lock_list);
 	spin_lock_init(&fp->f_lock);
 	mutex_init(&fp->readdir_lock);
diff --git a/fs/smb/server/vfs_cache.h b/fs/smb/server/vfs_cache.h
index 8566fadad01..4c76b9cecfa 100644
--- a/fs/smb/server/vfs_cache.h
+++ b/fs/smb/server/vfs_cache.h
@@ -68,6 +68,11 @@ struct stream {
 
 struct ksmbd_inode {
 	struct rw_semaphore		m_lock;
+	/*
+	 * A stream rename holds it for write to move the data and to change
+	 * stream.name of the open handles. Taken before m_lock.
+	 */
+	struct rw_semaphore		m_stream_lock;
 	atomic_t			m_count;
 	atomic_t			op_count;
 	/* opinfo count for streams */
@@ -77,6 +82,8 @@ struct ksmbd_inode {
 	struct hlist_node		m_hash;
 	struct list_head		m_fp_list;
 	struct list_head		m_op_list;
+	/* stream handles, also closing ones, under both locks above */
+	struct list_head		m_stream_list;
 	struct oplock_info		*m_opinfo;
 	__le32				m_fattr;
 };
@@ -146,6 +153,8 @@ struct ksmbd_file {
 	 */
 	atomic64_t			pos;
 	struct list_head		node;
+	/* in m_stream_list until a delete on close of the stream is done */
+	struct list_head		stream_node;
 	struct list_head		blocked_works;
 	struct list_head		lock_list;
 	/*

base-commit: 77633aa6d1cdda99a1279d2697a6c525937a5b56
-- 
2.43.0

