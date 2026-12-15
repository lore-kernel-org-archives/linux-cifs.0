Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797338644;
	b=dRygBNeI7nwWxEmH6b7dywqddcLfz5XC2yFkSnOWV5Lj9Xu1SmiABjpUf2GvtTc4CQm3
	 TopklhDPfunk0GRwH7QpyqQszWUv3wO9g1UbxN9A1ZqvlqCBaT3VG5npiDnYQb6pL5YRi
	 eCS32Zx7MV3+DX9wqinpbq6/+4OF5aE2eZOK0M/ayiqtdtjcqNIoiqEx8xzLoHxJ0Byf6
	 nim9q73R6dLJxCxiuZznFNYtg73KDy3pAAjFv5ox9WIAzvaHW9MUJiEtZnActNREuD6+X
	 MU3aMjUXlQXJXn4F/67/+sZfgbfZsch6QNj85lML29+GOLNLEA4+2mOOdQD65dowxeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797338644;
	h=DMARC-Filter:X-UUID:X-CID-P-RULE:X-CID-O-INFO:X-CID-META:X-CID-BVR:
	 X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=NnnZ/2WlvCf0QKjKBcRPQNRbZebYmXmE7RVyASnuQpg=;
	b=FkX7rtOOqTC58BL4EnuZHIahWhiqpU7UgW+QZIhfMFvMe9aAc3mcYbY+/eicoKM3sw+9
	 904hldjMgOp4Lds3ibZ4MErDWFCCXNOClrq/nlTE6AurLWhIgfKcrlR7MDgmNUoI5ThGd
	 Be/4TYtrWOZ3OV8ctIkQhrck0l0HvsZ8Etbgiaf8GlSRqSxJyRjPhMYG/PZDYn64JUPBx
	 rebgnXcJEfqnNVrFPzZubVyqUOTBev3iN1UecreuuL8EaCJLVYQ5qnac6bRJ1c3hOJbD6
	 p6T5FtEJZWdrA+Nv8lGwlJdLKnferjIjIJmjRymQB7zJ39RGI4uxf5e+fcdbWgY3XSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4AC6606A683
	for <linux-cifs@vger.kernel.org>; Tue, 15 Dec 2026 12:44:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4AC6606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: 301b78acf88511f19a56ed5b684f684d-20261215
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:070c4405-3bac-403e-8d24-78c2d9f30bf7,IP:0,U
	RL:0,TC:0,Content:-25,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTIO
	N:release,TS:-25
X-CID-META: VersionHash:7db8b62,CLOUDID:dcc3d6433db76dadde6cc0c50b02956d,BulkI
	D:nil,BulkQuantity:0,SF:81|82|102|865|898,TC:nil,Content:0|15|50|99,EDM:-3
	,IP:nil,URL:0,File:nil,RT:nil,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV
	:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 301b78acf88511f19a56ed5b684f684d-20261215
