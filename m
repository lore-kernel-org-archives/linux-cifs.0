Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798594197;
	b=LhUPdlYtptCpvRIVUkYiBCA0zGFVK1810rLzrZIryYpFd8z8m+3jFuqsZlxAUL9Ls8T4
	 262eNcy1mqgPgrATzwaaD3mR5HfjDu/fs712unrfqgZQADCHtga3Nktcmgz96KfTH6cBi
	 gHvWTocJdl11liTOFv1ZSf9V64BJGEnYBAodob1coZZBRATfYmJMESizCeYqRsRE2PpEY
	 Sa3WCtBeckbmCG9yTVNSeD01YR6yruX0twlhs9IFlM8g7RFh7G573lDsDzqpJWn/PKlUX
	 N8Ai+Wfl7ZZQDFQdySHx+LbbcfJ0Q+L3LoorntfxTRQU6MaJiNP2T0vrwr9vQg7U9+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798594197;
	h=DMARC-Filter:DKIM-Signature:X-Pm-Submission-Id:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=7nMe0GJR+Pr+R9OIpodurrJueQGZfQr4woY0/UmkAGo=;
	b=Ono04RM3foOGRZZDkoqlNTMR2ocsrIWYxlBW1ROMTfJAtTXD4dw0dQghZAEWCEppqcl5
	 GZFsw4gneWbPVCf703gS7BkvJXrWj8ViJSbejMaoDl35Z8O6oUjU4EVH/t9YB5a3P8Bn+
	 xK59BRDND3IEUMUO/QcAtNYuYDGx0CMymLwPHCKeoCrQrr3+KibcgDJbHh+owoPcWPPAV
	 FU5v2geQuKGPjsbfuNkEvjbH6gg77VGPTStD1W/9gdH0KlyJi9z4Q58OjTJQrwrl0TWk9
	 f3ohDAoHd+pdqCFqXZn1tHxIH04QvB8YYKe5TiWRdbRNBo1g0xgV6yAakIZkhbdOSwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=raidlab.org;
	spf=pass smtp.mailfrom=raidlab.org;
	dkim=pass header.d=raidlab.org header.i=@raidlab.org header.a=rsa-sha256 header.s=protonmail header.b=vNYx9t1C;
	arc=none smtp.remote-ip=185.70.43.170
Received: from mail-43170.protonmail.ch (mail-43170.protonmail.ch [185.70.43.170])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8083606A31F
	for <linux-cifs@vger.kernel.org>; Wed, 30 Dec 2026 01:29:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8083606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=raidlab.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=raidlab.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=raidlab.org header.i=@raidlab.org header.a=rsa-sha256 header.s=protonmail header.b=vNYx9t1C
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=raidlab.org;
	s=protonmail; t=1798594194; x=1798853394;
	bh=7nMe0GJR+Pr+R9OIpodurrJueQGZfQr4woY0/UmkAGo=;
	h=From:To:Cc:Subject:Date:Message-ID:From:To:Cc:Date:Subject:
	 Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=vNYx9t1CTF8WPa2gmBlVGIIRF1R3k9z8ckPaLBubXqTQ9HNCX4q+zC6U+fjv9NeCb
	 bpvxSGr687qQMF356ReKXDcnufMhAjQTrDl/LD/JzsneEFC6vr5JepX+9pxgQxxnmZ
	 qODLV49P3A9JfmC97jOpBSrgpKh4yD7A4RU14+j9I7aIxjjS5whW58doCT7bzBGP9l
	 3bheCEtK4XANKL5G7WUMKbS6PL/aj8eOAusCYIya1906Ts2GaCwbre1KpA9s3FIZhW
	 l/ghk1iYag7cQ9wWXCTpL+K26JK0EBfiRCBTV/JzCtazkjIFKxDJoRUC7WXwdQ4oXs
	 c9lsf7rUim3pA==
X-Pm-Submission-Id: 4jzXYp0QlLz2ScNH
From: Miroslav Cimerman <mc@raidlab.org>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>,
	"Christian Brauner (Microsoft)" <brauner@kernel.org>,
	Al Viro <viro@zeniv.linux.org.uk>,
	linux-cifs@vger.kernel.org
Subject: [PATCH] ksmbd: make write-through opens sync their writes again
Date: Wed, 30 Dec 2026 01:29:45 +0000
Message-ID: <20261230012945.2467333-1-mc@raidlab.org>
X-Mailer: git-send-email 2.53.0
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

If a client opens a file with FILE_WRITE_THROUGH, ksmbd sets O_SYNC in
f_flags. However, a write takes its flags from f_iocb_flags. This is a
copy of f_flags that is made at open time, before ksmbd sets O_SYNC.

So O_SYNC has no effect on writes. The client gets its answer when the
data is only in the page cache of the server, and the data is lost if
the server loses power. A Linux client hits this with O_DIRECT | O_SYNC,
or with O_SYNC alone if the share is mounted with cache=none.

Update f_iocb_flags too and take the missing f_lock as well.

Found with FuzzyRAID, a fault injection tester for RAID.

Fixes: 164f4064ca81 ("keep iocb_flags() result cached in struct file")
Cc: stable@vger.kernel.org
Signed-off-by: Miroslav Cimerman <mc@raidlab.org>
---
These writes now wait for the disk, so they are slower than before.

I used an LLM for help with the root cause analysis and the patch.

 fs/smb/server/vfs.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/fs/smb/server/vfs.c b/fs/smb/server/vfs.c
index bd2a63fecfa9..6c08d1282cb3 100644
--- a/fs/smb/server/vfs.c
+++ b/fs/smb/server/vfs.c
@@ -1051,7 +1051,10 @@ void ksmbd_vfs_set_fadvise(struct file *filp, __le32 option)
 		return;
 
 	if (option & FILE_WRITE_THROUGH_LE) {
+		spin_lock(&filp->f_lock);
 		filp->f_flags |= O_SYNC;
+		filp->f_iocb_flags = iocb_flags(filp);
+		spin_unlock(&filp->f_lock);
 	} else if (option & FILE_SEQUENTIAL_ONLY_LE) {
 		filp->f_ra.ra_pages = inode_to_bdi(mapping->host)->ra_pages * 2;
 		spin_lock(&filp->f_lock);

base-commit: 820e66be606cc8416c34a3a945315b27f2d06958
-- 
2.53.0

