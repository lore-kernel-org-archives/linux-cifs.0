Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797338639;
	b=v28Qv1KeSKALTioGmRSDm9dU1X59BDjh+gflQDVkBOZRbxNyRoDqKZXW5O4jlcCZUNpr
	 UlxTIed1ZnFmUMubQaKT4qYuJ0j3nDWCoc8G5dc5VDTK8t/6t+nkDpBwsQKAPtEtUtL0g
	 VEIKDrW3JwJXJCZaQ+vYMtFcl2dxmkg5l8c6jOvczXPjlX0CcCXJi/lCCupRjp3vZyS7s
	 bKgJEtsrmOB4ArQtIM3t/La1uO9jgWQK15k0rBK7lac0EfDs+w/0TLWJLQooMljiPL10X
	 d3BbCGSiq6W96wZ/xN5xNkqJMZtGQA5IkTw0NOtY3bSD2EqjmLFs0nuUmyFlCB4E5Yw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797338639;
	h=DMARC-Filter:X-UUID:X-CID-P-RULE:X-CID-O-INFO:X-CID-META:X-CID-BVR:
	 X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=kThjKgeha/KvU9V6MdEZbHTJwMN3t5IfteyksHL2aZQ=;
	b=WyQoUEMOYP8RDlpud6dbMDQMJySXUG5YWmeqHBouDDlEvMcvxqXqBovbu9h2k8Hpu5m6
	 UoZJkcUjZP16d8J9oO82gqRr6ZMbZbbjQHkuQYIhGKeCV0DeEX+2DzI+hF9vsAt2hvReD
	 kXlDNElG7jkIyaKqP2ZcWbUo8P4j75xeQR8vwa4u+8wXyQCDV2C5NUcal8JYnnMkfpyFZ
	 yD8suCCskOC+Z8znwcTIydoyEIMhXggzJcqM0SBRbW842CsNY8PC82PW5wqmMVc1zc92M
	 GmKaj/sA31wEnJl0pwN5oMCYt6IASZGtbzM/npOB2LicSSC2QfpL2DVUctBV03wf6PA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56290606A33B
	for <linux-cifs@vger.kernel.org>; Tue, 15 Dec 2026 12:43:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56290606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: 2d237bc2f88511f19a56ed5b684f684d-20261215
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:f372418b-fa17-4b8a-9e06-4981561d93f8,IP:0,U
	RL:0,TC:0,Content:-25,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTIO
	N:release,TS:-25
X-CID-META: VersionHash:7db8b62,CLOUDID:c81d36b523f23f8fbbfc41ba0aeb0599,BulkI
	D:nil,BulkQuantity:0,SF:81|82|102|865|898,TC:nil,Content:0|15|50|99,EDM:-3
	,IP:nil,URL:0,File:nil,RT:nil,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV
	:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 2d237bc2f88511f19a56ed5b684f684d-20261215
X-User: tanze@kylinos.cn
Received: from desktop-od00ebi.localdomain [(10.44.16.150)] by mailgw.kylinos.cn
	(envelope-from <tanze@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 1494922934; Tue, 15 Dec 2026 20:43:49 +0800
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
Subject: [RFC PATCH 10/29] ksmbd: set namespace-qualified EAs
Date: Tue, 15 Dec 2026 20:43:06 +0800
Message-ID: <4e2fb173d0b18c1e2dd43ddfb8597a5ef342cd4f.1797337087.git.tanze@kylinos.cn>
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

Use the full xattr name on POSIX v2 handles and validate its namespace
and UTF-8 encoding. Reject ksmbd private attributes and use the exact
backing name for POSIX deletion.

With the full series, run in a POSIX v2 mount on a filesystem
with case-sensitive xattr names.

  $ touch ea-test
  $ setfattr -n user.Foo -v upper ea-test
  $ setfattr -n user.foo -v lower ea-test
  $ setfattr -x user.foo ea-test

In the backing directory, getfattr -d ea-test should show only
user.Foo="upper" from this pair.

Signed-off-by: Ze Tan <tanze@kylinos.cn>
---
 fs/smb/server/smb2pdu.c | 107 +++++++++++++++++++++++++++++++++-------
 1 file changed, 89 insertions(+), 18 deletions(-)

diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
index 25700a1fd8d9..22e71b77bf4d 100644
--- a/fs/smb/server/smb2pdu.c
+++ b/fs/smb/server/smb2pdu.c
@@ -21,6 +21,7 @@
 #include <linux/timekeeping.h>
 #include <linux/unaligned.h>
 #include <linux/vmalloc.h>
+#include <linux/nls.h>
 
 #include "glob.h"
 #include "../common/smbfsctl.h"
@@ -3741,9 +3742,62 @@ static bool smb2_is_private_ea(const char *name, size_t name_len)
 	return false;
 }
 
