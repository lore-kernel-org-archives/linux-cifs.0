Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798077804;
	b=VXJrdkug+RQGqqfMv9QbBjHAokuqcttUlneO3miN7dxvjI/63dr+1yL0R0B2wnb0YOCG
	 oEeHhBt4hnE5KYxDQ0gq2rivbI+cVOmDcTUIntYYU5kES20skIJA1wvdXgA40tEWXY3fV
	 eZuS4o7D2YV6QDkOwaAD9K1fNu0DYqWpdMx+d0bCEDfm2DouovNyotjDNat3b8Eqeui3p
	 7FctR58cQuwqCyNwLxCHz4O2fkWDxVMEX40irHcZK1+cZ2ftzuMXd38UvVmJChQ8YuFY2
	 MwV6Lh+u5/UVHUNqYHkS33urE0fmR/x+n7dMyAKWOIcw6d8lhCpJaXbhXW3vAiimlwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798077804;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=eHI8LjuTpNfmCsboo+mNllYCcVmWQxOd3fpIW+wbRUA=;
	b=qS+V7Q8bqvRzlH4ODkAauBFkDToOnogy6muAZJtWJvPlRQ1s01M7YNAgBilN1uiePh9v
	 Fu8KPNZNfzDSrwbz7h0SGQAMI5sj/EO/ezKaGqbLeI30iic6e9kZAyXbcNaJTp/pVKRrV
	 VYGCT4EJn9l+khUWxQqgsP6mfpArKQZDB4lh42bOa3RY6gNtoyhYUh/jAHcWRPxLb/nOP
	 nnvaNsUWwEY0FODnNg6XqSigkZsSZmfBJ0rsTth7BEu8QZmTis0/R41Rq4km9DcvmN6VG
	 y5NLJp9ObQt2VHVukQlKQPhvomGcDRMkc9qZDq44mZGXJdc24BpeOcpYFkVLdLR0MTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=al15vpLH;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BBB8606A31A
	for <linux-cifs@vger.kernel.org>; Thu, 24 Dec 2026 02:03:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2BBB8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=al15vpLH
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f7a7d28898so5374385ad.0
        for <linux-cifs@vger.kernel.org>; Wed, 23 Dec 2026 18:03:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798077802; x=1798682602; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eHI8LjuTpNfmCsboo+mNllYCcVmWQxOd3fpIW+wbRUA=;
        b=al15vpLHm8Cm5ZR31lzNWoZ1aVhrHtYnxX0zt1YmTlu1smQ7tW50kjEIOa3qja7L1D
         /Uxt0eFueSqO76PVNDy0OQeRyz/nmugTd1PlHJD4yti2coS8FDYYHrPcTy17bU/BcCiA
         oeoBBPdlGWL0/yhG96iplV/VK6leeFKalCOjlDtc1byWtix/DyK9lS4t+7+ybtHivZFB
         vPjz7mkhNP5dCcuQj7m8JMwYXKfp+omepV9jORygFs9V95UqHZnt508B9D28ywe/1EyQ
         nJzY+udpG6iMocsA2PnomX5ujhfuPodqkugU/rpNXtlaJ1H6vcomsWtTj2rSwv/BMKBR
         6ULQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798077802; x=1798682602;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=eHI8LjuTpNfmCsboo+mNllYCcVmWQxOd3fpIW+wbRUA=;
        b=i/bp+MsURABE56etkl9ufl9WhAqd1abHXhZIQdcDnIrc5TsDZgwJiRTr7QqLeHwBMc
         HkQdrwNpazgX4D2Ql7euxbIanBBdmTxZaVYzkhqQnO0/FKNlB/8ARwzdJaqjFIWQP4d3
         buxxiMri3MQLCYeO6vMcS3OsqWkU6DoOpkNyy3U5JYvfqrWEUCb9c3jEm6AXwL9T1/cz
         +TPJZlbyUwDRt5P4ZThytu25fzb+4C4KBQqnVXOJ03+jrVMK8I2iAw8Ud4fslAHK10N5
         7P3CBQInuzK1rZsBmxaaQD4rufx5BgYmBsKaYIEgCL1r8JFxb8sx1ETAul+FcdaxPa5K
         XZ+Q==
