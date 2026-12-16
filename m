Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.94
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797396133;
	b=HL8sCFIbSD2MJvBI36F+NHlmfnwn05CnKZaPOGv4hc5M7ypoI0pG6Bth2Boe/bFN/t/0
	 qsmMi9d09vCJulLcTOvBIaR91RTn1FNHTkY8TzUNwKjDWN7NDSyLUozUxGo74VkT7SwQC
	 LQZrz7ocsN1lJT/1so0Qp/yIfqNETwB4QX4AKRJlUxN0Gq9e9Cd+41w30xNHU/hJne4gO
	 T6uVJ0o/4xYPjWrzdzt0GRPWrdz3/6qZ9f0JKESuO8iCjSdaybcVCWXV3L830+eDDiEqb
	 gNAvbTuoRWEW/ehKOGcDw61O4LfzdkaGQSxFPQk1o7MnC1x3/PB1C4fWpPKuiCMcUvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797396133;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ltRi1sjtRl09r4EeLIxbjq6wJlkL5YSo8LRwSpwLQTw=;
	b=s2ocKT+zyw9oHVL1dqph5pIWVyixBA3LLmLugHjqJ1lf6twD0VMQojMPiEgmd3Dj9Ub2
	 Uitj94jWVTctEomtYgKwTtjAuPL9mijBgQ7pu8dbKQm4us+BMrpuWVkpmABFOqx5j3drY
	 thoDawkFu7NL7akj/NkVmU0aD8rlzIR24O0rS1JkINu/bEnrh1Vp97sxe2a10X47IeZBq
	 Pds45p1JpacQO6d/iWxFSTe5oJqts3Moq4AhzmZL8g2MKuyBtT5NDhX5J5le04RXX3nHe
	 iimWS/ISk0cI8h7Kjoh09ufejvNjijTbewjYke77FOjfLMwQb+wh44dXUB7q44+1HJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=di5QD3cS;
	arc=none smtp.remote-ip=95.215.58.94
Received: from mta1.migadu.com (out-94.mta1.migadu.com [95.215.58.94])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4278E606A31D
	for <linux-cifs@vger.kernel.org>; Wed, 16 Dec 2026 04:42:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4278E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=di5QD3cS
X-Envelope-To: linux-cifs@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=xfZzJaGlIFzClvJ5fmB64eHjLOOSGW2Xe+/mJLnPcdM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797396130; v=1; x=1798000930;
 b=di5QD3cSFfv7mvt9+yhr/v3d1vOKYYHavRjnDn7eC7fC08F37VWfdd3jXLnOWU+FrJWF8Pkp
 7osZ16pN4c24aKzn5uEl+fdz1ZGXViNDpjWP87tgUJvnMUTCBROglDMvvbHPaduQ3vax3EdsL37
 fDIzu17QA45amyqhHYTmWA44=
X-Envelope-To: linux-cifs@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id f176717f7dd78fd0;
	Wed, 16 Dec 2026 04:42:10 +0000
X-Mizu-Trace-ID: f176717f7dd78fd0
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
Subject: [RFC PATCH RESEND 25/29] smb: client: send namespace-qualified EAs
Date: Wed, 16 Dec 2026 04:40:30 +0000
Message-ID: <91a7265f950dbc0de18db10488830213f3d00ddb.1797337087.git.tanze@kylinos.cn>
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
Message-ID: <20261216044030._ahtaLgcQtwiu4x1htvmCaGW1FEYS2sqYUNj6FM9qjU@z>

From: Ze Tan <tanze@kylinos.cn>

Send complete Linux xattr names on POSIX v2 mounts and accept any
valid namespace. Preserve legacy user namespace encoding otherwise.

With the full series, run as root on a POSIX v2 mount using an
SMB account mapped to root on the server.

  $ touch ea-test
  $ setfattr -n user.review -v one ea-test
  $ setfattr -n trusted.review -v two ea-test

Run getfattr -m - -d ea-test as root in the backing directory.
Expect user.review="one" and trusted.review="two".

Signed-off-by: Ze Tan <tanze@kylinos.cn>
---
 fs/smb/client/xattr.c | 105 +++++++++++++++++++++++++++++++++++++++---
 1 file changed, 98 insertions(+), 7 deletions(-)

diff --git a/fs/smb/client/xattr.c b/fs/smb/client/xattr.c
index 77028cca11de..a893fb6d292f 100644
--- a/fs/smb/client/xattr.c
+++ b/fs/smb/client/xattr.c
@@ -36,11 +36,68 @@
 #define SMB3_XATTR_CIFS_NTSD_FULL "system.smb3_ntsd_full" /* owner/DACL/SACL */
 #define SMB3_XATTR_ATTRIB "smb3.dosattrib"  /* full name: user.smb3.dosattrib */
 #define SMB3_XATTR_CREATETIME "smb3.creationtime"  /* user.smb3.creationtime */
