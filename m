Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798078886;
	b=R5fBmZspW1cHiee6GEcSSDHogKe3JNBfKNAC7ExjUOTwgRVRPiNFXqa1JFHoIQ5tB+VR
	 x9ke5Pxfoxu6rTRKqvbJJRjXx5OoO1aknO0F0oL5vl1rIVrZ3Sa/ZFou9sppo9v3R+4JF
	 4mkm00uBBndWg5rGLTt10e94xYEjHBQwp7FuYtS1FTZvlll2kvgSnreAr+lte53CpCPS6
	 FUyQJG2FKz1/tkRKSzSysNP2wU8k0a+9ewKjbql3/W4oI4ClKfQdxfdd7ikcaQ4XZNqtX
	 aBNJgkLLxUjpNe6WLjLB2TncDQunvbYnqjmr9FlWsk47uqaqY+0VQMbXytbTbagb7gQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798078886;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+gQcxgfaMH/DzdnAWT+YaYZY2zzIGn+myVsB66zfdhI=;
	b=g+lApzsd94FDEyXfVdfY4e2FOxsyXQK9TlBhY+qk2RSyOubu+DcAYyxL5vB+LHmf6QCo
	 O3A3ErKpMcHzO9sbw3++jwbwuhF5uzzBC8LZGOAchI27In574auCboB7BfjQfFErOvy8y
	 4FuP5AHvQ4ZOEO86jsR57RnTc46d9qnER8TgkYaU5EReuFD9L9syNY2VMW+3nYisZTOIq
	 KnS63xXzAY/qlDEP/5zKyCqKzQciUu/zPr0W/T5/JB7rfzfz79k6AhkorDa4IxFrwK9W0
	 lkQ+Uajlw0OFx20HTA6kq4YUZWkgjY96p047bBs6uBZ3j7IymIG8Noydyfu4RQUtS4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A6jM+kNp;
	arc=none smtp.remote-ip=209.85.216.52
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B85A3606A31A
	for <linux-cifs@vger.kernel.org>; Thu, 24 Dec 2026 02:21:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B85A3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A6jM+kNp
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3b931543721so1427312a91.3
        for <linux-cifs@vger.kernel.org>; Wed, 23 Dec 2026 18:21:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798078885; x=1798683685; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+gQcxgfaMH/DzdnAWT+YaYZY2zzIGn+myVsB66zfdhI=;
        b=A6jM+kNp3cTAdMeMkmiMhWvLfwfQ6Q7L4VZobhWg6CRETjML59o3lq9rpVmp9adLPO
         NZjGPBygAg6GFWfk+QtK5aNo+ah3YjezPvesdUYtS1FTOAMPW8T9IH4XVU0H0yORpg2F
         uOgIcCpmro30WLHbLr0t6QyNlT4dqV8g3+xrQj+BOEHU8rpk4u1ugP4U9ZfRIpMQ5yEr
         udDSKC5PFrsLmotZNczEsO3EW8cMPTc9dHWqJJv/7hRJo0rjHgEhKA1q3pMlqIwEPD/O
         aX9A1SsFVCl7dRHqVzWSS5RxguOhe1VBltIIRxMcsI7z5OiLgm2mekv4XOJa9UHtzngq
         /c8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798078885; x=1798683685;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+gQcxgfaMH/DzdnAWT+YaYZY2zzIGn+myVsB66zfdhI=;
        b=qbvowxtH9tWxXfvY/Jn82CsEssZ7DeXc3J+CJRhhwSYnOPkx1sHWHUB6GsmAZ10Isz
         wkLmf21B6SQoBy0dbLDGkCSoXpVTy+PrfY2YYwjfgpGOkO2h3u9/Bz7gS3ASVjBKb8OM
         FpgvdamEsYF5v6xAZXAEfQUpj93NbiExIBAsoWCTK+OZbvUwDea7m5nTH6D4KQ7d9GCg
         gut3ydS8PdjHJw/2DFtS+sili9tjcI1vx1ZOUvQKDFCaiDS3V/6RFoWmyWyPLF4LsLSF
         wZdpTJr1vPXaSJYsxCuPfpFfbdf7uJqRcddngLib182BhC4EcEUQs6KPyMcQ6vkIM7LQ
         crzg==
X-Forwarded-Encrypted: i=1; AL+hErG7ClIXdc+WFJ2/q0NIU0Ds3ltBXUrlxZPqx1wAhnbLulFsgtnFVFVeQl2/r1rM9SPiGybEStwyT32r@vger.kernel.org
X-Gm-Message-State: AB4q+uEqq5s4zwV0dtnK6R7XlCfYWQjLN/2iugj4bUNxkPKIRmozmw9v
	eswPq7DsvpjiRGXXf1QkzgKHFtaRewGdkBaS70PbPKV+uSeJdMxhdHPm
