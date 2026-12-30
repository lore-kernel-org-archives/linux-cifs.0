Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798664312;
	b=DqJjeoc3zljLXQH+dew22FZG6tOXd6zSd3Z8ZioqUQp7LJD0Lhp6UImBVf5xiC9v/23l
	 hxyCIoDIFGpGhRAjk/oC+3b0dahwKmuFdXqEuczM34C/BOAJv8j+bibgsQEdOjQ1KFMuM
	 XEgt/0dvPe54FyLYxDwNLQzn3euAo0XUe5CXbpO+gogRb+spYMEkXcSyvq88jKnqenvKg
	 MhYdBZ1YCZRWGyg71oSNC1zKTpZq8Qb6dOGF5zdz7N2P7rZ6YO3s7hxXPru0ZWmoMh27Y
	 bC9HpX2uT7TKIuWYNX4ZiT3MzEz21ArDoUlk0DX6WyZq5COv8m0kI42XSbvx1ZGy09g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798664312;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=eHLJcqc6D47+YSnu/BMLXRLHljMqr9j3Pd6ObfVwcao=;
	b=WGNkwLYh65KXtug9K/8fi6FCIaKIzrgyQya8j+cFrEM1IV1T6NVmQciZ04y0vbIJKoOu
	 ld0sZlLR2NJRtYmqT3brueVyjFMLUr8JM2aaahlAeujdHA+OoSpg7TA3vbgX8K0z+SQDa
	 XXNfKZN0uMYuIO4HQA1OkxCdu/dP/7TiUPhbESciNYxO6n1s+rKWY2EDVUjplCR86lqQW
	 bwHR45hLP+JkACoRuZRhz/OL/iBxZ/oIkMiHKd9ovvo3MD4J1WF7Tb+zfz+tz9LCvgcfD
	 JXv1o532uyzz7ln0l9PRw+NT9vqbEtPytqtpQalklVX5q3rUsGkFaw5EbW9+AhYDf2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fastmail.org;
	spf=pass smtp.mailfrom=fastmail.org;
	dkim=pass header.d=fastmail.org header.i=@fastmail.org header.a=rsa-sha256 header.s=fm1 header.b=D1PoHTUj;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Qfxaf9wb;
	arc=none smtp.remote-ip=103.168.172.151
Received: from fout-a8-smtp.messagingengine.com (fout-a8-smtp.messagingengine.com [103.168.172.151])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DCD9606A31F
	for <linux-cifs@vger.kernel.org>; Wed, 30 Dec 2026 20:58:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4DCD9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fastmail.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fastmail.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fastmail.org header.i=@fastmail.org header.a=rsa-sha256 header.s=fm1 header.b=D1PoHTUj;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Qfxaf9wb
