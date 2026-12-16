Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.161
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797396065;
	b=hGrM/2DeZUc0Jx4WtmMHuoA8mGXWx0K1fdsYKoD+eRgRTlAlBJ5clZs2JH7bmPPQMzp0
	 DN9HHPF9Yd2moeO47cnb4SIViRIdFXYUBGkbncoZinhH8sVcM1xxlTAiEJEYGW1CxyBCI
	 NSUjHKcNv+i8u6kPadjGXV+McPh0mDnaIz8M0eUmg3/zV92eky8x5EVynmZlT+WUP32jq
	 6e2SnE+mtGPwjSF4QrvcoRlSl6g1FC7dIRoKOUA2HCwASqIWgRvu4aBA0w24OQSf5jw29
	 zJ5z1EjxC8g6Bg+MviH/r40raw6b8JAQ1eesf+SIrIFga/96hjaF2mBCNt4/lQEuntA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797396065;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ktrTISU0AlHYrhvaNxs5oR0S9U1MHyeTpyFO0udbMXM=;
	b=WOiD/ylhOaXX/llYpjc1b1aiPaa2FQLhCgAjGhMCGW+9VduPMUUNRLEuJ1Vuj8Y1oFZF
	 dtDE9CRxCmIwYijkGLE9mh6HFh07ZFWTkq/4rGA5XGy+0/5EtIlj+tp6IhpW3EI0bO7k2
	 IwhPtC3Lg+Z0Oj4lm0b3vlOA143sEUHynREWwX+Baewq4EthDJ8s5hpPB5QZ2ZhnOmmQJ
	 GICGFXxHhtXKHVlQ5cAEWUoXnltmB0W6opZeyos8vCKx5TIEmflRJ+wRPJ92lzbcTfYJa
	 dcdFmyBWeQvfEOxK2OodRG5kXVXwGnWUnZrdKMyHvLfrlZxlB53wGSjjw44JyCwFisQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=MpMplHcd;
	arc=none smtp.remote-ip=91.218.175.161
Received: from mta0.migadu.com (out-161.mta0.migadu.com [91.218.175.161])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70460606A337
	for <linux-cifs@vger.kernel.org>; Wed, 16 Dec 2026 04:41:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70460606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=MpMplHcd
X-Envelope-To: linux-cifs@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=RKNBYSh4iuZ7xEMj5Ub7I+kliVDp5kjJy86M/+ILkXI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797396062; v=1; x=1798000862;
 b=MpMplHcdqeo4wLsgKWp9B4fPtsQbMGMheE4qRHvkMRMkZrnyJ7Ftbpe+kDWe2ofrQdbsYwkv
 4elxgr4NdjMbcnHkhRJB6DpT2jcEZOP54uua2h32NwsdGJopMuHPULrjyzbV0OCVE266gMC1jIU
 qv2s5EVBNR7aUkWIcyB0csM0=
X-Envelope-To: linux-cifs@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id eee5ff689719bb00;
	Wed, 16 Dec 2026 04:41:02 +0000
X-Mizu-Trace-ID: eee5ff689719bb00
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
Subject: [RFC PATCH RESEND 05/29] ksmbd: handle empty and disappearing EAs
Date: Wed, 16 Dec 2026 04:40:10 +0000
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
Message-ID: <20261216044010.F9HIxjvqb4G62uAA3zfeDuUi_4ED2WydPh5_Pg5-3fU@z>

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

