Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.149
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798647324;
	b=lyF3g7ZcPHARyAbVVFC6aK/n1GKewLA/ryvzVJqAI3Sng54eEUaRrEcAnjnewD7+eiZ9
	 skgAMk2AJI3hNcn9kNmvJehY89eK9vRJ/gbf2gjIUV/mPaukDZaRq+jSFi8PWB4pQn0/Q
	 2R7318+0MMYISzGL9Q2D2L21C01oTtIpmS2q+sNGCoDccdVwnRHy8TFLfWvbOZCnhZRIh
	 tQ6TTIIxkTQavErYW0TEoxCqMcMr4R0aboqSNKJKWHEbgd8638T6ynhx4cOV8bDjiAY1b
	 Fy9YvS3epnxnF562DPgdF2KgwNkcpQthwoAjTGo0cX2Lz8YsJLygw2/J9myjdh4vB+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798647324;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qw0v7hZFPRuDrgNG64TJaWGcBXyTRCu+/RAYjEpfUl0=;
	b=MR5HbxaPNpykcJ8hip9Ad0/yz5eoHZlAywWo7H2T2RbvLO2Oh44nh2Zys8xN9S8ou7zA
	 zWWsLBxiq/xYGrKVubf7NKWoEUktJBa2qmZRcP8fFN5TvvmiVe3EGcWvi21JLhea/NrVK
	 FKp2iVYbycUWuc4n0O+vwNLxWapwcAU6GyB3fccnhhUqklOz9KVyekr+Vp4uoE0QeM6+F
	 99YKg2c7PfjpevNAgSPHpIr7t+jVkQGWlvRBV3I0ddS+BYQj7O1/XHUQu7OGlS+Zqnf3Q
	 7KQOcuPU4bklrKtbuwi4EVNAo31slDrFlSiKGZn6WZ+YvNg++1QtRChHipCjXrtuabA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fastmail.org;
	spf=pass smtp.mailfrom=fastmail.org;
	dkim=pass header.d=fastmail.org header.i=@fastmail.org header.a=rsa-sha256 header.s=fm1 header.b=C8NEB2kc;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=IrG02+sa;
	arc=none smtp.remote-ip=103.168.172.149
Received: from fout-a6-smtp.messagingengine.com (fout-a6-smtp.messagingengine.com [103.168.172.149])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9711606A31F
	for <linux-cifs@vger.kernel.org>; Wed, 30 Dec 2026 16:15:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9711606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fastmail.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fastmail.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fastmail.org header.i=@fastmail.org header.a=rsa-sha256 header.s=fm1 header.b=C8NEB2kc;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=IrG02+sa
