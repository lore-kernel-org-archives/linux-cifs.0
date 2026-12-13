Received: from mta1.migadu.com (out-113.mta1.migadu.com [95.215.58.113])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77161607E1F4
	for <linux-cifs@vger.kernel.org>; Sun, 13 Dec 2026 08:35:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77161607E1F4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chenxiaosong.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chenxiaosong.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=chenxiaosong.com header.i=@chenxiaosong.com header.a=rsa-sha256 header.s=key1 header.b=D495NSZv
X-Envelope-To: linux-cifs@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=kz8lD+qEBmSEK5cEGLEoc6mGx98AS7fmsQDX+qx8Tvc=;
 c=simple/simple; d=chenxiaosong.com;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797150899; v=1; x=1797755699;
 b=D495NSZvVJFqqpfgXfXEc2s6+WWuLEPm0cHabUpVKyBN0Tci4szfhMauJBOlE5slt1cPqDSW
 qsRtj/w3420y0QUtKMHosGKi2va0yHM3AlaUAuRLvH0jChZqGsQ8hTF8UHaiviMF78RBpl+8Vlg
 nBuCVy1GcDdEPENcrQnSgvj7bV64sgiBZCKj7T9zTm83Ku4P/VyNanQJ7Himba7CBGEYg6Cst90
 2Jz/tQkFOl/rTQolhvoGmksTLhQxV3zzawsIn2Mhv0v4TRLCvuykEqGgROVJdjIvMwDpmYu99ru
 AngEtpaL5Wd3E89AobiKpj2Gaa82Rrx7eFtM8rO49Sqlg==
X-Envelope-To: linux-cifs@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 590db187248458e9;
	Sun, 13 Dec 2026 08:34:59 +0000
X-Mizu-Trace-ID: 590db187248458e9
X-Migadu-Flow: FLOW_OUT
From: ChenXiaoSong <chenxiaosong@chenxiaosong.com>
To: linkinjeon@kernel.org,
	tom@talpey.com,
	senozhatsky@chromium.org,
	chenxiaosong@chenxiaosong.com
Cc: linux-cifs@vger.kernel.org,
	ChenXiaoSong <chenxiaosong@kylinos.cn>
Subject: [RFC PATCH 4/5] smb/server: limit stream information replies to the requested length
Date: Sun, 13 Dec 2026 08:34:23 +0000
Message-ID: <20261213083424.422715-5-chenxiaosong@chenxiaosong.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261213083424.422715-1-chenxiaosong@chenxiaosong.com>
References: <20261213083424.422715-1-chenxiaosong@chenxiaosong.com>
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

Test steps:

  1. server: touch /$server_share/{plain,named}
             setfattr -n 'user.DosStream.one:$DATA' -v abc /$server_share/named
             setfattr -n 'user.DosStream.two:$DATA' -v def /$server_share/named
  2. client: mount -t cifs //$server_ip/test /mnt -o vers=3.1.1,nohandlecache,noposix # or posix
  3. client: cd /mnt
             python3 - <<'PY'
             import fcntl, statistics, struct, time

             CIFS_QUERY_INFO = 0xc018cf07
             hdr = struct.pack("=6I", 1, 22, 0, 0, 16384, 0)
             buf = bytearray(len(hdr) + 16384)

             def batch(fd):
                 start = time.perf_counter()
                 for _ in range(10000):
                     buf[:len(hdr)] = hdr
                     fcntl.ioctl(fd, CIFS_QUERY_INFO, buf, True)
                 return time.perf_counter() - start

             for name in ("plain", "named"):
                 with open(name, "rb") as f:
                     fd = f.fileno()
                     batch(fd)  # warmup
                     times = [batch(fd) for _ in range(5)]
                 print(f"{name}  median {statistics.median(times):.3f} s  "
                       f"mean {statistics.mean(times):.3f} s")
             PY

Test results:

  Stream
  Type       Mount      Before (s)  After (s)  Change
  plain      noposix    9.039       6.273      -30.60%
  plain      posix      9.432       6.164      -34.65%
  named      noposix    9.047       6.441      -28.81%
  named      posix      9.115       6.468      -29.04%

Signed-off-by: ChenXiaoSong <chenxiaosong@kylinos.cn>
---
 fs/smb/server/smb2pdu.c | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
index b3638dc58e32..5e468b7cdab8 100644
--- a/fs/smb/server/smb2pdu.c
+++ b/fs/smb/server/smb2pdu.c
@@ -1091,6 +1091,12 @@ static size_t smb2_rsp_bound(const struct smb_version_values *vals,
 		*req_size = sizeof(*req);
 		if (len < *req_size)
 			return 0;
+		if (req->InfoType == SMB2_O_INFO_FILE &&
+		    req->FileInfoClass == FILE_STREAM_INFORMATION) {
+			bound = offsetof(struct smb2_query_info_rsp, Buffer) +
+				min(le32_to_cpu(req->OutputBufferLength), vals->max_trans_size);
+			return max(min_payload, bound);
+		}
 		bound = smb2_query_info_rsp_bound(req->InfoType, req->FileInfoClass);
 		if (!bound)
 			return 0;
@@ -1158,6 +1164,7 @@ int smb2_allocate_rsp_buf(struct ksmbd_work *work)
 	size_t large_sz = small_sz + vals->max_trans_size;
 	size_t sz = smb2_min_rsp_size(vals, hdr->Command), pad_sz = 0;
 	int cmd = le16_to_cpu(hdr->Command);
+	bool stream_info = false;
 
 	if (cmd == SMB2_QUERY_INFO_HE) {
 		struct smb2_query_info_req *req;
@@ -1171,10 +1178,12 @@ int smb2_allocate_rsp_buf(struct ksmbd_work *work)
 		    req->FileInfoClass == FILE_ALL_INFORMATION)
 			sz = min(large_sz, sizeof(__be32) +
 				 smb2_query_info_rsp_bound(req->InfoType, req->FileInfoClass));
+		else if (req->InfoType == SMB2_O_INFO_FILE &&
+			 req->FileInfoClass == FILE_STREAM_INFORMATION)
+			stream_info = true;
 		else if (req->InfoType == SMB2_O_INFO_FILE &&
 			 (req->FileInfoClass == FILE_FULL_EA_INFORMATION ||
-			  req->FileInfoClass == FILE_NORMALIZED_NAME_INFORMATION ||
-			  req->FileInfoClass == FILE_STREAM_INFORMATION))
+			  req->FileInfoClass == FILE_NORMALIZED_NAME_INFORMATION))
 			sz = large_sz;
 	}
 
@@ -1186,7 +1195,7 @@ int smb2_allocate_rsp_buf(struct ksmbd_work *work)
 		 * Leave room for the padding. kvzalloc() zeroes it.
 		 */
 		pad_sz = ALIGN(sz - sizeof(__be32), 8) - (sz - sizeof(__be32));
-	} else if (cmd == SMB2_QUERY_DIRECTORY_HE || cmd == SMB2_IOCTL_HE) {
+	} else if (cmd == SMB2_QUERY_DIRECTORY_HE || cmd == SMB2_IOCTL_HE || stream_info) {
 		unsigned int len = get_rfc1002_len(work->request_buf);
 		unsigned int req_size;
 		size_t bound = smb2_rsp_bound(vals, hdr, len, &req_size);
-- 
2.55.0

