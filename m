Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.210
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796799707;
	b=oriVB/LLkf5DnWN1W4EFJmuxp6gV8xu12b4d3QbWlkhuwmUd0OED3f8qxSsYk/VD2Xb8
	 jXOL+Ph4gtQY48EH7y+YQGm3QA7BH1lwR2K9qoYKNwIZSGRzeL8kZX2L09+aSGxbJsCnL
	 ynJJx7XY+zUJXC2VXUTOE5drnY24RLjql5GEmcXkwv4VNOCBuxOyGMTCKB+ke3hQyC/mG
	 b7JmJ7acqB91r6B8Y/ynzAoGXCBzgQvG5fKk0AqdHJ5ChFtzyy8Ucb7Sy4u+Le6QK8pYd
	 A7nNtqRH4rejbed5MUnZTd4n90d0lUEVLppwgsT2FE7W5LxfBvK6j2Oup1kfpNtL7mg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796799707;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=XJZOdvIvdXnQRDBW0C45TqlcihYCkGOBWoY9Mg2KPi4=;
	b=lXgY5MzQXOJOSUjBXErP5NfGarviOPEYYC3INLHHrzo1tsykmX9TrcSmVS3kcQUMoHcp
	 foml8KuuCdd1AX31w+2gKVVPk6jEumeW1EDr27oKVYbPzdhdyOCov+frtHa0UBhU3iAWC
	 TGpj9qge0tt1O4/ynEYa+3q/yi6pyiJMbM2rud2iUlAiprFV8VDbXgYTltsUogVmo9dZa
	 OblVWBH0nPe3MHJo0Cd3VA7Xp9aav9IzBwqYmurh/jsS2777o6g55V4o/UcyetvrYFHeb
	 RV51WM0k4fsDOpjOf8aXCHPcxg8ZRg/F3S88zRqL/r11Mz0Cj/pAx8UBBhWO83onMjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=jUDVzXpj;
	arc=none smtp.remote-ip=91.218.175.210
Received: from mta0.migadu.com (out-210.mta0.migadu.com [91.218.175.210])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15EC2606A334
	for <linux-cifs@vger.kernel.org>; Wed,  9 Dec 2026 07:01:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15EC2606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=jUDVzXpj
X-Envelope-To: linux-cifs@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=WwRArZYsSmJ3ItlOWcurW4UpQvtshrOS2zqbZgy2uuE=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796799704; v=1; x=1797404504;
 b=jUDVzXpjv5dyPK6Oc42njJgCa7vlZlXCjZa74hqjsqmhzd6E9i9ZtyynYlqFSDjqTsZDBhP+
 kj8wt4fDWjcXKi2jxYY9Nq/apuj7ZyjALqcHGZqegXKETz9rK3ngIPW9Ogn11/VGtp9Phsjzc3T
 yHLC90KJRAR8lGuqLmEBohaw=
X-Envelope-To: linux-cifs@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 67739b7d83646b50;
	Wed, 09 Dec 2026 07:01:44 +0000
X-Mizu-Trace-ID: 67739b7d83646b50
X-Migadu-Flow: FLOW_OUT
From: Huiwen He <huiwen.he@linux.dev>
To: linkinjeon@kernel.org
Cc: linux-cifs@vger.kernel.org,
	senozhatsky@chromium.org,
	tom@talpey.com,
	chenxiaosong@chenxiaosong.com
Subject: [PATCH v2 1/3] ksmbd: return long pathnames in standalone POSIX file queries
Date: Wed,  9 Dec 2026 15:01:33 +0800
Message-ID: <20261209070135.4131681-2-huiwen.he@linux.dev>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261209070135.4131681-1-huiwen.he@linux.dev>
References: <20261209070135.4131681-1-huiwen.he@linux.dev>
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

From: Huiwen He <hehuiwen@kylinos.cn>

A standalone SMB3 POSIX file query has room for 256 bytes of UTF-16
pathname in its 448-byte reply buffer. A longer share-relative path
makes ksmbd return STATUS_INFO_LENGTH_MISMATCH even when the client
provides enough output space.

Keep short pathnames inline. If the pathname fits the client's limit
but exceeds the inline space, send it in a separate iov.

Run this from a writable vers=3.1.1,posix share with GNU stat:

    # A 129-character ASCII name takes 258 bytes in UTF-16.
    file=$(mktemp "./$(printf '%0123d' 0)XXXXXX")
    printf hello > "$file"

    # Query the size through the open file descriptor.
    stat --cached=never -c %s - < "$file"

Before this change stat failed with EIO. With the fix it prints 5.
Long-path queries also succeeded on signed and encrypted SMB 3.1.1
sessions.

Fixes: 08ca2d56eefa ("ksmbd: include filenames in POSIX query info")
Signed-off-by: Huiwen He <hehuiwen@kylinos.cn>
---
 fs/smb/server/smb2pdu.c | 50 +++++++++++++++++++++++++++--------------
 1 file changed, 33 insertions(+), 17 deletions(-)

diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
index 0e0946bd5684..3598a7ddd33b 100644
--- a/fs/smb/server/smb2pdu.c
+++ b/fs/smb/server/smb2pdu.c
@@ -7966,7 +7966,7 @@ static int get_file_attribute_tag_info(struct smb2_query_info_rsp *rsp,
 static int find_file_posix_info(struct ksmbd_work *work,
 				struct smb2_query_info_req *req,
 				struct smb2_query_info_rsp *rsp,
-				struct ksmbd_file *fp)
+				struct ksmbd_file *fp, struct kvec *name_iov)
 {
 	struct smb311_posix_qinfo *file_info;
 	struct inode *inode = file_inode(fp->filp);
@@ -8018,10 +8018,18 @@ static int find_file_posix_info(struct ksmbd_work *work,
 		kfree(utf16_name);
 		return conv_len;
 	}
-	if (conv_len > (max_len - fixed_len) / sizeof(*utf16_name)) {
-		kfree(utf16_name);
-		rsp->hdr.Status = STATUS_INFO_LENGTH_MISMATCH;
-		return -EINVAL;
+	name_bytes = conv_len * sizeof(*utf16_name);
+	if (name_bytes > max_len - fixed_len) {
+		/* Keep the pathname inline in compound replies for padding and chaining. */
+		if (work->next_smb2_rcv_hdr_off || req->hdr.NextCommand ||
+		    name_bytes > le32_to_cpu(req->OutputBufferLength) - fixed_len) {
+			kfree(utf16_name);
+			rsp->hdr.Status = STATUS_INFO_LENGTH_MISMATCH;
+			return -EINVAL;
+		}
+
+		name_iov->iov_base = utf16_name;
+		name_iov->iov_len = name_bytes;
 	}
 
 	file_info = (struct smb311_posix_qinfo *)rsp->Buffer;
@@ -8080,13 +8088,12 @@ static int find_file_posix_info(struct ksmbd_work *work,
 	id_to_sid(from_kgid_munged(&init_user_ns, vfsgid_into_kgid(vfsgid)),
 		  SIDUNIX_GROUP, (struct smb_sid *)&file_info->Sids[16]);
 	filename_len = (__le32 *)&file_info->Sids[32];
-	memcpy(&file_info->Sids[36], utf16_name,
-	       conv_len * sizeof(*utf16_name));
-	kfree(utf16_name);
-	*filename_len = cpu_to_le32(conv_len * sizeof(__le16));
-
-	rsp->OutputBufferLength = cpu_to_le32(fixed_len +
-					       conv_len * sizeof(__le16));
+	if (!name_iov->iov_base) {
+		memcpy(&file_info->Sids[36], utf16_name, name_bytes);
+		kfree(utf16_name);
+	}
+	*filename_len = cpu_to_le32(name_bytes);
+	rsp->OutputBufferLength = cpu_to_le32(fixed_len + name_bytes);
 
 	return 0;
 }
@@ -8095,6 +8102,7 @@ static int smb2_get_info_file(struct ksmbd_work *work,
 			      struct smb2_query_info_req *req,
 			      struct smb2_query_info_rsp *rsp)
 {
+	struct kvec name_iov = {};
 	struct ksmbd_file *fp;
 	int fileinfoclass = 0;
 	int rc = 0;
@@ -8197,7 +8205,7 @@ static int smb2_get_info_file(struct ksmbd_work *work,
 			rsp->hdr.Status = STATUS_INVALID_INFO_CLASS;
 			rc = -EOPNOTSUPP;
 		} else {
-			rc = find_file_posix_info(work, req, rsp, fp);
+			rc = find_file_posix_info(work, req, rsp, fp, &name_iov);
 		}
 		break;
 	default:
@@ -8228,10 +8236,18 @@ static int smb2_get_info_file(struct ksmbd_work *work,
 	ksmbd_fd_put(work, fp);
 
 iov_pin_out:
-	if (!rc)
-		rc = ksmbd_iov_pin_rsp(work, (void *)rsp,
-				offsetof(struct smb2_query_info_rsp, Buffer) +
-				le32_to_cpu(rsp->OutputBufferLength));
+	if (!rc) {
+		size_t inline_len = le32_to_cpu(rsp->OutputBufferLength);
+
+		/* OutputBufferLength includes the pathname carried in name_iov. */
+		inline_len -= name_iov.iov_len;
+		rc = ksmbd_iov_pin_rsp_read(work, rsp,
+					    offsetof(struct smb2_query_info_rsp, Buffer) +
+					    inline_len, name_iov.iov_base,
+					    name_iov.iov_len, NULL);
+	}
+	if (rc)
+		kfree(name_iov.iov_base);
 	return rc;
 }
 
-- 
2.43.0

