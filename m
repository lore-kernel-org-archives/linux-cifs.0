Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797338643;
	b=TvSAvZ5xS5uF8Ut7HyJ06whSsrjVaXTc1EhUBNOPq5Df6HyQlZpzWmm8xzAA78+XABNV
	 VcFqVa8WqocIR+e9NWmckyYjOxn/NB1ZoHv25c4GZQV9x0pibI7Ujz94PrECSRLDOBbiP
	 kCYgxzA3MIMwvLKCi35sWq51sjPEFdtWGGRkMBRn0yi8V6YuMSPMcYYZv/c/Z4561OcwJ
	 8RPNbz8ihF2NxDjg0RTxkpW+pvT0PsbBtb2GhOQ5TgBc7A+dTbrZP/+C9nI7hovGGEtC6
	 17Jm14Zfu6frxhoc1EYJ0dKaAihlHqDs/WprIqt6Hi6zoYv1xqtP4rDvJzhVb4wnSGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797338643;
	h=DMARC-Filter:X-UUID:X-CID-P-RULE:X-CID-O-INFO:X-CID-META:X-CID-BVR:
	 X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=glva7AXV8JJuW9GEwOXq5P+AfgGUkfyMr0MaD68j3zM=;
	b=a3I1dDTaVER1u35KOqN9RcugCDqAMV6luLyhalLH4VbZs0xUofdMu0DjIMe6LKeJ86Wf
	 kxIw+vkZsuzO6KF2aHnmt3xsqWYUtH+LeyN9VwxyRWUC0GkZ6zCaTosQdvDcLs+vuFtkf
	 EdLSyYMSg/Jxy0F9YqU+hEIlsKLo1S9LlkVC/s7yZPg30PRgVgzQlG2Ne8q+656KQ8uVg
	 U7c0MR1RFoze6sv9EAliKVMFX4x6+Kkh24ICA6r1uA4AXZsg9+z2yjeIK23AQg0I8yXCr
	 Dh1zSNYVmDjJ/H1pVYzUUnKT+cIxf8ErAWX0QkJZD4L6akTWotWKkoVckompdDgDFWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37961606A68B
	for <linux-cifs@vger.kernel.org>; Tue, 15 Dec 2026 12:44:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37961606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: 30c33b1ef88511f19a56ed5b684f684d-20261215
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:33cb90b5-4189-441d-810c-41d24aa85e83,IP:0,U
	RL:0,TC:0,Content:-5,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION
	:release,TS:-5
X-CID-META: VersionHash:7db8b62,CLOUDID:37573a8a9bb19ec9c701c74c955895c8,BulkI
	D:nil,BulkQuantity:0,SF:81|82|102|865|898,TC:nil,Content:0|15|50|99,EDM:-3
	,IP:nil,URL:0,File:nil,RT:nil,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV
	:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 30c33b1ef88511f19a56ed5b684f684d-20261215
X-User: tanze@kylinos.cn
Received: from desktop-od00ebi.localdomain [(10.44.16.150)] by mailgw.kylinos.cn
	(envelope-from <tanze@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 1183899528; Tue, 15 Dec 2026 20:43:55 +0800
From: Ze Tan <tanze@kylinos.cn>
To: Paulo Alcantara <pc@manguebit.org>,
	Namjae Jeon <linkinjeon@kernel.org>,
	Ralph Boehme <slow@samba.org>,
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	Ronnie Sahlberg <ronniesahlberg@gmail.com>,
	Shyam Prasad N <sprasad@microsoft.com>,
	Bharath SM <bharathsm@microsoft.com>,
	linux-cifs@vger.kernel.org,
	samba-technical@lists.samba.org,
	Ze Tan <tanze@kylinos.cn>
Subject: [RFC PATCH 15/29] ksmbd: exclude ACL xattrs from SMB2 EA queries and sets
Date: Tue, 15 Dec 2026 20:43:11 +0800
Message-ID: <e9ca345f263cd5c224a616fe83c9114be43f5ec0.1797337087.git.tanze@kylinos.cn>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1797337087.git.tanze@kylinos.cn>
References: <cover.1797337087.git.tanze@kylinos.cn>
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

Reject ACL names in explicit EA queries and mutations. Hide them from
EA enumeration so ACLs are handled through the security descriptor.

With the full series, run on an ACL-capable server filesystem.

  $ touch ea-test
  $ setfacl -m u:1001:r-- ea-test
  $ setfattr -n user.keep -v yes ea-test

On a POSIX v2 mount, getfattr -m - ea-test should list user.keep
and omit system.posix_acl_access. A raw SMB2 EA query for that ACL
name should return STATUS_NOT_SUPPORTED.

Signed-off-by: Ze Tan <tanze@kylinos.cn>
---
 fs/smb/server/smb2pdu.c | 38 ++++++++++++++++++++++++++++++++++++--
 fs/smb/server/xattr.h   | 14 ++++++++++++++
 2 files changed, 50 insertions(+), 2 deletions(-)

diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
index a7714971c5b2..ea189f60bec4 100644
--- a/fs/smb/server/smb2pdu.c
+++ b/fs/smb/server/smb2pdu.c
@@ -3756,6 +3756,24 @@ static bool ksmbd_is_private_xattr(const char *name, size_t name_len)
 		!strncasecmp(name, XATTR_NAME_STREAM, XATTR_NAME_STREAM_LEN);
 }
 
