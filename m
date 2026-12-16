Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.106
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797394959;
	b=QXbsObC1xaTDbKPshU84wRq3NQaj1pEv60O7It5mxHxks7mokSfnhIb+xAD/b5qcVrMZ
	 ePsngnmDJaWOJNwKoWRA1CyAohfCAmXsCsQauksa9GhK3dnGX0zen0n/IUMUDMCRLY0bs
	 zXGQWBAmseOknzJ2h/pO9SuDzJqq0l0PEnUFqM9Gm3fFyg6PIR6LLgAxXAqn2rVdbXf5C
	 TUUmXWZvXs1oY3PoSGMn1Dlk7SscW9v97kY1JH7YngNzhXjhnfDEbgB++E2XyvRuhGcLk
	 b0fpR6+Ojyzo7yHMQfhbSDjD+sKdSpSYtvmQLzaMS8p/XfYcRbbr9irY7Y1av0D6tuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797394959;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=rmzmVjeAsZ8AUUl7enb4w9VTnm3NGlfJIeGvgMiugdY=;
	b=Ig6E2T8IKnBAdSS84e0hpgji0nAF+BVcJpdidGjfIUlUICVrG0Cesm03ymAEs7EvcVDR
	 24AyqP4cK1VmTzWcPx91zlKalzdRcJxiTuNAxjEUxjnhKZ1dcJvwxtTCpOvEs+aU2T2dA
	 iVUrLEL8E3xF23au5Ym1itMq1XWL7OuOKjskvg+tRGUEeJeQAoAyk/Vu+iCITh9M7wTzo
	 IgUiqYnMEXZnfkEryxJrnUxntS8CBPbWRVJGPJF4wr31PZGIK/+s1bWhf3JF1d759/YNV
	 rAWaGAyLC3NOWLNCHWWyd65t/vBDi+gYE6Z6fT6uLqHU2KLDXZONf+e6YAjdkhidAbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chenxiaosong.com;
	spf=pass smtp.mailfrom=chenxiaosong.com;
	dkim=pass header.d=chenxiaosong.com header.i=@chenxiaosong.com header.a=rsa-sha256 header.s=key1 header.b=rxI1SgId;
	arc=none smtp.remote-ip=95.215.58.106
Received: from mta1.migadu.com (out-106.mta1.migadu.com [95.215.58.106])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BE49606A31D
	for <linux-cifs@vger.kernel.org>; Wed, 16 Dec 2026 04:22:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9BE49606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chenxiaosong.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chenxiaosong.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=chenxiaosong.com header.i=@chenxiaosong.com header.a=rsa-sha256 header.s=key1 header.b=rxI1SgId
X-Envelope-To: linux-cifs@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=05HdvJkhyOlJrXYEsWnnlRugksmOPrdW3PdqVrg9TrM=;
 c=simple/simple; d=chenxiaosong.com;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797394956; v=1; x=1797999756;
 b=rxI1SgIdJhF3s3fU1ZiaxS00B02gKg3BtZEMZCYHH7erYbN4ORhqnS1XzzbEFd8xwwcvDt8t
 v2darGJQ08Nbf2Oi4PyTJ710Rh+zupY0PVWQ/u/XDkf+H8i3rwYbST8+Mf8N9HMoDgi1nqhf1Uj
 b2hoiDn1t5XGBaQ8fr4lvJzJ2ORKVguTg6Styd3XSbLTFdNWJm6oVm/0Aa/jf+JgUwKEIMbB4gy
 43mQHwNkYHZoGdZWgXetHWdRo2O9lcxMQPvUKzkarn4osb/ioZqFUeUAmcAR7AY/zb0YyEwvT0Y
 9t1BOziVUclEHtknLZjDGPlS7n7G+yxyvOmn22tu8pPjA==
X-Envelope-To: linux-cifs@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 9d0b4b8ecde9a36e;
	Wed, 16 Dec 2026 04:22:36 +0000
X-Mizu-Trace-ID: 9d0b4b8ecde9a36e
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
Subject: [RFC PATCH 28/29] smb: client: query named POSIX v2 EAs directly
Date: Wed, 16 Dec 2026 04:21:56 +0000
Message-ID: <3018e640c35e8bc0f4bd02b7895721ad27e3a7ab.1797337087.git.tanze@kylinos.cn>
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

