Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.113
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797394962;
	b=xG6Gob3inTSX2T0LAA1iBPIuXnWD4xq2JkD3AlxtbcTNYpCbtPw2UWoL0iE2fvr4FPpY
	 HZd2lFff6yHH5X0mamkT3Gkh8qJeJxJWnCttEUc3KCyYPV54gBb/eabmDejRLlZBOHBt/
	 iM21eBogNv/1apSa2beJS+ki1s/QSniyRHAz4R2dPuRhXVNabH9AN5KUsI4rrmn+lZ+Qj
	 jITYXJ00TpzKzsbhMssk1xiFsyljRnPjiyFn9/pvhVQRnk8FMOal5FZa/0KRgZU46gB6N
	 Z8auB4AON3uS0mGVPDOUyPkdWA2yN7k9wiNRfoX+BN6+3MqIOJ/kSXdsxzjxLaMVu/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797394962;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=u7OllB9JCa/bg9waatQOJVwKVGvmxizoBtiyhWa3UOA=;
	b=SIa+DBJTsSZ5BjlvIhpPvj5gQVa+CtDZ/y33yOto6a5B5jr5CFSQu4ZAH2rmN8pD6onw
	 JvL4q7ITkaFB9yVyMXky/gbd7PgNh72RTyjluYzE3KGZbNcvF8MYL8ZT6F9HPuDu7pCTi
	 mqq+ELqgUMENkg0bwrc+yxDVRy33/XhIPS57vvjr2Y1ASGHNNsZsQj3au/MNYSC+xCJb3
	 stghlWz3zz9EqaFxG0aKguqBKaHqxQG6XKLD1QWNkuy+fjmPnybod5zsmCGgCBSRg1h0N
	 zruAQ8odo/3xsLA5kg5Inul3Rvn62daBREYJE9grWOkY3ktvuO1HH9SX5w2+5FRdiHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chenxiaosong.com;
	spf=pass smtp.mailfrom=chenxiaosong.com;
	dkim=pass header.d=chenxiaosong.com header.i=@chenxiaosong.com header.a=rsa-sha256 header.s=key1 header.b="CZVb5/Sa";
	arc=none smtp.remote-ip=95.215.58.113
Received: from mta1.migadu.com (out-113.mta1.migadu.com [95.215.58.113])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9D4B606A31D
	for <linux-cifs@vger.kernel.org>; Wed, 16 Dec 2026 04:22:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9D4B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chenxiaosong.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chenxiaosong.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=chenxiaosong.com header.i=@chenxiaosong.com header.a=rsa-sha256 header.s=key1 header.b=CZVb5/Sa
X-Envelope-To: linux-cifs@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=37JcFnhPMbcMMEFqr8LFPkv3+aRMKpK1iEK5BQZwMbc=;
 c=simple/simple; d=chenxiaosong.com;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797394960; v=1; x=1797999760;
 b=CZVb5/Saqh9cfo1V56R/45QTn2XhizZAlbEoHSvuAFCOIVXI1aLvEwEtjvCOjgvgHQtu4V0l
 3QYdNz2yJNnvC2vBP7SHVUFVHVEiuYam/WwdDpTGhaPGxi//uN3oR/X0ArDVmv+EFB8sb72h5eB
 dtND4dYBfi5+WZUL3QRJUN9kAwmhQiDed83et4Mn3yRohFAEafs+FVLGcu4ODFk9UxGjFtadUwa
 cb4XOzsmMlEcjZch2K0qjuq1mEkoYLQHvgCq2TBTfoV/+6LqCSPaeXPeNzCrXeUIFhRFvh+UUvl
 8XdHGDG6+xDbkaFo4OmSivCldoHanh97XnZKxgeTi0fMg==
X-Envelope-To: linux-cifs@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 9e408e8fea202539;
	Wed, 16 Dec 2026 04:22:39 +0000
