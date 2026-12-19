Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.235
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797662125;
	b=Gn5zVJKAc5fNRxulpDB8DC0TcEw+of2rm61pWoNjc8Yi8ODikjm98NjiD+jyeFDj+ucq
	 /bvR1hkGqj8d2ZSQnlKrTJ5GNWMYJMW4eeYrVmyu59lVdhMJZMJHjHGR6NQ+Cg2JwgY+7
	 iz3OvRbDbaLNvwJJahPPkmTPBn13+PIJLaSOMEQr5H53bY6snAdJHgbjFrfrqEzj3/Zkk
	 AgDgN2KCXWVcaBZe3Gvcj0st9oFeaOvL7mT6a2E9s/nYAGdkygNCvBqHeC8q4RbjweaLY
	 3DU2RoY8eVoCf7QMe91TocAmEcVLCXNm3bIPnj4rKNsTAIT49ai2oNSbeNHKQbEai4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797662125;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4XwZX0GpRhe6Hwc4b7eoN3RFCW8IOAbZ35cQwWPXZr8=;
	b=p/gqiSw3lLMCgY8grMUbUZo4mmPlPAC+hiC1JzNbPLf3JZVgkOx8U7/KlSjN/TvjE4vn
	 NRyrl7dAGFWeJQhYmkOMCEiTPpXi4phZ+63qvubaarVn6No+0VRMaOsGZ/qBzGR//5Jnu
	 uRBgMbM3lmH/GvFyNshf/AFMmnTkPVJESVqga2mKGK+k2+0TIEXI7G9cfbaHMQLp9NopG
	 0JJ8BOY05SNcIIi8oeo2x50wAu2rKPuOU7fYo7ibH+Z0B31YFKzcistf5XUHMBoyY5OU4
	 tZ6wlSNNuRlzpVHUKDVsrD2zAmGYUV6oAHp1bTuzoMHpFD1U1hYWbCsj+okQK5CuFYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chenxiaosong.com;
	spf=pass smtp.mailfrom=chenxiaosong.com;
	dkim=pass header.d=chenxiaosong.com header.i=@chenxiaosong.com header.a=rsa-sha256 header.s=key1 header.b=nYL65HB7;
	arc=none smtp.remote-ip=95.215.58.235
Received: from mta1.migadu.com (out-235.mta1.migadu.com [95.215.58.235])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A255B606A331
	for <linux-cifs@vger.kernel.org>; Sat, 19 Dec 2026 06:35:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A255B606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chenxiaosong.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chenxiaosong.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=chenxiaosong.com header.i=@chenxiaosong.com header.a=rsa-sha256 header.s=key1 header.b=nYL65HB7
X-Envelope-To: linux-cifs@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=QKSjln4BCxrZCBPwKUwFOFvGAondEnLqquUXH2B12xo=;
 c=simple/simple; d=chenxiaosong.com;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797662122; v=1; x=1798266922;
 b=nYL65HB7quwQOH4WSN7NrGOR2YWQm0ArTVAcbvYqyGKB3NnS2FHduPa52RGlhvrkNXzyvQg7
 5xP0sk+/y465L5C3dGsq2HOyfq83tIe/V8VrSsniIEazEXmnjRn1rfk17/2Va8hh+umaxhtig+s
 zwLe1BV/jqjWuFAw/hq31tVKs3nVRV96ueIsxqklSRBDKu51nqeTL1OGMVFrVXUBGz5E1NJJqgu
 dtDDy6FtIQozUZbTb857Wydt62xoiHjlz3tayKeLpV3BrpfG67k8d1Zw04qYp01IxrYgv6G+nL1
 cQ88gyM27Wx4WiI+orsMvjQSU9oRP8kCJBS9fotfTREwg==
X-Envelope-To: linux-cifs@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id dc048b17c8184ae8;
	Sat, 19 Dec 2026 06:35:21 +0000
X-Mizu-Trace-ID: dc048b17c8184ae8
X-Migadu-Flow: FLOW_OUT
From: ChenXiaoSong <chenxiaosong@chenxiaosong.com>
To: linkinjeon@kernel.org,
	tom@talpey.com,
	senozhatsky@chromium.org,
	chenxiaosong@chenxiaosong.com
Cc: linux-cifs@vger.kernel.org,
	ChenXiaoSong <chenxiaosong@kylinos.cn>
Subject: [RFC PATCH v2 12/17] smb/server: bound normalized name replies by OutputBufferLength
Date: Sat, 19 Dec 2026 06:34:03 +0000
Message-ID: <20261219063408.660226-13-chenxiaosong@chenxiaosong.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261219063408.660226-1-chenxiaosong@chenxiaosong.com>
References: <20261219063408.660226-1-chenxiaosong@chenxiaosong.com>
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

From: ChenXiaoSong <chenxiaosong@kylinos.cn>

Memory Savings:

  Request                      Before (B)  After (B)  Reduction
  CREATE + QUERY_INFO + CLOSE  4,194,756   1,468      99.97%
  QUERY_INFO                   4,194,752   448        99.99%