Received: from phl-compute-10.internal (phl-compute-10.internal [10.202.2.50])
	by mailfout.phl.internal (Postfix) with ESMTP id F3C5EEC0472
	for <linux-cifs@vger.kernel.org>; Wed, 30 Dec 2026 11:15:22 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-10.internal (MEProxy); Wed, 30 Dec 2026 11:15:22 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fastmail.org; h=
	cc:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:message-id:mime-version:reply-to:subject:subject:to
	:to; s=fm1; t=1798647322; x=1798733722; bh=qw0v7hZFPRuDrgNG64TJa
	WGcBXyTRCu+/RAYjEpfUl0=; b=C8NEB2kcEcIRculrnfe2JzkkctAROyYpZu6mg
	OZYlDhFm2sYAaDtKtRo179TGKVFQ0mWyLFoYh0arhe8SKSeo5CsTnYcaF42omACm
	Ec4rFHYuK66SWUfgeXLbM/0P6up+17kCA5ltzAtEERZF5gVCnEEI/i8cL2aBWu3d
	lCgE9TREHnnEwRZ2/wrZ/tM7jmpIR1JeGNJ2WKWttYOj7WM7EF7BcjV1UKV4n39u
	dYhRpVlzpkzIDYoGTJLgotW4bYUzr2iyg1iKx6InL5AedmRE5wI/PRrqbw/et6LC
	ktjrFwUHyqmAehnk5diMWcKF8xmORnOsRq/Whs75ABSpnLN1A==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:message-id:mime-version:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1798647322; x=1798733722; bh=qw0v7hZFPRuDrgNG64TJaWGcBXyTRCu+/RA
	YjEpfUl0=; b=IrG02+sasA9rNrDKQkehhJAg0NQZxgbhVMPXOzGZEofXXQlG8ol
	vlniXXaxxr2WP0TgJZp2miKCABy2zeBD93BNAiv/6cmXxIu3rwMLW2q5Y41utAGp
	fqre23Ax+VGMbAFSMloAQNtkNU9O80lOtOLHpVfKQquoTqkRUJbGQmh5yw0ncwk2
	dM0BQVAngM4EkWYmU8E+QFVJNaco1FhIb+hkmMDomyXZuP8C8zUjzlLdaUuNsGr8
	i0QwK1c7dadatnsLR/TAJwIcCqFnym7d5a+5KI0Wiq6XVl2URvj3oPdE1MNe5CrC
	I++6BkQrFGqPve4l3oPHRGYMJQQUN3bEPGw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=fastmail.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1798647322; d=fastmail.org;
	mf=PGljYkBmYXN0bWFpbC5vcmc+;
	rt=PGxpbnV4LWNpZnNAdmdlci5rZXJuZWwub3JnPg==;
	s=fm1:rsa-sha256:uwl4xIgF0pOYldOfPVSVXEass7T7Z3I7g7JVsNBcxLlZOqC
	Y1IKZjcpriArvXeTILgDVMbmgTjUdJf0Z1jWLFhY2sJ1XIgPAaMAK9zLeES+D35W
	+ggaMgDdOxSdRwi4l5ziH/Gs1hGzPOX7yY4e7t2WBBIjn3Eh8WIduquxJ4oF9Opr
	iYMEpBzCk8EuHYEPy8A9wr8EcOmsoT/3LLUGOmgo591lT/YwuZwWr9rq1MGIlNsA
	EocyX+85YQzDWcfCuBUNqQu2FV619yDXQdI6OB/JVDUW5AwPXjzCcwjQ79qmPd3J
	czAI2JMG4yHA+NJ5iZOF5Y7RCWBdkr7XS2j2pug==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=9;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	message-id,mime-version,subject,to;
Message-Instance: m=1; h=sha256:ovxlJnavHDNFfQ0E7iW9vWZfXmCSE6QiFlfTpCXqaQc=:OgvtWJBivxN8nPy8WHyC+jDXCS0HUfcY0d+SDR/r0Kw=;
X-ME-Sender: <xms:GS41a7iCXxkF2y_reeGiwveRgY3o9XzbARuuu5hhECI2xaAitBlKgw>
    <xme:GS41a4tmaz0KO_cUuyAGdmE9nO56PBoyFQGVvJT7uxKoQBT9BLwRcHOjhkW-Sve3_
    SWDybhGzjaIWXyOiUWp5KcQUDD0L48-TTt-o49dRhkJTycWehLnHw6M>
