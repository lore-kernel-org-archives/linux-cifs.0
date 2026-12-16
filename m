Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797396102;
	b=HHHuqQT1fy6IfV+eeesgqvqee9yYtgUZb4hDQpVueXgjHEzM5WSbg8VBWDll6yRktoHj
	 MJ5FkMMwX6hFbvaVxliwK9Ys0Kj/ofAgU15tydzX9OSgZrlx0BISsGrmpik9GNz0gS7i0
	 9fQ0l6MSxU78FSnGKyfxCgFYwO8ijeqY+e2hC4PIMt8KT1t/Ssp2RT1R1X6g0KMS2P0l5
	 AgutACiMJP15mQAK9QbwgUwxODbSjcRGXKHNd6gn8WAmIRao0hfJSq0jwPC8ij9Im4Yzm
	 t2HQIg6GkP3mAAHSK5IgMEjnJY27/Iqp4fpia5jr4iHVwsvkfqk1Esyh+dYaIiokF0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797396102;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qV5Sc3tYKjM0iwme+CmnRwE1yIJ7rdw7pbt7jJXsRHo=;
	b=eOf4Z9tgUegVDZhj1h1JQeihQBa1H0GGh1cJuNQ10i2gdjH6LE7DqLLGBsLh/tOIjD+w
	 K1n1H768/ylTmncUR40chjBhLkth7Kve0NEjpLcC3MGziQfhnggbFIAwSyqO5O0j3g61G
	 GUvmikfzPm3qGrmzjRTQhLoIkkun4Yc4tfBQAWmvSI0HjNdCUbZ9rMUzO7momS2Q1/2V3
	 LVAZGEcfyEd6Qn/MMd1d3p8VsiRs/sDTDfTbeUNRpSEUWnmjL10H+LarOuQCmZ5qMvlu+
	 JcPTYXqzaA6Ix7neDJviszySAn/AzP+N+BnT8AmafWG6PDNJysf3gGJxOFgQS9OhH5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=i6GolT14;
	arc=none smtp.remote-ip=95.215.58.53
Received: from mta1.migadu.com (out-53.mta1.migadu.com [95.215.58.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87E5D606A31D
	for <linux-cifs@vger.kernel.org>; Wed, 16 Dec 2026 04:41:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87E5D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=i6GolT14
X-Envelope-To: linux-cifs@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=Vmg1Ozt8FGWx0EsNJBGK9xdrwBl8z/M9YMWPO4bBiaM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797396099; v=1; x=1798000899;
 b=i6GolT146bJUJ+Ijc2oHSxw+cNn1XI5BaJ7NAXjExIKSeEQy6+/uMNLMDVGSKljH+1nSW+r3
 yQEge/LLWJlhbMboF2r/Np0TgKY6Vm0rTba49mBugYWXnmoFhgQvtUMVpMAhNh8IxsioVzlJ2/B
 vfBjxBqyHParCsykz7ZaqB40=
X-Envelope-To: linux-cifs@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id fa4c9baf840d3ae2;
	Wed, 16 Dec 2026 04:41:39 +0000
X-Mizu-Trace-ID: fa4c9baf840d3ae2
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
Subject: [RFC PATCH RESEND 16/29] ksmbd: validate EA lists before CREATE and SET_INFO
Date: Wed, 16 Dec 2026 04:40:21 +0000
Message-ID: <cf9811cee22617fd667de0f71578f30e7985cbf4.1797337087.git.tanze@kylinos.cn>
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
Message-ID: <20261216044021.Juni27TNYOKKY81avyVDQiyprL6udVceGE642svSEpU@z>

From: Ze Tan <tanze@kylinos.cn>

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

