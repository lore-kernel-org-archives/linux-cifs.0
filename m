Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.85
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797394935;
	b=qSHiVoYcInro/i6iLBjeOdQGjxmvYQOqAuJJpy96nXlzR6GtddDx2sekU2rvysWHTo+O
	 6ZcJ++vvF+/8qWjCso9h+MZV8dKml99pvi9gfa1PH0YyaIIyCi67rtEjPOyeyUcaw0994
	 aPm74LBlfIxB+3XLFomR1vu/Kf/L6NisZ3xFGmJbyE9hU8yeiw8SXmZ9F+2hTdHP3o1u3
	 B/ujy7b2hpl/6GpbCsnKqlAWShibNVN2y5/hgqcpfl3xgy1F95qthvgn1orPIiuWKiTd3
	 sP7CuS//KQu8I5IurrMiw14hYS99ZhiEDEj5bxLk7OMoju3twhTzC6IMuiVpSiPpEPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797394935;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=y57qgCMprn9WH2bRgpDyVrQrWp2FJ9eeUshhX8XDHtQ=;
	b=BBVKWv52nYJ6ivUu+N1bIrPFDooPcb2DRckYMTEiSRxJ09Vs4yKUD/+o4bgGaePcuJJn
	 1MaTIpJHo5wTMeEuOWIkUsLGMGSqH1qg+ftltNNCZPVfXCD6pRHnAeouq+9Yvt7Zquly3
	 6ma80ie96PL6r1720vlWiEY8Z/E6GirgFXRAzyrq2Tnvn+F04dDFBgbV4W1VU+7y8Ije5
	 yMiwkzsYk+hYYpY0KuCr2RperSPZOThaoc6teJNNdR/MPZeDPfZfhTSdZW3JK+Pyq5SV4
	 +uz+aviuNVKkUq0a2UKrLjyVGuwLhLA95YwfTqsbQMsIL5Hoz/o2TemBUX2yx5Lplkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chenxiaosong.com;
	spf=pass smtp.mailfrom=chenxiaosong.com;
	dkim=pass header.d=chenxiaosong.com header.i=@chenxiaosong.com header.a=rsa-sha256 header.s=key1 header.b=T6ANRaPg;
	arc=none smtp.remote-ip=95.215.58.85
Received: from mta1.migadu.com (out-85.mta1.migadu.com [95.215.58.85])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75F21606A31D
	for <linux-cifs@vger.kernel.org>; Wed, 16 Dec 2026 04:22:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75F21606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chenxiaosong.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chenxiaosong.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=chenxiaosong.com header.i=@chenxiaosong.com header.a=rsa-sha256 header.s=key1 header.b=T6ANRaPg
X-Envelope-To: linux-cifs@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=pPi4N73baqjhsNpFji+FppJ0HKlaO53p8rB4Ft3E2lg=;
 c=simple/simple; d=chenxiaosong.com;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797394932; v=1; x=1797999732;
 b=T6ANRaPgam4QYMX2XdBO5LS+BfEZLnW+z9d+sn5z1KZu4rE16KaNG9MgHwhzWYsOd1KwWvBq
 tMw91ILUEUFtuk8b8lbNX9pvhYSTpBnWVjMahVknofl4qKH5KFiTBA0xcqZzy1pNB38Cb8yVpHU
 coBJTFbHg2x0y4EVTJQInXF3z8EI8PVPiOA8hYPnwODe0iB21XZfx7BzxlZhNsaQ86ZpRznzpuD
 naKhf6Q+NtOqGpvcRJkefeSMrcgnW+S79t04dUm84Xe1bz4qYrXHiUFgyxEpHeUa5nh3kqFsGpi
 BuM2fzLzdYrrw80auiqsR7LB9drw77aFzmtZuOFqf7/Zg==
X-Envelope-To: linux-cifs@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 29f1e86c987f2782;
	Wed, 16 Dec 2026 04:22:11 +0000
