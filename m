Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797007660;
	b=kUwN1vyA13NmPpw53b2MjutjBEC8RObp1m2X2WIP4qhWQTvXEXDoCmn9u8FZOpEjzbNP
	 6t0bs44kcz2dHm5RH+63fdV5xMshiCe+aXRiSEAN0D8oxd/Og4CU1Qc3jbdnmrMQUroe1
	 S0ldRDCK4xDV0Wtn2P0IpmajJZ6Qxvb3H18+JlOwIptZqfvLIxoHQV4OcBMlL1TNw1swI
	 lmuoXI6wwPgiZhdtkAeRqkovZv001GF3UfvPH5aQaWxAIzEY9CTu3VcWcy9CqVAIwfpSf
	 P52rcmBhw+ml4XFI1L4X2VANKVFlxYpg2s01ZsOJrzFGxJPmAPLiqHWreyyoVpbFELg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797007660;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=L+WtfNXlTFPq8jpj1ATtvjqwljWyxh1JK9kF1Gawzhw=;
	b=gMElhkgwBx9PPzHwUaZpmnnplnh3/WUa9v1NvalFUM2wX3X7xJaFsM+vF7hE/V06DUeF
	 wDEwTD0b/TUnxm+/ktRsAM9hZVVRQMxiZ17+/vYlH06957p1iurKPuOs2Eb/d0PgwH4Ns
	 4ZbNXUpK3jJ4AclZ9lna5aDqRW2tnyL0/1eGspsWLte2kplRjD8i2PLH35Z8nGXAta5Op
	 s9dosaI1374SGw5VAY5onT8kHL/ctnhOVVypDu+F4DKTZ/FWiXjO/MiD/ZElyjcZfRtcA
	 DYFPEBL7sWIlbtZOZ77jlLf9Zt65fxCpyMhhZSytFgMqZ84/yZPdqFud1520xqtWZZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=jphLoNUw;
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80E5E606A329
	for <linux-cifs@vger.kernel.org>; Fri, 11 Dec 2026 16:47:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80E5E606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=jphLoNUw
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=L+
	WtfNXlTFPq8jpj1ATtvjqwljWyxh1JK9kF1Gawzhw=; b=jphLoNUwsGIQqu7/Kr
	INp1qGSxCtMNnbXQ8WfkhwV65lOTyjABaVB+yQkPsKuN0cJHIohJcsBM2F4obcA2
	GFYiZWIW8hO5FCxQtr48ciVES+ByON0sIV/pzZfSFlNeT3eNk1MHO7S+S5N7w8SC
	p7XJARPoFmc220m5bmjrHsZAM=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-0 (Coremail) with SMTP id _____wD3t8j+KBxr_t_CNA--.62915S2;
	Sat, 12 Dec 2026 00:46:54 +0800 (CST)
From: Shawn Shao <shawnq1@163.com>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Ian Bridges <icb@fastmail.org>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>,
	linux-cifs@vger.kernel.org
Subject: [PATCH v2] ksmbd: check rights for requested security fields
Date: Fri, 11 Dec 2026 16:46:54 +0000
Message-Id: <20261211164654.1822822-1-shawnq1@163.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261210233251.3014277-1-icb@fastmail.org>
References: <20261210052933.439708-1-shawnq1@163.com> <20261210233251.3014277-1-icb@fastmail.org>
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
X-CM-TRANSID:_____wD3t8j+KBxr_t_CNA--.62915S2
X-Coremail-Antispam: 1Uf129KBjvAXoW3Kw1xZFy3Zr1fWr13Aw43Jrb_yoW8JF4DZo
	WxZr4rGFW8X34UZF45Gr1fGr9Fqw1UCa13uw109rs2vF4v9r18XFy5Gw1UZayUArs8WrZ3
	Can7XayrCFZ3Kws7n29KB7ZKAUJUUUU8529EdanIXcx71UUUUU7v73VFW2AGmfu7bjvjm3
	AaLaJ3UbIYCTnIWIevJa73UjIFyTuYvjxU2SdgDUUUU
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbC0B4rOWscKP7e+AAA3b

SMB2 SET_INFO SECURITY uses AdditionalInformation to select the security
descriptor fields being set. A DACL-only request requires WRITE_DAC, while
owner or group requests require WRITE_OWNER. A DACL-only request can still
carry owner and group SIDs in its descriptor, so those offsets must not make
the request require WRITE_OWNER.