Received: from phl-compute-10.internal (phl-compute-10.internal [10.202.2.50])
	by mailfout.phl.internal (Postfix) with ESMTP id 700D3EC03B8
	for <linux-cifs@vger.kernel.org>; Wed, 30 Dec 2026 15:58:30 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-10.internal (MEProxy); Wed, 30 Dec 2026 15:58:30 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fastmail.org; h=
	cc:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:message-id:mime-version:reply-to:subject:subject:to
	:to; s=fm1; t=1798664310; x=1798750710; bh=eHLJcqc6D47+YSnu/BMLX
	RLHljMqr9j3Pd6ObfVwcao=; b=D1PoHTUj2OBGKnb7N5GXVJZjJWV98kVkon4LB
	pu5gB7D+gpW/ZaYQTuVWqexXUWa1iVi0Qc2h/VTAJLlTQwhh00csCuMP1eBFLQqG
	PtgmuG+gpXtlG0xKb5jpo0/mk3bnq0oVsLsDyZW1f2DKTat94lrFAupyNXr+/va7
	ErKI/YdueBuZ8coi+kG0BdHaMWZXtfo3Ku/HR/7oZgBYrCb2WoOS//xUgWtOfDP6
	dvQnxRAldExNXcv7VK7VYSkbaLmXv2tUOBi/Qmzar9gH50ZxC4ojWKayZLbuAZ5I
	R7wEe5i+cbMYSl61U4YK13rNtQAAG4UuCh8hQ3HGa9CwNuhsw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:message-id:mime-version:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1798664310; x=1798750710; bh=eHLJcqc6D47+YSnu/BMLXRLHljMqr9j3Pd6
	ObfVwcao=; b=Qfxaf9wb+PxJEda1zL0kEHJkFE1l1voy1WgldjQ15soK+b1JCqE
	8k+KoGdXttBC9LHyvXSUi7NiUiuvL0AhVitrSvCLUw0UHw9ypbAE9QMmX6zy3Qn9
	AtKoNgv60J1j5eHOzRdPxj18QI51I+tdvrjykhNqDsNZCJpUtql3hX+FAAcsxFLG
	UYm3jgkdOAftoSZSFPz6MHmOhAKNIc5h3ImqNmsMcokmWwi/njlDfqtbavWqI8ik
	RRwui+vqnKrijRXOWpvYGbZjrXbeZnWKdZKfODI/zq9ytBmiGIYk/NWLeBTxV2JM
	8YXD6Bn1Z8STeKxe9l2MoHNfl0tY8MQWeFQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=fastmail.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1798664310; d=fastmail.org;
	mf=PGljYkBmYXN0bWFpbC5vcmc+;
	rt=PGxpbnV4LWNpZnNAdmdlci5rZXJuZWwub3JnPg==;
	s=fm1:rsa-sha256:rZ7q5kq0r2rSN1/W/XPcZgehoYOVYA2zAgdoXnoU8yJ5Wce
	b3JGaH092Nz+zrJsxXUPJAIduFF+dryNp/jowRVGitHNYa7bycDc1moyUO3mqAVK
	/3zvv0AlZYn9dNg+xPGMaWSwYlst2EkXwe6ptMGIHwvHai3w83/T0RCqT8capEZt
	vkzMcdpRMvwOx4yhhxWEObSH5v/6ZqJ3+STWC/QazqhCxwY14HxRIoU6sEe6giuJ
	jZ77zz0lHBvpECD69stEJiIZbB9YSmddIbLmlH/Y3DE4J/WBQ7ncyuxZ7EvtLWCf
	xqZQfr6/cPU8S1ukXFnVy5DA38V6+wVIUq6NaPA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=9;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	message-id,mime-version,subject,to;
Message-Instance: m=1; h=sha256:Z1VTB4ce/900wl3jC2K5mALcmI2OUeCu1TLmuG7de50=:WPJz2rwi0zxfW21yR0T4m/I/EgmosWs/F20R3dnd/zM=;
X-ME-Sender: <xms:dXA1a_w_gYHhvoAv_2pke5XMSnQsAArJGV3YBp0BI9tD0x5yqSL9yg>
    <xme:dXA1a38UhFZ5gnCYSkdO_HXzl6WwdDMKUX9eAXW_xy6ZUpfhocdQ7PViPq10SbJ4o
    4EjMTNB63C4PtR5_VA_jTilxDhibJxJAmAh8jdDbUBkg-ORSarNqLG_>
X-ME-Received: <xmr:dXA1a3iob8_7-I2w-yuXdmv6i_N4T9I-lNrbyX64BcJKirhbnaknAjP0MRt3y95s>
X-ME-Proxy-Cause: dmFkZTGf6iOGFo3ln1jGd1gjPCvLfr2JwpRgcCnGDkkXq6Ow2fzJV2orP8He1pkj7yredB
    Y6wc9jas1E1XVDSl1otBt9sKPPbG3ZgWLbpNK5bcgUFoUOV5bJZ9a3MtNm3z3y8tLeIzv2
    r0RR+L5WCotpT1K/LSzg1G1b+14CI5/24Grs8NVLWc98Bssbeyy/vuN1trmgfkQWsqvzNk
    F+AdCjfjIc2t3lyq2pwvT+HJCR4zl9p/CWY4E9kQFag2mndxwldP3rLuwLXr1PWDuU8nkc
    SMUEXCsTfdaPRHu7MDeFhEXP6wX6eQ58Ig5dAJDOzrdq1vxqoIU2QtX93vKplbNWKH8OZI
    ts80KYB5G/nmbcPPBddShotON9B92BgUzVoCI39e4RTWe7nWB2ufRaHTigLceC16Oi+LIE
    iq5VgodzUdZr1284HP4zSLNQGdTMTT5iSe/qVMLMKvyFj511F4Q5JBAGl7ZdL3II55VY2g
    r80UHNcmQh8E73gmWyZegHQD4tjW2bSQo0V9mrdYr3axIiW4xxD2xCRFNfwbLeMaK7uccq
    VRpxfm8sPWf2rKV9f7HBgX9IOL04TZyxKjN5i6+BVhjavxyeSAo7Ya31D4s11+vHjrd7fp
    pL8L1uUg5ar6B5E0nhPe5vzfXGFq6/1O5EX1z6er+Dqmnff37j3qa8R/+jwQ
