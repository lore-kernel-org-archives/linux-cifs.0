Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.149
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798646610;
	b=Cx0dmGx5Ulpz4InnKCvNJ+u3Tcqndufljqy5fuCUhW3j9uNLeFF5+fjjb2jezILAagoQ
	 D9aCvNOEB2h00CeRENUwlpMxPKMEtzXprvqeyL7dHA5HKArXleIC36FpHkkJJZ0YKwE6I
	 3VMpocNGcA+cMDd3QFJR/Vc17DMkXQ0el13mDh3eArSGqqIlT9c2CX4mua1zb2ZxeCdtk
	 hagf4A6BLYO3IcVz2zeHHDDC2sLov45fBLrlLRVcH9xVuRWlV6oEdEm6gxLTma7fdygon
	 Ia2y6xqxGV0GG3vv5RyegJFB4Gu9JzqQKiPuPkApayupZne/9mNn41GLQkDJNJGcreQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798646610;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=vETh82sKX8xjttN8HDMuE1oWZvQk0LenOUTVqNOBSmo=;
	b=scLEbW8+j/0+2foFffsrP2yaXiJpNR9ea2EGYVCeZMg6I7awqrml3ghRZBCfHCavvphY
	 HtL+BnMWvJogyMgMDJTBvlIEA5o/h3ocaRlxa/IB7r0hwETWNA8scJVM/VI3yFHAdoL7h
	 gDHq6e5FgKbRXIADivEP1Wd113FsYhMx7n6VT74T5K9ZAMX80dcFX424e8fntGrC8QnUD
	 W4kqqmnUFxnj6opKXZARsbI8THiCnC5sRrOTeue6cID4cFWWS1C0dmnNWBuw/SY9mLHh5
	 +Gp+V8MTX3OdLPrJdEJhN9oGDSOdgw3ytvzqs+Ht2ukH9TDbvyjjo2/yCvvEgUswocw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fastmail.org;
	spf=pass smtp.mailfrom=fastmail.org;
	dkim=pass header.d=fastmail.org header.i=@fastmail.org header.a=rsa-sha256 header.s=fm1 header.b=rTPOl+6B;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=dqruK0JL;
	arc=none smtp.remote-ip=103.168.172.149
Received: from fout-a6-smtp.messagingengine.com (fout-a6-smtp.messagingengine.com [103.168.172.149])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6B9C606A31F
	for <linux-cifs@vger.kernel.org>; Wed, 30 Dec 2026 16:03:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6B9C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fastmail.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fastmail.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fastmail.org header.i=@fastmail.org header.a=rsa-sha256 header.s=fm1 header.b=rTPOl+6B;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=dqruK0JL