Key Test Steps:

  # Server (/tmp/s_test exported as "test" by ksmbd)
  f=/tmp/s_test/sba
  head -c 4096 /dev/zero | tr '\0' A | dd of="$f" conv=excl,fsync

  # Client (CPU 1, time CREATE + QUERY_INFO + CLOSE)
  opts=vers=3.1.1,username=root,actimeo=3600
  opts+=,nohandlecache,closetimeo=0,nosharesock
  for mode in nounix posix; do
      mount -t cifs "//$server_ip/test" /mnt -o "$opts,$mode"
      # 160,000 FILE_NORMALIZED_NAME_INFORMATION queries
      C program: int fd = open("/mnt/sba", O_RDONLY);
                 req.q.info_type = 1;
                 req.q.file_info_class = 48;
                 req.q.input_buffer_length = 128; /* per call */
                 ioctl(fd, CIFS_QUERY_INFO, &req);
      umount /mnt
  done

Test Results (two 4-vCPU VMs):

  Mount   Before (s)  After (s)  Reduction
  nounix  47.068      16.703     64.51%
  posix   46.659      15.431     66.93%

Signed-off-by: ChenXiaoSong <chenxiaosong@kylinos.cn>
---
 fs/smb/server/smb2pdu.c | 116 +++++++++++++++++++++++++++++-----------
 1 file changed, 84 insertions(+), 32 deletions(-)

diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
index 0a6b95f994ff..641e51d57417 100644
--- a/fs/smb/server/smb2pdu.c
+++ b/fs/smb/server/smb2pdu.c
@@ -1087,12 +1087,14 @@ static size_t smb2_query_info_rsp_bound(const struct smb_version_values *vals,
 		/* POSIX info checks the output limit before copying the name. */
 		return hdr_len + min_t(size_t, SMB311_POSIX_QINFO_FIXED_SIZE + path_len,
 				       le32_to_cpu(req->OutputBufferLength));
+	case FILE_NORMALIZED_NAME_INFORMATION:
+		if (!compound)
+			return min_payload;
+		fallthrough;
 	case FILE_FULL_EA_INFORMATION:
 	case FILE_STREAM_INFORMATION:
 		return hdr_len + min(le32_to_cpu(req->OutputBufferLength),
 				     vals->max_trans_size);
-	case FILE_NORMALIZED_NAME_INFORMATION:
-		return 0;
 	default:
 		return compound ? 0 : min_payload;
 	}
@@ -7719,6 +7721,41 @@ static void get_file_alignment_info(struct smb2_query_info_rsp *rsp,
 		cpu_to_le32(sizeof(struct smb2_file_alignment_info));
 }
 
