Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.60
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797396109;
	b=Iyo6gv+X2ILK2CQLMXwP4tb1RQ8Qvul83jxZZQ7aBksix8Tisihhsc5u+jPHKOFWFkHW
	 l53WXqg6EjBFGfiA++djgYBACk41rVgvfQWcAks0f+Qp1E+ygwAxd3mUGVFTBnWO4FzTO
	 x19KtDBmhZU8V/LWMziW3DpDSq+zaWnITSrV7/PHOTq4hkiv7EVkHjNHTsThTPHrPMeBZ
	 oa5UuhSqRQ+JwX84C+1kfpRUQUEUOl03H42e20Tmk80wgtGdG0rPy+JJpf2SNRfZsoOPc
	 AChfDIRL3XFfOPt2eIKBGO+c2ocj278ymCWSuXTPYA/YJebBxs0cPnPhXBGT7x6N9vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797396109;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=7RAlOc8Gvczg2XA/JHJOabTCCXoNhiXceWkx8rgvh40=;
	b=b8MaNDoFmnKBB3BifqeCBMN8xG+nQPgtwsuXL9RLJbc+nPXpilPTSUw4SWdjqaRPn6+S
	 kAdngJEMMw1ZdaxDenwXy0I0cLeszP83jX+ZU4D8kml4a51RmeKmAHd2wN09IzTXnZ8f1
	 d/tmWzkUzVgwghnlN4TKLyNcG6+l+iX106+TiKqyP9SzDqccKp9IXMEP5vE86R5GccwOR
	 J9q1BCyvtfbCKWEXQKiqXoxWDGzu0xekW+IT0EbGrIhAlM2hyFiXsmeoRayB1H+5oEDZG
	 4uav3nMW7794OzUL+l89A/M74sXG/XPZXc37gXrDipWFuYzqsKOuftqZdtpN9bnGq6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=FhB792RF;
	arc=none smtp.remote-ip=95.215.58.60
Received: from mta1.migadu.com (out-60.mta1.migadu.com [95.215.58.60])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8CC7606A31D
	for <linux-cifs@vger.kernel.org>; Wed, 16 Dec 2026 04:41:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8CC7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=FhB792RF
X-Envelope-To: linux-cifs@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=6rV/zxYCouhKyY4S76tl37je5UymPW5E6iHZmZ6OYlY=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797396106; v=1; x=1798000906;
 b=FhB792RFdLmqY0ETT90lrciWol7XmRCSv75XUct2kwK7Di41Yr780LrCmQ6Emy3JLPgDcJi8
 JC8J4RY1WWh43w8ItMs3BaPvYr9rxfoNX3Bm1ok9+O0Klg3ADbuWnkHXXiUZxj5bxhBAlvGiCau
 ikT+988nXuYwj6bujdRC4MnA=
X-Envelope-To: linux-cifs@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 354799420832add0;
	Wed, 16 Dec 2026 04:41:46 +0000
X-Mizu-Trace-ID: 354799420832add0
X-Migadu-Flow: FLOW_OUT
From: ChenXiaoSong <chen.xiaosong@linux.dev>
To: linkinjeon@kernel.org,
	pc@manguebit.org,
	ronniesahlberg@gmail.com,
	sprasad@microsoft.com,
	tom@talpey.com,
	bharathsm@microsoft.com,
	senozhatsky@chromium.org,
	metze@samba.org,
	slow@samba.org
Cc: linux-cifs@vger.kernel.org,
	samba-technical@lists.samba.org,
	tanze@kylinos.cn,
	chenxiaosong@chenxiaosong.com
Subject: [RFC PATCH RESEND 18/29] ksmbd: enforce SD permissions before modifying ACLs
Date: Wed, 16 Dec 2026 04:40:23 +0000
Message-ID: <bfdb4cb3b9bb6b29a11dd2f0701eab99c0aa8959.1797337087.git.tanze@kylinos.cn>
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
Message-ID: <20261216044023.g6CilP9Rbap0Vkya3AXySpK4JFil1D8990jYpT57GPI@z>

From: Ze Tan <tanze@kylinos.cn>

Require FILE_WRITE_OWNER_LE for OWNER_SECINFO/GROUP_SECINFO and
FILE_WRITE_DAC_LE for DACL_SECINFO in smb2_set_info_sec(), and pass the
full AdditionalInformation mask to set_info_sec() so only requested
attributes (ATTR_UID, ATTR_GID, ATTR_MODE, and POSIX ACLs) are updated.

