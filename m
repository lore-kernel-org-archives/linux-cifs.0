Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.147
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798650209;
	b=1CGyVbTTMHlpKJZ1xfcVJMBjjNecEM5bwnKsxxwr0AF8rxyC7P0a45kjd8K87GtfaMQE
	 th04i85kCKaAaIUnwGnc/faXudNhwWNjbE3/RaJoM7X3snAGsl5CHOmRw2x9bQN4fGpMG
	 Rzsri6qncxDLcp2jyegQ66D2EmtJWfDQIKMmjmE3hwLtHZ3elHcYIgSZHEK+u5fT6nMKj
	 y3meR6lZRYCiy6LE1Nh+2IXo4lPd9C1WRRNgBpdkijF0J9eLkLyM7ng4BANX26iYR0pvq
	 AWgkSa6ug2eRVEbmZZDihi8J6GMHE6dH+JNSMPtcpq2j5Qf/UnJpzEDk6WWJHCLkpYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798650209;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=otor9PxCUotggE4We5fPvbsFvIogOdpLnkUStlbNRZo=;
	b=P7C4uJd1SQBk6VbGLfXYA/49EA6/m5Lopbl1MGakB7ylBchTdjxzXNk0aZI4R6H5Gr/K
	 dCgTZaa7kYtZUjI1W3inD1uqAw5yIK716wvXrdRrEbcE2FjWZp/s0qG4UcO0bKnOTYCRM
	 0UmxrUWkzLveqYJ2CxhVeWEFeZ7exGyB+ek4fr6m3gOwvvATHeKkemGfjih4uibk6/O2r
	 3kFiU5WzLC+gOtK1da04+l7uTut9896odyssJPDbDSpOrg9SuZ16fmuVEj2JrxwXbercK
	 JdX9zctzaCz7pof2yCkwqu3o+No6GZUF7E9DPe2jYRIW9vIsBlju0lqIvEgstExB1KA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fastmail.org;
	spf=pass smtp.mailfrom=fastmail.org;
	dkim=pass header.d=fastmail.org header.i=@fastmail.org header.a=rsa-sha256 header.s=fm1 header.b=X1OmivWr;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=14jhrfYn;
	arc=none smtp.remote-ip=103.168.172.147
