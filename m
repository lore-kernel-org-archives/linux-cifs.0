Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798208291;
	b=EfHX/ZOt579Eq0gvcVq/JS4dVRW87Z8dMm6bp54ooiGgXh7f2WDQLFiYtwtJspV3v7I0
	 oJdP5xQPUIhGqQCMjRYt1zjI+1FcaGAgn9n0abAxWtyHAYSrGih9bjXMMmY8Saj9Bcu2T
	 rIdoUsL7sGZAOjUF8IyqHnnpn5q11U9+NVIdVyCJCAzv9K7vawScIa6QkWODvZd2yU0M/
	 uB7EKBEehF++hcOVqU+jQaAwkm5gi3TL6JizP3idHsjTXSZj7Aq9G5DkYaWC+KuMXreFS
	 loVwBrZSkaJ5gRdA6bRCYBtk2iBwhBgsWOCup4VjtqtRy/YdQhqNvUo6d5HiSAUG4xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798208291;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=MVNTvut3mBzkhSqDZ+7FpW9uKkUVBD7Kp7Div2MeZEA=;
	b=GS8VmveiRr5pZPHMRin/8mpDBsw5tnJkWwbpiNMoxi+w8tOEa/W6hfPgQjCKC4HV7oYx
	 Tfm4sBS8ehNAugPA2OsLb2CeVZ7/wH4qEU6qPGRvP6AFclB40ifq20g+OTdhK6XspeH7d
	 K3j9f+RbgXhdsx5Rm4Kg8Q7cGgaS663qizbsywWYlKTv2Nm67XoYSdkV2sHXMzxqvY7Ri
	 cxxAMaOb/H+3sMdSMCETj5TFDkatSfnl/xPNCwpcgjfolCwCQ2V/GZKF6fvqz9ngvdGoF
	 tnTa1xcXpHkD22tkunvSs+h1NgQde+RBiIOiDCFjRfDamVS11jpPPx5oF7zwoiRXkew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=blEZibMc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78501606A321
	for <linux-cifs@vger.kernel.org>; Fri, 25 Dec 2026 14:18:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=blEZibMc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9F0711F000D9;
	Fri, 25 Dec 2026 14:18:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798208291;
	bh=MVNTvut3mBzkhSqDZ+7FpW9uKkUVBD7Kp7Div2MeZEA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=blEZibMccRrIqIsQY6sB+6f+lAgRT55jW2bLktOij7+SWNQzT1ePq3X0ReqprjH/V
	 3SO2Ugn+x+Smz76ZvDR/X+m68XlLaOiUo3OqoeJq59JHPmLCX7diMaCc9p0jBo5PXK
	 /yTIR5H3Hnmgt8RvPNC7AyEOu/RAy62fv8UssE8t+5SUq9rzoN3Zfe1nkhsDZJNdDA
	 KMugTuvUtcn29j9XyU0smoAW0NlpGLqqr9AiwIKu8+ojQVIWp6Qx7X6ORoDvJPFx1a
	 2UWWxnS0M4M9PZq3kUp0ep4Yt5GvWHjChnYAnT6afctgkSkSn/u/BASAjiuq+XQG5y
	 q7gOgQibqhVhg==
From: Namjae Jeon <linkinjeon@kernel.org>
To: linux-cifs@vger.kernel.org
Cc: senozhatsky@chromium.org,
	tom@talpey.com,
	atteh.mailbox@gmail.com,
	chenxiaosong@chenxiaosong.com,
	chenxiaosong@kylinos.cn,
	icb@fastmail.org,
	mike.michalo@gmail.com,
	wangzhaolong633@gmail.com,
	Namjae Jeon <linkinjeon@kernel.org>
Subject: [PATCH v9 2/3] ksmbd: parse SMB2 CREATE contexts in a single pass
Date: Fri, 25 Dec 2026 23:17:49 +0900
Message-Id: <20261225141750.55994-2-linkinjeon@kernel.org>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261225141750.55994-1-linkinjeon@kernel.org>
References: <20261225141750.55994-1-linkinjeon@kernel.org>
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

smb2_open() walks the CREATE context list to check for a POSIX context
and then searches it from the start for each other tag. With durable
handles enabled, ksmbd walks a list without durable contexts four
more times, once for each durable handle tag.

Validate the list once and save the first occurrence of each known
context. Keep the check for duplicate POSIX contexts. Leave payload
checks to the handlers and process durable reconnects before requests
regardless of their order on the wire.

Pass the saved lease context to parse_lease_state() and share the lease
handling between ordinary and durable opens. Keep MxAc and QFid out of
replay and reconnect responses.

Signed-off-by: Namjae Jeon <linkinjeon@kernel.org>
---
v9:
- Rebase the allocation context handling on patch 1. No change to
  CREATE context parsing.

v8:
- No code changes since v7.

v7:
- No changes since v6.