+static bool ksmbd_is_private_xattr(const char *name, size_t name_len)
+{
+	if (name_len == XATTR_NAME_SD_LEN &&
+	    !memcmp(name, XATTR_NAME_SD, name_len))
+		return true;
+
+	if (name_len == XATTR_NAME_DOS_ATTRIBUTE_LEN &&
+	    !memcmp(name, XATTR_NAME_DOS_ATTRIBUTE, name_len))
+		return true;
+
+	return name_len >= XATTR_NAME_STREAM_LEN &&
+		!strncasecmp(name, XATTR_NAME_STREAM, XATTR_NAME_STREAM_LEN);
+}
+
+static int ksmbd_validate_posix_ea_name(const char *name, size_t name_len)
+{
+	const char *separator;
+	size_t offset = 0;
+	unicode_t codepoint;
+	int char_len;
+
+	if (!name_len || name_len > XATTR_NAME_MAX ||
+	    memchr(name, '\0', name_len))
+		return -EINVAL;
+
+	separator = memchr(name, '.', name_len);
+	if (!separator || separator == name || separator == name + name_len - 1)
+		return -EINVAL;
+
+	while (offset < name_len) {
+		char_len = utf8_to_utf32(name + offset, name_len - offset,
+					 &codepoint);
+		if (char_len < 0)
+			return -EINVAL;
+		offset += char_len;
+	}
+
+	return 0;
+}
+
 static int ksmbd_map_ea_name_to_xattr(const char *ea_name,
-				      size_t ea_name_len, char *attr_name)
+				      size_t ea_name_len, char *attr_name,
+				      bool namespaced)
 {
+	int rc;
+
+	if (namespaced) {
+		rc = ksmbd_validate_posix_ea_name(ea_name, ea_name_len);
+		if (rc)
+			return rc;
+
+		memcpy(attr_name, ea_name, ea_name_len);
+		attr_name[ea_name_len] = '\0';
+		return ea_name_len;
+	}
+
 	if (ea_name_len > XATTR_NAME_MAX - XATTR_USER_PREFIX_LEN)
 		return -EINVAL;
 
@@ -3794,16 +3848,21 @@ DEFINE_FREE(ksmbd_ea_creds, const struct cred *, ksmbd_ea_revert_creds(_T));
 /**
  * smb2_set_ea() - handler for setting extended attributes using set
  *		info command
+ * @work:	SMB work for setting the response status
  * @eabuf:	set info command buffer
  * @buf_len:	set info command buffer length
  * @path:	dentry path for get ea
  * @get_write:	get write access to a mount
+ * @namespaced:	the wire name includes the xattr namespace
  *
  * Return:	0 on success, otherwise error
  */
-static int smb2_set_ea(struct smb2_ea_info *eabuf, unsigned int buf_len,
-		       const struct path *path, bool get_write)
+static int smb2_set_ea(struct ksmbd_work *work, struct smb2_ea_info *eabuf,
+		       unsigned int buf_len, const struct path *path,
+		       bool get_write, bool namespaced)
 {
+	struct smb2_hdr *rsp_hdr = work->next_smb2_rcv_hdr_off ?
+		ksmbd_resp_buf_next(work) : smb_get_msg(work->response_buf);
 	const struct cred *saved __free(ksmbd_ea_creds) = NULL;
 	const struct mnt_idmap *idmap = mnt_idmap(path->mnt);
 	char *attr_name = NULL, *value;
@@ -3836,7 +3895,7 @@ static int smb2_set_ea(struct smb2_ea_info *eabuf, unsigned int buf_len,
 			break;
 		}
 
-		if (!eabuf->EaNameLength)
+		if (!namespaced && !eabuf->EaNameLength)
 			goto next;
 
 		/*
@@ -3847,7 +3906,9 @@ static int smb2_set_ea(struct smb2_ea_info *eabuf, unsigned int buf_len,
 		if (eabuf->name[eabuf->EaNameLength] ||
 		    strnlen(eabuf->name, eabuf->EaNameLength) !=
 		    eabuf->EaNameLength) {
-			rc = -EBADMSG;
+			if (namespaced)
+				rsp_hdr->Status = STATUS_INVALID_EA_NAME;
+			rc = namespaced ? -EINVAL : -EBADMSG;
 			break;
 		}
 
@@ -3860,12 +3921,16 @@ static int smb2_set_ea(struct smb2_ea_info *eabuf, unsigned int buf_len,
 
 		attr_name_len = ksmbd_map_ea_name_to_xattr(eabuf->name,
 							   eabuf->EaNameLength,
-							   attr_name);
+							   attr_name, namespaced);
 		if (attr_name_len < 0) {
-			rc = -EINVAL;
+			if (namespaced)
+				rsp_hdr->Status = STATUS_INVALID_EA_NAME;
+			rc = attr_name_len;
 			break;
 		}
-		if (smb2_is_private_ea(eabuf->name, eabuf->EaNameLength)) {
+		if (namespaced ?
+		    ksmbd_is_private_xattr(attr_name, attr_name_len) :
+		    smb2_is_private_ea(eabuf->name, eabuf->EaNameLength)) {
 			rc = -EACCES;
 			break;
 		}
@@ -3873,9 +3938,10 @@ static int smb2_set_ea(struct smb2_ea_info *eabuf, unsigned int buf_len,
 		value = (char *)&eabuf->name + eabuf->EaNameLength + 1;
 
 		if (!eabuf->EaValueLength) {
-			rc = ksmbd_vfs_casexattr_len(idmap, path->dentry,
-						    attr_name, attr_name_len + 1,
-						    attr_name);
+			rc = namespaced ? 0 :
+				ksmbd_vfs_casexattr_len(idmap, path->dentry,
+								attr_name, attr_name_len + 1,
+							attr_name);
 			if (rc >= 0)
 				rc = ksmbd_vfs_remove_xattr(idmap, path, attr_name,
 							    get_write);
@@ -5411,9 +5477,12 @@ int smb2_open(struct ksmbd_work *work)
 		created = true;
 		idmap = mnt_idmap(path.mnt);
 		if (ea_ctx) {
-			rc = smb2_set_ea(smb2_context_data(ea_ctx),
+			bool namespaced = posix_ctxt &&
+				conn->posix_ext_version >= SMB2_POSIX_VERSION_2;
+
+			rc = smb2_set_ea(work, smb2_context_data(ea_ctx),
 					 le32_to_cpu(ea_ctx->DataLength),
-					 &path, true);
+					 &path, true, namespaced);
 			if (rc == -EOPNOTSUPP)
 				rc = 0;
 			else if (rc)
@@ -6124,7 +6193,7 @@ int smb2_open(struct ksmbd_work *work)
 			rc = ksmbd_iov_pin_rsp(work, (void *)rsp, iov_len);
 	}
 	if (rc) {
-		if (rc == -EINVAL)
+		if (rc == -EINVAL && !rsp->hdr.Status)
 			rsp->hdr.Status = STATUS_INVALID_PARAMETER;
 		else if (rc == -EBADMSG)
 			rsp->hdr.Status = STATUS_EA_LIST_INCONSISTENT;
@@ -9746,8 +9815,11 @@ static int smb2_set_info_file(struct ksmbd_work *work, struct ksmbd_file *fp,
 		if (buf_len < sizeof(struct smb2_ea_info))
 			return -EMSGSIZE;
 
-		return smb2_set_ea((struct smb2_ea_info *)buffer,
-				   buf_len, &fp->filp->f_path, true);
+		return smb2_set_ea(work, (struct smb2_ea_info *)buffer,
+				   buf_len, &fp->filp->f_path, true,
+				   fp->is_posix_ctxt &&
+				   work->conn->posix_ext_version >=
+					SMB2_POSIX_VERSION_2);
 	}
 	case FILE_POSITION_INFORMATION:
 	{
@@ -9876,8 +9948,7 @@ int smb2_set_info(struct ksmbd_work *work)
 	if (rc == -EACCES || rc == -EPERM || rc == -EXDEV) {
 		if (!rsp->hdr.Status)
 			rsp->hdr.Status = STATUS_ACCESS_DENIED;
-	}
-	else if (rc == -EINVAL)
+	} else if (rc == -EINVAL && !rsp->hdr.Status)
 		rsp->hdr.Status = STATUS_INVALID_PARAMETER;
 	else if (rc == -EBADMSG)
 		rsp->hdr.Status = STATUS_EA_LIST_INCONSISTENT;
-- 
2.43.0

