Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797396095;
	b=3GoCU9TjNxEp/I7yA1HpFiWcFxYoPz9Ijob6RLJh6rMDD/Ed8FvCTM791c0yrsN84fW1
	 ki4fo9cQxKpYw8f5J/cXb8A702ZTThYUCvH1NDPz7Pw7M9Y7+HTiWJ02I1fjUKbHhOVIx
	 uPp/EaRdUcCt8CbATjvSvu7v/SBGlVCaFXmGiiKEKrpz5VqsYdCp4MM8ViFaKteSemf7u
	 jmS+iEe7gi9fbJmshV2Qf4p+OelrCCCV6+h+pmcIMhZ1wRIVdwKO8FQXzQDWd2Q+FDqt9
	 PGvIkkQFuMx6gQDnoWGnwZTuSoGRdBcBphH6EXNkyYbSGF2Q1XRlXgSEYIUcfHJDFrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797396095;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=LO/zQGcsBcHqqzwkGlV97slTxPYr7GV6Sj5vT6UOOPw=;
	b=tjEPMTnRx99LXj/zyVLRQ89EmEfQi1LA5yxROZ43PPp4WVRNC3nYuv1Dcv4nRrI05Q4U
	 PK7owdrH7E4e2xcuPBnaqk3SHzPakLEDOZlUh9Joa5aZBxXXwMzHwJ/u2RQkhnJdAJjgd
	 0pVZ0wrspGVpQohKl06mAFSBOc9u6LWMIg3h92m3cz87rNYMzZ8Ah+EKIF/uqnOCgSiRy
	 o63WN/7v6buKLpOmlzy2LxxgQjcqtwp4ZSmkCUMIM9ptchDYexfG9Q8p+haEG2Ij1TGFg
	 0LsTRacvQECi1i9IiuvdrXj2oQWIPyZva+UBuAFLg9+BTVyrh/sGEPV7xt/w553C6IA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Q9Gf28Cz;
	arc=none smtp.remote-ip=95.215.58.44
Received: from mta1.migadu.com (out-44.mta1.migadu.com [95.215.58.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F1CD606A31D
	for <linux-cifs@vger.kernel.org>; Wed, 16 Dec 2026 04:41:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F1CD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Q9Gf28Cz
X-Envelope-To: linux-cifs@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=63c4Zl1QUnfOyWpO+c4HWhqBkJFE7lDGgMoZbJw+FM8=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797396093; v=1; x=1798000893;
 b=Q9Gf28CzMos8vmhVPM1dKu8N81Ci1SLiXUE5IQPteFmoxA84nO2Wes8fziUEPhzw1/QU0Ayz
 fA0gqwayAOJLWSyAzJ9yso/43EjH7jkdDPOnFJ4FHiJ9gU6Wtq+RbVTE4glSdgEPF+pNkN9nY/6
 hq9/WYVjTWnmkiaemfETUE2E=
X-Envelope-To: linux-cifs@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 2cedb88d413e8bfe;
	Wed, 16 Dec 2026 04:41:33 +0000
X-Mizu-Trace-ID: 2cedb88d413e8bfe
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
Subject: [RFC PATCH RESEND 14/29] ksmbd: query namespace-qualified EAs
Date: Wed, 16 Dec 2026 04:40:19 +0000
Message-ID: <6ef5e62dbf3478c30311baa0dea9672d9285d57a.1797337087.git.tanze@kylinos.cn>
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
Message-ID: <20261216044019.3cwSV3pMUmntMRFRUKgnaHA_4Vxsvphalj8G2pmT0JM@z>

From: Ze Tan <tanze@kylinos.cn>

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