+/* Convert directly into the reply when the UTF-16 terminator also fits. */
+static int smb2_encode_query_name(struct ksmbd_work *work, const char *name,
+				  void *dst, size_t avail, struct kvec *name_iov)
+{
+	__le16 *tmp __free(kfree) = NULL;
+	size_t len = strlen(name);
+	int ret;
+
+	if ((len + 1) * sizeof(*tmp) > avail) {
+		if (!name_iov)
+			return -EINVAL;
+		tmp = kmalloc_objs(*tmp, len + 1, KSMBD_DEFAULT_GFP);
+		if (!tmp)
+			return -ENOMEM;
+	}
+
+	ret = smbConvertToUTF16(tmp ?: dst, name, len, work->conn->local_nls, 0);
+	if (ret < 0)
+		return ret;
+
+	ret *= sizeof(*tmp);
+	if (!tmp)
+		return ret;
+
+	/* A multibyte name or one that fits without the NUL can stay inline. */
+	if (ret > avail) {
+		name_iov->iov_base = no_free_ptr(tmp);
+		name_iov->iov_len = ret;
+	} else {
+		memcpy(dst, tmp, ret);
+	}
+
+	return ret;
+}
+
 static int get_file_all_info(struct ksmbd_work *work,
 			     struct smb2_query_info_rsp *rsp,
 			     struct ksmbd_file *fp,
@@ -7862,11 +7899,14 @@ static char *smb2_get_normalized_stream_name(struct ksmbd_file *fp)
 
 static int get_file_normalized_name_info(struct ksmbd_work *work,
 					 struct smb2_query_info_rsp *rsp,
-					 struct ksmbd_file *fp)
+					 struct ksmbd_file *fp,
+					 struct kvec *name_iov)
 {
-	struct smb2_file_name_info *file_info;
-	char *filename, *normalized, *stream_name;
-	int buf_free_len, conv_len, filename_len;
+	char *normalized __free(kfree) = NULL;
+	struct smb2_file_name_info *file_info = (void *)rsp->Buffer;
+	char *filename, *stream_name;
+	const char *name;
+	int buf_free_len, conv_len;
 
 	if (work->conn->dialect < SMB311_PROT_ID) {
 		rsp->hdr.Status = STATUS_NOT_SUPPORTED;
@@ -7877,33 +7917,27 @@ static int get_file_normalized_name_info(struct ksmbd_work *work,
 					  &fp->filp->f_path);
 	if (IS_ERR(filename))
 		return PTR_ERR(filename);
-	if (filename[0] == '\\')
-		memmove(filename, filename + 1, strlen(filename));
-
+	name = filename + (filename[0] == '\\');
 	stream_name = smb2_get_normalized_stream_name(fp);
-	normalized = kasprintf(KSMBD_DEFAULT_GFP, "%s%s%s", filename,
-			      stream_name ? ":" : "",
-			      stream_name ? stream_name : "");
-	kfree(stream_name);
-	kfree(filename);
-	if (!normalized)
-		return -ENOMEM;
+	if (stream_name) {
+		normalized = kasprintf(KSMBD_DEFAULT_GFP, "%s:%s", name, stream_name);
+		kfree(stream_name);
+		kfree(filename);
+		if (!normalized)
+			return -ENOMEM;
+		name = normalized;
+	} else {
+		normalized = filename;
+	}
 
-	filename_len = strlen(normalized);
-	buf_free_len = smb2_resp_buf_len(work, sizeof(*rsp) +
-					 sizeof(*file_info));
-	if (buf_free_len < 0 ||
-	    (size_t)buf_free_len < (filename_len + 1) * sizeof(__le16)) {
-		kfree(normalized);
+	buf_free_len = smb2_resp_buf_len(work, sizeof(*rsp) + sizeof(*file_info));
+	if (buf_free_len < 0)
 		return -EINVAL;
-	}
 
-	file_info = (struct smb2_file_name_info *)rsp->Buffer;
-	conv_len = smbConvertToUTF16((__le16 *)file_info->FileName,
-				     normalized, filename_len,
-				     work->conn->local_nls, 0);
-	kfree(normalized);
-	conv_len *= 2;
+	conv_len = smb2_encode_query_name(work, name, file_info->FileName,
+					  buf_free_len, name_iov);
+	if (conv_len < 0)
+		return conv_len;
 	file_info->FileNameLength = cpu_to_le32(conv_len);
 	rsp->OutputBufferLength = cpu_to_le32(sizeof(*file_info) + conv_len);
 	return 0;
@@ -8409,7 +8443,7 @@ static int smb2_get_info_file(struct ksmbd_work *work,
 		get_file_alternate_info(work, rsp, fp, work->response_buf);
 		break;
 	case FILE_NORMALIZED_NAME_INFORMATION:
-		rc = get_file_normalized_name_info(work, rsp, fp);
+		rc = get_file_normalized_name_info(work, rsp, fp, &name_iov);
 		break;
 
 	case FILE_STREAM_INFORMATION:
@@ -8462,8 +8496,10 @@ static int smb2_get_info_file(struct ksmbd_work *work,
 		rc = -EOPNOTSUPP;
 	}
 	if (!rc) {
+		unsigned int output_len = le32_to_cpu(rsp->OutputBufferLength);
+
 		req_output_len = le32_to_cpu(req->OutputBufferLength);
-		fixed_len = le32_to_cpu(rsp->OutputBufferLength);
+		fixed_len = output_len;
 		switch (fileinfoclass) {
 		case FILE_ALL_INFORMATION:
 			fixed_len = FILE_ALL_INFORMATION_SIZE;
@@ -8480,6 +8516,9 @@ static int smb2_get_info_file(struct ksmbd_work *work,
 			break;
 		}
 		rc = buffer_check_err(req_output_len, fixed_len, rsp);
+		/* A truncated reply still reports the full FileNameLength. */
+		if (!rc && name_iov.iov_base && output_len > req_output_len)
+			name_iov.iov_len -= output_len - req_output_len;
 	}
 	ksmbd_fd_put(work, fp);
 
@@ -8489,12 +8528,25 @@ static int smb2_get_info_file(struct ksmbd_work *work,
 
 		/* OutputBufferLength includes the pathname carried in name_iov. */
 		inline_len -= name_iov.iov_len;
+		if (name_iov.iov_len &&
+		    (work->next_smb2_rcv_hdr_off || req->hdr.NextCommand)) {
+			/* Keep the truncated name inline for compound padding. */
+			int avail = smb2_resp_buf_len(work, sizeof(*rsp) + inline_len);
+
+			if (avail < 0 || name_iov.iov_len > avail) {
+				kfree(name_iov.iov_base);
+				return -EINVAL;
+			}
+			memcpy(rsp->Buffer + inline_len, name_iov.iov_base, name_iov.iov_len);
+			inline_len += name_iov.iov_len;
+			name_iov.iov_len = 0;
+		}
 		rc = ksmbd_iov_pin_rsp_read(work, rsp,
 					    offsetof(struct smb2_query_info_rsp, Buffer) +
 					    inline_len, name_iov.iov_base,
 					    name_iov.iov_len, NULL);
 	}
-	if (rc)
+	if (name_iov.iov_base && (rc || !name_iov.iov_len))
 		kfree(name_iov.iov_base);
 	return rc;
 }
-- 
2.54.0