Received: from phl-compute-09.internal (phl-compute-09.internal [10.202.2.49])
	by mailfout.phl.internal (Postfix) with ESMTP id 0269DEC040C
	for <linux-cifs@vger.kernel.org>; Wed, 30 Dec 2026 11:03:27 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-09.internal (MEProxy); Wed, 30 Dec 2026 11:03:29 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fastmail.org; h=
	cc:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:message-id:mime-version:reply-to:subject:subject:to
	:to; s=fm1; t=1798646607; x=1798733007; bh=vETh82sKX8xjttN8HDMuE
	1oWZvQk0LenOUTVqNOBSmo=; b=rTPOl+6B5aWkjxlWFsbqHOKYGD4dlOFAbNRvM
	I+FlyZ46HhgWJ2HZNyrC8Hx2bqKNXGUN1BAo7IGvaPgzxqxo5TENm9BS19Y3mU/E
	F+wD2HhCvIjH+j/qcdLSKhjGj0rsi6hdv8UGGzrHqHVFfSyFnrThRnmvp2VSMyMi
	prFobg68Y5mL182lm3tVs+2IECbTqAWIfEbpaVmd4oyJN+PoA5Hk4b9kCowm/b1J
	jcKGpLfmajiEJkpX5c2ezvMQLj/ysmNc3qYsHi52o+eHJvAsesFmRJDoIHF4oty9
	FGW5NcrVoIy+to7etjTXgUuSStEsS9ErIy55Xp9yWj1HeSqog==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:message-id:mime-version:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1798646607; x=1798733007; bh=vETh82sKX8xjttN8HDMuE1oWZvQk0LenOUT
	VqNOBSmo=; b=dqruK0JLmrszEvEdjPg8+YgPce5OKVyRKyXlFCTjB+GTCyyClTo
	mv8NVDO4c9fK94ZcDkKJeYWl+mJCQ7JKGDq45kgESzb04gF3AtbbiUyyMNTXci5/
	J8Yc+ybMBqb0/jh8e8+Svvv9uMOtxcCEhoYNsn1KRbrWXJ/BKzk3Rl5fbOOm6EC4
	d6gKJ//NtB9Lm4pr8S47PsHdWEdgdSiAFIRLH7rPv/KbJyj3BmEM8ZSRptELPLVA
	Dsz6+lUaFhPgiMXjbBju6qoc8Y/XHZ8uBYiRVbrYSF1+LLP/OOL5v2bU//H1v5f5
	Urp5f5J3hau61IA2yRDvzL3bYbDwJzh2xDQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=fastmail.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1798646607; d=fastmail.org;
	mf=PGljYkBmYXN0bWFpbC5vcmc+;
	rt=PGxpbnV4LWNpZnNAdmdlci5rZXJuZWwub3JnPg==;
	s=fm1:rsa-sha256:unZnARBMrcJpT4+/Rsew2pDVElIsA2EdwOqA94xIb3nmgcC
	jb+r2P06jxgtJBkTNUADpdowdoskIIysAsBqW8g0AP2FjEK5uJ3fHtWIjR6GEz/R
	a7+yk6o9+ch+xhq31g6vbHYcKavLkL264dFl1YeR6ttcryZRdn/sSHYlR/od4k/f
	cvG2Ng4p9aXVZQ5TNUP0ieS7A6TBlzKZotHLBg66A9NbjxmlY0TTpMoioe3UFsV9
	k1bNzDN9nwldKQsq4wUDwN0kwhQS0ZAA3k1g78szHJ/Teo1cLsRY2QPagg/Fc0qa
	/U4uk8aWnlmyIh8jw7UfNGFKVk5+CnxL+/ovBmg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=9;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	message-id,mime-version,subject,to;
Message-Instance: m=1; h=sha256:V4VwsKVtz/nA38OujxUkO1/z8hBtvMyNoQxEynHcf3c=:I4ipCQzk2/yr4CUzHZcwUDCG5MERgGzpdsNky+dSyFY=;
X-ME-Sender: <xms:Tis1a1JPYkoSaLjEYDQh50D9lewdRM8OtJacSci_QCeTC7Dii4-EPQ>
    <xme:Tis1ax3gZsnhMJF_FKNyMQU2jiaMAlBaazFfyB35nVGXSHi3fDbxrxOqb580TRWCS
    48z1oGvy1VwtC5vqNVgW_VSFG0CRkg4U6fVKgDkzoe6D1Sv38Xyco1A>
X-ME-Received: <xmr:Tis1a75OmDaNIZLcaVkoM8w2QApRIEkMGXWmozXvsZDGmK_uIwHTXF2PSBYX9fL6>
X-ME-Proxy-Cause: dmFkZTE/41HQdmmDpW/peKO45ybmKgk/zFrmJ1+MguSvj4qMV1IzPIfe7wjCby1pOlcVUT
    PwK3BC2IMvtYRSPFeyRQCjiUrGu/MgwYIX3swlRDJLrZ395ZJdZJ3khRBdpHRhQBvLt+Rf
    QVCKCraUytzazTrS1LZvAGMjIp6/OmPQYaEKKKWqLoCVSmNh7W8I7HMgkSTo/7U9DG++r4
    X/8MTiw9N6cdRia+TTgZegvBu2yC8SWq2IZXTTYDJ6t61JkW3QvQ8t1HHEinnY+6J2Dbw0
    qVpRWsEA9EGsPs9/K+b/vYfWQkXvNRktlEZq0Jr8Xsip+Ry86wX/EKXyrHerc4dO3Te7h/
    ozk9juCfL5qe6/mEdGh5MP9QdTP25pSvyYKVOW96KxESjgvdjP13WxnYFqQz6awhC04mkY
    gnDYRnb2yx8XC+cw7D0PEDNXa5/Bfg9E4ySpjyav8eHkeYmG4wYx5SV3N9ceVO9ZIdYg/I
    8CbYyQSU1ti6YAMI/TBfodynkRLVfH7ZBd9GOhbDpwH/gNrG/zRoOONn1qbzC59oaI+Jqo
    a6ychE/3IPBf1SxMqveeUFB4nsAc1k0RTdB+vCN41RaGjFlEGVyyiuAHWJnFc0M73yeB8S
    Tasa1pnvIFzb+OS5oevgqE0si7CXPdr3D2eRrDXnsHW9qwsalaV5Bd1RhIIg