Supply a FILE_GET_EA_INFORMATION record for POSIX v2 named queries.
For legacy and POSIX v1 opens, enumerate and match the full name on the
client. Older ksmbd servers stop after the first prefix match, which
can hide the requested EA when another name shares its prefix.

On a POSIX v2 mount, set two EAs with a common prefix.

  $ touch ea-test
  $ setfattr -n user.foobar -v longer ea-test
  $ setfattr -n user.foo -v exact ea-test
  $ getfattr -n user.foo ea-test

Expect exact. Check the QUERY_INFO request for user.foo. Repeat
on POSIX v1 and expect the same value with an empty input list.

Signed-off-by: Ze Tan <tanze@kylinos.cn>
---
 fs/smb/client/smb2ops.c   | 46 ++++++++++++++++++++++++++++-----------
 fs/smb/client/smb2pdu.h   |  6 +++++
 fs/smb/client/smb2proto.h |  6 ++---
 3 files changed, 42 insertions(+), 16 deletions(-)

diff --git a/fs/smb/client/smb2ops.c b/fs/smb/client/smb2ops.c
index cb0441ffbad9..bbedd30aed2d 100644
--- a/fs/smb/client/smb2ops.c
+++ b/fs/smb/client/smb2ops.c
@@ -1205,6 +1205,26 @@ smb2_query_eas(const unsigned int xid, struct cifs_tcon *tcon,
 	int buftype = CIFS_NO_BUFFER;
 	struct smb2_query_info_rsp *rsp;
 	struct smb2_file_full_ea_info *info = NULL;
+	struct smb2_file_get_ea_info *get_ea = NULL;
+	size_t input_len = 0;
+	bool namespaced = tcon->posix_extensions &&
+		tcon->ses->server->posix_ext_version >= SMB2_POSIX_VERSION_2;
+
+	/* Older servers may return only the first prefix match. */
+	if (ea_name && namespaced) {
+		size_t name_len = strlen(ea_name);
+
+		if (name_len > U8_MAX)
+			return -EINVAL;
+
+		input_len = sizeof(*get_ea) + name_len + 1;
+		get_ea = kzalloc(input_len, GFP_KERNEL);
+		if (!get_ea)
+			return -ENOMEM;
+
+		get_ea->ea_name_length = name_len;
+		memcpy(get_ea->ea_name, ea_name, name_len);
+	}
 
 	rc = smb2_query_info_compound(xid, tcon, path,
 				      FILE_READ_EA,
@@ -1213,7 +1233,8 @@ smb2_query_eas(const unsigned int xid, struct cifs_tcon *tcon,
 				      CIFSMaxBufSize -
 				      MAX_SMB2_CREATE_RESPONSE_SIZE -
 				      MAX_SMB2_CLOSE_RESPONSE_SIZE,
-				      &rsp_iov, &buftype, cifs_sb, inode);
+				      input_len, get_ea, &rsp_iov, &buftype,
+				      cifs_sb, inode);
 	if (rc) {
 		/*
 		 * If ea_name is NULL (listxattr) and there are no EAs,
@@ -1237,12 +1258,11 @@ smb2_query_eas(const unsigned int xid, struct cifs_tcon *tcon,
 			le16_to_cpu(rsp->OutputBufferOffset) + (char *)rsp);
 	rc = move_smb2_ea_to_cifs(ea_data, buf_size, info,
 			le32_to_cpu(rsp->OutputBufferLength), ea_name,
-			tcon->posix_extensions &&
-			tcon->ses->server->posix_ext_version >=
-				SMB2_POSIX_VERSION_2);
+			namespaced);
 
  qeas_exit:
 	free_rsp_buf(buftype, rsp_iov.iov_base);
+	kfree(get_ea);
 	return rc;
 }
 
@@ -1320,8 +1340,8 @@ static int smb2_set_ea(const unsigned int xid, struct cifs_tcon *tcon,
 				      CIFSMaxBufSize -
 				      MAX_SMB2_CREATE_RESPONSE_SIZE -
 				      MAX_SMB2_CLOSE_RESPONSE_SIZE,
-				      &rsp_iov[1], &resp_buftype[1], cifs_sb,
-				      inode);
+				      0, NULL, &rsp_iov[1], &resp_buftype[1],
+				      cifs_sb, inode);
 			if (rc == 0) {
 				rsp = (struct smb2_query_info_rsp *)rsp_iov[1].iov_base;
 				used_len = le32_to_cpu(rsp->OutputBufferLength);
@@ -3023,8 +3043,8 @@ bool smb2_should_replay(struct cifs_tcon *tcon,
 int
 smb2_query_info_compound(const unsigned int xid, struct cifs_tcon *tcon,
 			 const char *path, u32 desired_access,
-			 u32 class, u32 type, u32 output_len,
-			 struct kvec *rsp, int *buftype,
+			 u32 class, u32 type, u32 output_len, size_t input_len,
+			 void *input, struct kvec *rsp, int *buftype,
 			 struct cifs_sb_info *cifs_sb, struct inode *inode)
 {
 	struct smb2_compound_vars *vars;
@@ -3105,16 +3125,16 @@ smb2_query_info_compound(const unsigned int xid, struct cifs_tcon *tcon,
 					  cfid->fid.persistent_fid,
 					  cfid->fid.volatile_fid,
 					  class, type, 0,
-					  output_len, 0,
-					  NULL);
+					  output_len, input_len,
+					  input);
 	} else {
 		rc = SMB2_query_info_init(tcon, server,
 					  &rqst[1],
 					  COMPOUND_FID,
 					  COMPOUND_FID,
 					  class, type, 0,
-					  output_len, 0,
-					  NULL);
+					  output_len, input_len,
+					  input);
 	}
 	if (rc)
 		goto qic_exit;
@@ -3206,7 +3226,7 @@ smb2_queryfs(const unsigned int xid, struct cifs_tcon *tcon,
 				      FS_FULL_SIZE_INFORMATION,
 				      SMB2_O_INFO_FILESYSTEM,
 				      sizeof(struct smb2_fs_full_size_info),
-				      &rsp_iov, &buftype, cifs_sb, NULL);
+				      0, NULL, &rsp_iov, &buftype, cifs_sb, NULL);
 	if (rc)
 		goto qfs_exit;
 
diff --git a/fs/smb/client/smb2pdu.h b/fs/smb/client/smb2pdu.h
index 04e755d2cdd8..3bb57d093bf0 100644
--- a/fs/smb/client/smb2pdu.h
+++ b/fs/smb/client/smb2pdu.h
@@ -199,6 +199,12 @@ struct smb2_file_reparse_point_info {
 	__le32 Tag;
 } __packed;
 
+struct smb2_file_get_ea_info {
+	__le32 next_entry_offset;
+	__u8 ea_name_length;
+	char ea_name[];
+} __packed;
+
 /* See MS-FSCC 2.4.26 */
 struct smb2_file_id_information {
 	__le64	VolumeSerialNumber;
diff --git a/fs/smb/client/smb2proto.h b/fs/smb/client/smb2proto.h
index 8965aef07475..3e9cf88f4930 100644
--- a/fs/smb/client/smb2proto.h
+++ b/fs/smb/client/smb2proto.h
@@ -280,9 +280,9 @@ void smb311_update_preauth_hash(struct cifs_ses *ses,
 				struct kvec *iov, int nvec);
 int smb2_query_info_compound(const unsigned int xid, struct cifs_tcon *tcon,
 			     const char *path, u32 desired_access, u32 class,
-			     u32 type, u32 output_len, struct kvec *rsp,
-			     int *buftype, struct cifs_sb_info *cifs_sb,
-			     struct inode *inode);
+			     u32 type, u32 output_len, size_t input_len,
+			     void *input, struct kvec *rsp, int *buftype,
+			     struct cifs_sb_info *cifs_sb, struct inode *inode);
 /* query path info from the server using SMB311 POSIX extensions*/
 int posix_info_parse(const void *beg, const void *end,
 		     struct smb2_posix_info_parsed *out);
-- 
2.43.0

