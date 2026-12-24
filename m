Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798080310;
	b=w5vSGuc4YQOq9MmW6WjJaqD8Xjz/Qrw8y9sr4USQtVLW3ZLr7sqe3bjCUJVdR92wHHyO
	 btkhISMkIEDVCH7MorW2iH4kHGDZ9kzGmUxxa/HGVG2SjDpNZCayfQGZ9JFQ2q05dXHUc
	 /cBF72W5kRWMLNT2vdZs+JhY0bSF2C0hJwIkZuUMlY9q6brdjyrxBgrV5W+y4N7zjYogz
	 TMHnT+TEwaXu78BhMzw1C0s+WXqS/ZXDXOMG3GtETYLMcg8rUp0sa8DMAFEctbf+AvkjC
	 gc6blsmgAH7PgkaA2GUtjxCEAjcuAeYQoXUED4HM0K3QLK1rSO0JgLsdXHPgv+L6VnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798080310;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=8jyl7+QzwmmszPzgxw1PWZ2vBqaGAXz5BApuMAJ2CXg=;
	b=AanT6+M9P0JTdjF1+rJERDUC6ew3yUdyYorszECI8UdT0UbbHdXbdLPjU7kQpWOV1Z37
	 MruhHU8RxVNjWhCOoMjayVd8Pca8cHnSOLJwGewxomLvVP7BfWO1y17fkyfPbjme4oHjM
	 vtW5d5tTlGNfH35CQbVa/L90VdxKuy4+wceFZwka5A+JnkQaiHpVp2BYKES2NPoUOWIkK
	 +KTTHHEzjBVCF/cAWd/431H/5+it7+GJsvq4riBZk6hHo9nbWAiLiBNyhjB4r//4GpPGk
	 AlhzB9pgdeZtNpJXwtezu8d8nnzR55TRTx1KJVjfbrHkJKCy22A0x3gbIiO3ExHArSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nF8WMwwK;
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1B83606A33D
	for <linux-cifs@vger.kernel.org>; Thu, 24 Dec 2026 02:45:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1B83606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nF8WMwwK
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f79ad9e321so9088095ad.1
        for <linux-cifs@vger.kernel.org>; Wed, 23 Dec 2026 18:45:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798080309; x=1798685109; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8jyl7+QzwmmszPzgxw1PWZ2vBqaGAXz5BApuMAJ2CXg=;
        b=nF8WMwwKHW6bVNNJlJAVcFYUJsWQ6PZVu3tPgSLH/IEyl0FEtLZ6+P8TYhkUCZJlQ+
         7S4rgVm6OEFCM45/UcOVn077IdfEFDzlh3E3vgQMEc6vDqH9zxHgbnpOF4SMQzfK13RK
         k3hr6iaD7DZFMPLurKnKj9cVrt0Kpam32qO/SyqwkA1PS3T3yNRLZQg3p2x2+xTyTkGS
         PDCbOjBuLw6NajbiMy6jkGo7DcD/yrTuu4i/ymisomwdxlV4gfnk+lWhIWH1TsILW4Hf
         rBAuWwTjjOicQtDBBQ3bzGZ8P3JxoXTpndJEyKFV7hLeuzBkNrfyrHjVYOEhpKI0PGRK
         OlWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798080309; x=1798685109;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8jyl7+QzwmmszPzgxw1PWZ2vBqaGAXz5BApuMAJ2CXg=;
        b=usXygEfsBTnSSBky8MXg+laOyBqAvCnzfcYuavNyr/tIbVSJcDNvNdKIhV/FYxZsZ8
         X/EVhQNrytpEZxi0Nx88bqyYwou3spPhVTHwlDlK9IW1D/GKZynItImcqowa4r20JEn9
         dfym9EMABAzM5UXIeZJfGCLvBMRLtVf33n5118ca8gM7wEuDqjKt8GwMNHXSGeOk7vDf
         Ch4exWDiobW+4/uwEn+zmxw1jMR/1uKGIYnUrdC7MmSnuDbbYWOEYyqLTDQMEfNGDOHs
         1gP8kG6N6spiOmysCJtW3v1OH+hr8tyC4C3GZFSIjD4DrRjaiCWHClxvQUJY0VpZr3Rh
         U0pw==
X-Forwarded-Encrypted: i=1; AL+hErEIIsSCt76HmDPn0VRVHuaXHWJd6P5JztjO2TTRLLaU801j1oDlIGea/AEpt9j3SCJcTq2WyxRUAcW4@vger.kernel.org
X-Gm-Message-State: AB4q+uGLvGaNIniKh4+/yZd5n1UOjDGxAkZOwdsZxYE7k1VPT8HTpOLY
	lVod++VEkTjjuafssbIRK2Lk8Hbzm/YVZqcEmo8W/ICT1Vkv8KCSw1rg