Before removing or replacing on-disk POSIX ACLs, validate ownership and
mode permissions under inode_lock() with may_setattr() and
setattr_prepare() so unauthorized chown/chgrp/chmod attempts fail cleanly
without altering existing ACLs.

Save getfacl -p ea-test on the server. Send SET_INFO(Security)
with DACL_SECINFO on a handle granted WRITE_OWNER only. Repeat
with OWNER_SECINFO on a handle granted WRITE_DAC only.

Expect STATUS_ACCESS_DENIED for both requests. Compare getfacl
output and the numeric owner and group before and after the test.

Signed-off-by: Ze Tan <tanze@kylinos.cn>
---
 fs/smb/server/smb2pdu.c | 13 ++++++++--
 fs/smb/server/smbacl.c  | 53 ++++++++++++++++++++++++++++-------------
 fs/smb/server/smbacl.h  |  3 +--
 3 files changed, 48 insertions(+), 21 deletions(-)

diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
index e9f2fe7efe13..42cd3b5196c5 100644
--- a/fs/smb/server/smb2pdu.c
+++ b/fs/smb/server/smb2pdu.c
@@ -4340,7 +4340,8 @@ static int smb2_create_sd_buffer(struct ksmbd_work *work,
 	/* parse_sec_desc() refuses a length shorter than the SD header */
 	pntsd = smb2_context_data(context);
 	return set_info_sec(work->conn, work->tcon, path, pntsd,
-			    le32_to_cpu(context->DataLength), true, true, true);
+			    le32_to_cpu(context->DataLength), true, true,
+			    OWNER_SECINFO | GROUP_SECINFO | DACL_SECINFO);
 }
 
 static int ksmbd_acls_fattr(struct smb_fattr *fattr,
@@ -9978,10 +9979,18 @@ static int smb2_set_info_sec(struct ksmbd_file *fp, int addition_info,
 	if (!(fp->daccess & (FILE_WRITE_DAC_LE | FILE_WRITE_OWNER_LE)))
 		return -EACCES;
 
+	if ((addition_info & (OWNER_SECINFO | GROUP_SECINFO)) &&
+	    !(fp->daccess & FILE_WRITE_OWNER_LE))
+		return -EACCES;
+
+	if ((addition_info & DACL_SECINFO) &&
+	    !(fp->daccess & FILE_WRITE_DAC_LE))
+		return -EACCES;
+
 	return set_info_sec(fp->conn, fp->tcon, &fp->filp->f_path, pntsd,
 			buf_len, false,
 			fp->conn->dialect == SMB311_PROT_ID && fp->is_posix_ctxt,
-			addition_info & DACL_SECINFO);
+			addition_info);
 }
 
 /**
diff --git a/fs/smb/server/smbacl.c b/fs/smb/server/smbacl.c
index 25a7e3c5e664..58a72e72b265 100644
--- a/fs/smb/server/smbacl.c
+++ b/fs/smb/server/smbacl.c
@@ -1461,8 +1461,7 @@ static unsigned int smb_parent_derived_rights(struct ksmbd_conn *conn,
 
 int set_info_sec(struct ksmbd_conn *conn, struct ksmbd_tree_connect *tcon,
 		 const struct path *path, struct smb_ntsd *pntsd, int ntsd_len,
-		 bool type_check, bool posix_open,
-		 bool dacl_requested)
+		 bool type_check, bool posix_open, int addition_info)
 {
 	int rc;
 	struct ksmbd_sd *sd = NULL;
@@ -1472,7 +1471,8 @@ int set_info_sec(struct ksmbd_conn *conn, struct ksmbd_tree_connect *tcon,
 	struct smb_fattr fattr = {{0}};
 	struct inode *inode = d_inode(path->dentry);
 	const struct mnt_idmap *idmap = mnt_idmap(path->mnt);
-	struct iattr newattrs;
+	struct iattr newattrs = { .ia_valid = ATTR_CTIME };
+	bool dacl_requested = addition_info & DACL_SECINFO;
 
 	fattr.cf_uid = INVALID_UID;
 	fattr.cf_gid = INVALID_GID;
@@ -1503,30 +1503,48 @@ int set_info_sec(struct ksmbd_conn *conn, struct ksmbd_tree_connect *tcon,
 			goto out;
 	}
 
-	newattrs.ia_valid = ATTR_CTIME;
-	if (!uid_eq(fattr.cf_uid, INVALID_UID)) {
+	if ((addition_info & OWNER_SECINFO) &&
+	    !uid_eq(fattr.cf_uid, INVALID_UID)) {
 		newattrs.ia_valid |= ATTR_UID;
 		newattrs.ia_uid = fattr.cf_uid;
 	}
-	if (!gid_eq(fattr.cf_gid, INVALID_GID)) {
+	if ((addition_info & GROUP_SECINFO) &&
+	    !gid_eq(fattr.cf_gid, INVALID_GID)) {
 		newattrs.ia_valid |= ATTR_GID;
 		newattrs.ia_gid = fattr.cf_gid;
 	}
-	newattrs.ia_valid |= ATTR_MODE;
-	if (fattr.cf_posix_mode)
-		newattrs.ia_mode = (inode->i_mode & ~07777) |
-				   (fattr.cf_mode & 07777);
-	else
-		newattrs.ia_mode = (inode->i_mode & ~0777) |
-				   (fattr.cf_mode & 0777);
-
-	ksmbd_vfs_remove_acl_xattrs(idmap, path);
+	if (dacl_requested) {
+		newattrs.ia_valid |= ATTR_MODE;
+		if (fattr.cf_posix_mode)
+			newattrs.ia_mode = (inode->i_mode & ~07777) |
+					   (fattr.cf_mode & 07777);
+		else
+			newattrs.ia_mode = (inode->i_mode & ~0777) |
+					   (fattr.cf_mode & 0777);
+	}
+
+	/*
+	 * Validate ownership and mode permissions before mutating any POSIX
+	 * ACLs on disk so an unauthorized request fails cleanly.
+	 */
+	inode_lock(inode);
+	rc = may_setattr(idmap, inode, newattrs.ia_valid);
+	if (!rc)
+		rc = setattr_prepare(idmap, path->dentry, &newattrs);
+	inode_unlock(inode);
+	if (rc)
+		goto out;
+
+	if (dacl_requested)
+		ksmbd_vfs_remove_acl_xattrs(idmap, path);
+
 	rc = mnt_want_write(path->mnt);
 	if (rc)
 		goto out;
 
 	/* Update posix acls */
