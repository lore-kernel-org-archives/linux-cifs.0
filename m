Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797007658;
	b=pgtfwo5vZReJJlMWT5ahGE3d3CJtbNNIf/nFvKUiiZyA3677aNocE48LaoZEfGZV7xPi
	 eO/oEOeiN/3K2csHnkQk+YSwHlrRqxmBZ0VdGJUoQ0TKmsTsaBDvfbcEqTYa7l3rZa8Bj
	 7UXWV0WEbEA4TBJ78W1tvWROz8SsBUonUqaQcKpFcxc/Qaq/tuley7fi3MJnZQHfcv10k
	 OOs4nOBi+ON63KaSlvYOesIllU6HRP+Xf2JFKd6sepvhKnVoXyBGc0mcPxuxPrKF6lf09
	 ZIHRV1brt3A74eDOvTnWvMwKZhDxGSQdXldXF1FinfcNFlbv4ZOR8O38ENkynLQyrkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797007658;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=iy20Y3GitPsPKkI67+8gsiSwtC/10nIEmbJ2BAfM5G8=;
	b=qcbssEUD9laDbdPi8S2R3rGrM64rG4YqFstOqf6bFfR8PPBu8YhUytjPeu5SFEVUfpUF
	 1UBRW+5BkQT71tEJ8849ZoNKDf0vxZSkMt72CNMOmEeJPb2DhOgHWwZTawTJaHFoLPKRi
	 XYhSOqL6Ad8GzzhK7u+RzfSrMmwVpAh/wjFRHqz+VL+zfmDx/f53d4r//iRrrLvpZwxLP
	 wKPKjpQYD9tykbylPXSG2t6dvBEALXTduBvOYOKvU+6xeu7mP+JPPlJo7pUlQtQenUTLf
	 ikh2W8L37Ur19M1QGzm/nBzU5N+GVv9oKM7vRBB2ZtrvElNwtv5g4luA1z3267yHlsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=ZFscqZyt;
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA14B606A32E
	for <linux-cifs@vger.kernel.org>; Fri, 11 Dec 2026 16:47:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA14B606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=ZFscqZyt
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=iy
	20Y3GitPsPKkI67+8gsiSwtC/10nIEmbJ2BAfM5G8=; b=ZFscqZyt4XtqhXYEr5
	YT6V8lqo7Jw7IvJrwadv1sToC/H6sLX+uE7y5LhArzar05KFNeKUMHbsBH8oeFLj
	9jXxgACpciaHDwt2hY2RW1l1Ro/pvAHQih9yM+9upnnx7HDftOrj/RoBedWe3mpZ
	BOQU+Do2ZvHMAiXKrLjKmuPLY=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-3 (Coremail) with SMTP id _____wDXP0kCKRxrQn0FOQ--.15917S2;
	Sat, 12 Dec 2026 00:46:58 +0800 (CST)
From: Shawn Shao <shawnq1@163.com>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Ian Bridges <icb@fastmail.org>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>,
	linux-cifs@vger.kernel.org
Subject: [PATCH v2] ksmbd: honor DACL denials on explicit opens
Date: Fri, 11 Dec 2026 16:46:58 +0000
Message-Id: <20261211164658.1822843-1-shawnq1@163.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261210222405.2970385-1-icb@fastmail.org>
References: <20261210052926.439685-1-shawnq1@163.com> <20261210222405.2970385-1-icb@fastmail.org>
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
X-CM-TRANSID:_____wDXP0kCKRxrQn0FOQ--.15917S2
X-Coremail-Antispam: 1Uf129KBjvAXoW3CFWkXF4fCr4ruF1UKF43GFg_yoW8JF45uo
	Zaga13Kw4rXr1UAF98Cr1kKF1SvrWvkwnrJrZxuws3ua4q9w1rZF17GrW3Xw48Arn5Xr93
	CFW8X3ZxAFWxKrn3n29KB7ZKAUJUUUU8529EdanIXcx71UUUUU7v73VFW2AGmfu7bjvjm3
	AaLaJ3UbIYCTnIWIevJa73UjIFyTuYvjxU2sXoUUUUU
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbCzwIsOmscKQL1dwAA3F

An owner MAXIMUM_ALLOWED open can be evaluated through a POSIX ACL group
entry whose gid matches the owner's uid. That fallback replaces access_bits
after the granted mask is built, so the final check can reject rights that
the fallback permits.

