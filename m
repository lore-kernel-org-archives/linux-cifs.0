Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.68
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797395408;
	b=5ofKDieoN9DEmhg/RIDC5FCOgcB/1tMTqfIi9NGKbTHbqjvL/8kzdR1Ov2wzqKAhmI2q
	 H1vo3UilIkx4RBAnY7ZDMreJGRtMkfWEBl9LOxt0NOEwFUqiX8QWbtTaDr7l+X6iUb953
	 t7mp/4h6FGQiz7ekPguOy9MTbi9ssOBguUlexHfWv+dyxJIK4YAIallvFdxYss3HuaIHv
	 r9msfvM/J/t5TSDSSYgtoycL6ftno356t81yCI81mhRFi1AZsHgWBoPZ6i83OPOzenECn
	 fmSgoSDwDK2r11KVeM2200z/gryO7rGKWvkgDexmtnZP8GIcxNd8Wb6q9Svswu848zA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797395408;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ktrTISU0AlHYrhvaNxs5oR0S9U1MHyeTpyFO0udbMXM=;
	b=jC9WBGk6GHjakZ6kYZgGkD2m4j2KhbQP2/vVbpiATlAL9vW5I2p0udSrAJKZh5hxvReC
	 GkCuWB/VC2E91WPSGLnje1s4GmRzIWfK7A5ZSt3OCQKzeZpz2PU3QU5nxj7SXRGlH4h6z
	 +qeX1TQGJzFQFuTPRI+C3qGownXBM0PSq+9N2oaNXn8LhRtj/hzJOLdxNMXgOoD6anrL5
	 XdbYN0mZCONVPboChST9HFOi0F95ko0br24UyeVRtqs7XxxWXdcdJl1opg1hiGnsKnISQ
	 DYHhsOEzN5hvys5RUy2QY0m0FpOaX/L07nPTa6QGJ6kbNad/UZwQG9+wMdzl+nwfyzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chenxiaosong.com;
	spf=pass smtp.mailfrom=chenxiaosong.com;
	dkim=pass header.d=chenxiaosong.com header.i=@chenxiaosong.com header.a=rsa-sha256 header.s=key1 header.b=rSONsS11;
	arc=none smtp.remote-ip=91.218.175.68
Received: from mta0.migadu.com (out-68.mta0.migadu.com [91.218.175.68])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E26EE606A321
	for <linux-cifs@vger.kernel.org>; Wed, 16 Dec 2026 04:30:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E26EE606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chenxiaosong.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chenxiaosong.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=chenxiaosong.com header.i=@chenxiaosong.com header.a=rsa-sha256 header.s=key1 header.b=rSONsS11
X-Envelope-To: linux-cifs@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=RKNBYSh4iuZ7xEMj5Ub7I+kliVDp5kjJy86M/+ILkXI=;
 c=simple/simple; d=chenxiaosong.com;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797395406; v=1; x=1798000206;
 b=rSONsS11Yz5JWUakOFnByaEDxz41/6DldRgdji3IT1534cAIt/d4i4E64gG8+nr7XA68W5CL
 CTZvW8TSecpJ9wczcBt9/Qzw0BdmYZzPrJXT96RYUT/pOiKlGW6Yen1wTWJds139Q8veqRlF10N
 8qSncCuWvIYo6EJ2fJMT4sBBnSoFg/2ylzVJAOO+o93hPH8kgilWfjtknRcnUWyRz2KFaN3IwOS
 aKX+L1XL8+Cyr0Myy21NgIu1dAHdnci9fNMz25IHGi/fwEWAlCOiHKr06spc4Fmr6tNqS2A++In
 tYnSIsfGaVyf6Y+D8YdHBWeKiWYrSiwJGviTlzGdiC0pQ==
X-Envelope-To: linux-cifs@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id dcf863f2152e4e47;
	Wed, 16 Dec 2026 04:30:04 +0000
X-Mizu-Trace-ID: dcf863f2152e4e47
X-Migadu-Flow: FLOW_OUT
From: ChenXiaoSong <chenxiaosong@chenxiaosong.com>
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
Subject: [RFC PATCH 05/29] ksmbd: handle empty and disappearing EAs
Date: Wed, 16 Dec 2026 04:28:52 +0000
Message-ID: <ad8b50a15be116940c21592648fb5e97fbf0ceb6.1797337087.git.tanze@kylinos.cn>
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
Message-ID: <20261216042852.HihKTNeg0GOYr_tlFb0Y1gwIdcnHEvWQYiwOkpxi9ME@z>

