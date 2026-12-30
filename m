Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.149
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798648396;
	b=hLb4r3xBqM3oL3uPkNKboEwAh7qphWRQ9Q09MRenY6i4JN24zDDMu9yk9EV936/XhYle
	 hnVAJEQuQ1LGr+hvrNcKLCVFhTCafDqpOz9TChqtmIupLpPw5PQEiLz3us7NOTxKYfAI4
	 lbaoabulsNPsQ47UdKV9TSBpaxFQIJDq/VtXe6sdDL0BUcyyuRbg/vYq1fqtHK2Dgqtcw
	 FBqaNLCoNlQ3vmeV3V5zTcvA4tqRK9v5zY0epscvhbSwvgEWhPvzXWLuzTSVo2GPvbeBt
	 7dV/J1kgaazQFYPil/lCBP8m8znsylUcZex3HFkln/ZTWIDAUjxY5lDACa3ZshB3Abg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798648396;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=epICsy9A8kwCe5P6rxxreuWoUxk0kNJjGr9zm+jtnb0=;
	b=YxZs42+xFQGXWqAHKjZaDy8JwBedHl3D5Wxe8Lq1mnWfrGq9H8jcqlr6U4QWZYa2pcZW
	 0lxspEdfd01xgKxKC44CCnWq4zBmDAsEmvZ+Nq+xtQ7IE2grfhB+VsZ0ijCDGU5m9idw7
	 93AdjB9L4i61Q93MQWF7j4wWTC3kIXBIGXSrU38OdQEPlNVDxGw5m9tpS1+DrhFaKWqC5
	 ST9ysWZJ7PNQYycaAom+fOm/y14bDq30+XMW4ixjobcvmXT1+aabzUAYVpbN7qgnlTWaK
	 NEXns/CRF9Fm51Kp7qzlM4X4ZMAXd5/m3PTDIW+M+Uoi46cnbmeoO9aoQNrKrQJxMBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fastmail.org;
	spf=pass smtp.mailfrom=fastmail.org;
	dkim=pass header.d=fastmail.org header.i=@fastmail.org header.a=rsa-sha256 header.s=fm1 header.b="j/tGC8gR";
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=QeUpWn+5;
	arc=none smtp.remote-ip=103.168.172.149
