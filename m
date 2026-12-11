Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797021696;
	b=ntlFfozt6l6/VWzt6qU+RFWvzFtbJ5QOc1DikvpeuVqir6Aw6lUkfkTPmbED7IloxTSW
	 eUVe0TDKQwz+UYBNkhhcln0c4eS3z6X0msFN47VFHc/BmDmLOcpL/2NS0oS//zHJXwAKx
	 M9TL3GRgN94bPLu16iqbFulqlKE/C8KS8Fz1f003a48JoqoN475mBwjxSxSJZMicfP5pl
	 pKY22l3RWBBBJz/D2aHtgacW0a1j4DV4pNBjUWEgY0m7XcFgr8qkH6VkgPAmOr1qpBpa8
	 LXytAmnIOuOmPzwRuqaR//rxC1jaR+UqCQSodNTsBnYlnl4K9BBuJKIcIqeMU02AF2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797021696;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=ayqAsIKKMukXK702aMGNUcGzDT9oYKDSMfSWA/kxEB8=;
	b=BWiCxJjJHsYtUKsDm39nGr9Ffxo6q5gW+oyKuGGNC4bqQ0TjlvLWdEk51z/G9onc9nq3
	 e+Sv8m/krOkbx93Z6VNS4Ktdsp4SORFD9wiWhbPjc4AoT2smWerB8QEr6ynhjVe6QqtSc
	 EZyC+tWndtPIXyUxjdFBng2isceBdE+GK766+yi6+njjz+aa5lmdL0nauGK4TgDQkoIMW
	 DJpzKRA+wUmyg45xWGGt8IpoIiMSqx42nK8b2oRrFP60FT8A4QdMaN//eWevThcAz737c
	 rcBB3U6a7Y6c5mGyLzy1CvfXyw1F7o40GqGgYjHgG0A5xwa6pxBlQXVFtDvKHKnYBeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=PI9Ky2Km;
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D719606A31D
	for <linux-cifs@vger.kernel.org>; Fri, 11 Dec 2026 20:41:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D719606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=PI9Ky2Km
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=ay
	qAsIKKMukXK702aMGNUcGzDT9oYKDSMfSWA/kxEB8=; b=PI9Ky2Kmin+spx8TLT
	jE+apGONvQz/TfnHLXTeMxLi6whkVRHmGgk6l80BIFrJd05JfxINsgHEiPkRacMd
	yZUj/nMjlACNdX/cxSR3QL/37lWl30MNceO76WCIr5FZA6DY6rSwvTfF6LUCV1y6
	kzfuBiKSSydL+Ig/mu7k2cpyA=
Received: from localhost.localdomain (unknown [])
	by gzsmtp2 (Coremail) with SMTP id PSgvCgBX9hDcXxxrg+h_Kg--.36993S2;
	Sat, 12 Dec 2026 04:41:01 +0800 (CST)
From: Shawn Shao <shawnq1@163.com>
To: linkinjeon@kernel.org
Cc: icb@fastmail.org,
	senozhatsky@chromium.org,
	tom@talpey.com,
	chenxiaosong@chenxiaosong.com,
	linux-cifs@vger.kernel.org
Subject: [PATCH v3 2/2] ksmbd: honor DACL denials on explicit opens
Date: Fri, 11 Dec 2026 20:40:55 +0000
Message-Id: <20261211204055.1861830-1-shawnq1@163.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <sashiko-outbox-264081@kernel.org>
References: <20261210052926.439685-1-shawnq1@163.com> <20261210222405.2970385-1-icb@fastmail.org> <20261211164658.1822843-1-shawnq1@163.com> <sashiko-outbox-264081@kernel.org>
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
X-CM-TRANSID:PSgvCgBX9hDcXxxrg+h_Kg--.36993S2
X-Coremail-Antispam: 1Uf129KBjvAXoWfXF4rXw1DtF43Gw13JF4xZwb_yoW5XrWDuo
	WSga15Kw48WryUAFZxGr1kKFyI9r40kwnrA39xuwsxua4j9w18XF17G3y5Xw45Ar18WrZa
	yay8XanxAFW7Kwn3n29KB7ZKAUJUUUU8529EdanIXcx71UUUUU7v73VFW2AGmfu7bjvjm3
	AaLaJ3UbIYCTnIWIevJa73UjIFyTuYvjxU2WrWUUUUU
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbCzx3w-mscX910cgAA3v

