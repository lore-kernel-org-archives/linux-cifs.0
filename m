Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797338629;
	b=LRRLv9S6J/d5TgPpcLk+ilA85Nbp+rZ7FcS8ViYV7MOcyBA1WS4yRsFNYx+YrPNj0m3T
	 iMv269QZRinex3zyvbW14nvL+W6ZrQ/FTlxm2NS38sYRZq+xGFcAIIn/H7TdZg6/0VMWo
	 Gku5TaCGA3nH0/a9wN/kxZaMmnAytOQpVRr99RssfDAflfWfACx6F2hXxXQA22LGU9uqA
	 XPtqTdtUpAIvC2TDGHiDpEPZLo8EA/fYTk0IgjNUspO/CIMJnQGqu+NjiYPx2fxJRETRm
	 QHLtG1SWMA/8/MP0/YofVgU0cvNB53O74v8B3mZenXwnwK8ZtBgAggR5cDuDM41hgFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797338629;
	h=DMARC-Filter:X-UUID:X-CID-P-RULE:X-CID-O-INFO:X-CID-META:X-CID-BVR:
	 X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=JxpIu1gbQAvyWWYPb3+/HusMNbW5ZGFODvz/yjDIqLI=;
	b=CDIB7fp4dNNBGS4Fl+OZM5WWT1AF6kAyTTGEOh9sBw9XUIW9L5cYYrvv+rgOaFwgTqQB
	 q6wdAT9f1e4WL7N1EImfizPGt9N1nhexP8DgC4cZlWh5rjBbvBalKvRYDVs8oI2nOwsgS
	 CZJaxCqh1Kcqg0bclVzWez4rtiJMh/cCz1e6fpDaba7LAuEi6seCz6DWBmtMnOY9fuqro
	 EVed2P5V+ZsdTssKUsUgaZ7n32OJvdap6VFbNQF91fdTTOOBnsMvyz3M96UYN5yhmAonk
	 7WIh86NcmyvYdI7oeOram/32zlCe0XukrJ4lUPOGNLO53dSWFwHSjN3ecnzJ6qhk+mA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AF7E606A31D
	for <linux-cifs@vger.kernel.org>; Tue, 15 Dec 2026 12:43:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9AF7E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: 29a47e4cf88511f19a56ed5b684f684d-20261215
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:c1905661-ef65-4513-a756-793bba31b08e,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:7db8b62,CLOUDID:8c909e737bbec0995b14bb7e5ba13cfe,BulkI
	D:nil,BulkQuantity:0,SF:81|82|102|865|898,TC:nil,Content:0|15|50|99,EDM:-3
	,IP:nil,URL:0,File:nil,RT:nil,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV
	:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 29a47e4cf88511f19a56ed5b684f684d-20261215
X-User: tanze@kylinos.cn
Received: from desktop-od00ebi.localdomain [(10.44.16.150)] by mailgw.kylinos.cn
	(envelope-from <tanze@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 2128174357; Tue, 15 Dec 2026 20:43:43 +0800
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
Subject: [RFC PATCH 05/29] ksmbd: handle empty and disappearing EAs
Date: Tue, 15 Dec 2026 20:43:01 +0800
Message-ID: <ad8b50a15be116940c21592648fb5e97fbf0ceb6.1797337087.git.tanze@kylinos.cn>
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