X-ME-Proxy: <xmx:Tis1a6-aDcPdOZcEaC58klZxZw5NUixgatjXZPVJYOHDlB8u1AnYBA>
    <xmx:Tis1ayVy8hQTIfFJ6jYvmpwq2borvnNl-T5Mc24l6UYrlVZot8FJCw>
    <xmx:Tis1a9rSTJw_4uxsETJEELZhNlDPM46pcpUZcBpSv2a4koLBHnTMrQ>
    <xmx:Tis1a8lgqpLfSdHSHh0EJkkZUwWEUgZjhpMyZA2FIRgywH666CfRZA>
    <xmx:Tys1a7urC48fhswDUkj_oq3B2DAFWrWBeYfirIidXtLNuPgP6U4z09bW>
Feedback-ID: ib53e4b78:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 30 Dec 2026 11:03:25 -0500 (EST)
From: Ian Bridges <icb@fastmail.org>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>,
	linux-cifs@vger.kernel.org,
	Ian Bridges <icb@fastmail.org>,
	stable@vger.kernel.org
Subject: [PATCH] ksmbd: do not use the length of an xattr that was not read
Date: Wed, 30 Dec 2026 10:03:06 -0600
Message-ID: <20261230160306.733316-1-icb@fastmail.org>
X-Mailer: git-send-email 2.47.3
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

ksmbd_vfs_getxattr() gets the length of an xattr, allocates a buffer, and
reads the xattr with that length as the size of the buffer. If the xattr
is empty, the size is 0. For some file systems, such as btrfs and XFS, this
asks for the length only. If the xattr has changed between the two calls,
the function returns the new length together with a buffer of one byte that
was never written to.

The callers trust the length and access memory past the end of the buffer:

  BUG: KASAN: slab-out-of-bounds in ksmbd_vfs_write+0x6a1/0xb30
  Write of size 14 at addr ffff888001a74e80 by task kworker/0:2/68
  Call Trace:
   __asan_memcpy+0x3c/0x60
   ksmbd_vfs_write+0x6a1/0xb30
   smb2_write+0xc94/0x1b50

Return early if the xattr is empty, as nfsd_getxattr() does. There is
nothing to read then, and the size of the second call is never 0.

Fixes: f44158485826 ("cifsd: add file operations")
Cc: stable@vger.kernel.org
Signed-off-by: Ian Bridges <icb@fastmail.org>
---
 fs/smb/server/vfs.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/fs/smb/server/vfs.c b/fs/smb/server/vfs.c
index b700bc6d6ee..8f8d15ee6fe 100644
--- a/fs/smb/server/vfs.c
+++ b/fs/smb/server/vfs.c
@@ -1005,7 +1005,7 @@ ssize_t ksmbd_vfs_getxattr(const struct mnt_idmap *idmap,
 
 	*xattr_buf = NULL;
 	xattr_len = ksmbd_vfs_xattr_len(idmap, dentry, xattr_name);
-	if (xattr_len < 0)
+	if (xattr_len <= 0)
 		return xattr_len;
 
 	buf = kmalloc(xattr_len + 1, KSMBD_DEFAULT_GFP);

base-commit: 34b91770e8859bfec71f2363fba7af4b71728a2f
-- 
2.47.3

