Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795996537;
	b=jkmr3/eVTdjFTW30vj69kfoiF/WSH/eTEYjdkz1rveH32XltPySr/T4147+qXJF6Bvrs
	 CfpKpQxOgJmf8HhHDrtKQiFeM3fWaorNzyAcYtRQmhYghlLU4FSAso8buSDB8bAmmmkeQ
	 Ljv5OaaUZb3M5xg//+N1JI5BcC5u8NT/0ewMSwUZvxHedQrssgIhup5J20LZRa8huwlSW
	 QG8w9owNtcMKZ+DDoDlIYkMrfUHdCuhB0crO7gCR1mz9tard/Jy2amaf6hMnNvuRbPcSI
	 RhlBed0MzzqWhUQQpDj2Nk7ZzUhJRnSUtg51u6Ke4nogkcq4dkU1PAcBPEG0iqmXl2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795996537;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ISLJQKn0MMcUxQEf8tvfsJrz3mJNkVBBxOhLeMoaLVk=;
	b=O34qJm0U4UjnR7Jpaxct88g+/ewgsmd50gR9kxDnkL6eAPhvm8RE3EkxauAunoS6MAAK
	 lr6NgaInxBxq3SDfgO8Oc9i/POFZfg45tJejmcr4GMosCooX9HXysKQLnRKirgLK76N7a
	 JXjc6y34MFOzmqPWJkyMx7N3DWS4oQHxxw9hCs1LAvjAeaHdPJBXeyPXnuBYFxIOf43Rt
	 lfpN7BoY6K4jbvNkzqJRkWQUS88X5O+DD9I1raX7lwHJOLnQ3f1b2FQw6cMfox1/WIVYg
	 bF0uENKW5TNMNyIllAdF4WqvF43rpJE4JNQGu3dm5qlZoMfZLjryLlfQDIM7+FX5MAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="m/4xJPbr";
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7B97606A31C
	for <linux-cifs@vger.kernel.org>; Sun, 29 Nov 2026 23:55:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7B97606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m/4xJPbr
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bb5b8ef642so82042495e9.1
        for <linux-cifs@vger.kernel.org>; Sun, 29 Nov 2026 15:55:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795996535; x=1796601335; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ISLJQKn0MMcUxQEf8tvfsJrz3mJNkVBBxOhLeMoaLVk=;
        b=m/4xJPbrJVMhZn61IVD284lcQdJsiv8GJG5Ud+KXznihyiat9ckReX/88pYyXvplC7
         0Q3rz50OcLVEfxPhbSvvUy206VwoDCexp3hw1PmVpt/5h99bPQg2uju4fmpWmg18tZFX
         Zbk07HPSwB1OTQWQ4sxgO2cfXEzBiiNsxZCd0c37uWG5b3TScZQ5SZHzPp0rOGWXVtJo
         f7Z+/JjHZO5jIH5hgPnet6PRSwbMNSrqyvHf+ppXP15LdbCiQdLBORsMsvHkqOSGOwDZ
         xLE+M0ktPruBcmvLLUYpOCPiAOBVCt0MGY/mR2YYHFeYGWoB7JMD5eVsQWe7533v80K0
         AXxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795996535; x=1796601335;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ISLJQKn0MMcUxQEf8tvfsJrz3mJNkVBBxOhLeMoaLVk=;
        b=0cDIUSYxMMK/tTMQiI9wCUKQieHAqDXL5udcNMkjIdssNyatX7YxYh1YlkcJOvLWlG
         Tq72Wq1Ci545P+99kQrmj6bcwPOQvYbiFe4MwrNSCeBJWU6Exn3I0G6uyMhFWVoF2SEW
         A6m9OOFS2PS1ENzlxpfzB7Dr4c5nwqVusDIXztBykGRqeFWIVg2oqpS21Q/bfA2iQfJv
         ZM+14QOAE8Twg12ocYxj/fdMWyDqruEupyW11IohmhbQa2Hamuvjbukh5zjQKOtOcV5E
         r0q3lDRNrYpTaXGKrwedpMDgSaZ4b4B3r1E7VYA2GmCK5epwyLRzfEyydCY4j7jDNR7I
         E3dA==
X-Forwarded-Encrypted: i=1; AL+hErHLb0kVYpq3Ev/wSbyDSVwrLae+6rYW6lq2ciStmgXogYR6GcLo7P/SEygGfILZNaMZLb0jJJM+ppW1@vger.kernel.org
X-Gm-Message-State: APuU4Z8St1gMETFpoku3hpMh5CnfCwjV7XIrAk8Yfh87+hupPlU/XRpR
	/h6lf2UO1NgMcYa/fWGSrQ0KzWyQrq/WTcIwtprnrsUeDqhdaK4ALkrr
