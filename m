Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796713510;
	b=xMxiDbfYhwy/C9fUyccfuapuOSOjN06toJUa4w/bCmBGcZNfNZqvRBNWA8YQmSMKpxze
	 9XS+glA58oEJD3qXiiNbGPVKNn/YkAgpkJVM6lO19iu54UqFihc78TaVu4oom3QdCGBvv
	 P1a5Z2OMwLygsbT2voyaluXSgowtHWoENMmqwdEz4fL2LcNg8R54GEA2WPSb0Mq1YK+ws
	 WjguB6DFR/riMkkwqCEiiCwlfKsoBOBbV01p0jb1FuHbKb6g5oHjJR7LP30hmbYdti3Ht
	 5wxm46HgimzBHRROyYcxRlOZ+NGh0wqM9pU8hRhsqWfzx31J+Kft88YWtmqfWKH9oEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796713510;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=2HtwhDZNoQoeRJuoGHbFgb/aQhYDGvtvAMBZ+u2a6tI=;
	b=teNFZFVoqRUcL60Ddf6fQGK4FqR/ocT4Bq2QeOESUFmKFNEApLS6w/SHkjPoLyevY05P
	 yP01f2w4g4hk7+nDD77n59TeEWGgHB0aIyoh1YD5L4ARITyfCgHEfvbQoBJRd+LboLrF9
	 nryjdJW/OBv0az4GNBo2pU5FmMafapOMAWGDH1v/zD496/KDMaTmlMkVv7kzopjB+t070
	 zMQNQHHbG/s4kwJRAjUkjdHF28vqYeKSLWWMaXlKSHzBCS+Wzg8b68JyR/BVivOwP+fwD
	 IpiEJajccMRe0nk7+AKjAX32jsjuyOsQpekcHD5VEVOgAv28yIXGuwVE8NT2fys0btw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=A7zpFP0a;
	arc=none smtp.remote-ip=95.215.58.200
