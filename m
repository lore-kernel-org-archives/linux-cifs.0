Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797951203;
	b=ZsSKQKrhSQ3QuoW8qu0egfokoZZKKQIFQymQ5TSO/UATO4fn44YQRqvoEC7vnnOEP9rH
	 5B/3JYwTwzNixMSSNQuhUji3SQi6vFG2kLFQxcXy2FSG41iYy3yHfGH7MrMaqh/hSGaBa
	 wQoBua/1Lcmw6gztspBg+pkhdPvw2wSBia2wxZkaJU85dQHY0pLPYIdKRA50oN/6wh9/d
	 ZeJ/QcAmSOQ7cM2SAl2bmQJ2CsuuskrFZ7imSgFmsDdeIh26e9W3ZdmKyK1QISre2ybzh
	 hrWedYPKQ4Iwb+groI48nhunK8+o12nxScn0XYkTjy15FaGTfvpybs64fJ+0jM7XmFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797951203;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=BoQk94fUAVDGsCuB/GohdoXynjU8XXkCyjSWDMXELW4=;
	b=eKjk1Eok4VDCXdqskOZQCMrcF5f9FgtXwUWtS9AEXSM2td+dcvl1BgEELYR/IyoWpFdW
	 uUTw7xFuK5xgzXF1HBkc5hW+wlAjfaRfdIE3pwrs+oU4HXKPt+3D1j2i/TCZvVkHti0tM
	 s4PLYErk1eQTc6nat3ZMswKQmuKki66YzWmVp9zTFyq8YrMZ3XJqdmoUlAccRv0wihl2R
	 Qmu0F4zUBdrb6xJQ/dUbJqYB6jQmSshc0yASoNKDU72r4BrjglsBSBifAB+QkWZvoWQNi
	 TAi/cFoMF0AAeufMq3FRD4R4sQa9DoxDGyesXEOxqPtL6ZrSwoWmBPCizC2+MBvkaPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rRwPKKwa;
	arc=none smtp.remote-ip=209.85.215.178
