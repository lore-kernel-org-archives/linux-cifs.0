Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798083297;
	b=Q7GKqCFWOriCei0yH+yq70Sh6JxzhArz9byAPPnGoSHVerM+6ZzzpZNEpPy2hrhVHVEW
	 sITS2TqjZPGBlpPuidshjolATDb7Ccy+qwR8vOgKcKyGvd+PvTPob6o5o/IQofwR+ef+L
	 WxjuSTKK7ODJJ1Sv+Vj72KRj37ENx57DcrrOv7WCXNI1X2dDMAH2zcSgq3H8fFGi60q+h
	 FZjp0lUwGR5GrX8WifRz5naIL5C8TzcjQYpiqE/ZQHkbabSSSWUrV8hmd2m/zgLLR5T63
	 ycHhfPXOit1tMFJlzX/tpImBqPg9BtSPy7KX4V73fG3LlsNHsOnkmZ8oxywOLGSHTZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798083297;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HXu3qvTM139epjpc3F2/xyjnGOXvW70sPvF+urnlqxs=;
	b=0GhW3Qj1FENYcNtXVMM7SckqE/aibvr+SVJ0DeTOV+wJBrPereByqqOq7ta6Z2rg/20P
	 AlPm0jWhIqkkhuAqFxxM+7oYlhCnZbBkw0uTkpCSJ6NS9wH6byZCOw/f4P1uY5/4F5dD1
	 SbMWfvt/Z9dvolhsSy9CFEueCPT6F3/cYjuu0hEsNJ7M48VG4z82WYbEDpGUSFJ6A5GuY
	 0dLTbv/Jz4KzfxriiTEYZeATjia0fLawjRtHOH9W87XX9stVV36WYDtKgxTbK0qDF5wN3
	 a6llYrZqTHwmAcJfjoxut5eTCyZbh1rMqp7RWiEVRKt3BW/VeLlVkphWYj2OTJVyNaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qaxnugy5;
	arc=none smtp.remote-ip=209.85.210.174
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBF03606A68F
	for <linux-cifs@vger.kernel.org>; Thu, 24 Dec 2026 03:34:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DBF03606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qaxnugy5
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8f27d31fc4cso1435755b3a.0
        for <linux-cifs@vger.kernel.org>; Wed, 23 Dec 2026 19:34:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798083296; x=1798688096; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HXu3qvTM139epjpc3F2/xyjnGOXvW70sPvF+urnlqxs=;
        b=qaxnugy53SV5BFxEfdUR8NrpyrFQPC7s/m61m5e1VlMM0eRcumyU0rRu8joijuxm4H
         vRlMoLGAyMMCC0YAO1Cyojus2AMHcYy1w0WFV8dXt4ONZuOj1mt7dOfQItM2HS8vQ/9F
         EVW8/b20AUcxPrpFq5JBlkGpsywTPk4F9G9Nw2vxzqoEqUoH5aoqT082L4TVOqBuqAx0
         vE0COqMN0aST0ToG9NJNlMEzq7fBnbm0n1ul6vn9ocIGhDu99CeT+InCmB/EYpOcYwPN
         KV7lf6mFTQgOAqoSyhs+EpCHPeB3i1KiuXz0pul8DHDB+ecPWnLHdQ3SS1pMYhygAXgm
         FLWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798083296; x=1798688096;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HXu3qvTM139epjpc3F2/xyjnGOXvW70sPvF+urnlqxs=;
        b=MlsVYJ1jT+PcDM74ZoVBs4DMp/gKmiVIDXCkftIVFo/5z8uSVARkgz7lQOxeyPQjKy
         wolQjW1Zw2rIRga3FrvaEgHuW+xAvKBxd0ir4xxJC4kRKTITtcHwYOcKfXPyijZVZiHl
         PP5GnOkCMBwqa/jzYfz/e55pwGjV6WINVgpFmKOR1ro+EUo//SmAo9Ci6MJBr6eNdEbs
         cFSPNGu3oCSj8dMU9iDMI86iFI4ck+YpL8xMMdC3mI/zkYW2uhR7ygABg+MVM+67OJVt
         eBSI0bu5aGF216MmaRlJfrDs5jn5C/loC8z6a1dfwv8gTC9mcmjHbHu7xTiCo/blft3r
         jUNw==
