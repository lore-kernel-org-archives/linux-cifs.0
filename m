Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.144
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798501645;
	b=zIVYUz1XF3yLM2ms++K2FoRyDZJu7XNyIjE1WD6Pn2vJXBr91svRv6+k+pp0Xmet/aYu
	 Qz3P3Zg6QgueDvoN5iuY/JwJI1H0zC4sykTY7WiY2ft61jGpO7TpuxFn/gKqUinr3ZYPE
	 3+1butUl3HA3PSPkgHETNumAL986Sl7a7/3XhqOnVfqf9ocdpwwRKf7wxPlnzjqv2rTSd
	 E9VsWMSEyoITbaP81va+Pk7/tfrb84e+WUxu3xdbbQCBoo0J6NnQ4VuM9ZYu+EMWnDrKx
	 JTfXC8TLiuXD/azVnGGFMQ+wbxaHL+9OZLJ/lQGY4uOWJM2+YfKFlQbJQnBrx/keWDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798501645;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=kZ3UiGuHEoxkX+Ra5+z2vudhp6mhU6Vv1FbILTwaOVI=;
	b=lc0sO7nFSzMDiQ9YslUAmyEejSUYXOPt+XKB5kBQm/+9Xz3oWg7FahzzuoRIwgozlIDA
	 SRc8C5C/gde727lStLXY/LGNRaV0BtpG+ZdqP/VYFS79IIDnRGz0sABMS2/HdA9b4lK9H
	 FSXUQIJHF9zivMGMk2gSU5Vy18FI+XID8kMu8lL9lZOwDrbtbNAF1SvJTpJ9ik6PVtVVB
	 Al4cgQ0CtEURkrgtBDaUTuNq2np6r5AtOG8XjhGhUx7OM7ltoi3M1CwC2Ies80YAIPhPG
	 e3aLbuJyqD9UfRRWp2LcEwpefU96ipUpE/k812C7BcifuRf9xl/PTJdWxqOaJsDmQiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fastmail.org;
	spf=pass smtp.mailfrom=fastmail.org;
	dkim=pass header.d=fastmail.org header.i=@fastmail.org header.a=rsa-sha256 header.s=fm1 header.b=GnVd+mbG;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Ii5DOk0+;
	arc=none smtp.remote-ip=202.12.124.144
Received: from fout-b1-smtp.messagingengine.com (fout-b1-smtp.messagingengine.com [202.12.124.144])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEFB4606A31F
	for <linux-cifs@vger.kernel.org>; Mon, 28 Dec 2026 23:47:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BEFB4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fastmail.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fastmail.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fastmail.org header.i=@fastmail.org header.a=rsa-sha256 header.s=fm1 header.b=GnVd+mbG;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Ii5DOk0+
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
	by mailfout.stl.internal (Postfix) with ESMTP id 1B2F51D0015E
	for <linux-cifs@vger.kernel.org>; Mon, 28 Dec 2026 18:47:24 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-06.internal (MEProxy); Mon, 28 Dec 2026 18:47:24 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fastmail.org; h=
	cc:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm1; t=1798501643; x=
	1798588043; bh=kZ3UiGuHEoxkX+Ra5+z2vudhp6mhU6Vv1FbILTwaOVI=; b=G
	nVd+mbG98A3eCdPV0AYLJeIUCnRLrIfcmAuUy/LPylUYOKB9jZCLdSsV4HpJn5lL
	e7GuJowuYMC9AFU/H6gud2BB45gq6hlaVasFQgGUDRfC0SAV8qobnkzN7qISWEAn
	cV1AL0yKHUK/0lmV//ztWb+5P8l4jp6mIO6kmL/CZ+gnWqqRgx5erszoazUo8XOX
	k3O+uhDi1sJ+84jhqA8XYC692CiFYSsu7YO/S01HpHtqER1TA+UhScoAYW3WXqME
	eKTepCasGwwpF6M+XxqwG4GRQQjzkbA7JPO+rkgAwM8E3yiw7QBUcOVQTwzhyZoP
	mo44eCU+MiMn99cR5n+uA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm1; t=1798501643; x=1798588043; bh=k
	Z3UiGuHEoxkX+Ra5+z2vudhp6mhU6Vv1FbILTwaOVI=; b=Ii5DOk0+WRgOpHjwH
	G/+QyEkfqjzGJc2isfMMdmdXIug31Gqml6Ev+gZTUeXcIQGfwlApFXmD5qYsx/Lp
	LjzhmUMLQ5TYkZuy1vNeqS7TldKnc7HJUUVFTM67F6weNKt/NxJXeYSyiblxo4A3
	as8RMFGD1j/i3aQvWyfxRpBoF1oxNpJvT6/VzGbFuI5dOQFX55gilnJ/k4JaVQDm
	fLh4K/LgAhlM87UWadg1sVHuhiUzU3kckPwO8LugZw45+70lKCYAFyjQ3UczVja0
	MKCoqsJixhn9uQxw2Lf1oBCxfEOYGpQWvV2fDKzBPDVzSUa8KU2sxYD7BaQq9jJz
	ReDnQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=fastmail.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1798501643; d=fastmail.org;
	mf=PGljYkBmYXN0bWFpbC5vcmc+;
	rt=PGxpbnV4LWNpZnNAdmdlci5rZXJuZWwub3JnPg==;
	s=fm1:rsa-sha256:q6x6ZizNiPx0cDDED0uekdCJigcpVKK78yjCZi29j53Q10Y
	K/gYfFs6Pi+L7RDbEqRWlxualooEOEHXw56Bgh6vb3zAXzb9nvyQx8f//6goAWWp
	P2D+yxHVSwXVK2fYxy1zG0+emcV3XaUV1Q8oV2MU+o/Yg0w1eiy2uecGcKXzKZcg
	S8SWUWRfA3wIco/5J9kaj8F4VXaSE8yfaTJ7HcqCxUrOn8tk+qe8OUcwYH6Tv9qQ
	4AfuhJYq2cFppZFFd6zGeLhjDg9XgG8I5fqElWREqG/HuQvbF6YRu0x5P5vCFroR
	lx7byjwvZMqbBBRwoXf8xcWJZ1soPqdBPHfTcOw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:ncUTg4gAj4m/vNdNDDults16LOD4G98+AWqqPx/Vut0=:WnfgIdy0NtVzSTM5s7FVha49RVIooHzAqnNvIxYX7Bk=;