smb_check_perm_dacl() must return rights allowed by the file DACL and by
applicable parent-directory rules. Its non-strict path currently adds
READ_CONTROL, WRITE_DAC, DELETE, and FILE_READ_ATTRIBUTES after DACL
evaluation, and its POSIX ACL fallback can replace a MAXIMUM_ALLOWED mask
without retaining applicable group DACL denials. The owner's implicit rights
are READ_CONTROL and WRITE_DAC; FILE_READ_ATTRIBUTES and DELETE must come
from the DACL or parent rules.

Keep group DACL denials in the POSIX ACL fallback and recompute the final
MAXIMUM_ALLOWED mask after fallback and parent-derived rights. Promote
FILE_EXECUTE only after the final read mask is known. Derive parent rights
from the parent DACL and reuse that result for the checks made during one
open. Match OWNER RIGHTS SIDs exactly and ignore inherit-only ACEs for the
current object.

Fixes: e2f34481b24d ("cifsd: add server-side procedures for SMB3")
Fixes: 5d47ebb2795d ("ksmbd: honor owner rights ACEs in maximal access")
Signed-off-by: Shawn Shao <shawnq1@163.com>
---
Changes in v3:
- This is patch 2/2 and applies after [PATCH v3 1/2] ksmbd: check rights for
  requested security fields; the patches form one ordered series.
- Preserve applicable group DACL denials when the POSIX ACL fallback computes
  a MAXIMUM_ALLOWED mask; skip that fallback when OWNER RIGHTS controls the
  owner's access.
- Recompute FILE_EXECUTE promotion after the final access mask is assembled.
- Cache parent-derived rights across the permission checks for one open, and
  derive those rights only from the parent DACL.
- Document the non-strict and owner implicit-right changes in the commit
  message.
- Guard POSIX ACL KUnit cases, use the wire-field endian constants directly,
  and release files on all test exits.
Tested: make -j2 fs/smb/server/smbacl.o fs/smb/server/smb2pdu.o with the complete v3 series applied in order; compiled the ksmbd-smbacl KUnit object with KUnit enabled and with CONFIG_FS_POSIX_ACL and CONFIG_TMPFS_POSIX_ACL undefined.
Not run: KUnit suite under QEMU for this revision.
Series base: Linux b3b75d4f18c4fe2f2be3cb718095483d46330808; apply after patch 1/2.

 fs/smb/server/smb2pdu.c            |  20 ++-
 fs/smb/server/smbacl.c             | 160 ++++++++++++++++++----
 fs/smb/server/smbacl.h             |  14 ++
 fs/smb/server/tests/smbacl_kunit.c | 260 +++++++++++++++++++++++++++++++++++-
 4 files changed, 411 insertions(+), 43 deletions(-)

diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
index bdfb772..4d9d521 100644
--- a/fs/smb/server/smb2pdu.c
+++ b/fs/smb/server/smb2pdu.c
@@ -4366,6 +4366,7 @@ int smb2_open(struct ksmbd_work *work)
 	struct smb2_create_req *req;
 	struct smb2_create_rsp *rsp;
 	struct path path;
+	struct smb_parent_rights_cache parent_rights_cache = {};
 	struct ksmbd_share_config *share = tcon->share_conf;
 	struct ksmbd_file *fp = NULL;
 	struct file *filp = NULL;
@@ -4851,19 +4852,22 @@ resolve_path:
 	daccess = smb_map_generic_desired_access(req->DesiredAccess);
 
 	if (file_present && !(req->CreateOptions & FILE_DELETE_ON_CLOSE_LE)) {
-		rc = smb_check_perm_dacl(conn, &path, &daccess,
-					 req->DesiredAccess,
-					 sess->user->uid,
-					 ksmbd_user_authenticated(sess->user), false);
+		rc = smb_check_perm_dacl_cached(conn, &path, &daccess,
+						req->DesiredAccess,
+						sess->user->uid,
+						ksmbd_user_authenticated(sess->user),
+						false, &parent_rights_cache);
 		if (rc)
 			goto err_out;
 
 		if (maximal_access_ctxt) {
 			maximal_access = FILE_MAXIMAL_ACCESS_LE;
-			rc = smb_check_perm_dacl(conn, &path, &maximal_access,
-						 0, sess->user->uid,
-						 ksmbd_user_authenticated(sess->user),
-						 false);
+			rc = smb_check_perm_dacl_cached(conn, &path,
+							&maximal_access, 0,
+							sess->user->uid,
+							ksmbd_user_authenticated(sess->user),
+							false,
+							&parent_rights_cache);
 			if (rc)
 				goto err_out;
 
diff --git a/fs/smb/server/smbacl.c b/fs/smb/server/smbacl.c
index d5d33f1..d82fc4f 100644
--- a/fs/smb/server/smbacl.c
+++ b/fs/smb/server/smbacl.c
@@ -1669,14 +1669,41 @@ static bool smb_sid_equal(const struct smb_sid *a, const struct smb_sid *b)
 	return a->num_subauth == b->num_subauth && !compare_sids(a, b);
 }
 
+/*
+ * compare_sids() compares only the sub-authorities both SIDs have, so it
+ * also matches a shorter or longer SID, such as S-1-3 or S-1-3-4-777
+ */
+static bool smb_sid_is_owner_rights(const struct smb_sid *sid)
+{
+	return sid->num_subauth == sid_owner_rights.num_subauth &&
+	       !compare_sids(sid, &sid_owner_rights);
+}
+
+struct smb_parent_rights_cache;
+
 static unsigned int smb_parent_derived_rights(struct ksmbd_conn *conn,
 					      const struct path *path, int uid,
 					      bool authenticated,
-					      unsigned int want);
+					      unsigned int want,
+					      struct smb_parent_rights_cache *cache);
 
