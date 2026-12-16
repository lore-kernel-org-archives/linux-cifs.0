Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.102
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797396139;
	b=A1WbPMXV8svykbYv3M7i3K2BhjkEd6nYVpbRA4sMEZFR/BAbQpvjbLX9tj2cu+4K+IIZ
	 2Nrkh5KRN1kV9yBEgT8WBeUiyTZrMr8N7FD9Nm0/A2eGEn03nrCU4d+3tM2aVf+Tt9+4f
	 HunoaqhvjhwceGbZDAK4QNj7CiUO0qOdNJ890BRAQB9cRCeUq8tl/sYdGtw6Z/Az7a8H/
	 1kPEbh0ClvdnEa2xtMKcEWsy/RL1pqjOFTumAnFU8Pow0PVL4iwq7XoNMYA3M30DGhQiI
	 7iFQQbFgUvSh8DBmvniRdAhBfdKVlWA61bcn+Eu/TrobCwSIbTtdoLGWxVpIZ9T9SnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797396139;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ctbMIHLyN+W8xIEBd+zYE3/nG5j3Y95c6fzap9PD8O4=;
	b=b3Wwdzdp1vhBP7Ck5LjB/EvOouCEAb1XKogSjpoo/hck2+6wclJCzhFv8VzT5zOR0cTx
	 vzfrymrLTcF8ug3bIrnWd8/W7zHk8IyQGamIcR7lu7AyVhBLOfUERym7VEe7OfWiXR2AB
	 Aorh7OW6rk6LxO3flve6zrIf+Vf5ZA4EmwccuDG2pu4Y8dogJBnbvjQELMtFXOVaci83Q
	 CLhiEPbkPRane1JlO/UXTLhnO5pom7wTOkpJK5Zp6cE3fOiHAlbl8ndH3eup0HWsgvMwU
	 fjgNdzYuayNTkBGNlSs2VY0+AW2GE6iqliymTHH3EHpAZoYFH/G+sUKNQS2sm1g0lNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="HP/dDLRg";
	arc=none smtp.remote-ip=95.215.58.102
Received: from mta1.migadu.com (out-102.mta1.migadu.com [95.215.58.102])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4041D606A31D
	for <linux-cifs@vger.kernel.org>; Wed, 16 Dec 2026 04:42:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4041D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=HP/dDLRg
X-Envelope-To: linux-cifs@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=/cjizF+jvWBd+with6+Zz2GK65qgP+mDtWT9zuV+3X8=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797396137; v=1; x=1798000937;
 b=HP/dDLRg8o5bI5Dvo8PZN9CK3Htx1kL/iR047jGEtDEr43afb+ikoyjI1iusbI1jxqk4obWE
 hztOOsIWle4ZGBRFO7LJt4H75WJtvoN4j27Dfw71cXVBA/SZrCrWdlg+ngVIs64YcsIQkBc7Qgu
 J/6b/CA78YhE/42aARycK9TY=
X-Envelope-To: linux-cifs@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id de07f987be505739;
	Wed, 16 Dec 2026 04:42:17 +0000
X-Mizu-Trace-ID: de07f987be505739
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
Subject: [RFC PATCH RESEND 27/29] smb: client: parse namespace-qualified EAs
Date: Wed, 16 Dec 2026 04:40:32 +0000
Message-ID: <dc376e06265efadb03a903828372c5246609957c.1797337087.git.tanze@kylinos.cn>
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
Message-ID: <20261216044032.lgILZCk-d3QXIIKLQRVWZAnTal2axuYDaoJt4Od1dK0@z>

From: Ze Tan <tanze@kylinos.cn>

Preserve POSIX v2 EA names returned by the server and validate them
before listxattr exposes them. Add user. only for v1 responses.

Use a POSIX v2 mount with a root SMB account. In a directory
searchable by an unprivileged test user, run as local root.

  $ touch ea-test
  $ chmod 644 ea-test
  $ setfattr -n user.review -v one ea-test
  $ setfattr -n trusted.review -v two ea-test
  $ getfattr -m - ea-test
  $ runuser -u fsgqa -- getfattr -m - ea-test

Expect both names as root and only user.review from this pair
as fsgqa.

Signed-off-by: Ze Tan <tanze@kylinos.cn>
---
 fs/smb/client/cifsfs.h  |  1 +
 fs/smb/client/smb2ops.c | 40 +++++++++++++++++++++++++++++-----------
 fs/smb/client/xattr.c   |  2 +-
 3 files changed, 31 insertions(+), 12 deletions(-)

