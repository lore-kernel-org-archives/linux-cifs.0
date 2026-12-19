Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.98
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797662111;
	b=Jh+TBvW1GD1kACNpOIXJV7OJA4hoUQOecBbwO1PMPZNfIu2+viTFtROlNYB+/fWs/9gN
	 dt4088j5NpmfMg2scU8nwJxWzXyKGP0EsACbP5lckxvTuLh3Qy9vOVXTar9FdSAFfCgYq
	 umRkse+NK5v56fO+aUsmc+s2xWZmYkrT+XMad08mdl4bZQZvlViEo2nsQd+83FJ/vqgBT
	 5B+qje4XMMIdQGcDNIphu8aoSZQKWXyFWD+TIKkO+U7PQhQKKTho/UmOgjdyt4ftWtbdj
	 zRs3tJSHQ8jBClU3kSAdNBhQkv8M3Wv9tW8DW+i//vzZf2EkLdxKDrd/R9cPNKohEHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797662111;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=fyT/uToes3mHHRz7dLAHwJszozhmGiYQNBeCqO5tj78=;
	b=t0cL4ewgtSc7cLW0WonfyRfgvHoOuh29JWCY5HPLWiU7ewR67e85jcckhSsjAGazE0X7
	 xBsJUISCZZ6boUd68Ec+BmnGuWcYrOHmo54qFfGjer6SgLQ39gG1vAUt04/BXZbLXwRR7
	 ZXqF+m+diK+3HXzGcLGNdKYqtsqMK2Exwz+LRe0qfJBz+HXie0RXI0ufeMSikX/y4lXun
	 RluIogG4qEQlRVE6UxjrixVmvF26yNSHOHEPtwNaXLa7UePEyaX7Or0nSyCSsEwwpfKH2
	 7ZGgwO+IY7SBl4urzsiu/jpOOUmfWWqrQ9BYwkVfK8EzKanSprawldS9/ztMh7DbBbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chenxiaosong.com;
	spf=pass smtp.mailfrom=chenxiaosong.com;
	dkim=pass header.d=chenxiaosong.com header.i=@chenxiaosong.com header.a=rsa-sha256 header.s=key1 header.b=Gcex2Hhx;
	arc=none smtp.remote-ip=91.218.175.98
Received: from mta0.migadu.com (out-98.mta0.migadu.com [91.218.175.98])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8E53606A32D
	for <linux-cifs@vger.kernel.org>; Sat, 19 Dec 2026 06:35:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8E53606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chenxiaosong.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chenxiaosong.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=chenxiaosong.com header.i=@chenxiaosong.com header.a=rsa-sha256 header.s=key1 header.b=Gcex2Hhx
X-Envelope-To: linux-cifs@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=JWhVz0ieFnqRVBObyA7IUYMOcjBu/OZKhS5HiafD+3w=;
 c=simple/simple; d=chenxiaosong.com;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797662107; v=1; x=1798266907;
 b=Gcex2HhxLafDYKjsFV26DFxvCSNm8zuwICKcpxdlQ1Hzth6IhJYIAvKahTT/2a6+nh7Dpn3q
 Ehcm06gHQzSZQo5I+1kaA2mJ9zMt16CvoUIOxlidlxEZt7BvhuaqTWnjwV9k88xQ9YXvnbLNybQ
 7Gxcu/2NFNkPcTt18p7v/AcfwdVNYARLEKVRXfDUIBVxPTrPTlbXToTH/zJuDeyL0IgdhckjQL1
 l1v98BnknboNOjvMG5hDw2QmeYAQO6WVl53Lo09wjXHhPeLK2PGLFxhAjbRiXY6bk844FXPYMZn
 ayAKrDAgcz9LvL7UYhrzQWcG/bwj0l9eTq37APpJmuuCA==
X-Envelope-To: linux-cifs@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 590d6d0c204c6b9c;
	Sat, 19 Dec 2026 06:35:06 +0000
X-Mizu-Trace-ID: 590d6d0c204c6b9c
X-Migadu-Flow: FLOW_OUT
From: ChenXiaoSong <chenxiaosong@chenxiaosong.com>
To: linkinjeon@kernel.org,
	tom@talpey.com,
	senozhatsky@chromium.org,
	chenxiaosong@chenxiaosong.com
Cc: linux-cifs@vger.kernel.org,
	ChenXiaoSong <chenxiaosong@kylinos.cn>
Subject: [RFC PATCH v2 09/17] smb/server: bound extended attribute replies by OutputBufferLength
Date: Sat, 19 Dec 2026 06:34:00 +0000
Message-ID: <20261219063408.660226-10-chenxiaosong@chenxiaosong.com>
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
  CREATE + QUERY_INFO + CLOSE  4,194,756   16,476     99.61%
  QUERY_INFO                   4,194,752   15,456     99.63%

Key Test Steps:

  # Server (/tmp/s_test exported as "test" by ksmbd)
  d=/tmp/s_test/ea-bench
  mkdir -p "$d"/{plain,attr}
  touch "$d"/{plain,attr}/f{0001..1999}
  setfattr -n user.bench -v abc "$d/attr" "$d"/attr/f{0001..1999}

  # Client (112,000 compound EA queries per batch)
  # FILE_FULL_EA_INFORMATION with a 15,380-byte output limit.
  opts=vers=3.1.1,username=root,actimeo=3600
  opts+=,nohandlecache,closetimeo=0
  out=$(mktemp /dev/shm/ea.XXXXXX)
  for mode in nounix posix; do
      mount -t cifs "//$server_ip/test" /mnt -o "$opts,$mode"
      cd /mnt/ea-bench
      time getfattr -R -d $(printf ' plain%.0s' {1..56}) > "$out"
      time getfattr -R -d $(printf ' attr%.0s' {1..14}) > "$out"
      cd /
      umount /mnt
  done
  rm "$out"

Test Results (two 4-vCPU VMs):

  Mount   Tree   Before (s)  After (s)  Reduction
  nounix  plain  34.583      14.709     57.47%
  posix   plain  37.386      15.401     58.80%
  nounix  attr   36.328      14.948     58.85%
  posix   attr   37.627      15.247     59.48%

Signed-off-by: ChenXiaoSong <chenxiaosong@kylinos.cn>
---
 fs/smb/server/smb2pdu.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
index 61d15fb07186..b383d62185fc 100644
--- a/fs/smb/server/smb2pdu.c
+++ b/fs/smb/server/smb2pdu.c
@@ -1059,10 +1059,10 @@ static size_t smb2_query_info_rsp_bound(const struct smb_version_values *vals,
 		/* POSIX info checks the output limit before copying the name. */
 		return hdr_len + min_t(size_t, SMB311_POSIX_QINFO_FIXED_SIZE + path_len,
 				       le32_to_cpu(req->OutputBufferLength));
+	case FILE_FULL_EA_INFORMATION:
 	case FILE_STREAM_INFORMATION:
 		return hdr_len + min(le32_to_cpu(req->OutputBufferLength),
 				     vals->max_trans_size);
-	case FILE_FULL_EA_INFORMATION:
 	case FILE_NORMALIZED_NAME_INFORMATION:
 		return 0;
 	default:
-- 
2.54.0