-int smb_check_perm_dacl(struct ksmbd_conn *conn, const struct path *path,
-			__le32 *pdaccess, __le32 raw_daccess, int uid,
-			bool authenticated, bool strict)
+static unsigned int smb_maximal_access_rights(const struct inode *inode,
+					      __le32 raw_daccess,
+					      unsigned int rights)
+{
+	if ((raw_daccess & FILE_GENERIC_EXECUTE_LE) && S_ISREG(inode->i_mode) &&
+	    (rights & GENERIC_READ_FLAGS) == GENERIC_READ_FLAGS)
+		rights |= FILE_EXECUTE;
+
+	return rights;
+}
+
+static int smb_check_perm_dacl_internal(struct ksmbd_conn *conn,
+					const struct path *path,
+					__le32 *pdaccess,
+					__le32 raw_daccess, int uid,
+					bool authenticated, bool strict,
+					struct smb_parent_rights_cache *parent_cache)
 {
 	const struct mnt_idmap *idmap = mnt_idmap(path->mnt);
 	struct smb_ntsd *pntsd = NULL;
@@ -1757,7 +1784,8 @@ int smb_check_perm_dacl(struct ksmbd_conn *conn, const struct path *path,
 		if (!strict)
 			allowed |= smb_parent_derived_rights(conn, path, uid,
 							     authenticated,
-							     requested & ~allowed);
+							     requested & ~allowed,
+							     parent_cache);
 		if (maximal)
 			requested |= allowed;
 		if (!allowed || requested & ~allowed)
@@ -1799,8 +1827,9 @@ int smb_check_perm_dacl(struct ksmbd_conn *conn, const struct path *path,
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
@@ -1808,14 +1837,14 @@ int smb_check_perm_dacl(struct ksmbd_conn *conn, const struct path *path,
 		member = smb_sid_in_group(&ace->sid);
 		/* The grp_ masks count groups and OWNER RIGHTS only */
 		counted = member ||
-			  (is_owner && !compare_sids(&sid_owner_rights, &ace->sid));
+			  (is_owner && smb_sid_is_owner_rights(&ace->sid));
 		if (ace->flags & INHERIT_ONLY_ACE ||
 		    (compare_sids(&sid, &ace->sid) &&
 		     compare_sids(&sid_unix_NFS_mode, &ace->sid) &&
 		     compare_sids(&sid_everyone, &ace->sid) &&
 		     (!authusers ||
 		      compare_sids(&sid_authusers, &ace->sid)) &&
-		     compare_sids(&sid_owner_rights, &ace->sid) &&
+		     !smb_sid_is_owner_rights(&ace->sid) &&
 		     !member))
 			goto next_ace;
 		/* Other requests count only SIDs that match exactly */
@@ -1823,7 +1852,7 @@ int smb_check_perm_dacl(struct ksmbd_conn *conn, const struct path *path,
 		    !smb_sid_equal(&sid, &ace->sid) &&
 		    !smb_sid_equal(&sid_everyone, &ace->sid) &&
 		    !(authusers && smb_sid_equal(&sid_authusers, &ace->sid)) &&
-		    compare_sids(&sid_owner_rights, &ace->sid))
+		    !smb_sid_is_owner_rights(&ace->sid))
 			goto next_ace;
 
 		bits = le32_to_cpu(ace->access_req);
@@ -1857,16 +1886,11 @@ next_ace:
 	grp_granted &= GENERIC_ALL_FLAGS & ~grp_denied;
 	if (maximal) {
 		if (is_owner && !owner_rights)
-			access_bits |= READ_CONTROL | WRITE_DAC |
-				FILE_READ_ATTRIBUTES | DELETE;
+			access_bits |= READ_CONTROL | WRITE_DAC;
 		access_bits &= ~denied;
 		/* An object deny ACE could deny the parent's rights */
 		if (!open_max && obj_deny)
 			access_bits = 0;
-		if ((raw_daccess & FILE_GENERIC_EXECUTE_LE) &&
-		    S_ISREG(d_inode(path->dentry)->i_mode) &&
-		    (access_bits & GENERIC_READ_FLAGS) == GENERIC_READ_FLAGS)
-			access_bits |= FILE_EXECUTE;
 		granted = requested | access_bits;
 	} else if (!obj_deny) {
 		/* An explicit request takes the ordered result */
@@ -1902,7 +1926,7 @@ next_ace:
 			found = 1;
 			break;
 		}
-		if (!compare_sids(&sid_owner_rights, &ace->sid) &&
+		if (smb_sid_is_owner_rights(&ace->sid) &&
 		    !(ace->flags & INHERIT_ONLY_ACE))
 			or_ace = true;
 		if (!compare_sids(&sid_everyone, &ace->sid) ||
@@ -1925,7 +1949,8 @@ next_ace:
 		 * an object deny ACE, which ksmbd does not parse.
 		 */
 		if (!IS_ERR_OR_NULL(posix_acls) && !found && !others_ace &&
-		    !au_ace && !(strict && maximal && grp_ace && !obj_deny)) {
+		    !au_ace && !(maximal && is_owner && owner_rights) &&
+		    !(strict && maximal && grp_ace && !obj_deny)) {
 			unsigned int id = -1;
 
 			pa_entry = posix_acls->a_entries;
@@ -1955,7 +1980,8 @@ next_ace:
 					 * that they deny first in DACL order.
 					 */
 					access_bits &= ~(grp_denied &
-							 requested);
+							 (maximal ? GENERIC_ALL_FLAGS :
+							  requested));
 					posix_acl_release(posix_acls);
 					goto check_access_bits;
 				}
@@ -1986,12 +2012,24 @@ next_ace:
 			 */
 			if (!obj_deny)
 				allowed |= grp_granted;
-			if (!strict)
-				allowed |= smb_parent_derived_rights(conn, path, uid,
-								     authenticated,
-								     requested & ~allowed);
-			if (maximal)
+			if (!strict) {
+				unsigned int parent_want = requested & ~allowed;
+
+				if (parent_want &&
+				    (parent_want & (DELETE | FILE_READ_ATTRIBUTES)) ==
+				    parent_want) {
+					allowed |= smb_parent_derived_rights(conn, path,
+									     uid,
+									     authenticated,
+									     parent_want,
+									     parent_cache);
+				}
+			}
+			if (maximal) {
+				allowed = smb_maximal_access_rights(d_inode(path->dentry),
+								    raw_daccess, allowed);
 				requested |= allowed;
+			}
 			if (!allowed || requested & ~allowed) {
 				ksmbd_debug(SMB, "Can't find corresponding sid\n");
 				rc = -EACCES;
@@ -2018,8 +2056,28 @@ check_access_bits:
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
+		    (parent_want & (DELETE | FILE_READ_ATTRIBUTES)) == parent_want) {
+			access_bits |= smb_parent_derived_rights(conn, path, uid,
+								 authenticated,
+								 parent_want,
+								 parent_cache);
+		}
+	}
+	if (maximal) {
+		access_bits = smb_maximal_access_rights(d_inode(path->dentry),
+							raw_daccess, access_bits);
+		/* A POSIX ACL fallback may replace the mask built above. */
+		granted = requested | access_bits;
 	}
 
 	if (granted & ~access_bits) {
@@ -2034,6 +2092,25 @@ err_out:
 	kfree(pntsd);
 	return rc;
 }
+
+int smb_check_perm_dacl_cached(struct ksmbd_conn *conn,
+			       const struct path *path, __le32 *pdaccess,
+			       __le32 raw_daccess, int uid, bool authenticated,
+			       bool strict,
+			       struct smb_parent_rights_cache *parent_cache)
+{
+	return smb_check_perm_dacl_internal(conn, path, pdaccess, raw_daccess,
+					     uid, authenticated, strict,
+					     parent_cache);
+}
+
+int smb_check_perm_dacl(struct ksmbd_conn *conn, const struct path *path,
+			__le32 *pdaccess, __le32 raw_daccess, int uid,
+			bool authenticated, bool strict)
+{
+	return smb_check_perm_dacl_internal(conn, path, pdaccess, raw_daccess,
+					     uid, authenticated, strict, NULL);
+}
 EXPORT_SYMBOL_IF_KUNIT(smb_check_perm_dacl);
 
 int smb_check_set_sec_access(__le32 daccess, u32 addition_info)
@@ -2088,10 +2165,19 @@ void smb_filter_set_sec_info(struct smb_fattr *fattr, u32 addition_info,
 }
 EXPORT_SYMBOL_IF_KUNIT(smb_filter_set_sec_info);
 
+/*
+ * Return the rights in @want that @path gets from its parent directory:
+ * DELETE if the parent's DACL grants FILE_DELETE_CHILD, and
+ * FILE_READ_ATTRIBUTES if it grants FILE_LIST_DIRECTORY
+ * (MS-FSA 2.1.5.1.2.1). A parent with no DACL, or with one that ksmbd
+ * cannot read, gives nothing. Callers pass only rights that the request
+ * names.
+ */
 static unsigned int smb_parent_derived_rights(struct ksmbd_conn *conn,
 					      const struct path *path, int uid,
 					      bool authenticated,
-					      unsigned int want)
+					      unsigned int want,
+					      struct smb_parent_rights_cache *cache)
 {
 	struct path parent = { .mnt = path->mnt };
 	__le32 granted = FILE_MAXIMAL_ACCESS_LE;
@@ -2100,10 +2186,14 @@ static unsigned int smb_parent_derived_rights(struct ksmbd_conn *conn,
 
 	if (!(want & (DELETE | FILE_READ_ATTRIBUTES)))
 		return 0;
+	if (cache && cache->valid && cache->dentry == path->dentry &&
+	    cache->mnt == path->mnt &&
+	    cache->uid == uid && cache->authenticated == authenticated)
+		return cache->rights & want;
 
 	/* The root of the mount, or a disconnected dentry, has no parent */
 	if (path->dentry == path->mnt->mnt_root || IS_ROOT(path->dentry))
-		return 0;
+		goto cache_result;
 
 	parent.dentry = dget_parent(path->dentry);
 	/* Strict, so the parent's own parent is not consulted */
@@ -2111,11 +2201,21 @@ static unsigned int smb_parent_derived_rights(struct ksmbd_conn *conn,
 				 authenticated, true);
 	dput(parent.dentry);
 	if (rc || granted == FILE_MAXIMAL_ACCESS_LE)
-		return 0;
+		goto cache_result;
 	if (granted & FILE_DELETE_CHILD_LE)
 		rights |= DELETE;
 	if (granted & FILE_LIST_DIRECTORY_LE)
 		rights |= FILE_READ_ATTRIBUTES;
+
+cache_result:
+	if (cache) {
+		cache->dentry = path->dentry;
+		cache->mnt = path->mnt;
+		cache->uid = uid;
+		cache->authenticated = authenticated;
+		cache->rights = rights;
+		cache->valid = true;
+	}
 	return rights & want;
 }
 
@@ -2167,7 +2267,7 @@ int set_info_sec(struct ksmbd_conn *conn, struct ksmbd_tree_connect *tcon,
 	/* Preserve the fields omitted by partial security descriptor updates. */
 	if (acl_xattr && !all_fields_requested) {
 		old_pntsd_len = ksmbd_vfs_get_sd_xattr(conn, idmap,
-						       path->dentry, &old_pntsd);
+						      path->dentry, &old_pntsd);
 		if (old_pntsd_len == -ENODATA ||
 		    old_pntsd_len == -EOPNOTSUPP)
 			old_pntsd_len = 0;
diff --git a/fs/smb/server/smbacl.h b/fs/smb/server/smbacl.h
index 71e3f54..f72e741 100644
--- a/fs/smb/server/smbacl.h
+++ b/fs/smb/server/smbacl.h
@@ -50,6 +50,15 @@ struct smb_fattr {
 	struct posix_acl *cf_dacls;
 };
 
+struct smb_parent_rights_cache {
+	struct dentry *dentry;
+	struct vfsmount *mnt;
+	unsigned int rights;
+	int uid;
+	bool authenticated;
+	bool valid;
+};
+
 struct posix_ace_state {
 	u32 allow;
 	u32 deny;
@@ -99,6 +108,11 @@ int smb_inherit_dacl(struct ksmbd_conn *conn, const struct path *path,
 int smb_check_perm_dacl(struct ksmbd_conn *conn, const struct path *path,
 			__le32 *pdaccess, __le32 raw_daccess, int uid,
 			bool authenticated, bool strict);
+int smb_check_perm_dacl_cached(struct ksmbd_conn *conn,
+			       const struct path *path, __le32 *pdaccess,
+			       __le32 raw_daccess, int uid, bool authenticated,
+			       bool strict,
+			       struct smb_parent_rights_cache *parent_cache);
 int smb_check_set_sec_access(__le32 daccess, u32 addition_info);
 void smb_filter_set_sec_info(struct smb_fattr *fattr, u32 addition_info,
 			     umode_t inode_mode);
diff --git a/fs/smb/server/tests/smbacl_kunit.c b/fs/smb/server/tests/smbacl_kunit.c
index 58ef0d9..bb6d765 100644
--- a/fs/smb/server/tests/smbacl_kunit.c
+++ b/fs/smb/server/tests/smbacl_kunit.c
@@ -51,6 +51,16 @@ static const struct smb_sid test_owner_sid = {
 	{ cpu_to_le32(1), cpu_to_le32(0) }
 };
 
+/* S-1-3-4-777 shares the OWNER RIGHTS SID's sub-authority prefix. */
+static const struct smb_sid test_owner_rights_prefix_sid = {
+	1, 2, {0, 0, 0, 0, 0, 3},
+	{ cpu_to_le32(4), cpu_to_le32(777) }
+};
+
+static const struct smb_sid test_owner_rights_sid = {
+	1, 1, {0, 0, 0, 0, 0, 3}, { cpu_to_le32(4) }
+};
+
 static const struct smb_sid test_group_sid_0 = {
 	1, 2, {0, 0, 0, 0, 0, 22}, { cpu_to_le32(2), cpu_to_le32(0) }
 };
@@ -382,6 +392,57 @@ static void ksmbd_smb_filter_set_sec_info_test(struct kunit *test)
 }
 #endif
 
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
+	if (IS_ERR(file)) {
+		KUNIT_FAIL(test, "shmem_file_setup failed: %ld", PTR_ERR(file));
+		return;
+	}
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
 static void ksmbd_smb_check_perm_dacl_stale_hash_fails_closed_test(struct kunit *test)
 {
 	struct smb_ntsd *pntsd;
@@ -429,8 +490,8 @@ out:
 }
 
 #if IS_ENABLED(CONFIG_FS_POSIX_ACL)
-static int ksmbd_test_set_info_posix_acl(struct file *file,
-					 unsigned int uid)
+static int ksmbd_test_set_posix_acl_group_matches_uid(struct file *file,
+						      unsigned int uid)
 {
 	struct posix_acl *acl;
 	int rc;
@@ -525,7 +586,7 @@ static void ksmbd_set_info_sec_group_preserves_acl_test(struct kunit *test)
 	i_uid_write(file_inode(file), 0);
 	i_gid_write(file_inode(file), 0);
 
-	rc = ksmbd_test_set_info_posix_acl(file, 0);
+	rc = ksmbd_test_set_posix_acl_group_matches_uid(file, 0);
 	KUNIT_EXPECT_EQ(test, 0, rc);
 	if (rc)
 		goto out;
@@ -545,8 +606,9 @@ static void ksmbd_set_info_sec_group_preserves_acl_test(struct kunit *test)
 			i_gid_read(file_inode(file)));
 
 	stored_sd_len = ksmbd_vfs_get_sd_xattr(NULL,
-					       mnt_idmap(file->f_path.mnt),
-						 file->f_path.dentry, &stored_sd);
+						       mnt_idmap(file->f_path.mnt),
+						       file->f_path.dentry,
+						       &stored_sd);
 	KUNIT_EXPECT_GT(test, stored_sd_len, 0);
 	if (stored_sd_len <= 0)
 		goto out;
@@ -711,18 +773,206 @@ out:
 	fput(file);
 }
 
+static void ksmbd_smb_check_perm_dacl_posix_acl_maximal_test(struct kunit *test)
+{
+	struct smb_sid group_sid = {
+		1, 2, {0, 0, 0, 0, 0, 22}, { cpu_to_le32(2), 0 }
+	};
+	struct smb_ntsd *pntsd;
+	struct smb_acl *pdacl;
+	struct smb_ace *ace;
+	struct file *file;
+	__le32 daccess = FILE_MAXIMAL_ACCESS_LE;
+	kgid_t caller_gid = current_fsgid();
+	unsigned int owner_uid = from_kgid(&init_user_ns, caller_gid);
+	u16 ace_size = test_ace_size(&test_nonmatching_sid) +
+		test_ace_size(&group_sid);
+	int ntsd_size = sizeof(*pntsd) + sizeof(*pdacl) + ace_size;
+	int rc;
+
+	if (!IS_ENABLED(CONFIG_TMPFS_POSIX_ACL)) {
+		kunit_skip(test, "tmpfs POSIX ACL support is disabled");
+		return;
+	}
+	group_sid.sub_auth[1] = cpu_to_le32(owner_uid);
+	ace_size = test_ace_size(&test_nonmatching_sid) +
+		test_ace_size(&group_sid);
+	ntsd_size = sizeof(*pntsd) + sizeof(*pdacl) + ace_size;
+	pntsd = kunit_kzalloc(test, ntsd_size, GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, pntsd);
+	pntsd->revision = cpu_to_le16(SD_REVISION);
+	pntsd->type = cpu_to_le16(DACL_PRESENT);
+	pntsd->dacloffset = cpu_to_le32(sizeof(*pntsd));
+
+	pdacl = (struct smb_acl *)((char *)pntsd + sizeof(*pntsd));
+	pdacl->revision = cpu_to_le16(2);
+	pdacl->num_aces = cpu_to_le16(2);
+	pdacl->size = cpu_to_le16(sizeof(*pdacl) + ace_size);
+	ace = (struct smb_ace *)((char *)pdacl + sizeof(*pdacl));
+	fill_test_ace(ace, &test_nonmatching_sid, FILE_READ_DATA);
+	ace = (struct smb_ace *)((char *)ace + test_ace_size(&test_nonmatching_sid));
+	fill_test_ace(ace, &group_sid, FILE_READ_DATA);
+	ace->type = ACCESS_DENIED_ACE_TYPE;
+
+	file = shmem_file_setup("ksmbd-kunit-posix-acl-maximal", 0,
+				mk_vma_flags(VMA_NORESERVE_BIT));
+	if (IS_ERR(file)) {
+		KUNIT_FAIL(test, "shmem_file_setup failed: %ld", PTR_ERR(file));
+		return;
+	}
+	i_uid_write(file_inode(file), owner_uid);
+
+	rc = ksmbd_test_set_posix_acl_group_matches_uid(file, owner_uid);
+	KUNIT_EXPECT_EQ(test, 0, rc);
+	if (rc)
+		goto out;
+	rc = ksmbd_vfs_set_sd_xattr(NULL, mnt_idmap(file->f_path.mnt),
+				    &file->f_path, pntsd, ntsd_size, false);
+	KUNIT_EXPECT_EQ(test, 0, rc);
+	if (rc)
+		goto out;
+
+	rc = smb_check_perm_dacl(NULL, &file->f_path, &daccess,
+				 FILE_MAXIMAL_ACCESS_LE, owner_uid, true, false);
+	KUNIT_EXPECT_EQ(test, 0, rc);
+	if (!rc) {
+		KUNIT_EXPECT_FALSE(test, le32_to_cpu(daccess) & FILE_READ_DATA);
+		KUNIT_EXPECT_TRUE(test, le32_to_cpu(daccess) & READ_CONTROL);
+		KUNIT_EXPECT_TRUE(test, le32_to_cpu(daccess) & WRITE_DAC);
+	}
+out:
+	fput(file);
+}
+
+static void ksmbd_smb_check_perm_dacl_owner_rights_maximal_test(struct kunit *test)
+{
+	struct smb_ntsd *pntsd;
+	struct smb_acl *pdacl;
+	struct smb_ace *ace;
+	struct file *file;
+	__le32 daccess = FILE_MAXIMAL_ACCESS_LE;
+	unsigned int owner_uid = from_kgid(&init_user_ns, current_fsgid());
+	u16 ace_size = test_ace_size(&test_nonmatching_sid) +
+		test_ace_size(&test_owner_rights_sid);
+	int ntsd_size = sizeof(*pntsd) + sizeof(*pdacl) + ace_size;
+	int rc;
+
+	if (!IS_ENABLED(CONFIG_TMPFS_POSIX_ACL)) {
+		kunit_skip(test, "tmpfs POSIX ACL support is disabled");
+		return;
+	}
+	pntsd = kunit_kzalloc(test, ntsd_size, GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, pntsd);
+	pntsd->revision = cpu_to_le16(SD_REVISION);
+	pntsd->type = cpu_to_le16(DACL_PRESENT);
+	pntsd->dacloffset = cpu_to_le32(sizeof(*pntsd));
+
+	pdacl = (struct smb_acl *)((char *)pntsd + sizeof(*pntsd));
+	pdacl->revision = cpu_to_le16(2);
+	pdacl->num_aces = cpu_to_le16(2);
+	pdacl->size = cpu_to_le16(sizeof(*pdacl) + ace_size);
+	ace = (struct smb_ace *)((char *)pdacl + sizeof(*pdacl));
+	fill_test_ace(ace, &test_nonmatching_sid, FILE_READ_DATA);
+	ace = (struct smb_ace *)((char *)ace + test_ace_size(&test_nonmatching_sid));
+	fill_test_ace(ace, &test_owner_rights_sid, READ_CONTROL);
+
+	file = shmem_file_setup("ksmbd-kunit-owner-rights-maximal", 0,
+				mk_vma_flags(VMA_NORESERVE_BIT));
+	if (IS_ERR(file)) {
+		KUNIT_FAIL(test, "shmem_file_setup failed: %ld", PTR_ERR(file));
+		return;
+	}
+	i_uid_write(file_inode(file), owner_uid);
+	rc = ksmbd_test_set_posix_acl_group_matches_uid(file, owner_uid);
+	KUNIT_EXPECT_EQ(test, 0, rc);
+	if (rc)
+		goto out;
+	rc = ksmbd_vfs_set_sd_xattr(NULL, mnt_idmap(file->f_path.mnt),
+				    &file->f_path, pntsd, ntsd_size, false);
+	KUNIT_EXPECT_EQ(test, 0, rc);
+	if (rc)
+		goto out;
+
+	rc = smb_check_perm_dacl(NULL, &file->f_path, &daccess,
+				 FILE_MAXIMAL_ACCESS_LE, owner_uid, true, false);
+	KUNIT_EXPECT_EQ(test, 0, rc);
+	if (!rc) {
+		KUNIT_EXPECT_TRUE(test, le32_to_cpu(daccess) & READ_CONTROL);
+		KUNIT_EXPECT_FALSE(test, le32_to_cpu(daccess) & FILE_READ_DATA);
+		KUNIT_EXPECT_FALSE(test, le32_to_cpu(daccess) & WRITE_DAC);
+	}
+out:
+	fput(file);
+}
 #endif
 
+static void ksmbd_smb_check_perm_dacl_owner_maximal_test(struct kunit *test)
+{
+	struct smb_ntsd *pntsd;
+	struct smb_acl *pdacl;
+	struct smb_ace *ace;
+	struct file *file;
+	__le32 daccess = FILE_MAXIMAL_ACCESS_LE;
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
+	if (IS_ERR(file)) {
+		KUNIT_FAIL(test, "shmem_file_setup failed: %ld", PTR_ERR(file));
+		return;
+	}
+	i_uid_write(file_inode(file), owner_uid);
+
+	rc = ksmbd_vfs_set_sd_xattr(NULL, mnt_idmap(file->f_path.mnt),
+				    &file->f_path, pntsd, ntsd_size, false);
+	KUNIT_EXPECT_EQ(test, 0, rc);
+	if (rc)
+		goto out;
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
+out:
+	fput(file);
+}
+
 static struct kunit_case ksmbd_smbacl_test_cases[] = {
 	KUNIT_CASE(ksmbd_dacl_walk_must_stop_at_declared_size),
 	KUNIT_CASE(ksmbd_smb_check_perm_dacl_boundary_test),
 	KUNIT_CASE(ksmbd_smb_check_perm_dacl_maximal_boundary_test),
+	KUNIT_CASE(ksmbd_smb_check_perm_dacl_owner_rights_prefix_test),
 	KUNIT_CASE(ksmbd_smb_check_perm_dacl_stale_hash_fails_closed_test),
 #if IS_ENABLED(CONFIG_FS_POSIX_ACL)
 	KUNIT_CASE(ksmbd_set_info_sec_group_preserves_acl_test),
 	KUNIT_CASE(ksmbd_set_info_sec_dacl_preserves_sids_test),
+	KUNIT_CASE(ksmbd_smb_check_perm_dacl_posix_acl_maximal_test),
+	KUNIT_CASE(ksmbd_smb_check_perm_dacl_owner_rights_maximal_test),
 	KUNIT_CASE(ksmbd_smb_filter_set_sec_info_test),
 #endif
+	KUNIT_CASE(ksmbd_smb_check_perm_dacl_owner_maximal_test),
 	KUNIT_CASE(ksmbd_smb_check_set_sec_access_test),
 	{}
 };