Match OWNER RIGHTS SIDs exactly so a longer SID with the same prefix does
not suppress the owner's implicit READ_CONTROL and WRITE_DAC rights. Ignore
inherit-only OWNER RIGHTS ACEs for the current object. Recompute the granted
mask after the POSIX ACL fallback and non-strict parent-derived rights are
applied.

Fixes: e2f34481b24d ("cifsd: add server-side procedures for SMB3")
Fixes: 5d47ebb2795d ("ksmbd: honor owner rights ACEs in maximal access")
Signed-off-by: Shawn Shao <shawnq1@163.com>
---
Changes in v2:
- Point Fixes trailers at the commits that introduced the affected behavior.
- Recompute the MAXIMUM_ALLOWED mask after POSIX ACL fallback and
  non-strict parent-derived rights are applied.
- Derive READ_ATTRIBUTES and DELETE from the parent DACL, not from ownership,
  and skip parent lookup when missing requested rights cannot come from the
  parent.
- Match the OWNER RIGHTS SID exactly and ignore inherit-only ACEs for the
  current object.
- Add KUnit cases for a longer SID sharing the OWNER RIGHTS prefix and for
  a POSIX ACL group gid equal to the owner's uid, including the owner's
  implicit rights; verify owners do not gain parent-derived rights from
  ownership alone.

Tested: ksmbd-smbacl KUnit suite, 6/6, on 32-bit x86 QEMU.
Base: Linux b3b75d4f18c4fe2f2be3cb718095483d46330808.

 fs/smb/server/smbacl.c             |  46 +++++++---
 fs/smb/server/tests/smbacl_kunit.c | 170 +++++++++++++++++++++++++++++++++++++
 2 files changed, 204 insertions(+), 12 deletions(-)

diff --git a/fs/smb/server/smbacl.c b/fs/smb/server/smbacl.c
index 6b5f22d6280c1..5fc559ad1196c 100644
--- a/fs/smb/server/smbacl.c
+++ b/fs/smb/server/smbacl.c
@@ -1623,8 +1623,9 @@ int smb_check_perm_dacl(struct ksmbd_conn *conn, const struct path *path,
 		    !(ace->flags & INHERIT_ONLY_ACE))
 			obj_deny = true;
 
-		if (!compare_sids(&sid_owner_rights, &ace->sid)) {
-			owner_rights = true;
+		if (smb_sid_is_owner_rights(&ace->sid)) {
+			if (!(ace->flags & INHERIT_ONLY_ACE))
+				owner_rights = true;
 			if (!is_owner)
 				goto next_ace;
 		}
@@ -1639,7 +1640,7 @@ int smb_check_perm_dacl(struct ksmbd_conn *conn, const struct path *path,
 		     compare_sids(&sid_everyone, &ace->sid) &&
 		     (!authusers ||
 		      compare_sids(&sid_authusers, &ace->sid)) &&
-		     compare_sids(&sid_owner_rights, &ace->sid) &&
+		     !smb_sid_is_owner_rights(&ace->sid) &&
 		     !member))
 			goto next_ace;
 		/* Other requests count only SIDs that match exactly */
