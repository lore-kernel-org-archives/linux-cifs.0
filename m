Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798369669;
	b=5WlmHy0c6kY140qmjB08Jc2s8QZ2eIUOa/XS9CfjgrzTwxFgXcsd9/GsFoKL8QZ/TY8f
	 mWfmS8aTMb6hfcQcavRDUchcyw5XsOBNtdchLEqIRdBifqEvYSVYhrgYg/PETC4idry6J
	 kMw260nvuDtX/8RqJJF5NX/B4TKkmMPwJLpeF7Ge8cr11npG4kgHAHSmp7u67Jg0jw7N6
	 RDxgjjwaNTvToUE6qdKhpiBNKM5/23uUoWrCHPBxNhL/u1lZgIDKOZXMkBj9qDB/SUNFf
	 6IYaIODX2My0aLfjtcpp67DYI3PsKzTFBNaoLEFFHXRYYWSVdPKX0xffgNySNfQ8ZvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798369669;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=zQadWqMBJBbeAyTCxg1JIInoHaP/SyTZ7WZKTzBcfZo=;
	b=zfFSvia9qYZbNeBPsNQjobAlbXEl6Eg/CsonIyK+w/3mET1HU7l5NZrq4nn5rZKULJyg
	 3rRoEYdj82zpqw7f5u2nyBMnacWEa8zJh8kRa+xpL/JTsUwzlPJhkMCqHHeVXx0Q9AFhp
	 BjU3Krss3XyHKLBJjE/GCutNpgjl1Y2iV5UC0KKKexZRxdivxv2BJ5kkBcl2+2f5EasFx
	 cSsHR36kMlrsTN3V/lFCTCZGIZfEW14iFLV7AbtpVOQJ7FyCKCwOAT2Tl0Oz1QMRKcXBs
	 ENMqn3LyhaoQQFQ0//YS8Yx41xdz0q/XoEaQ/wxJa2r9Q4jIml5wahWgAuHssCBV7Zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IwcA5yB0;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC722606A31F
	for <linux-cifs@vger.kernel.org>; Sun, 27 Dec 2026 11:07:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC722606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IwcA5yB0
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4ef523ef9aeso4105115f8f.1
        for <linux-cifs@vger.kernel.org>; Sun, 27 Dec 2026 03:07:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798369667; x=1798974467; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=zQadWqMBJBbeAyTCxg1JIInoHaP/SyTZ7WZKTzBcfZo=;
        b=IwcA5yB0NA/8+ScPqL7fg7vJSELOWFn0XBaRYoWKigKvIoO86p6Pp+LmshRNfebpbQ
         XgFFIz74Czrol6fPwbOYHIPokIRNzTzNDJXZkRR3p1VfoGH4W+y52vDAQpyF5tFh6MKZ
         Cs4ohwg0rCtj3ktzs85jwIuFKp+sidKEsljUiJPqTX9lDoT5oZx1+aVJnlbe+jtn4KsD
         XpFhiTm5shCQnMIfrFInAskHXeNlxNMjokaamG6NmPOclUMZxl5V63ye0hJTJz5b2c3j
         MTb2yt/25hfT++8YsVB/TohIATKL7VxyHPTSUD9C2gC3bSE0v8Pk1UYVW1vURLsQdOvs
         N8CQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798369667; x=1798974467;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zQadWqMBJBbeAyTCxg1JIInoHaP/SyTZ7WZKTzBcfZo=;
        b=k56LATb9d1W+z5KK8azxNvVRMUuII09GgQq6hIOqrQlEMvnQtiOq0atmA7y5c79rDk
         FJrTYXmI21BmwXKlbuTchET8ejJHkKnt7VZyXUQBwxtl7DKv7dwkLTv3w3zqCSFaZSSz
         vJDKiwm5fhkwp6mSkwiBfscutSnJJdw4tLTqwoes5mhdrwV+foCU82oH9mLOi8my95h3
         kQYAdKStg3XcfngwYXS9fOgvwaB2pq8JnNdLT/5D4F5Z+KkOBUx5UtYOs04QTzxLd8xl
         5bFnzDG/p5QBpQ1M3CZfVM6vHu36HQEN5yUbWbanp58oKu11QVJ131q+yQlkf94bEAI/
         HA3Q==
X-Forwarded-Encrypted: i=1; AL+hErEke8xF1crTUPmfTI/LjshT9vknN419amD2QZZlNeqGjhnYi0L2bymGZltXsK+oWJInzQd5TMl/hXaF@vger.kernel.org
X-Gm-Message-State: AB4q+uGkXfrvZ1qtc53ZQtx2bqIc/ZoLcDlmqOvDaEfHQLbJ1mGhB25y
	w6c5pZOkGt0m3Tg4cIjd+t/AHkx6hr/HsRh3vpISowDXmWI6BkGju4/S
