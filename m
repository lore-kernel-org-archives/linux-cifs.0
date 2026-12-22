Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797946803;
	b=0BJ+05kIpuFhfkRZwhUEth9Hv88mdtNAx2+YQxC5pVXOS39Ykb7wQNykhbK30VPiHf5u
	 PBNBkKhk1mSjaZ4N5TkeG2wFnj1AHZrOAGBDWV34W22PcKA+FVnvIiJ6qzASRgZkyYfJ7
	 cQlfLLUqbwsGaFm3Ibv1HMELOPcddkQUAlgB3jilLGAIwoot63ZecPH0y3lemp6SfT+Rc
	 WNjU4oMa4lTLRLoxWqctUOJMTBeU9kDCPP7Cj4yIBnnnecsyxHbJX8+Jt8/sQ8aKPmn5l
	 EY2KuNZJEBPFb/HcqdQNDZp7lAmhoL59vqp5YZdwCLSYkiTDf1OeBB0CEqy8bDQMOmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797946803;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=x8q8TrpEg9onXgPjOSL5PBHuXgBh49LeW6ttZEL78Vc=;
	b=t5araZWzIrnd6OCE7vE6KOsDX5T2uhOY8cS07VymB7zX9Yi4IEZ+ZechIhK+kmRAKzgP
	 aLoSY+gnohLgTz2npifuVNJSZHAdUyJSzBVWiGP1x6XfwqNbzge6VzZxDuBRAyxUAaGgl
	 dapo7QU+s4dOYRM90gXhA2JSRmsH/5KqEun75Bd/BzbSaEw2LF1/EtbWwROcSAuQvDqho
	 AFvIHqGDI6Fd3gAcULWTGE+FLME++xxllcdYq5OPjRqn/nyLCk1rSMQxr3+K3Fq/O+n1O
	 JhDL2QH9oin32dJlD+nuJmCfYsXwc8Jbpw07beyAKdixUdCv+PweMSdBbpAdgIed4Lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bhTh+0AR;
	arc=none smtp.remote-ip=209.85.215.173