X-Mizu-Trace-ID: 29f1e86c987f2782
X-Migadu-Flow: FLOW_OUT
From: ChenXiaoSong <chenxiaosong@chenxiaosong.com>
To: linkinjeon@kernel.org,
	pc@manguebit.org,
	ronniesahlberg@gmail.com,
	sprasad@microsoft.com,
	tom@talpey.com,
	bharathsm@microsoft.com,
	senozhatsky@chromium.org,
	slow@samba.org
Cc: linux-cifs@vger.kernel.org,
	samba-technical@lists.samba.org,
	chenxiaosong@chenxiaosong.com,
	Ze Tan <tanze@kylinos.cn>
Subject: [RFC PATCH 21/29] smb: client: reuse inode leases for EA opens
Date: Wed, 16 Dec 2026 04:21:49 +0000
Message-ID: <ed0b7cf092c3316a01915c3a3fe43cea2178aeb0.1797337087.git.tanze@kylinos.cn>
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

From: Ze Tan <tanze@kylinos.cn>

Pass the optional inode to EA operations and request its lease key on
temporary POSIX opens. A server can reject the key on a hard link to
the same inode. Retry once without the key only when the failed CREATE
returned STATUS_INVALID_PARAMETER.

With the full series, enable leases and use a POSIX mount with
serverino. Keep the first path open while accessing its hard link.

  $ touch ea-test
  $ ln ea-test ea-link
  $ exec 3<>ea-test
  $ setfattr -n user.review -v hello ea-link
  $ getfattr -n user.review ea-link
  $ exec 3>&-

Expect hello. If the server rejects the reused key on CREATE,
check for a single retry without a lease in the SMB trace.

Signed-off-by: Ze Tan <tanze@kylinos.cn>
---
 fs/smb/client/cifsglob.h  |  4 +--
 fs/smb/client/cifssmb.c   |  6 ++--
 fs/smb/client/inode.c     |  2 +-
 fs/smb/client/smb1ops.c   |  4 +--
 fs/smb/client/smb1proto.h |  5 ++--
 fs/smb/client/smb2ops.c   | 59 ++++++++++++++++++++++++++++++++++-----
 fs/smb/client/smb2proto.h |  3 +-
 fs/smb/client/xattr.c     |  6 ++--
 8 files changed, 68 insertions(+), 21 deletions(-)

diff --git a/fs/smb/client/cifsglob.h b/fs/smb/client/cifsglob.h
index 3bfa9b1bacf5..b537f8454c4e 100644
--- a/fs/smb/client/cifsglob.h
+++ b/fs/smb/client/cifsglob.h
@@ -571,10 +571,10 @@ struct smb_version_operations {
 	int (*validate_negotiate)(const unsigned int, struct cifs_tcon *);
 	ssize_t (*query_all_EAs)(const unsigned int, struct cifs_tcon *,
 			const unsigned char *, const unsigned char *, char *,
-			size_t, struct cifs_sb_info *);
+			size_t, struct cifs_sb_info *, struct inode *);
 	int (*set_EA)(const unsigned int, struct cifs_tcon *, const char *,
 			const char *, const void *, const __u16,
-			struct cifs_sb_info *);
+			struct cifs_sb_info *, struct inode *);
 	struct smb_ntsd * (*get_acl)(struct cifs_sb_info *cifssb, struct inode *ino,
 			const char *patch, u32 *plen, u32 info);
 	struct smb_ntsd * (*get_acl_by_fid)(struct cifs_sb_info *cifssmb,
diff --git a/fs/smb/client/cifssmb.c b/fs/smb/client/cifssmb.c
index 3905e76a2f64..2398ad78e541 100644
--- a/fs/smb/client/cifssmb.c
+++ b/fs/smb/client/cifssmb.c
@@ -3176,7 +3176,7 @@ struct inode *cifs_create_reparse_inode(struct cifs_open_info_data *data,
 					  &ea->ea_data[0],
 					  &ea->ea_data[ea->ea_name_length+1],
 					  le16_to_cpu(ea->ea_value_length),
-					  cifs_sb);
+					  cifs_sb, NULL);
 			if (rc)
 				goto out_close;
 			if (le32_to_cpu(ea->next_entry_offset) == 0)