X-Gm-Gg: AZFdTZeJ5VVbMBfcPb3yYqYJGDJg4JJ/KHg1IIVdAUlOWJRXMbR9BqHiRNiNRtkumqW
	x1bNCPxlyS4DVN0wuaO0ksYVixcE/aKp6VGMfxS/nhkSlRe9Q/5+C43QbJhRGG/8npJtgB7ZUVR
	w45B30eEBhXFKwSFTio93bQqP756WeT9Wt3PeZJmj9aAQ8juSxM7GwGoxB7ai6+vRky7qSPFzum
	g645FW8lNfLtrnPSfRTQJ9eaX7y46yVRqfn7yNEMs5JKa4p7BkKT9mArGjV9Btwc9/Xes9gnUb6
	l5bWxmFl0PnzNjdeU1VkeQ2c12Aeq6M+q86wgOIMYs1WV7SdpdN4k2xSqxNP37+OAR1im4ZQtMh
	U8hOFvYuz9w9VU0lBCyNPpqK3rXueStt3dsNJMi4pDdaLtu2qUVGCO5LCtQNz+Z1mYKpguGkmYl
	b8kJNkmLdr920xy0zPX0dv9/el4QBuz/c+RKtl51d2H3GpKMRd9IZL73wBU/E4xNgVS4c+FMps4
	UNzY/J1EXkDzwoX/F8ITJSHQEW7VGWko/w5KwR0VAtLejw63ymoKwmNfV0NgQxRYuuEzSSMuayB
	QIgKIfNqS+cndhZzHXTEnuuMV+LbqE/bqmrKZKilcuMEynTqQfz/85V+28ur3MRqDfWMPdxdTp1
	+I88ZjWhobgJq+CkQaiOQAPQgC8SOdwsSoVAH6Eb/XUN4bpv4UPymQ01DjkYcYoco
X-Received: by 2002:a05:600c:1987:b0:4bd:ccad:aecb with SMTP id 5b1f17b1804b1-4bdcf8c7071mr286440835e9.12.1798369666724;
        Sun, 27 Dec 2026 03:07:46 -0800 (PST)
Received: from localhost.localdomain ([2a02:587:9814:0:e5cc:6901:e77a:a1a7])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f74adsm616993865e9.14.2026.12.27.03.07.45
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 27 Dec 2026 03:07:46 -0800 (PST)
From: Michail Andreas Michalopoulos <mike.michalo@gmail.com>
To: linkinjeon@kernel.org
Cc: senozhatsky@chromium.org,
	tom@talpey.com,
	chenxiaosong@chenxiaosong.com,
	linux-cifs@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v5 1/2] ksmbd: do not turn the ACL mask into group permissions
Date: Sun, 27 Dec 2026 13:07:41 +0200
Message-ID: <20261227110742.78810-1-mike.michalo@gmail.com>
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

If a file has a POSIX ACL, the group bits of i_mode are the ACL mask, not
the permissions of the owning group. set_info_sec() removes the old ACL
and then sets the old i_mode again. If no new ACL is in place by then,
the mask becomes the permissions of the owning group.

This happens when the DACL gives no POSIX ACL, e.g. if it only has an ACE
for Everyone. It also happens when a client sets a DACL with an ACE for
the group and sends no group SID with it. The new ACL then has an
ACL_GROUP entry without a valid gid, so set_posix_acl() refuses it. On a
file with "group::---" and "mask::rwx", even "allow group: Read" then lets
the group read and write the file.

It happens as well when notify_change() fails after the old ACL is gone,
e.g. because the SD has an owner that the user may not set, and when two
clients set an SD on the same file at the same time.

Set the mode first, with the permissions that the owning group had, and
remove the old ACL only after that. Do all steps under one inode lock.
Use the group of the file if there is no group SID.

The ACL can also have an ACL_GROUP entry for the same group. Members of the
group get access if either entry gives it, so use the bits of both.
Otherwise they would lose access together with the old ACL. If the SD
changes the group, the entry for the new group counts.

ksmbd_vfs_remove_acl_xattrs() takes the inode lock itself. Use
set_posix_acl() to remove the ACLs instead, and remove the function, as
it has no other caller.