Received: from fout-a6-smtp.messagingengine.com (fout-a6-smtp.messagingengine.com [103.168.172.149])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BAF9606ACB3
	for <linux-cifs@vger.kernel.org>; Wed, 30 Dec 2026 16:33:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2BAF9606ACB3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fastmail.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fastmail.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fastmail.org header.i=@fastmail.org header.a=rsa-sha256 header.s=fm1 header.b=j/tGC8gR;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=QeUpWn+5
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfout.phl.internal (Postfix) with ESMTP id 57611EC048F
	for <linux-cifs@vger.kernel.org>; Wed, 30 Dec 2026 11:33:15 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-02.internal (MEProxy); Wed, 30 Dec 2026 11:33:15 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fastmail.org; h=
	cc:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:message-id:mime-version:reply-to:subject:subject:to
	:to; s=fm1; t=1798648395; x=1798734795; bh=epICsy9A8kwCe5P6rxxre
	uWoUxk0kNJjGr9zm+jtnb0=; b=j/tGC8gRGLrIeRpwOmas+74t+4g+3/jqB5OCG
	4k4CrwTfAQEzqXsUulteeQpghYlt21rpDLfAfHlVAwfEX90zbtBkFcA8OSHzVhfl
	fd0P309VLefRTFYgfC4y9VFU7BeP6sP+Aab8u7vcwX9QFQr2nPk+HUCo1fCwCCjg
	A2LNKO8wzD6eP18Iz6bCi/47J7DIHq5BIP+U/n7h5gG1sOKLccjEaKcAOttxjbwk
	LuO18zO1bZW+H3+58iNkMctRH1sKnXVqaxpHNsDKQ3vfK24/zpyhLus+vdlkBWL9
	Yzj9hBJkknElRpwhaDrWUL421hUPE0Li03LWZ5ObAnivF9P1g==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:message-id:mime-version:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1798648395; x=1798734795; bh=epICsy9A8kwCe5P6rxxreuWoUxk0kNJjGr9
	zm+jtnb0=; b=QeUpWn+5UkuS3iUxxeE0MALvxZqCrmb10NdCCKMRCIchKEmIGYh
	XBBsfRgdICvhu88SkseZ51MSA4yWMQpuVyMS2f1xilwwNQxwzPHkqOLr5XPBZFwT
	CUR+Jmu6O2KN4YE2IrKW2SAG+tcgsHMyBDt296fqJOfGZQ3G8Tc/u2FhnUNr7C8O
	v+2uXt0Vu5heHXAJ8jerkoX5n6jOfl3yWzuebTBQAsCS5xWSkoY5dfGnCEWm8Oxn
	euxzF1grqQOWJcZXnLz/tT7lo/3qWDjoBzoCXVT9XL3v7tBfZ3VTPDNRMEP4ng/E
	7VD0gWlKHNfyZJoprbCyW/tWrJC/KQRJGdA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=fastmail.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1798648395; d=fastmail.org;
	mf=PGljYkBmYXN0bWFpbC5vcmc+;
	rt=PGxpbnV4LWNpZnNAdmdlci5rZXJuZWwub3JnPg==;
	s=fm1:rsa-sha256:I2+7rKQXXHvUn1v+CKSNfw6Jw6QSBs0HuBmDIHUKJ/+grE2
	3NGBn/jgzKXEpIg1TseOybfhcEKQz8sL01X+OGQKmh+8udGJ0zrpO7ATaBmczYil
	02eDK37KzIuxfaUlPH1iaN7ta6/lMnN8noRhZ+rv7oTY9++dlFteebBfj/5pWbuJ
	7i106Qq+XRI2mSCKK+UCxAKN8qPDHRiOP4ZpxhsJlAKjyn3q0t5iPdMZLXEKQXrn
	ma+9+wqtAlfmZZHEO/nZ8FwrhEYTqACGeSCUD/eF3O1UlCXKOtMrawjzVxVF2ElC
	uB5gqyafyiomBdloRoLJ7MyUZ2B5yyK+Fc+7+Nw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=9;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	message-id,mime-version,subject,to;
Message-Instance: m=1; h=sha256:qZZV506GcYzPBPdptbCOsQjj+OFj4HEzNdpslyrz7OA=:4Q38hLJDifZHcTlyYJhqnuW9h2NeQSv/1Grn/eAYnV0=;
X-ME-Sender: <xms:SzI1a3PB-vaLYeTVer56bRz-abxn8i1hXLK8KIHBq1GDht1fB-DRfg>
    <xme:SzI1ayoeRREI_vkSCuj7IASK8gyyaFf_MSW5hUOpHBfj-2kHh9T0ve0RN8re6u19H
    5ZaItZWByCv4tQLXMpb3ABt5VH6qzpaC4kwZNzOjZg34ICe2m4WbGJK>
X-ME-Received: <xmr:SzI1a0do9PXVAikyUuKZUqUsbP7zofIZWpoEyOp-ZKcO2yXVR8vDJ8aCKRtLGWZh>
X-ME-Proxy-Cause: dmFkZTFuS3xl+3yxM8hl62zY8wE1Ww3JCFhV8Te6kBLtMC5OfD+bPh8ozk8bmy3aRE79Ha
    Eq2WOy0Lrq+O9qlLtsC1oPFYbxMd4UZYR418R6FyvpJr5TdyD5zGNL2CxNGpb4KNIkhDiq
    M6R4ljBUVgrZ+J6C6TVdvINgU6mRg7gi8uAAjfoaBPg1oLOa3kwngYBcJiiCYinWmbjyWX
    M/yBjkERh4M8muIwagJCbW0eFkH7o/Ygp9YfUfHKXiqTSZq6I50CrCM80pGmRPu1xS2grF
    VmSDQOReQvDcRBBb8UgAxel6IV3mAeyU4H06Q5ChtqHdLBJWpY1kD0+/3V7d+xw+P9/MTs
    fliNrbBb3RC+jE5wNqDfoyX2jlfvHkyd1fs30PPKFgvec9y3qw3SVQ079Q/fVdAwCX+wPQ
    u+b0Y+v0xOQMf8XqHLWa+ehBdmUFj53Cld2g5urzHDRdEZfTNvEFkrE+qml0aFtBf3+Rjv
    vOz54/01yXcps4/o/VSgly8SPtdAH7sWl3ODSicQhf/KxZUZdecDuFUnZXYCKnXfqypatP
    IxMu1YJ7kee/gabIGKO6DC2dNu41HOUrvqD5MgsH9vRAe1dFk/GH/bmCemMpa++Y6y53ke
    wrOui2rMwhQVsEdldufvzNVtXLfoEaW5hgDOULqZgCs7cfDnmnPBGcFPqWYg