X-Gm-Gg: AZFdTZct/kSFfjvU5t5NM1HWjiOartpgeMR/KlQe+qj09VsXxbYPVn1YxeM/OcpCBnK
	+gRWr72fUwsT5qGjeu/Xd/sWBM8FbbvQg76bQl0JTMLy7S9hOeeNYDpfztZppK699gxW1N/Sn6Z
	y8gxbT9hWdji2LrKiuRPVLwQM5fnnMjVRE+B9NWAusQKShVRT1HKHsZENasoJTZd0QIKOwQ0Zbn
	OeaVZZMmMF9+t8xkwMxewrg5jkijqmU/8cTPgEJFOmxl65/X8STjOXoWoz/pCO5K/87tnbwaVGb
	psVem6W4jSYLFARO8PLcm8ytR3jGwjvz0SGQXRH6JelXqoT8iVgawq6RKpTmRx27j6fozKeCVd/
	1M3LQMc0gha/IlPhn5PrHcmq2J8N7E4c1pd1PQxyMJ/cia+fDBEffpE9DX6I1jKAa6ynPVKcDwh
	Jq8/QwIECaowni8lLeN6Swf1GpOsnV0UaQK9YfslurpS71H8ZKwBPbZe8vtjzP018JgU+U6F7yz
	7uKdoIZgE1dabtPPmiO5uWWplLboKtH2wGGyNF8rTuedju5bKCYJF6ZXfSdBjOEDFSedxwKmcx6
	DzWIK2+cF4HK0fXTp5oUjiEo0PJFGBAOpvQDT7cdya9aAg==
X-Received: by 2002:a05:600c:1911:b0:4ba:38a9:85e3 with SMTP id 5b1f17b1804b1-4bb8880eecbmr667866475e9.12.1795996534872;
        Sun, 29 Nov 2026 15:55:34 -0800 (PST)
Received: from infinity ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6bb989eesm60560110f8f.50.2026.11.29.15.55.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 15:55:34 -0800 (PST)
From: koraynilay <koray.fra@gmail.com>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>,
	linux-cifs@vger.kernel.org,
	koraynilay <koray.fra@gmail.com>
Subject: [PATCH v2] ksmbd: zero out file_kattr fa in __ksmbd_vfs_set_compression()
Date: Mon, 30 Nov 2026 00:55:24 +0100
Message-ID: <20261129235524.676744-1-koray.fra@gmail.com>
X-Mailer: git-send-email 2.56.0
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

Initialize struct file_kattr fa to 0 to avoid possible stack garbage
leaking into the vfs fileattr functions and helpers.

Set flags_valid hint for vfs_fileattr_get() for FUSE, matching the other
functions in the file.

Avoid passing stale data from the previous vfs_fileattr_get() to
vfs_fileattr_set() by clearing fa before filling it again.

Fixes: 7eeb7b6772f0 ("smb/server: implement FSCTL_SET_COMPRESSION ioctl handler")
Signed-off-by: koraynilay <koray.fra@gmail.com>
---
v2 changes:
- add flags_valid hint for FUSE (reported by Sashiko[2]);
- memset(0) fa before filling it again to avoid stale data going into
  the next vfs_fileattr_set() (reported by Sashiko[2]).

Small fix to avoid future problems, found while making v4 of [1].

Thanks,
koraynilay

[1]: https://lore.kernel.org/all/DN7CO169EDVY.1EYSF07L5VNGK@gmail.com/T/#t
[2]: https://sashiko.dev/#/patchset/20261129225553.652160-1-koray.fra%40gmail.com

 fs/smb/server/vfs.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/fs/smb/server/vfs.c b/fs/smb/server/vfs.c
index 5b0722fe7788..35d449ee3dae 100644
--- a/fs/smb/server/vfs.c
+++ b/fs/smb/server/vfs.c
@@ -2475,7 +2475,7 @@ static int __ksmbd_vfs_set_compression(struct ksmbd_work *work,
 				       bool check_access)
 {
 	const struct cred *saved_cred = NULL;
-	struct file_kattr fa;
+	struct file_kattr fa = { .flags_valid = true }; /* hint only */
 	struct dentry *dentry = fp->filp->f_path.dentry;
 	const struct mnt_idmap *idmap = file_mnt_idmap(fp->filp);
 	u32 flags;
@@ -2511,6 +2511,7 @@ static int __ksmbd_vfs_set_compression(struct ksmbd_work *work,
 	}
 
 	if (flags != fa.flags) {
+		memset(&fa, 0, sizeof(fa));
 		fileattr_fill_flags(&fa, flags);
 		rc = mnt_want_write_file(fp->filp);
 		if (rc)

base-commit: 2f4a906351a0fc7fd2e69cd47856bf30ca9b8233
-- 
2.56.0

