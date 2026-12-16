Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.58
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797395392;
	b=d4U3fWfEQkuJayKURvYM41fy22qiVAxrUsNwQqJOcoClhiCKCNCn7wnwUsmex89wRp3Z
	 C/uTA4qRJV7cPHU6BAbJB/zu2gENnyTwScIfdYvOf1hOg5JTy74obaVvHGEtbE1ti0OwB
	 asvUdXa7tPq4uhyuGDROtf0WevZ6vZ/dWSPQ1Yun//O11taMG/IZr7E9O16AvmwaQVVq8
	 khRK+59DmegX9l4g3YOpGFo8C5Ow41FlxlKbkZTV/gc4iyEpHlaJ/rG5ZJ3yMWnsIe/gq
	 fpN+rTncFIWN4n+QmtESrFN1vvDI5GfMYu/YejcyTS2vrbmojP3omzw1OWe+McOGSvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797395392;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=GQvUs8UpFaxOb3Qe1QRJXUTdHaFL9V0X6bSaAyZ5WBI=;
	b=HvHs+EST1HWKLbEJM/lKhekcFbbziRZHVeavWVok0aS5Km4zklyzWAGuli1JHHUcKIDB
	 CxsGd/QdpkV6urBfE9S4zOP4JwyjkZuZUmeTTeRB1SPmVyFnkDsx9/9Ow7VHiBgbT8hKJ
	 5QTWfAdyBMs2rnSjAtaGrtIsMUsq5tjrVUoJ2XN3rDUBBTuRcwXkLjlRWnm0ijYgvvaxy
	 hrGw3cwE0MmWEE5mueNxqkImovy/OAy26zAmbhe2fUZa8MpsAJGVmky4L1kCaQK7B/+t6
	 /9YXZIX7Is6JF67Hn+9P609sqU8yVGpwb3Ymbi7sTRYC6KiNEC/bFUX7z+CcA3l3thQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chenxiaosong.com;
	spf=pass smtp.mailfrom=chenxiaosong.com;
	dkim=pass header.d=chenxiaosong.com header.i=@chenxiaosong.com header.a=rsa-sha256 header.s=key1 header.b="J/ISEt7z";
	arc=none smtp.remote-ip=91.218.175.58
Received: from mta0.migadu.com (out-58.mta0.migadu.com [91.218.175.58])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06613606A31D
	for <linux-cifs@vger.kernel.org>; Wed, 16 Dec 2026 04:29:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06613606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chenxiaosong.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chenxiaosong.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=chenxiaosong.com header.i=@chenxiaosong.com header.a=rsa-sha256 header.s=key1 header.b=J/ISEt7z
X-Envelope-To: linux-cifs@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=1UEwAQ2T6Al3hpTF3+/T5ZQeGLCiqfFPMM0W7esK7qI=;
 c=simple/simple; d=chenxiaosong.com;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797395390; v=1; x=1798000190;
 b=J/ISEt7zDXn/dXDgi3CCUXKLD79qlulRhXCMRWnkTN0NI2bvo6MG8gu2LVpTU/2d3n9WpfIi
 q3SlAeQO/V/xm6tckyaaIKgLXTCZcWtTQ+YOfCOKQfQqVgeQn7HSxeSPqzXe3VuuCWEAHkOXqNd
 KljVx0fT38zaDuJKq+FgCZzz4ooI/gdirhUzRQxk+Q/zBImSzwYx5yoEdOpVwerQjktU2lfQo9s
 idUEXFCW1KUPLrY9ojRpPH2j5rsKlN5xBBZAFAa5vWNVP6j9Gq20IW4MzxumR3vQjGB7neZ5wpb
 q0h0w2oKmGm0OHzd2BYgEf4iNn9sgUbyagMuo/I+41/3Q==
X-Envelope-To: linux-cifs@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id d05071de99954927;
	Wed, 16 Dec 2026 04:29:50 +0000
X-Mizu-Trace-ID: d05071de99954927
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
Subject: [RFC PATCH 02/29] ksmbd: extract SMB EA backing xattr name mapping
Date: Wed, 16 Dec 2026 04:28:49 +0000
Message-ID: <b7390009b61f6d44d2a4e04a409a703e0638801f.1797337087.git.tanze@kylinos.cn>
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
Message-ID: <20261216042849.8uebyMzgmhfLkpx68PfALz45P4sj0MY3ei3nUkgj_E8@z>