This skips the hooks of vfs_remove_acl(). SELinux and Smack make the same
check in notify_change(), which now runs just before. nfsd also calls
set_posix_acl() directly. vfs_remove_acl() also waited until an NFS client
had returned its delegation, so do that for notify_change() now.

Fixes: e2f34481b24d ("cifsd: add server-side procedures for SMB3")
Cc: stable@vger.kernel.org
Signed-off-by: Michail Andreas Michalopoulos <mike.michalo@gmail.com>
---
v5:
- Wait for NFS delegations. v4 returned an error to the client instead.
- If the ACL has an ACL_GROUP entry for the group of the file, count it too.
  Without it, members of the group could lose access. (Namjae)
- Compute the new mode under the inode lock.
- Move cf_group_mode to 2/2, which is the only user.
- Commit message: mention the hooks of vfs_remove_acl().

v4, from the Sashiko review of v3:
- Set the mode before the old ACL is removed, so that an error cannot
  leave the mask as the permissions of the group.
- Hold the inode lock from reading the old ACL to setting the new one.
- Return an error if the old ACL cannot be removed.

v3, all from the Sashiko review of v2:
- Fix the build without CONFIG_FS_POSIX_ACL.
- Use vfs_get_acl(), so that it also works on filesystems that only have
  ->get_acl().
- If the ACL cannot be read, fail the request instead of removing the
  permissions of the group.

v2:
- New patch, for a problem found while checking the Sashiko review of v1.
 fs/smb/server/smbacl.c | 162 ++++++++++++++++++++++++++++++++++-------
 fs/smb/server/vfs.c    |  40 ----------
 fs/smb/server/vfs.h    |   2 -
 3 files changed, 135 insertions(+), 69 deletions(-)

diff --git a/fs/smb/server/smbacl.c b/fs/smb/server/smbacl.c
index 75ad9a6148f..78ccfc48e62 100644
--- a/fs/smb/server/smbacl.c
+++ b/fs/smb/server/smbacl.c
@@ -7,6 +7,7 @@
  */
 
 #include <linux/cleanup.h>
+#include <linux/filelock.h>
 #include <linux/fs.h>
 #include <linux/dcache.h>
 #include <kunit/visibility.h>
@@ -804,6 +805,42 @@ static void set_mode_dacl(const struct mnt_idmap *idmap,
 	sd->num_aces = num_aces;
 }
 
