Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797910475;
	b=JJfFOKAF97OR7Xq3sXI4px/PYDn6xEk9Xd+9v2Tb1TdWV4MXxS9qSsv6JrTTBZgsV15s
	 3KpnMb/ukZN+G9azOMhPOxdl9Sj2Qu8AfX4rim1qTPm2IVXeEa60clKaewVQs8eBk8Nkx
	 c4IFZ35XHyH9Vrt+fm2vVR5uCB5GtJGd4l7WiGItGspf4fQWnxGRaauT8c28WP8AZBGwM
	 HbEvEO9yhsTRdaHg4FTV6AZyACO4PkrTUyObles9ac9GxDt4jEdR10TaRbHGIXAdoSU12
	 9UsISLCswLvW65/5mQ+o89jNmn5SyJtP1a0nadvkaYDHqkb2P9ca4jA9bHtU962ZPuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797910475;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ih9tmqLA3yZLwNs+SXdip0K4mZ9jbbhfqBxETf0zeSw=;
	b=VXj1ijSqr3+OIdVEnApBUDCs+Qr04Xl4UsZrZ5euVT5sB7kD6MNRCq257NiuPuC6Wv/i
	 uHOwnpa2fHYqr57PlKpYchT5VpEVSAUy0yGFAQBoN8aFmTrBC54kaNq3we4KkcBOhAOG+
	 EtbPs1BDDuSjsqH8au88Yt3vFNSaSxJdQ4L8cKDIcMFsHXKDS0hpO5kabyAYHIwONYVZW
	 WTI3BI5j8W441b+esa/Wmb9G48lHl/Mjo1VrNr1ZcdgkFosh1dX0+NHil6Tqytt4rU+In
	 xCI4ISI3A4XMxILvPI9i8wq2Dkz5PiINta9AiduqDeHxvob8eqhuHC2ymH31twQX5lQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SBQQ6FO4;
	arc=none smtp.remote-ip=209.85.216.41
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6312E606A31A
	for <linux-cifs@vger.kernel.org>; Tue, 22 Dec 2026 03:34:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6312E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SBQQ6FO4
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3bbada0ffb8so110074a91.2
        for <linux-cifs@vger.kernel.org>; Mon, 21 Dec 2026 19:34:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797910475; x=1798515275; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ih9tmqLA3yZLwNs+SXdip0K4mZ9jbbhfqBxETf0zeSw=;
        b=SBQQ6FO4vb9pd/PVYlkFQol21qJbWu4g4k24G+idmzXlBEFPvYbA2aCRt45K1yDFrN
         93329jkVhtcAwY5TiWifYLxxPUkheEz1ghuJidZLDGOgA4AWaa6w2a++0gkuCIuon834
         pN76cTs+HOD1p91HRt5VMuFJtMk6oz+nOqaWw4bO1o5nFB2FJMaImWGwQp0cBD4TbCyF
         OdX2Jau57VbsT41hnkwcTGOb0p/vZT+/69hSRO6RaGQF/Uj0mVVR7M+igqgnViR9xovf
         RPqcGV8Va8U4CjWU2NohHbGS7lUq5+av4mUM8773ay6YZJDRyVFmcGDl3fQ1C2lJ0bU/
         kQ+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797910475; x=1798515275;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ih9tmqLA3yZLwNs+SXdip0K4mZ9jbbhfqBxETf0zeSw=;
        b=h9L5JWu5I/wnrfoiFx97EacTEd7Ac2D0WT76CHNADHgNXo8kYQ75mUvU13jcLkp7Mm
         A2hnBLeIN3bYWkp16rBZJlKg+w7LZPdxgzUrMLpKqPh8GARuIMwQ775dE1WS8/xttH2z
         JRvJy+L1NgPuH3DyZ+OZ5JibfDO2AnKK8rCOYEjxp7nIkYTNozIErmh2tpkOfBMrqOHb
         Ml1IUpQYRsX2r07pLn0VBpx8pUt8tI3GZTBT33foYVA3Pb1b0eOm5cFWDSW2CH4pnLfj
         euPVFZ8gpJID4symniW+xie3ad+OFS0P4UguPoDMtrYtk7rMnfiyZDRbjyQq6EUekIvI
         plXQ==
