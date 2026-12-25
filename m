Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798235528;
	b=Qz/an5QVzMjBvzeGEq4tjruLMdPo1bhZcsfy3kBlodS5rd+HUFX2ZvgwfSrbKQt8nGJV
	 Q2AP4b6Z+kZQDgOeHXRqm0J5LkIqEwWe7iB0pn4z425YLmipDz96vVXWt9XWIY97zpqPf
	 KyZxfQsSVq4KL4G4KncR53QdHCUDwD1nAmc5hf745Wwp62Zs2eR+4A8urN89TCWk7e+UJ
	 jTyDsVNvDvZmzCjZrMouJ/A9cWhm0MlgvDD/uhUL4LPFLQnx6l9eYFjYJJAXsBXI8cnr5
	 MJR8wLt95t9Zd8KFUvakzZPk5pXLO+gKstWnaCtW2V659T3IDxzk9MI+xrQmI73lKAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798235528;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=PN44CQf2BeUcW1NQoBAU5BVe+g9zUBVnsEZl2WpkomY=;
	b=jtszfE7jmB3nJvX5pErmuR1wWN/EtS62x9UXm/v/WukrLa9HGCCsf7NrMnfNp+hayeHm
	 akrqjXEw/onnc+nA+b1NsWuyIIKAXsFphNudBlo5EaQDkA/NHy1UwK8KMdSGrgdInDZIB
	 ZYjOEsjxfQvKMah277WUj4/lPnsKPrK4qvgq+SBHCyIf1A2IIgxaqA9kvkubl7bAcNGcO
	 3nDM9J58r+GA+hxXJaFwbHpjAX6Jqu+s9R2KjPwolIaF67REFGupoTbZifImYltmtTYgf
	 1T8ICbsoWQ+rU5hDKkyDdz40sACUSIOWR6dtOhUquIVsBjHrWU25eN3fg9fzH0OqHNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jp4L45gf;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82D2C606A322
	for <linux-cifs@vger.kernel.org>; Fri, 25 Dec 2026 21:52:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82D2C606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jp4L45gf
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bdd1aca78bso23351035e9.3
        for <linux-cifs@vger.kernel.org>; Fri, 25 Dec 2026 13:52:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798235527; x=1798840327; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=PN44CQf2BeUcW1NQoBAU5BVe+g9zUBVnsEZl2WpkomY=;
        b=jp4L45gfMr9nVbG35ArY9OBMkcmBUSv72OH0WhJaKB9B0l0PkdJaiKblg0eF0DGbEr
         3tbWdJI19qelU1L3jMJB0YRyXGoNqX1v64SHVlgTI+DbcSD3f9TpnxluDWFggrwvAV17
         qcf0LP7zp3ve5O3k/rcJsD82LJoXlhVUTx9wfAp0W6SI92E0airLiihcRxktkAqcGlW9
         UCIgmMrgYU4lWh/HkLtNUNmQfiFlQq/CAnb/VtH6sW8w6YBZ/KOxGl7bjgR4pg6l7ABe
         hRokmFdLwz43Rq/UpW+6eyq76a0pM+WuQs6KJVhEBfpc1GgfLSLvoprMEOrA02lfE+aI
         UmBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798235527; x=1798840327;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PN44CQf2BeUcW1NQoBAU5BVe+g9zUBVnsEZl2WpkomY=;
        b=z0KMF9NABkbJkDRaV2iKxusqk9KjElGc7VUgEEzWiEhwLuap7zRxQhFBI2rDqJ64ny
         +6iRUQqDoimr4ZfhikOKqTrwpX2p8W2A464bZjIwfD1OMuakVc1R+iz8IuRTqSbh8v+N
         v8AzSp/ziB/mZtqtw6zrwsIDDK1X5CBn5ZH6Zcd3xk8uL3XSr6CdAcyyopwdi/MK7uZ2
         C7W+aHYUGnDQH1+p+8inp+pMoNuV8rTsCka253E8P1V+cTDFjfoxsix84hZJZ7Jj22ky
         /UggqTL2xKeWIElGjtlMJt8Hs9ifaydUr2qDHFnTW31k+bLm75emrMgDnyjXEbu454Td
         rPCA==
X-Forwarded-Encrypted: i=1; AL+hErHqdEQGGDEM1wV0BaalXYoIkDEwSOBemv6GAVdHvJ9ncVTfZR3P9leoiuB6Xf4DLDtSZRMOKYQbG6Z4@vger.kernel.org
X-Gm-Message-State: AB4q+uH/ON7mfQduYTbc8eqH5BtCu51G1qogRLEvicQHGrUh2HvxM62w
	B4fHkeWAmI2kyDkDwK71VyF3dbvrAo0Kc2WAZiBFO8FsUQk8+qK49QuO57SLy6kN