X-Forwarded-Encrypted: i=1; AL+hErGN2q8DygbUziFh608yLK4WuHfuBAQfROVLQ5KRi9semZjWaavpVhr4YqZQIHpx9vRs1ZlqjnPC8OBm@vger.kernel.org
X-Gm-Message-State: AB4q+uGUcP2qFVP/17tc2OaIlG+bWgO3+kCI+oLYM6VmXRhLG+z8QWMg
	aF9kzQ5Dn7UL6H0gnybJGJt3Amjs+vGs9gMoY7R4MzvafrifwOwiR1mI
X-Gm-Gg: AZFdTZerzxryxgyubUUriEktXujnIV92fNaXOlKamqiQsnqtZ22Hrlh8odNzWor194z
	3ZT4fyNlhU/SUIeXihjhH3yB7Ktucv5ibI9SSWpZCNP+htRw5UsZkKljfttnIrSV+Dj8cvaKPaN
	i4CbNkBvU9yql/eTYSFbXhKP4zBrw4QxAvLYTWTHhiEI5+ThXY/w+GHcMaf3AkW0IWLWlvgVqxa
	RWcDqitzu0A/s3S2LjIY3XiJ6KkJLaznTWsmOHJze4Y7bjLTdMnINscZaHqI4U3ViGgAJBfunfA
	WGW+N7NE8SYlyGfpGPtH82IK7GZAkOuII3QHequuZxL/IM9vSkDp3bPIHR4HXIPObrp77kF8gO2
	Prqkftd5mMwXq6ESiyHUFmvCtJMCdmcEcRK/WPCmdrFIofpCkW58v6FOnOYTB4rBqJIixZBynmY
	6n6jf24vKCRzteX1pTGHFl3ZXWZDQ886LTYFeK5fnZXkk4r2CcCEPcA6bT4nT166pdoooeH8Sis
	R7yVeL8pTvkEBuXKwdHFYQxRSAJUxctdqY3/OUlVJbtd6vrNrTpmiKNQJSqqyA6BGTG2LkYGsyD
	cjt4lg35ZNcbmt9p4uV0Jue6QB82+vm7NZMAYWBAKztFLtWsX2oGFQGwuGtY0qxJ5VgrNMdIa8S
	j3iPg+FUoJg7j87LPGRcaIbdeODDqwptEREw/thVvjAOwVO60snfnpQhoKU+Hs53rsqz4LOVtO7
	O3
X-Received: by 2002:a05:6a00:3392:b0:8e7:3a0:a7ff with SMTP id d2e1a72fcca58-8f274e00e67mr6245647b3a.35.1798083296147;
        Wed, 23 Dec 2026 19:34:56 -0800 (PST)
Received: from Dangel ([119.67.6.144])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246273c8dsm11955325b3a.41.2026.12.23.19.34.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 19:34:55 -0800 (PST)
From: Hyeonwoo So <sid753855@gmail.com>
To: linkinjeon@kernel.org
Cc: senozhatsky@chromium.org,
	tom@talpey.com,
	chenxiaosong@chenxiaosong.com,
	linux-cifs@vger.kernel.org,
	stable@vger.kernel.org,
	sid753855@gmail.com
Subject: [PATCH v17 1/1] ksmbd: strip NFS mode ACEs from non-POSIX SDs to block SUID injection
Date: Thu, 24 Dec 2026 12:34:40 +0900
Message-ID: <20261224033440.507-2-sid753855@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261224033440.507-1-sid753855@gmail.com>
References: <20261221051409.1009-1-sid753855@gmail.com>
 <20261224033440.507-1-sid753855@gmail.com>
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