X-Forwarded-Encrypted: i=1; AL+hErGsc/GZ7eFaOwcJBlWRNj2iZBR10hulvb9aR4mf9xT8HB/RmGWH1vlebNoGvH821Ese0D+UMYiXBMh4@vger.kernel.org
X-Gm-Message-State: AB4q+uG5LAtZR2E6KzhBvYM4Os+huR2L1/5cekpQfJrO+7Omjv5nalln
	zL5XS9bW82azhdn2Np6b5RVvV5y/7PZpLC1pqKFsTlkeCBCB+hiMUwOh
X-Gm-Gg: AZFdTZceFdy1j1sWJZoZFQLt5NM+WPvxp2atLfpat7q0FNPzrYbWSiSAz7doTiOzRfM
	fLbxDcPnU22THWEs8w6O6MQUqAqvdCcSGgBkztuRd8ydXHhH1gtmLJ+Pc/eGSns4l9aauAcvo+Y
	UMp0S0PvZAOL54QBjTJDt9Zad/TTPlcPv2mM8vXJujkITCA13IBhgcDTZoVRC97awBJF2193LEh
	mI1YgWpG1UYzDaj/hdCXMbRX3EYjkCCIZfjzAvvqm+Eu0AiQndW+EiCswk/PtVnSZV6ODX7MYcT
	mxnhN23LWEHcgD7LO0WjqBDc2u6qF9LoiLGUBqD+ufQ/sMcI3wpWWmIUimCWZpKyM3xthpcqqWf
	bu7x4tkZjGnJZTl4U3lVpYDdRiOhYLIBHFBkCUqPvQM1hD1912SXVAZ9UfNkNwRfUkq877mZtJ4
	e3fEAz/bB3f2k+H+qE9e6jq756H8y8dON3DiJsq2Twmml5HtJ73s4P4fZoqTzBKTPFNGsOujQic
	BmTIIXiyO17aFfRC08D1Ri0i4oVTk8IBoQeoRvAj3KrN26V3WqXjNFRicwWa9cVMvJc/igT/oe7
	wB9WYz1iPSkrKPE5X4ixO97kAyukDKpoPi4yoWV+ue63eNZgDzmRvL9f/OCmUnW3Wz8o2/GzKhy
	WGyvkPe7Hu5yYstXiSrnq+UnCYorJQNMB/rsxiEY8fNUSo3CPUFHsd/c=
X-Received: by 2002:a17:90a:e7cf:b0:3b9:bbb6:ba56 with SMTP id 98e67ed59e1d1-3bbbb452e45mr725099a91.27.1797910474570;
        Mon, 21 Dec 2026 19:34:34 -0800 (PST)
Received: from Dangel ([119.67.6.144])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9b0932a87sm14207501a91.16.2026.12.21.19.34.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 19:34:34 -0800 (PST)
From: Hyeonwoo So <sid753855@gmail.com>
To: linkinjeon@kernel.org
Cc: senozhatsky@chromium.org,
	tom@talpey.com,
	chenxiaosong@chenxiaosong.com,
	linux-cifs@vger.kernel.org,
	security@kernel.org,
	Hyeonwoo So <sid753855@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v7 1/1] ksmbd: strip NFS mode ACEs from non-POSIX SDs to block SUID injection
Date: Tue, 22 Dec 2026 12:34:19 +0900
Message-ID: <20261222033419.502-2-sid753855@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222033419.502-1-sid753855@gmail.com>
References: <20261221051409.1009-1-sid753855@gmail.com>
 <20261222033419.502-1-sid753855@gmail.com>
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

When posix_open is true, parse_dacl() honours sid_unix_NFS_mode ACEs,
applies the full 07777 mask (including S_ISUID/S_ISGID/S_ISVTX),
returns early via the cf_posix_mode check, and leaves the ACE in sd
for ksmbd_sd_encode() to persist in security.NTACL.  On a non-POSIX
create this has four effects:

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

