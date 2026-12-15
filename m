Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797338636;
	b=3qGfZLWe/+NScjcGzUSfBqzo1kAtoZqagOxPJKx/lNID3OICF5mBWy4oAgWoB/GK7a3V
	 wZo2aB0YzywOuwRmWQ+dSq+FXWjsq/kla9aTMMr4lYLKSOWmFOkq7/qdTZs7h9yt1qZer
	 2HlnwEPqH/5nDjvsHBpIFiFAqi9NUkClNzKaFjzN3UVFn24deERQAjZ8YCHMte/RKyX9J
	 1bT5EJtx3SzE6tbDweQbCPq8V1QEPVtnCeM8RAVSXcB2qeXNGjetvfg/3U9jn1aUp2fQQ
	 2oI3aunI/erqsd3LE90TEb5QLLWlIuMkQmBsbgmJV4x3UH8wfN3VA3WpeEUebk4sIZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797338636;
	h=DMARC-Filter:X-UUID:X-CID-P-RULE:X-CID-O-INFO:X-CID-META:X-CID-BVR:
	 X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ksYCxm9ShEq2So4QI0Gi5zehLbRGzmImUSUwjpqnncA=;
	b=LtKtMVuaRVsj3dcnnXGLLIZSQr9ty3JJGJlv9FXIHnJ3WfKV7GDsU3QM5tbC7Vn0tJOo
	 r119OuqQ5+kNEIzQY+xy9bwqKd1ckt+hTXb/Av54Mo/bBxtSt95MlENzODCUThm5L2mzd
	 L4w3s+hH+JOf9jEzDG5jGfmSLEG5FWvhwFrI4pQ+XP53+w4XrnU1ujDFCBa1nFpEegLLh
	 NPBlOPTwyTENe62ultSu68CVVRWfJFxlQtqe08C+ca4kpJSKppFKPZKnfI29jSBUm2U3J
	 jWhZcouJ727RF9p9HSt0n7Iu0IJ4TcNL17r6/FAC0+7/7eCakmVdQ9qFZl0pgues4dA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBB58606A33B
	for <linux-cifs@vger.kernel.org>; Tue, 15 Dec 2026 12:43:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CBB58606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: 2dce8954f88511f19a56ed5b684f684d-20261215
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:77749205-4e5b-43a9-8bca-d7ab9bc5b2f5,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:7db8b62,CLOUDID:3dcd6d0dceb36f5ebdb785eaa9366856,BulkI
	D:nil,BulkQuantity:0,SF:81|82|102|865|898,TC:nil,Content:0|15|50|99,EDM:-3
	,IP:nil,URL:0,File:nil,RT:nil,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV
	:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 2dce8954f88511f19a56ed5b684f684d-20261215
X-User: tanze@kylinos.cn
Received: from desktop-od00ebi.localdomain [(10.44.16.150)] by mailgw.kylinos.cn
	(envelope-from <tanze@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 2106710462; Tue, 15 Dec 2026 20:43:50 +0800
From: Ze Tan <tanze@kylinos.cn>
To: Paulo Alcantara <pc@manguebit.org>,
	Namjae Jeon <linkinjeon@kernel.org>,
	Ralph Boehme <slow@samba.org>,
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	Ronnie Sahlberg <ronniesahlberg@gmail.com>,
	Shyam Prasad N <sprasad@microsoft.com>,
	Bharath SM <bharathsm@microsoft.com>,
	linux-cifs@vger.kernel.org,
	samba-technical@lists.samba.org,
	Ze Tan <tanze@kylinos.cn>
Subject: [RFC PATCH 11/29] ksmbd: fetch xattr data after a zero-length size probe
Date: Tue, 15 Dec 2026 20:43:07 +0800
Message-ID: <96c252adbe92e47a1d38fd43f67a97293e9f648d.1797337087.git.tanze@kylinos.cn>
X-Mailer: git-send-email 2.43.0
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

Pass a nonzero buffer length to the second getxattr call. A value that
grows from zero bytes must be copied or return an error.

In the backing directory, alternate between empty and nonempty
values while a POSIX client reads user.flip on the same file.

  $ touch ea-test
  $ for i in $(seq 1000); do
  >   setfattr -n user.flip -v "" ea-test
  >   setfattr -n user.flip -v abc ea-test
  > done

Successful reads should return either zero bytes or exactly abc.
A growth race may also cause the read to fail.

Signed-off-by: Ze Tan <tanze@kylinos.cn>
---
 fs/smb/server/vfs.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/fs/smb/server/vfs.c b/fs/smb/server/vfs.c
index a619d4349b09..eb9358082b92 100644
--- a/fs/smb/server/vfs.c
+++ b/fs/smb/server/vfs.c
@@ -975,7 +975,7 @@ ssize_t ksmbd_vfs_getxattr(const struct mnt_idmap *idmap,
 		return -ENOMEM;
 
 	xattr_len = vfs_getxattr(idmap, dentry, xattr_name,
-				 (void *)buf, xattr_len);
+				 buf, max_t(ssize_t, xattr_len, 1));
 	if (xattr_len > 0)
 		*xattr_buf = buf;
 	else
-- 
2.43.0