Received: from mail-pg1-f173.google.com (mail-pg1-f173.google.com [209.85.215.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC62D606A333
	for <linux-cifs@vger.kernel.org>; Tue, 22 Dec 2026 13:40:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC62D606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bhTh+0AR
Received: by mail-pg1-f173.google.com with SMTP id 41be03b00d2f7-ce23d98e37cso280408a12.0
        for <linux-cifs@vger.kernel.org>; Tue, 22 Dec 2026 05:40:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797946802; x=1798551602; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=x8q8TrpEg9onXgPjOSL5PBHuXgBh49LeW6ttZEL78Vc=;
        b=bhTh+0AReLEDXsPTohrOoabtptuxNRX3SVn+ojXykuupG0XfSoGbaqQplJ5NnAWQol
         dd6OpIfVEuqBqkjFN1uEiqzcTgeS6SXtNItw8QSzjVwLn3yE4TltI+JJySPNNA8j1dJD
         +uRhGVciWo3svDc1d1ZGpXdII8Y4Xy2AZjUZKtBnkmCOPcbdHvg6tm4x+MqJNR39bZbn
         7JfpewxEmC50Mwci819PasuOvFErIVKabrPM258oLMWFPApt3w09vst1rV7iVc2Uv19t
         ZEEvgAeoj4hoM8xSNht8MCiwQuvrmEdibx7q+eYHGqKbO1dlEvxaiis16Iray1kEDa0H
         FUXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797946802; x=1798551602;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=x8q8TrpEg9onXgPjOSL5PBHuXgBh49LeW6ttZEL78Vc=;
        b=c09iu/nRzfRmzfK67VB7gJ6jgK+W5qhv7vhuzSmCf86DEC+w9rg3/FoH63ArAiJ5p8
         pnZQunKF7ML+PqzepaHrxgoqnaqfWYdBirkTr8kAy02FHkQwvEIxEn5QDXztH/0wvEZC
         mruTJt7tkDFyqH6qOyTcnaZBZpMxWthbeZ+AyxNZzL6XlJUZJ5nlOm8mTCsOhsklAIHR
         albrbBz+yQcUN5nAZXqV/Xv2h/Bm1WoMe7Z6AAEfnDAc1oLuQ3JpYgpHna6rzDf0FaYD
         EuoRT8+H8+4LkoYx340lEp1PHmcZ0QKCB+JseIBu0TWoYT7b64PQUxco0U4fA3P6b7hl
         olXg==
X-Forwarded-Encrypted: i=1; AL+hErGkLLmWr4PyPFuqlkCJ8rVq3NOp5ycqpGy1k3shc1O0mX518WBNC0dLAweKBjSs4TLrh/KIRWdtekvN@vger.kernel.org
X-Gm-Message-State: AB4q+uG/I5H8Ec5StkQ9QZgS2IP/E1QAP1DuGaG4eIJ4bcZJO/jwlXs/
	n2aKV8sia6FDjdfqN/Uy0MdHkl3PdV+Debv/P/6VcY6ksqKH9lJtfOKg
X-Gm-Gg: AZFdTZeTjzTNBimVHeN8CIGge2tsCkEdDxIdDjiSr4Mup2A/roVxLfY7+/9hlWnfo3h
	A8tBfQphxKtbAxljO/NnKCsSr6H716cAuhzP7ID5ZqUghsXiMUb3G25sq7QzPGVCjJPB/twji+N
	zZdx0A9znyD+iabDczFzLgVm+JaP70O6VovrOBiDXw09po3Z7AWjfTWmEU49jLQdokARoIm/2Rj
	A+8BaMoKFlpIvPkibqmHqi9oks5b5PMW2LhOMXJgzKM3LVnfNtsHf9c5UHFbYeumCXREJxp/3ly
	u3Hy4UxJlGUJzTZ+CNxQqkqHXDdllu/9M/JYUo19vBoFIg1xfnOo7JuWXeU4Fzmklo/p84FoU6z
	USyop4LyvHvmzMtMdkgQ/YT180rV7UOBZ04BF8Yu7IjfhJATCAPrSNUx/ylhTIMOnNSOG9bA9kO
	iOZbwgUJ2MzjOPRrAjY4aK8szUOEL2NWB4npJxHWXLP3HdaA8n50D0HAZSPvazC54a6mVw0hwXC
	BEjgOqH8RvVFQ7sTeAC5tlrzes+ZBCe/cIueypC3JGvo5iZLF1Nxk1o5vIr2oFNlwzxct9W/Sza
	hL6VFBNR6tAy7xu/j73iRav8+2vJwlFRd4gVxobe6Z5ou6RvhHbg+TpiT0VkKus57fHYzvY1IxJ
	eJ22URYjKPMRrOxqH1fSvGF6aqB6K2dMH+xc4ml5JrhnNr0HXpz1kPwFIfMAsdHCok6o9JS7czi
	Ym
X-Received: by 2002:a05:6a20:3d07:b0:42d:36ae:27aa with SMTP id adf61e73a8af0-430dce3b7bamr2244112637.28.1797946802073;
        Tue, 22 Dec 2026 05:40:02 -0800 (PST)
Received: from Dangel ([119.67.6.144])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce434e9e5ecsm4907118a12.26.2026.12.22.05.39.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 05:40:01 -0800 (PST)
From: Hyeonwoo So <sid753855@gmail.com>
To: linkinjeon@kernel.org
Cc: senozhatsky@chromium.org,
	tom@talpey.com,
	chenxiaosong@chenxiaosong.com,
	linux-cifs@vger.kernel.org,
	stable@vger.kernel.org,
	sid753855@gmail.com
Subject: [PATCH v9 1/1] ksmbd: strip NFS mode ACEs from non-POSIX SDs to block SUID injection
Date: Tue, 22 Dec 2026 22:39:36 +0900
Message-ID: <20261222133936.487-2-sid753855@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222133936.487-1-sid753855@gmail.com>
References: <20261221051409.1009-1-sid753855@gmail.com>
 <20261222133936.487-1-sid753855@gmail.com>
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
skips applying the mode, strips the matching ACEs from sd->aces[],
and -- when stripping removes every ACE -- returns -ENOENT so that
smb2_open() takes the usual inheritance path instead of storing a
DACL-absent SD.

This was found with AI assistance.

Fixes: 818336c6eff7 ("ksmbd: apply POSIX mode ACEs in security updates")
Cc: stable@vger.kernel.org
Signed-off-by: Hyeonwoo So <sid753855@gmail.com>
---
 fs/smb/server/smb2pdu.c |  7 ++---
 fs/smb/server/smbacl.c  | 57 +++++++++++++++++++++++++++++++++--------
 fs/smb/server/smbacl.h  |  3 ++-
 3 files changed, 53 insertions(+), 14 deletions(-)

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
index 25a7e3c5e66..3f3405fe153 100644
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
@@ -499,7 +502,35 @@ static int parse_dacl(const struct mnt_idmap *idmap,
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
+	 * return -ENOENT so smb2_open() takes the inheritance path.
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
+			ret = -ENOENT;
+			goto out;
+		}
+	}
+	if (nfs_mode_found) {
 		ret = 0;
 		goto out;
 	}
@@ -772,7 +803,8 @@ static void set_mode_dacl(const struct mnt_idmap *idmap,
 
 /* Convert CIFS ACL to POSIX form */
 int parse_sec_desc(const struct mnt_idmap *idmap, struct smb_ntsd *pntsd,
-		   int acl_len, struct smb_fattr *fattr, struct ksmbd_sd **psd)
+		   int acl_len, struct smb_fattr *fattr, struct ksmbd_sd **psd,
+		   bool strip_nfs_mode)
 {
 	int rc = 0;
 	const struct smb_sid *owner_sid_ptr = NULL, *group_sid_ptr = NULL;
@@ -830,7 +862,8 @@ int parse_sec_desc(const struct mnt_idmap *idmap, struct smb_ntsd *pntsd,
 	if (pntsd_type & DACL_PROTECTED)
 		sd->control |= DACL_PROTECTED;
 
-	rc = parse_dacl(idmap, sd, owner_sid_ptr, group_sid_ptr, fattr);
+	rc = parse_dacl(idmap, sd, owner_sid_ptr, group_sid_ptr, fattr,
+			strip_nfs_mode);
 	if (rc)
 		return rc;
 
@@ -1478,7 +1511,8 @@ int set_info_sec(struct ksmbd_conn *conn, struct ksmbd_tree_connect *tcon,
 	fattr.cf_gid = INVALID_GID;
 	fattr.cf_mode = inode->i_mode;
 
-	rc = parse_sec_desc(idmap, pntsd, ntsd_len, &fattr, &sd);
+	rc = parse_sec_desc(idmap, pntsd, ntsd_len, &fattr, &sd,
+			    type_check && !posix_open);
 	if (rc)
 		goto out;
 	if (fattr.cf_posix_mode && !dacl_requested) {
@@ -1486,8 +1520,11 @@ int set_info_sec(struct ksmbd_conn *conn, struct ksmbd_tree_connect *tcon,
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