In parse_dacl(), detect NFS mode ACEs by SID prefix
(num_subauth >= 3 && compare_sids() match) regardless of ACE type, so
that ACCESS_DENIED or multi-subauthority variants that cifs.ko
modefromsid would honour are also caught.  When posix_open is false,
skip mode application but still set cf_posix_mode as a signal for
set_info_sec(); the early-return check is changed from cf_posix_mode
to nfs_mode_found so that non-POSIX creates continue processing
Windows ACEs and building POSIX ACLs.  After the DACL walk, an O(N)
compaction pass strips NFS mode ACEs from sd->aces[] so they are not
persisted in security.NTACL.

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
 fs/smb/server/smbacl.c  | 49 +++++++++++++++++++++++++++++++----------
 fs/smb/server/smbacl.h  |  3 ++-
 3 files changed, 43 insertions(+), 16 deletions(-)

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
index 25a7e3c5e66..601982aa665 100644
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
@@ -428,13 +429,14 @@ static int parse_dacl(const struct mnt_idmap *idmap,
 		if (nfs_mode_found)
 			continue;
 
-		if (ace->type == ACCESS_ALLOWED &&
-		    ace->sid->num_subauth == 3 &&
+		if (ace->sid->num_subauth >= 3 &&
 		    !(compare_sids(ace->sid, &sid_unix_NFS_mode))) {
-			fattr->cf_mode =
-				le32_to_cpu(ace->sid->sub_auth[2]);
 			fattr->cf_posix_mode = true;
-			nfs_mode_found = true;
+			if (posix_open && ace->type == ACCESS_ALLOWED) {
+				fattr->cf_mode =
+					le32_to_cpu(ace->sid->sub_auth[2]);
+				nfs_mode_found = true;
+			}
 		} else if (pownersid && smb_sid_equal(ace->sid, pownersid)) {
 			acl_mode = access_flags_to_mode(fattr,
 							cpu_to_le32(ace->mask),
@@ -499,7 +501,25 @@ static int parse_dacl(const struct mnt_idmap *idmap,
 				((acl_mode & 0700) >> 6) | 0004;
 		}
 	}
-	if (fattr->cf_posix_mode) {
+	/* Strip NFS mode ACEs from sd so ksmbd_sd_encode() does not
+	 * persist them in security.NTACL.  Use a write index to keep
+	 * this O(N) even with many NFS mode ACEs.
+	 */
+	if (!posix_open && fattr->cf_posix_mode) {
+		unsigned int j = 0;
+
+		for (i = 0; i < sd->num_aces; i++) {
+			if (sd->aces[i].sid->num_subauth >= 3 &&
+			    !compare_sids(sd->aces[i].sid,
+					  &sid_unix_NFS_mode))
+				continue;
+			if (j != i)
+				sd->aces[j] = sd->aces[i];
+			j++;
+		}
+		sd->num_aces = j;
+	}
+	if (nfs_mode_found) {
 		ret = 0;
 		goto out;
 	}
@@ -772,7 +792,8 @@ static void set_mode_dacl(const struct mnt_idmap *idmap,
 
 /* Convert CIFS ACL to POSIX form */
 int parse_sec_desc(const struct mnt_idmap *idmap, struct smb_ntsd *pntsd,
-		   int acl_len, struct smb_fattr *fattr, struct ksmbd_sd **psd)
+		   int acl_len, struct smb_fattr *fattr, struct ksmbd_sd **psd,
+		   bool posix_open)
 {
 	int rc = 0;
 	const struct smb_sid *owner_sid_ptr = NULL, *group_sid_ptr = NULL;
@@ -830,7 +851,8 @@ int parse_sec_desc(const struct mnt_idmap *idmap, struct smb_ntsd *pntsd,
 	if (pntsd_type & DACL_PROTECTED)
 		sd->control |= DACL_PROTECTED;
 
-	rc = parse_dacl(idmap, sd, owner_sid_ptr, group_sid_ptr, fattr);
+	rc = parse_dacl(idmap, sd, owner_sid_ptr, group_sid_ptr, fattr,
+			posix_open);
 	if (rc)
 		return rc;
 
@@ -1478,7 +1500,7 @@ int set_info_sec(struct ksmbd_conn *conn, struct ksmbd_tree_connect *tcon,
 	fattr.cf_gid = INVALID_GID;
 	fattr.cf_mode = inode->i_mode;
 
-	rc = parse_sec_desc(idmap, pntsd, ntsd_len, &fattr, &sd);
+	rc = parse_sec_desc(idmap, pntsd, ntsd_len, &fattr, &sd, posix_open);
 	if (rc)
 		goto out;
 	if (fattr.cf_posix_mode && !dacl_requested) {
@@ -1486,8 +1508,11 @@ int set_info_sec(struct ksmbd_conn *conn, struct ksmbd_tree_connect *tcon,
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