X-Gm-Gg: AZFdTZcXYUaWcudbOa6jHqGaJP/jZTXGuj7Mn4G1WAj1Po1Y+95lO1RBzPvYKqUhw7b
	omZeHO0R5DlnowgJLUdHQFRM1zqcFybufnuI6piYQSEGvBpMuDRAmL/9xr1nTm9tMWyWFcIs9WU
	r1bPm1G/qfUVcMxitUGtuIVKQZM2mfjBsNGjf0jSy7txyva8Q4gBLtl9T0PVXXISV/7YIXXYIph
	VPBFaFvB+8GvEFDX9HAEc+ARJtcEbCwMOIu2QhxgXhcLjQ5znB603RI5pxswYjdV4lrF9yRXRRU
	fSetX1rAAsqpnzoHpYyUnnoixleeoeJFapcn0BzJC/5Q1/GddasbJoZ1KLYI4DirMrN1JRuvi4P
	F0PGhCywpmwKk9s+MGOSF4gcxMvDCl44hE4dAhnO9i1sLIUVBOA7SmdgddWkiRXfQGHO6mntDhJ
	tHyyJymEvqTebhCOB8Ir0e5LgqhPBTxIfcxyWDhRtIC2ny/QjYNRnoAa1l3zKMXX5dilZyCZPyy
	rREu83021/Kk5rz0twWNbTlfEC9egWq9eDr9Tc+aQ6K7RjtIGPLlWneUx7ksOf0rq8qeA7KJ/tD
	ZGJ3nje/Bv6hbr+thJbZ4SMIm7qZa22EA20NFeE3I9SsRcu0aHTclvJPsNG87biA+pbYJy9pdph
	a7AntQUKpakq6bNQWuMqZUaCZ6LItK/XtpbSfSlli+wZcdF0=
X-Received: by 2002:a05:600c:c096:b0:4bd:c6db:18ab with SMTP id 5b1f17b1804b1-4bdcf8c0893mr175752995e9.14.1798235526644;
        Fri, 25 Dec 2026 13:52:06 -0800 (PST)
