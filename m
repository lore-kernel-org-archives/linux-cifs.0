Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.115
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797150903;
	b=jMfJe+81Bm/v4BAC12YI9K1z6A+TNuIXnrQZRbFYhUR2oxGa0aFfH8u7GtUsi6wUMxm/
	 3wnskUCYNOoGv/2c1Vd4Sok/fJftZBF5vlx/oMTpwP3rcxKoVjzMUdqZHNmzFZdctkjXP
	 PSOcVLX1XytOLQ7UKcji1myLpET2Rynk635oyDLCXqiR2b8PH5B7ohVmgsT9l7XnNUM47
	 71FFXxGpmidNqHavlS/1pIVEimINf5zJk3ouNkQG2Ju4ka9qLt800CvfSDf9mapnRA+tK
	 7JAzEkbLIq4EFxQnqKGSYckzAdGVR6KkLp1B6A8XIK5dj/CGJiQxAE28K9/8GcnhsAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797150903;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=C430SpaFmbpr5h2ELdd5Tt6TlkQP5WCmlMRZhhDzKzk=;
	b=yoEYiQUgTXFGFJB6af2s0L2fD2s25wbgb7xlVSyAn3E7BxeMoZjfDQu3IMgyD4adFPMF
	 LQkFg/Q0nQsA2Ej+wvF05zxnwsUjP8YafNTz4mD6Zr+iR9q5hGuUSY1RsklsJfNvJZdiU
	 0iarQBdn50WcNT4nt0PY6ZFPWh15oF/Vycqh9GZgCDv7JH/Ie0iTBNitEfMyFZpNivIDx
	 7Lym+x/YYy3e0fM3qIgp4/n2icN79JQToeeRHfA/o/waT4yyW0/ZfniGQshTX4euo508c
	 oPBxIYzY7WNfmq76WQ/Yr4253q5wb37gy5NshS/FYbCpJiiNLYXWVFROEgh6rCXCycg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chenxiaosong.com;
	spf=pass smtp.mailfrom=chenxiaosong.com;
	dkim=pass header.d=chenxiaosong.com header.i=@chenxiaosong.com header.a=rsa-sha256 header.s=key1 header.b=QZjFGoaV;
	arc=none smtp.remote-ip=95.215.58.115
Received: from mta1.migadu.com (out-115.mta1.migadu.com [95.215.58.115])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A3D0606B30D
	for <linux-cifs@vger.kernel.org>; Sun, 13 Dec 2026 08:35:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A3D0606B30D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chenxiaosong.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chenxiaosong.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=chenxiaosong.com header.i=@chenxiaosong.com header.a=rsa-sha256 header.s=key1 header.b=QZjFGoaV
X-Envelope-To: linux-cifs@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=eBj8lobBQS8EiTzRcOIISCc/vup3B49sJrZpF0pN5vY=;
 c=simple/simple; d=chenxiaosong.com;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797150901; v=1; x=1797755701;
 b=QZjFGoaVq5QVwMLyNgOOmpq1Yv8jookKBzcqVaH3M63zaNeVeMkr9246I1Qk1v5HvvefsJoX
 89dMKJ/ROhem1fWsJDP5lUmhBj1vM1cUncWFqu9Of7cWyd+3hr2uSNTnffYLB6XjNSq83WgMR7e
 3tY3b4BOJwjynjxhcon6Gex7rndhJUFWqQ7d5q+hrOu+Ldy3kuUox2TnRMP2TCKsbOIuuhRiDAh
 E6YceyoJ/5+mxKL6cwcwHJJTeMXVfjoBL2RC5l8mFHGI8Jy/wvdPK0GpS5BoPOP042BSm9/XmRw
 ZByxaymZWHugK8jmKD1gH9w/zhxd65uQI40UEX2i5tqUg==
X-Envelope-To: linux-cifs@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id e6df2b6256ca0e46;
	Sun, 13 Dec 2026 08:35:01 +0000
X-Mizu-Trace-ID: e6df2b6256ca0e46
X-Migadu-Flow: FLOW_OUT
From: ChenXiaoSong <chenxiaosong@chenxiaosong.com>
To: linkinjeon@kernel.org,
	tom@talpey.com,
	senozhatsky@chromium.org,
	chenxiaosong@chenxiaosong.com
Cc: linux-cifs@vger.kernel.org,
	ChenXiaoSong <chenxiaosong@kylinos.cn>
Subject: [RFC PATCH 5/5] smb/server: bound compound reply space for short reads
Date: Sun, 13 Dec 2026 08:34:24 +0000
Message-ID: <20261213083424.422715-6-chenxiaosong@chenxiaosong.com>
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

  1. server: touch "$target"
             md5=$(printf '%s' "$target" | md5sum)
             printf -v mf 'XSym\n%04d\n%s\n%-1024s' "${#target}" "${md5%% *}" "$target"$'\n'
             for f in l{0001..5000}; do
                 printf '%s' "$mf" > "$f"
             done
  2. client: mount -t cifs //$server_ip/test /mnt \
                   -o vers=3.1.1,mfsymlinks,nohandlecache,actimeo=0,noposix # or posix
  3. client: cd /mnt
             hyperfine --shell=none --warmup 1 --runs 5 \
                 -n readlink \
                 "readlink -- $(printf 'l%04d ' {1..5000})"

Test results:

  Mount      Before (s)  After (s)  Change
  noposix    9.151       7.495      -18.10%
  posix      9.211       7.477      -18.83%

Signed-off-by: ChenXiaoSong <chenxiaosong@kylinos.cn>
---
 fs/smb/server/smb2pdu.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
index 5e468b7cdab8..bb02aee924ee 100644
--- a/fs/smb/server/smb2pdu.c
+++ b/fs/smb/server/smb2pdu.c
@@ -1051,6 +1051,17 @@ static size_t smb2_rsp_bound(const struct smb_version_values *vals,
 	case SMB2_CLOSE:
 		*req_size = sizeof(struct smb2_close_req);
 		break;
+	case SMB2_READ: {
+		const struct smb2_read_req *req = (const void *)hdr;
+
+		*req_size = sizeof(*req);
+		if (len < *req_size || req->Channel != SMB2_CHANNEL_NONE ||
+		    le32_to_cpu(req->Length) > vals->max_read_size)
+			return 0;
+		/* The next header offset includes the separate data iov. */
+		bound = offsetof(struct smb2_read_rsp, Buffer) + le32_to_cpu(req->Length);
+		return max(min_payload, bound);
+	}
 	case SMB2_IOCTL: {
 		const struct smb2_ioctl_req *req = (const void *)hdr;
 
-- 
2.55.0

