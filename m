Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.155
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798501650;
	b=lcWW3BHSTT8e0YioSpNoc/DSwLy2W4qNpPeDwZFVaitW5q3z1qpWwY9VBZPFJI/5wVWY
	 AGyZuvbSbHDgRcPMrZJFlGzXf3W5fo1lJ5hIydPf4zS9ulOSdBDV2tCvmqyqoSd35U7Kp
	 +ShSBjmFd3q5LxSlHowUWez5n6VV3p5TzIHM+6ZLJdSwH28akjVkVNj2igYCSfNyutkKn
	 sHq8mg1uNGCBuG87bxbuEGLjOLyGsoZjg4q9qHZVOYo2quleJ08FEOq8qd5zNzExV4ZF0
	 4qwF2p4TVXnpYqF7aKQ3M3DoZbJNcZIGOv9nJQSdur4R2njxHfXvwPN59pu5j9ygV6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798501650;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=HkM7jOXFyKAPLOMRghnGKdkQ1vYfUnFOU7sPCQdeIcs=;
	b=D/V1PQE1nQhstW2CJOfD9/6OXmk9qXjFj4CVb+Qj6XLNkTcILmjoa/17hMQo2NUPAe4n
	 rEf6I0JTwv0iHrgQs9wJY+4dKNSD1g7+8EcIOkXHHivJyBiT08LPaJ7NsxL0S7KsglG9Q
	 /4e70gbO56QUScORsU2sscAcyDEpIWIPNd33bPNg67tlbjD5u+RNn5nXY9oVPqV5hbPlw
	 rorRz5dAliAT4jTy5v0ijF5EyhqDYUeMOuNUUxNVz+Q/xS/a4O9cME8S+/pISCQdF3JeQ
	 FoT4cNbRDdqEASIegod9MSVKY/3LV509TDlkqfq1q85W4QzeP71Al5IRpGdcEWK0B8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fastmail.org;
	spf=pass smtp.mailfrom=fastmail.org;
	dkim=pass header.d=fastmail.org header.i=@fastmail.org header.a=rsa-sha256 header.s=fm1 header.b=sdIzsQDX;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=bGxsAjQA;
	arc=none smtp.remote-ip=202.12.124.155
Received: from fhigh-b4-smtp.messagingengine.com (fhigh-b4-smtp.messagingengine.com [202.12.124.155])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46677606A330
	for <linux-cifs@vger.kernel.org>; Mon, 28 Dec 2026 23:47:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46677606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fastmail.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fastmail.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fastmail.org header.i=@fastmail.org header.a=rsa-sha256 header.s=fm1 header.b=sdIzsQDX;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=bGxsAjQA
