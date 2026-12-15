Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797338642;
	b=DH+urHv+9vGPHXh7FPahBJ8Og5hm2/WR2fEX0P74NGdTGUL87f5Dn/cX5xsGPu+7Q7lH
	 Z6WevZX5Uxn960i5VKC/CeP55y2yTnhC0DSsQJlsOSI+l/yt5/gDUYBYHjJbfoDx7HqQo
	 bQe0dVZdI6fQ3xxbBdjQqQv0VqWus2vxPi2Ub/U3GyUbIfHiA3kOi1GSB4lcpKk5NbVGw
	 zMwpJWimZiv8Us7aIFIL7A2hZpe6oo4H+6vJJ2TSMKKLDakNdcmh9OSIcFFOphmRhQiKK
	 nsEXnTYkrOXnTHlqTOxULaDzuoX8cq5DaMIdTxHvYmCNHE2JGA4UJw+KKkAGtbsKyHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797338642;
	h=DMARC-Filter:X-UUID:X-CID-P-RULE:X-CID-O-INFO:X-CID-META:X-CID-BVR:
	 X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=VEAzAEwNMJPkNkvxZNZHuSNEhRxyc+Km2fBprWwhAoE=;
	b=yVar70Hb1DwqSLTT+PbQbRD5b2WbuYxCQSecTg+wl8lSxGst0Jk2cFxYrCeOJRDGD2w3
	 vPHozVx8UHnfj1UybaW15s1+hrAEm39Cx48LJp+XcBBBB/7L4PRAPnOxoPQ3a/fK+SAlg
	 4qV2f6PUi4nSvkCmbD+ggjHVPRJeWgJIKZRndGlXzcS8BJoHRRTuTVeRu5gYQYKxls/7j
	 msiPSl2jutuqzajsKHNxbtTqcPiFUkvAhCl/t2DZVqq56eKkxFkNQAtvclzqkBUzgjT6K
	 TCnaaILmXTjqdTV4Quru1PJu/f79ICLxqH3fRSjlX0I2otp1EBm5LxGLLkQqnP4OyoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFF39606A68A
	for <linux-cifs@vger.kernel.org>; Tue, 15 Dec 2026 12:43:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EFF39606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: 2f5bc91cf88511f19a56ed5b684f684d-20261215
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:1a6f49e1-5f5e-4fe9-80f5-82c68b6dd15a,IP:0,U
	RL:0,TC:0,Content:-25,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTIO
	N:release,TS:-25
X-CID-META: VersionHash:7db8b62,CLOUDID:2749624b61d4be8bccc3603c70bcb784,BulkI
	D:nil,BulkQuantity:0,SF:81|82|102|865|898,TC:nil,Content:0|15|50|99,EDM:-3
	,IP:nil,URL:0,File:nil,RT:nil,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV
	:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 2f5bc91cf88511f19a56ed5b684f684d-20261215
