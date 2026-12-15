Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797338646;
	b=UjpxOYocQUmdIQBqdsqLkWNeMki36UYV1WVxJ8ggR5KPL3f3CAFEM/5H1w6aUhuodkd+
	 G7dTS7kvC4jdI6Q3ZbnFvAiZng8f7ms1mxy/McJXu5b7BdvKFFbxWXyyLgtbpjWo4jHNw
	 U+2/ezc34ooXOsDPd+6LZt0EBWmSS0NxTb4+2LCE0jQvwqvrxsIN2LaTlrLyopTD6kDot
	 ys5dOgXa/tR4TMRS2c/ts6TbtgJw2fC8y7H8j8hqOp7WGjVebaly5nOOJMtCbt5WXyEfr
	 QS5XKIpC2pyh9kzqmVyJKtA1//JFqCAL/2iJMCIl0UutoYvjwyWBqeInG54t+fd47NA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797338646;
	h=DMARC-Filter:X-UUID:X-CID-P-RULE:X-CID-O-INFO:X-CID-META:X-CID-BVR:
	 X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=g3Zzw+0KleB0Rx+LOPpx0YxBXl+xCnIytMtwq4zLDDo=;
	b=pI3GGC/JxS9vWhQe9IcEKxz/OzyxYs7jdIQ1/2u/gVfyL0viKJdtjFegQpC/Ou3yHVnU
	 AkrzepQvMPumMAfodmdyik218h1PTcCDI9ZOx+HvJY9bfCZbUyGqcU5dCjbiHm3HrK3om
	 sJqLLgrrLKiwBCgD5NkipjDmBCfBVYPrnEPRfjUtkQwVzh1dxuxgTO7+jGPuONBzO3l0e
	 7p0LqEac54qu7Kje2utIDajUO5nVc9UjnWkZDD1Vj9nXekinhwoadnIRCT72kyd8waMzf
	 3+YFSiySA8Pdl1tPSVX6GopMsAElMOotV3LZ1CBED3EvZIK7iVYkjgCNADvofc/LI/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DA9F606A69A
	for <linux-cifs@vger.kernel.org>; Tue, 15 Dec 2026 12:44:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DA9F606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: 3280839ef88511f19a56ed5b684f684d-20261215
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:2d4c5e9c-8110-46a4-895d-9786b699db5a,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:7db8b62,CLOUDID:a2d72c85211908499483576203bac81d,BulkI
	D:nil,BulkQuantity:0,SF:81|82|102|865|898,TC:nil,Content:0|15|50|99,EDM:-3
	,IP:nil,URL:0,File:nil,RT:nil,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV
	:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 3280839ef88511f19a56ed5b684f684d-20261215
X-User: tanze@kylinos.cn
Received: from desktop-od00ebi.localdomain [(10.44.16.150)] by mailgw.kylinos.cn
	(envelope-from <tanze@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 1025951596; Tue, 15 Dec 2026 20:43:58 +0800
From: Ze Tan <tanze@kylinos.cn>
To: Paulo Alcantara <pc@manguebit.org>,
	Namjae Jeon <linkinjeon@kernel.org>,
	Ralph Boehme <slow@samba.org>,
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	Ronnie Sahlberg <ronniesahlberg@gmail.com>,
	Shyam Prasad N <sprasad@microsoft.com>,
	Bharath SM <bharathsm@microsoft.com>,
	linux-cifs@vger.kernel.org,
	samba-technical@lists.samba.org,
	Ze Tan <tanze@kylinos.cn>
Subject: [RFC PATCH 18/29] ksmbd: enforce SD permissions before modifying ACLs
Date: Tue, 15 Dec 2026 20:43:14 +0800
Message-ID: <bfdb4cb3b9bb6b29a11dd2f0701eab99c0aa8959.1797337087.git.tanze@kylinos.cn>
X-Mailer: git-send-email 2.43.0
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

