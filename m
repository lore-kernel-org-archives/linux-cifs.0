Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.149
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797396055;
	b=qif0QxcAOYhpDt729nb7Fa2wLW1HXMQpbjFS0vgH1ATuRvc7XIPVnswFKK6eYul2F/pK
	 5A0T0TofvuGF8f0M5XS62bCvcMsLFT3Mser6/PWUFLX/EIGc+t7ekS1kae2wc5JUtVPIM
	 enJl8iv1wy/IEtdMkaTwTHUJC8iFXY82q6Svh8P1gNsA3sW82y+dFAz+GhFn7nwicdBm9
	 MlXK/IOhnpovmWkmPRLYlaRCraDmXtygVIlJCHYLXtmJo2ZbqiOa+VHl1bF4uX3V1UbVC
	 5IQhVFMUsn94Q8/80kANvAhNEFV10+2WG5axzoH/Kq+1BV9pSabou01iXVv0hVt8puA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797396055;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=GQvUs8UpFaxOb3Qe1QRJXUTdHaFL9V0X6bSaAyZ5WBI=;
	b=tJL5SydtklwiCDndeUc4eD08QdfELGSf6WZDeLR8xf5zlVELgV0m3rWlWTLqKNkCdKY7
	 GDMo7qC+F8OXL39k6BJDIH3aAwsFcXFzps4zwLOSDK2/eYAnFiyxRrGCbqF51Jnyqk1Dv
	 zYTnMkkKWtw/+B/ZRtz9N8F7lTmc/d0GS/wcb2cPvp8k2gdAd//AoTSXsX1qPXfbsq3lV
	 dGSY6e4v6HhP2gcEpEa2zG/Habzualf7TKMJRdHpD6fBMFwy7yOZh5sE9oo+tYIkGi8/L
	 gpdc6QOkO9gJrGNNRG9joZkcrEdmebZJB+7t81bQ/cqPkW1y5cfd0nUoOwxtDkmGOcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=BSouVjNE;
	arc=none smtp.remote-ip=91.218.175.149
Received: from mta0.migadu.com (out-149.mta0.migadu.com [91.218.175.149])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F19B606A31D
	for <linux-cifs@vger.kernel.org>; Wed, 16 Dec 2026 04:40:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F19B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=BSouVjNE
X-Envelope-To: linux-cifs@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=1UEwAQ2T6Al3hpTF3+/T5ZQeGLCiqfFPMM0W7esK7qI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797396052; v=1; x=1798000852;
 b=BSouVjNE1ISz+uQ2vEj0vJcF9aSFSTGA6psqanJhnDH7LjioWx3TLWYAUP60gOglvc43R8Ux
 Ej10BALv+YagY1NKqgyyHaPz/fdVaKVBd1/ncyAf/IEZ6oNIZLgghYV/NgzWIrkth5G0f6x0KEd
 I50Xvq6jsie05fjkONXQwKlE=
X-Envelope-To: linux-cifs@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 0eda65c5ba6961a5;
	Wed, 16 Dec 2026 04:40:52 +0000
X-Mizu-Trace-ID: 0eda65c5ba6961a5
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
Subject: [RFC PATCH RESEND 02/29] ksmbd: extract SMB EA backing xattr name mapping
Date: Wed, 16 Dec 2026 04:40:07 +0000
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
Message-ID: <20261216044007.DurE5foC0cXfl1vKob4u6mjWKUsQZRvzBuinVOjnabk@z>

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