Received: from localhost.localdomain ([2a02:587:9813:fd00:d0ca:e4ae:eed6:ebb9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2f96d9sm665303195e9.8.2026.12.25.13.52.05
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 25 Dec 2026 13:52:06 -0800 (PST)
From: Michail Andreas Michalopoulos <mike.michalo@gmail.com>
To: linkinjeon@kernel.org
Cc: senozhatsky@chromium.org,
	tom@talpey.com,
	chenxiaosong@chenxiaosong.com,
	linux-cifs@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v3 1/2] ksmbd: do not turn the ACL mask into group permissions
Date: Fri, 25 Dec 2026 23:52:01 +0200
Message-ID: <20261225215202.73604-1-mike.michalo@gmail.com>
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

This happens when a client sets a DACL with an ACE for the group and
sends no group SID with it. The new ACL then has an ACL_GROUP entry
without a valid gid, so set_posix_acl() refuses it. On a file with
"group::---" and "mask::rwx", even "allow group: Read" then lets the
group read and write the file.

Use the group of the file if there is no group SID. If no new ACL was
set, use the permissions that the owning group had.

Fixes: e2f34481b24d ("cifsd: add server-side procedures for SMB3")
Cc: stable@vger.kernel.org
Signed-off-by: Michail Andreas Michalopoulos <mike.michalo@gmail.com>
---
v3, all from the Sashiko review of v2:
- Fix the build without CONFIG_FS_POSIX_ACL.
- Use vfs_get_acl(), so that it also works on filesystems that only have
  ->get_acl().
- If the ACL cannot be read, fail the request instead of removing the
  permissions of the group.
- Read i_mode and the ACL under the inode lock, and i_gid only once.

v2:
- New patch, for a problem found while checking the Sashiko review of v1.

 fs/smb/server/smbacl.c | 58 +++++++++++++++++++++++++++++++++++++++++-
 fs/smb/server/smbacl.h |  1 +
 2 files changed, 58 insertions(+), 1 deletion(-)

diff --git a/fs/smb/server/smbacl.c b/fs/smb/server/smbacl.c
index 75ad9a6148f..384da7d2519 100644
--- a/fs/smb/server/smbacl.c
+++ b/fs/smb/server/smbacl.c
@@ -1490,6 +1490,47 @@ static unsigned int smb_parent_derived_rights(struct ksmbd_conn *conn,
 	return rights & want;
 }
 
+/*
+ * The permission bits of the owning group. With a POSIX ACL, the group bits of
+ * i_mode are the mask, which can have more bits than the group's own entry.
+ */
+static int get_group_mode(const struct mnt_idmap *idmap,
+			  const struct path *path, umode_t *mode)
+{
+	struct inode *inode = d_inode(path->dentry);
+	struct posix_acl_entry *pa, *pe;
+	struct posix_acl *acl;
+
+	/* i_mode and the ACL have to belong together */
+	inode_lock_shared(inode);
+	*mode = inode->i_mode & 0070;
+	acl = vfs_get_acl(idmap, path->dentry, XATTR_NAME_POSIX_ACL_ACCESS);
+	inode_unlock_shared(inode);
+	if (IS_ERR(acl)) {
+		if (acl == ERR_PTR(-ENODATA) || acl == ERR_PTR(-EOPNOTSUPP))
+			return 0;
+		return PTR_ERR(acl);
+	}
+
+	FOREACH_ACL_ENTRY(pa, acl, pe) {
+		if (pa->e_tag == ACL_GROUP_OBJ)
+			*mode &= pa->e_perm << 3;
+	}
+	posix_acl_release(acl);
+	return 0;
+}
+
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
 int set_info_sec(struct ksmbd_conn *conn, struct ksmbd_tree_connect *tcon,
 		 const struct path *path, struct smb_ntsd *pntsd, int ntsd_len,
 		 bool type_check, bool posix_open,
@@ -1499,7 +1540,7 @@ int set_info_sec(struct ksmbd_conn *conn, struct ksmbd_tree_connect *tcon,
 	struct ksmbd_sd *sd = NULL;
 	size_t store_len;
 	u8 *store = NULL;
-	bool store_sd;
+	bool store_sd, acl_set = false;
 	struct smb_fattr fattr = {{0}};
 	struct inode *inode = d_inode(path->dentry);
 	const struct mnt_idmap *idmap = mnt_idmap(path->mnt);
@@ -1508,6 +1549,9 @@ int set_info_sec(struct ksmbd_conn *conn, struct ksmbd_tree_connect *tcon,
 	fattr.cf_uid = INVALID_UID;
 	fattr.cf_gid = INVALID_GID;
 	fattr.cf_mode = inode->i_mode;
+	rc = get_group_mode(idmap, path, &fattr.cf_group_mode);
+	if (rc)
+		goto out;
 
 	rc = parse_sec_desc(idmap, pntsd, ntsd_len, &fattr, &sd,
 			    type_check && !posix_open);
@@ -1598,8 +1642,15 @@ int set_info_sec(struct ksmbd_conn *conn, struct ksmbd_tree_connect *tcon,
 
 	/* Update posix acls */
 	if (IS_ENABLED(CONFIG_FS_POSIX_ACL) && fattr.cf_dacls) {
+		/* An SD without a group SID does not change the group */
+		kgid_t gid = inode->i_gid;
+
+		set_acl_group(fattr.cf_acls, gid);
+		set_acl_group(fattr.cf_dacls, gid);
+
 		rc = set_posix_acl(idmap, path->dentry,
 				   ACL_TYPE_ACCESS, fattr.cf_acls);
+		acl_set = !rc;
 		if (rc < 0)
 			ksmbd_debug(SMB,
 				    "Set posix acl(ACL_TYPE_ACCESS) failed, rc : %d\n",
@@ -1614,6 +1665,11 @@ int set_info_sec(struct ksmbd_conn *conn, struct ksmbd_tree_connect *tcon,
 		}
 	}
 
+	/* The old ACL is gone. Without a new one, its mask must not stay. */
+	if (!acl_set && !fattr.cf_posix_mode)
+		newattrs.ia_mode = (newattrs.ia_mode & ~0070) |
+				   fattr.cf_group_mode;
+
 	inode_lock(inode);
 	rc = notify_change(idmap, path->dentry, &newattrs, NULL);
 	inode_unlock(inode);
diff --git a/fs/smb/server/smbacl.h b/fs/smb/server/smbacl.h
index 5bf93216110..b9f90f0de2d 100644
--- a/fs/smb/server/smbacl.h
+++ b/fs/smb/server/smbacl.h
@@ -44,6 +44,7 @@ struct smb_fattr {
 	kuid_t	cf_uid;
 	kgid_t	cf_gid;
 	umode_t	cf_mode;
+	umode_t	cf_group_mode;	/* group bits without the POSIX ACL mask */
 	bool	cf_posix_mode;
 	__le32 daccess;
 	struct posix_acl *cf_acls;

base-commit: d22e11cbcd39ef6febc060dd043a0c98518c5b65
-- 
2.43.0

