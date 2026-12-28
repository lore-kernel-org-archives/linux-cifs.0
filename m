Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.144
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798501639;
	b=nzKUcy32kHbPCsCwIQQXitxkApGBYlCWd/nD4kf3xej0rKJtdJijwmJpdEF3Izq1eHSV
	 0bP5wlAXY5NdHNA5+hF1Tt3g4vhQmTB4W3Lmxqj3C91J67XcNVCCdMS9NkrL6Drm6mBj/
	 T/bwAkEvdU91XeV7xzlTLPNs8AfGx/SW6v3KASjunO52JmTJfvq9PiuYc98dw2epC+TEX
	 cQOmt1Z74e9e4+XO+29UgjEYLJ7rfH0SunZVnRrDDWmdEbNvXq08scci+RxkvRnOKH9Lm
	 7Y37bODjNVBzyF+t/WcJBIFoAcJkCZnv6xzCw2OqEi+xNUAAm3kHVimfltkk9U+HSng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798501639;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=1Htwn5HNkOjn4Z9yx/Vn3ApqUIQJcv7JzEVbHJEqSvU=;
	b=wGyZbkIgPPf990f61IgmO70bYohQB8IoPKS8kQ70Fzvm0OCwKbh7IhgMO4BxSXr+2P57
	 o+V4fuWJ27MUXMzUSlDVHQ+/YQs8Y/ptyS87W4ZBm68+wOgdc1zuoawr4xdXjlOqU/0zZ
	 aSHmalAj5+17PqhDD2sr8FVI1p0zgtJ0kRXVZbsVJ+bgzpOm5lFDAX7Y5UCyXSUkk7zDl
	 G3FZAHqPtDFg2AW6bk+HmsmshjEBEfCmWYeZZyy7fAX2Ms57OmrAIJ8LffIaIWcYAzhVq
	 UpETE0FGZIf62DR9W2iH4csNFaYJHlWd7KDh36G42gziHI/xXoUPTLkKgUIbARtFCyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fastmail.org;
	spf=pass smtp.mailfrom=fastmail.org;
	dkim=pass header.d=fastmail.org header.i=@fastmail.org header.a=rsa-sha256 header.s=fm1 header.b=h1oDu4O5;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=iKdmycBH;
	arc=none smtp.remote-ip=202.12.124.144
Received: from fout-b1-smtp.messagingengine.com (fout-b1-smtp.messagingengine.com [202.12.124.144])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E495606A335
	for <linux-cifs@vger.kernel.org>; Mon, 28 Dec 2026 23:47:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E495606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fastmail.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fastmail.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fastmail.org header.i=@fastmail.org header.a=rsa-sha256 header.s=fm1 header.b=h1oDu4O5;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=iKdmycBH
Received: from phl-compute-03.internal (phl-compute-03.internal [10.202.2.43])
	by mailfout.stl.internal (Postfix) with ESMTP id 95EB51D0016C
	for <linux-cifs@vger.kernel.org>; Mon, 28 Dec 2026 18:47:18 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-03.internal (MEProxy); Mon, 28 Dec 2026 18:47:18 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fastmail.org; h=
	cc:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm1; t=1798501637; x=
	1798588037; bh=1Htwn5HNkOjn4Z9yx/Vn3ApqUIQJcv7JzEVbHJEqSvU=; b=h
	1oDu4O5OR3A3hFrojze4h9l+R4W+uaGp8ZP1NUDkXEBrjjRwJKsvrjQvxcuGqc5+
	x9tLM0i3Tipn2tTPgO2k/IS3ccoDyfHz14Uql7r4WocX6mepEycaRg33ZVgXaMwq
	MLyVBCeX9o7wu9sPGSoJ/7ThdRqr8K4+EbLdqhVsxeQuS5qA8pKCowrJIxoEJOwh
	JM8vLN4LaiFqQAq1iHATlEh33SajiQWpHtC5QLVPfsK4ms292SwSzbt09+tJE6SJ
	T317PZR4PGsZxBJfiV3cuUB9SWaexhegVk0+NDRXuXdjcGrHjCHLhwngFnSpRrer
	ZfYj5bK1WxQGGO5c8tInQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm1; t=1798501637; x=1798588037; bh=1
	Htwn5HNkOjn4Z9yx/Vn3ApqUIQJcv7JzEVbHJEqSvU=; b=iKdmycBHWBtGnRINt
	pBtA6Jbvcor73Xj6eMLAy2Eq6yOp8iV8IiDPr1vCdkciBpg3+l4JBxZQqYJl6+ZY
	b2YxDs047VgeFEaVwOwSDO4E59MT3nK8FKeO5RhmjuOSkZ/BRuj1lpSjKnoG6CB7
	vRn9MVB23n9kOSEuXSKF7ppLP49iNg8BpGSnvdCug4N2jmtS3oAdcBv2jrKLtk6B
	34dXrbKwaReQOwc8EL6uix4OEJtFOMYtPRddZDZeN1T1EN1aFjFpyKD8Y6v4NmBz
	TClob1kJ60Nx85WZlJNrpkGl82laYzWT1ldygJ5XkHtU6Ed0mzlNTSpqh+6N5JHJ
	BobQw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=fastmail.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1798501637; d=fastmail.org;
	mf=PGljYkBmYXN0bWFpbC5vcmc+;
	rt=PGxpbnV4LWNpZnNAdmdlci5rZXJuZWwub3JnPg==;
	s=fm1:rsa-sha256:iMK3iwxkVCiKOCBFdP905yau/QTGeFnZFnaxWIBS3jHp7ej
	sNN+42e9KEJ5veX1a1vsqNsKw+yWz3jf/Uua1/ydzazpLnZ326ZpfYdhKcAZKBXh
	TIjw8ogCdaNkMrH87quFWM8A/HfQWWsgMA/exWq7/iz/OObduaFbUgTSF7vmFfNd
	Q/xx4/jtZVZD4D9zDNeuISbpf+SUA8u8v87RYBg/YrKF1ZynFbaQv6LV5XQrl/Hd
	EVW4wlTUd8w8ljCf+PD2+YWUcPJ5nOO7fe9/IRweItXM5a6C263m471NKNl/SRcm
	qvAzWfoHz0B/IT4bHb2Mq2v7JwGcWKkNIUFknkA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:pmJLIpDLCrHEoEIYsoFHKYl8GRsQRjnplRiVDt7+dW8=:TcS3vwGbRaAOBV8VYt3w9cNahtGs19g71y0gnVaclY8=;
