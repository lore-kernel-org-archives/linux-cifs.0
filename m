Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.154
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796015668;
	b=NgJxurd1EP3OsRo9Q3WDBGVewtLB7nOV5PEO+V8d/pu8fRJ9a81i0KcaaP/9uEf5EMTD
	 TT1ed9JPf+8X70Bii8LZ9OqTBA8sTAW0jGuJ06odMqxzY0oJn5I2KduUq1ZkYlhWeklU+
	 ITu1WNRKVKF/JN7L5LMAH77YSbJoe0NH9ZpgP0hnkFt0JnmeTKHQZ06lB/uiD7vTSmFWv
	 YtC3n2Hmgip8tR6qD6eH3Qz19TTiKRtSVAVIgtAJS1SjtW/uxpoUCx5voGNqaVFinnEGo
	 b/spldcQqeDV6/a7RUzU4neMJjiFm3TGivhVDvpA1sG4ppfjQ3gqY47gdpY+PypAXYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796015668;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=NGlnXKy5trAe8d+8vy8xMYVYTw4wEwljqxDqRpAFSFg=;
	b=dC9ZVy01g7bPHNtUf8H0ete5kh8fwATkZTZFqEsOTGqdeMsn2DRJqFdv0lqoeJbJhFSd
	 4/F/ArH1LyLyr6k5ByFUGazIcv0fOmMIknYdGPum/8C7vn53Le+l93WudQEBISrJeRAT+
	 kGL/wuhcVZqIcV+0ToT8iYKmFoftONvamuPQBf7HIdaiUN6pp+uYtPcSzZoj0Cl1m39Bx
	 /fMEU4i92muOOf3JMJj5WTOnPiBncikMsPzK6dCevI1JE/IhDsyAxZzRAh/4l/QSTIp2Y
	 n7xY7b3h6mBMPlRCT7MWHsC6P1HtTwj1PQAegjfzc98BC7Tvj6oCJNI9EAF6T9wMr3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fastmail.org;
	spf=pass smtp.mailfrom=fastmail.org;
	dkim=pass header.d=fastmail.org header.i=@fastmail.org header.a=rsa-sha256 header.s=fm3 header.b=w2VoOf6R;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=XkzlCrXA;
	arc=none smtp.remote-ip=103.168.172.154
Received: from fhigh-a3-smtp.messagingengine.com (fhigh-a3-smtp.messagingengine.com [103.168.172.154])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7269606A32D
	for <linux-cifs@vger.kernel.org>; Mon, 30 Nov 2026 05:14:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7269606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fastmail.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fastmail.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fastmail.org header.i=@fastmail.org header.a=rsa-sha256 header.s=fm3 header.b=w2VoOf6R;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=XkzlCrXA