X-Gm-Gg: AZFdTZdpGMiSuwxc+1I4tJbkIZTP9+8CkeftkBZJ3qUn7UYVbDmlVsfRTzNTkCVKkAF
	msHbe0XRVTbU6cr/BDO2QgJncrICySidekRLTTsf1Z97MRXef0OJ7GS4DdizGcDiUox+iycNaTz
	N8Pb64l6kmyQLNiwFCvUPey5ezp/6NZc5N467pM5bx21jPOLwfraIRF5SZiPFIW/jS322ylznbt
	sM8qqmCMpu6DqzKDnmCinP4eVa8wWnrBYkhDQd+p1iiSy7tKrSc/X3b6/nZqdAY0kocXPFwc51G
	za11xcVI5HsRW0bRcZK/eYQqJ9qnO44Q7KxgnnrJbSqvjKOpOCvMRk+OAaud0YIywHtyZtjC0NE
	BwM8qq2G7/KgGOuP+wLnnn8a9pgnBRaRZTB8WYF3a93F5N/zvpNfZSHF7NkuJJCSucxBHvYQHlN
	4N/s8wutt074nfI5PhuzPeYfA9U2WpKLGqOheHGB88e8IrL458iHO8+vQcl1cN3QSu2P4IjRPPd
	KOLTw/h2PqYq1Uns3CPLC7kJ6xeuXNUh3ifCmfsnzprOEjTkm89aiyYOGjOwYZExs9r/IfO12+a
	26Et/lK3fHd+/w1nSygQuDvBWgLu06X5ZsGlakM3QhyBSnrtYlhKWxpCDY9EJXU0rH/BmlyZvaX
	twYnbFS8X2I2lWlpPHv/Nqz0IZFd9rMGFPrm8FTPSTIKzyLeqUYe9LffBaiBLIWiq280OKYkbTf
	qJ
X-Received: by 2002:a17:90b:5590:b0:3bb:761f:5051 with SMTP id 98e67ed59e1d1-3bbbaeb7afdmr7010337a91.4.1798078884867;
        Wed, 23 Dec 2026 18:21:24 -0800 (PST)
Received: from Dangel ([119.67.6.144])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bba3ab9bf0sm8821194a91.2.2026.12.23.18.21.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 18:21:24 -0800 (PST)
From: Hyeonwoo So <sid753855@gmail.com>
To: linkinjeon@kernel.org
Cc: senozhatsky@chromium.org,
	tom@talpey.com,
	chenxiaosong@chenxiaosong.com,
	linux-cifs@vger.kernel.org,
	stable@vger.kernel.org,
	sid753855@gmail.com
Subject: [PATCH v14 1/1] ksmbd: strip NFS mode ACEs from non-POSIX SDs to block SUID injection
Date: Thu, 24 Dec 2026 11:21:13 +0900
Message-ID: <20261224022113.517-2-sid753855@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261224022113.517-1-sid753855@gmail.com>
References: <20261221051409.1009-1-sid753855@gmail.com>
 <20261224022113.517-1-sid753855@gmail.com>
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
index 25a7e3c5e66..30e98324bdb 100644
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
@@ -1520,7 +1556,23 @@ int set_info_sec(struct ksmbd_conn *conn, struct ksmbd_tree_connect *tcon,
 		newattrs.ia_mode = (inode->i_mode & ~0777) |
 				   (fattr.cf_mode & 0777);
 
-	ksmbd_vfs_remove_acl_xattrs(idmap, path);
+	/*
+	 * On CREATE, if stripping removed every ACE and the DACL is now
+	 * absent:
+	 *  - If neither owner nor group was supplied, return -ENOENT so
+	 *    smb2_open() takes the normal inheritance path.
+	 *  - Otherwise skip ACL removal so inherited POSIX ACLs are
+	 *    preserved; owner/group still apply via notify_change().
+	 */
+	if (type_check && sd->dacl == KSMBD_ACL_ABSENT) {
+		if (uid_eq(fattr.cf_uid, INVALID_UID) &&
+		    gid_eq(fattr.cf_gid, INVALID_GID)) {
+			rc = -ENOENT;
+			goto out;
+		}
+	} else {
+		ksmbd_vfs_remove_acl_xattrs(idmap, path);
+	}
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

