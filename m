Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.238
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797662132;
	b=2+2qETS0i+35uwgl4Jd+tHs53b3pjjfJWCWYeyowgkH4aslB8RIoysfN1aJJ1fMWMQaU
	 KHq2Of6cT2HEQFALh2wntL80xzKjd2wYcPG2yqWRm121jvBNSoy0AmFQzJ8bw51DKjaSn
	 mF4u9ekS/LYLH+bPUfDngO6IfS5rQDL9GIH0GhBC5jluWSYSXQxySyC0ZRyQByGUf1Ndz
	 2IugEWMyq9bm+2by2gqnGiAkCj2rxx7fdBA/cW1hqg3xsrjIKW71VFaK9yS+UC9DKkN6J
	 A/A6bqTxd98BZrgahhartl2qttnpdlF19iZ1ObpXSsyKSH53DKT4ewGRrddxntn+/pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797662132;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=HDdsVbb7yjmQdUeXVcsCV155xnWLq8pFsrwt81LW8Fw=;
	b=iVMbEAAzF9z3MgIi3imFXMjX35O8oLqITp+Z7RTHlaoX82LrdWYZqIScSXuyCOqsiNUz
	 IaCa+6aPwhIF2x/Q1izNCUUMcmlFUNbKe4q+bIsKAY0cDKQCfUB8ELiqR5KzNBqgWvwGT
	 vHTdieXsHslr7Q42AeAUDemIjlqH2UEuqXmY7LMyI+xV3i3Kt8c7XXdGx2x+UDhT3fJUR
	 ex+4jjQdFcflVQtQh7m66WVhuid5FndtF0G2pvfGYjdKZF/q6FXHOocR2/t9WOXT+EHMU
	 QZjcMmBs3NuiI4PQzbG8nSaYENC630SG/MNZVL8HTn7opQK7OX8F2Z/rVbyEG40l68Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chenxiaosong.com;
	spf=pass smtp.mailfrom=chenxiaosong.com;
	dkim=pass header.d=chenxiaosong.com header.i=@chenxiaosong.com header.a=rsa-sha256 header.s=key1 header.b=moZEoswg;
	arc=none smtp.remote-ip=95.215.58.238
Received: from mta1.migadu.com (out-238.mta1.migadu.com [95.215.58.238])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84620606A32D
	for <linux-cifs@vger.kernel.org>; Sat, 19 Dec 2026 06:35:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84620606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chenxiaosong.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chenxiaosong.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=chenxiaosong.com header.i=@chenxiaosong.com header.a=rsa-sha256 header.s=key1 header.b=moZEoswg
X-Envelope-To: linux-cifs@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=xoOkDv9Y2XiWgF9qR5oFXiXqdxaITixutbX0oQbe6XY=;
 c=simple/simple; d=chenxiaosong.com;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797662129; v=1; x=1798266929;
 b=moZEoswgBhmOOh9Gag/h7j9u0hi8FmGed6YtmW8+89iYqdhCk87kLyret1w0s+uNMQtDEBdx
 ZvC/M7b7XZVlLWsABz/cAFFNv9QQf2OiEoPSo61GhoTjbc8vfOwWAyBBEaUzmxfR791t02olE96
 Vvy7vx+fgO/nChZEGxKxdv4ZX9rDt9Th5/0yx5mFj/WUD2bI8Dg7H1SsSchkPuMbqd6UZaAIEzK
 3TG/sR4F5XTA3HF2NfCN5UUjbMaajTGIBaAZNakjtoGpJoZOmfEOGgSE7RB3AY/fgf4VUqRevSz
 nL3y8jxBYvy+Zv5OMw2P6dM5PxoqpP4OMit5u0OmexfOg==
X-Envelope-To: linux-cifs@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 29f7406a877ff73c;
	Sat, 19 Dec 2026 06:35:29 +0000
X-Mizu-Trace-ID: 29f7406a877ff73c
X-Migadu-Flow: FLOW_OUT
From: ChenXiaoSong <chenxiaosong@chenxiaosong.com>
To: linkinjeon@kernel.org,
	tom@talpey.com,
	senozhatsky@chromium.org,
	chenxiaosong@chenxiaosong.com
Cc: linux-cifs@vger.kernel.org,
	ChenXiaoSong <chenxiaosong@kylinos.cn>
Subject: [RFC PATCH v2 13/17] smb/server: bound compound replies for security queries
Date: Sat, 19 Dec 2026 06:34:04 +0000
Message-ID: <20261219063408.660226-14-chenxiaosong@chenxiaosong.com>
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
  CREATE + QUERY_INFO + CLOSE  4,194,756   17,476     99.58%
  CREATE + QUERY_INFO          4,194,756   1,020      99.98%

Key Test Steps:

  # Server (/tmp/s_test exported as "test" by ksmbd)
  f=/tmp/s_test/sba
  head -c 4096 /dev/zero | tr '\0' A | dd of="$f" conv=excl,fsync

  # Client (CPU 1, time CREATE + QUERY_INFO + CLOSE)
  opts=vers=3.1.1,username=root,actimeo=3600
  opts+=,nohandlecache,closetimeo=0,nosharesock
  for mode in nounix posix; do
      mount -t cifs "//$server_ip/test" /mnt -o "$opts,$mode"
      # 155,000 owner, group and DACL queries
      C program: int fd = open("/mnt/sba", O_RDONLY);
                 req.q.info_type = 3;
                 req.q.additional_information = 7;
                 req.q.input_buffer_length = 16384; /* per call */
                 ioctl(fd, CIFS_QUERY_INFO, &req);
      umount /mnt
  done

Test Results (two 4-vCPU VMs):

  Mount   Before (s)  After (s)  Reduction
  nounix  45.722      15.413     66.29%
  posix   46.936      14.903     68.25%

Signed-off-by: ChenXiaoSong <chenxiaosong@kylinos.cn>
---
 fs/smb/server/smb2pdu.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
index 641e51d57417..143491fa377f 100644
--- a/fs/smb/server/smb2pdu.c
+++ b/fs/smb/server/smb2pdu.c
@@ -1045,6 +1045,18 @@ static size_t smb2_query_info_rsp_bound(const struct smb_version_values *vals,
 	size_t path_len = PATH_MAX * sizeof(__le16);
 	size_t min_payload = MAX_CIFS_SMALL_BUFFER_SIZE - sizeof(__be32);
 
+	if (req->InfoType == SMB2_O_INFO_SECURITY) {
+		size_t sd_len = sizeof(struct smb_ntsd) + 2 * sizeof(struct smb_sid);
+
+		/* Only a following header needs to skip the separate descriptor iov. */
+		if (!req->hdr.NextCommand)
+			return min_payload;
+		/* build_sec_desc() can add a DACL but never a SACL. */
+		if (le32_to_cpu(req->AdditionalInformation) & DACL_SECINFO)
+			sd_len += U16_MAX;
+		return hdr_len + min_t(size_t, sd_len, le32_to_cpu(req->OutputBufferLength));
+	}
+
 	if (req->InfoType == SMB2_O_INFO_FILESYSTEM) {
 		switch (req->FileInfoClass) {
 		case FS_ATTRIBUTE_INFORMATION:
-- 
2.54.0

