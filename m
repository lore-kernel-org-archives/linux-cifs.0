Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.187
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797396086;
	b=hQtd1+gbzgbuKTWvBipgKBM8tESa99TYaahmOMRl/6T5F6AQbvooTYHFja38stvlLTyW
	 PGeTRfHQRxg0nHIKPredWTLE/sKevVlGhWBSDhJ2Q2Iy4T/NnRBPfCyAsFOxEVIewagfV
	 JaxzTlOtrY2bSqSp171XtzOHsTNNuTurOcgifP39J1OhAZP4izHtt3JzhZGcZyKbt99Pu
	 aG0fK9a+T8KzIYQRgzaYFlR8hz4wTemYLg11VJaOwVpj5pJmTv+0qIY+kp96FRrKTq1AO
	 Tp8x3G1wlLT+JMq5I1YEOCjP156MN3C24wuehJZTrh84hDAvK4Ti5JyaMzDwvT1GV1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797396086;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=oUd7HZMJ+yFnq7UW6h6HrnPpXGTvfbnSbwKG4xfey8E=;
	b=Z1YTPgtGtXPW8zpfQDkya5UFP+Ch2Mw01uFGohS9UHb0tqUnuu9y3Ctx3Uk/rEyfqntd
	 OyXzF8ICUhEnCh648m2WXHPwgaXPbVes9nnKPHPkD0qLZ/9HKCADB0cJq3YOE95uiLJWj
	 TKnJ+NFSqpsyS/W3eRVh6+njZeYJRWiOxdu4K8AhVtvp96xP39akcgCmETpHnWbWR3yih
	 OIhCmegQ8bSEMv5lB/nqPpGp+/Bk23ff12NQLdt7pI1l52Ok3jsvj+5x80XxtcfginMmi
	 lakacEu5oSKni6m6agMV7bzJdhH3JCdcxR83HJCS1MeAOTx37tYIzxinwD1lF+jSYUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=V7JXy1eL;
	arc=none smtp.remote-ip=91.218.175.187
Received: from mta0.migadu.com (out-187.mta0.migadu.com [91.218.175.187])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DA4B606A31D
	for <linux-cifs@vger.kernel.org>; Wed, 16 Dec 2026 04:41:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9DA4B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=V7JXy1eL
X-Envelope-To: linux-cifs@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=j6iZIRmVl0ccYMDD6DyanbpF0IHCibMtw0OE4THZdoc=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797396083; v=1; x=1798000883;
 b=V7JXy1eLUTAHFQ0LG7Jlz6QZPm9HV9HmKn51nvF9Kk47PM4/gcgc1ItVFVgVsykhKD3jj4K5
 oD5GKxZMXzkKwjC9FzleMD4yjaMgu1hNMTutar0WbrXR1mMnYEFqtgt+TyQzZ5A/hF6zVr3oyEL
 LnGmbTNqFyKdaTd/IVE/2dXc=
X-Envelope-To: linux-cifs@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 955e4e3dbe04b973;
	Wed, 16 Dec 2026 04:41:23 +0000
X-Mizu-Trace-ID: 955e4e3dbe04b973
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
Subject: [RFC PATCH RESEND 11/29] ksmbd: fetch xattr data after a zero-length size probe
Date: Wed, 16 Dec 2026 04:40:16 +0000
Message-ID: <96c252adbe92e47a1d38fd43f67a97293e9f648d.1797337087.git.tanze@kylinos.cn>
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
Message-ID: <20261216044016.zwEMjke07KF6rNMNCO8Zj_-XQST20l-b11VknfYkvk8@z>

From: Ze Tan <tanze@kylinos.cn>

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

