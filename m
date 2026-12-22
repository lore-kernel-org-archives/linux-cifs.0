Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797914348;
	b=mxNvIXwmXwTZd5JCccHlA133o6i4PdVCBa2c/o88jBOaIqqUnJDF0RRUmOFS+fYcyq2+
	 KNq82vzijiNAQzl72JKH/rkcx3Pqhvz1wxvsqXgDEFB48MqmHxDCiKRyznpXB0k5y8Fyh
	 9FLvTt4Kk3gLmDapwpdD1tzQJoIYEp0juQcPc1SvyBOvAkl8d9I+MUx3XVASFlUh4wSxG
	 1qANOWVAMEyP76DnmZpxmEkNgymGmCNV+cSupTIiVIUp+bSaviTSD/QlCmm8Jp+8ab+61
	 u2+u5kUSMfoHtfHNerxc9aMqgBWEaGnuLkbOJpFfC16MNjlhfHv1OdbctrBZ6O9uyIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797914348;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=8S7g/N61AgaUd1FcuncOz4NSuMagfeGLUVT4LXd0iCk=;
	b=pQ5AEt9YXwxKYP7uafUXFo7XnMPkn1tEy034Fbneqx0pZf1YVxUVIso5Q0W6Q8bSUywy
	 bxnJC0R/Bh+5eYC0C771MGMeSEztr6xXOlL8w2uiQjQTNdd2FywcLeAuYhMePO/73f8Cn
	 PVJsCGed65fPZtJ2DASU8vOdfRzu2g194yuFXIpKoImxvRucEoC1MFGyqXuq174PJr4qm
	 Zc/hDpXi0d3NQTNcNcteSayaq7yVxRfhxPGiPRJux6OyqPWglUGVnO/yEUzLHMsaNYcvA
	 ItlqvRT7ANjWK9NyS00qF4kcGqmIw4TdLgzaODgjL5u+2wD+l0s05/jU4+5LwyeklLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QSqAjh64;
	arc=none smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DE0E606A334
	for <linux-cifs@vger.kernel.org>; Tue, 22 Dec 2026 04:39:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DE0E606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QSqAjh64
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3b43d30822fso170777a91.3
        for <linux-cifs@vger.kernel.org>; Mon, 21 Dec 2026 20:39:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797914347; x=1798519147; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8S7g/N61AgaUd1FcuncOz4NSuMagfeGLUVT4LXd0iCk=;
        b=QSqAjh64Y78iOLh8X9jQvbWZfYm9NsX02mP3598h2fdwCL9M49qYfEhrUGAzA3z8ed
         Kkjw7+njGnt32cAnJ67FXyLCKlkAPSlxzqUDrk+X3oBCeKMjICu501zFGSt3LzFae7/B
         ZFZCPhIHGEVgDWqZf69XKMo5Jp4VH99lSh1n5ZoeKlzzTj74jhANVP5ubsfsvRsnKDp+
         jRabkKGL6nwl9+FSTlNvTIRpja2o+NxB5GspbYwL6m7Y1QNIY3GVkZl9EkvJXGaKEj6F
         n7aPEYCdrFl44ciLjlHO5F/uPpXETTLjqiJHSOyG7rFzutjiRS8Qks5gkJ735uciDSCC
         JfWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797914347; x=1798519147;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8S7g/N61AgaUd1FcuncOz4NSuMagfeGLUVT4LXd0iCk=;
        b=MSiWWLqsqgEHty8tqbwoZP0zGyRNfdBo73YCzWD7RL5VtzbDzgtu+ZQPk+T0l/gqv/
         XYVVC4dOf9gI0PiopI6wCA091unJvKQDxjg4RVJxL/bGEQbWOCa3IobF8xJE3d6I9lYH
         HMxw83hWeAFfOyaR7AHy1SW6cMAzY1grgIa79+Mx60PzbbYHZOOBbPz5bY8q+ru6Luaj
         3uyWeEHDSlzWknGXmtlvujJPeVMtSvdtFuSGTekdwMmwP6x206xz7cldVIhcx6s3iQga
         URvEHTYtwfBc3YYMNZPxt1ENM+G9Y+kaB7VruOUTZTX1v/W7kkgJC3luNFKdRZpvVak2
         nTCA==
X-Forwarded-Encrypted: i=1; AL+hErGQE62Gi8RZ0RSPW1ePnoLMR7VMXjwEV6suFn8wrldVfVVIcL5q7hxRHEMcSMSBAiTILEOCwjijbK/5@vger.kernel.org
X-Gm-Message-State: AB4q+uFBgfSVwmN8InAZq4DTyUV8W/rNJUKvhHATt+LYjBFCaHMS8Q0m
	FUx1L/peDBeUkHQ/pEPOgMzwEsotnV/gq1KqmqI9/HWRz2vnMHyxGmHq
