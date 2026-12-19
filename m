Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.86
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797662076;
	b=hfc/HLhdGVKabXoi/l/vwQxHeo4GBwCg6n35gbZQGb93NT3Og1FyQZYKMQCzu6QcUMT2
	 6ZQy/xBjGLu2QqD3GQzexR89yrXzhgF/eWf2xNcGRqA4qhHzdqVZ2hK8eRU9DH/ZR6cXA
	 x0lzXzfzeGAKRUaFKHfJ6uU4MSrXgSiAoDh8hjCYgEVqFAeBbGaMCAEcikvZhYNiDNE7q
	 1oGxjy6Ss9RJRU7OJdlWvGOd75d+XEpxC52CcI9jgTiOmrEvIUeKLsnjCuFENJ3RWOU/n
	 7CvT14dxiUgLnrQwzZCU5SClgWADmg77AvKYC3JPzZz7RbuRiCK0bgV4Y0t2xTNLehg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797662076;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=53fC+DsNKuknAaKa6wOdT+D2okcQ5oVMtk7r3CidgR8=;
	b=4d4cyAhVWoLQ7C/mpEucMofmfuv8K/WEAnLKA0dXp6FBDNW564Uk75r316inEstfqZHX
	 pb0hLnoqRgEt61zbuPxXuTEU9YM9YGLW3suCOzLMVSIifelkFPlhbLjGnYhFKxDmSGI+a
	 3SWm3McgEmiZiPj3LvCbO5QOW2E2ZlMxPE2cFPgMUMqyawFMXUaKDYNv8ONqjOLSYx9NF
	 /hEApi7EiKee33bn0jkkJpTYpWpXt8X3qB4ntf/qjr6keGd2iLpvB23GzLHAsfIuDgnvJ
	 P655crXdOJ8KgxQW2Ur/o0MTf1EgV9oKGvzBZsxyaLh0C1JLVFWXZ7zkH3vNUd3FPqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chenxiaosong.com;
	spf=pass smtp.mailfrom=chenxiaosong.com;
	dkim=pass header.d=chenxiaosong.com header.i=@chenxiaosong.com header.a=rsa-sha256 header.s=key1 header.b=LZKhunIo;
	arc=none smtp.remote-ip=91.218.175.86
Received: from mta0.migadu.com (out-86.mta0.migadu.com [91.218.175.86])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02AFD606A32D
	for <linux-cifs@vger.kernel.org>; Sat, 19 Dec 2026 06:34:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02AFD606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chenxiaosong.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chenxiaosong.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=chenxiaosong.com header.i=@chenxiaosong.com header.a=rsa-sha256 header.s=key1 header.b=LZKhunIo
X-Envelope-To: linux-cifs@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=vYLZ6i3MjwxI/tmAA/z7ov7e49Au39JRyYJ726Oo7rI=;
 c=simple/simple; d=chenxiaosong.com;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797662074; v=1; x=1798266874;
 b=LZKhunIokiwaXAQaS+WF5hRlrGDPw5o+CP0XtSHmE6oXLa78eCYRP3IASDPIpRXr797D8GtA
 vg0AI94SyGdl7eFjXlrkOYbitw/zAQss/e7d4mqmdnc1qAAu/8fDUWffcrN+ANOtVT/PneryoHh
 nqa7QHsKmFLqZGZ1i0svLHvPK4/Kz4oa8cRMXEoW7lqyp8YuYhfGRuDM+LBb1hQ5LkKw2XhJnnH
 ivIRTssq3DMdIGhKrMhKI4/cthojIhjCDJ/XXxo1YXEoLHKJJA3zuIDgvHJoWsYNU2W8icwiSqt
 nLGTbj9GYuHyIVwGmNFtoGaYJUzDEsry/cZDJFMylDFGA==
X-Envelope-To: linux-cifs@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 931b58104ebe4be5;
	Sat, 19 Dec 2026 06:34:33 +0000