Received: from phl-compute-10.internal (phl-compute-10.internal [10.202.2.50])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 0E3C41400238
	for <linux-cifs@vger.kernel.org>; Mon, 30 Nov 2026 00:14:26 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-10.internal (MEProxy); Mon, 30 Nov 2026 00:14:26 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fastmail.org; h=
	cc:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm3; t=1796015666; x=
	1796102066; bh=NGlnXKy5trAe8d+8vy8xMYVYTw4wEwljqxDqRpAFSFg=; b=w
	2VoOf6R1to59He6vznKzS1bUWRIox3HpBNJDjP6KtIGRDW1+a/6IFXDzwc4PDZI/
	G1tUNDLyslWrxYymS3WbpDBUDW9d9Mb7NIMJi5NrWw4ifi0EPwMdwsla07yziOuo
	xkLK4sImdnZj/P3H7X4Z3tae23aqUsVEbgOW46uyDb8H5ExnOxG0aFH1b7XdRXfO
	YJuV0k8/P3cfD81o7RuA1aHOC2QG+TwmFdtvPesSEwRe1qMI9bU2G+AWqbMiW54C
	KkcXMGV3OPXbBfzmq//qIq7oGoOxetvk5sIQj0Dxv+SzGJ+1A8J0iZNnpri09IEd
	TB5BGQbOhPz0fIa+Cejwg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm3; t=1796015666; x=1796102066; bh=N
	GlnXKy5trAe8d+8vy8xMYVYTw4wEwljqxDqRpAFSFg=; b=XkzlCrXAhyf8qiPhf
	wE64SQAvOGo2w0t5FuEA4oI6Lp6W4oW03V2rAQBGgdrjnYNSxuh9LZB215KnDioN
	Emvl4ZmH6Y1ASGYyclttSY6g8RndMCCzQLjACsOEZPcs8WLEmThqd0kLLZWrTAK5
	OfpCHr7OulGuPTj9YvnOq9QuO3NP4r+yoMj/5x/BTlLDLHEb77icY5da7C8vXc4n
	wCfybWsAh5A70wvgy5IPe5nx21NlnYL7J0YNg7iG8ZfS1+kX6UNtgJ3TgPtXhzKK
	5nqGH9sHzITLGdzdRx7c/N0R4T4DM0Pcm4yKX5Gw1r+RjNjO1rchXRHkGOghrzQm
	osRXw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=fastmail.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796015666; d=fastmail.org;
	mf=PGljYkBmYXN0bWFpbC5vcmc+;
	rt=PGxpbnV4LWNpZnNAdmdlci5rZXJuZWwub3JnPg==;
	s=fm3:rsa-sha256:X5FMM1ykB9j0eZi5ch6dQZ8+9M/5kNCS3R+gB0vdn8gp6Yh
	Bntdzmu9RSmyMrMd7ww01IkitQatVrzNcbyoWibTD6gjEiXQSPU1QHxrY9qgDCpf
	YvamZy8FWM0h8WDzauT3MoVbe1SsDHYyOggtqUtPE/JkG+BJ7ZcEoUvsBUA+nlkp
	3MRDvSEc91mvahJHh4bnc6G0e3Mezh/5PCjGMYxuvEJAauNuXl4oS2HcztzHF5pH
	aBsj4LsyOTBWUxWS9A4iBSjJScxG16LMsd/GhB/9HVYehn3mWB7L+ek7kl6PYqq5
	nUZxbhmuQSJ57bBsCrS9jz18Nhx6NNxGh+CciUw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:uQv1niqlCFepY89hthPMoLxBq14loPmyrZ0foGvIOlE=:LX8iKGBCmehcHfsLuSkQI4dKt28K0mxBRKbbuLauazY=;
X-ME-Sender: <xms:MQYNa9F6ujAYGyLWJmjsIXOKOfWBg_NrutyEtqJc7Py9qGOTARmu3Q>
    <xme:MQYNazB_GU_j7DKvzwRGUGlp0ZyESRD1k_qoOwI_FoKX2Pc2Gg27nFRRbUaXDpfFU
    rXRKFo_Ujfv5TtPImrPXpnTQr4Knxwg105i7W9pnemWVoIpVlrgVxQ>
X-ME-Received: <xmr:MQYNa9UbFb69-rBt16uI3bXEZyH0DhohxYreGtdVzv3SplU90Kgwd_uSRr-dcSEB>
X-ME-Proxy-Cause: dmFkZTFnvEwJcLNFL3v+XxtNo06Kn9V1oRT37IXYiiqIQs8Usw8a8SL6Nc4y/bsRsHzat7
    Q94nV3DLxy7pRW8ELkydRcx22lwYJucUYGODdCTtXF8oG8IassMeekScTZ1FCXL6+KfXe6
    98hnsnQ6lUuhxq3gu8p2ya4fgcZV7pftbbP7pqBAgXQGRsCg7y+4nzxW3nC+4vUfJ+2r4t
    +uWeMEzgs5RxSzTKfWPEGsI90aSD8PG6q+cNvxeN7uMllgeYiThQhoD1vdeElVWos8HRj8
    T6NbiWaBuTXexGnkkRrru6z8d/PLVjASakIWGvJvSR7OUlvxJkW1Hxp7FoRxAAznDyt2GO
    Y3+DJzLTNI1IbJ0nsTtAv11JAz4zjUAekyzJjJn6e9ot6ghErv0lxqhTBu2DwWRgr4lswb
    m0VwqUpfAEcj5BbpxcJltg9AUw2Gkx1vT7e2AZ5dz6FHHPDsyzQB0RlRo9l8cC7TRVFvb4
    +xwlr9A9XH35rKjIpel6zmtKac2m4p7V07/3pTO8synboZASzN6kAKybVPSuXRdzOGXscc
    IuEnQLwMh4PLNR8SRYko3U5kuFaFx48VfHWjb0rNKz871rDa/qXy9YaLnVZwtfHu8QBe5x
    0/zEEKvuTqtcDdBGJ5KS7pmgeRjX5bawkxW7GjNau4z0EfLIrVbpB0YtJo2Q