X-ME-Sender: <xms:BfUyazpkX8czpoeJf_97GlPanoGnPA-8VH_flZhrRbFZhwcr-3LLaQ>
    <xme:BfUya6Ov7cD3fsM6Yx0kZ8MFUFRP8DVmZ1_M4AEL4nYb2HrFtVKPLqB-o1t8IKxFR
    bNtrs95F2dzWvuuHKufAJEiurf4pQAFMiL5dx0VJ6FOfe0ZQtWRRys>
X-ME-Received: <xmr:BfUya0pz6mjKF_9RWYrFohQa3LTgoX5YMxi_mlUD0gju3O3snVWwtAL7ZQ7kHQVs>
X-ME-Proxy-Cause: dmFkZTGYary+8mUudmqgrHtLU8ojAg+7PUVnA7fkd9qQl90YfgI69oxtXn2hO7dXRY0kVP
    NWcFFh8eepMZCRHo0jQSXqm3SBBM1CrYwwmAD/HlqbjL/sL4ceICqbYF9X+MESzvWThhC0
    uKtiFhgLx7tQ+M/z8UoyD7OUDMTQVFWspuVnyQYutWn0XnVmMyyesU4IsWdSUiPMkIOm3q
    n5jw6/rTAzRJZ74P1eiKnpqVYOS0GtdW8nhru4k2TZgRzUNnFgaB7e3IHG7SbIQ1QMWdkF
    gNxNAFwsmHpdZ//cRNwvKr7KbgdlAAr1bYoPKVO1bAp9zBD5PQs7/xYtLU0bafj7F2yhmV
    FabM1M9IK9Fpn64Lu3RExLdZ7iXCsk4jH63VBCE4PgXddyvy4kI21YFSqIY02JPl45Hj+B
    QPykLYUunoXwiLOeS2EZywih7D3Aqpjrc4B9EjxLOx/pgNy+sqMsG70Es7SOz4v0s/pxOK
    OqDDCV7/jiAcNkkgMegc4m+ZYO3q1QebVf4DFVXQMr1I7TX/ps8sJbiD4co9KD0Xxd3jsh
    eDnGnnwbSbL+4MD6nwn4F5p+il2suKzasKgKbueEek5+emraS32Nq0Doqd5Kku0pJd6KXD
    iOHrSWQYf0eTiKu8s1aiqGSeLq1V2t0eSpKtyiRwok0h841waFv+xPG1tkaA
X-ME-Proxy: <xmx:BfUya9uTFPQAPcC4J_t6A8Jn32ZSv2VuxtD_Nbkkp63uzygbQKoC4w>
    <xmx:BfUyaz2Om_1n1E8asOZIo8c6VBu2um2Ry2TBQQ7CgtH4u4hb_AO-6w>
    <xmx:BfUya4HVRJzuTpQ7U2I4AMff4naeaDZA6WJhxsD4fecorKzUVN4DWg>
    <xmx:BfUya-s2zaVG5cfXsxVdzL-jday06vKtcByiZoymWz3bdNTwCSeRIA>
    <xmx:BfUya3_kiYeVZEwwPfpmQp7i27VFVpWcvH62iUy0kx0sZZ7Pg3Zf3XkJ>