Received: from phl-compute-11.internal (phl-compute-11.internal [10.202.2.51])
	by mailfhigh.stl.internal (Postfix) with ESMTP id A2C4C7A015C
	for <linux-cifs@vger.kernel.org>; Mon, 28 Dec 2026 18:47:29 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-11.internal (MEProxy); Mon, 28 Dec 2026 18:47:29 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fastmail.org; h=
	cc:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm1; t=1798501648; x=
	1798588048; bh=HkM7jOXFyKAPLOMRghnGKdkQ1vYfUnFOU7sPCQdeIcs=; b=s
	dIzsQDXOn1aYfNxUgpC7nCEvfGARp6m9lkaD9SXbIbVEz+PyGb8XWa4U2a0+1Qz1
	Ndodheskq/lwKkUSXblji4JIw7DUsHadvB+nUxiSqYa3kcOAVHlaCMGCG00yqTyT
	bdfXHTK3BtX18cRJcNgtl65xoFIqFCFJG+wZVOBuMfkVM9J7orLxHspLVLdKFQ9d
	ae0QZ2P19grdoK33GY01TTg02rLBE63ewF5fpxvo2XdDvuSChinsGVfYMvByfAtz
	toN0txkD94508aDWMP4ICd1w2ktOPVWZBtXPM0j71mT6NwZ/CnpqqU4csS2f6Jrt
	Wf6g+g+6/lK3oYOn691sA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm1; t=1798501648; x=1798588048; bh=H
	kM7jOXFyKAPLOMRghnGKdkQ1vYfUnFOU7sPCQdeIcs=; b=bGxsAjQAYpAI235TC
	kTqKx9VOqp2uUEDlDlWRGoxVhRdBqNgxv0fSHOC+2S+8TUIlKDrCp3YEWduP3Pkd
	wuc0GFDQ/I7Mb4IbGQBdDaPDgRJNbJPx+muZMlEvYq0wTfrlWEvue753259dlLTQ
	UB6nBuDRavWAgBq5LsRvUZSZFKF0TINZjl70r1cYP+W++gsijp8Oh9zaQ32jRvt1
	ufznujXbVAvttssOaq3rdemjbmS16sQIveO1tEbWJQRMAFqUve+C8qa2s8D+lTcS
	T30dOem1ac73DVakufqwFM1ufv4n0YConOCL0AihzAmbnMFsk2+BSylkAh668+gc
	ElI+Q==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=fastmail.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1798501648; d=fastmail.org;
	mf=PGljYkBmYXN0bWFpbC5vcmc+;
	rt=PGxpbnV4LWNpZnNAdmdlci5rZXJuZWwub3JnPg==;
	s=fm1:rsa-sha256:EGAbSczGPrPrrUbnKiXnc+CZSduJLTHZylLP4AWyZxV0l67
	mEcJHW6/ud35WnI3kCvJ3sp+guB7q+jxrjaPgU/BK7Z34omXNVkZVa9Y5PM4VoIa
	rpabqUc37vIcuiY29gxuvaKbEqcGny+zWxXw698zb0xtXPbKYCx/XrJ4UJQurjll
	3yHyJL9XDwFszufpulJt49c7rItH4ZBOt4q7CzJYRnvPAxMrQ/tzhGK/Zf4RDTGQ
	d9BvnyfMwDR5sX2p/lh0OTYr06VR9QvB8RJmCOqEska688aDxHVKud8l4rug/1vr
	MKwGzhHPWvwIkmlS8Fnk+H0ggWLy5SmZY3CEc3w==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:pVXzt0oacabuo3xW+lpLdYHiMVeNLUwtXKG1Lang5Dg=:mmpHcKnwvjkzBz8Cce78aTyBVD5cJPZ4VS5M4I5Mudw=;
X-ME-Sender: <xms:EPUya8jP-rpRmMXUjVVhEfAmv3U8KHP1slyG1olVx_6y9TBvksY4Rg>
    <xme:EPUyaxkPpGerKJEKQ9U2Eyu-mAfS68R2PsfIHnmZONFaYAVK84YIaQRTHI1OLaIf-
    _LCcwF4ctoyqhCVoMpEei6YV1lABOHTAcXsqbddb8ydHOXaultk0dOO>
X-ME-Received: <xmr:EPUya4gcHZPwvCDZa4R5veEqF4G5Bq7uL8KUnWQIsLEZLLZVcaFx5M2oC8-38ncP>
X-ME-Proxy-Cause: dmFkZTGYary+8mUudmqgrHtLU8ojAg+7PUVnA7fkd9qQl90YfgI69oxtXn2hO7dXRY0kVP
    NWcFFh8eepMZCRHo0jQSXqm3SBBM1CrYwwmAD/HlqbjL/sL4ceICqbYF9X+MESzvWThhC0
    uKtiFhgLx7tQ+M/z8UoyD7OUDMTQVFWspuVnyQYutWn0XnVmMyyesU4IsWdSUiPMkIOm3q
    n5jw6/rTAzRJZ74P1eiKnpqVYOS0GtdW8nhru4k2TZgRzUNnFgaB7e3IHG7SbIQ1QMWdkF
    gNxNAFwsmHpdZ//cRNwvKr7KbgdlAAr1bYoPKVO1bAp9zBD5PQs7/xYtLU0bafj7F2yhl3
    YA4LPwdzO/G7jezB2NInI5zU+mmCpeSGyhSoiB1CDTaWfkigd+ZMeV1UC+o1sYq5OXAL6f
    7Rr/SRujwM0pnaC/0J3v/M8XE2NP1KffA6YPL6FGVLJ+CH+Gtrp86d9+cXmhoNyhEkN1QA
    1sRBR6o6BjFRxPSNz2MXNKPkgdcxj0VRLLQG/cw1SbacPgOn+qv2ZRpfgkDOFEN6a6zTnS
    waMiLmxd/+INv4QZBKkIYCDoUCvTlAzereKwS2G/xJywXctXUJ+BvGXReFK+1pUTOeKUVV
    y6SYusaod5TPuP82L5lIQDPfo+CJQCIq6iLlXqAcCwouHvNJV2ObTVE93Hug