X-User: tanze@kylinos.cn
Received: from desktop-od00ebi.localdomain [(10.44.16.150)] by mailgw.kylinos.cn
	(envelope-from <tanze@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 361956569; Tue, 15 Dec 2026 20:43:54 +0800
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
Subject: [RFC PATCH 14/29] ksmbd: query namespace-qualified EAs
Date: Tue, 15 Dec 2026 20:43:10 +0800
Message-ID: <6ef5e62dbf3478c30311baa0dea9672d9285d57a.1797337087.git.tanze@kylinos.cn>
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

Use full xattr names on POSIX v2 opens. Look up an explicitly named
attribute directly and use the existing enumeration path for a list.

With the full series, prepare ea-test in the backing directory.

  $ touch ea-test
  $ setfattr -n user.foo -v exact ea-test
  $ setfattr -n user.foobar -v longer ea-test

On a POSIX v2 mount, run

  $ getfattr -n user.foo ea-test
  $ getfattr -n user.missing ea-test

Expect exact and then ENODATA. Trace the server to confirm that
the named lookup skips enumeration.

Signed-off-by: Ze Tan <tanze@kylinos.cn>
---
 fs/smb/server/smb2pdu.c | 46 +++++++++++++++++++++++++++++++++++++----
 1 file changed, 42 insertions(+), 4 deletions(-)

diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
index 694ff55a37fe..a7714971c5b2 100644
--- a/fs/smb/server/smb2pdu.c
+++ b/fs/smb/server/smb2pdu.c
@@ -3809,8 +3809,20 @@ static int ksmbd_map_ea_name_to_xattr(const char *ea_name,
 
 static int ksmbd_map_xattr_to_ea_name(const char *name, size_t name_len,
 				      const char **ea_name,
-				      size_t *ea_name_len)
+				      size_t *ea_name_len, bool namespaced)
 {
+	if (ksmbd_is_private_xattr(name, name_len))
+		return 0;
+
+	if (namespaced) {
+		if (ksmbd_validate_posix_ea_name(name, name_len))
+			return 0;
+
+		*ea_name = name;
+		*ea_name_len = name_len;
+		return 1;
+	}
+
 	if (strncmp(name, XATTR_USER_PREFIX, XATTR_USER_PREFIX_LEN))
 		return 0;
 
@@ -7577,6 +7589,8 @@ static int smb2_get_ea(struct ksmbd_work *work, struct ksmbd_file *fp,
 	ssize_t buf_free_len, rsp_data_cnt = 0;
 	struct smb2_ea_info_req *ea_req = NULL;
 	const struct path *path;
+	bool namespaced = fp->is_posix_ctxt &&
+		work->conn->posix_ext_version >= SMB2_POSIX_VERSION_2;
 
 	if (!(fp->daccess & FILE_READ_EA_LE)) {
 		pr_err("Not permitted to read ext attr : 0x%x\n",
@@ -7585,7 +7599,7 @@ static int smb2_get_ea(struct ksmbd_work *work, struct ksmbd_file *fp,
 	}
 
 	path = &fp->filp->f_path;
-	/* single EA entry is requested with given user.* name */
+	/* An input buffer requests an EA by name. */
 	if (req->InputBufferLength) {
 		if (le32_to_cpu(req->InputBufferLength) <=
 		    sizeof(struct smb2_ea_info_req))
@@ -7596,8 +7610,15 @@ static int smb2_get_ea(struct ksmbd_work *work, struct ksmbd_file *fp,
 
 		if (le32_to_cpu(req->InputBufferLength) <
 		    offsetof(struct smb2_ea_info_req, name) +
-		    ea_req->EaNameLength)
+		    ea_req->EaNameLength + 1)
 			return -EINVAL;
+		if (namespaced &&
+		    (ea_req->name[ea_req->EaNameLength] ||
+		     ksmbd_validate_posix_ea_name(ea_req->name,
+						 ea_req->EaNameLength))) {
+			rsp->hdr.Status = STATUS_INVALID_EA_NAME;
+			return -EINVAL;
+		}
 	} else {
 		/* need to send all EAs, if no specific EA is requested*/
 		if (le32_to_cpu(req->Flags) & SL_RETURN_SINGLE_ENTRY)
@@ -7617,6 +7638,23 @@ static int smb2_get_ea(struct ksmbd_work *work, struct ksmbd_file *fp,
 	if (IS_ERR(saved))
 		return PTR_ERR(saved);
 
+	if (namespaced && ea_req) {
+		if (ksmbd_is_private_xattr(ea_req->name, ea_req->EaNameLength))
+			return -EACCES;
+
+		eainfo = (struct smb2_ea_info *)rsp->Buffer;
+		rc = smb2_append_ea(path, ea_req->name, ea_req->name,
+				    ea_req->EaNameLength, true, eainfo, buf_free_len);
+		if (rc == -ENODATA)
+			goto done;
+		if (rc < 0) {
+			smb2_set_ea_err_status(rsp, rc);
+			return rc;
+		}
+		rsp_data_cnt = rc;
+		goto done;
+	}
+
 	rc = ksmbd_vfs_listxattr(path->dentry, &xattr_list);
 	if (rc < 0) {
 		smb2_set_ea_err_status(rsp, rc);
@@ -7640,7 +7678,7 @@ static int smb2_get_ea(struct ksmbd_work *work, struct ksmbd_file *fp,
 		idx += name_len + 1;
 
 		if (!ksmbd_map_xattr_to_ea_name(name, name_len, &ea_name,
-						&visible_name_len))
+						&visible_name_len, namespaced))
 			continue;
 
 		name_len = visible_name_len;
-- 
2.43.0