X-ME-Received: <xmr:GS41a5RftP5Ifh9D25tQ0DXRVArYCR61RRWoVLuy6TolQRjovyPJ9ilizkGFALZU>
X-ME-Proxy-Cause: dmFkZTEknIHnuYPB1Eu4a4+JVYXxfqeYwXnnHw2f0RQu9ZEhnCdH+4st/x2pxKgGEEiyoO
    lbm3xWG5kWKlaHjaZaBX/l5QNjnN8/J3Tcyx1+Vcd8pfrHC1D/bG2++MiDuYtkOXPzwD+u
    fxT6kS/QmIWHl+wVzbFs9+tR3/hb6X6yat9+fJrcRScPAsHxLXoKCz7y6InXPjbmcrbVPm
    4+vDzcY2rVVC8xmNbnyQm1UnEOPjHfllkr+xHp4SLru1qvQ6CdgEKP4nSKwWpgyvhUSLe6
    C9qgMB4Qs9/PKJDudoUlhAicLyK8RTwMNc3cQV7D0tB4m5fsZGBs8UyxNxVHwgxdxvNKT/
    L/K9L9VbD1g4uD/BCZTScR5TKAR9JdEDnCgQiW3muh2vILvpeJfu7c4DXr8S5Ml3W2OEWb
    ftRiCZn9UFIOULZJSQHSe/iFiDWJGV7PiSLlh2x9dVH/VGQDUmJn3RHApU6B0US/Y59BMA
    ts5RcJwYmjFpUWwL/N1oImsAg/5cpWNCwAcGkzELWD1kJT17f3AgR9Mq/5W2EXerjtZ4RV
    AHj6NoAhmC4f8gafvuuOyhhk8F21IpjEmUaB/diFePyBoSlbJdti5/sOCcbNxp2MQxbPZL
    iUOo14bQyoXzeoGDCyJkaT2hKxcQhhnduHVUNOLoAGTJGJeyk5v15TTJ78wg
X-ME-Proxy: <xmx:GS41a80JaUdgxVeqYJPu5iYPgP3psoQGypVuVjcx6CAsPowxfvrFRQ>
    <xmx:GS41a-u1XQn5qTSi5KcQR6t1oYR0Q_Re5H5Yno0jaHpQV1ryPPXg2g>
    <xmx:GS41ayiSZDtLRfxCWRR1DrOIFz6IOWPbpA-F3pWOTAGRKlZDe8YCnA>
    <xmx:GS41a__ojqVxL0g7GG35aulg-DrKu2i1Y2pQw6IKo0Hkwd-6BVkJcw>
    <xmx:Gi41aylu7EzcJUiI-_VQa0KXP0NL27_IDHGihFTFVKwMQtvDBo8l-OQ4>
Feedback-ID: ib53e4b78:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 30 Dec 2026 11:15:20 -0500 (EST)
From: Ian Bridges <icb@fastmail.org>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>,
	linux-cifs@vger.kernel.org,
	Ian Bridges <icb@fastmail.org>,
	stable@vger.kernel.org
Subject: [PATCH] ksmbd: honour write-through for a named stream
Date: Wed, 30 Dec 2026 10:15:08 -0600
Message-ID: <20261230161508.774554-1-icb@fastmail.org>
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

A write to a named stream ignores SMB2_WRITEFLAG_WRITE_THROUGH. The data
can be lost in a crash after the client was told that it is on the disk.

A stream is stored in an xattr, so its data is part of the metadata of the
file. Sync that, but not the data of the file itself, which the client did
not write. If the sync fails, so does the write. Directories of file
systems that have no fsync for them are not synced.

Fixes: f44158485826 ("cifsd: add file operations")
Cc: stable@vger.kernel.org
Signed-off-by: Ian Bridges <icb@fastmail.org>
---
 fs/smb/server/vfs.c | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/fs/smb/server/vfs.c b/fs/smb/server/vfs.c
index b700bc6d6ee..b99c62526d2 100644
--- a/fs/smb/server/vfs.c
+++ b/fs/smb/server/vfs.c
@@ -583,8 +583,19 @@ int ksmbd_vfs_write(struct ksmbd_work *work, struct ksmbd_file *fp,
 
 	if (ksmbd_stream_fd(fp)) {
 		err = ksmbd_vfs_stream_write(fp, buf, pos, count);
-		if (!err)
-			*written = count;
+		if (err)
+			goto out;
+		*written = count;
+		/*
+		 * The stream is part of the metadata, do not wait for all data
+		 * of the file. Some file systems have no fsync for a directory.
+		 */
+		if (sync && filp->f_op->fsync) {
+			err = vfs_fsync_range(filp, 0, 0, 0);
+			if (err < 0)
+				pr_err("fsync failed for filename = %pD, err = %d\n",
+				       filp, err);
+		}
 		goto out;
 	}
 

base-commit: 34b91770e8859bfec71f2363fba7af4b71728a2f
-- 
2.47.3