Feedback-ID: ib53e4b78:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 28 Dec 2026 18:47:16 -0500 (EST)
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
Subject: [PATCH 1/3] smb: smbdirect: don't post RDMA READs that siw can't start
Date: Mon, 28 Dec 2026 17:47:05 -0600
Message-ID: <20261228234707.4104440-2-icb@fastmail.org>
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

A client that uses MPA v2 tells in the connection request how many RDMA
READs it accepts at the same time. If it accepts none, siw sets up the
connection without a queue for RDMA READs. smbdirect ignores a value of
0 and ksmbd still posts RDMA READs for SMB2 WRITE requests.

siw never starts such a READ, and all work requests behind it are stuck
as well. ib_post_send() returns an error although they are queued. The
messages are then freed on the error and again when they are flushed.
KASAN reports a use-after-free.

The 0 in the connection request can't be used for this. siw also reports
it if the client uses MPA v1 and the value is unknown, and RDMA READs
work then. But siw reports the depths that it really uses when the
connection is established. If only the one for RDMA READs is 0 there,
fail the RDMA READ before anything is posted. Only the SMB2 WRITE request
fails then and the connection stays.

erdma reports no depths at that point and leaves both at 0, so nothing
changes there. Nothing changes for devices that don't use iWARP either.

Fixes: 0626e6641f6b ("cifsd: add server handler for central processing and tranport layers")
Cc: stable@vger.kernel.org
Signed-off-by: Ian Bridges <icb@fastmail.org>

---
 fs/smb/smbdirect/accept.c | 14 ++++++++++++++
 fs/smb/smbdirect/rw.c     |  4 ++++
 include/linux/smbdirect.h |  2 +-
 3 files changed, 19 insertions(+), 1 deletion(-)

diff --git a/fs/smb/smbdirect/accept.c b/fs/smb/smbdirect/accept.c
index d9e2fea73e38..0881e862bb6c 100644
--- a/fs/smb/smbdirect/accept.c
+++ b/fs/smb/smbdirect/accept.c
@@ -761,6 +761,7 @@ static int smbdirect_accept_rdma_event_handler(struct rdma_cm_id *id,
 					       struct rdma_cm_event *event)
 {
 	struct smbdirect_socket *sc = id->context;
+	struct smbdirect_socket_parameters *sp = &sc->parameters;
 	unsigned long flags;
 
 	/*
@@ -812,6 +813,19 @@ static int smbdirect_accept_rdma_event_handler(struct rdma_cm_id *id,
 	case RDMA_CM_EVENT_ESTABLISHED:
 		smbdirect_connection_rdma_established(sc);
 
+		/*
+		 * With iWARP, responder_resources is the number of RDMA READs
+		 * that we can start. erdma leaves both values at 0. Set this
+		 * before the status changes, the negotiation can start then.
+		 */
+		if (rdma_protocol_iwarp(id->device, id->port_num) &&
+		    event->param.conn.initiator_depth &&
+		    !event->param.conn.responder_resources) {
+			smbdirect_log_rdma_event(sc, SMBDIRECT_LOG_INFO,
+						 "peer accepts no RDMA READs\n");
+			sp->initiator_depth = 0;
+		}
+
 		/*
 		 * Some drivers (at least mlx5_ib and irdma) might post a
 		 * recv completion before RDMA_CM_EVENT_ESTABLISHED,
diff --git a/fs/smb/smbdirect/rw.c b/fs/smb/smbdirect/rw.c
index 515c0437e085..56a0bd954740 100644
--- a/fs/smb/smbdirect/rw.c
+++ b/fs/smb/smbdirect/rw.c
@@ -133,6 +133,10 @@ int smbdirect_connection_rdma_xmit(struct smbdirect_socket *sc,
 	if (buf_len > sp->max_read_write_size)
 		return -EINVAL;
 
+	/* The device can't start an RDMA READ on this connection */
+	if (is_read && !sp->initiator_depth)
+		return -EINVAL;
+
 	/* calculate needed credits */
 	credits_needed = 0;
 	desc_buf = buf;
diff --git a/include/linux/smbdirect.h b/include/linux/smbdirect.h
index 61fa5f34ded7..f6c91b15e340 100644
--- a/include/linux/smbdirect.h
+++ b/include/linux/smbdirect.h
@@ -31,7 +31,7 @@ struct smbdirect_socket_parameters {
 	__u32 resolve_route_timeout_msec;
 	__u32 rdma_connect_timeout_msec;
 	__u32 negotiate_timeout_msec;
-	__u16 initiator_depth;     /* limited to U8_MAX */
+	__u16 initiator_depth;     /* limited to U8_MAX, 0 means no RDMA READs */
 	__u16 responder_resources; /* limited to U8_MAX */
 	__u16 recv_credit_max;
 	__u16 send_credit_target;
-- 
2.47.3