v6:
- Split out the CREATE context lookup changes and cover all 15 tags.
- Built ksmbd.o with W=1. Compared the extracted parser and lease
  handling with the previous implementation in a userspace harness
  using 245,415 context lists and 21,600 lease cases.
- With GCC 13 on x86-64, -fstack-usage reports 736 bytes for smb2_open()
  after this change, up from 608 bytes.

 fs/smb/server/oplock.c  |  82 +-------
 fs/smb/server/oplock.h  |   8 +-
 fs/smb/server/smb2pdu.c | 441 +++++++++++++++++++++-------------------
 3 files changed, 234 insertions(+), 297 deletions(-)

diff --git a/fs/smb/server/oplock.c b/fs/smb/server/oplock.c
index d66baf0a8624..48702adb8d3c 100644
--- a/fs/smb/server/oplock.c
+++ b/fs/smb/server/oplock.c
@@ -2302,22 +2302,14 @@ void create_lease_buf(u8 *rbuf, struct lease *lease)
 
 /**
  * parse_lease_state() - parse lease context contained in file open request
- * @open_req:	buffer containing smb2 file open(create) request
+ * @cc:	lease request context
  *
- * Return: allocated lease context object on success, otherwise NULL
+ * Return: An allocated lease or an error pointer.
  */
-struct lease_ctx_info *parse_lease_state(void *open_req)
+struct lease_ctx_info *parse_lease_state(struct create_context *cc)
 {
-	struct create_context *cc;
-	struct smb2_create_req *req = (struct smb2_create_req *)open_req;
 	struct lease_ctx_info *lreq;
 
-	cc = smb2_find_context_vals(req, SMB2_CREATE_REQUEST_LEASE, 4);
-	if (IS_ERR(cc))
-		return ERR_CAST(cc);
-	if (!cc)
-		return NULL;
-
 	lreq = kzalloc_obj(struct lease_ctx_info, KSMBD_DEFAULT_GFP);
 	if (!lreq)
 		return ERR_PTR(-ENOMEM);
@@ -2357,74 +2349,6 @@ struct lease_ctx_info *parse_lease_state(void *open_req)
 	return ERR_PTR(-EINVAL);
 }
 
-/**
- * smb2_find_context_vals() - find a particular context info in open request
- * @open_req:	buffer containing smb2 file open(create) request
- * @tag:	context name to search for
- * @tag_len:	the length of tag
- *
- * Return:	pointer to requested context, NULL if @str context not found
- *		or error pointer if name length is invalid.
- */
-struct create_context *smb2_find_context_vals(void *open_req, const char *tag, int tag_len)
-{
-	struct create_context *cc;
-	unsigned int next = 0;
-	char *name;
-	struct create_context *found = NULL;
-	bool posix_tag = tag_len == POSIX_CTXT_DATA_LEN &&
-			 !memcmp(tag, SMB2_CREATE_TAG_POSIX, POSIX_CTXT_DATA_LEN);
-	struct smb2_create_req *req = (struct smb2_create_req *)open_req;
-	unsigned int remain_len, name_off, name_len, value_off, value_len,
-		     cc_len;
-
-	/*
-	 * CreateContextsOffset and CreateContextsLength are guaranteed to
-	 * be valid because of ksmbd_smb2_check_message().
-	 */
-	if (!req->CreateContextsOffset || !req->CreateContextsLength)
-		return NULL;
-
-	cc = (struct create_context *)((char *)req +
-				       le32_to_cpu(req->CreateContextsOffset));
-	remain_len = le32_to_cpu(req->CreateContextsLength);
-	do {
-		cc = (struct create_context *)((char *)cc + next);
-		if (remain_len < offsetof(struct create_context, Buffer))
-			return ERR_PTR(-EINVAL);
-
-		next = le32_to_cpu(cc->Next);
-		name_off = le16_to_cpu(cc->NameOffset);
-		name_len = le16_to_cpu(cc->NameLength);
-		value_off = le16_to_cpu(cc->DataOffset);
-		value_len = le32_to_cpu(cc->DataLength);
-		cc_len = next ? next : remain_len;
-
-		if ((next & 0x7) != 0 ||
-		    next > remain_len ||
-		    name_off != offsetof(struct create_context, Buffer) ||
-		    name_len < 4 ||
-		    name_off + name_len > cc_len ||
-		    (value_off & 0x7) != 0 ||
-		    (value_len && value_off < name_off + (name_len < 8 ? 8 : name_len)) ||
-		    ((u64)value_off + value_len > cc_len))
-			return ERR_PTR(-EINVAL);
-
-		name = (char *)cc + name_off;
-		if (name_len == tag_len && !memcmp(name, tag, name_len)) {
-			if (!posix_tag)
-				return cc;
-			if (found)
-				return ERR_PTR(-EINVAL);
-			found = cc;
-		}
-
-		remain_len -= next;
-	} while (next != 0);
-
-	return found;
-}
-
 /**
  * create_durable_rsp_buf() - create durable handle context
  * @cc:	buffer to create durable context response
diff --git a/fs/smb/server/oplock.h b/fs/smb/server/oplock.h
index 945effd5240a..d1f7111b9649 100644
--- a/fs/smb/server/oplock.h
+++ b/fs/smb/server/oplock.h
@@ -109,7 +109,7 @@ void opinfo_put(struct oplock_info *opinfo);
 
 /* Lease related functions */
 void create_lease_buf(u8 *rbuf, struct lease *lease);