X-ME-Proxy: <xmx:EPUya0FX3Dg2YxKS7lcewZ7F8hVKACdSdr6tLJobiQZcoTWnSSokNQ>
    <xmx:EPUya6tkP1aCCDTuYgmzb4sdEoa50AssV5kj75e7_A4av_naYLic-A>
    <xmx:EPUya1f2FZ6AYQYmqJdqprat4K4zoqGpGYg9vsioMdQdv9_71lLNAw>
    <xmx:EPUyawl2oCg1rlNmArk6ddemKmBukZ7FbIpA_fE6RH4eSJ3BikeYUA>
    <xmx:EPUyayVaQggJqfRM4NY11LsvZtFT65tnEkpGvsy-qRxbzmE4fH_ANmjl>
Feedback-ID: ib53e4b78:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 28 Dec 2026 18:47:27 -0500 (EST)
From: Ian Bridges <icb@fastmail.org>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Stefan Metzmacher <metze@samba.org>,
	Paulo Alcantara <pc@manguebit.org>,
	Tom Talpey <tom@talpey.com>,
	linux-cifs@vger.kernel.org,
	samba-technical@lists.samba.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Ian Bridges <icb@fastmail.org>
Subject: [PATCH 3/3] smb: smbdirect: arm the negotiate timer before the receive is posted
Date: Mon, 28 Dec 2026 17:47:07 -0600
Message-ID: <20261228234707.4104440-4-icb@fastmail.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261228234707.4104440-1-icb@fastmail.org>
References: <20261228234707.4104440-1-icb@fastmail.org>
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

smbdirect_connect_negotiate_start() posts the negotiate request, and
then sets idle.keepalive to SMBDIRECT_KEEPALIVE_PENDING and arms the
timer with the negotiate timeout. If it is delayed after the post,
smbdirect_connect_negotiate_recv_work() can already have handled the
response and set both for the established connection. They are then
overwritten. The next message asks the peer for an immediate response
without need, and a connection without any traffic is closed with
-ETIMEDOUT when the negotiate timeout ends.

Set idle.keepalive and arm the timer before the receive for the response
is posted. No response can be handled before that. If the teardown
already started, it has disabled the timer and arming it does nothing.

Fixes: d1f187656797 ("smb: smbdirect: introduce smbdirect_connect[_sync]()")
Signed-off-by: Ian Bridges <icb@fastmail.org>

---
 fs/smb/smbdirect/connect.c | 20 ++++++++++++--------
 1 file changed, 12 insertions(+), 8 deletions(-)

diff --git a/fs/smb/smbdirect/connect.c b/fs/smb/smbdirect/connect.c
index 98ee25c0c334..abd98f5d8f76 100644
--- a/fs/smb/smbdirect/connect.c
+++ b/fs/smb/smbdirect/connect.c
@@ -507,6 +507,18 @@ static int smbdirect_connect_negotiate_start(struct smbdirect_socket *sc)
 		send_io->sge[0].length,
 		send_io->sge[0].lkey);
 
+	/*
+	 * Start with the negotiate timeout and SMBDIRECT_KEEPALIVE_PENDING
+	 * so that the timer will cause a disconnect.
+	 *
+	 * This needs to happen before recv_io is posted, as
+	 * smbdirect_connect_negotiate_recv_work() changes both once the
+	 * response arrived.
+	 */
+	sc->idle.keepalive = SMBDIRECT_KEEPALIVE_PENDING;
+	mod_delayed_work(sc->workqueues.idle, &sc->idle.timer_work,
+			 msecs_to_jiffies(sp->negotiate_timeout_msec));
+
 	/*
 	 * Now post the recv_io buffer in order to get
 	 * the negotiate response
@@ -536,14 +548,6 @@ static int smbdirect_connect_negotiate_start(struct smbdirect_socket *sc)
 		goto post_send_wr_failed;
 	}
 
-	/*
-	 * start with the negotiate timeout and SMBDIRECT_KEEPALIVE_PENDING
-	 * so that the timer will cause a disconnect.
-	 */
-	sc->idle.keepalive = SMBDIRECT_KEEPALIVE_PENDING;
-	mod_delayed_work(sc->workqueues.idle, &sc->idle.timer_work,
-			 msecs_to_jiffies(sp->negotiate_timeout_msec));
-
 	return 0;
 
 post_send_wr_failed:
-- 
2.47.3

