Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797396099;
	b=s51sfmZvHTDMUxUBEbLYNaBJWfv+H3nyMV1eWy/FFxt259IWb7myDaZbBmE+cbvghrXq
	 uBkJ9maUEZ/GyPXooVJdKewi/I+6iBsmP5ZiS4nfJXcftxqsqMQjE0232qb0tY/EDvFce
	 zYedq6UW8LuQKIduUCz8bRJRmrUcuDG6ftagFTjDeo7X754P4c+WiegaDZa6Vm/KA3RB4
	 Sxl8G6X4avu02JWxe+SrHJP52+QDTrNIOMaIDzzyyDvFciCq3vDHxPBdn7fyB1uFuDmwT
	 +u4MmogxR3570gUbfsfCPFxJwscH28h/AiRF6RFsmdP7iHE7OsKK65d2KUkLEQnCIgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797396099;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=onj0RJEV7exWypPuUTr6Uof54zG7BCHp98miWvlA5C4=;
	b=apJSU+P1BEegziG6SHUtL72vBHLWPELVA6upIHu2iXLeK09X5lLXVkfCWopUfR1CXLHH
	 uRSJO/iXbF5I5pxyWab4T5zzltUNpEfzMPa5h1RmoAov6VMi6j3JD+fYNNd1sMNqIT/1y
	 +SvgRjcKUDkrPDqNq/MexEo6T3VpJuNCAI1tLOjWmygxkEaAAC4kPPcyX/TVMakJ8g0Io
	 Gu3oIT+ABH0B1GyKt0IYWr8KUy8LE5Ks25+oehqQzVPLUcl1Dzs9pgx1gjLohn5RyNmtc
	 p/L2PkGOG//+wx6fNAwHqB0Va3x81udock9DIu2lkrl/lGDvOjgQHiOK9hg6/Pd/W7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=t2NdJ8WL;
	arc=none smtp.remote-ip=95.215.58.47
Received: from mta1.migadu.com (out-47.mta1.migadu.com [95.215.58.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 814F4606A31D
	for <linux-cifs@vger.kernel.org>; Wed, 16 Dec 2026 04:41:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 814F4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=t2NdJ8WL
X-Envelope-To: linux-cifs@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=1GsmS2KrYncbj2HGZQpfl2n9dgmoGA7zKSMh+4ZCRJ8=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797396096; v=1; x=1798000896;
 b=t2NdJ8WLYEvAqHCOii9r+bGK2daP2Oc2xph6SB4v1o5jEgZm5EhfW5Cp4GAdncb83fqyVhLo
 NCOiCQQ8QOFhU9tZQS3cNMjoHJ+proYkIGfUjj9peWHROjLnEUDL+Jqk6T6dVTJzCe7I2iQ1HZj
 1r1W9bUo4dqwg2oMCvSA3ouA=
X-Envelope-To: linux-cifs@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 2cebdf0096c74313;
	Wed, 16 Dec 2026 04:41:36 +0000
X-Mizu-Trace-ID: 2cebdf0096c74313
X-Migadu-Flow: FLOW_OUT
From: ChenXiaoSong <chen.xiaosong@linux.dev>
To: linkinjeon@kernel.org,
	pc@manguebit.org,
	ronniesahlberg@gmail.com,
	sprasad@microsoft.com,
	tom@talpey.com,
	bharathsm@microsoft.com,
	senozhatsky@chromium.org,
	metze@samba.org,
	slow@samba.org
Cc: linux-cifs@vger.kernel.org,
	samba-technical@lists.samba.org,
	tanze@kylinos.cn,
	chenxiaosong@chenxiaosong.com
Subject: [RFC PATCH RESEND 15/29] ksmbd: exclude ACL xattrs from SMB2 EA queries and sets
Date: Wed, 16 Dec 2026 04:40:20 +0000
Message-ID: <e9ca345f263cd5c224a616fe83c9114be43f5ec0.1797337087.git.tanze@kylinos.cn>
X-Mailer: git-send-email 2.55.0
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
Message-ID: <20261216044020.NS7eQIYcDyi0jWIfWU4YqjlMzRxuYujx0FWz-XaZxOU@z>

From: Ze Tan <tanze@kylinos.cn>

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