Received: from fout-a4-smtp.messagingengine.com (fout-a4-smtp.messagingengine.com [103.168.172.147])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EA3B606A31F
	for <linux-cifs@vger.kernel.org>; Wed, 30 Dec 2026 17:03:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4EA3B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fastmail.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fastmail.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fastmail.org header.i=@fastmail.org header.a=rsa-sha256 header.s=fm1 header.b=X1OmivWr;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=14jhrfYn
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
	by mailfout.phl.internal (Postfix) with ESMTP id 77B73EC03F6
	for <linux-cifs@vger.kernel.org>; Wed, 30 Dec 2026 12:03:27 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-05.internal (MEProxy); Wed, 30 Dec 2026 12:03:28 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fastmail.org; h=
	cc:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:message-id:mime-version:reply-to:subject:subject:to
	:to; s=fm1; t=1798650207; x=1798736607; bh=otor9PxCUotggE4We5fPv
	bsFvIogOdpLnkUStlbNRZo=; b=X1OmivWrIUJ0gtnwJ/MGEit+PvYn7eCLMzyhN
	JPDyh7H/WLI+zWajV6YU4Lv70OcwSMP0tUEAcD2Gmk/Fcfd91eQnU3mMbr8UOwY5
	AleZz+yjJY3tMurvgHZY2hEahbHQeAYh+y1OYwmJUTMo05LDAG9xvFhBmsE+3u19
	helDiRuore7ajCYx9+CBa+/AvWI0rOtRshEtGY9zH/T3IJfKJ67aMPtzT8s9iEWF
	2N1wkKUXS6Xbl/4WFFdQx8Du9IeYcMbfRRO/KY2VHfYW7RWAmpcTS60Eo3nFJylX
	M+XcU6srFZ+HFeQes33r8PFD1o95l1iCF/xBThvcwAS4MUIog==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:message-id:mime-version:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1798650207; x=1798736607; bh=otor9PxCUotggE4We5fPvbsFvIogOdpLnkU
	StlbNRZo=; b=14jhrfYnpDstcInXUtX03tDtVr99sDWTFCqwC6OJuKkgdVDX4Fb
	NTN8FCHqPB8iOIMQUmfbVoe+AESySXWR80Sj2L3auDFYqt8bYdlPXpql1l81YDzI
	IVDfVLHkUrva0x+fnONVTOkktCgmoY0b7ymcvjnRjeTkPBhzL33Fm6/VbQ8gXiE2
	2U1xzffdctIV23P1iNKkxW7dUIvq2McHf2XvDaxJTQTLfqMip0OGHSUkXHZFgvFt
	LGwUGhDh9nvHDfTtRwYErxDj5UCHVwXP3NMiw49bX0NzlF+Sf8wU0ZCy7xXwPScJ
	WSrq6CwJMSh7t7ZdcvMIJIiCgZDN//H9uRw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=fastmail.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1798650207; d=fastmail.org;
	mf=PGljYkBmYXN0bWFpbC5vcmc+;
	rt=PGxpbnV4LWNpZnNAdmdlci5rZXJuZWwub3JnPg==;
	s=fm1:rsa-sha256:nXd1AZmWrLRTQdvcNTllqQS5Zz4DAlyMzrL2U1lgcbc8A04
	3zzxIEvMu19XJizYn+WVhqYK7QtjNZwDMjrNSjp0lOohQKjs9IEOkRPoRPB51sgJ
	KsePsgF8sT+o0ye1mTRwniC6Gb/A9ePcL9LGdEefE330zPafwO4vgUFpTDqKEPAp
	H/2eFegncBUjGmnnt+Ot7BMy7LPI1LYvob1dKFVxLPPKYL75V0YrtnrSqYXGXEYM
	GoZSoDjP2HArUxok7bDmEtaQPbyoRfJAXZrxKMQLWqWpsOS1CPaWSSDq8fqIHL9V
	+kxWst3F4EYAk+4ivJTio9OrT7XmRmm/4U8fxdg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=9;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	message-id,mime-version,subject,to;
Message-Instance: m=1; h=sha256:kcjBUPQJGIh/vJehpdB4IoaUB0RIHmZAfgkcTTtvzX4=:ZeS0c3wcSQMR0dNDAZtGTm9L+JZiRuAdGvKMoqDC3kA=;
X-ME-Sender: <xms:Xzk1a5JbXod3RC5kV43NJ0wPDCLC-Fl9OL7iM6CHbEf_-FjDkUz7dA>
    <xme:Xzk1a12Xuf7j8xjZcbfz-XGghbwkRuR090LUZQlSu0i-M_iR3sfVNbgS4r2FLTCHT
    MPYyq1tUGm9p9jF-GUSAx9kASc9YP8Tn3dfwCg6Tbr4TIbGjCPZlaaO>
