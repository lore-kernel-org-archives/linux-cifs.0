Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.159
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798649554;
	b=vNrjDgzVb3hrrNOpnsLWMXryOdWc7TYu9SF4Y//ZmVa/2mTzqVViMHa+ZukhuRwLAkiQ
	 yFJldcq2P40mhU/9PF822+QzIyUcaz10fFk/4sL5QAVwSyET8URu7th/QCOS3dvjsp4uk
	 S1oCjVH4aCb1mi0pvL0xGQSXVMW770/Oly9XzePPRU+yKrcQrr7omh5nCJ2N6vI7wH9FZ
	 ao38bhRXlx8An/n2VIl+qJJ8b52IVcNMz+YmL5o4QQnmlo0ShU4p8zMnuGuDwk/37FPal
	 4zmNhY3mHfN2Cp1V4TlqvXfkDTKhf+5ERR3Gfbx8l29IkrOfBygaFgwkTqzlaDmfsVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798649554;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8Ybd2xebym42JXj964xxUoy1U42CTaBqlRM7QkZDpoA=;
	b=uneA27i4StfMKdgaM3+2WXji+/Xa8tbYNPoyxk7xMEPL0iUxmrSBcb+i7D4R+ncJo2dS
	 Mtg1/wG8VKol6TtemTKYCv4p3t2gsBoJ643TvHZefGZYIl+XEUAfnYJoDVK7gYj7D7Un0
	 SAdF7tGZ2RGOqTieMvmqC4Vs7d+Ar7+4LdBe/1QaFhKdlfWZ9OMcsTzXumFVW04b45hUu
	 q88syGzJJjB9BkTnbY6XRSl9HSJDVtuDtoj4GMec2YyFuRKFUgQ7+WYyXgXtctON0Pso3
	 Ak5kkMnVtAGmJLURHqrZBNV02ssX2XjvcQF+uQTdiyTOCQKf5I9KnmQPxoy2IdHyzJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fastmail.org;
	spf=pass smtp.mailfrom=fastmail.org;
	dkim=pass header.d=fastmail.org header.i=@fastmail.org header.a=rsa-sha256 header.s=fm1 header.b=jYapqO04;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=FS7Mq+JN;
	arc=none smtp.remote-ip=103.168.172.159