X-Gm-Gg: AZFdTZeQNp9I3a4mT7P0C8vYjsZu6zeYCI0SX+kRxKKN0Gtnny2MYTbCtpmoPfdX/+Y
	sXzEc00qiDjFaty8BOZ85cpeKVf/ulGbAq/lNimYjbwlXDqzyA3g62UwxNSEpir0LqysXWLEPeH
	D68zSuxr9FpGzx+D2I0HC93KTjG+DlF5pM4BVRZ46pM4MNfBK1Ke4gHpobeCKnknba4cCIFvIXI
	V6KBkpsebLmIf4vWVdaGQ8WDswHD05vPdwEotooiUZlapz/2L/71ENCbV8MCGzcHTJeZwIpi5Te
	3pKnWzVuEclrlf68KihbFf7wthr7fw5l79GF+DChpVBkF0PgknQPvNOqhwujfHh+cQaY4X/Y3e9
	wAjZOe2IebpiwiwPb4L2v2/sMk9dU0vJb0crSfgfayF7Y/Lh64PToRZmsonYfR3pMiqaD4jYD9F
	CrKDSJWD8jhQgbcqbpi3oAukDvDRczjwKdYdCvEzFeNrIHaR5HWcEgwUXvDUB/Hly4WTBhrooLH
	UDCGFomzwBnKwyAK5xINm5u401c5/j1790t8G4gG1inqFwpoCcniBDni+B14ZAOX1MHyr7d7Ce4
	iwOydntsuLiY1P98VvHESm8osDGC+rsi4yu/fJfYjh53z6O6pXgNSTSWmgCOsAmNkRtLOfV5BH5
	bIYyEL7UHrNz/3J65ecTBJzWZ3mhqcnUymLF7U1KvVc2yLe9sbB4a+EU=
X-Received: by 2002:a17:90a:9513:b0:3bb:746c:b4b1 with SMTP id 98e67ed59e1d1-3bbbaf8e8d5mr657225a91.3.1797914347242;
        Mon, 21 Dec 2026 20:39:07 -0800 (PST)
Received: from Dangel ([119.67.6.144])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7aa48546sm5409705a91.0.2026.12.21.20.39.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 20:39:06 -0800 (PST)
From: Hyeonwoo So <sid753855@gmail.com>
To: linkinjeon@kernel.org
Cc: senozhatsky@chromium.org,
	tom@talpey.com,
	chenxiaosong@chenxiaosong.com,
	linux-cifs@vger.kernel.org,
	security@kernel.org,
	Hyeonwoo So <sid753855@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v8 1/1] ksmbd: strip NFS mode ACEs from non-POSIX SDs to block SUID injection
Date: Tue, 22 Dec 2026 13:38:49 +0900
Message-ID: <20261222043850.2458-2-sid753855@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222043850.2458-1-sid753855@gmail.com>
References: <20261221051409.1009-1-sid753855@gmail.com>
 <20261222043850.2458-1-sid753855@gmail.com>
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
(ACCESS_ALLOWED, num_subauth == 3), applies the full 07777 mask
(including S_ISUID/S_ISGID/S_ISVTX), returns early via the
cf_posix_mode check, and leaves the ACE in sd for ksmbd_sd_encode()
to persist in security.NTACL.  On a non-POSIX create this has four
effects:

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
parse_dacl().

In parse_dacl(), when !posix_open, skip mode application and
nfs_mode_found but still set cf_posix_mode as a signal for
set_info_sec().  The original ACE-matching criteria
(ACCESS_ALLOWED, num_subauth == 3) are preserved so that
ACCESS_DENIED NFS mode ACEs used by cifs.ko modefromsid mounts are
not affected.  After the DACL walk, an O(N) compaction pass strips
only the matching ACCESS_ALLOWED ACEs from sd->aces[] so they are not
persisted in security.NTACL.

The early-return check is changed from cf_posix_mode to
nfs_mode_found so that non-POSIX creates continue processing
Windows ACEs and building POSIX ACLs.

The existing check in set_info_sec() (cf_posix_mode && !posix_open)
remains reachable as the signal that an NFS mode ACE was present:

  - On the SMB2_SET_INFO path (type_check=false) it returns
    -EOPNOTSUPP, preserving the behaviour of cb19d0ef4513.
  - On the SMB2_CREATE path (type_check=true) it clears cf_posix_mode
    so the create proceeds with the Windows ACE-derived mode, avoiding
    an orphaned file.

Tested on kernel.org ksmbd-for-next
(commit 14be9d75aaad ("ksmbd: do not overwrite a delivered ipc response")).