From: Ze Tan <tanze@kylinos.cn>

Return empty values on POSIX opens and skip entries which disappear
during enumeration. Match the complete backing name during legacy EA
removal and use its actual case, including when the value is empty.

On the server, prepare a file in the backing directory.

  $ touch ea-test
  $ setfattr -n user.empty -v '' ea-test
  $ setfattr -n user.keep -v yes ea-test

On a POSIX mount, getfattr -d ea-test should show both entries.
Remove user.empty on the server and repeat the listing. Expect
user.keep="yes" even if removal races with enumeration.

Signed-off-by: Ze Tan <tanze@kylinos.cn>
---
 fs/smb/server/smb2pdu.c | 46 +++++++++++++++++------------------------
 fs/smb/server/vfs.c     |  2 +-
 2 files changed, 20 insertions(+), 28 deletions(-)

diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
index f876417d3343..a363f5d6e34f 100644
--- a/fs/smb/server/smb2pdu.c
+++ b/fs/smb/server/smb2pdu.c
@@ -3800,28 +3800,16 @@ static int smb2_set_ea(struct smb2_ea_info *eabuf, unsigned int buf_len,
 		value = (char *)&eabuf->name + eabuf->EaNameLength + 1;
 
 		if (!eabuf->EaValueLength) {
-			rc = ksmbd_vfs_casexattr_len(idmap,
-						     path->dentry,
-						     attr_name,
-						     attr_name_len, NULL);
-
-			/* delete the EA only when it exits */
-			if (rc > 0) {
-				rc = ksmbd_vfs_remove_xattr(idmap,
-							    path,
-							    attr_name,
+			rc = ksmbd_vfs_casexattr_len(idmap, path->dentry,
+						    attr_name, attr_name_len + 1,
+						    attr_name);
+			if (rc >= 0)
+				rc = ksmbd_vfs_remove_xattr(idmap, path, attr_name,
 							    get_write);
-
-				if (rc < 0) {
-					ksmbd_debug(SMB,
-						    "remove xattr failed(%d)\n",
-						    rc);
-					break;
-				}
-			}
-
-			/* if the EA doesn't exist, just do nothing. */
-			rc = 0;
+			if (rc == -ENOENT || rc == -ENODATA)
+				rc = 0;
+			if (rc < 0)
+				break;
 		} else {
 			rc = ksmbd_vfs_setxattr(idmap, path, attr_name, value,
 						le16_to_cpu(eabuf->EaValueLength),
@@ -7473,24 +7461,28 @@ static int smb2_get_ea(struct ksmbd_work *work, struct ksmbd_file *fp,
 			continue;
 
 		ptr = eainfo->name + name_len + 1;
-		buf_free_len -= (offsetof(struct smb2_ea_info, name) +
-				name_len + 1);
-		/* bailout if xattr can't fit in buf_free_len */
 		value_len = ksmbd_vfs_getxattr(idmap, path->dentry,
 					       name, &buf);
-		if (value_len <= 0) {
-			rc = -ENOENT;
+		if (value_len == -ENODATA)
+			continue;
+		if (value_len < 0) {
+			rc = value_len;
 			rsp->hdr.Status = STATUS_INVALID_HANDLE;
 			goto out;
 		}
+		if (!value_len && !fp->is_posix_ctxt)
+			continue;
 
+		buf_free_len -= (offsetof(struct smb2_ea_info, name) +
+				name_len + 1);
 		buf_free_len -= value_len;
 		if (buf_free_len < 0) {
 			kfree(buf);
 			break;
 		}
 
-		memcpy(ptr, buf, value_len);
+		if (value_len)
+			memcpy(ptr, buf, value_len);
 		kfree(buf);
 
 		ptr += value_len;
diff --git a/fs/smb/server/vfs.c b/fs/smb/server/vfs.c
index 47681d3f3be2..a619d4349b09 100644
--- a/fs/smb/server/vfs.c
+++ b/fs/smb/server/vfs.c
@@ -2072,7 +2072,7 @@ ssize_t ksmbd_vfs_casexattr_len(const struct mnt_idmap *idmap,
 		ksmbd_debug(VFS, "%s, len %zd\n", name, strlen(name));
 		if (strncasecmp(attr_name, name, attr_name_len))
 			continue;
-		if (actual_name && strlen(name) + 1 != attr_name_len)
+		if (strlen(name) + 1 != attr_name_len)
 			continue;
 
 		value_len = ksmbd_vfs_xattr_len(idmap, dentry, name);
-- 
2.43.0

