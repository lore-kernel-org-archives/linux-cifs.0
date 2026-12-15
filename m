Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797338643;
	b=sMVWPYQPzm/L9yXGcZeZWs32zdCOyVeWSO+RpnsEVFtADvMap7a0QREfDY+epeafubaT
	 U5svrRYssPiTMAHeY7YhYBWsZqM2RhUYJke4ggvpmGWPqsKH4mjyjAQ2tUZK9mKbRNrH7
	 Y/t0QMnc/yvy2AGAwTHWSJEfjvrb/k5bzYoiGNmZRTChtSXBaBHHyMGP382VDVimNO5s7
	 CtUcnkC3GwBEjwTnLqxvedJdHO9nFvKqAZ24kWrKbZL6ZvYJc2fZSILW0QiGeJyi76U0f
	 UEg1SN7EIkbrNUIBpXf9y3sZ0mlux/mp4F0QNvIAFkFqm+DryJdyjD2aHCxWWqfgnmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797338643;
	h=DMARC-Filter:X-UUID:X-CID-P-RULE:X-CID-O-INFO:X-CID-META:X-CID-BVR:
	 X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=YgHQLhwNjUzjRIeCTE1h2gvHFcLbT9cgoUCIXwtz0k4=;
	b=nYlmpEIfvGzOY/NxoDxfoPoZEu2uEhG/gc86zdtjwFl7mMMcc/LaanbMRx5r7KbaKF8/
	 Kvc1jdA+3rpEUeaw9NOkuq+iR32TJM+Q/tL+4H27ViQkLT1dN8Y+9b9sthJJUWwSINLa5
	 E+sqPMyFwYcfJvpnl4Vmmgp23uOfwxq64JrT4G5CMiHQcKEYlUcGZt+bmTNquEXnFjupW
	 NPPpzLBNYGziRaIix3VlEQlJetV18nmHC1sDw/h2p4rc6rldxXxQj8HETfCGtN/A0+Tz3
	 7a+UG0g4FC6bHkQhvDIeEPdLz21BiEr8TXBT8e3kY0o6uBS3FYWQF8AeDbmUihkR4Lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43789606A329
	for <linux-cifs@vger.kernel.org>; Tue, 15 Dec 2026 12:44:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43789606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: 31349a7af88511f19a56ed5b684f684d-20261215
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:c6b103ae-c232-45cd-82db-0453231e7f1d,IP:0,U
	RL:0,TC:0,Content:-25,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTIO
	N:release,TS:-25
X-CID-META: VersionHash:7db8b62,CLOUDID:21d5118322cf11ad7174d509111604d5,BulkI
	D:nil,BulkQuantity:0,SF:81|82|102|865|898,TC:nil,Content:0|15|50|99,EDM:-3
	,IP:nil,URL:0,File:nil,RT:nil,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV
	:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 31349a7af88511f19a56ed5b684f684d-20261215