X-Mizu-Trace-ID: 931b58104ebe4be5
X-Migadu-Flow: FLOW_OUT
From: ChenXiaoSong <chenxiaosong@chenxiaosong.com>
To: linkinjeon@kernel.org,
	tom@talpey.com,
	senozhatsky@chromium.org,
	chenxiaosong@chenxiaosong.com
Cc: linux-cifs@vger.kernel.org,
	ChenXiaoSong <chenxiaosong@kylinos.cn>
Subject: [RFC PATCH v2 02/17] smb/server: use a small reply buffer for standalone security queries
Date: Sat, 19 Dec 2026 06:33:53 +0000
Message-ID: <20261219063408.660226-3-chenxiaosong@chenxiaosong.com>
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

  Request                   Before (B)  After (B)  Reduction
  QUERY_INFO (security)     4,194,752   448        99.99%

Key Test Steps:

  # Server (/tmp/s_test exported as "test" by ksmbd)
  d=/tmp/s_test/acl-bench
  mkdir -m 700 "$d"
  touch "$d"/{small,large}
  setfacl -b "$d"/{small,large}
  printf 'u:%s:---\n' {30001..30017} | setfacl -M - "$d/large"

  # Client
  opts=vers=3.1.1,username=root,nohandlecache
  for mode in nounix posix; do
      mount -t cifs "//$server_ip/test" /mnt -o "$opts,$mode"
      for f in /mnt/acl-bench/{small,large}; do
          time getfattr --only-values -n system.smb3_acl \
              "$f" 8<"$f" >/dev/null
      done
      umount /mnt
  done

Test Results (two 4-vCPU VMs):

  Mount   File    Before (s)  After (s)  Reduction
  nounix  small   37.015      15.670     57.67%
  posix   small   33.130      13.752     58.49%
  nounix  large   35.525      16.866     52.52%
  posix   large   34.566      15.916     53.95%

Signed-off-by: ChenXiaoSong <chenxiaosong@kylinos.cn>
---
 fs/smb/server/smb2pdu.c | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
index 9d1cb38d867b..cf88e49df67e 100644
--- a/fs/smb/server/smb2pdu.c
+++ b/fs/smb/server/smb2pdu.c
@@ -1149,11 +1149,10 @@ int smb2_allocate_rsp_buf(struct ksmbd_work *work)
 		    req->FileInfoClass == FILE_ALL_INFORMATION)
 			sz = min(large_sz, sizeof(__be32) +
 				 smb2_query_info_rsp_bound(req->InfoType, req->FileInfoClass));
-		else if ((req->InfoType == SMB2_O_INFO_FILE &&
-			  (req->FileInfoClass == FILE_FULL_EA_INFORMATION ||
-			   req->FileInfoClass == FILE_NORMALIZED_NAME_INFORMATION ||
-			   req->FileInfoClass == FILE_STREAM_INFORMATION)) ||
-			 req->InfoType == SMB2_O_INFO_SECURITY)
+		else if (req->InfoType == SMB2_O_INFO_FILE &&
+			 (req->FileInfoClass == FILE_FULL_EA_INFORMATION ||
+			  req->FileInfoClass == FILE_NORMALIZED_NAME_INFORMATION ||
+			  req->FileInfoClass == FILE_STREAM_INFORMATION))
 			sz = large_sz;
 	}
 
@@ -8829,7 +8828,8 @@ static int smb2_get_info_sec(struct ksmbd_work *work,
 		goto err_out;
 
 	/* A compound response pads the descriptor to 8 bytes in this buffer */
-	if (!IS_ALIGNED(secdesclen, 8)) {
+	if ((work->next_smb2_rcv_hdr_off || req->hdr.NextCommand) &&
+	    !IS_ALIGNED(secdesclen, 8)) {
 		void *padded = kvrealloc(pntsd, ALIGN(secdesclen, 8),
 					 KSMBD_DEFAULT_GFP);
 
-- 
2.54.0