X-ME-Received: <xmr:Xzk1a_7Uc6pd032BON3Fu9q8o6S67bfYM_DTcyoX_CzaN59hGP206gjg94yT0121>
X-ME-Proxy-Cause: dmFkZTERYzqNzLWuMDS+hi4mEC3a4ISWFB5+iq13cBxQwo2nIRAlOG1P1k6O9huoVmN4rT
    ug2KY3NZm/O/M4SavQJsSPjgeIT8gdAWL7nQGx8UJUqkmDrrSzddfj1qnJmMgMDD+Q36aR
    mNtyXM05krbvSXIyd83vsOKh+8rlB5hQ5fJtAxaa002dmGSJyHh9PxX5ADFX9R1K4ij1HV
    nQuIOsdJ4Y/ANxRNkPv+WfSlnxkSUTJ1v89OOBsl08f7QEnStkZynzVVOJ8hFHx/EmtmVA
    db+j1zTcHrH6U2tq2M+e/GYmvsPArWSgkG124pq3qNEDXoqerLS+wpesLVhWSnQ6So+FHw
    44m4L+XEp0y9NHzVCPVZ3Du4L6QKde79Z3UmM6MewBOND84gT7m5umgQPMyIpy+3cd/OO/
    5EPQUEm/KFtoyulg5RKArcEE5cWA/I41q4AK6WrD9madfVx4a4ujCDEgRO8134HRbvQlzf
    9wc8blTpkvjG/TPxGm7n9sxiQIb6YobwnmAhQgwGDkBAlB3K+ZaM4B4NFQl1fGBZYI2G7L
    4j1V3TsnBZBPZf/kVS5ZX5laYjH/Ts/HDPyFudU0Rhb9P0DaO1Ftfl08P6kqtxMG05QFfU
    1pCr/pidw7EyvvaX5jEnjvIKT7x7RF4sq2nmt/EbnB9b/6KcoNMaWT9gU4Cg
X-ME-Proxy: <xmx:Xzk1a-9DI5XFDJMykTshgPBlu_mufVxFri1WQwdX4ciWYnTJN2Lhow>
    <xmx:Xzk1a2UCO4Weff_DjRkgRQQqtC6qHbSbFuRIYh08zzYS4O3Srnlj4g>
    <xmx:Xzk1axq-yxesKPb4CvTkgaqZKBHcn6wGAbqO8exS19egs2grnB2ZzQ>
    <xmx:Xzk1awkLEI78TupmX91P5vW38EBf9bv-NZz-BCCKeFcpCI_4OyUwMQ>
    <xmx:Xzk1a_vi8Oyb7w0kpiHfdXT6dK9HXkhO6GWcQ1A-adzOly628yHg9MpX>
Feedback-ID: ib53e4b78:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 30 Dec 2026 12:03:26 -0500 (EST)
From: Ian Bridges <icb@fastmail.org>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>,
	linux-cifs@vger.kernel.org,
	Ian Bridges <icb@fastmail.org>,
	stable@vger.kernel.org
Subject: [PATCH] ksmbd: fix the position after a read of a named stream
Date: Wed, 30 Dec 2026 11:03:17 -0600
Message-ID: <20261230170317.787647-1-icb@fastmail.org>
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

ksmbd keeps the current position of a handle to a named stream in
fp->stream.pos. A client can query it as CurrentByteOffset, with
FilePositionInformation or FileAllInformation.

ksmbd_vfs_stream_read() sets the position to the size of the stream,
whatever part of it was read. After a read of the first 4 bytes of a stream
of 10 bytes, the client gets 10 as the position instead of 4.

The position has to be the offset after the last byte that was read
(MS-FSA 2.1.5.3). Set it to that, as ksmbd_vfs_read() already does for the
data of the file.

Fixes: 4ea0bb8aaedf ("ksmbd: handle set/get info file for streamed file")
Cc: stable@vger.kernel.org
Signed-off-by: Ian Bridges <icb@fastmail.org>
---
 fs/smb/server/vfs.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/fs/smb/server/vfs.c b/fs/smb/server/vfs.c
index b700bc6d6ee..9fd89bda91d 100644
--- a/fs/smb/server/vfs.c
+++ b/fs/smb/server/vfs.c
@@ -313,7 +313,7 @@ static int ksmbd_vfs_stream_read(struct ksmbd_file *fp, char *buf, loff_t *pos,
 
 	if (v_len - *pos < count)
 		count = v_len - *pos;
-	fp->stream.pos = v_len;
+	fp->stream.pos = *pos + count;
 
 	memcpy(buf, &stream_buf[*pos], count);
 

base-commit: 34b91770e8859bfec71f2363fba7af4b71728a2f
-- 
2.47.3