Check handle access from AdditionalInformation and apply only the selected
fields from the parsed descriptor. The owner and group SIDs remain available
to parse a selected DACL, but unrequested ownership or DACL changes are not
applied. An owner/group-only request also leaves the existing POSIX ACL and
stored DACL untouched.

Fixes: 44df157a1183a7f746caa970c169255da5ac61f8 ("ksmbd: add a WRITE_DAC/WRITE_OWNER check to SMB2 SET_INFO SECURITY")
Signed-off-by: Shawn Shao <shawnq1@163.com>
---
Changes in v2:
- Derive required handle rights from AdditionalInformation only.
- Ignore unrequested owner/group fields and DACL data when applying the
  parsed descriptor, while retaining SIDs needed for DACL conversion.
- Preserve existing ACL state for owner/group-only requests, and omit
  unrequested owner/group SIDs from a stored DACL update.
- Reject unsupported security-information flags with STATUS_NOT_SUPPORTED.
- Add KUnit coverage for DACL-only, owner/group, mixed requests, field
  filtering, and unsupported flags.

Tested: ksmbd-smbacl KUnit suite, 5/5, on 32-bit x86 QEMU.
Base: Linux b3b75d4f18c4fe2f2be3cb718095483d46330808.

 fs/smb/server/smb2pdu.c            | 14 ++++---
 fs/smb/server/smbacl.c             | 71 +++++++++++++++++++++++++++++++----
 fs/smb/server/smbacl.h             |  5 ++-
 fs/smb/server/tests/smbacl_kunit.c | 77 ++++++++++++++++++++++++++++++++++++++
 4 files changed, 154 insertions(+), 13 deletions(-)

diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
index a5601d170d232..bdfb7723a8dd9 100644
--- a/fs/smb/server/smb2pdu.c
+++ b/fs/smb/server/smb2pdu.c
@@ -3811,7 +3811,7 @@ static int smb2_create_sd_buffer(struct ksmbd_work *work,
 		return -EINVAL;
 	return set_info_sec(work->conn, work->tcon, path, &sd_buf->ntsd,
 			    le32_to_cpu(sd_buf->ccontext.DataLength), true, false,
-			    true, true);
+			    true, OWNER_SECINFO | GROUP_SECINFO | DACL_SECINFO);
 }
 
 static int ksmbd_acls_fattr(struct smb_fattr *fattr,
@@ -9257,16 +9257,18 @@ static int smb2_set_info_sec(struct ksmbd_file *fp, int addition_info,
 			     char *buffer, int buf_len)
 {
 	struct smb_ntsd *pntsd = (struct smb_ntsd *)buffer;
+	int rc;
 
 	fp->saccess |= FILE_SHARE_DELETE_LE;
 
-	if (!(fp->daccess & (FILE_WRITE_DAC_LE | FILE_WRITE_OWNER_LE)))
-		return -EACCES;
+	rc = smb_check_set_sec_access(fp->daccess, addition_info);
+	if (rc)
+		return rc;
 
 	return set_info_sec(fp->conn, fp->tcon, &fp->filp->f_path, pntsd,
 			buf_len, false, true,
 			fp->conn->dialect == SMB311_PROT_ID && fp->is_posix_ctxt,
-			addition_info & DACL_SECINFO);
+			addition_info);
 }
 
 /**
@@ -9341,6 +9343,8 @@ int smb2_set_info(struct ksmbd_work *work)
 				       le32_to_cpu(req->AdditionalInformation),
 				       (char *)req + le16_to_cpu(req->BufferOffset),
 				       le32_to_cpu(req->BufferLength));
+		if (rc == -EOPNOTSUPP)
+			rsp->hdr.Status = STATUS_NOT_SUPPORTED;
 		break;
 	default:
 		rc = -EOPNOTSUPP;
@@ -9387,7 +9391,7 @@ int smb2_set_info(struct ksmbd_work *work)
 		rsp->hdr.Status = STATUS_INVALID_HANDLE;
 	else if (rc == -EEXIST)
 		rsp->hdr.Status = STATUS_OBJECT_NAME_COLLISION;
-	else if (rsp->hdr.Status == 0 || rc == -EOPNOTSUPP)
+	else if (rsp->hdr.Status == 0)
 		rsp->hdr.Status = STATUS_INVALID_INFO_CLASS;
 	smb2_set_err_rsp(work);
 	ksmbd_fd_put(work, fp);
diff --git a/fs/smb/server/smbacl.c b/fs/smb/server/smbacl.c
index 6b5f22d6280c1..472c5034f256c 100644
--- a/fs/smb/server/smbacl.c
+++ b/fs/smb/server/smbacl.c
@@ -1860,6 +1860,57 @@ int smb_check_perm_dacl(struct ksmbd_conn *conn, const struct path *path,
 }
 EXPORT_SYMBOL_IF_KUNIT(smb_check_perm_dacl);
 
+int smb_check_set_sec_access(__le32 daccess, u32 addition_info)
+{
+	const u32 dacl_info = DACL_SECINFO | PROTECTED_DACL_SECINFO |
+		UNPROTECTED_DACL_SECINFO;
+	const u32 owner_info = OWNER_SECINFO | GROUP_SECINFO;
+	const u32 supported_info = owner_info | DACL_SECINFO |
+		PROTECTED_DACL_SECINFO | UNPROTECTED_DACL_SECINFO;
+	bool need_write_dac, need_write_owner;
+
+	if (addition_info & ~supported_info)
+		return -EOPNOTSUPP;
+
+	/* Rights follow the fields requested, not every field in the descriptor. */
+	need_write_dac = addition_info & dacl_info;
+	need_write_owner = addition_info & owner_info;
+
+	if (!need_write_dac && !need_write_owner)
+		return -EACCES;
+
+	if (need_write_dac && !(daccess & FILE_WRITE_DAC_LE))
+		return -EACCES;
+
+	if (need_write_owner && !(daccess & FILE_WRITE_OWNER_LE))
+		return -EACCES;
+
+	return 0;
+}
+EXPORT_SYMBOL_IF_KUNIT(smb_check_set_sec_access);
+
+void smb_filter_set_sec_info(struct smb_fattr *fattr, u32 addition_info,
+			     umode_t inode_mode)
+{
+	const u32 dacl_info = DACL_SECINFO | PROTECTED_DACL_SECINFO |
+		UNPROTECTED_DACL_SECINFO;
+
+	if (!(addition_info & OWNER_SECINFO))
+		fattr->cf_uid = INVALID_UID;
+	if (!(addition_info & GROUP_SECINFO))
+		fattr->cf_gid = INVALID_GID;
+	if (addition_info & dacl_info)
+		return;
+
+	fattr->cf_posix_mode = false;
+	fattr->cf_mode = inode_mode;
+	posix_acl_release(fattr->cf_acls);
+	fattr->cf_acls = NULL;
+	posix_acl_release(fattr->cf_dacls);
+	fattr->cf_dacls = NULL;
+}
+EXPORT_SYMBOL_IF_KUNIT(smb_filter_set_sec_info);
+
 /*
  * Return the rights in @want that @path gets from its parent directory:
  * DELETE if the parent's DACL grants FILE_DELETE_CHILD, and
@@ -1902,9 +1953,12 @@ static unsigned int smb_parent_derived_rights(struct ksmbd_conn *conn,
 int set_info_sec(struct ksmbd_conn *conn, struct ksmbd_tree_connect *tcon,
 		 const struct path *path, struct smb_ntsd *pntsd, int ntsd_len,
 		 bool type_check, bool get_write, bool posix_open,
-		 bool dacl_requested)
+		 u32 addition_info)
 {
+	const u32 dacl_info = DACL_SECINFO | PROTECTED_DACL_SECINFO |
+		UNPROTECTED_DACL_SECINFO;
 	int rc;
+	bool dacl_requested = addition_info & dacl_info;
 	struct smb_fattr fattr = {{0}};
 	struct inode *inode = d_inode(path->dentry);
 	const struct mnt_idmap *idmap = mnt_idmap(path->mnt);
@@ -1917,10 +1971,7 @@ int set_info_sec(struct ksmbd_conn *conn, struct ksmbd_tree_connect *tcon,
 	rc = parse_sec_desc(idmap, pntsd, ntsd_len, &fattr);
 	if (rc)
 		goto out;
-	if (fattr.cf_posix_mode && !dacl_requested) {
-		fattr.cf_posix_mode = false;
-		fattr.cf_mode = inode->i_mode;
-	}
+	smb_filter_set_sec_info(&fattr, addition_info, inode->i_mode);
 	if (fattr.cf_posix_mode && !posix_open) {
 		rc = -EOPNOTSUPP;
 		goto out;
@@ -1943,7 +1994,8 @@ int set_info_sec(struct ksmbd_conn *conn, struct ksmbd_tree_connect *tcon,
 		newattrs.ia_mode = (inode->i_mode & ~0777) |
 				   (fattr.cf_mode & 0777);
 
-	ksmbd_vfs_remove_acl_xattrs(idmap, path);
+	if (dacl_requested)
+		ksmbd_vfs_remove_acl_xattrs(idmap, path);
 	/* Update posix acls */
 	if (IS_ENABLED(CONFIG_FS_POSIX_ACL) && fattr.cf_dacls) {
 		rc = set_posix_acl(idmap, path->dentry,
@@ -1972,8 +2024,13 @@ int set_info_sec(struct ksmbd_conn *conn, struct ksmbd_tree_connect *tcon,
 	if (type_check && !(le16_to_cpu(pntsd->type) & DACL_PRESENT))
 		goto out;
 
-	if (test_share_config_flag(tcon->share_conf, KSMBD_SHARE_FLAG_ACL_XATTR)) {
+	if (dacl_requested &&
+	    test_share_config_flag(tcon->share_conf, KSMBD_SHARE_FLAG_ACL_XATTR)) {
 		/* Update WinACL in xattr */
+		if (!(addition_info & OWNER_SECINFO))
+			pntsd->osidoffset = 0;
+		if (!(addition_info & GROUP_SECINFO))
+			pntsd->gsidoffset = 0;
 		ksmbd_vfs_remove_sd_xattrs(idmap, path);
 		ksmbd_vfs_set_sd_xattr(conn, idmap, path, pntsd, ntsd_len,
 				get_write);
diff --git a/fs/smb/server/smbacl.h b/fs/smb/server/smbacl.h
index bbd35948a3790..1ea350d584c81 100644
--- a/fs/smb/server/smbacl.h
+++ b/fs/smb/server/smbacl.h
@@ -98,10 +98,13 @@ int smb_inherit_dacl(struct ksmbd_conn *conn, const struct path *path,
 int smb_check_perm_dacl(struct ksmbd_conn *conn, const struct path *path,
 			__le32 *pdaccess, __le32 raw_daccess, int uid,
 			bool authenticated, bool strict);
+int smb_check_set_sec_access(__le32 daccess, u32 addition_info);
+void smb_filter_set_sec_info(struct smb_fattr *fattr, u32 addition_info,
+			     umode_t inode_mode);
 int set_info_sec(struct ksmbd_conn *conn, struct ksmbd_tree_connect *tcon,
 		 const struct path *path, struct smb_ntsd *pntsd, int ntsd_len,
 		 bool type_check, bool get_write, bool posix_open,
-		 bool dacl_requested);
+		 u32 addition_info);
 void id_to_sid(unsigned int cid, uint sidtype, struct smb_sid *ssid);
 void ksmbd_init_domain(u32 *sub_auth);
 size_t smb_acl_sec_desc_scratch_len(struct smb_fattr *fattr,
diff --git a/fs/smb/server/tests/smbacl_kunit.c b/fs/smb/server/tests/smbacl_kunit.c
index bf28439a76967..214cff53d9b87 100644
--- a/fs/smb/server/tests/smbacl_kunit.c
+++ b/fs/smb/server/tests/smbacl_kunit.c
@@ -282,10 +282,87 @@ ksmbd_smb_check_perm_dacl_maximal_boundary_test(struct kunit *test)
 	fput(file);
 }
 
+static void ksmbd_smb_check_set_sec_access_test(struct kunit *test)
+{
+	/* CIFS chmod sends owner/group SIDs with DACL-only security information. */
+	KUNIT_EXPECT_EQ(test, 0,
+			smb_check_set_sec_access(FILE_WRITE_DAC_LE,
+						 DACL_SECINFO));
+	KUNIT_EXPECT_EQ(test, -EACCES,
+			smb_check_set_sec_access(FILE_WRITE_OWNER_LE,
+						 DACL_SECINFO));
+	KUNIT_EXPECT_EQ(test, 0,
+			smb_check_set_sec_access(FILE_WRITE_OWNER_LE,
+						 OWNER_SECINFO | GROUP_SECINFO));
+	KUNIT_EXPECT_EQ(test, -EACCES,
+			smb_check_set_sec_access(FILE_WRITE_DAC_LE,
+						 OWNER_SECINFO | GROUP_SECINFO));
+	KUNIT_EXPECT_EQ(test, 0,
+			smb_check_set_sec_access(FILE_WRITE_DAC_LE |
+						 FILE_WRITE_OWNER_LE,
+						 DACL_SECINFO | OWNER_SECINFO));
+	KUNIT_EXPECT_EQ(test, 0,
+			smb_check_set_sec_access(FILE_WRITE_DAC_LE,
+						 DACL_SECINFO | PROTECTED_DACL_SECINFO));
+	KUNIT_EXPECT_EQ(test, -EACCES,
+			smb_check_set_sec_access(FILE_WRITE_DAC_LE, 0));
+	KUNIT_EXPECT_EQ(test, -EOPNOTSUPP,
+			smb_check_set_sec_access(FILE_WRITE_DAC_LE,
+						 DACL_SECINFO | SACL_SECINFO));
+	KUNIT_EXPECT_EQ(test, -EOPNOTSUPP,
+			smb_check_set_sec_access(FILE_WRITE_OWNER_LE,
+						 SACL_SECINFO));
+}
+
+static void ksmbd_smb_filter_set_sec_info_test(struct kunit *test)
+{
+	struct smb_fattr fattr = {
+		.cf_uid = GLOBAL_ROOT_UID,
+		.cf_gid = GLOBAL_ROOT_GID,
+		.cf_mode = 0600,
+		.cf_posix_mode = true,
+		.cf_acls = posix_acl_alloc(0, GFP_KERNEL),
+		.cf_dacls = posix_acl_alloc(0, GFP_KERNEL),
+	};
+
+	KUNIT_ASSERT_NOT_NULL(test, fattr.cf_acls);
+	KUNIT_ASSERT_NOT_NULL(test, fattr.cf_dacls);
+
+	/* DACL-only requests may carry owner/group SIDs without setting them. */
+	smb_filter_set_sec_info(&fattr, DACL_SECINFO, 0755);
+	KUNIT_EXPECT_TRUE(test, uid_eq(fattr.cf_uid, INVALID_UID));
+	KUNIT_EXPECT_TRUE(test, gid_eq(fattr.cf_gid, INVALID_GID));
+	KUNIT_EXPECT_TRUE(test, fattr.cf_posix_mode);
+	KUNIT_EXPECT_NOT_NULL(test, fattr.cf_acls);
+	KUNIT_EXPECT_NOT_NULL(test, fattr.cf_dacls);
+	posix_acl_release(fattr.cf_acls);
+	posix_acl_release(fattr.cf_dacls);
+
+	fattr.cf_uid = GLOBAL_ROOT_UID;
+	fattr.cf_gid = GLOBAL_ROOT_GID;
+	fattr.cf_mode = 0600;
+	fattr.cf_posix_mode = true;
+	fattr.cf_acls = posix_acl_alloc(0, GFP_KERNEL);
+	fattr.cf_dacls = posix_acl_alloc(0, GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, fattr.cf_acls);
+	KUNIT_ASSERT_NOT_NULL(test, fattr.cf_dacls);
+
+	/* Owner-only requests must not apply the descriptor's DACL. */
+	smb_filter_set_sec_info(&fattr, OWNER_SECINFO, 0755);
+	KUNIT_EXPECT_TRUE(test, uid_eq(fattr.cf_uid, GLOBAL_ROOT_UID));
+	KUNIT_EXPECT_TRUE(test, gid_eq(fattr.cf_gid, INVALID_GID));
+	KUNIT_EXPECT_FALSE(test, fattr.cf_posix_mode);
+	KUNIT_EXPECT_EQ(test, (umode_t)0755, fattr.cf_mode);
+	KUNIT_EXPECT_NULL(test, fattr.cf_acls);
+	KUNIT_EXPECT_NULL(test, fattr.cf_dacls);
+}
+
 static struct kunit_case ksmbd_smbacl_test_cases[] = {
 	KUNIT_CASE(ksmbd_dacl_walk_must_stop_at_declared_size),
 	KUNIT_CASE(ksmbd_smb_check_perm_dacl_boundary_test),
 	KUNIT_CASE(ksmbd_smb_check_perm_dacl_maximal_boundary_test),
+	KUNIT_CASE(ksmbd_smb_check_set_sec_access_test),
+	KUNIT_CASE(ksmbd_smb_filter_set_sec_info_test),
 	{}
 };
 

