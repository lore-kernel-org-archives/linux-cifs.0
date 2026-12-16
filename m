Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.31
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797396083;
	b=bIepruP4To4q2QDSmDOLWCczsENlGJQRZZXxDFF2JigsRYEa3HK/LkJtW/rl7reWMeui
	 bJK3gQk/lKEy1u10bbl+7ux87VLbxgi/6Y1yt/Wj6YbXE+W9JVz/cBUUJLASktCfnsrXf
	 B+VSzXVujxHc5bOYOD1p5tTKVopch2fewFjvvsjWnvL4B/WhOX7oJ2Bt8Bq/B5eeNKI1t
	 fS7xYiQMYFWtf/HXMy7DsVLkZSvd36SB1LPS086xf1D6jDYqdD3Sh0u9Nf1m+ZEY42fWJ
	 7chBrP28tvQXGObQqKq3ZCynd9K8MHtVE+gkT0NkZJsBGAl9py90subNQbaGnU4cu8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797396083;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ORlWH75xDrJW7MyeMwVw/5Cl62oiGjJI9bpQ0SyEkqg=;
	b=Kx3VeS8jRjBFDW76F7ipe2cOpHEDyETTbRHeyrwKQ60wpBcckIDRyIeSYztvnlWyH6Wy
	 7VaJh7mBtE2Hk3VAZgC+DDjHbhgdxLlpg3HGfiYDhDLbj+ND3hhdcOVaiK9YT8PVUCFl2
	 HFN2H7fWbzVWvP7h/gLsoCrApQVq/EpZNpw4bLlb5ujfxcd12/jmwTmvNDq3hfmPIJ2Zf
	 j95IAb8CsGkd984ohpm32qp94S6QTqbjLeLCA7F7uEa5REwM0EzBBX3A3ifU8PBRMN/6X
	 6460aM2qb5rhvmrzKOLO6zLfgy98sFPo9e5PT040UMLWKTT+aP+/pDghl+6Tr27pQ2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=CGSD9V71;
	arc=none smtp.remote-ip=95.215.58.31
Received: from mta1.migadu.com (out-31.mta1.migadu.com [95.215.58.31])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18C19606A322
	for <linux-cifs@vger.kernel.org>; Wed, 16 Dec 2026 04:41:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18C19606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=CGSD9V71
X-Envelope-To: linux-cifs@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=Pqgd8yvLlbXvzAf8tvTBv6KSkArBQZPdGdirsF+6ofc=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797396080; v=1; x=1798000880;
 b=CGSD9V71/lK24I2VoN0mMKutUqMc26TjTjjPwSa/dX6AdKqYoNgmzyGZDCbVGBeP8qNNh3Rl
 wQdhGQRmj0Pzg10RzpCxjLoD+QtF84WMCq62iYgOh5UiZKCqaAYq99Fq8cWcKoAg/+TxuzmUQr0
 8zIz4gxNk9JWO6cEHo3YDj/g=
X-Envelope-To: linux-cifs@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id ba22031071059416;
	Wed, 16 Dec 2026 04:41:20 +0000
X-Mizu-Trace-ID: ba22031071059416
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
Subject: [RFC PATCH RESEND 10/29] ksmbd: set namespace-qualified EAs
Date: Wed, 16 Dec 2026 04:40:15 +0000
Message-ID: <4e2fb173d0b18c1e2dd43ddfb8597a5ef342cd4f.1797337087.git.tanze@kylinos.cn>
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
Message-ID: <20261216044015.4KV2HZ2Kmqt89oBkRM_RjFDK9Glh6c42ke0LXRKORdE@z>

From: Ze Tan <tanze@kylinos.cn>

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