X-ME-Proxy: <xmx:SzI1awSQgVT_vOXZLGj1PoQkVFkzTu7u6bOxifTggzGF02HmgltVvg>
    <xmx:SzI1a1ZFGBKU6RbeoMqlKD3FbAig2MqnY1cD32tbsztkVj-ZuhB2Gw>
    <xmx:SzI1a7fEUZCGSNzVbtIDK-uwf53EjvOQsu-xhJG0HCxvK4JTt60RmQ>
    <xmx:SzI1a-LpzYdA4yaoPKfRSsu7EEVRp5IXg5dzX7aVrPHlBzy8Yly2FA>
    <xmx:SzI1a8iTeWwXwL8q84sXsx6X0vxXlNaFmBxtdiDP1EJga4WxLNZ2rY8s>
Feedback-ID: ib53e4b78:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 30 Dec 2026 11:33:14 -0500 (EST)
From: Ian Bridges <icb@fastmail.org>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>,
	linux-cifs@vger.kernel.org,
	Ian Bridges <icb@fastmail.org>,
	stable@vger.kernel.org
Subject: [PATCH] ksmbd: do not extend a named stream by a write of no data
Date: Wed, 30 Dec 2026 10:32:55 -0600
Message-ID: <20261230163255.780967-1-icb@fastmail.org>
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

An SMB2 WRITE can have a length of 0. For a named stream,
ksmbd_vfs_stream_write() does not treat this as a special case. It reads
the stream, extends it to the end of the write if that is beyond the end of
the stream, and stores the result. The end of a write of no data is its
offset, so such a write at offset 50 turns a stream of 10 bytes into one of
50 bytes, with zeroes at the end. If the file system cannot store an xattr
of that size, the write fails with STATUS_DISK_FULL.

According to MS-FSA 2.1.5.4, a write of no data succeeds before the size of
the stream is changed. This applies to the data of the file and to its
named streams alike. ksmbd already does this for the data of the file.

Return after the stream has been read if there is nothing to write. A write
to a stream that no longer exists still fails, and the current position is
still set to the offset of the write, as for a file.

Fixes: f44158485826 ("cifsd: add file operations")
Cc: stable@vger.kernel.org
Signed-off-by: Ian Bridges <icb@fastmail.org>
---
 fs/smb/server/vfs.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/fs/smb/server/vfs.c b/fs/smb/server/vfs.c
index b700bc6d6ee..0c7f6dafce6 100644
--- a/fs/smb/server/vfs.c
+++ b/fs/smb/server/vfs.c
@@ -457,6 +457,10 @@ static int ksmbd_vfs_stream_write(struct ksmbd_file *fp, char *buf, loff_t *pos,
 		err = v_len;
 		goto out_revert;
 	}
+	/* As for a file, a write of no data does not extend the stream */
+	if (!count)
+		goto out_revert;
+
 	/* Preserve the tail of an existing stream on an in-place write. */
 	size = max_t(size_t, v_len, write_end);
 

base-commit: 34b91770e8859bfec71f2363fba7af4b71728a2f
-- 
2.47.3