X-ME-Sender: <xms:C_Uya0xxleaBR0Hqt_HPSVTGH3kS1Ktf8ETbouPGxjHydEWwvEpG1Q>
    <xme:C_Uya01sR0NqdjhnckXYY9JbdXgv2rtwYFEsz5132u4IpwTTgBY4SC1MJ3AqQBw1h
    6WoibQ1SRUL2GrBjEcUmQyTwkMYVDjlF2EiMtyeg-SG7MuDtRQGO-U>
X-ME-Received: <xmr:C_Uya6yDWOFlCjNqng5g8SsOPOvzNcsLkeFdL8NJsJdy_n6_13WdTkd_9qFA5G5R>
X-ME-Proxy-Cause: dmFkZTGhQF8yYUG4lDj+Doy+hJ8TiD4Qaz8CWVnz+8XSu+rQDBvo4hbcgVsP0IbNoANxpL
    4XKkfAXcdKW+1RvqcIGaC3znOLX6bvAJPI/ZP/w5xv69e/S6dl7cH/YXvoiJsUnZEHorVU
    7Fo8Kvd7++nkxUrjvMI9Xy1u+sY4R48dklDwSoIPh6NmlN5yvcBBQxA+8U6CranQUb4IVT
    EmWqqlm7pGyq6agZ3AyJca1pOF8OdsD2+xaq14jQwvvgPVaGRbn+2RbfIT++CbSBQ1ieyM
    LbR058/+g1XgRVrlcsI2E4El3ltKKZ7VLIJFm4nMnPxQ2FGcS8mHpJ6OhnPzkY42fB0QW7
    AuH00oRuzJZW2uw8cc6m+mAyAHpJr1ZK6W/LFfJU556C0aRBiyLgo8tXpYMTUjOPgS8TBG
    qkkhrgiwpfFVv2JT6BakCCPrt4pt5D5kiUGontIACrloiACKMun03l21DPnKwvMRTDroCr
    BW9cSRLFl9njK4Y6aY8F8haW+FmAjFFig6oC2y/WJ1WXmIrUcsiIvsDrlgliWku19hDPLI
    SoXjy5zVpgzDQ+w+xF4x3otUrZwlOTifw+GVNjnTgyk3cPyI9YO09Uzht3Lmv6ksXUgd0G
    4MF+I2wzTFWbQ13kbr5Hu85R2NC7BtYFQW7o6UlqmTZ/8bbof7ADIsZ2wEfA