Received: from fhigh-a8-smtp.messagingengine.com (fhigh-a8-smtp.messagingengine.com [103.168.172.159])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C33B606A683
	for <linux-cifs@vger.kernel.org>; Wed, 30 Dec 2026 16:52:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C33B606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fastmail.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fastmail.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fastmail.org header.i=@fastmail.org header.a=rsa-sha256 header.s=fm1 header.b=jYapqO04;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=FS7Mq+JN
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
	by mailfhigh.phl.internal (Postfix) with ESMTP id D09DD1400322
	for <linux-cifs@vger.kernel.org>; Wed, 30 Dec 2026 11:52:32 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-06.internal (MEProxy); Wed, 30 Dec 2026 11:52:32 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fastmail.org; h=
	cc:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:message-id:mime-version:reply-to:subject:subject:to
	:to; s=fm1; t=1798649552; x=1798735952; bh=8Ybd2xebym42JXj964xxU
	oy1U42CTaBqlRM7QkZDpoA=; b=jYapqO04npRK4j0bfhLPfWYodpoyzii6usdLU
	ZTy2jKXARFEISWB/D4w5IqH9PHwcsNo2WStvVMoO+b6gms2YC74GaSQ6jauEcQZZ
	Yl5WIzFGemyjqIIAaXoaPHoY9aSHQ3QYkxAWr862q7qUNC4pGiH3HI+deLheA5WM
	3e2vsqQA3fXycmm8G/u/88PYnWmipUzKtjreDge5KbdSNhHIVngvZgGdlBfkQVr6
	iTKCUdrT9ts49hxWKs4OlDJ7y7kjUkK8nV+UhHR2oJCk5v5e6SBV0quwvFEDMXT1
	9eUMYkj/S8nViz08BA1hwg34vrWxi4d9tWXRXu+nLZLgC/YfA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:message-id:mime-version:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1798649552; x=1798735952; bh=8Ybd2xebym42JXj964xxUoy1U42CTaBqlRM
	7QkZDpoA=; b=FS7Mq+JNTyRKtt3milFj2WryaxgSFf90NH7r3r/vXGWnLNcC7In
	l0o8+niI4D25wQ2YYxGSDl03VGOBzjfC4UT5+wHMXfhE327p1g/g43xMxskr/0pV
	iDRlcnI1907dr2QEfW+rLbmggybh/rkjz0kU7jptf7vb7ZI44QOgGGUigZPUXWlL
	MRaVyPRH92eOnUhTUlNytZme5VgNYufmyOYnBiS3dJN8n7neYQSrlpoLHv0uqNZ3
	TcKcMLjarhU/Ndozb7BCwDXko5JVYHCo7FbjmgVHCaEgEIjISq1msaeev720wLYb
	QEK5rRY1STeZn22g1H0/3oD3a9YIXKENxrA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=fastmail.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1798649552; d=fastmail.org;
	mf=PGljYkBmYXN0bWFpbC5vcmc+;
	rt=PGxpbnV4LWNpZnNAdmdlci5rZXJuZWwub3JnPg==;
	s=fm1:rsa-sha256:a18oV/30Qc/8vlYdWwsmWsKJLbhiA6no3bayrKZBjGnhgvT
	LVLSGbNFnGMbhe5VoCUMSoPvxt6Mah0t1MnIjgpe434nRAYrjUSA4L2Ck44phIZz
	qcs9xBXiXp4XNS/l/kPOFM5nQtmZ/UbsCdwwB8lLGNTHFgWds0wsbL53dj90CkLg
	0wq7+iQ/NdLv/mrxImNAJgRPSpQdAlXc6UAQVOOR8QtzQQ99hO/5A69Oho2/kkad
	l6I/zJ1zrN8YQNcQg/zP2KHQkdcy/8CO5xqEWWuhGMAnl16AYo/p7ciXmqr4pJCH
	C3gJQL4fyTyYJJx0GwuNn+DhwCkVsJqLkChAh7g==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=9;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	message-id,mime-version,subject,to;
Message-Instance: m=1; h=sha256:EzAbwe4HelFSxWEKio7aKCz90pQC+FJ1x+AqLtwZgF8=:rFXQAIbdkPAVcduCLcQM46R5NLxO3iAVo0WY5G5EOoc=;
X-ME-Sender: <xms:0DY1azhRYl7DB4O3JrhZsxazW0UtI2F7b2PHjO0qEUxvF82IhqSgdg>
    <xme:0DY1awtTJIO0WIKxhPb0HL34yD_sZpi2synfdw8NUhYaX49JT5PpMtG8P7AIk61kZ
    IYW4SikYpQtszcPtxqZEc1afHcWXCVzUhM_R470j5TEWqqhOLLFekBv>