+/*
+ * The permission bits that members of the group @gid have on the file through
+ * that group. @gid is the group that the file is going to have, or INVALID_GID
+ * if it does not change. With a POSIX ACL, the group bits of i_mode are the
+ * mask. A member gets what the entry of the owning group or an ACL_GROUP entry
+ * for the same group gives, limited by the mask. The caller holds the inode
+ * lock, so that i_mode and the ACL belong together.
+ */
+static int get_group_mode(const struct mnt_idmap *idmap,
+			  const struct path *path, kgid_t gid, umode_t *mode)
+{
+	struct inode *inode = d_inode(path->dentry);
+	struct posix_acl_entry *pa, *pe;
+	struct posix_acl *acl;
+	umode_t perm = 0;
+
+	*mode = inode->i_mode & 0070;
+	acl = vfs_get_acl(idmap, path->dentry, XATTR_NAME_POSIX_ACL_ACCESS);
+	if (IS_ERR(acl)) {
+		if (acl == ERR_PTR(-ENODATA) || acl == ERR_PTR(-EOPNOTSUPP))
+			return 0;
+		return PTR_ERR(acl);
+	}
+
+	if (!gid_valid(gid))
+		gid = inode->i_gid;
+	FOREACH_ACL_ENTRY(pa, acl, pe) {
+		if (pa->e_tag == ACL_GROUP_OBJ ||
+		    (pa->e_tag == ACL_GROUP && gid_eq(pa->e_gid, gid)))
+			perm |= pa->e_perm;
+	}
+	*mode &= perm << 3;
+	posix_acl_release(acl);
+	return 0;
+}
+
 /* Convert CIFS ACL to POSIX form */
 int parse_sec_desc(const struct mnt_idmap *idmap, struct smb_ntsd *pntsd,
 		   int acl_len, struct smb_fattr *fattr, struct ksmbd_sd **psd,
@@ -1490,6 +1527,75 @@ static unsigned int smb_parent_derived_rights(struct ksmbd_conn *conn,
 	return rights & want;
 }
 
+/* Name the file's group in the ACL_GROUP entry that has no gid yet */
+static void set_acl_group(struct posix_acl *acl, kgid_t gid)
+{
+	struct posix_acl_entry *pa, *pe;
+
+	FOREACH_ACL_ENTRY(pa, acl, pe) {
+		if (pa->e_tag == ACL_GROUP && !gid_valid(pa->e_gid))
+			pa->e_gid = gid;
+	}
+}
+
+static int remove_posix_acl(const struct mnt_idmap *idmap,
+			    struct dentry *dentry, int type)
+{
+	int rc = set_posix_acl(idmap, dentry, type, NULL);
+
+	return rc == -ENODATA || rc == -EOPNOTSUPP ? 0 : rc;
+}
+
+/*
+ * Remove the POSIX ACLs and set those from the SD, if it has any. An ACL that
+ * cannot be set is not an error. The caller holds the inode lock.
+ */
+static int replace_posix_acls(const struct mnt_idmap *idmap,
+			      const struct path *path, struct smb_fattr *fattr,
+			      umode_t mode)
+{
+	struct dentry *dentry = path->dentry;
+	struct inode *inode = d_inode(dentry);
+	struct iattr attr = {
+		.ia_valid = ATTR_MODE | ATTR_CTIME,
+		.ia_mode = mode,
+	};
+	int rc;
+
+	if (!IS_ENABLED(CONFIG_FS_POSIX_ACL))
+		return 0;
+
+	rc = remove_posix_acl(idmap, dentry, ACL_TYPE_ACCESS);
+	if (!rc && S_ISDIR(inode->i_mode))
+		rc = remove_posix_acl(idmap, dentry, ACL_TYPE_DEFAULT);
+	if (rc || !fattr->cf_dacls)
+		return rc;
+
+	/* An SD without a group SID does not change the group */
+	set_acl_group(fattr->cf_acls, inode->i_gid);
+	set_acl_group(fattr->cf_dacls, inode->i_gid);
+
+	if (S_ISDIR(inode->i_mode)) {
+		rc = set_posix_acl(idmap, dentry, ACL_TYPE_DEFAULT,
+				   fattr->cf_dacls);
+		if (rc)
+			ksmbd_debug(SMB,
+				    "Set posix acl(ACL_TYPE_DEFAULT) failed, rc : %d\n",
+				    rc);
+	}
+
+	rc = set_posix_acl(idmap, dentry, ACL_TYPE_ACCESS, fattr->cf_acls);
+	if (rc) {
+		ksmbd_debug(SMB,
+			    "Set posix acl(ACL_TYPE_ACCESS) failed, rc : %d\n",
+			    rc);
+		return 0;
+	}
+
+	/* With the new ACL, the group bits of the mode are its mask */
+	return notify_change(idmap, dentry, &attr, NULL);
+}
+
 int set_info_sec(struct ksmbd_conn *conn, struct ksmbd_tree_connect *tcon,
 		 const struct path *path, struct smb_ntsd *pntsd, int ntsd_len,
 		 bool type_check, bool posix_open,
@@ -1503,7 +1609,10 @@ int set_info_sec(struct ksmbd_conn *conn, struct ksmbd_tree_connect *tcon,
 	struct smb_fattr fattr = {{0}};
 	struct inode *inode = d_inode(path->dentry);
 	const struct mnt_idmap *idmap = mnt_idmap(path->mnt);
+	struct delegated_inode delegated_inode = { };
 	struct iattr newattrs;
+	umode_t mode, group_mode;
+	unsigned int ia_valid;
 
 	fattr.cf_uid = INVALID_UID;
 	fattr.cf_gid = INVALID_GID;
@@ -1583,40 +1692,39 @@ int set_info_sec(struct ksmbd_conn *conn, struct ksmbd_tree_connect *tcon,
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
+	ia_valid = newattrs.ia_valid | ATTR_MODE;
 
-	ksmbd_vfs_remove_acl_xattrs(idmap, path);
 	rc = mnt_want_write(path->mnt);
 	if (rc)
 		goto out;
 
-	/* Update posix acls */
-	if (IS_ENABLED(CONFIG_FS_POSIX_ACL) && fattr.cf_dacls) {
-		rc = set_posix_acl(idmap, path->dentry,
-				   ACL_TYPE_ACCESS, fattr.cf_acls);
-		if (rc < 0)
-			ksmbd_debug(SMB,
-				    "Set posix acl(ACL_TYPE_ACCESS) failed, rc : %d\n",
-				    rc);
-		if (S_ISDIR(inode->i_mode) && fattr.cf_dacls) {
-			rc = set_posix_acl(idmap, path->dentry,
-					   ACL_TYPE_DEFAULT, fattr.cf_dacls);
-			if (rc)
-				ksmbd_debug(SMB,
-					    "Set posix acl(ACL_TYPE_DEFAULT) failed, rc : %d\n",
-					    rc);
-		}
-	}
-
+	/*
+	 * Take the mask out of i_mode before the old ACL is removed. After
+	 * that, it would be the permissions of the owning group. The lock is
+	 * held until the new ACL is in place.
+	 */
+retry_deleg:
 	inode_lock(inode);
-	rc = notify_change(idmap, path->dentry, &newattrs, NULL);
+	newattrs.ia_valid = ia_valid;
+	if (fattr.cf_posix_mode) {
+		mode = (inode->i_mode & ~07777) | (fattr.cf_mode & 07777);
+		newattrs.ia_mode = mode;
+	} else {
+		mode = (inode->i_mode & ~0777) | (fattr.cf_mode & 0777);
+		rc = get_group_mode(idmap, path, fattr.cf_gid, &group_mode);
+		newattrs.ia_mode = (mode & ~0070) | group_mode;
+	}
+	if (!rc)
+		rc = notify_change(idmap, path->dentry, &newattrs,
+				   &delegated_inode);
+	if (!rc)
+		rc = replace_posix_acls(idmap, path, &fattr, mode);
 	inode_unlock(inode);
+	if (is_delegated(&delegated_inode)) {
+		rc = break_deleg_wait(&delegated_inode);
+		if (!rc)
+			goto retry_deleg;
+	}
 	mnt_drop_write(path->mnt);
 	if (rc)
 		goto out;
diff --git a/fs/smb/server/vfs.c b/fs/smb/server/vfs.c
index f630c459a1d..edf272e97ac 100644
--- a/fs/smb/server/vfs.c
+++ b/fs/smb/server/vfs.c
@@ -1596,46 +1596,6 @@ struct dentry *ksmbd_vfs_kern_path_create(struct ksmbd_work *work,
 	return dent;
 }
 
-int ksmbd_vfs_remove_acl_xattrs(const struct mnt_idmap *idmap,
-				const struct path *path)
-{
-	char *name, *xattr_list = NULL;
-	ssize_t xattr_list_len;
-	int err = 0;
-
-	xattr_list_len = ksmbd_vfs_listxattr(path->dentry, &xattr_list);
-	if (xattr_list_len < 0) {
-		goto out;
-	} else if (!xattr_list_len) {
-		ksmbd_debug(SMB, "empty xattr in the file\n");
-		goto out;
-	}
-
-	err = mnt_want_write(path->mnt);
-	if (err)
-		goto out;
-
-	for (name = xattr_list; name - xattr_list < xattr_list_len;
-	     name += strlen(name) + 1) {
-		ksmbd_debug(SMB, "%s, len %zd\n", name, strlen(name));
-
-		if (!strncmp(name, XATTR_NAME_POSIX_ACL_ACCESS,
-			     sizeof(XATTR_NAME_POSIX_ACL_ACCESS) - 1) ||
-		    !strncmp(name, XATTR_NAME_POSIX_ACL_DEFAULT,
-			     sizeof(XATTR_NAME_POSIX_ACL_DEFAULT) - 1)) {
-			err = vfs_remove_acl(idmap, path->dentry, name);
-			if (err)
-				ksmbd_debug(SMB,
-					    "remove acl xattr failed : %s\n", name);
-		}
-	}
-	mnt_drop_write(path->mnt);
-
-out:
-	kvfree(xattr_list);
-	return err;
-}
-
 int ksmbd_vfs_remove_sd_xattrs(const struct mnt_idmap *idmap, const struct path *path)
 {
 	char *name, *xattr_list = NULL;
diff --git a/fs/smb/server/vfs.h b/fs/smb/server/vfs.h
index 7d522aa6578..fad0a33399a 100644
--- a/fs/smb/server/vfs.h
+++ b/fs/smb/server/vfs.h
@@ -157,8 +157,6 @@ int ksmbd_vfs_fill_dentry_attrs(struct ksmbd_work *work,
 				struct ksmbd_kstat *ksmbd_kstat);
 void ksmbd_vfs_posix_lock_wait(struct file_lock *flock);
 void ksmbd_vfs_posix_lock_unblock(struct file_lock *flock);
-int ksmbd_vfs_remove_acl_xattrs(const struct mnt_idmap *idmap,
-				const struct path *path);
 int ksmbd_vfs_remove_sd_xattrs(const struct mnt_idmap *idmap, const struct path *path);
 int ksmbd_vfs_set_sd_xattr(struct ksmbd_conn *conn,
 			   const struct mnt_idmap *idmap,