Cc: stable@vger.kernel.org
Fixes: cb19d0ef4513 ("ksmbd: apply POSIX mode ACEs in security updates")
Signed-off-by: Hyeonwoo So <sid753855@gmail.com>
---
 fs/smb/server/smb2pdu.c |  7 +++---
 fs/smb/server/smbacl.c  | 52 +++++++++++++++++++++++++++++++++--------
 fs/smb/server/smbacl.h  |  3 ++-
 3 files changed, 48 insertions(+), 14 deletions(-)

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
index 25a7e3c5e66..cc91c081821 100644
--- a/fs/smb/server/smbacl.c
+++ b/fs/smb/server/smbacl.c
@@ -385,7 +385,8 @@ static bool smb_sid_equal(const struct smb_sid *a, const struct smb_sid *b)
 static int parse_dacl(const struct mnt_idmap *idmap,
 		      struct ksmbd_sd *sd,
 		      const struct smb_sid *pownersid,
-		      const struct smb_sid *pgrpsid, struct smb_fattr *fattr)
+		      const struct smb_sid *pgrpsid, struct smb_fattr *fattr,
+		      bool posix_open)
 {
 	int i, ret;
 	u16 num_aces = 0;
@@ -431,10 +432,12 @@ static int parse_dacl(const struct mnt_idmap *idmap,
 		if (ace->type == ACCESS_ALLOWED &&
 		    ace->sid->num_subauth == 3 &&
 		    !(compare_sids(ace->sid, &sid_unix_NFS_mode))) {
-			fattr->cf_mode =
-				le32_to_cpu(ace->sid->sub_auth[2]);
+			if (posix_open) {
+				fattr->cf_mode =
+					le32_to_cpu(ace->sid->sub_auth[2]);
+				nfs_mode_found = true;
+			}
 			fattr->cf_posix_mode = true;
-			nfs_mode_found = true;
 		} else if (pownersid && smb_sid_equal(ace->sid, pownersid)) {
 			acl_mode = access_flags_to_mode(fattr,
 							cpu_to_le32(ace->mask),
@@ -499,7 +502,31 @@ static int parse_dacl(const struct mnt_idmap *idmap,
 				((acl_mode & 0700) >> 6) | 0004;
 		}
 	}
-	if (fattr->cf_posix_mode) {
+	/*
+	 * On non-POSIX creates, strip NFS mode ACEs from sd so
+	 * ksmbd_sd_encode() does not persist them in security.NTACL.
+	 * Only ACCESS_ALLOWED ACEs with exactly 3 sub-authorities are
+	 * stripped; ACCESS_DENIED NFS mode ACEs used by modefromsid
+	 * clients are left intact.
+	 */
+	if (!posix_open && fattr->cf_posix_mode) {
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
+		if (!j)
+			sd->dacl = KSMBD_ACL_ABSENT;
+	}
+	if (nfs_mode_found) {
 		ret = 0;
 		goto out;
 	}
@@ -772,7 +799,8 @@ static void set_mode_dacl(const struct mnt_idmap *idmap,
 
 /* Convert CIFS ACL to POSIX form */
 int parse_sec_desc(const struct mnt_idmap *idmap, struct smb_ntsd *pntsd,
-		   int acl_len, struct smb_fattr *fattr, struct ksmbd_sd **psd)
+		   int acl_len, struct smb_fattr *fattr, struct ksmbd_sd **psd,
+		   bool posix_open)
 {
 	int rc = 0;
 	const struct smb_sid *owner_sid_ptr = NULL, *group_sid_ptr = NULL;
@@ -830,7 +858,8 @@ int parse_sec_desc(const struct mnt_idmap *idmap, struct smb_ntsd *pntsd,
 	if (pntsd_type & DACL_PROTECTED)
 		sd->control |= DACL_PROTECTED;
 
-	rc = parse_dacl(idmap, sd, owner_sid_ptr, group_sid_ptr, fattr);
+	rc = parse_dacl(idmap, sd, owner_sid_ptr, group_sid_ptr, fattr,
+			posix_open);
 	if (rc)
 		return rc;
 
@@ -1478,7 +1507,7 @@ int set_info_sec(struct ksmbd_conn *conn, struct ksmbd_tree_connect *tcon,
 	fattr.cf_gid = INVALID_GID;
 	fattr.cf_mode = inode->i_mode;
 
-	rc = parse_sec_desc(idmap, pntsd, ntsd_len, &fattr, &sd);
+	rc = parse_sec_desc(idmap, pntsd, ntsd_len, &fattr, &sd, posix_open);
 	if (rc)
 		goto out;
 	if (fattr.cf_posix_mode && !dacl_requested) {
@@ -1486,8 +1515,11 @@ int set_info_sec(struct ksmbd_conn *conn, struct ksmbd_tree_connect *tcon,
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
index b14bbae6ab4..43c0b484e30 100644
--- a/fs/smb/server/smbacl.h
+++ b/fs/smb/server/smbacl.h
@@ -84,7 +84,8 @@ struct posix_acl_state {
 };
 
 int parse_sec_desc(const struct mnt_idmap *idmap, struct smb_ntsd *pntsd,
-		   int acl_len, struct smb_fattr *fattr, struct ksmbd_sd **psd);
+		   int acl_len, struct smb_fattr *fattr, struct ksmbd_sd **psd,
+		   bool posix_open);
 int build_sec_desc(const struct mnt_idmap *idmap, struct smb_ntsd **pntsd,
 		   const struct ksmbd_sd *ppntsd, int addition_info,
 		   __u32 *secdesclen, struct smb_fattr *fattr);
-- 
2.53.0