X-Forwarded-Encrypted: i=1; AL+hErEE5vpUU5N3PGf07SrIlT6SFk35Cy+v8PY+P0W0KB2R6BMLbcf9ThktL2UMrl7cCfUFe203QYeCjucA@vger.kernel.org
X-Gm-Message-State: AB4q+uF9eSlIfEG0y43R9Of8PyQqdSNkw1+RBko9b3EQPRQsv8oatHPH
	aU4ZtnMz99nKeMyJq1ZmQsm8zOGxLGtI8epPoTkH43MLA9qXUMUAMsxq
X-Gm-Gg: AZFdTZf6TgCRzd57DZrrYi/1guzbkS0bx9BDDoJL1kkWhKqm+j3Zhauck6PyIR5oQ5q
	yD7LBLPNWHMVpDaUHQo+O6dkWQb9Jl7av2NSJnn2rPlJR/83rP2lNYl3/5Fn7iQQexytgJau+Jo
	HmAgBbP4Il5nHpINZZ+UMdYS83wDocape6DhSejgdywOinXLATpEIFBX7QbOhyXYrZ4cdgISFu8
	Ht7TWbybRq/QiN5X738BORwg3mjoo87l7nMDXKJfQWj0Df3sJAs6myV5mUNFrM1bGHvcjPQu9NW
	zuz8TCIJ+1zG3UEUK1yRyrAbC/qRwKBKpXJIISkOrEJs9zO+A7XW3RpPiCODJ5Zchmb5WYQBbS3
	6xqn497wTMrQFGwsCm6h2SQ2zEZivj6QTyGEUE8SeXIiTWHh14X2Q0M8Zc1OQi7qB6szQbe9Cqa
	1HXpeZBD7jIHKZm2SS2+fWLXaZ5weYbEt+8TGQVPqwU/Kfxh0ScW12H7rwl3SMvhscOEslbfg5H
	SvKHdMgyE05OdWtF1jebxSv1JcYDve3lwwfzJNQtT5/m2aOdFljwpe/S4nfYSVlifMsC1PYy3KV
	nLNTD7C7/2fSFxQ9IFhODLW4PIe4l5IAGGpzpvXSj8MfEFXsYQLh7G48x3LNSIyEZYfcxtb96+P
	igcs3qwsma0WMqfG8DNr8QyS+xROjmnGGg8F3lh8zWeB4ReyJ1JQ14yE=
X-Received: by 2002:a17:903:950:b0:2f7:2723:668d with SMTP id d9443c01a7336-2f7721290c0mr64835775ad.32.1798077802378;
        Wed, 23 Dec 2026 18:03:22 -0800 (PST)
Received: from Dangel ([119.67.6.144])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f746e666d6sm73605945ad.56.2026.12.23.18.03.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 18:03:22 -0800 (PST)
From: Hyeonwoo So <sid753855@gmail.com>
To: linkinjeon@kernel.org
Cc: senozhatsky@chromium.org,
	tom@talpey.com,
	chenxiaosong@chenxiaosong.com,
	linux-cifs@vger.kernel.org,
	stable@vger.kernel.org,
	sid753855@gmail.com
Subject: [PATCH v13 1/1] ksmbd: strip NFS mode ACEs from non-POSIX SDs to block SUID injection
Date: Thu, 24 Dec 2026 11:03:09 +0900
Message-ID: <20261224020309.500-2-sid753855@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261224020309.500-1-sid753855@gmail.com>
References: <20261221051409.1009-1-sid753855@gmail.com>
 <20261224020309.500-1-sid753855@gmail.com>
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
 fs/smb/server/smbacl.c  | 64 ++++++++++++++++++++++++++++++++++-------
 fs/smb/server/smbacl.h  |  3 +-
 3 files changed, 59 insertions(+), 15 deletions(-)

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
index 25a7e3c5e66..033cc5157ca 100644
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
@@ -1520,7 +1556,13 @@ int set_info_sec(struct ksmbd_conn *conn, struct ksmbd_tree_connect *tcon,
 		newattrs.ia_mode = (inode->i_mode & ~0777) |
 				   (fattr.cf_mode & 0777);
 
-	ksmbd_vfs_remove_acl_xattrs(idmap, path);
+	/*
+	 * On CREATE, if stripping removed every ACE and the DACL is now
+	 * absent, skip ACL removal so inherited POSIX ACLs are preserved.
+	 * Owner and group changes still apply via notify_change() below.
+	 */
+	if (!(type_check && sd->dacl == KSMBD_ACL_ABSENT))
+		ksmbd_vfs_remove_acl_xattrs(idmap, path);
 	rc = mnt_want_write(path->mnt);
 	if (rc)
 		goto out;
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