@@ -1681,8 +1682,7 @@ int smb_check_perm_dacl(struct ksmbd_conn *conn, const struct path *path,
 	grp_granted &= GENERIC_ALL_FLAGS & ~grp_denied;
 	if (maximal) {
 		if (is_owner && !owner_rights)
-			access_bits |= READ_CONTROL | WRITE_DAC |
-				FILE_READ_ATTRIBUTES | DELETE;
+			access_bits |= READ_CONTROL | WRITE_DAC;
 		access_bits &= ~denied;
 		/* An object deny ACE could deny the parent's rights */
 		if (!open_max && obj_deny)
@@ -1726,7 +1726,7 @@ int smb_check_perm_dacl(struct ksmbd_conn *conn, const struct path *path,
 			found = 1;
 			break;
 		}
-		if (!compare_sids(&sid_owner_rights, &ace->sid) &&
+		if (smb_sid_is_owner_rights(&ace->sid) &&
 		    !(ace->flags & INHERIT_ONLY_ACE))
 			or_ace = true;
 		if (!compare_sids(&sid_everyone, &ace->sid) ||
@@ -1810,10 +1810,17 @@ int smb_check_perm_dacl(struct ksmbd_conn *conn, const struct path *path,
 			 */
 			if (!obj_deny)
 				allowed |= grp_granted;
-			if (!strict)
-				allowed |= smb_parent_derived_rights(conn, path, uid,
-								     authenticated,
-								     requested & ~allowed);
+			if (!strict) {
+				unsigned int parent_want = requested & ~allowed;
+
+				if (parent_want &&
+				    (parent_want & (DELETE | FILE_READ_ATTRIBUTES)) ==
+				    parent_want)
+					allowed |= smb_parent_derived_rights(conn, path,
+									     uid,
+									     authenticated,
+									     parent_want);
+			}
 			if (maximal)
 				requested |= allowed;
 			if (!allowed || requested & ~allowed) {
@@ -1842,9 +1849,24 @@ int smb_check_perm_dacl(struct ksmbd_conn *conn, const struct path *path,
 	if (strict) {
 		access_bits &= granted;
 	} else {
-		access_bits |= FILE_READ_ATTRIBUTES | READ_CONTROL |
-			WRITE_DAC | DELETE;
+		unsigned int parent_want;
+
+		if (is_owner && !owner_rights)
+			access_bits |= READ_CONTROL | WRITE_DAC;
+
+		parent_want = maximal ?
+			(DELETE | FILE_READ_ATTRIBUTES) & ~access_bits :
+			granted & ~access_bits;
+
+		if (parent_want &&
+		    (parent_want & (DELETE | FILE_READ_ATTRIBUTES)) == parent_want)
+			access_bits |= smb_parent_derived_rights(conn, path, uid,
+								 authenticated,
+								 parent_want);
 	}
+	/* A POSIX ACL fallback may replace the mask built above. */
+	if (maximal)
+		granted = requested | access_bits;
 
 	if (granted & ~access_bits) {
 		ksmbd_debug(SMB, "Access denied with winACL, requested : %x, allowed : %x\n",
diff --git a/fs/smb/server/tests/smbacl_kunit.c b/fs/smb/server/tests/smbacl_kunit.c
index bf28439a76967..9be9fb1cde6b2 100644
--- a/fs/smb/server/tests/smbacl_kunit.c
+++ b/fs/smb/server/tests/smbacl_kunit.c
@@ -22,6 +22,7 @@
 #include <kunit/test.h>
 #include <linux/fs.h>
 #include <linux/mm.h>
+#include <linux/posix_acl.h>
 #include <linux/shmem_fs.h>
 #include <linux/slab.h>
 
@@ -50,6 +51,12 @@ static const struct smb_sid test_owner_sid = {
 	{ cpu_to_le32(1), cpu_to_le32(0) }
 };
 
+/* S-1-3-4-777 shares the OWNER RIGHTS SID's sub-authority prefix. */
+static const struct smb_sid test_owner_rights_prefix_sid = {
+	1, 2, {0, 0, 0, 0, 0, 3},
+	{ cpu_to_le32(4), cpu_to_le32(777) }
+};
+
 static int test_compare_sids(const struct smb_sid *a, const struct smb_sid *b)
 {
 	int i;
@@ -282,10 +289,173 @@ ksmbd_smb_check_perm_dacl_maximal_boundary_test(struct kunit *test)
 	fput(file);
 }
 
+static void ksmbd_smb_check_perm_dacl_owner_rights_prefix_test(struct kunit *test)
+{
+	struct smb_ntsd *pntsd;
+	struct smb_acl *pdacl;
+	struct smb_ace *ace;
+	struct file *file;
+	__le32 daccess = cpu_to_le32(WRITE_DAC);
+	vfsuid_t owner_vfsuid;
+	u16 ace_size = test_ace_size(&test_owner_rights_prefix_sid);
+	int ntsd_size = sizeof(*pntsd) + sizeof(*pdacl) + ace_size;
+	int owner_uid, rc;
+
+	pntsd = kunit_kzalloc(test, ntsd_size, GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, pntsd);
+	pntsd->revision = cpu_to_le16(SD_REVISION);
+	pntsd->type = cpu_to_le16(DACL_PRESENT);
+	pntsd->dacloffset = cpu_to_le32(sizeof(*pntsd));
+
+	pdacl = (struct smb_acl *)((char *)pntsd + sizeof(*pntsd));
+	pdacl->revision = cpu_to_le16(2);
+	pdacl->num_aces = cpu_to_le16(1);
+	pdacl->size = cpu_to_le16(sizeof(*pdacl) + ace_size);
+	ace = (struct smb_ace *)((char *)pdacl + sizeof(*pdacl));
+	fill_test_ace(ace, &test_owner_rights_prefix_sid, WRITE_DAC);
+	ace->type = ACCESS_DENIED_ACE_TYPE;
+
+	file = shmem_file_setup("ksmbd-kunit-owner-rights-prefix", 0,
+				mk_vma_flags(VMA_NORESERVE_BIT));
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, file);
+	owner_vfsuid = i_uid_into_vfsuid(mnt_idmap(file->f_path.mnt),
+					 file_inode(file));
+	owner_uid = from_kuid(&init_user_ns,
+			      vfsuid_into_kuid(owner_vfsuid));
+
+	rc = ksmbd_vfs_set_sd_xattr(NULL, mnt_idmap(file->f_path.mnt),
+				    &file->f_path, pntsd, ntsd_size, false);
+	KUNIT_EXPECT_EQ(test, 0, rc);
+	if (rc)
+		goto out;
+
+	/* A longer SID must not replace the owner's implicit WRITE_DAC. */
+	rc = smb_check_perm_dacl(NULL, &file->f_path, &daccess,
+				 cpu_to_le32(WRITE_DAC), owner_uid, true, false);
+	KUNIT_EXPECT_EQ(test, 0, rc);
+out:
+	fput(file);
+}
+
+static void ksmbd_smb_check_perm_dacl_posix_acl_maximal_test(struct kunit *test)
+{
+	struct posix_acl *acl;
+	struct smb_ntsd *pntsd;
+	struct smb_acl *pdacl;
+	struct smb_ace *ace;
+	struct file *file;
+	__le32 daccess = cpu_to_le32(FILE_MAXIMAL_ACCESS_LE);
+	kgid_t caller_gid = current_fsgid();
+	unsigned int owner_uid = from_kgid(&init_user_ns, caller_gid);
+	u16 ace_size = test_ace_size(&test_nonmatching_sid);
+	int ntsd_size = sizeof(*pntsd) + sizeof(*pdacl) + ace_size;
+	int rc;
+
+	pntsd = kunit_kzalloc(test, ntsd_size, GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, pntsd);
+	pntsd->revision = cpu_to_le16(SD_REVISION);
+	pntsd->type = cpu_to_le16(DACL_PRESENT);
+	pntsd->dacloffset = cpu_to_le32(sizeof(*pntsd));
+
+	pdacl = (struct smb_acl *)((char *)pntsd + sizeof(*pntsd));
+	pdacl->revision = cpu_to_le16(2);
+	pdacl->num_aces = cpu_to_le16(1);
+	pdacl->size = cpu_to_le16(sizeof(*pdacl) + ace_size);
+	ace = (struct smb_ace *)((char *)pdacl + sizeof(*pdacl));
+	fill_test_ace(ace, &test_nonmatching_sid, FILE_READ_DATA);
+
+	file = shmem_file_setup("ksmbd-kunit-posix-acl-maximal", 0,
+				mk_vma_flags(VMA_NORESERVE_BIT));
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, file);
+	i_uid_write(file_inode(file), owner_uid);
+
+	acl = posix_acl_alloc(5, GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, acl);
+	acl->a_entries[0].e_tag = ACL_USER_OBJ;
+	acl->a_entries[0].e_perm = ACL_READ | ACL_WRITE | ACL_EXECUTE;
+	acl->a_entries[1].e_tag = ACL_GROUP_OBJ;
+	acl->a_entries[1].e_perm = 0;
+	acl->a_entries[2].e_tag = ACL_GROUP;
+	acl->a_entries[2].e_perm = ACL_READ;
+	acl->a_entries[2].e_gid = make_kgid(&init_user_ns, owner_uid);
+	acl->a_entries[3].e_tag = ACL_MASK;
+	acl->a_entries[3].e_perm = ACL_READ;
+	acl->a_entries[4].e_tag = ACL_OTHER;
+	acl->a_entries[4].e_perm = 0;
+	rc = set_posix_acl(mnt_idmap(file->f_path.mnt), file->f_path.dentry,
+			   ACL_TYPE_ACCESS, acl);
+	posix_acl_release(acl);
+	KUNIT_ASSERT_EQ(test, 0, rc);
+
+	rc = ksmbd_vfs_set_sd_xattr(NULL, mnt_idmap(file->f_path.mnt),
+				    &file->f_path, pntsd, ntsd_size, false);
+	KUNIT_ASSERT_EQ(test, 0, rc);
+
+	rc = smb_check_perm_dacl(NULL, &file->f_path, &daccess,
+				 FILE_MAXIMAL_ACCESS_LE, owner_uid, true, false);
+	KUNIT_EXPECT_EQ(test, 0, rc);
+	if (!rc) {
+		KUNIT_EXPECT_TRUE(test, le32_to_cpu(daccess) & FILE_READ_DATA);
+		KUNIT_EXPECT_TRUE(test, le32_to_cpu(daccess) & READ_CONTROL);
+		KUNIT_EXPECT_TRUE(test, le32_to_cpu(daccess) & WRITE_DAC);
+	}
+	fput(file);
+}
+
+static void ksmbd_smb_check_perm_dacl_owner_maximal_test(struct kunit *test)
+{
+	struct smb_ntsd *pntsd;
+	struct smb_acl *pdacl;
+	struct smb_ace *ace;
+	struct file *file;
+	__le32 daccess = cpu_to_le32(FILE_MAXIMAL_ACCESS_LE);
+	unsigned int owner_uid = from_kuid(&init_user_ns, current_fsuid());
+	u16 ace_size = test_ace_size(&test_nonmatching_sid);
+	int ntsd_size = sizeof(*pntsd) + sizeof(*pdacl) + ace_size;
+	int rc;
+
+	pntsd = kunit_kzalloc(test, ntsd_size, GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, pntsd);
+	pntsd->revision = cpu_to_le16(SD_REVISION);
+	pntsd->type = cpu_to_le16(DACL_PRESENT);
+	pntsd->dacloffset = cpu_to_le32(sizeof(*pntsd));
+
+	pdacl = (struct smb_acl *)((char *)pntsd + sizeof(*pntsd));
+	pdacl->revision = cpu_to_le16(2);
+	pdacl->num_aces = cpu_to_le16(1);
+	pdacl->size = cpu_to_le16(sizeof(*pdacl) + ace_size);
+	ace = (struct smb_ace *)((char *)pdacl + sizeof(*pdacl));
+	fill_test_ace(ace, &test_nonmatching_sid, FILE_READ_DATA);
+
+	file = shmem_file_setup("ksmbd-kunit-owner-maximal", 0,
+				mk_vma_flags(VMA_NORESERVE_BIT));
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, file);
+	i_uid_write(file_inode(file), owner_uid);
+
+	rc = ksmbd_vfs_set_sd_xattr(NULL, mnt_idmap(file->f_path.mnt),
+				    &file->f_path, pntsd, ntsd_size, false);
+	KUNIT_ASSERT_EQ(test, 0, rc);
+
+	rc = smb_check_perm_dacl(NULL, &file->f_path, &daccess,
+				 FILE_MAXIMAL_ACCESS_LE, owner_uid, true, false);
+	KUNIT_EXPECT_EQ(test, 0, rc);
+	if (!rc) {
+		KUNIT_EXPECT_TRUE(test, le32_to_cpu(daccess) & READ_CONTROL);
+		KUNIT_EXPECT_TRUE(test, le32_to_cpu(daccess) & WRITE_DAC);
+		KUNIT_EXPECT_FALSE(test,
+				   le32_to_cpu(daccess) & FILE_READ_ATTRIBUTES);
+		KUNIT_EXPECT_FALSE(test, le32_to_cpu(daccess) & DELETE);
+	}
+	fput(file);
+}
+
 static struct kunit_case ksmbd_smbacl_test_cases[] = {
 	KUNIT_CASE(ksmbd_dacl_walk_must_stop_at_declared_size),
 	KUNIT_CASE(ksmbd_smb_check_perm_dacl_boundary_test),
 	KUNIT_CASE(ksmbd_smb_check_perm_dacl_maximal_boundary_test),
+	KUNIT_CASE(ksmbd_smb_check_perm_dacl_owner_rights_prefix_test),
+	KUNIT_CASE(ksmbd_smb_check_perm_dacl_posix_acl_maximal_test),
+	KUNIT_CASE(ksmbd_smb_check_perm_dacl_owner_maximal_test),
 	{}
 };
 