diff --git a/fs/smb/client/cifsfs.h b/fs/smb/client/cifsfs.h
index e54d3798eb2f..00c5ace0374e 100644
--- a/fs/smb/client/cifsfs.h
+++ b/fs/smb/client/cifsfs.h
@@ -136,6 +136,7 @@ int cifs_symlink(const struct mnt_idmap *idmap, struct inode *inode,
 
 #ifdef CONFIG_CIFS_XATTR
 extern const struct xattr_handler * const cifs_xattr_handlers[];
+bool cifs_valid_posix_ea_name(const char *name, size_t name_len);
 ssize_t cifs_listxattr(struct dentry *direntry, char *data, size_t buf_size);
 #else
 # define cifs_xattr_handlers NULL
diff --git a/fs/smb/client/smb2ops.c b/fs/smb/client/smb2ops.c
index 3c9c85ddbf7c..cb0441ffbad9 100644
--- a/fs/smb/client/smb2ops.c
+++ b/fs/smb/client/smb2ops.c
@@ -1088,13 +1088,15 @@ static bool smb2_ea_lease_rejected(u8 oplock, const struct kvec *iov)
 static ssize_t
 move_smb2_ea_to_cifs(char *dst, size_t dst_size,
 		     struct smb2_file_full_ea_info *src, size_t src_size,
-		     const unsigned char *ea_name)
+		     const unsigned char *ea_name, bool namespaced)
 {
 	int rc = 0;
 	unsigned int ea_name_len = ea_name ? strlen(ea_name) : 0;
 	char *name, *value;
 	size_t buf_size = dst_size;
-	size_t name_len, value_len, user_name_len;
+	size_t name_len, value_len, local_name_len, prefix_len;
+	bool trusted = !namespaced || ea_name ||
+		ns_capable_noaudit(&init_user_ns, CAP_SYS_ADMIN);
 	u32 next_off;
 
 	while (src_size >= sizeof(*src)) {
@@ -1113,6 +1115,12 @@ move_smb2_ea_to_cifs(char *dst, size_t dst_size,
 
 		name = &src->ea_data[0];
 		value = &src->ea_data[src->ea_name_length + 1];
+		if (namespaced &&
+		    (name[name_len] != '\0' ||
+		     !cifs_valid_posix_ea_name(name, name_len))) {
+			rc = -EIO;
+			goto out;
+		}
 
 		if (ea_name) {
 			if (ea_name_len == name_len &&
@@ -1128,21 +1136,27 @@ move_smb2_ea_to_cifs(char *dst, size_t dst_size,
 				goto out;
 			}
 		} else {
-			/* 'user.' plus a terminating null */
-			user_name_len = 5 + 1 + name_len;
+			if (!trusted && name_len >= XATTR_TRUSTED_PREFIX_LEN &&
+			    !memcmp(name, XATTR_TRUSTED_PREFIX, XATTR_TRUSTED_PREFIX_LEN))
+				goto next_entry;
+
+			prefix_len = namespaced ? 0 : XATTR_USER_PREFIX_LEN;
+			local_name_len = prefix_len + name_len + 1;
 
 			if (buf_size == 0) {
 				/* skip copy - calc size only */
-				rc += user_name_len;
-			} else if (dst_size >= user_name_len) {
-				dst_size -= user_name_len;
-				memcpy(dst, "user.", 5);
-				dst += 5;
+				rc += local_name_len;
+			} else if (dst_size >= local_name_len) {
+				dst_size -= local_name_len;
+				if (prefix_len) {
+					memcpy(dst, XATTR_USER_PREFIX, prefix_len);
+					dst += prefix_len;
+				}
 				memcpy(dst, src->ea_data, name_len);
 				dst += name_len;
 				*dst = 0;
 				++dst;
-				rc += user_name_len;
+				rc += local_name_len;
 			} else {
 				/* stop before overrun buffer */
 				rc = -ERANGE;
@@ -1150,6 +1164,7 @@ move_smb2_ea_to_cifs(char *dst, size_t dst_size,
 			}
 		}
 
+next_entry:
 		if (!src->next_entry_offset)
 			break;
 
@@ -1221,7 +1236,10 @@ smb2_query_eas(const unsigned int xid, struct cifs_tcon *tcon,
 	info = (struct smb2_file_full_ea_info *)(
 			le16_to_cpu(rsp->OutputBufferOffset) + (char *)rsp);
 	rc = move_smb2_ea_to_cifs(ea_data, buf_size, info,
-			le32_to_cpu(rsp->OutputBufferLength), ea_name);
+			le32_to_cpu(rsp->OutputBufferLength), ea_name,
+			tcon->posix_extensions &&
+			tcon->ses->server->posix_ext_version >=
+				SMB2_POSIX_VERSION_2);
 
  qeas_exit:
 	free_rsp_buf(buftype, rsp_iov.iov_base);
diff --git a/fs/smb/client/xattr.c b/fs/smb/client/xattr.c
index daacc90ce5b0..dd2289169b82 100644
--- a/fs/smb/client/xattr.c
+++ b/fs/smb/client/xattr.c
@@ -40,7 +40,7 @@ enum { XATTR_USER, XATTR_CIFS_ACL, XATTR_ACL_ACCESS, XATTR_ACL_DEFAULT,
 	XATTR_CIFS_NTSD_SACL, XATTR_CIFS_NTSD_OWNER,
 	XATTR_CIFS_NTSD, XATTR_CIFS_NTSD_FULL, XATTR_OS2, XATTR_POSIX };
 
-static bool cifs_valid_posix_ea_name(const char *name, size_t name_len)
+bool cifs_valid_posix_ea_name(const char *name, size_t name_len)
 {
 	const char *separator;
 	size_t offset = 0;
-- 
2.43.0