X-User: tanze@kylinos.cn
Received: from desktop-od00ebi.localdomain [(10.44.16.150)] by mailgw.kylinos.cn
	(envelope-from <tanze@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 1976655569; Tue, 15 Dec 2026 20:43:53 +0800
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
Subject: [RFC PATCH 13/29] ksmbd: factor single EA response encoding
Date: Tue, 15 Dec 2026 20:43:09 +0800
Message-ID: <0bc047ce16d9807ef977e10ede3557e856c472e3.1797337087.git.tanze@kylinos.cn>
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

Check the actual entry length and add padding only between complete
records. Return STATUS_BUFFER_TOO_SMALL if the first record does not
fit, and STATUS_BUFFER_OVERFLOW with the records already encoded if a
later entry does not fit.

On the server, prepare a new file in the backing directory.

  $ touch ea-test
  $ setfattr -n user.a -v x ea-test
  $ setfattr -n user.b -v y ea-test

On a non-POSIX handle, each visible EA occupies 11 bytes.
Vary OutputBufferLength in QUERY_INFO FileFullEaInformation.

  10 bytes   STATUS_BUFFER_TOO_SMALL, no records
  11 bytes   STATUS_BUFFER_OVERFLOW, one 11-byte record
  23 bytes   STATUS_SUCCESS, both records at offsets 0 and 12

Expect NextEntryOffset to be zero in the last returned record.

Signed-off-by: Ze Tan <tanze@kylinos.cn>
---
 fs/smb/server/smb2pdu.c | 138 ++++++++++++++++++++++++----------------
 1 file changed, 82 insertions(+), 56 deletions(-)

diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
index 973d225f8083..694ff55a37fe 100644
--- a/fs/smb/server/smb2pdu.c
+++ b/fs/smb/server/smb2pdu.c
@@ -7498,6 +7498,64 @@ static int smb2_get_info_file_pipe(struct ksmbd_session *sess,
 	return rc;
 }
 
+static void smb2_set_ea_err_status(struct smb2_query_info_rsp *rsp, int err)
+{
+	switch (err) {
+	case -ENOSPC:
+		rsp->hdr.Status = STATUS_BUFFER_TOO_SMALL;
+		break;
+	case -EOPNOTSUPP:
+		rsp->hdr.Status = STATUS_NOT_SUPPORTED;
+		break;
+	case -EPERM:
+	case -EACCES:
+		rsp->hdr.Status = STATUS_ACCESS_DENIED;
+		break;
+	case -ENOMEM:
+		rsp->hdr.Status = STATUS_INSUFFICIENT_RESOURCES;
+		break;
+	case -EIO:
+		rsp->hdr.Status = STATUS_UNEXPECTED_IO_ERROR;
+		break;
+	case -EINVAL:
+		rsp->hdr.Status = STATUS_INVALID_PARAMETER;
+		break;
+	default:
+		rsp->hdr.Status = STATUS_INVALID_HANDLE;
+		break;
+	}
+}
+
+static int smb2_append_ea(const struct path *path, char *xattr_name,
+			  const char *name, size_t name_len, bool allow_empty,
+			  struct smb2_ea_info *entry, size_t available)
+{
+	char *value __free(kfree) = NULL;
+	int value_len;
+	size_t len;
+
+	value_len = ksmbd_vfs_getxattr(mnt_idmap(path->mnt), path->dentry,
+				      xattr_name, &value);
+	if (value_len < 0)
+		return value_len;
+	if (!value_len && !allow_empty)
+		return -ENODATA;
+
+	len = sizeof(*entry) + name_len + 1 + value_len;
+	if (value_len > U16_MAX || len > available)
+		return -ENOSPC;
+
+	entry->NextEntryOffset = 0;
+	entry->Flags = 0;
+	entry->EaNameLength = name_len;
+	entry->EaValueLength = cpu_to_le16(value_len);
+	memcpy(entry->name, name, name_len);
+	entry->name[name_len] = '\0';
+	if (value_len)
+		memcpy(entry->name + name_len + 1, value, value_len);
+	return len;
+}
+
 /**
  * smb2_get_ea() - handler for smb2 get extended attribute command
  * @work:	smb work containing query info command buffer
@@ -7513,13 +7571,12 @@ static int smb2_get_ea(struct ksmbd_work *work, struct ksmbd_file *fp,
 		       struct smb2_query_info_rsp *rsp, void *rsp_org)
 {
 	const struct cred *saved __free(ksmbd_ea_creds) = NULL;
-	struct smb2_ea_info *eainfo, *prev_eainfo;
-	char *name, *ptr, *xattr_list = NULL, *buf;
-	int rc, name_len, value_len, xattr_list_len, idx;
-	ssize_t buf_free_len, alignment_bytes, next_offset, rsp_data_cnt = 0;
+	struct smb2_ea_info *eainfo, *prev_eainfo = NULL;
+	char *name, *xattr_list = NULL;
+	int rc, name_len, xattr_list_len, idx;
+	ssize_t buf_free_len, rsp_data_cnt = 0;
 	struct smb2_ea_info_req *ea_req = NULL;
 	const struct path *path;
-	const struct mnt_idmap *idmap = file_mnt_idmap(fp->filp);
 
 	if (!(fp->daccess & FILE_READ_EA_LE)) {
 		pr_err("Not permitted to read ext attr : 0x%x\n",
@@ -7562,7 +7619,7 @@ static int smb2_get_ea(struct ksmbd_work *work, struct ksmbd_file *fp,
 
 	rc = ksmbd_vfs_listxattr(path->dentry, &xattr_list);
 	if (rc < 0) {
-		rsp->hdr.Status = STATUS_INVALID_HANDLE;
+		smb2_set_ea_err_status(rsp, rc);
 		goto out;
 	} else if (!rc) { /* there is no EA in the file */
 		ksmbd_debug(SMB, "no ea data in the file\n");
@@ -7570,14 +7627,11 @@ static int smb2_get_ea(struct ksmbd_work *work, struct ksmbd_file *fp,
 	}
 	xattr_list_len = rc;
 
-	ptr = (char *)rsp->Buffer;
-	eainfo = (struct smb2_ea_info *)ptr;
-	prev_eainfo = eainfo;
 	idx = 0;
 
 	while (idx < xattr_list_len) {
 		const char *ea_name;
-		size_t visible_name_len;
+		size_t visible_name_len, offset;
 
 		name = xattr_list + idx;
 		name_len = strlen(name);
@@ -7596,55 +7650,29 @@ static int smb2_get_ea(struct ksmbd_work *work, struct ksmbd_file *fp,
 		     memcmp(ea_name, ea_req->name, name_len)))
 			continue;
 
-		ptr = eainfo->name + name_len + 1;
-		value_len = ksmbd_vfs_getxattr(idmap, path->dentry,
-					       name, &buf);
-		if (value_len == -ENODATA)
-			continue;
-		if (value_len < 0) {
-			rc = value_len;
-			rsp->hdr.Status = STATUS_INVALID_HANDLE;
-			goto out;
-		}
-		if (!value_len && !fp->is_posix_ctxt)
+		/* Only entries followed by another record need padding. */
+		offset = min_t(size_t, ALIGN(rsp_data_cnt, 4), buf_free_len);
+		eainfo = (void *)(rsp->Buffer + offset);
+		rc = smb2_append_ea(path, name, ea_name, name_len,
+				    fp->is_posix_ctxt, eainfo, buf_free_len - offset);
+		if (rc == -ENODATA)
 			continue;
-
-		buf_free_len -= (offsetof(struct smb2_ea_info, name) +
-				name_len + 1);
-		buf_free_len -= value_len;
-		if (buf_free_len < 0) {
-			kfree(buf);
+		if (rc == -ENOSPC && rsp_data_cnt) {
+			rsp->hdr.Status = STATUS_BUFFER_OVERFLOW;
 			break;
 		}
+		if (rc < 0) {
+			smb2_set_ea_err_status(rsp, rc);
+			goto out;
+		}
 
-		if (value_len)
-			memcpy(ptr, buf, value_len);
-		kfree(buf);
-
-		ptr += value_len;
-		eainfo->Flags = 0;
-		eainfo->EaNameLength = name_len;
-		memcpy(eainfo->name, ea_name, name_len);
-
-		eainfo->name[name_len] = '\0';
-		eainfo->EaValueLength = cpu_to_le16(value_len);
-		next_offset = offsetof(struct smb2_ea_info, name) +
-			name_len + 1 + value_len;
-
-		/* align next xattr entry at 4 byte bundary */
-		alignment_bytes = ((next_offset + 3) & ~3) - next_offset;
-		if (alignment_bytes) {
-			if (buf_free_len < alignment_bytes)
-				break;
-			memset(ptr, '\0', alignment_bytes);
-			ptr += alignment_bytes;
-			next_offset += alignment_bytes;
-			buf_free_len -= alignment_bytes;
+		if (prev_eainfo) {
+			memset(rsp->Buffer + rsp_data_cnt, 0, offset - rsp_data_cnt);
+			prev_eainfo->NextEntryOffset =
+				cpu_to_le32((char *)eainfo - (char *)prev_eainfo);
 		}
-		eainfo->NextEntryOffset = cpu_to_le32(next_offset);
 		prev_eainfo = eainfo;
-		eainfo = (struct smb2_ea_info *)ptr;
-		rsp_data_cnt += next_offset;
+		rsp_data_cnt = offset + rc;
 
 		if (req->InputBufferLength) {
 			ksmbd_debug(SMB, "single entry requested\n");
@@ -7652,11 +7680,9 @@ static int smb2_get_ea(struct ksmbd_work *work, struct ksmbd_file *fp,
 		}
 	}
 
-	/* no more ea entries */
-	prev_eainfo->NextEntryOffset = 0;
 done:
 	rc = 0;
-	if (rsp_data_cnt == 0)
+	if (!rsp_data_cnt)
 		rsp->hdr.Status = STATUS_NO_EAS_ON_FILE;
 	rsp->OutputBufferLength = cpu_to_le32(rsp_data_cnt);
 out:
-- 
2.43.0

