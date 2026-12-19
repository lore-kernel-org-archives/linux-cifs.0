Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.92
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797662097;
	b=N0rJebtESIhTPGVyBbPnN5QxBajoYwsiTR7Uv/isKweeH9p3RY2dkx8PzIN5VNAQp9C6
	 6JkkzxqcDsWSHVcgRzCPL7MYleItqBUJnH14aGB3QR5mZODzdau6XDJc9JltmpHwdaAT9
	 2hS04HuF6SdMWh1y6nUmhQdJYlgU7zljMNKnY1Mjkw4ZfeYNry6PUwzAii644oREAvxG6
	 Z0jk7swpzie5dacFs7b+LJMvRaqyPD6l+VRjYUbtu0x7Vn+MYyhMb7pa4C+Q92bYnfidc
	 QdXb9zeXW5omd6hhQ3j2qevanV+BU1Yrodrv6BNizZ5vZRVabsSuPpoaOWZ/uNNbTEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797662097;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=BdUGfvmb/4d4M8yKR3hPI3c/HoGIx1DoRB7BWLK3Mg0=;
	b=xDi083K1vac3/OFCRlyW/I2s8QkYKfxrt3U3WJPIrW+9MI2A3QDQ45MDhunTKrUj9Br4
	 ZlLghblluZvd+qiLcSyOk3cdROLqFbpZi8DR/At98URtawT7rR8uXCM5FNUKWIjIbPrJU
	 g6eHJHqCx6AqZHdRbAlyOFg+xAUeML3ZyuhxEr9lI2bo0CaEg2mToc+Ox8PbGosCZww4K
	 2J8NUqBfSIMOphd/k34RPpeyR0DZzcU2bgVC7UsDOz76x/wQNaZC6/yNmNgZR6P6adwJW
	 kFVylR5wg1fVTREwCHlKck5aLZHznfEaj5fxIhAKRGpqApltY1Vpwn1NYavtV4Qv7TQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chenxiaosong.com;
	spf=pass smtp.mailfrom=chenxiaosong.com;
	dkim=pass header.d=chenxiaosong.com header.i=@chenxiaosong.com header.a=rsa-sha256 header.s=key1 header.b=oLfX9326;
	arc=none smtp.remote-ip=91.218.175.92
Received: from mta0.migadu.com (out-92.mta0.migadu.com [91.218.175.92])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 606D8606A32D
	for <linux-cifs@vger.kernel.org>; Sat, 19 Dec 2026 06:34:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 606D8606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chenxiaosong.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chenxiaosong.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=chenxiaosong.com header.i=@chenxiaosong.com header.a=rsa-sha256 header.s=key1 header.b=oLfX9326
X-Envelope-To: linux-cifs@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=D8gjyJHYlZe8tquHq9HQ6VqYrMXSTFJtcKs/mEEdVEc=;
 c=simple/simple; d=chenxiaosong.com;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797662095; v=1; x=1798266895;
 b=oLfX9326koLvhf880pRJfl8zjI9VhN2IETtmrwB5WaIy6gcsvhTOcIRE1zwHyhypbhFMxO/w
 p+GbSYXTZDiYN7zvFpyb98FZND9xRr6eyUAiAQ6wv15T2xCVFOfZT83Vk1C274HbTCP1cuArmBi
 gqYEfMOejQnKi0ytGk7WJ3gpyEdXUkdchQHceYypBXbpHxSomwRAiyPref12GsR7BGVdduidhaU
 ojBYlfSbpnzLTm4LHoGyXvZpO1yqXqKPpl6iqP8EVa3fkeHUkvwuqxNCGLN3Mm1aq46foMQUUdy
 ayrXjgJtArfxeNjnZpoizgJoE6M7DyThiGzligB9Z9Jog==
X-Envelope-To: linux-cifs@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id e511ef74823ad8fc;
	Sat, 19 Dec 2026 06:34:55 +0000
X-Mizu-Trace-ID: e511ef74823ad8fc
X-Migadu-Flow: FLOW_OUT
From: ChenXiaoSong <chenxiaosong@chenxiaosong.com>
To: linkinjeon@kernel.org,
	tom@talpey.com,
	senozhatsky@chromium.org,
	chenxiaosong@chenxiaosong.com
Cc: linux-cifs@vger.kernel.org,
	ChenXiaoSong <chenxiaosong@kylinos.cn>
Subject: [RFC PATCH v2 06/17] smb/server: bound compound reply space for short reads
Date: Sat, 19 Dec 2026 06:33:57 +0000
Message-ID: <20261219063408.660226-7-chenxiaosong@chenxiaosong.com>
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

  Request                Before (B)  After (B)  Reduction
  CREATE + READ + CLOSE  4,194,756   2,172      99.95%

Key Test Steps:

  # Server (/tmp/s_test exported as "test" by ksmbd)
  d=/tmp/s_test/mf-bench
  mkdir "$d"
  touch "$d/target"
  md5=$(printf %s target | md5sum)
  printf -v mf 'XSym\n0006\n%s\n%-1024s' "${md5%% *}" $'target\n'
  for f in "$d"/l{0001..5000}; do
      printf '%s' "$mf" > "$f"
  done

  # Client (60,000 readlink calls per batch, 1,067 bytes per READ)
  list=$(mktemp)
  for i in {1..12}; do printf '%s\n' l{0001..5000}; done > "$list"
  opts=vers=3.1.1,username=root,mfsymlinks,nohandlecache,actimeo=0
  for mode in nounix posix; do
      mount -t cifs "//$server_ip/test" /mnt -o "$opts,$mode"
      cd /mnt/mf-bench
      time xargs -a "$list" -n 5000 readlink -- >/dev/null
      cd /
      umount /mnt
  done
  rm "$list"

Test Results (two 4-vCPU VMs):

  Mount   Before (s)  After (s)  Reduction
  nounix  24.604      15.402     37.40%
  posix   23.764      13.504     43.18%

Signed-off-by: ChenXiaoSong <chenxiaosong@kylinos.cn>
---
 fs/smb/server/smb2pdu.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
index 21908a894331..52ba347e1880 100644
--- a/fs/smb/server/smb2pdu.c
+++ b/fs/smb/server/smb2pdu.c
@@ -1062,6 +1062,17 @@ static size_t smb2_rsp_bound(const struct smb_version_values *vals,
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
2.54.0