X-ME-Proxy: <xmx:dXA1a-Hq01Q-yhqb5bd-8CPAGL4FeGhc4JeszAJS2BsgxxNRp3cMeQ>
    <xmx:dXA1a2-Dh5xP_dJiAos16131F7-h0Y4f_gAg5JoKboLzjklfwI19Mg>
    <xmx:dXA1a1yrhWAyUHlRoJscnaNXhRNy9v46epnOztIogF12laQ1Q8vb_A>
    <xmx:dXA1ayNcO4XR-rPFZhdp6mQusKAKytlqPKLG4iduaQIzqQigt_w0vQ>
    <xmx:dnA1ax1EG_qXqsYlUjGLBCz4EDztFff8iTzGQGO0OthNKRH8E8yCSHJt>
Feedback-ID: ib53e4b78:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 30 Dec 2026 15:58:29 -0500 (EST)
From: Ian Bridges <icb@fastmail.org>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>,
	linux-cifs@vger.kernel.org,
	Ian Bridges <icb@fastmail.org>,
	stable@vger.kernel.org
Subject: [PATCH v2] ksmbd: report whether a named stream was created
Date: Wed, 30 Dec 2026 14:58:22 -0600
Message-ID: <20261230205823.870844-1-icb@fastmail.org>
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

Only set FILE_CREATED if this open has created the stream. Otherwise the
stream existed, and the action follows from the disposition that the client
asked for (MS-FSA 2.1.5.1.2). Do not use the action that is already set for
the file. It is FILE_CREATED if this open has created the file, but another
client can have created the stream since then.

An AFP_AfpInfo stream that ksmbd synthesizes for a client that opens it is
reported as opened, because the client did not create it.

This only corrects what is reported. An existing stream still keeps its
data if it is overwritten or superseded, which is a separate problem.

Fixes: e2f34481b24d ("cifsd: add server-side procedures for SMB3")
Cc: stable@vger.kernel.org
Signed-off-by: Ian Bridges <icb@fastmail.org>
---
v2: Do not use the action of the file for an existing stream. If two clients
    created the same file and stream at the same time, both could be told
    that they created the stream (Sashiko).
v1: https://lore.kernel.org/linux-cifs/20261230165212.784475-1-icb@fastmail.org/

 fs/smb/server/smb2pdu.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
index e84b4374e96..b2508974184 100644
--- a/fs/smb/server/smb2pdu.c
+++ b/fs/smb/server/smb2pdu.c
@@ -5621,7 +5621,13 @@ int smb2_open(struct ksmbd_work *work)
 		 * or creation cannot delete a stream when fp is closed.
 		 */
 		fp->stream = stream;
-		file_info = FILE_CREATED;
+		/* Report what was done to the stream, not to its file */
+		if (stream_created)
+			file_info = FILE_CREATED;
+		else if (req->CreateDisposition == FILE_SUPERSEDE_LE)
+			file_info = FILE_SUPERSEDED;
+		else
+			file_info = overwrite ? FILE_OVERWRITTEN : FILE_OPENED;
 	}
 
 	fp->attrib_only = attrib_only;

base-commit: 34b91770e8859bfec71f2363fba7af4b71728a2f
-- 
2.47.3