X-Gm-Gg: AZFdTZd1LT8YVxEtG3VjzID4D1hB+c2xawNtTJoMcHv14V4Ce1iDhspW79o5PK6agtq
	f7Xyo5rwZTu5Gq4mDi49Ca/EBN6tfJOnC5Ym8cnRdMJ9CLt5sATT1YwsLgmQPSpOgJeGRsOE81w
	8xrXOpiXsN//Xs+3pLqJ6va79ebvblg4DmyOveT/UejS6E1cdvdIH8oY6p7e5zt8MF8mVQN1GZg
	OL828hNX9uLQG+Ryo6uc9uMiEyBs2uqGVyJ6PwCwvB9hVRxjUqtEQ/Kw5WbV3NC+z1NAT+WIyih
	4d3vg/J143uwOE6ngUibJrbn2IGHGDBAIm1K7UlsfEiNaLhPZBoDLghp50OB/9hTYa6IUO2o3St
	JozD3ym0ObePfj4m7Yp6lU5nM1neq26ZuAhrZbwsnNdGKNDt4zHdDAl8I9Ue9/4qj7saAHiFSAl
	fiB8cA5/ij5o07+tZUuCt1ksLq7GC30Gnbonz7YvyBAxyEcj+wvb2HOt/zteIMYT27eXwaYzFj2
	OfSxEApflayTBAIuibau9Z3DTnroM890QuZsaSGcGHIVsuZtTJC4SdLhVOShhNyQR3SXGAXRk5v
	nL/peRewW7WWoMYFU3WknP6Q22F9lG6ouCI6phTeaC+awvgT2PIBHu2/fUXzMqmUD5vyuFs3PPD
	hg/9b/D1G5P9vXY24FI58qGKx5Yg1qeZzg+yYChEJ4uidH49q49E3NW9S
X-Received: by 2002:a17:90a:d890:b0:3b5:7d1d:8842 with SMTP id 98e67ed59e1d1-3bbbb5bf92bmr6908818a91.40.1798080309139;
        Wed, 23 Dec 2026 18:45:09 -0800 (PST)
Received: from Dangel ([119.67.6.144])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc08e62bd5sm1220296a91.9.2026.12.23.18.45.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 18:45:08 -0800 (PST)
From: Hyeonwoo So <sid753855@gmail.com>
To: linkinjeon@kernel.org
Cc: senozhatsky@chromium.org,
	tom@talpey.com,
	chenxiaosong@chenxiaosong.com,
	linux-cifs@vger.kernel.org,
	stable@vger.kernel.org,
	sid753855@gmail.com
Subject: [PATCH v15 1/1] ksmbd: strip NFS mode ACEs from non-POSIX SDs to block SUID injection
Date: Thu, 24 Dec 2026 11:44:57 +0900
Message-ID: <20261224024457.515-2-sid753855@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261224024457.515-1-sid753855@gmail.com>
References: <20261221051409.1009-1-sid753855@gmail.com>
 <20261224024457.515-1-sid753855@gmail.com>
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
 fs/smb/server/smbacl.c  | 74 +++++++++++++++++++++++++++++++++++------
 fs/smb/server/smbacl.h  |  3 +-
 3 files changed, 69 insertions(+), 15 deletions(-)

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
index 25a7e3c5e66..c92d0f379b5 100644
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
@@ -1520,7 +1556,15 @@ int set_info_sec(struct ksmbd_conn *conn, struct ksmbd_tree_connect *tcon,
 		newattrs.ia_mode = (inode->i_mode & ~0777) |
 				   (fattr.cf_mode & 0777);
 
-	ksmbd_vfs_remove_acl_xattrs(idmap, path);
+	/*
+	 * On CREATE, if the DACL is absent (either originally or because
+	 * stripping removed every NFS mode ACE), skip ACL removal so
+	 * inherited POSIX ACLs are preserved.  Owner and group changes
+	 * still apply via notify_change() below; -ENOENT is returned
+	 * after that so smb2_open() runs DACL inheritance.
+	 */
+	if (!(type_check && sd->dacl == KSMBD_ACL_ABSENT))
+		ksmbd_vfs_remove_acl_xattrs(idmap, path);
 	rc = mnt_want_write(path->mnt);
 	if (rc)
 		goto out;
@@ -1563,6 +1607,14 @@ int set_info_sec(struct ksmbd_conn *conn, struct ksmbd_tree_connect *tcon,
 			rc = 0;
 	}
 
+	/*
+	 * Return -ENOENT so smb2_open() runs smb_inherit_dacl() and
+	 * creates security.NTACL.  Owner and group applied by
+	 * notify_change() above are preserved on the inode.
+	 */
+	if (type_check && sd->dacl == KSMBD_ACL_ABSENT)
+		rc = -ENOENT;
+
 out:
 	kvfree(store);
 	kvfree(sd);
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