Received: from mta1.migadu.com (out-200.mta1.migadu.com [95.215.58.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E83A606A330
	for <linux-cifs@vger.kernel.org>; Tue,  8 Dec 2026 07:05:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E83A606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=A7zpFP0a
X-Envelope-To: linux-cifs@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=sudaiLuyBHZL8DUQtV7GWAXvour4Y+TD3YGpxWCuOEQ=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796713507; v=1; x=1797318307;
 b=A7zpFP0a4kyzxjhxnw3JTHAfWsVz3ORFft8wCrwlHQTnzhx4NOCjz0XiyrpJYqYWkNbBlF+h
 RzmAd/JowncAussYxY9MhPLsE5ph8MIvH0Pr+/VaVpSRvf55LiNsFv6x6SB/vq/AnqiCSxtykKT
 DIZQCEt3GYmJgqbHNzrno5JY=
X-Envelope-To: linux-cifs@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 053082fdbcd0ad42;
	Tue, 08 Dec 2026 07:05:06 +0000
X-Mizu-Trace-ID: 053082fdbcd0ad42
X-Migadu-Flow: FLOW_OUT
From: Huiwen He <huiwen.he@linux.dev>
To: linkinjeon@kernel.org
Cc: linux-cifs@vger.kernel.org,
	senozhatsky@chromium.org,
	tom@talpey.com,
	chenxiaosong@chenxiaosong.com
Subject: [PATCH 3/3] ksmbd: shrink reply buffers for FILE_ALL_INFORMATION and POSIX queries
Date: Tue,  8 Dec 2026 15:04:42 +0800
Message-ID: <20261208070442.3815202-3-huiwen.he@linux.dev>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261208070059.3814645-1-huiwen.he@linux.dev>
References: <20261208070059.3814645-1-huiwen.he@linux.dev>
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

When rsync scans an unchanged file, the Linux SMB client can issue
CREATE/QUERY_INFO/CLOSE. At a 4 MiB transaction limit, ksmbd reserves
over 4 MiB for the compound even when the pathname is the only
variable-length field in the reply.

For FILE_ALL_INFORMATION and SMB_FIND_FILE_POSIX_INFO, reserve the
fixed fields plus space for a PATH_MAX pathname converted to UTF-16.
Use the same bound for standalone FILE_ALL_INFORMATION queries.

Mount the share at /mnt/smb with vers=3.1.1. Place the fs/ tree from
the base of this series (2,388 files) at /mnt/smb/fs.

	cd /mnt/smb
	src=$(mktemp -d)
	rsync -a ./fs/ "$src/"
	# Wait for cached attributes to expire (actimeo=1).
	sleep 2
	/usr/bin/time -f 'rsync %e s' rsync -a --stats "$src/" ./fs/

The server was a 128-CPU Xeon Gold 6430.

    Client         Mount   Before (s)  After (s)  Change
    4-vCPU VM      nounix       2.625      0.425  -83.8%
    Xeon loopback  nounix       1.110      0.185  -83.3%
    Xeon loopback  posix        1.094      0.171  -84.4%

Signed-off-by: Huiwen He <hehuiwen@kylinos.cn>
---
 fs/smb/server/smb2pdu.c | 55 +++++++++++++++++++++++++++++++++++------
 1 file changed, 48 insertions(+), 7 deletions(-)

diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
index 5b138d8d3a61..0a72ad9970b2 100644
--- a/fs/smb/server/smb2pdu.c
+++ b/fs/smb/server/smb2pdu.c
@@ -964,9 +964,37 @@ static void smb2_update_lock_sequence(struct ksmbd_work *work,
 	spin_unlock(&fp->f_lock);
 }
 
+/* ksmbd emits two 16-byte UNIX SIDs followed by the filename length. */
+#define SMB311_POSIX_QINFO_FIXED_SIZE \
+	(sizeof(struct smb311_posix_qinfo) + 32 + sizeof(__le32))
+
 /* Bound the sizing pass since dispatch also walks the compound. */
 #define KSMBD_COMPOUND_SCAN_LIMIT	4
 
+/* Return the reply bound without the RFC1002 prefix, or 0 if unknown. */
+static size_t smb2_query_info_rsp_bound(u8 info_type, u8 file_info_class)
+{
+	size_t fixed_size;
+
+	if (info_type != SMB2_O_INFO_FILE)
+		return 0;
+
+	switch (file_info_class) {
+	case FILE_ALL_INFORMATION:
+		fixed_size = offsetof(struct smb2_file_all_info, FileName);
+		break;
+	case SMB_FIND_FILE_POSIX_INFO:
+		fixed_size = SMB311_POSIX_QINFO_FIXED_SIZE;
+		break;
+	default:
+		return 0;
+	}
+
+	/* Both pathnames come from the PATH_MAX-byte d_path() buffer. */
+	return offsetof(struct smb2_query_info_rsp, Buffer) +
+	       fixed_size + PATH_MAX * sizeof(__le16);
+}
+
 /*
  * Return the reply bound without the RFC1002 prefix, or 0 to fall back.
  * On success, *req_size is the minimum request size. The reply bound
@@ -977,6 +1005,7 @@ static size_t smb2_chained_rsp_bound(const struct smb_version_values *vals,
 				     unsigned int len, unsigned int *req_size)
 {
 	size_t min_payload = smb2_min_rsp_size(vals, hdr->Command) - sizeof(__be32);
+	size_t bound;
 
 	switch (hdr->Command) {
 	case SMB2_CREATE:
@@ -988,6 +1017,15 @@ static size_t smb2_chained_rsp_bound(const struct smb_version_values *vals,
 	case SMB2_CLOSE:
 		*req_size = sizeof(struct smb2_close_req);
 		break;
+	case SMB2_QUERY_INFO: {
+		const struct smb2_query_info_req *req = (const void *)hdr;
+
+		*req_size = sizeof(*req);
+		if (len < *req_size)
+			return 0;
+		bound = smb2_query_info_rsp_bound(req->InfoType, req->FileInfoClass);
+		return bound ? max(min_payload, bound) : 0;
+	}
 	default:
 		return 0;
 	}
@@ -1056,12 +1094,15 @@ int smb2_allocate_rsp_buf(struct ksmbd_work *work)
 			return -EINVAL;
 
 		req = smb_get_msg(work->request_buf);
-		if ((req->InfoType == SMB2_O_INFO_FILE &&
-		     (req->FileInfoClass == FILE_FULL_EA_INFORMATION ||
-		      req->FileInfoClass == FILE_ALL_INFORMATION ||
-		      req->FileInfoClass == FILE_NORMALIZED_NAME_INFORMATION ||
-		      req->FileInfoClass == FILE_STREAM_INFORMATION)) ||
-		    req->InfoType == SMB2_O_INFO_SECURITY)
+		if (req->InfoType == SMB2_O_INFO_FILE &&
+		    req->FileInfoClass == FILE_ALL_INFORMATION)
+			sz = min(large_sz, sizeof(__be32) +
+				 smb2_query_info_rsp_bound(req->InfoType, req->FileInfoClass));
+		else if ((req->InfoType == SMB2_O_INFO_FILE &&
+			  (req->FileInfoClass == FILE_FULL_EA_INFORMATION ||
+			   req->FileInfoClass == FILE_NORMALIZED_NAME_INFORMATION ||
+			   req->FileInfoClass == FILE_STREAM_INFORMATION)) ||
+			 req->InfoType == SMB2_O_INFO_SECURITY)
 			sz = large_sz;
 	}
 
@@ -8041,7 +8082,7 @@ static int find_file_posix_info(struct ksmbd_work *work,
 	__le32 *filename_len;
 	size_t name_bytes;
 	u64 time;
-	int fixed_len = sizeof(struct smb311_posix_qinfo) + 32 + sizeof(__le32);
+	int fixed_len = SMB311_POSIX_QINFO_FIXED_SIZE;
 	int max_len, conv_len, ret;
 
 	if (!(fp->daccess & FILE_READ_ATTRIBUTES_LE)) {
-- 
2.43.0