X-User: tanze@kylinos.cn
Received: from desktop-od00ebi.localdomain [(10.44.16.150)] by mailgw.kylinos.cn
	(envelope-from <tanze@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 1510656996; Tue, 15 Dec 2026 20:43:56 +0800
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
Subject: [RFC PATCH 16/29] ksmbd: validate EA lists before CREATE and SET_INFO
Date: Tue, 15 Dec 2026 20:43:12 +0800
Message-ID: <cf9811cee22617fd667de0f71578f30e7985cbf4.1797337087.git.tanze@kylinos.cn>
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

Check the entire list before creating an object or changing the first
EA in a multi-entry SET_INFO request. A malformed or prohibited later
entry must fail before any earlier entry has been applied.

With the full series, send two EAs on a POSIX v2 handle. Put
user.first before system.posix_acl_access in the list.

For CREATE with an ExtA context, expect STATUS_NOT_SUPPORTED and
no new file. For SET_INFO on an existing file, expect the same
status and verify that user.first retains its previous value.

Signed-off-by: Ze Tan <tanze@kylinos.cn>
---
 fs/smb/server/smb2pdu.c | 47 +++++++++++++++++++++++++++++------------
 1 file changed, 34 insertions(+), 13 deletions(-)

diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
index ea189f60bec4..8ba7359f0688 100644
--- a/fs/smb/server/smb2pdu.c
+++ b/fs/smb/server/smb2pdu.c
@@ -3882,7 +3882,7 @@ DEFINE_FREE(ksmbd_ea_creds, const struct cred *, ksmbd_ea_revert_creds(_T));
  * @work:	SMB work for setting the response status
  * @eabuf:	set info command buffer
  * @buf_len:	set info command buffer length
- * @path:	dentry path for get ea
+ * @path:	dentry path, or NULL to validate the EA list
  * @get_write:	get write access to a mount
  * @namespaced:	the wire name includes the xattr namespace
  *
@@ -3895,14 +3895,16 @@ static int smb2_set_ea(struct ksmbd_work *work, struct smb2_ea_info *eabuf,
 	struct smb2_hdr *rsp_hdr = work->next_smb2_rcv_hdr_off ?
 		ksmbd_resp_buf_next(work) : smb_get_msg(work->response_buf);
 	const struct cred *saved __free(ksmbd_ea_creds) = NULL;
-	const struct mnt_idmap *idmap = mnt_idmap(path->mnt);
+	const struct mnt_idmap *idmap = path ? mnt_idmap(path->mnt) : NULL;
 	char *attr_name = NULL, *value;
 	int rc = 0, attr_name_len;
 	unsigned int next;
 
-	saved = ksmbd_ea_override_creds();
-	if (IS_ERR(saved))
-		return PTR_ERR(saved);
+	if (path) {
+		saved = ksmbd_ea_override_creds();
+		if (IS_ERR(saved))
+			return PTR_ERR(saved);
+	}
 
 	attr_name = kmalloc(XATTR_NAME_MAX + 1, KSMBD_DEFAULT_GFP);
 	if (!attr_name)
@@ -3972,6 +3974,9 @@ static int smb2_set_ea(struct ksmbd_work *work, struct smb2_ea_info *eabuf,
 			break;
 		}
 
+		if (!path)
+			goto next;
+
 		value = (char *)&eabuf->name + eabuf->EaNameLength + 1;
 
 		if (!eabuf->EaValueLength) {
@@ -5500,6 +5505,17 @@ int smb2_open(struct ksmbd_work *work)
 
 	/*create file if not present */
 	if (!file_present) {
+		bool namespaced = posix_ctxt &&
+			conn->posix_ext_version >= SMB2_POSIX_VERSION_2;
+
+		if (ea_ctx) {
+			rc = smb2_set_ea(work, smb2_context_data(ea_ctx),
+					 le32_to_cpu(ea_ctx->DataLength),
+					 NULL, false, namespaced);
+			if (rc)
+				goto err_out;
+		}
+
 		rc = smb2_creat(work, &path, name, open_flags,
 				posix_ctxt ? posix_mode : (umode_t)-1,
 				req->CreateOptions & FILE_DIRECTORY_FILE_LE);
@@ -5514,9 +5530,6 @@ int smb2_open(struct ksmbd_work *work)
 		created = true;
 		idmap = mnt_idmap(path.mnt);
 		if (ea_ctx) {
-			bool namespaced = posix_ctxt &&
-				conn->posix_ext_version >= SMB2_POSIX_VERSION_2;
-
 			rc = smb2_set_ea(work, smb2_context_data(ea_ctx),
 					 le32_to_cpu(ea_ctx->DataLength),
 					 &path, true, namespaced);
@@ -9905,6 +9918,11 @@ static int smb2_set_info_file(struct ksmbd_work *work, struct ksmbd_file *fp,
 	}
 	case FILE_FULL_EA_INFORMATION:
 	{
+		struct smb2_ea_info *ea = (struct smb2_ea_info *)buffer;
+		bool namespaced = fp->is_posix_ctxt &&
+			work->conn->posix_ext_version >= SMB2_POSIX_VERSION_2;
+		int rc;
+
 		if (!(fp->daccess & FILE_WRITE_EA_LE)) {
 			pr_err("Not permitted to write ext  attr: 0x%x\n",
 			       le32_to_cpu(fp->daccess));
@@ -9914,11 +9932,14 @@ static int smb2_set_info_file(struct ksmbd_work *work, struct ksmbd_file *fp,
 		if (buf_len < sizeof(struct smb2_ea_info))
 			return -EMSGSIZE;
 
-		return smb2_set_ea(work, (struct smb2_ea_info *)buffer,
-				   buf_len, &fp->filp->f_path, true,
-				   fp->is_posix_ctxt &&
-				   work->conn->posix_ext_version >=
-					SMB2_POSIX_VERSION_2);
+		if (ea->NextEntryOffset) {
+			rc = smb2_set_ea(work, ea, buf_len, NULL, false, namespaced);
+			if (rc)
+				return rc;
+		}
+
+		return smb2_set_ea(work, ea, buf_len, &fp->filp->f_path, true,
+				   namespaced);
 	}
 	case FILE_POSITION_INFORMATION:
 	{
-- 
2.43.0

