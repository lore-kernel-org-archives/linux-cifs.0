Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798076546;
	b=zSWRIwScLuJip1Ufo5JkwOFP5qH0Kn9VTY/PXYDyFzLUZyq62YxRCbY1DjWLOBoZ05xf
	 AUAx6Jk4dBOig5KRs4cOClrxHlIMWkycoyt6mJKz/hkQKm1UR7EuBsE6PbbrBLrWC/qO9
	 PsVHxqn7m99s+vm+lWVo7FphkQ8X65/2n+1CgSqcEZo/gfbvvbXAD9ISCQVtXG+/4US7a
	 LUSyK5Q0+a5ASrOofjNVZ5wbYbi7LiuACAt/enAHFD4vE4d175KSIBXKz80JIlLGW5H47
	 5CxjEa/IfLIFrgO0OUIaZR2hfUV/EcVtKYr4Vq+mlbuf5n/CGzOPuME5Z0jdvdt9eBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798076546;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AOitxmZ31QfL4WhUbqfkDCkl3HKqoFf7rPo0XxQ2wog=;
	b=LuOPsV0sM/sZQl2kQAt7DAuLmFmqpi/zg2uh/qQpSBsqpyIjY8efestL/RDUOuXsL+nU
	 QJzlIpwsmcXsncAU7leUH477kmFqc7e9kYf2ORigB5cDoIXcprYqn2rgVS8+w0SBVfhTP
	 GA3LtbUhgiyw7nRrndeLRJo4yIhWIVNG2yq3G28yzT3m+GGQeXbrPyd4oFsJz6voCydUE
	 iAmRlmitD276/X9Ss0nzZInbctWaeRw4bxfBfHeyA2hDgUrqR4Jhz9qkhvutXDqof86Da
	 gJsx2OrA4mjOLxg+8c7XipfwrXIdK69gsUxpo/RbeUxMsXuKQcQpYMSUQzT7XkXTaTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QlyfVBmr;
	arc=none smtp.remote-ip=209.85.210.170
Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com [209.85.210.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8762606A337
	for <linux-cifs@vger.kernel.org>; Thu, 24 Dec 2026 01:42:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8762606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QlyfVBmr
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-8f2384e6587so1062492b3a.1
        for <linux-cifs@vger.kernel.org>; Wed, 23 Dec 2026 17:42:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798076545; x=1798681345; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AOitxmZ31QfL4WhUbqfkDCkl3HKqoFf7rPo0XxQ2wog=;
        b=QlyfVBmrV79G5mAgS1cSqWCORpYAfnZ6E+N+fHadZyPT0DoeFkEE7+2dhHHF4/FMmG
         ue+MpmwuMlPhKF8BDwZs6bJ6idwgc6YnywnS1mfzcuTyljyQFmMeU2COubzb8aiUWQJA
         UQBcELvqcgIrRrBxMjntcDC6ndGL3Zu4uyupRezVWn4mo1DLl+grb48Qq2A3oVN+atyt
         J289LU7z4BLovs60JV+8I4nYFJVo/c5AmGXXX5nKdL0nsUoDbeqfppE89fAgYvkzspgi
         tJtm/QAhM8pdGjpcfkoLXg2qs4EVPlq3CNTOr8SZbbrJhLzhcyrrX7l+L6Sg98Z+NfO/
         NRvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798076545; x=1798681345;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AOitxmZ31QfL4WhUbqfkDCkl3HKqoFf7rPo0XxQ2wog=;
        b=VU/5eNUMVCxPNsxXVbBvaQhKaQr7DwD+RsfJOafi19gBe7zjECq70TJzS06JIKeBQQ
         GOQQ8dEq0X7zU0lzMRPT78M+uHCDy2Y7ypnZ+4jAzocKKluV+h+podrIWxCzCzrTqpAh
         Aq3HCU+EdbVcwPuByfrtO1W00UvHSWdH3XlFGJ/4INAxoDQ6sNx13p9vpaOsfS8ZPf3t
         JtN7heAYo05Z7FglxO0A1Vv092cGkyovaBlRDEpdR+r61xhFsAISTmVMlvuZjX7n0Kwb
         SVRieHhB7OQsQQ/5QO2YfwYiJU1Dlcczet9MJ8vuKJuXnpfqWDSd/VEce0VClk+Rhxsu
         IXUg==
X-Forwarded-Encrypted: i=1; AL+hErE92lUmiusy1yMa7fuSn6uz6c9l8QYdmBr4LgjIlonRe3YdFMqT+R9IQmIy4vhG/Q8SD6Oeu8xGviPh@vger.kernel.org
X-Gm-Message-State: AB4q+uHXI9cWIv3g3GSUl2e0+y1wqMM9aSwlYVNmeGRKWBM+tqpTR3en
	nTVtcFDuahnVvW2WS70SLTnr4TSABd16VAqVgKiui1GrxbibDKhj+BjI
X-Gm-Gg: AZFdTZe6u2OWG9iaSJT5WdnkHqU1rdIxs77MOYaJASy+9JeLfMVlR73WLbMU7R91zbs
	BYMt5KXNtCxAovSpbrdOmLnkXswTW8gP0rA3ceQNHd0/4mETtEKcFbK4/kfLMTFbkQhmz4P1+qu
	8cBXRUy1a6goscYGzHw7ch5cquDEGTsfCtnd1WO7a8fipIIXuNnvmAFgi5LJb7R0Ili54Cz1XCQ
	iQycSeu72cL5GIeXvx8ACnia5GWp/DGgSQIdsWDSNtaSF3ADFOjxak+VXWiWZ7gl/9h/bi03aOO
	R2R4BV0xqQ7NIIxHkQsmsjJU/QSjguJWZMpZCN1dOQ+qswZE7CX0Tkw7ykQqinBLLl88oWjXaVr
	x86xS6fr2VWrCd7ZTtvnXB+HiGCdTmtECMk64SbIboSD1ybxH1LuUX9Cv1/cTrcYcvjU0rPZYb5
	lJRsLpn3FByiC8SD6C/HJPZWOoNH7A3PVYM1pgThodKKbl5lkvHizYBAoMtcMHbwBjJx0laeWUS
	lWyRTwUeduUPCKeNa21JY+RlA9Rmtn577ISotfc1dMKFm49ukY5CpBkYPs76UnPBnGhTHl2qree
	BOap3OMfvVD1QhjZgNf9x/Hu6+fDvAZxEOX+Iwd1nMIY3dm7y95pjPQPpS8O//CQ/vrE4RG7H6C
	7JGkOGzdvRi4I6qYrP2Ld2EPSsHwPN3s8Vt8RAlk+3YsRUBlKK9ZiiNz2uQ3rwpL9hbbxFn/fzb
	lt
X-Received: by 2002:a05:6a00:4517:b0:8f2:272d:aa71 with SMTP id d2e1a72fcca58-8f274e08084mr5670470b3a.38.1798076545020;
        Wed, 23 Dec 2026 17:42:25 -0800 (PST)
Received: from Dangel ([119.67.6.144])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246253116sm11982284b3a.25.2026.12.23.17.42.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 17:42:24 -0800 (PST)
From: Hyeonwoo So <sid753855@gmail.com>
To: linkinjeon@kernel.org
Cc: senozhatsky@chromium.org,
	tom@talpey.com,
	chenxiaosong@chenxiaosong.com,
	linux-cifs@vger.kernel.org,
	stable@vger.kernel.org,
	sid753855@gmail.com
Subject: [PATCH v12 1/1] ksmbd: strip NFS mode ACEs from non-POSIX SDs to block SUID injection
Date: Thu, 24 Dec 2026 10:40:48 +0900
Message-ID: <20261224014048.500-2-sid753855@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261224014048.500-1-sid753855@gmail.com>
References: <20261221051409.1009-1-sid753855@gmail.com>
 <20261224014048.500-1-sid753855@gmail.com>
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
 fs/smb/server/smb2pdu.c |  7 +++--
 fs/smb/server/smbacl.c  | 64 +++++++++++++++++++++++++++++++++++------
 fs/smb/server/smbacl.h  |  3 +-
 3 files changed, 61 insertions(+), 13 deletions(-)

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
index 25a7e3c5e66..ac6bca9f859 100644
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
@@ -1486,7 +1519,20 @@ int set_info_sec(struct ksmbd_conn *conn, struct ksmbd_tree_connect *tcon,
 		fattr.cf_mode = inode->i_mode;
 	}
 	if (fattr.cf_posix_mode && !posix_open) {
-		rc = -EOPNOTSUPP;
+		if (!type_check) {
+			rc = -EOPNOTSUPP;
+			goto out;
+		}
+		fattr.cf_posix_mode = false;
+	}
+
+	/*
+	 * On CREATE, if stripping removed every ACE and the DACL is now
+	 * absent, return -ENOENT before touching ACLs or the mode so
+	 * smb2_open() takes the normal inheritance path.
+	 */
+	if (type_check && sd->dacl == KSMBD_ACL_ABSENT) {
+		rc = -ENOENT;
 		goto out;
 	}
 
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