-struct lease_ctx_info *parse_lease_state(void *open_req);
+struct lease_ctx_info *parse_lease_state(struct create_context *cc);
 __u8 smb2_map_lease_to_oplock(__le32 lease_state);
 void lease_update_oplock_levels(struct lease *lease);
 int lease_read_to_write(struct oplock_info *opinfo);
@@ -122,12 +122,8 @@ void create_disk_id_rsp_buf(char *cc, __u64 file_id, __u64 vol_id);
 void create_posix_rsp_buf(char *cc, struct ksmbd_file *fp);
 void create_aapl_rsp_buf(char *cc, __u64 vol_caps, __u64 req_bitmap,
 			 bool readdir_attr_v2);
-struct create_context *smb2_find_context_vals(void *open_req, const char *tag, int tag_len);
 
-/*
- * The data of a context smb2_find_context_vals() returned. It starts at
- * DataOffset, and its DataLength bytes lie inside the context.
- */
+/* smb2_parse_open_contexts() checked that the data fits in the context. */
 static inline void *smb2_context_data(struct create_context *cc)
 {
 	return (char *)cc + le16_to_cpu(cc->DataOffset);
diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
index 19f1dfd9b614..7d0f206d0dd9 100644
--- a/fs/smb/server/smb2pdu.c
+++ b/fs/smb/server/smb2pdu.c
@@ -4127,21 +4127,13 @@ static int smb2_creat(struct ksmbd_work *work,
 }
 
 static int smb2_create_sd_buffer(struct ksmbd_work *work,
-				 struct smb2_create_req *req,
+				 struct create_context *context,
 				 const struct path *path)
 {
-	struct create_context *context;
 	struct smb_ntsd *pntsd;
 
-	if (!req->CreateContextsOffset)
-		return -ENOENT;
-
-	/* Parse SD BUFFER create contexts */
-	context = smb2_find_context_vals(req, SMB2_CREATE_SD_BUFFER, 4);
 	if (!context)
 		return -ENOENT;
-	else if (IS_ERR(context))
-		return PTR_ERR(context);
 
 	ksmbd_debug(SMB,
 		    "Set ACLs using SMB2_CREATE_SD_BUFFER context\n");
@@ -4197,6 +4189,112 @@ enum {
 	DURABLE_REQ,
 };
 
+struct smb2_open_contexts {
+	struct create_context *posix;
+	struct create_context *lease;
+	struct create_context *mxac;
+	struct create_context *qfid;
+	struct create_context *ea;
+	struct create_context *sd;
+	struct create_context *alloc;
+	struct create_context *timewarp;
+	struct create_context *aapl;
+	struct create_context *app_instance_id;
+	struct create_context *app_instance_version;
+	struct create_context *durable[DURABLE_REQ];
+};
+
+static struct create_context **smb2_create_context_slot(struct smb2_open_contexts *ctx,
+							const u8 *name, u16 len)
+{
+	if (len == SMB2_CREATE_GUID_SIZE) {
+		if (!memcmp(name, SMB2_CREATE_TAG_POSIX, len))
+			return &ctx->posix;
+		if (!memcmp(name, SMB2_CREATE_APP_INSTANCE_ID, len))
+			return &ctx->app_instance_id;
+		if (!memcmp(name, SMB2_CREATE_APP_INSTANCE_VERSION, len))
+			return &ctx->app_instance_version;
+		return NULL;
+	}
+
+	if (len != 4)
+		return NULL;
+	if (!memcmp(name, SMB2_CREATE_REQUEST_LEASE, 4))
+		return &ctx->lease;
+	if (!memcmp(name, SMB2_CREATE_QUERY_MAXIMAL_ACCESS_REQUEST, 4))
+		return &ctx->mxac;
+	if (!memcmp(name, SMB2_CREATE_QUERY_ON_DISK_ID, 4))
+		return &ctx->qfid;
+	if (!memcmp(name, SMB2_CREATE_EA_BUFFER, 4))
+		return &ctx->ea;
+	if (!memcmp(name, SMB2_CREATE_SD_BUFFER, 4))
+		return &ctx->sd;
+	if (!memcmp(name, SMB2_CREATE_ALLOCATION_SIZE, 4))
+		return &ctx->alloc;
+	if (!memcmp(name, SMB2_CREATE_TIMEWARP_REQUEST, 4))
+		return &ctx->timewarp;
+	if (!memcmp(name, SMB2_CREATE_AAPL, 4))
+		return &ctx->aapl;
+	if (!memcmp(name, SMB2_CREATE_DURABLE_HANDLE_RECONNECT_V2, 4))
+		return &ctx->durable[DURABLE_RECONN_V2 - 1];
+	if (!memcmp(name, SMB2_CREATE_DURABLE_HANDLE_RECONNECT, 4))
+		return &ctx->durable[DURABLE_RECONN - 1];
+	if (!memcmp(name, SMB2_CREATE_DURABLE_HANDLE_REQUEST_V2, 4))
+		return &ctx->durable[DURABLE_REQ_V2 - 1];
+	if (!memcmp(name, SMB2_CREATE_DURABLE_HANDLE_REQUEST, 4))
+		return &ctx->durable[DURABLE_REQ - 1];
+	return NULL;
+}
+
+/*
+ * Validate the whole chain and keep the first instance of each known tag.
+ * The individual handlers check the payload when they use the context.
+ */
+static int smb2_parse_open_contexts(struct smb2_create_req *req,
+				    struct smb2_open_contexts *ctx)
+{
+	struct create_context *cc, **slot;
+	u32 remaining = le32_to_cpu(req->CreateContextsLength);
+	u32 next, cc_len, value_len;
+	u16 name_off, name_len, value_off;
+
+	/* ksmbd_smb2_check_message() checked the bounds of the list. */
+	if (!req->CreateContextsOffset || !remaining)
+		return 0;
+
+	cc = (void *)req + le32_to_cpu(req->CreateContextsOffset);
+	do {
+		if (remaining < offsetof(struct create_context, Buffer))
+			return -EINVAL;
+
+		next = le32_to_cpu(cc->Next);
+		name_off = le16_to_cpu(cc->NameOffset);
+		name_len = le16_to_cpu(cc->NameLength);
+		value_off = le16_to_cpu(cc->DataOffset);
+		value_len = le32_to_cpu(cc->DataLength);
+		cc_len = next ? next : remaining;
+
+		if (!IS_ALIGNED(next, 8) || next > remaining ||
+		    name_off != offsetof(struct create_context, Buffer) ||
+		    name_len < 4 || name_off + name_len > cc_len ||
+		    !IS_ALIGNED(value_off, 8) ||
+		    (value_len && value_off < name_off + max_t(u16, name_len, 8)) ||
+		    (u64)value_off + value_len > cc_len)
+			return -EINVAL;
+
+		slot = smb2_create_context_slot(ctx, cc->Buffer, name_len);
+		if (slot == &ctx->posix && ctx->posix)
+			return -EINVAL;
+		if (slot && !*slot)
+			*slot = cc;
+
+		remaining -= next;
+		cc = (void *)cc + next;
+	} while (next);
+
+	return 0;
+}
+
 struct durable_info {
 	struct ksmbd_file *fp;
 	unsigned short int type;
@@ -4284,6 +4382,7 @@ static bool smb2_durable_replay_differs(struct ksmbd_file *fp,
 
 static int parse_durable_handle_context(struct ksmbd_work *work,
 					struct smb2_create_req *req,
+					const struct smb2_open_contexts *ctx,
 					struct lease_ctx_info *lc,
 					struct durable_info *dh_info)
 {
@@ -4292,16 +4391,11 @@ static int parse_durable_handle_context(struct ksmbd_work *work,
 	int dh_idx, err = 0;
 	u64 persistent_id = 0;
 	int req_op_level;
-	static const char * const durable_arr[] = {"DH2C", "DHnC", "DH2Q", "DHnQ"};
 
 	req_op_level = req->RequestedOplockLevel;
-	for (dh_idx = DURABLE_RECONN_V2; dh_idx <= ARRAY_SIZE(durable_arr);
-	     dh_idx++) {
-		context = smb2_find_context_vals(req, durable_arr[dh_idx - 1], 4);
-		if (IS_ERR(context)) {
-			err = PTR_ERR(context);
-			goto out;
-		}
+	/* Process reconnects before requests, regardless of wire order. */
+	for (dh_idx = DURABLE_RECONN_V2; dh_idx <= DURABLE_REQ; dh_idx++) {
+		context = ctx->durable[dh_idx - 1];
 		if (!context)
 			continue;
 
@@ -4519,23 +4613,15 @@ static int parse_durable_handle_context(struct ksmbd_work *work,
 	return err;
 }
 
-static int parse_app_instance_id(struct smb2_create_req *req,
+static int parse_app_instance_id(struct create_context *context,
 				 struct durable_info *dh_info)
 {
-	struct create_context *context;
 	char *data;
 
-	context = smb2_find_context_vals(req, SMB2_CREATE_APP_INSTANCE_ID,
-					 SMB2_CREATE_GUID_SIZE);
-	if (IS_ERR(context))
-		return PTR_ERR(context);
-	if (!context)
-		return 0;
-
 	if (le32_to_cpu(context->DataLength) < 20)
 		return -EINVAL;
 
-	data = (char *)context + le16_to_cpu(context->DataOffset);
+	data = smb2_context_data(context);
 	if (data[0] != 20 || data[1])
 		return -EINVAL;
 
@@ -4544,23 +4630,15 @@ static int parse_app_instance_id(struct smb2_create_req *req,
 	return 0;
 }
 
-static int parse_app_instance_version(struct smb2_create_req *req,
+static int parse_app_instance_version(struct create_context *context,
 				      struct durable_info *dh_info)
 {
-	struct create_context *context;
 	char *data;
 
-	context = smb2_find_context_vals(req, SMB2_CREATE_APP_INSTANCE_VERSION,
-					 SMB2_CREATE_GUID_SIZE);
-	if (IS_ERR(context))
-		return PTR_ERR(context);
-	if (!context)
-		return 0;
-
 	if (le32_to_cpu(context->DataLength) < 24)
 		return -EINVAL;
 
-	data = (char *)context + le16_to_cpu(context->DataOffset);
+	data = smb2_context_data(context);
 	if (get_unaligned_le16(data) != 24 ||
 	    get_unaligned_le16(data + 2) != 0)
 		return -EINVAL;
@@ -4705,17 +4783,17 @@ int smb2_open(struct ksmbd_work *work)
 	struct file *filp = NULL;
 	const struct mnt_idmap *idmap = NULL;
 	struct kstat stat;
-	struct create_context *context;
+	struct smb2_open_contexts ctx = {};
 	struct lease_ctx_info *lc = NULL;
-	struct create_context *ea_ctx = NULL;
 	struct oplock_info *opinfo;
 	struct durable_info dh_info = {0};
 	__le32 *next_ptr = NULL;
 	int req_op_level = 0, open_flags = 0, may_flags = 0, file_info = 0;
 	int rc = 0;
-	int contxt_cnt = 0, query_disk_id = 0;
-	bool maximal_access_ctxt = false, posix_ctxt = false;
+	int contxt_cnt = 0;
+	bool posix_ctxt = false;
 	bool aapl_ctxt = false;
+	bool durable_enabled;
 	bool durable_rsp = true;
 	__u64 aapl_req_bitmap = 0, aapl_client_caps = 0;
 	int s_type = 0;
@@ -4744,41 +4822,45 @@ int smb2_open(struct ksmbd_work *work)
 		return -EINVAL;
 	}
 
-	if (req->CreateContextsOffset) {
-		context = smb2_find_context_vals(req, SMB2_CREATE_TAG_POSIX, 16);
-		if (IS_ERR(context)) {
-			rc = PTR_ERR(context);
-			goto err_out2;
-		} else if (context) {
-			if (conn->dialect != SMB311_PROT_ID) {
-				rsp->hdr.Status = STATUS_INVALID_INFO_CLASS;
-				rc = -ENOTTY;
-				goto err_out2;
-			}
-			if (!tcon->posix_extensions) {
-				rc = -EOPNOTSUPP;
-				goto err_out2;
-			}
-			if (test_share_config_flag(share, KSMBD_SHARE_FLAG_PIPE)) {
-				rc = -EOPNOTSUPP;
-				goto err_out2;
-			}
-			/* The data starts with the 4-byte Mode */
-			if (le32_to_cpu(context->DataLength) < sizeof(__le32)) {
-				rc = -EINVAL;
-				goto err_out2;
-			}
-			ksmbd_debug(SMB, "get posix context\n");
+	rc = smb2_parse_open_contexts(req, &ctx);
+	if (rc)
+		goto err_out2;
 
-			posix_mode = get_unaligned_le32(smb2_context_data(context));
-			posix_ctxt = true;
+	if (ctx.posix) {
+		if (conn->dialect != SMB311_PROT_ID) {
+			rsp->hdr.Status = STATUS_INVALID_INFO_CLASS;
+			rc = -ENOTTY;
+			goto err_out2;
+		}
+		if (!tcon->posix_extensions) {
+			rc = -EOPNOTSUPP;
+			goto err_out2;
 		}
+		if (test_share_config_flag(share, KSMBD_SHARE_FLAG_PIPE)) {
+			rc = -EOPNOTSUPP;
+			goto err_out2;
+		}
+		/* The data starts with the 4-byte Mode */
+		if (le32_to_cpu(ctx.posix->DataLength) < sizeof(__le32)) {
+			rc = -EINVAL;
+			goto err_out2;
+		}
+		ksmbd_debug(SMB, "get posix context\n");
+
+		posix_mode = get_unaligned_le32(smb2_context_data(ctx.posix));
+		posix_ctxt = true;
 	}
+
 	if (test_share_config_flag(share, KSMBD_SHARE_FLAG_PIPE)) {
 		ksmbd_debug(SMB, "IPC pipe create request\n");
 		return create_smb2_pipe(work);
 	}
 
+	if (ctx.mxac)
+		ksmbd_debug(SMB, "get query maximal access context\n");
+	if (ctx.qfid)
+		ksmbd_debug(SMB, "get query on disk id context\n");
+
 	if (req->NameLength) {
 		name = smb2_get_name((char *)req + le16_to_cpu(req->NameOffset),
 				     le16_to_cpu(req->NameLength),
@@ -4824,35 +4906,46 @@ int smb2_open(struct ksmbd_work *work)
 
 	req_op_level = req->RequestedOplockLevel;
 
-	if (req->CreateContextsOffset) {
-		rc = parse_app_instance_id(req, &dh_info);
+	if (ctx.app_instance_id) {
+		rc = parse_app_instance_id(ctx.app_instance_id, &dh_info);
 		if (rc)
 			goto err_out2;
-		rc = parse_app_instance_version(req, &dh_info);
+	}
+	if (ctx.app_instance_version) {
+		rc = parse_app_instance_version(ctx.app_instance_version, &dh_info);
 		if (rc)
 			goto err_out2;
 	}
 
-	if (server_conf.flags & KSMBD_GLOBAL_FLAG_DURABLE_HANDLE &&
-	    req->CreateContextsOffset) {
-		lc = parse_lease_state(req);
+	durable_enabled = server_conf.flags & KSMBD_GLOBAL_FLAG_DURABLE_HANDLE;
+	if (ctx.lease && (durable_enabled || req_op_level == SMB2_OPLOCK_LEVEL_LEASE)) {
+		lc = parse_lease_state(ctx.lease);
 		if (IS_ERR(lc)) {
 			rc = PTR_ERR(lc);
 			lc = NULL;
 			goto err_out2;
 		}
-		if (lc && lc->version == 2 && conn->dialect < SMB30_PROT_ID) {
+		if (lc->version == 2 && conn->dialect < SMB30_PROT_ID) {
 			kfree(lc);
 			lc = NULL;
 			if (req_op_level == SMB2_OPLOCK_LEVEL_LEASE)
 				req_op_level = SMB2_OPLOCK_LEVEL_NONE;
 		}
-		rc = parse_durable_handle_context(work, req, lc, &dh_info);
+	}
+
+	if (durable_enabled && req->CreateContextsOffset) {
+		rc = parse_durable_handle_context(work, req, &ctx, lc, &dh_info);
 		if (rc) {
 			ksmbd_debug(SMB, "error parsing durable handle context\n");
 			goto err_out2;
 		}
 
+		/* Only new opens return MxAc and QFid. */
+		if (dh_info.replay || dh_info.reconnected) {
+			ctx.mxac = NULL;
+			ctx.qfid = NULL;
+		}
+
 		if (dh_info.replay == true) {
 			fp = dh_info.fp;
 			if (ksmbd_override_fsids(work)) {
@@ -4897,19 +4990,6 @@ int smb2_open(struct ksmbd_work *work)
 
 			goto reconnected_fp;
 		}
-
-	} else if (req_op_level == SMB2_OPLOCK_LEVEL_LEASE) {
-		lc = parse_lease_state(req);
-		if (IS_ERR(lc)) {
-			rc = PTR_ERR(lc);
-			lc = NULL;
-			goto err_out2;
-		}
-		if (lc && lc->version == 2 && conn->dialect < SMB30_PROT_ID) {
-			kfree(lc);
-			lc = NULL;
-			req_op_level = SMB2_OPLOCK_LEVEL_NONE;
-		}
 	}
 
 	if (le32_to_cpu(req->ImpersonationLevel) > le32_to_cpu(IL_DELEGATE)) {
@@ -4992,47 +5072,22 @@ int smb2_open(struct ksmbd_work *work)
 		goto err_out2;
 	}
 
-	if (req->CreateContextsOffset) {
-		/* Parse non-durable handle create contexts */
-		context = smb2_find_context_vals(req, SMB2_CREATE_EA_BUFFER, 4);
-		if (IS_ERR(context)) {
-			rc = PTR_ERR(context);
+	if (ctx.ea) {
+		if (le32_to_cpu(ctx.ea->DataLength) < sizeof(struct smb2_ea_info)) {
+			rc = -EINVAL;
 			goto err_out2;
-		} else if (context) {
-			ea_ctx = context;
-			if (le32_to_cpu(context->DataLength) <
-			    sizeof(struct smb2_ea_info)) {
-				rc = -EINVAL;
-				goto err_out2;
-			}
-			if (req->CreateOptions & FILE_NO_EA_KNOWLEDGE_LE) {
-				rsp->hdr.Status = STATUS_ACCESS_DENIED;
-				rc = -EACCES;
-				goto err_out2;
-			}
 		}
-
-		context = smb2_find_context_vals(req,
-						 SMB2_CREATE_QUERY_MAXIMAL_ACCESS_REQUEST, 4);
-		if (IS_ERR(context)) {
-			rc = PTR_ERR(context);
+		if (req->CreateOptions & FILE_NO_EA_KNOWLEDGE_LE) {
+			rsp->hdr.Status = STATUS_ACCESS_DENIED;
+			rc = -EACCES;
 			goto err_out2;
-		} else if (context) {
-			ksmbd_debug(SMB,
-				    "get query maximal access context\n");
-			maximal_access_ctxt = 1;
 		}
+	}
 
-		context = smb2_find_context_vals(req,
-						 SMB2_CREATE_TIMEWARP_REQUEST, 4);
-		if (IS_ERR(context)) {
-			rc = PTR_ERR(context);
-			goto err_out2;
-		} else if (context) {
-			ksmbd_debug(SMB, "get timewarp context\n");
-			rc = -EBADF;
-			goto err_out2;
-		}
+	if (ctx.timewarp) {
+		ksmbd_debug(SMB, "get timewarp context\n");
+		rc = -EBADF;
+		goto err_out2;
 	}
 
 	if (ksmbd_override_fsids(work)) {
@@ -5261,7 +5316,7 @@ int smb2_open(struct ksmbd_work *work)
 		if (rc)
 			goto err_out;
 
-		if (maximal_access_ctxt) {
+		if (ctx.mxac) {
 			maximal_access = FILE_MAXIMAL_ACCESS_LE;
 			rc = smb_check_perm_dacl(conn, &path, &maximal_access,
 						 0, sess->user->uid,
@@ -5335,9 +5390,9 @@ int smb2_open(struct ksmbd_work *work)
 
 		created = true;
 		idmap = mnt_idmap(path.mnt);
-		if (ea_ctx) {
-			rc = smb2_set_ea(smb2_context_data(ea_ctx),
-					 le32_to_cpu(ea_ctx->DataLength),
+		if (ctx.ea) {
+			rc = smb2_set_ea(smb2_context_data(ctx.ea),
+					 le32_to_cpu(ctx.ea->DataLength),
 					 &path, true);
 			if (rc == -EOPNOTSUPP)
 				rc = 0;
@@ -5480,7 +5535,7 @@ int smb2_open(struct ksmbd_work *work)
 		if (posix_acl_rc)
 			ksmbd_debug(SMB, "inherit posix acl failed : %d\n", posix_acl_rc);
 
-		rc = smb2_create_sd_buffer(work, req, &path);
+		rc = smb2_create_sd_buffer(work, ctx.sd, &path);
 		if (rc && rc != -ENOENT)
 			goto err_out;
 
@@ -5652,90 +5707,58 @@ int smb2_open(struct ksmbd_work *work)
 			goto err_out1;
 	}
 
-	if (req->CreateContextsOffset) {
-		struct create_context *az_req;
+	if (ctx.alloc && test_tree_conn_flag(tcon, KSMBD_TREE_CONN_FLAG_WRITABLE)) {
+		int err;
 
-		az_req = smb2_find_context_vals(req,
-						SMB2_CREATE_ALLOCATION_SIZE, 4);
-		if (IS_ERR(az_req)) {
-			rc = PTR_ERR(az_req);
+		if (le32_to_cpu(ctx.alloc->DataLength) < sizeof(__le64)) {
+			rc = -EINVAL;
 			goto err_out1;
-		} else if (az_req &&
-			   test_tree_conn_flag(tcon, KSMBD_TREE_CONN_FLAG_WRITABLE)) {
-			int err;
-
-			if (le32_to_cpu(az_req->DataLength) < sizeof(__le64)) {
-				rc = -EINVAL;
+		}
+		alloc_size = get_unaligned_le64(smb2_context_data(ctx.alloc));
+		fp->allocation_size_set = true;
+		ksmbd_debug(SMB,
+			    "request smb2 create allocate size : %llu\n",
+			    alloc_size);
+		/*
+		 * fp->filp is the base file's data fork for a stream
+		 * handle (streams are xattr-backed on the same
+		 * underlying file) -- fallocate has no meaning for a
+		 * stream and would otherwise pre-allocate storage on
+		 * the base file's data instead.
+		 */
+		if (alloc_size && !ksmbd_stream_fd(fp)) {
+			smb_break_all_levII_oplock(work, fp, 1);
+			err = vfs_fallocate(fp->filp, FALLOC_FL_KEEP_SIZE, 0,
+					    alloc_size);
+			if (err == -EDQUOT || err == -ENOSPC) {
+				rc = err;
 				goto err_out1;
 			}
-			alloc_size = get_unaligned_le64(smb2_context_data(az_req));
-			fp->allocation_size_set = true;
-			ksmbd_debug(SMB,
-				    "request smb2 create allocate size : %llu\n",
-				    alloc_size);
-			/*
-			 * fp->filp is the base file's data fork for a stream
-			 * handle (streams are xattr-backed on the same
-			 * underlying file) -- fallocate has no meaning for a
-			 * stream and would otherwise pre-allocate storage on
-			 * the base file's data instead.
-			 */
-			if (alloc_size && !ksmbd_stream_fd(fp)) {
-				smb_break_all_levII_oplock(work, fp, 1);
-				err = vfs_fallocate(fp->filp, FALLOC_FL_KEEP_SIZE, 0,
-						    alloc_size);
-				if (err == -EDQUOT || err == -ENOSPC) {
-					rc = err;
-					goto err_out1;
-				}
-				if (err) {
-					alloc_size = 0;
-					fp->allocation_size_set = false;
-				}
+			if (err) {
+				alloc_size = 0;
+				fp->allocation_size_set = false;
 			}
 		}
+	}
 
-		context = smb2_find_context_vals(req, SMB2_CREATE_QUERY_ON_DISK_ID, 4);
-		if (IS_ERR(context)) {
-			rc = PTR_ERR(context);
-			goto err_out1;
-		} else if (context) {
-			ksmbd_debug(SMB, "get query on disk id context\n");
-			query_disk_id = 1;
-		}
-
+	if (ctx.aapl) {
 		if (test_share_config_flag(share, KSMBD_SHARE_FLAG_TIME_MACHINE)) {
-			context = smb2_find_context_vals(req, SMB2_CREATE_AAPL, 4);
-			if (IS_ERR(context)) {
-				rc = PTR_ERR(context);
-				goto err_out1;
-			} else if (context) {
-				struct aapl_server_query_req *aapl_req;
-
-				if (le32_to_cpu(context->DataLength) <
-				    sizeof(struct aapl_server_query_req)) {
-					rc = -EINVAL;
-					goto err_out1;
-				}
+			struct aapl_server_query_req *aapl_req;
 
-				aapl_req = (struct aapl_server_query_req *)
-					((char *)context +
-					 le16_to_cpu(context->DataOffset));
-				if (le32_to_cpu(aapl_req->cmd) ==
-				    SMB2_CRTCTX_AAPL_SERVER_QUERY) {
-					conn->is_aapl = true;
-					aapl_ctxt = true;
-					aapl_req_bitmap = le64_to_cpu(aapl_req->req_bitmap);
-					aapl_client_caps = le64_to_cpu(aapl_req->client_caps);
-				}
-			}
-		} else if (conn->is_aapl == false) {
-			context = smb2_find_context_vals(req, SMB2_CREATE_AAPL, 4);
-			if (IS_ERR(context)) {
-				rc = PTR_ERR(context);
+			if (le32_to_cpu(ctx.aapl->DataLength) < sizeof(*aapl_req)) {
+				rc = -EINVAL;
 				goto err_out1;
-			} else if (context)
+			}
+
+			aapl_req = smb2_context_data(ctx.aapl);
+			if (le32_to_cpu(aapl_req->cmd) == SMB2_CRTCTX_AAPL_SERVER_QUERY) {
 				conn->is_aapl = true;
+				aapl_ctxt = true;
+				aapl_req_bitmap = le64_to_cpu(aapl_req->req_bitmap);
+				aapl_client_caps = le64_to_cpu(aapl_req->client_caps);
+			}
+		} else if (!conn->is_aapl) {
+			conn->is_aapl = true;
 		}
 	}
 
@@ -5818,13 +5841,7 @@ int smb2_open(struct ksmbd_work *work)
 		}
 	}
 
-	/*
-	 * conn->is_aapl detection above (this function's create-context
-	 * parsing) is skipped on the reconnect path below, since a
-	 * reconnect always arrives on a fresh connection -- if the client
-	 * cares, it sends its own AAPL context on this same CREATE, which
-	 * this function's normal (non-reconnect) parsing already handles.
-	 */
+	/* Replays and reconnects skip AAPL handling. */
 	reconnected_fp:
 	if (dh_info.replay)
 		file_info = le32_to_cpu(fp->create_action);
@@ -5901,7 +5918,7 @@ int smb2_open(struct ksmbd_work *work)
 	}
 	opinfo_put(opinfo);
 
-	if (maximal_access_ctxt) {
+	if (ctx.mxac) {
 		struct create_context *mxac_ccontext;
 
 		if (maximal_access == 0)
@@ -5923,7 +5940,7 @@ int smb2_open(struct ksmbd_work *work)
 		next_off = conn->vals->create_mxac_size;
 	}
 
-	if (query_disk_id) {
+	if (ctx.qfid) {
 		struct create_context *disk_id_ccontext;
 
 		disk_id_ccontext = (struct create_context *)(rsp->Buffer +
-- 
2.25.1