+static bool ksmbd_is_acl_xattr(const char *name, size_t name_len)
+{
+	if (name_len == XATTR_NAME_POSIX_ACL_ACCESS_LEN &&
+	    !memcmp(name, XATTR_NAME_POSIX_ACL_ACCESS, name_len))
+		return true;
+
+	if (name_len == XATTR_NAME_POSIX_ACL_DEFAULT_LEN &&
+	    !memcmp(name, XATTR_NAME_POSIX_ACL_DEFAULT, name_len))
+		return true;
+
+	if (name_len == XATTR_NAME_XFS_ACL_FILE_LEN &&
+	    !memcmp(name, XATTR_NAME_XFS_ACL_FILE, name_len))
+		return true;
+
+	return name_len == XATTR_NAME_XFS_ACL_DEFAULT_LEN &&
+		!memcmp(name, XATTR_NAME_XFS_ACL_DEFAULT, name_len);
+}
+
 static int ksmbd_validate_posix_ea_name(const char *name, size_t name_len)
 {
 	const char *separator;
@@ -3811,7 +3829,8 @@ static int ksmbd_map_xattr_to_ea_name(const char *name, size_t name_len,
 				      const char **ea_name,
 				      size_t *ea_name_len, bool namespaced)
 {
-	if (ksmbd_is_private_xattr(name, name_len))
+	if (ksmbd_is_private_xattr(name, name_len) ||
+	    ksmbd_is_acl_xattr(name, name_len))
 		return 0;
 
 	if (namespaced) {
@@ -3947,6 +3966,12 @@ static int smb2_set_ea(struct ksmbd_work *work, struct smb2_ea_info *eabuf,
 			break;
 		}
 
+		if (namespaced && ksmbd_is_acl_xattr(attr_name, attr_name_len)) {
+			rsp_hdr->Status = STATUS_NOT_SUPPORTED;
+			rc = -EOPNOTSUPP;
+			break;
+		}
+
 		value = (char *)&eabuf->name + eabuf->EaNameLength + 1;
 
 		if (!eabuf->EaValueLength) {
@@ -7642,6 +7667,11 @@ static int smb2_get_ea(struct ksmbd_work *work, struct ksmbd_file *fp,
 		if (ksmbd_is_private_xattr(ea_req->name, ea_req->EaNameLength))
 			return -EACCES;
 
+		if (ksmbd_is_acl_xattr(ea_req->name, ea_req->EaNameLength)) {
+			rsp->hdr.Status = STATUS_NOT_SUPPORTED;
+			return -EOPNOTSUPP;
+		}
+
 		eainfo = (struct smb2_ea_info *)rsp->Buffer;
 		rc = smb2_append_ea(path, ea_req->name, ea_req->name,
 				    ea_req->EaNameLength, true, eainfo, buf_free_len);
@@ -7693,7 +7723,7 @@ static int smb2_get_ea(struct ksmbd_work *work, struct ksmbd_file *fp,
 		eainfo = (void *)(rsp->Buffer + offset);
 		rc = smb2_append_ea(path, name, ea_name, name_len,
 				    fp->is_posix_ctxt, eainfo, buf_free_len - offset);
-		if (rc == -ENODATA)
+		if (rc == -ENODATA || (rc == -EOPNOTSUPP && !ea_req))
 			continue;
 		if (rc == -ENOSPC && rsp_data_cnt) {
 			rsp->hdr.Status = STATUS_BUFFER_OVERFLOW;
@@ -10039,6 +10069,10 @@ int smb2_set_info(struct ksmbd_work *work)
 		rsp->hdr.Status = STATUS_INVALID_HANDLE;
 	else if (rc == -EEXIST)
 		rsp->hdr.Status = STATUS_OBJECT_NAME_COLLISION;
+	else if (rc == -EOPNOTSUPP &&
+		 req->InfoType == SMB2_O_INFO_FILE &&
+		 req->FileInfoClass == FILE_FULL_EA_INFORMATION)
+		rsp->hdr.Status = STATUS_NOT_SUPPORTED;
 	else if (rsp->hdr.Status == 0 || rc == -EOPNOTSUPP)
 		rsp->hdr.Status = STATUS_INVALID_INFO_CLASS;
 	smb2_set_err_rsp(work);
diff --git a/fs/smb/server/xattr.h b/fs/smb/server/xattr.h
index 505101a8104c..9a8a7685ae0e 100644
--- a/fs/smb/server/xattr.h
+++ b/fs/smb/server/xattr.h
@@ -119,4 +119,18 @@ struct xattr_ntacl {
 #define XATTR_NAME_SD_LEN	\
 		(sizeof(XATTR_SECURITY_PREFIX SD_PREFIX) - 1)
 
+/* POSIX ACL XATTRS */
+#define XATTR_NAME_POSIX_ACL_ACCESS_LEN		\
+		(sizeof(XATTR_NAME_POSIX_ACL_ACCESS) - 1)
+#define XATTR_NAME_POSIX_ACL_DEFAULT_LEN	\
+		(sizeof(XATTR_NAME_POSIX_ACL_DEFAULT) - 1)
+
+/* XFS INTERNAL ACL XATTRS */
+#define XATTR_NAME_XFS_ACL_FILE		(XATTR_TRUSTED_PREFIX "SGI_ACL_FILE")
+#define XATTR_NAME_XFS_ACL_FILE_LEN	(sizeof(XATTR_NAME_XFS_ACL_FILE) - 1)
+#define XATTR_NAME_XFS_ACL_DEFAULT	\
+		(XATTR_TRUSTED_PREFIX "SGI_ACL_DEFAULT")
+#define XATTR_NAME_XFS_ACL_DEFAULT_LEN	\
+		(sizeof(XATTR_NAME_XFS_ACL_DEFAULT) - 1)
+
 #endif /* __XATTR_H__ */
-- 
2.43.0