-	if (IS_ENABLED(CONFIG_FS_POSIX_ACL) && fattr.cf_dacls) {
+	if (dacl_requested && IS_ENABLED(CONFIG_FS_POSIX_ACL) &&
+	    fattr.cf_dacls) {
 		rc = set_posix_acl(idmap, path->dentry,
 				   ACL_TYPE_ACCESS, fattr.cf_acls);
 		if (rc < 0)
@@ -1535,7 +1553,8 @@ int set_info_sec(struct ksmbd_conn *conn, struct ksmbd_tree_connect *tcon,
 				    rc);
 		if (S_ISDIR(inode->i_mode) && fattr.cf_dacls) {
 			rc = set_posix_acl(idmap, path->dentry,
-					   ACL_TYPE_DEFAULT, fattr.cf_dacls);
+					   ACL_TYPE_DEFAULT,
+					   fattr.cf_dacls);
 			if (rc)
 				ksmbd_debug(SMB,
 					    "Set posix acl(ACL_TYPE_DEFAULT) failed, rc : %d\n",
diff --git a/fs/smb/server/smbacl.h b/fs/smb/server/smbacl.h
index b14bbae6ab48..3ac94aefc60c 100644
--- a/fs/smb/server/smbacl.h
+++ b/fs/smb/server/smbacl.h
@@ -107,8 +107,7 @@ int smb_check_perm_dacl(struct ksmbd_conn *conn, const struct path *path,
 			bool authenticated, bool strict);
 int set_info_sec(struct ksmbd_conn *conn, struct ksmbd_tree_connect *tcon,
 		 const struct path *path, struct smb_ntsd *pntsd, int ntsd_len,
-		 bool type_check, bool posix_open,
-		 bool dacl_requested);
+		 bool type_check, bool posix_open, int addition_info);
 void id_to_sid(unsigned int cid, uint sidtype, struct smb_sid *ssid);
 void ksmbd_init_domain(u32 *sub_auth);
 
-- 
2.43.0