X-ME-Proxy: <xmx:C_Uya5WZATQxkUHVozg1WJQ4TPJFbtHZ9QnJENlVlFXlEUJ5nkyqxg>
    <xmx:C_Uya28aJLz-8j3TeG52Q4NL2qQv2pPUXZWIDyYI4335ahiW0Cvn1A>
    <xmx:C_Uya8tydQQC0DhmIrVRh493E41EVmk-hrwarcs8L_pcWcfMpvp1dw>
    <xmx:C_Uya22rCNyoYDh7SL36ySVuNsH5leYuU-0PhzPz1dz10Uqw6Ed4rw>
    <xmx:C_Uya-sGCYkfqboULjMxBdyRW9MJAKqRqjXSjCP30TiqWZaHwCtP-_4A>
Feedback-ID: ib53e4b78:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 28 Dec 2026 18:47:22 -0500 (EST)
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
Subject: [PATCH 2/3] smb: smbdirect: drain the send queue if ib_post_send() fails
Date: Mon, 28 Dec 2026 17:47:06 -0600
Message-ID: <20261228234707.4104440-3-icb@fastmail.org>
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

ib_post_send() can fail after it queued a part of the chain it was
given. The device then still works on the queued work requests.

smbdirect_connection_rdma_xmit() frees all contexts of the chain on any
error, and ksmbd then frees the data buffer. The device can still write
received data into that buffer or send from it.
smbdirect_connection_send_batch_flush(), which the client uses too, does
the same with all messages of the batch. KASAN reports use-after-frees
in both cases when a post is made to fail in the middle of a chain with
rxe.

Do all posts to the send queue with a new helper. If a post fails, it
tears down the connection and drains the send queue before the caller
frees anything. There is room for the drain work request, because the one
that failed did not use its slot. A single work request that failed was
not queued, so nothing needs to be drained then.

A failed RDMA READ or WRITE post now closes the connection, as all other
failed posts already do. The drain moves the QP to the error state, so
the connection can't be kept.

