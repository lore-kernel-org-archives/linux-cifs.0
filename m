Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.39
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797396092;
	b=zNYabSqg+AznSQQ8MQjVYYhIDTBvvfXk5QpsQoDhYMaj3lDE/GJgHl5JkAqP2LrqkTyt
	 LAh4qMR5R8OKSfX0VrJVNiabAn4vwkHxunnfpEGQBBYtBS9kvIrjMog8I4tfdtFLT4b8E
	 PAKQ9lg8Umt5d9Ily9toDQN9zg9ImqUSG+PW5CR7iAvRSceFpFullvULBTTtp/mPYRLFW
	 Vhf0BjB2atm1LqHTZSxtsLs/G4YZl4F8ZQxyMRLQ3ep9IJTnud5mokm9ZSp9GH2I1jdL4
	 U8P1i6L8VeJQlNiFcgj05RLFO/cscv52bG8Br38oLrpDrauwSjOVgsyLLeQOzpz1P5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797396092;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=RKHZh3tG0rPCzemrwrVMr2PEilZRU3bO8pfa0dlFcH8=;
	b=hZF43pbhUV6TkD8n3MlgBQ2Otw4W2YvkgVQ8pgtdBInAERF9izl7Z+Xs0NK+1KbQVHDH
	 RNY5NkEp/fK6gM63IqXbQ1yMzZvxK3QXoRPFN5dniEJoQ65YIPIjr72x7rrCuBG9XpXOL
	 tFywjqQEIfgZi1XxOhLhqpuj9iISq6YyNnlcj8ZkaAS5uZ9BCGUZOYdQRA+hZRKxmEwBy
	 l3mGzYfEL+798IFGXVseB+S0bWHDvVrPr6rahF9hAvD6O0z6C7fpyOihs6Bgwa3Z5YNKn
	 PnNb2tc98ldCKGRvCjjy0aUOwAUTeKYrzWxFMJ3XyQr06i9zUhHg0D9Saxi1FFU1ODw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Cp1X9AaM;
	arc=none smtp.remote-ip=95.215.58.39
Received: from mta1.migadu.com (out-39.mta1.migadu.com [95.215.58.39])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3434E606A31D
	for <linux-cifs@vger.kernel.org>; Wed, 16 Dec 2026 04:41:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3434E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Cp1X9AaM
X-Envelope-To: linux-cifs@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=udP7PpWcjfXCxqPRe9MW4IpZwC1tws3mlOwezvmaVQw=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797396090; v=1; x=1798000890;
 b=Cp1X9AaMsJPsvEHv6bvgHcN8ZrZzr+oiR6llb3L79YDG2hyNO5OVzODqlzZuJT71QG/YDZH8
 3JneQ8gfKc7ZI3t3KxXzrgf0wOc/CIH5x1z+y1dd1PE8W0oBxA4c88NTXLbjV2izzLL5QjNBSw0
 2sKk90+gnMknJPUQ2huHHTvQ=
X-Envelope-To: linux-cifs@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id b6bb5e33560e235e;
	Wed, 16 Dec 2026 04:41:30 +0000
X-Mizu-Trace-ID: b6bb5e33560e235e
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
Subject: [RFC PATCH RESEND 13/29] ksmbd: factor single EA response encoding
Date: Wed, 16 Dec 2026 04:40:18 +0000
Message-ID: <0bc047ce16d9807ef977e10ede3557e856c472e3.1797337087.git.tanze@kylinos.cn>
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
Message-ID: <20261216044018.YxSREeWWyCdjO2d0jCsujokteCs7s7TnFztYmDB1HnI@z>

From: Ze Tan <tanze@kylinos.cn>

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