Received: from mail-pg1-f178.google.com (mail-pg1-f178.google.com [209.85.215.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC000606A31A
	for <linux-cifs@vger.kernel.org>; Tue, 22 Dec 2026 14:53:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC000606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rRwPKKwa
Received: by mail-pg1-f178.google.com with SMTP id 41be03b00d2f7-cc4aa18f9afso387049a12.3
        for <linux-cifs@vger.kernel.org>; Tue, 22 Dec 2026 06:53:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797951202; x=1798556002; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BoQk94fUAVDGsCuB/GohdoXynjU8XXkCyjSWDMXELW4=;
        b=rRwPKKwabkMZJSBp9ZEga0zZfC2VA7WgiC7f4531dDW38IhKopGagmk79VHLHHgXak
         DYuFm/WyDJjYEIHOOh/ZmOR6ys0mtdFC1MWVgXnCXPjgPj/VMeahVbWu33FGdAqp8nK5
         Fu5caUDglA/Qcx1AZWm+kZYrWNFykkTNoSCUWvneKCFaCOFk8tFMnbIR+JMnINY4NvCj
         PheVSF93qC+48ggSdNde56rbDbY6/ILDUHxbBisN6nkfF0Kst2pg7J74wFdPSRXH9Hba
         0huDN7NIrxzDzgxcBacqN8r2cGvg8Ax0RuYqolJ0EHWbsKLxVFPmQVMdNr2BA6H5QwaD
         wobA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797951202; x=1798556002;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BoQk94fUAVDGsCuB/GohdoXynjU8XXkCyjSWDMXELW4=;
        b=u+0044iQN8Jp306YSfUhP5O/Yr9zsQ3n2nWa+4SQKI0JDHZcaDGJ+yt7/feXlOwniM
         rBOKbiB2wupk4tXFgkWpkBHpwzi47cnzlOPdnegvNYxMITdrKBsfzK8qjGpNpaVzP+eV
         75vDnHkFROnlB55hYUSjEDB1nZb+LQcBMK5rblP2YMIN6/apKQukEFrM/zZdSEfZQRW5
         0efS3hhPHOe9GaGESuvvMynbD5Hl4aX3jADONOdlD+rFVnIoRLjy1SFtFuMODwY6peIO
         wkzylzY9dpHxKi2pbd9XwmiQ7XWRKK1xTJTkHGxgIM+fvKRUrP+S8pa7PiPRS2zLBgK5
         8XhA==
X-Forwarded-Encrypted: i=1; AL+hErGeZHciZfF0YU24i1ppmef4pKgos3BfBpRY2l6CFW4xxitUakU8n5klrWIVuU38eoCAmDrDNBZ1r54U@vger.kernel.org
X-Gm-Message-State: AB4q+uF8PAE+18oMjuTrN2Gyl6FNKzhqki01y+ENO5TWCX/JoXASVLnL
	G2I0SGaDeSP2HRf4I2xGDcNGD35EVRL/FZ3gOKkSsjtoWM+VL44pfZjU
X-Gm-Gg: AZFdTZegwhdSHbTKDNbmxOxMnDX/+XYI8a/VWin/kR9NzoaIUcG97vnrKGoDU/LMewM
	FFWQ8VHOK3WLb2fqeP60IMneshPHvJv/Y6L23AkzxFgLnZ2R1YevJpe8onAP2EGDN2leD1tJm+Y
	e6nzluh6+tGNCr+kWESxnUmS9Qs0nxhZuEU0JcT4rNhanqrF++lp8uNJD6DUtJ8B8UrezunUpvT
	RmwnQzIpEd0YMZhAhj+UjoMZMSykVymtovbkgfas+Znwp6Oht/Na7lzm0HOHVwG3spu54XgHh7W
	yqQ4+37p0XyYuHvh61m6bzE2fpSug+9y8DRucWiauCs4KTXidbmr5X0oLLR481v9oe5fZZEd3JD
	FNOEfOuW70W+lMHbdJ0G98MKl0VThaHdjYEmZ1LFs353G3yQQPRUYuFCUPSNkVBrcSl3XiS7f21
	Wyx1i6SoZiqaL0ALklKKuwIQ4a+vQ4zOipFhu8Wu0P/U9LIPyRsJVGmnrHipyoDpuNWuZAkLMr3
	x954n6pA6elhojy2V6MTxmzLnoGsL35VofcsVUD9SS+SI7cCXIdx8mrE83y8pI9WnAHPd2KM6dx
	B3B4LfCVv1ZZEzejOlEYzllXuCfvi8GcMalAOudcZK7/tiOWya5a51MEiGm0jXfIV5/UjhRS+QR
	DOTKdbnKRJhgbHrZYcknDLW3pif1C3qSVzbI9h39i7GBCfGMNH8FGt80=
X-Received: by 2002:a05:6a20:7491:b0:3e2:3392:53f1 with SMTP id adf61e73a8af0-430dade047dmr2457259637.5.1797951201830;
        Tue, 22 Dec 2026 06:53:21 -0800 (PST)
Received: from Dangel ([119.67.6.144])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d361551sm9173083a12.30.2026.12.22.06.53.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 06:53:21 -0800 (PST)
From: Hyeonwoo So <sid753855@gmail.com>
To: linkinjeon@kernel.org
Cc: senozhatsky@chromium.org,
	tom@talpey.com,
	chenxiaosong@chenxiaosong.com,
	linux-cifs@vger.kernel.org,
	stable@vger.kernel.org,
	sid753855@gmail.com
Subject: [PATCH v11 1/1] ksmbd: strip NFS mode ACEs from non-POSIX SDs to block SUID injection
Date: Tue, 22 Dec 2026 23:53:09 +0900
Message-ID: <20261222145309.519-2-sid753855@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222145309.519-1-sid753855@gmail.com>
References: <20261221051409.1009-1-sid753855@gmail.com>
 <20261222145309.519-1-sid753855@gmail.com>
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
 fs/smb/server/smb2pdu.c |  7 +++---
 fs/smb/server/smbacl.c  | 56 +++++++++++++++++++++++++++++++++--------
 fs/smb/server/smbacl.h  |  3 ++-
 3 files changed, 52 insertions(+), 14 deletions(-)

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
index 25a7e3c5e66..277bf5a11ac 100644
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