From: Ze Tan <tanze@kylinos.cn>

smb2_set_ea() currently prefixes each wire EA name with "user." before
calling the VFS xattr helpers. Move this translation into
ksmbd_map_ea_name_to_xattr() so native namespace mappings can be added
without mixing them with EA request parsing.

On a non-POSIX SMB3 mount, create a test file and set an EA.

  $ touch ea-test
  $ setfattr -n user.review -v hello ea-test

On the server, run getfattr -d ea-test in the backing directory.
Expect user.review="hello" and no user.user.review entry.

Signed-off-by: Ze Tan <tanze@kylinos.cn>
---
 fs/smb/server/smb2pdu.c | 27 ++++++++++++++++++---------
 1 file changed, 18 insertions(+), 9 deletions(-)

diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
index da42fab68feb..97b9a4883d45 100644
--- a/fs/smb/server/smb2pdu.c
+++ b/fs/smb/server/smb2pdu.c
@@ -3709,6 +3709,18 @@ static bool smb2_is_private_ea(const char *name, size_t name_len)
 	return false;
 }
 
+static int ksmbd_map_ea_name_to_xattr(const char *ea_name,
+				      size_t ea_name_len, char *attr_name)
+{
+	if (ea_name_len > XATTR_NAME_MAX - XATTR_USER_PREFIX_LEN)
+		return -EINVAL;
+
+	memcpy(attr_name, XATTR_USER_PREFIX, XATTR_USER_PREFIX_LEN);
+	memcpy(&attr_name[XATTR_USER_PREFIX_LEN], ea_name, ea_name_len);
+	attr_name[XATTR_USER_PREFIX_LEN + ea_name_len] = '\0';
+	return XATTR_USER_PREFIX_LEN + ea_name_len;
+}
+
 /**
  * smb2_set_ea() - handler for setting extended attributes using set
  *		info command
@@ -3724,7 +3736,7 @@ static int smb2_set_ea(struct smb2_ea_info *eabuf, unsigned int buf_len,
 {
 	const struct mnt_idmap *idmap = mnt_idmap(path->mnt);
 	char *attr_name = NULL, *value;
-	int rc = 0;
+	int rc = 0, attr_name_len;
 	unsigned int next = 0;
 
 	if (buf_len < sizeof(struct smb2_ea_info) + eabuf->EaNameLength + 1 +
@@ -3757,8 +3769,10 @@ static int smb2_set_ea(struct smb2_ea_info *eabuf, unsigned int buf_len,
 			    le16_to_cpu(eabuf->EaValueLength),
 			    le32_to_cpu(eabuf->NextEntryOffset));
 
-		if (eabuf->EaNameLength >
-		    (XATTR_NAME_MAX - XATTR_USER_PREFIX_LEN)) {
+		attr_name_len = ksmbd_map_ea_name_to_xattr(eabuf->name,
+							   eabuf->EaNameLength,
+							   attr_name);
+		if (attr_name_len < 0) {
 			rc = -EINVAL;
 			break;
 		}
@@ -3767,18 +3781,13 @@ static int smb2_set_ea(struct smb2_ea_info *eabuf, unsigned int buf_len,
 			break;
 		}
 
-		memcpy(attr_name, XATTR_USER_PREFIX, XATTR_USER_PREFIX_LEN);
-		memcpy(&attr_name[XATTR_USER_PREFIX_LEN], eabuf->name,
-		       eabuf->EaNameLength);
-		attr_name[XATTR_USER_PREFIX_LEN + eabuf->EaNameLength] = '\0';
 		value = (char *)&eabuf->name + eabuf->EaNameLength + 1;
 
 		if (!eabuf->EaValueLength) {
 			rc = ksmbd_vfs_casexattr_len(idmap,
 						     path->dentry,
 						     attr_name,
-						     XATTR_USER_PREFIX_LEN +
-						     eabuf->EaNameLength, NULL);
+						     attr_name_len, NULL);
 
 			/* delete the EA only when it exits */
 			if (rc > 0) {
-- 
2.43.0