X-Mizu-Trace-ID: 9e408e8fea202539
X-Migadu-Flow: FLOW_OUT
From: ChenXiaoSong <chenxiaosong@chenxiaosong.com>
To: linkinjeon@kernel.org,
	pc@manguebit.org,
	ronniesahlberg@gmail.com,
	sprasad@microsoft.com,
	tom@talpey.com,
	bharathsm@microsoft.com,
	senozhatsky@chromium.org,
	slow@samba.org
Cc: linux-cifs@vger.kernel.org,
	samba-technical@lists.samba.org,
	chenxiaosong@chenxiaosong.com,
	Ze Tan <tanze@kylinos.cn>
Subject: [RFC PATCH 29/29] smb: client: query POSIX inode info by open file ID
Date: Wed, 16 Dec 2026 04:21:57 +0000
Message-ID: <fa180440eab89bc185bec82fee02c28321d44ab8.1797337087.git.tanze@kylinos.cn>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1797337087.git.tanze@kylinos.cn>
References: <cover.1797337087.git.tanze@kylinos.cn>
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

From: Ze Tan <tanze@kylinos.cn>

Fetch POSIX metadata using the handle returned by OPEN or CREATE,
including temporary files. Request attribute access explicitly so a
write-only open cannot retry an overwrite without the access required
for the subsequent query.

Only truncate through a cached POSIX handle if it is the one being
reused. Otherwise leave the size change to the server open after
flushing and invalidating cached data.

On a writable POSIX mount supporting O_TMPFILE, run

  $ python3 -c 'import os; os.close(os.open(".",os.O_TMPFILE|os.O_RDWR))'
  $ touch ea-test
  $ stat -c '%u:%g %a' ea-test

Compare owner, group and mode with the backing file. Check that
QUERY_INFO uses the FID from CREATE. On a file allowing writes
but denying FILE_READ_ATTRIBUTES, a write-only truncating open
should fail with EACCES and leave the original data intact.

Signed-off-by: Ze Tan <tanze@kylinos.cn>
---
 fs/smb/client/dir.c       | 21 +++++++++++--
 fs/smb/client/file.c      | 39 +++++++++++++++++++-----
 fs/smb/client/inode.c     |  2 +-
 fs/smb/client/smb2inode.c | 63 +++++++++++++++------------------------
 fs/smb/client/smb2pdu.c   | 20 +++++++++++++
 fs/smb/client/smb2pdu.h   |  4 +++
 fs/smb/client/smb2proto.h |  5 ++++
 7 files changed, 103 insertions(+), 51 deletions(-)

diff --git a/fs/smb/client/dir.c b/fs/smb/client/dir.c
index eff4575f2bb3..2263f12108dd 100644
--- a/fs/smb/client/dir.c
+++ b/fs/smb/client/dir.c
@@ -16,6 +16,7 @@
 #include "cifsfs.h"
 #include "cifsglob.h"
 #include "cifsproto.h"
+#include "smb2proto.h"
 #include "cifs_debug.h"
 #include "cifs_fs_sb.h"
 #include "cifs_unicode.h"
