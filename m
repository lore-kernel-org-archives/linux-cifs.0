Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.192
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797396089;
	b=B+z6Q4QSwCV6rCZlPynYKwnB3P9dYECjDizwnRl8/WsjPkwdHldMW5rcHZN+BXvpYYCj
	 QEucS1KjvpkTmEUE2pZpT199dBdIJccadlsFTXQ5mTWVgFJS2EUgrYL576UPzZ1A7LiKt
	 Is1NymtIhDHgh7q0QQGSu2tLAj40RuaLjv++tiN6H4vFiKGjHbAxWraOQBXlDjroPxDSP
	 BTtXZ/PvITbHTMjQ6ZyOiVeZ1e+ccE3rMr/3IDvOhKiQm20popfEhyOHApuyC0pFV1u/n
	 NY2r2vq9Og49ndrYGNuXGL+1uk+Yyhc9RBJ+L6KY/D10XOCCZEhcnbLQuA9Fsr7LZJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797396089;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=RdygD97m0eTlnPdvYDZ/YJ4jDPXgQpC8XxtKhKlfrPc=;
	b=oD80XeRiimX5s0ulRZWZO/1tus+s63k0BwvWS8afMxRPcWyqCEoERxcMA6VmTR8JI9wZ
	 Uul/w/T+RzVujjyrKUr45R7EdlHep4MvMoRqveIcqWmgsqC9PV3eGdXt+9hv8aSlQ/9w5
	 TKNtYvTHPMzmiKBdGcMZblX3h+G22E7vPYUSydZQTmuqWP4r2Bzl93E27EViHBshqy+S6
	 Vq4AFVPgw9l6ZvU3e+p4p0TV8BIikVVA5qb9FL38ap2nNPQ/OI6h4GuCQN/Av0I0mk04M
	 5cC9QYkdwb6DmxgVYbL+t/O5w4foYSn7JmM9QHLO7/76aMVTQPGZcG4MFuoY6KlvbWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=hPgTHAY5;
	arc=none smtp.remote-ip=91.218.175.192
Received: from mta0.migadu.com (out-192.mta0.migadu.com [91.218.175.192])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2186606A31D
	for <linux-cifs@vger.kernel.org>; Wed, 16 Dec 2026 04:41:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2186606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=hPgTHAY5
X-Envelope-To: linux-cifs@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=CvcsGatF6QJfvHezf4ZFU4GRFAs47FvvMPJGCxVMHOQ=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797396086; v=1; x=1798000886;
 b=hPgTHAY5Rj89XIxz8FXyaTlBoJaLTrpYaraHSF25op6kUa8JvePIbT4i5AXQDqAkCyjRrr2h
 16oZtXAH2kCcT102YKeOZMFEenHjboMI5lq6oHbY5CfuAT2gZBh+bxYJ28mIG5wWe7mAWO6HgDH
 wf/J6dygVwEgQQoSZnH8Y5Us=
X-Envelope-To: linux-cifs@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 816456dd3327ecc8;
	Wed, 16 Dec 2026 04:41:26 +0000
X-Mizu-Trace-ID: 816456dd3327ecc8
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
Subject: [RFC PATCH RESEND 12/29] ksmbd: restrict credentials for EA queries
Date: Wed, 16 Dec 2026 04:40:17 +0000
Message-ID: <2885ca37d98567bdb62bcdd7b1616c57acbbb029.1797337087.git.tanze@kylinos.cn>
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
Message-ID: <20261216044017.Tju59t8NS34fLzs4jBwfDeC-CPicu7G8mtDXVQaEeEs@z>

From: Ze Tan <tanze@kylinos.cn>

Apply the SMB user credential restrictions used for EA updates to
query and enumeration as well.

In the backing directory, as root, prepare a world-readable file.

  $ touch ea-test
  $ chmod 644 ea-test
  $ setfattr -n trusted.review -v hidden ea-test

With the full series, use local root and a non-root SMB account
on a POSIX v2 mount. Expect getfattr -m - ea-test to omit
trusted.review and getfattr -n trusted.review ea-test to fail.

Signed-off-by: Ze Tan <tanze@kylinos.cn>
---
 fs/smb/server/smb2pdu.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
index 22e71b77bf4d..973d225f8083 100644
--- a/fs/smb/server/smb2pdu.c
+++ b/fs/smb/server/smb2pdu.c
@@ -7512,6 +7512,7 @@ static int smb2_get_ea(struct ksmbd_work *work, struct ksmbd_file *fp,
 		       struct smb2_query_info_req *req,
 		       struct smb2_query_info_rsp *rsp, void *rsp_org)
 {
+	const struct cred *saved __free(ksmbd_ea_creds) = NULL;
 	struct smb2_ea_info *eainfo, *prev_eainfo;
 	char *name, *ptr, *xattr_list = NULL, *buf;
 	int rc, name_len, value_len, xattr_list_len, idx;
@@ -7555,6 +7556,10 @@ static int smb2_get_ea(struct ksmbd_work *work, struct ksmbd_file *fp,
 	if (buf_free_len < 0)
 		return -EINVAL;
 
+	saved = ksmbd_ea_override_creds();
+	if (IS_ERR(saved))
+		return PTR_ERR(saved);
+
 	rc = ksmbd_vfs_listxattr(path->dentry, &xattr_list);
 	if (rc < 0) {
 		rsp->hdr.Status = STATUS_INVALID_HANDLE;
-- 
2.43.0