smb2_create_sd_buffer() unconditionally passes posix_open=true to
set_info_sec(), which allows any authenticated SMB2 client to inject
SUID/SGID/sticky bits on newly created files via the SD_BUFFER create
context, even without negotiating POSIX extensions.

When posix_open is true, parse_dacl() honours sid_unix_NFS_mode ACEs
(ACCESS_ALLOWED, num_subauth == 3), applies the full 07777 mask and
returns early, leaving the ACE in sd for ksmbd_sd_encode() to persist
in security.NTACL.  On a non-POSIX create this has four effects:

  1. SUID/SGID/sticky bits reach the inode via notify_change().
  2. parse_dacl() returns early, skipping all subsequent Windows ACEs
     and leaving cf_acls/cf_dacls empty.
  3. Inherited POSIX ACLs are removed by ksmbd_vfs_remove_acl_xattrs()
     without replacements.
  4. The NFS mode ACE is stored in security.NTACL, letting
     build_sec_desc() return it verbatim on SMB2_QUERY_INFO so a cifs
     client mounted with modefromsid reads back the SUID bits, and
     smb_inherit_dacl() propagates it to children.

Thread the actual posix_ctxt from smb2_open() through
smb2_create_sd_buffer() and set_info_sec() into parse_sec_desc() and
parse_dacl().  Add a strip_nfs_mode flag, set only when type_check &&
!posix_open (i.e. non-POSIX CREATE), so the SET_INFO path is not
affected.

When strip_nfs_mode is set and parse_dacl() sees NFS mode ACEs, it
skips applying the mode and strips the matching ACEs from sd->aces[].
When stripping removes every ACE, the DACL is marked absent so
set_info_sec() skips storing the SD while still applying any
owner/group the client set.

This was found with AI assistance.

Fixes: cb19d0ef4513 ("ksmbd: apply POSIX mode ACEs in security updates")
Cc: stable@vger.kernel.org
Signed-off-by: Hyeonwoo So <sid753855@gmail.com>
---
 fs/smb/server/smb2pdu.c |  7 ++--
 fs/smb/server/smbacl.c  | 89 ++++++++++++++++++++++++++++++++++++-----
 fs/smb/server/smbacl.h  |  3 +-
 3 files changed, 85 insertions(+), 14 deletions(-)

diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
index 7539955cc29..9a3f673200c 100644
--- a/fs/smb/server/smb2pdu.c
+++ b/fs/smb/server/smb2pdu.c
@@ -4128,7 +4128,8 @@ static int smb2_creat(struct ksmbd_work *work,
 
 static int smb2_create_sd_buffer(struct ksmbd_work *work,
 				 struct smb2_create_req *req,
-				 const struct path *path)
+				 const struct path *path,
+				 bool posix_open)
 {
 	struct create_context *context;
 	struct smb_ntsd *pntsd;
@@ -4148,7 +4149,7 @@ static int smb2_create_sd_buffer(struct ksmbd_work *work,
 	/* parse_sec_desc() refuses a length shorter than the SD header */
 	pntsd = smb2_context_data(context);
 	return set_info_sec(work->conn, work->tcon, path, pntsd,
-			    le32_to_cpu(context->DataLength), true, true, true);
+			    le32_to_cpu(context->DataLength), true, posix_open, true);
 }
 
 static int ksmbd_acls_fattr(struct smb_fattr *fattr,
@@ -5480,7 +5481,7 @@ int smb2_open(struct ksmbd_work *work)
 		if (posix_acl_rc)
 			ksmbd_debug(SMB, "inherit posix acl failed : %d\n", posix_acl_rc);
 
-		rc = smb2_create_sd_buffer(work, req, &path);
+		rc = smb2_create_sd_buffer(work, req, &path, posix_ctxt);
 		if (rc && rc != -ENOENT)
 			goto err_out;
 
diff --git a/fs/smb/server/smbacl.c b/fs/smb/server/smbacl.c
index 25a7e3c5e66..b9e3a2777fa 100644
--- a/fs/smb/server/smbacl.c
+++ b/fs/smb/server/smbacl.c
@@ -385,7 +385,8 @@ static bool smb_sid_equal(const struct smb_sid *a, const struct smb_sid *b)
 static int parse_dacl(const struct mnt_idmap *idmap,
 		      struct ksmbd_sd *sd,
 		      const struct smb_sid *pownersid,
-		      const struct smb_sid *pgrpsid, struct smb_fattr *fattr)
+		      const struct smb_sid *pgrpsid, struct smb_fattr *fattr,
+		      bool strip_nfs_mode)
 {
 	int i, ret;
 	u16 num_aces = 0;
@@ -431,10 +432,12 @@ static int parse_dacl(const struct mnt_idmap *idmap,
 		if (ace->type == ACCESS_ALLOWED &&
 		    ace->sid->num_subauth == 3 &&
 		    !(compare_sids(ace->sid, &sid_unix_NFS_mode))) {
-			fattr->cf_mode =
-				le32_to_cpu(ace->sid->sub_auth[2]);
+			if (!strip_nfs_mode) {
+				fattr->cf_mode =
+					le32_to_cpu(ace->sid->sub_auth[2]);
+				nfs_mode_found = true;
+			}
 			fattr->cf_posix_mode = true;
-			nfs_mode_found = true;
 		} else if (pownersid && smb_sid_equal(ace->sid, pownersid)) {
 			acl_mode = access_flags_to_mode(fattr,
 							cpu_to_le32(ace->mask),
@@ -499,7 +502,34 @@ static int parse_dacl(const struct mnt_idmap *idmap,
 				((acl_mode & 0700) >> 6) | 0004;
 		}
 	}
-	if (fattr->cf_posix_mode) {
+	/*
+	 * On non-POSIX creates, strip NFS mode ACEs from sd so
+	 * ksmbd_sd_encode() does not persist them in security.NTACL.
+	 * Only ACCESS_ALLOWED ACEs with exactly 3 sub-authorities are
+	 * stripped; ACCESS_DENIED NFS mode ACEs used by modefromsid
+	 * clients are left intact.  When stripping removes all ACEs,
+	 * mark the DACL absent so set_info_sec() skips storing it.
+	 */
+	if (strip_nfs_mode && fattr->cf_posix_mode) {
+		unsigned int j = 0;
+
+		for (i = 0; i < sd->num_aces; i++) {
+			if (sd->aces[i].type == ACCESS_ALLOWED &&
+			    sd->aces[i].sid->num_subauth == 3 &&
+			    !compare_sids(sd->aces[i].sid,
+					  &sid_unix_NFS_mode))
+				continue;
+			if (j != i)
+				sd->aces[j] = sd->aces[i];
+			j++;
+		}
+		sd->num_aces = j;
+		if (!j) {
+			fattr->cf_posix_mode = false;
+			sd->dacl = KSMBD_ACL_ABSENT;
+		}
+	}
+	if (nfs_mode_found) {
 		ret = 0;
 		goto out;
 	}
@@ -772,7 +802,8 @@ static void set_mode_dacl(const struct mnt_idmap *idmap,
 
 /* Convert CIFS ACL to POSIX form */
 int parse_sec_desc(const struct mnt_idmap *idmap, struct smb_ntsd *pntsd,
-		   int acl_len, struct smb_fattr *fattr, struct ksmbd_sd **psd)
+		   int acl_len, struct smb_fattr *fattr, struct ksmbd_sd **psd,
+		   bool strip_nfs_mode)
 {
 	int rc = 0;
 	const struct smb_sid *owner_sid_ptr = NULL, *group_sid_ptr = NULL;
@@ -830,7 +861,8 @@ int parse_sec_desc(const struct mnt_idmap *idmap, struct smb_ntsd *pntsd,
 	if (pntsd_type & DACL_PROTECTED)
 		sd->control |= DACL_PROTECTED;
 
-	rc = parse_dacl(idmap, sd, owner_sid_ptr, group_sid_ptr, fattr);
+	rc = parse_dacl(idmap, sd, owner_sid_ptr, group_sid_ptr, fattr,
+			strip_nfs_mode);
 	if (rc)
 		return rc;
 
@@ -1478,7 +1510,8 @@ int set_info_sec(struct ksmbd_conn *conn, struct ksmbd_tree_connect *tcon,
 	fattr.cf_gid = INVALID_GID;
 	fattr.cf_mode = inode->i_mode;
 
-	rc = parse_sec_desc(idmap, pntsd, ntsd_len, &fattr, &sd);
+	rc = parse_sec_desc(idmap, pntsd, ntsd_len, &fattr, &sd,
+			    type_check && !posix_open);
 	if (rc)
 		goto out;
 	if (fattr.cf_posix_mode && !dacl_requested) {
@@ -1486,8 +1519,11 @@ int set_info_sec(struct ksmbd_conn *conn, struct ksmbd_tree_connect *tcon,
 		fattr.cf_mode = inode->i_mode;
 	}
 	if (fattr.cf_posix_mode && !posix_open) {
-		rc = -EOPNOTSUPP;
-		goto out;
+		if (!type_check) {
+			rc = -EOPNOTSUPP;
+			goto out;
+		}
+		fattr.cf_posix_mode = false;
 	}
 
 	/*
@@ -1503,6 +1539,39 @@ int set_info_sec(struct ksmbd_conn *conn, struct ksmbd_tree_connect *tcon,
 			goto out;
 	}
 
+	/*
+	 * On CREATE, if the DACL is absent (either originally or because
+	 * stripping removed every NFS mode ACE), apply only the
+	 * client-supplied owner/group and return -ENOENT so smb2_open()
+	 * takes the normal inheritance path.  Skip ACL removal and mode
+	 * changes so inherited POSIX ACLs and S_ISGID are preserved.
+	 */
+	if (type_check && sd->dacl == KSMBD_ACL_ABSENT) {
+		newattrs.ia_valid = ATTR_CTIME;
+		if (!uid_eq(fattr.cf_uid, INVALID_UID)) {
+			newattrs.ia_valid |= ATTR_UID;
+			newattrs.ia_uid = fattr.cf_uid;
+		}
+		if (!gid_eq(fattr.cf_gid, INVALID_GID)) {
+			newattrs.ia_valid |= ATTR_GID;
+			newattrs.ia_gid = fattr.cf_gid;
+		}
+		if (newattrs.ia_valid & ~ATTR_CTIME) {
+			rc = mnt_want_write(path->mnt);
+			if (rc)
+				goto out;
+			inode_lock(inode);
+			rc = notify_change(idmap, path->dentry,
+					   &newattrs, NULL);
+			inode_unlock(inode);
+			mnt_drop_write(path->mnt);
+			if (rc)
+				goto out;
+		}
+		rc = -ENOENT;
+		goto out;
+	}
+
 	newattrs.ia_valid = ATTR_CTIME;
 	if (!uid_eq(fattr.cf_uid, INVALID_UID)) {
 		newattrs.ia_valid |= ATTR_UID;
diff --git a/fs/smb/server/smbacl.h b/fs/smb/server/smbacl.h
index b14bbae6ab4..5bf93216110 100644
--- a/fs/smb/server/smbacl.h
+++ b/fs/smb/server/smbacl.h
@@ -84,7 +84,8 @@ struct posix_acl_state {
 };
 
 int parse_sec_desc(const struct mnt_idmap *idmap, struct smb_ntsd *pntsd,
-		   int acl_len, struct smb_fattr *fattr, struct ksmbd_sd **psd);
+		   int acl_len, struct smb_fattr *fattr, struct ksmbd_sd **psd,
+		   bool strip_nfs_mode);
 int build_sec_desc(const struct mnt_idmap *idmap, struct smb_ntsd **pntsd,
 		   const struct ksmbd_sd *ppntsd, int addition_info,
 		   __u32 *secdesclen, struct smb_fattr *fattr);
-- 
2.53.0