-/* BB need to add server (Samba e.g) support for security and trusted prefix */
-
 enum { XATTR_USER, XATTR_CIFS_ACL, XATTR_ACL_ACCESS, XATTR_ACL_DEFAULT,
 	XATTR_CIFS_NTSD_SACL, XATTR_CIFS_NTSD_OWNER,
-	XATTR_CIFS_NTSD, XATTR_CIFS_NTSD_FULL };
+	XATTR_CIFS_NTSD, XATTR_CIFS_NTSD_FULL, XATTR_OS2, XATTR_POSIX };
+
+static bool cifs_valid_posix_ea_name(const char *name, size_t name_len)
+{
+	const char *separator;
+	size_t offset = 0;
+	unicode_t codepoint;
+	int char_len;
+
+	if (!name_len || name_len > XATTR_NAME_MAX ||
+	    memchr(name, '\0', name_len))
+		return false;
+
+	separator = memchr(name, '.', name_len);
+	if (!separator || separator == name || separator == name + name_len - 1)
+		return false;
+
+	while (offset < name_len) {
+		char_len = utf8_to_utf32(name + offset, name_len - offset,
+					 &codepoint);
+		if (char_len < 0)
+			return false;
+		offset += char_len;
+	}
+
+	return true;
+}
+
+static const char *
+cifs_xattr_wire_name(const struct xattr_handler *handler, const char *name,
+		     struct cifs_tcon *tcon, char **allocated_name)
+{
+	const char *wire_name;
+
+	*allocated_name = NULL;
+	if (!tcon->posix_extensions ||
+	    tcon->ses->server->posix_ext_version < SMB2_POSIX_VERSION_2) {
+		if (handler->flags == XATTR_POSIX)
+			return ERR_PTR(-EOPNOTSUPP);
+		return name;
+	}
+
+	if (handler->flags == XATTR_OS2) {
+		*allocated_name = kasprintf(GFP_KERNEL, "%s%s",
+					 XATTR_USER_PREFIX, name);
+		if (!*allocated_name)
+			return ERR_PTR(-ENOMEM);
+		wire_name = *allocated_name;
+	} else {
+		wire_name = xattr_full_name(handler, name);
+	}
+
+	if (!cifs_valid_posix_ea_name(wire_name, strlen(wire_name))) {
+		kfree(*allocated_name);
+		*allocated_name = NULL;
+		return ERR_PTR(-EINVAL);
+	}
+
+	return wire_name;
+}
 
 static int cifs_attrib_set(unsigned int xid, struct cifs_tcon *pTcon,
 			   struct inode *inode, const char *full_path,
@@ -103,6 +160,8 @@ static int cifs_xattr_set(const struct xattr_handler *handler,
 	struct tcon_link *tlink;
 	struct cifs_tcon *pTcon;
 	const char *full_path;
+	const char *ea_name;
+	char *allocated_name;
 	void *page;
 
 	tlink = cifs_sb_tlink(cifs_sb);
@@ -148,17 +207,28 @@ static int cifs_xattr_set(const struct xattr_handler *handler,
 				CIFS_I(inode)->time = 0;
 			break;
 		}
+		fallthrough;
+	case XATTR_OS2:
+	case XATTR_POSIX:
 
 		if (cifs_sb_flags(cifs_sb) & CIFS_MOUNT_NO_XATTR)
 			goto out;
 
+		ea_name = cifs_xattr_wire_name(handler, name, pTcon,
+					       &allocated_name);
+		if (IS_ERR(ea_name)) {
+			rc = PTR_ERR(ea_name);
+			break;
+		}
+
 		if (pTcon->ses->server->ops->set_EA) {
 			rc = pTcon->ses->server->ops->set_EA(xid, pTcon,
-				full_path, name, value, (__u16)size,
-				cifs_sb, NULL);
+				full_path, ea_name, value, (__u16)size,
+				cifs_sb, inode);
 			if (rc == 0)
 				inode_set_ctime_current(inode);
 		}
+		kfree(allocated_name);
 		break;
 
 	case XATTR_CIFS_ACL:
@@ -279,6 +349,8 @@ static int cifs_xattr_get(const struct xattr_handler *handler,
 	struct tcon_link *tlink;
 	struct cifs_tcon *pTcon;
 	const char *full_path;
+	const char *ea_name;
+	char *allocated_name;
 	void *page;
 
 	tlink = cifs_sb_tlink(cifs_sb);
@@ -308,13 +380,24 @@ static int cifs_xattr_get(const struct xattr_handler *handler,
 			rc = cifs_creation_time_get(dentry, inode, value, size);
 			break;
 		}
+		fallthrough;
+	case XATTR_OS2:
+	case XATTR_POSIX:
 
 		if (cifs_sb_flags(cifs_sb) & CIFS_MOUNT_NO_XATTR)
 			goto out;
 
+		ea_name = cifs_xattr_wire_name(handler, name, pTcon,
+					       &allocated_name);
+		if (IS_ERR(ea_name)) {
+			rc = PTR_ERR(ea_name);
+			break;
+		}
+
 		if (pTcon->ses->server->ops->query_all_EAs)
 			rc = pTcon->ses->server->ops->query_all_EAs(xid, pTcon,
-				full_path, name, value, size, cifs_sb, NULL);
+				full_path, ea_name, value, size, cifs_sb, inode);
+		kfree(allocated_name);
 		break;
 
 	case XATTR_CIFS_ACL:
@@ -442,7 +525,14 @@ static const struct xattr_handler cifs_user_xattr_handler = {
 /* os2.* attributes are treated like user.* attributes */
 static const struct xattr_handler cifs_os2_xattr_handler = {
 	.prefix = XATTR_OS2_PREFIX,
-	.flags = XATTR_USER,
+	.flags = XATTR_OS2,
+	.get = cifs_xattr_get,
+	.set = cifs_xattr_set,
+};
+
+static const struct xattr_handler cifs_posix_xattr_handler = {
+	.prefix = "",
+	.flags = XATTR_POSIX,
 	.get = cifs_xattr_get,
 	.set = cifs_xattr_set,
 };
@@ -532,5 +622,6 @@ const struct xattr_handler * const cifs_xattr_handlers[] = {
 	&smb3_ntsd_xattr_handler, /* alias for above since avoiding "cifs" */
 	&cifs_cifs_ntsd_full_xattr_handler,
 	&smb3_ntsd_full_xattr_handler, /* alias for above since avoiding "cifs" */
+	&cifs_posix_xattr_handler,
 	NULL
 };
-- 
2.43.0