X-ME-Received: <xmr:0DY1axQS7Niinu-ayq2WSSB-I-iIOg-psvBqpMzTKnZHm9NGfNK8lyNdBcGSY7Tm>
X-ME-Proxy-Cause: dmFkZTGMoxzprSodMvFxp2aboppCw15T/UyVg6le76hR0qFRVucOFeDExMFKTQHmEql7Ce
    Knk91mKwjzKs/PexUetlxcb2WD0NYYI+mq0DYjHxd9oZS/mO2Z/IuoHeRG7stH8vcAKRtC
    +2P7PUtyv60n1oEm+WkLcWSCWwj2kyxinkdHsr5CfD+p7l2HFyDixH99jdFLj3EukJf2gU
    Mf9uBdjAkWyNT4gaoMVDsgefEfiydgOxUBcs2MaJbPCtnei0sHR/jxAxSe6ZOnurJeC8Dd
    gWz9r9Us9baYK7CpZyMEHOyU4my2Ioq2U/WFfMDCEyUDumsgeXycCVkJQpTy/2DGnb1zjy
    Pb7i20qHDe+O+wWocxS/v2EOTcxAvdn/QyCXocaQ6vuPn0OmsGiJi/X+Sx5W38U0ViKnBh
    s9H2vbnxjPEW0euQQ2EZOD8FTc1JaPB50q37ynVG529V9AjrSuW8beuOPRFy11xTJHjqqT
    eL8Tl9wm32IY/4k8vVmLlVLRI6SqTfQf1Fsl2fTWLk8Mkouo5mzskVemSkX7oFzLPP8Z2t
    hcxN+BlL3ZxmC7BCp8m0k5mwPzRQYuf0IVVSC6mI76d+MBb5oNsKuJ4LzU+2WN6PWsE5gR
    u95mm9PBcHeLZi2AbIkoHj9lWefaREB1j+8lImtRWZ6+tgWkO/QRMshMvqxg
X-ME-Proxy: <xmx:0DY1a00Kf8mz7s0_QEkQPPRt8zb3NOJvzQagqP2nJPyMb6zy_hZKBw>
    <xmx:0DY1a2vsLqfAMXWPV2cE-lXxK4P2m-KGDoXFhAg2haRUL1kash4eWg>
    <xmx:0DY1a6jGb6K6chIPvBD5U30dt76s98dL1M93zBGE-dQzF3iQZztqUg>
    <xmx:0DY1a39Df_yw1rNAwS3bEkaT9AfjOc32UfNZmlXTfgb4Gt4eRxEgvw>
    <xmx:0DY1a6laJkft_z5uYFTylh3vexL-JSgfjckS4Kf7m0W_8qUKDt9ZjtES>
Feedback-ID: ib53e4b78:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 30 Dec 2026 11:52:31 -0500 (EST)
From: Ian Bridges <icb@fastmail.org>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>,
	linux-cifs@vger.kernel.org,
	Ian Bridges <icb@fastmail.org>,
	stable@vger.kernel.org
Subject: [PATCH] ksmbd: report whether a named stream was created
Date: Wed, 30 Dec 2026 10:52:12 -0600
Message-ID: <20261230165212.784475-1-icb@fastmail.org>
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

The CreateAction in the response to an SMB2 CREATE tells the client whether
the file or stream was opened, created, overwritten or superseded. For a
named stream, smb2_open() always sets it to FILE_CREATED, even if the
stream already existed and was only opened. A client cannot tell from the
response whether it got a new stream or an existing one.

smb2_open() has already set the action for the file at this point, from the
disposition that the client asked for. If the stream existed, the file did
too, and that action is also the right one for the stream (MS-FSA
2.1.5.1.2). Keep it, and only set FILE_CREATED if this open has created the
stream.

An AFP_AfpInfo stream that ksmbd synthesizes for a client that opens it is
reported as opened, because the client did not create it.

This only corrects what is reported. An existing stream still keeps its
data if it is overwritten or superseded, which is a separate problem.

Fixes: e2f34481b24d ("cifsd: add server-side procedures for SMB3")
Cc: stable@vger.kernel.org
Signed-off-by: Ian Bridges <icb@fastmail.org>
---
 fs/smb/server/smb2pdu.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
index e84b4374e96..03981d76336 100644
--- a/fs/smb/server/smb2pdu.c
+++ b/fs/smb/server/smb2pdu.c
@@ -5621,7 +5621,9 @@ int smb2_open(struct ksmbd_work *work)
 		 * or creation cannot delete a stream when fp is closed.
 		 */
 		fp->stream = stream;
-		file_info = FILE_CREATED;
+		/* Report a new stream as created, even if the file existed */
+		if (stream_created)
+			file_info = FILE_CREATED;
 	}
 
 	fp->attrib_only = attrib_only;

base-commit: 34b91770e8859bfec71f2363fba7af4b71728a2f
-- 
2.47.3