X-ME-Proxy: <xmx:MQYNa3qXp5bkXPcFe660gOCS73XP76RLeij1wLTfsloAKtlb3B-I_Q>
    <xmx:MQYNa5R2xZtxrE2Z72wejjxYtk5uPv6p4o8eBdcgbRC3rHBynFRc7w>
    <xmx:MQYNax1wdfLY1ZLKQfaeAojJVKctbkyAGT9WJN412PdpUmfAT9mLqw>
    <xmx:MQYNa1CIA9NFD8YIK_APIt4sqcwMM7kdVApJum6J0YMz6qXGo903PQ>
    <xmx:MgYNa87gMo901EWy8a-cCOBq-fdZ1Yo9Jh6gsC--ROdti8n9zkeTb3Ee>
Feedback-ID: ib53e4b78:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 30 Nov 2026 00:14:25 -0500 (EST)
From: Ian Bridges <icb@fastmail.org>
To: linkinjeon@kernel.org
Cc: senozhatsky@chromium.org,
	tom@talpey.com,
	chenxiaosong@chenxiaosong.com,
	linux-cifs@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Ian Bridges <icb@fastmail.org>
Subject: [PATCH 4/4] ksmbd: refuse write access to a read-only file at open
Date: Sun, 29 Nov 2026 23:13:49 -0600
Message-ID: <890112dda26783a96c9d762377a34f5cb3d12cf9.1796015315.git.icb@fastmail.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1796015315.git.icb@fastmail.org>
References: <cover.1796015315.git.icb@fastmail.org>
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

ksmbd lets a client open a read-only file with FILE_WRITE_DATA or
FILE_APPEND_DATA, and writes through the handle succeed. An overwrite
of a read-only file also succeeds and empties the file, even when the
client asked only to read.

Refuse these opens with STATUS_ACCESS_DENIED. An overwrite counts as a
request for FILE_WRITE_DATA. A supersede needs DELETE access instead,
so a supersede that asks only to read is not refused. Named streams,
directories and POSIX opens are not checked.

The check comes before the delete-on-close check. So a delete-on-close
open of a read-only file that also asks for write access or overwrites
the file now gets STATUS_ACCESS_DENIED instead of STATUS_CANNOT_DELETE.

MAXIMUM_ALLOWED is not changed, so a plain MAXIMUM_ALLOWED open of a
read-only file can still get write access.

Signed-off-by: Ian Bridges <icb@fastmail.org>
---
 fs/smb/server/smb2pdu.c | 24 +++++++++++++++++++++++-
 1 file changed, 23 insertions(+), 1 deletion(-)

diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
index 2312765cad8f..89aad1acb370 100644
--- a/fs/smb/server/smb2pdu.c
+++ b/fs/smb/server/smb2pdu.c
@@ -5046,7 +5046,10 @@ int smb2_open(struct ksmbd_work *work)
 	 */
 	if (file_present &&
 	    (req->CreateOptions & FILE_DELETE_ON_CLOSE_LE ||
-	     (!stream_name && !posix_ctxt && overwrite)))
+	     (!stream_name && !posix_ctxt &&
+	      (overwrite ||
+	       (!S_ISDIR(d_inode(path.dentry)->i_mode) &&
+		daccess & (FILE_WRITE_DATA_LE | FILE_APPEND_DATA_LE))))))
 		file_attrs = smb2_file_attributes(tcon, &path,
 						  !stream_name && !posix_ctxt);
 
@@ -5062,6 +5065,25 @@ int smb2_open(struct ksmbd_work *work)
 		goto err_out;
 	}
 
+	/*
+	 * A read-only file refuses write access to its data. FILE_OVERWRITE
+	 * and FILE_OVERWRITE_IF write the data, so an overwrite is refused
+	 * even when the client asked only to read. FILE_SUPERSEDE needs
+	 * DELETE access instead, so a supersede is refused only when the
+	 * client asked for write access. Named streams, directories and POSIX
+	 * opens are not checked.
+	 */
+	if (!stream_name && !posix_ctxt && file_present &&
+	    !S_ISDIR(d_inode(path.dentry)->i_mode) &&
+	    (req->CreateDisposition == FILE_OVERWRITE_LE ||
+	     req->CreateDisposition == FILE_OVERWRITE_IF_LE ||
+	     daccess & (FILE_WRITE_DATA_LE | FILE_APPEND_DATA_LE)) &&
+	    file_attrs & FILE_ATTRIBUTE_READONLY_LE) {
+		rsp->hdr.Status = STATUS_ACCESS_DENIED;
+		rc = -EACCES;
+		goto err_out;
+	}
+
 	/* A read-only file is not deleted on close */
 	if (file_present && req->CreateOptions & FILE_DELETE_ON_CLOSE_LE &&
 	    file_attrs & FILE_ATTRIBUTE_READONLY_LE) {
-- 
2.47.3