@@ -6219,7 +6219,7 @@ ssize_t
 CIFSSMBQAllEAs(const unsigned int xid, struct cifs_tcon *tcon,
 		const unsigned char *searchName, const unsigned char *ea_name,
 		char *EAData, size_t buf_size,
-		struct cifs_sb_info *cifs_sb)
+		struct cifs_sb_info *cifs_sb, struct inode *inode)
 {
 		/* BB assumes one setup word */
 	TRANSACTION2_QPI_REQ *pSMB = NULL;
@@ -6421,7 +6421,7 @@ CIFSSMBQAllEAs(const unsigned int xid, struct cifs_tcon *tcon,
 int CIFSSMBSetEA(const unsigned int xid, struct cifs_tcon *tcon,
 		 const char *fileName, const char *ea_name,
 		 const void *ea_value, const __u16 ea_value_len,
-		 struct cifs_sb_info *cifs_sb)
+		 struct cifs_sb_info *cifs_sb, struct inode *inode)
 {
 	struct smb_com_transaction2_spi_req *pSMB = NULL;
 	struct smb_com_transaction2_spi_rsp *pSMBr = NULL;
diff --git a/fs/smb/client/inode.c b/fs/smb/client/inode.c
index 70f3a86014a5..de395c8564d1 100644
--- a/fs/smb/client/inode.c
+++ b/fs/smb/client/inode.c
@@ -748,7 +748,7 @@ static int cifs_sfu_mode(struct cifs_fattr *fattr, const unsigned char *path,
 
 	rc = tcon->ses->server->ops->query_all_EAs(xid, tcon, path,
 			"SETFILEBITS", ea_value, 4 /* size of buf */,
-			cifs_sb);
+			cifs_sb, NULL);
 	cifs_put_tlink(tlink);
 	if (rc < 0)
 		return (int)rc;
diff --git a/fs/smb/client/smb1ops.c b/fs/smb/client/smb1ops.c
index c0d0eb0cdd2c..2c5c5965c2d9 100644
--- a/fs/smb/client/smb1ops.c
+++ b/fs/smb/client/smb1ops.c
@@ -667,7 +667,7 @@ static int cifs_query_path_info(const unsigned int xid,
 
 		rc = CIFSSMBQAllEAs(xid, tcon, full_path, SMB2_WSL_XATTR_MODE,
 				    &ea->ea_data[SMB2_WSL_XATTR_NAME_LEN + 1],
-				    SMB2_WSL_XATTR_MODE_SIZE, cifs_sb);
+				    SMB2_WSL_XATTR_MODE_SIZE, cifs_sb, NULL);
 		if (rc == SMB2_WSL_XATTR_MODE_SIZE) {
 			ea->next_entry_offset = cpu_to_le32(0);
 			ea->flags = 0;
@@ -713,7 +713,7 @@ static int cifs_query_path_info(const unsigned int xid,
 
 		rc = CIFSSMBQAllEAs(xid, tcon, full_path, SMB2_WSL_XATTR_DEV,
 				    &ea->ea_data[SMB2_WSL_XATTR_NAME_LEN + 1],
-				    SMB2_WSL_XATTR_DEV_SIZE, cifs_sb);
+				    SMB2_WSL_XATTR_DEV_SIZE, cifs_sb, NULL);
 		if (rc == SMB2_WSL_XATTR_DEV_SIZE) {
 			ea->next_entry_offset = cpu_to_le32(0);
 			ea->flags = 0;
diff --git a/fs/smb/client/smb1proto.h b/fs/smb/client/smb1proto.h
index 7175b458724c..ac96c5862f0c 100644
--- a/fs/smb/client/smb1proto.h
+++ b/fs/smb/client/smb1proto.h
@@ -203,11 +203,12 @@ int CIFSSMBUnixSetPathInfo(const unsigned int xid, struct cifs_tcon *tcon,
 ssize_t CIFSSMBQAllEAs(const unsigned int xid, struct cifs_tcon *tcon,
 		       const unsigned char *searchName,
 		       const unsigned char *ea_name, char *EAData,
-		       size_t buf_size, struct cifs_sb_info *cifs_sb);
+		       size_t buf_size, struct cifs_sb_info *cifs_sb,
+		       struct inode *inode);
 int CIFSSMBSetEA(const unsigned int xid, struct cifs_tcon *tcon,
 		 const char *fileName, const char *ea_name,
 		 const void *ea_value, const __u16 ea_value_len,
-		 struct cifs_sb_info *cifs_sb);
+		 struct cifs_sb_info *cifs_sb, struct inode *inode);
 
 /*
  * smb1debug.c
diff --git a/fs/smb/client/smb2ops.c b/fs/smb/client/smb2ops.c
index 4a5a2f2dd6e7..3784a57742a3 100644
--- a/fs/smb/client/smb2ops.c
+++ b/fs/smb/client/smb2ops.c
@@ -1060,6 +1060,30 @@ static int smb2_query_file_info(const unsigned int xid, struct cifs_tcon *tcon,
 	return SMB2_query_info(xid, tcon, fid->persistent_fid, fid->volatile_fid, &data->fi);
 }
 
+static void smb2_reuse_inode_lease(struct cifs_tcon *tcon,
+				   struct TCP_Server_Info *server,
+				   struct inode *inode, struct cifs_fid *fid,
+				   u8 *oplock)
+{
+	if (!inode || !tcon->posix_extensions ||
+	    !(server->capabilities & SMB2_GLOBAL_CAP_LEASING) ||
+	    !CIFS_I(inode)->lease_granted || !server->ops->get_lease_key)
+		return;
+
+	*oplock = SMB2_OPLOCK_LEVEL_LEASE;
+	server->ops->get_lease_key(inode, fid);
+}
+
+/* Hard links can share an inode lease key but have different SMB paths. */
+static bool smb2_ea_lease_rejected(u8 oplock, const struct kvec *iov)
+{
+	const struct smb2_hdr *hdr = iov->iov_base;
+
+	return oplock == SMB2_OPLOCK_LEVEL_LEASE && hdr &&
+		iov->iov_len >= sizeof(*hdr) && hdr->Command == SMB2_CREATE &&
+		hdr->Status == STATUS_INVALID_PARAMETER;
+}
+
 #ifdef CONFIG_CIFS_XATTR
 static ssize_t
 move_smb2_ea_to_cifs(char *dst, size_t dst_size,
@@ -1159,7 +1183,7 @@ static ssize_t
 smb2_query_eas(const unsigned int xid, struct cifs_tcon *tcon,
 	       const unsigned char *path, const unsigned char *ea_name,
 	       char *ea_data, size_t buf_size,
-	       struct cifs_sb_info *cifs_sb)
+	       struct cifs_sb_info *cifs_sb, struct inode *inode)
 {
 	int rc;
 	struct kvec rsp_iov = {NULL, 0};
@@ -1174,7 +1198,7 @@ smb2_query_eas(const unsigned int xid, struct cifs_tcon *tcon,
 				      CIFSMaxBufSize -
 				      MAX_SMB2_CREATE_RESPONSE_SIZE -
 				      MAX_SMB2_CLOSE_RESPONSE_SIZE,
-				      &rsp_iov, &buftype, cifs_sb);
+				      &rsp_iov, &buftype, cifs_sb, inode);
 	if (rc) {
 		/*
 		 * If ea_name is NULL (listxattr) and there are no EAs,
@@ -1207,7 +1231,7 @@ smb2_query_eas(const unsigned int xid, struct cifs_tcon *tcon,
 static int smb2_set_ea(const unsigned int xid, struct cifs_tcon *tcon,
 		       const char *path, const char *ea_name,
 		       const void *ea_value, const __u16 ea_value_len,
-		       struct cifs_sb_info *cifs_sb)
+		       struct cifs_sb_info *cifs_sb, struct inode *inode)
 {
 	struct smb2_compound_vars *vars;
 	struct cifs_ses *ses = tcon->ses;
@@ -1228,8 +1252,10 @@ static int smb2_set_ea(const unsigned int xid, struct cifs_tcon *tcon,
 	struct smb2_query_info_rsp *rsp;
 	int rc, used_len = 0;
 	int retries = 0, cur_sleep = 0;
+	bool retry_without_lease;
 
 replay_again:
+	retry_without_lease = false;
 	/* reinitialize for possible replay */
 	used_len = 0;
 	flags = CIFS_CP_CREATE_CLOSE_OP;
@@ -1260,7 +1286,7 @@ static int smb2_set_ea(const unsigned int xid, struct cifs_tcon *tcon,
 		if (!ea_value) {
 			rc = ses->server->ops->query_all_EAs(xid, tcon, path,
 							     ea_name, NULL, 0,
-							     cifs_sb);
+							     cifs_sb, inode);
 			if (rc == -ENODATA)
 				goto sea_exit;
 		} else {
@@ -1276,7 +1302,8 @@ static int smb2_set_ea(const unsigned int xid, struct cifs_tcon *tcon,
 				      CIFSMaxBufSize -
 				      MAX_SMB2_CREATE_RESPONSE_SIZE -
 				      MAX_SMB2_CLOSE_RESPONSE_SIZE,
-				      &rsp_iov[1], &resp_buftype[1], cifs_sb);
+				      &rsp_iov[1], &resp_buftype[1], cifs_sb,
+				      inode);
 			if (rc == 0) {
 				rsp = (struct smb2_query_info_rsp *)rsp_iov[1].iov_base;
 				used_len = le32_to_cpu(rsp->OutputBufferLength);
@@ -1312,6 +1339,7 @@ static int smb2_set_ea(const unsigned int xid, struct cifs_tcon *tcon,
 		.replay = !!(retries),
 	};
 
+	smb2_reuse_inode_lease(tcon, server, inode, &fid, &oplock);
 	rc = SMB2_open_init(tcon, server,
 			    &rqst[0], &oplock, &oparms, utf16_path);
 	if (rc)
@@ -1369,6 +1397,8 @@ static int smb2_set_ea(const unsigned int xid, struct cifs_tcon *tcon,
 	rc = compound_send_recv(xid, ses, server,
 				flags, 3, rqst,
 				resp_buftype, rsp_iov);
+	if (rc == -EINVAL)
+		retry_without_lease = smb2_ea_lease_rejected(oplock, &rsp_iov[0]);
 	/* no need to bump num_remote_opens because handle immediately closed */
 
  sea_exit:
@@ -1383,6 +1413,11 @@ static int smb2_set_ea(const unsigned int xid, struct cifs_tcon *tcon,
 out_free_path:
 	kfree(utf16_path);
 
+	if (retry_without_lease) {
+		inode = NULL;
+		goto replay_again;
+	}
+
 	if (is_replayable_error(rc) &&
 	    smb2_should_replay(tcon, &retries, &cur_sleep))
 		goto replay_again;
@@ -2972,7 +3007,7 @@ smb2_query_info_compound(const unsigned int xid, struct cifs_tcon *tcon,
 			 const char *path, u32 desired_access,
 			 u32 class, u32 type, u32 output_len,
 			 struct kvec *rsp, int *buftype,
-			 struct cifs_sb_info *cifs_sb)
+			 struct cifs_sb_info *cifs_sb, struct inode *inode)
 {
 	struct smb2_compound_vars *vars;
 	struct cifs_ses *ses = tcon->ses;
@@ -2988,8 +3023,10 @@ smb2_query_info_compound(const unsigned int xid, struct cifs_tcon *tcon,
 	__le16 *utf16_path;
 	struct cached_fid *cfid;
 	int retries = 0, cur_sleep = 0;
+	bool retry_without_lease;
 
 replay_again:
+	retry_without_lease = false;
 	/* reinitialize for possible replay */
 	cfid = NULL;
 	flags = CIFS_CP_CREATE_CLOSE_OP;
@@ -3034,6 +3071,7 @@ smb2_query_info_compound(const unsigned int xid, struct cifs_tcon *tcon,
 		.replay = !!(retries),
 	};
 
+	smb2_reuse_inode_lease(tcon, server, inode, &fid, &oplock);
 	rc = SMB2_open_init(tcon, server,
 			    &rqst[0], &oplock, &oparms, utf16_path);
 	if (rc)
@@ -3097,6 +3135,8 @@ smb2_query_info_compound(const unsigned int xid, struct cifs_tcon *tcon,
 					resp_buftype, rsp_iov);
 	}
 	if (rc) {
+		if (rc == -EINVAL && !cfid)
+			retry_without_lease = smb2_ea_lease_rejected(oplock, &rsp_iov[0]);
 		free_rsp_buf(resp_buftype[1], rsp_iov[1].iov_base);
 		if (rc == -EREMCHG) {
 			tcon->need_reconnect = true;
@@ -3120,6 +3160,11 @@ smb2_query_info_compound(const unsigned int xid, struct cifs_tcon *tcon,
 out_free_path:
 	kfree(utf16_path);
 
+	if (retry_without_lease) {
+		inode = NULL;
+		goto replay_again;
+	}
+
 	if (is_replayable_error(rc) &&
 	    smb2_should_replay(tcon, &retries, &cur_sleep))
 		goto replay_again;
@@ -3143,7 +3188,7 @@ smb2_queryfs(const unsigned int xid, struct cifs_tcon *tcon,
 				      FS_FULL_SIZE_INFORMATION,
 				      SMB2_O_INFO_FILESYSTEM,
 				      sizeof(struct smb2_fs_full_size_info),
-				      &rsp_iov, &buftype, cifs_sb);
+				      &rsp_iov, &buftype, cifs_sb, NULL);
 	if (rc)
 		goto qfs_exit;
 
diff --git a/fs/smb/client/smb2proto.h b/fs/smb/client/smb2proto.h
index b2acff8938f3..7bd118dd39d0 100644
--- a/fs/smb/client/smb2proto.h
+++ b/fs/smb/client/smb2proto.h
@@ -281,7 +281,8 @@ void smb311_update_preauth_hash(struct cifs_ses *ses,
 int smb2_query_info_compound(const unsigned int xid, struct cifs_tcon *tcon,
 			     const char *path, u32 desired_access, u32 class,
 			     u32 type, u32 output_len, struct kvec *rsp,
-			     int *buftype, struct cifs_sb_info *cifs_sb);
+			     int *buftype, struct cifs_sb_info *cifs_sb,
+			     struct inode *inode);
 /* query path info from the server using SMB311 POSIX extensions*/
 int posix_info_parse(const void *beg, const void *end,
 		     struct smb2_posix_info_parsed *out);
diff --git a/fs/smb/client/xattr.c b/fs/smb/client/xattr.c
index a1048f2355d9..48d1b58a50f6 100644
--- a/fs/smb/client/xattr.c
+++ b/fs/smb/client/xattr.c
@@ -155,7 +155,7 @@ static int cifs_xattr_set(const struct xattr_handler *handler,
 		if (pTcon->ses->server->ops->set_EA) {
 			rc = pTcon->ses->server->ops->set_EA(xid, pTcon,
 				full_path, name, value, (__u16)size,
-				cifs_sb);
+				cifs_sb, NULL);
 			if (rc == 0)
 				inode_set_ctime_current(inode);
 		}
@@ -314,7 +314,7 @@ static int cifs_xattr_get(const struct xattr_handler *handler,
 
 		if (pTcon->ses->server->ops->query_all_EAs)
 			rc = pTcon->ses->server->ops->query_all_EAs(xid, pTcon,
-				full_path, name, value, size, cifs_sb);
+				full_path, name, value, size, cifs_sb, NULL);
 		break;
 
 	case XATTR_CIFS_ACL:
@@ -423,7 +423,7 @@ ssize_t cifs_listxattr(struct dentry *direntry, char *data, size_t buf_size)
 
 	if (pTcon->ses->server->ops->query_all_EAs)
 		rc = pTcon->ses->server->ops->query_all_EAs(xid, pTcon,
-				full_path, NULL, data, buf_size, cifs_sb);
+				full_path, NULL, data, buf_size, cifs_sb, NULL);
 list_ea_exit:
 	free_dentry_path(page);
 	free_xid(xid);
-- 
2.43.0