The helper needs at least one work request, but
smbdirect_connection_rdma_xmit() has none if it is called without data.
So far it passed NULL to ib_post_send() then, and with siw and rxe it
waited forever for a completion. Return an error instead. ksmbd doesn't
do that since commit 05c978948ea5 ("ksmbd: add SMB Direct RDMA encryption
transform"), but in older kernels a client can cause it with an SMB2 READ
request.

The error path can sleep now. All callers run in process context, and
might_sleep() makes sure that it stays like that.

Document the new rules for the callers, and correct the comments that
name the other drains as the only ones.

Fixes: 0626e6641f6b ("cifsd: add server handler for central processing and tranport layers")
Cc: stable@vger.kernel.org
Signed-off-by: Ian Bridges <icb@fastmail.org>

---
 fs/smb/smbdirect/connection.c | 79 ++++++++++++++++++++++++++++++++---
 fs/smb/smbdirect/internal.h   |  3 ++
 fs/smb/smbdirect/mr.c         | 12 +++---
 fs/smb/smbdirect/rw.c         | 19 ++++++++-
 fs/smb/smbdirect/socket.c     | 19 ++++++---
 5 files changed, 114 insertions(+), 18 deletions(-)

diff --git a/fs/smb/smbdirect/connection.c b/fs/smb/smbdirect/connection.c
index d8c1fbc94c22..8357630d5eea 100644
--- a/fs/smb/smbdirect/connection.c
+++ b/fs/smb/smbdirect/connection.c
@@ -5,6 +5,7 @@
  */
 
 #include "internal.h"
+#include <linux/kernel.h>
 #include <linux/bvecq.h>
 
 struct smbdirect_map_sges {
@@ -268,6 +269,9 @@ int smbdirect_connection_create_qp(struct smbdirect_socket *sc)
 	/*
 	 * Reserve one SEND WR per credit, REG and INV for each of the two
 	 * MRs per responder resource, and one WR for ib_drain_qp().
+	 *
+	 * The ib_drain_sq() after a failed post doesn't need a WR of its own,
+	 * see smbdirect_connection_post_wrs_or_drain().
 	 */
 	qp_attr.cap.max_send_wr = sp->send_credit_target + sp->responder_resources * 4 + 1;
 	qp_attr.cap.max_recv_wr = sp->recv_credit_max + 1;
@@ -856,6 +860,57 @@ static bool smbdirect_connection_request_keep_alive(struct smbdirect_socket *sc)
 	return false;
 }
 
+/*
+ * Post a chain of work requests. If this fails, the teardown of the connection
+ * is started and the device no longer uses any memory of the chain on return,
+ * so the caller can free it.
+ *
+ * ib_post_send() may have queued a part of the chain before it failed, and
+ * ib_drain_sq() waits for that. bad_wr can't tell if this is needed, as erdma
+ * returns the first work request if the queue gets full in the middle.
+ *
+ * ib_drain_sq() asks for no other posters, as it doesn't cover what they post
+ * at the same time. That does no harm, only our work requests matter here.
+ * There is room for the one that it posts, as the one that failed did not use
+ * its slot. There is no timeout on purpose, the memory can't be freed any
+ * earlier.
+ *
+ * This must be called from process context and not from a completion handler.
+ * The caller has to make sure that sc->ib.qp stays alive. The rdma_cm handler
+ * lock must not be taken here, as the caller or smbdirect_socket_destroy(),
+ * which waits for senders, may already hold it.
+ */
+int smbdirect_connection_post_wrs_or_drain(struct smbdirect_socket *sc,
+					   const struct ib_send_wr *wr)
+{
+	int ret;
+
+	might_sleep();
+
+	ret = ib_post_send(sc->ib.qp, wr, NULL);
+	if (likely(!ret))
+		return 0;
+
+	smbdirect_socket_schedule_cleanup(sc, ret);
+
+	/* A single work request that failed was not queued */
+	if (wr->next)
+		ib_drain_sq(sc->ib.qp);
+
+	return ret;
+}
+
+/*
+ * Post a chain of smbdirect_send_io messages.
+ *
+ * Only the last message is signaled. If the post works, its completion
+ * handler has to free all messages and to drop send_io.pending.count,
+ * whatever the status is. On an error the teardown of the connection was
+ * already started, the device no longer uses the messages and the caller has to
+ * free all of them.
+ *
+ * This may sleep, see smbdirect_connection_post_wrs_or_drain().
+ */
 int smbdirect_connection_post_send_wr(struct smbdirect_socket *sc,
 				      struct ib_send_wr *wr)
 {
@@ -873,7 +928,9 @@ int smbdirect_connection_post_send_wr(struct smbdirect_socket *sc,
 	 * before smbdirect_connection_destroy_qp() zeroes sc->ib.qp. So
 	 * either we observe first_error here and back off before touching
 	 * sc->ib.qp, or our increment is observed by that wait and the QP
-	 * stays alive across the ib_post_send() below.
+	 * stays alive across the ib_post_send() below and the
+	 * ib_drain_sq() if that fails. So the count must only be dropped
+	 * after both.
 	 */
 	smp_mb__after_atomic();
 	if (unlikely(sc->first_error)) {
@@ -883,12 +940,11 @@ int smbdirect_connection_post_send_wr(struct smbdirect_socket *sc,
 		return ret;
 	}
 
-	ret = ib_post_send(sc->ib.qp, wr, NULL);
+	ret = smbdirect_connection_post_wrs_or_drain(sc, wr);
 	if (ret) {
 		smbdirect_log_rdma_send(sc, SMBDIRECT_LOG_ERR,
 			"ib_post_send() failed %1pe\n",
 			SMBDIRECT_DEBUG_ERR_PTR(ret));
-		smbdirect_socket_schedule_cleanup(sc, ret);
 		if (atomic_dec_and_test(&sc->send_io.pending.count))
 			wake_up(&sc->send_io.pending.zero_wait_queue);
 	}
@@ -908,6 +964,14 @@ static void smbdirect_connection_send_batch_init(struct smbdirect_send_batch *ba
 	batch->msg_cnt = 0;
 }
 
+/*
+ * The messages of the batch are freed here if they can't be posted, and
+ * otherwise when they complete. The caller must not use them after this.
+ * If they can't be posted, their credits and the batch credit are not given
+ * back, as the connection is closed then.
+ *
+ * This may sleep, see smbdirect_connection_post_wrs_or_drain().
+ */
 int smbdirect_connection_send_batch_flush(struct smbdirect_socket *sc,
 					  struct smbdirect_send_batch *batch,
 					  bool is_last)
@@ -1138,6 +1202,11 @@ static int smbdirect_connection_post_send_io(struct smbdirect_socket *sc,
 	return smbdirect_connection_post_send_wr(sc, &msg->wr);
 }
 
+/*
+ * The device may use the pages of iter until the message was flushed and
+ * smbdirect_connection_send_wait_zero_pending() returned. If this fails, that
+ * still applies to the pages of earlier messages. This may sleep.
+ */
 int smbdirect_connection_send_single_iter(struct smbdirect_socket *sc,
 					  struct smbdirect_send_batch *batch,
 					  struct iov_iter *iter,
@@ -1332,8 +1401,8 @@ int smbdirect_connection_send_single_iter(struct smbdirect_socket *sc,
 lcredit_failed:
 	/*
 	 * The batch credit of a batch of the caller is given back by
-	 * smbdirect_connection_send_batch_abort() or
-	 * smbdirect_connection_send_batch_flush().
+	 * smbdirect_connection_send_batch_abort(), or by
+	 * smbdirect_connection_send_batch_flush() if that works.
 	 */
 	if (batch == &_batch && batch->credit) {
 		atomic_add(batch->credit, &sc->send_io.bcredits.count);
diff --git a/fs/smb/smbdirect/internal.h b/fs/smb/smbdirect/internal.h
index ecaf95f629b2..283f5b627d74 100644
--- a/fs/smb/smbdirect/internal.h
+++ b/fs/smb/smbdirect/internal.h
@@ -127,6 +127,9 @@ void smbdirect_connection_idle_timer_work(struct work_struct *work);
 
 u16 smbdirect_connection_grant_recv_credits(struct smbdirect_socket *sc);
 
+int smbdirect_connection_post_wrs_or_drain(struct smbdirect_socket *sc,
+					   const struct ib_send_wr *wr);
+
 int smbdirect_connection_post_send_wr(struct smbdirect_socket *sc,
 				      struct ib_send_wr *wr);
 
diff --git a/fs/smb/smbdirect/mr.c b/fs/smb/smbdirect/mr.c
index 45408750fa1b..6e6e7fc5162a 100644
--- a/fs/smb/smbdirect/mr.c
+++ b/fs/smb/smbdirect/mr.c
@@ -488,7 +488,7 @@ smbdirect_connection_register_mr_io(struct smbdirect_socket *sc,
 	 * on IB_WR_REG_MR. Hardware enforces a barrier and order of execution
 	 * on the next ib_post_send when we actually send I/O to remote peer
 	 */
-	ret = ib_post_send(sc->ib.qp, &reg_wr->wr, NULL);
+	ret = smbdirect_connection_post_wrs_or_drain(sc, &reg_wr->wr);
 	if (!ret) {
 		/*
 		 * smbdirect_connection_get_mr_io() gave us a reference
@@ -586,8 +586,9 @@ void smbdirect_connection_deregister_mr_io(struct smbdirect_mr_io *mr)
 
 	if (sc->status != SMBDIRECT_SOCKET_CONNECTED) {
 		/*
-		 * The QP is only drained by smbdirect_socket_destroy(),
-		 * so our IB_WR_REG_MR may still be pending and the
+		 * The QP may not be drained yet, and a drain before the
+		 * one in smbdirect_socket_destroy() may have missed our
+		 * IB_WR_REG_MR. So it may still be pending and the
 		 * device may still use mr->mr and the mapped pages.
 		 * Wait for its completion before
 		 * smbdirect_mr_io_disable_locked()
@@ -632,17 +633,16 @@ void smbdirect_connection_deregister_mr_io(struct smbdirect_mr_io *mr)
 		wr->send_flags = IB_SEND_SIGNALED;
 
 		init_completion(&mr->invalidate_done);
-		ret = ib_post_send(sc->ib.qp, wr, NULL);
+		ret = smbdirect_connection_post_wrs_or_drain(sc, wr);
 		if (ret) {
 			smbdirect_log_rdma_mr(sc, SMBDIRECT_LOG_ERR,
 				"ib_post_send failed ret=%d (%1pe)\n",
 				ret, SMBDIRECT_DEBUG_ERR_PTR(ret));
 			/*
-			 * This changes the status, so we disable
+			 * The status changed, so we disable
 			 * the mr above once our IB_WR_REG_MR
 			 * completed.
 			 */
-			smbdirect_socket_schedule_cleanup(sc, ret);
 			atomic_dec(&sc->mr_io.used.count);
 			mutex_unlock(&mr->mutex);
 			goto lock_again;
diff --git a/fs/smb/smbdirect/rw.c b/fs/smb/smbdirect/rw.c
index 56a0bd954740..0e26915130f1 100644
--- a/fs/smb/smbdirect/rw.c
+++ b/fs/smb/smbdirect/rw.c
@@ -109,6 +109,15 @@ static void smbdirect_connection_rdma_write_done(struct ib_cq *cq, struct ib_wc
 	smbdirect_connection_rdma_rw_done(cq, wc, DMA_TO_DEVICE);
 }
 
+/*
+ * If the work requests can't be posted or complete with an error, the whole
+ * connection is closed. Other errors only fail this transfer, and the return
+ * value doesn't tell which it was. The device no longer uses buf on return,
+ * also on an error.
+ *
+ * This may sleep, and the caller must not release the socket before it
+ * returned.
+ */
 int smbdirect_connection_rdma_xmit(struct smbdirect_socket *sc,
 				   void *buf, size_t buf_len,
 				   struct smbdirect_buffer_descriptor_v1 *desc,
@@ -161,6 +170,10 @@ int smbdirect_connection_rdma_xmit(struct smbdirect_socket *sc,
 		desc_num++;
 	}
 
+	/* There is nothing to post without data or without a descriptor */
+	if (!desc_num)
+		return -EINVAL;
+
 	smbdirect_log_rdma_rw(sc, SMBDIRECT_LOG_INFO,
 		"RDMA %s, len %zu, needed credits %d\n",
 		str_read_write(is_read), buf_len, credits_needed);
@@ -235,9 +248,11 @@ int smbdirect_connection_rdma_xmit(struct smbdirect_socket *sc,
 					   first_wr);
 	}
 
-	ret = ib_post_send(sc->ib.qp, first_wr, NULL);
+	ret = smbdirect_connection_post_wrs_or_drain(sc, first_wr);
 	if (ret) {
-		pr_err("failed to post send wr for RDMA R/W: %d\n", ret);
+		smbdirect_log_rdma_rw(sc, SMBDIRECT_LOG_ERR,
+				      "ib_post_send() failed %1pe\n",
+				      SMBDIRECT_DEBUG_ERR_PTR(ret));
 		goto out;
 	}
 
diff --git a/fs/smb/smbdirect/socket.c b/fs/smb/smbdirect/socket.c
index 2a21eeebe466..2aed8438c886 100644
--- a/fs/smb/smbdirect/socket.c
+++ b/fs/smb/smbdirect/socket.c
@@ -593,6 +593,13 @@ static void smbdirect_socket_cleanup_work(struct work_struct *work)
 		 * So that the order of ib_drain_qp()
 		 * and rdma_disconnect() is controlled
 		 * by the mutex.
+		 *
+		 * The ib_drain_sq() after a failed post
+		 * runs without the mutex and normally
+		 * before rdma_disconnect(), see
+		 * smbdirect_connection_post_wrs_or_drain().
+		 * cxgb4 and irdma reset the TCP connection
+		 * then instead of closing it in order.
 		 */
 		rdma_lock_handler(sc->rdma.cm_id);
 		/*
@@ -731,8 +738,8 @@ static void smbdirect_socket_destroy(struct smbdirect_socket *sc)
 	 * that still saw SMBDIRECT_SOCKET_CONNECTED needs to be posted
 	 * before the drain below, so that its completion runs while the
 	 * mr is still attached to the socket. An earlier drain from the
-	 * rdma cm event handler doesn't cover that, as such a post can
-	 * still happen after it.
+	 * rdma cm event handler or after a failed post doesn't cover that,
+	 * as such a post can still happen after it.
 	 */
 	smbdirect_connection_wait_mr_io_posts(sc);
 
@@ -811,9 +818,11 @@ static void smbdirect_socket_destroy(struct smbdirect_socket *sc)
 	 * smbdirect_connection_post_send_wr() backs off after its
 	 * re-check, and the drain above completed all posted messages,
 	 * this only makes sure every send_io.pending.count reference is
-	 * dropped before the QP and the memory pools are destroyed. It
-	 * does not block, the send completions run on the CQ workqueue
-	 * and don't take the handler lock we hold here.
+	 * dropped before the QP and the memory pools are destroyed.
+	 *
+	 * A sender whose ib_post_send() failed holds its reference until
+	 * its own ib_drain_sq() returned, so this may sleep until then, see
+	 * smbdirect_connection_post_wrs_or_drain().
 	 */
 	wait_event(sc->send_io.pending.zero_wait_queue,
 		   atomic_read(&sc->send_io.pending.count) == 0);
-- 
2.47.3