@@ -312,6 +313,9 @@ static int __cifs_do_create(struct inode *dir, struct dentry *direntry,
 		desired_access |= GENERIC_READ;
 	if (oflags & O_TMPFILE)
 		desired_access |= DELETE;
+	/* POSIX QUERY_INFO needs this access on the returned handle. */
+	if (tcon->posix_extensions)
+		desired_access |= FILE_READ_ATTRIBUTES;
 
 	disposition = FILE_OVERWRITE_IF;
 	if (oflags & O_CREAT) {
@@ -440,8 +444,15 @@ static int __cifs_do_create(struct inode *dir, struct dentry *direntry,
 #else
 	{
 #endif /* CONFIG_CIFS_ALLOW_INSECURE_LEGACY */
-		/* TODO: Add support for calling POSIX query info here, but passing in fid */
-		rc = cifs_get_inode_info(&newinode, full_path, buf, dir->i_sb, xid, fid);
+		if (tcon->posix_extensions) {
+			rc = SMB2_query_posix_info(xid, tcon, fid, buf);
+			if (!rc)
+				rc = smb311_posix_get_inode_info(&newinode, full_path,
+								 buf, dir->i_sb, xid);
+		} else {
+			rc = cifs_get_inode_info(&newinode, full_path, buf,
+						 dir->i_sb, xid, fid);
+		}
 		if (newinode) {
 			if (server->ops->set_lease_key)
 				server->ops->set_lease_key(newinode, fid);
@@ -1105,6 +1116,7 @@ int cifs_tmpfile(const struct mnt_idmap *idmap, struct inode *dir,
 	int retries = 0, max_retries = 16;
 	struct TCP_Server_Info *server;
 	struct cifs_pending_open open;
+	struct cifs_open_info_data buf = {};
 	struct cifsFileInfo *cfile;
 	struct cifs_fid fid = {};
 	struct tcon_link *tlink;
@@ -1152,7 +1164,9 @@ int cifs_tmpfile(const struct mnt_idmap *idmap, struct inode *dir,
 		namelen = scnprintf(name, namesize, CIFS_TMPNAME_PREFIX "%x",
 				    atomic_inc_return(&cifs_tmpcounter));
 		rc = __cifs_do_create(dir, dentry, path, xid, tlink, oflags,
-				      mode, &oplock, &fid, NULL, &inode, &opened);
+				      mode, &oplock, &fid,
+				      tcon->posix_extensions ? &buf : NULL,
+				      &inode, &opened);
 		if (!rc) {
 			rc = d_mark_tmpfile_name(file, &QSTR_LEN(name, namelen));
 			if (rc) {
@@ -1201,6 +1215,7 @@ int cifs_tmpfile(const struct mnt_idmap *idmap, struct inode *dir,
 	fscache_use_cookie(cifs_inode_cookie(file_inode(file)),
 			   file->f_mode & FMODE_WRITE);
 out:
+	cifs_free_open_info(&buf);
 	cifs_put_tlink(tlink);
 	free_xid(xid);
 	return rc;
diff --git a/fs/smb/client/file.c b/fs/smb/client/file.c
index 2cc54cc15556..57beab3bb248 100644
--- a/fs/smb/client/file.c
+++ b/fs/smb/client/file.c
@@ -1045,6 +1045,9 @@ static int cifs_nt_open(const char *full_path, struct inode *inode, struct cifs_
 	create_options |= cifs_open_create_options(f_flags, create_options);
 
 retry_open:
+	/* A POSIX open must not retry a truncating CREATE without this right. */
+	if (tcon->posix_extensions)
+		desired_access |= FILE_READ_ATTRIBUTES;
 	oparms = (struct cifs_open_parms) {
 		.tcon = tcon,
 		.cifs_sb = cifs_sb,
@@ -1071,13 +1074,18 @@ static int cifs_nt_open(const char *full_path, struct inode *inode, struct cifs_
 	    *oplock != SMB2_OPLOCK_LEVEL_NONE)
 		CIFS_I(inode)->lease_granted = true;
 
-	/* TODO: Add support for calling posix query info but with passing in fid */
-	if (tcon->unix_ext)
+	if (tcon->posix_extensions) {
+		rc = SMB2_query_posix_info(xid, tcon, fid, buf);
+		if (!rc)
+			rc = smb311_posix_get_inode_info(&inode, full_path, buf,
+							 inode->i_sb, xid);
+	} else if (tcon->unix_ext) {
 		rc = cifs_get_inode_info_unix(&inode, full_path, inode->i_sb,
 					      xid);
-	else
+	} else {
 		rc = cifs_get_inode_info(&inode, full_path, buf, inode->i_sb,
 					 xid, fid);
+	}
 
 	if (rc) {
 		server->ops->close(xid, tcon, fid);
@@ -1439,7 +1447,8 @@ int cifs_file_flush(const unsigned int xid, struct inode *inode,
 	return rc;
 }
 
-static int cifs_do_truncate(const unsigned int xid, struct dentry *dentry)
+static int cifs_do_truncate(const unsigned int xid, struct dentry *dentry,
+			    struct cifsFileInfo *reuse, bool posix)
 {
 	struct cifsInodeInfo *cinode = CIFS_I(d_inode(dentry));
 	struct inode *inode = d_inode(dentry);
@@ -1463,7 +1472,8 @@ static int cifs_do_truncate(const unsigned int xid, struct dentry *dentry)
 
 	netfs_wait_for_outstanding_io(inode);
 
-	cfile = find_writable_file(cinode, FIND_FSUID_ONLY);
+	/* A fresh POSIX open must check access before it truncates the file. */
+	cfile = posix ? reuse : find_writable_file(cinode, FIND_FSUID_ONLY);
 	rc = cifs_file_flush(xid, inode, cfile);
 	if (!rc) {
 		if (cfile) {
@@ -1495,7 +1505,7 @@ static int cifs_do_truncate(const unsigned int xid, struct dentry *dentry)
 out:
 	filemap_invalidate_unlock(inode->i_mapping);
 	inode_unlock(inode);
-	if (cfile)
+	if (cfile && !posix)
 		cifsFileInfo_put(cfile);
 	return rc;
 }
@@ -1552,8 +1562,8 @@ int cifs_open(struct inode *inode, struct file *file)
 			file->f_op = &cifs_file_direct_ops;
 	}
 
-	if (file->f_flags & O_TRUNC) {
-		rc = cifs_do_truncate(xid, file_dentry(file));
+	if ((file->f_flags & O_TRUNC) && !tcon->posix_extensions) {
+		rc = cifs_do_truncate(xid, file_dentry(file), NULL, false);
 		if (rc)
 			goto out;
 	}
@@ -1565,6 +1575,9 @@ int cifs_open(struct inode *inode, struct file *file)
 					      FIND_NO_PENDING_DELETE |
 					      FIND_OPEN_FLAGS,
 					      file->f_flags, &cfile);
+	} else if (tcon->posix_extensions && (file->f_flags & O_TRUNC)) {
+		/* A read-only cached handle cannot perform the truncation. */
+		rc = -ENOENT;
 	} else {
 		cfile = __find_readable_file(CIFS_I(inode),
 					     FIND_NO_PENDING_DELETE |
@@ -1572,6 +1585,16 @@ int cifs_open(struct inode *inode, struct file *file)
 					     file->f_flags);
 		rc = cfile ? 0 : -ENOENT;
 	}
+	if ((file->f_flags & O_TRUNC) && tcon->posix_extensions) {
+		int err = cifs_do_truncate(xid, file_dentry(file), cfile, true);
+
+		if (err) {
+			if (cfile)
+				cifsFileInfo_put(cfile);
+			rc = err;
+			goto out;
+		}
+	}
 	if (rc == 0) {
 		trace_smb3_open_cached(xid, tcon->tid, tcon->ses->Suid,
 				       cfile->fid.persistent_fid,
diff --git a/fs/smb/client/inode.c b/fs/smb/client/inode.c
index de395c8564d1..7fada02100ff 100644
--- a/fs/smb/client/inode.c
+++ b/fs/smb/client/inode.c
@@ -1547,7 +1547,7 @@ static int smb311_posix_get_fattr(struct cifs_open_info_data *data,
 
 out:
 	cifs_put_tlink(tlink);
-	cifs_free_open_info(data);
+	cifs_free_open_info(&tmp_data);
 	return rc;
 }
 
diff --git a/fs/smb/client/smb2inode.c b/fs/smb/client/smb2inode.c
index cc29ff042c56..6eb999d6f2f9 100644
--- a/fs/smb/client/smb2inode.c
+++ b/fs/smb/client/smb2inode.c
@@ -62,43 +62,28 @@ static inline __u32 file_create_options(struct dentry *dentry)
 	return 0;
 }
 
-/* Parse owner and group from SMB3.1.1 POSIX query info */
-static int parse_posix_sids(struct cifs_open_info_data *data,
-			    struct kvec *rsp_iov)
+int smb311_parse_posix_info(struct cifs_open_info_data *data,
+			   const void *buf, size_t len)
 {
-	struct smb2_query_info_rsp *qi = rsp_iov->iov_base;
-	unsigned int out_len = le32_to_cpu(qi->OutputBufferLength);
-	unsigned int qi_len = sizeof(data->posix_fi);
+	const u8 *sid = buf, *end;
 	int owner_len, group_len;
-	u8 *sidsbuf, *sidsbuf_end;
 
-	if (out_len <= qi_len)
+	if (len < sizeof(data->posix_fi))
 		return -EINVAL;
+	end = sid + len;
+	sid += sizeof(data->posix_fi);
 
-	sidsbuf = (u8 *)qi + le16_to_cpu(qi->OutputBufferOffset) + qi_len;
-	sidsbuf_end = sidsbuf + out_len - qi_len;
-	if (sidsbuf_end < sidsbuf) {
-		cifs_dbg(VFS, "%s: server-supplied out_len %u caused pointer wraparound\n",
-			 __func__, out_len);
+	owner_len = posix_info_sid_size(sid, end);
+	if (owner_len < 0)
 		return -EINVAL;
-	}
-	if (sidsbuf_end > (u8 *)rsp_iov->iov_base + rsp_iov->iov_len) {
-		cifs_dbg(VFS, "%s: server-supplied out_len %u overruns iov by %td bytes\n",
-			 __func__, out_len,
-			 sidsbuf_end - ((u8 *)rsp_iov->iov_base + rsp_iov->iov_len));
-		return -EINVAL;
-	}
-
-	owner_len = posix_info_sid_size(sidsbuf, sidsbuf_end);
-	if (owner_len == -1)
+	group_len = posix_info_sid_size(sid + owner_len, end);
+	if (group_len < 0)
 		return -EINVAL;
 
-	memcpy(&data->posix_owner, sidsbuf, owner_len);
-	group_len = posix_info_sid_size(sidsbuf + owner_len, sidsbuf_end);
-	if (group_len == -1)
-		return -EINVAL;
-
-	memcpy(&data->posix_group, sidsbuf + owner_len, group_len);
+	memcpy(&data->posix_fi, buf, sizeof(data->posix_fi));
+	memcpy(&data->posix_owner, sid, owner_len);
+	memcpy(&data->posix_group, sid + owner_len, group_len);
+	data->contains_posix_file_info = true;
 	return 0;
 }
 
@@ -642,18 +627,18 @@ static int smb2_compound_op(const unsigned int xid, struct cifs_tcon *tcon,
 					rc = -ENOMEM;
 			}
 			if (rc == 0) {
-				qi_rsp = (struct smb2_query_info_rsp *)
-					rsp_iov[i + 1].iov_base;
-				rc = smb2_validate_and_copy_iov(
-					le16_to_cpu(qi_rsp->OutputBufferOffset),
-					le32_to_cpu(qi_rsp->OutputBufferLength),
-					&rsp_iov[i + 1], sizeof(idata->posix_fi) /* add SIDs */,
-					(char *)&idata->posix_fi);
+				u32 len;
+				u16 offset;
+
+				qi_rsp = rsp_iov[i + 1].iov_base;
+				offset = le16_to_cpu(qi_rsp->OutputBufferOffset);
+				len = le32_to_cpu(qi_rsp->OutputBufferLength);
+				rc = smb2_validate_iov(offset, len, &rsp_iov[i + 1],
+						       sizeof(idata->posix_fi));
 				if (!rc)
-					idata->contains_posix_file_info = true;
+					rc = smb311_parse_posix_info(idata,
+							     (u8 *)qi_rsp + offset, len);
 			}
-			if (rc == 0)
-				rc = parse_posix_sids(idata, &rsp_iov[i + 1]);
 
 			SMB2_query_info_free(&rqst[num_rqst++]);
 			if (rc)
diff --git a/fs/smb/client/smb2pdu.c b/fs/smb/client/smb2pdu.c
index 56ae2436e58b..281d771aa881 100644
--- a/fs/smb/client/smb2pdu.c
+++ b/fs/smb/client/smb2pdu.c
@@ -43,6 +43,7 @@
 #endif
 #include "cached_dir.h"
 #include "compress.h"
+#include "reparse.h"
 #include "fs_context.h"
 
 /*
@@ -4211,6 +4212,25 @@ query_info(const unsigned int xid, struct cifs_tcon *tcon,
 	return rc;
 }
 
+int SMB2_query_posix_info(unsigned int xid, struct cifs_tcon *tcon,
+			 const struct cifs_fid *fid,
+			 struct cifs_open_info_data *data)
+{
+	void *buf __free(kfree) = NULL;
+	u32 len;
+	int rc;
+
+	rc = query_info(xid, tcon, fid->persistent_fid, fid->volatile_fid,
+			SMB_FIND_FILE_POSIX_INFO, SMB2_O_INFO_FILE, 0,
+			SMB311_POSIX_QINFO_MAX, sizeof(data->posix_fi),
+			&buf, &len);
+	if (rc)
+		return rc;
+
+	data->reparse_point = cifs_open_data_reparse(data);
+	return smb311_parse_posix_info(data, buf, len);
+}
+
 int SMB2_query_info(const unsigned int xid, struct cifs_tcon *tcon,
 	u64 persistent_fid, u64 volatile_fid, struct smb2_file_all_info *data)
 {
diff --git a/fs/smb/client/smb2pdu.h b/fs/smb/client/smb2pdu.h
index 3bb57d093bf0..53e3dbf3af45 100644
--- a/fs/smb/client/smb2pdu.h
+++ b/fs/smb/client/smb2pdu.h
@@ -179,6 +179,10 @@ struct network_resiliency_req {
 #define SMB2_IOCTL_IOV_SIZE 2
 
 /* extra iov for the alignment padding smb2_set_next_command() may add */
+#define SMB311_POSIX_QINFO_MAX (sizeof(struct smb311_posix_qinfo) + \
+				2 * sizeof(struct smb_sid) + sizeof(__le32) + \
+				2 * PATH_MAX)
+
 #define SMB2_QUERY_INFO_IOV_SIZE 2
 
 /*
diff --git a/fs/smb/client/smb2proto.h b/fs/smb/client/smb2proto.h
index 3e9cf88f4930..a6a8f7c3c2bb 100644
--- a/fs/smb/client/smb2proto.h
+++ b/fs/smb/client/smb2proto.h
@@ -186,6 +186,11 @@ int smb2_new_read_req(void **buf, unsigned int *total_len,
 		      struct cifs_io_parms *io_parms,
 		      struct cifs_io_subrequest *rdata,
 		      unsigned int remaining_bytes, int request_type);
+int SMB2_query_posix_info(unsigned int xid, struct cifs_tcon *tcon,
+			 const struct cifs_fid *fid,
+			 struct cifs_open_info_data *data);
+int smb311_parse_posix_info(struct cifs_open_info_data *data,
+			   const void *buf, size_t len);
 int SMB2_query_info(const unsigned int xid, struct cifs_tcon *tcon,
 		    u64 persistent_fid, u64 volatile_fid,
 		    struct smb2_file_all_info *data);
-- 
2.43.0

