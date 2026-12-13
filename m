Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797120342;
	b=JRr2aSOUuRgcphz/Hlj9TzVoSGVb9o7HLJsgzNCceiq4qGp6iOxyIHiaNmhl9MGXG7NT
	 Io30udKDq6joWr319oFSLgRCxQwVYP3E+M83N5qGX+zL+m3/zpDzvqYsGfil2j4E1uSDo
	 8QkPEszBNaY4VB9T1RrN2EuEQ9JkNryDukhlYb17NBWWGgzEzJPSyZOwy92D/hd8b3vjl
	 ghvSA4Ilhki/amfvRsdlvV0L+yjUIgV5pL8UQK9n7q4rKtGlvnsbS7HO+ofxT5NFrGJdN
	 7Q9fLr70FLCsPrnbN30BHUWPRSSYYiKa2GT1rB9FBLgGNNeKI8GN85v1XMy9eg4hrPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797120342;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Yewb55cbuelOZ1gN2CRBRk0VAnOWUMddFqP71zvdWuc=;
	b=OY4wU47rhM1z8bhWu0yTvMI6/JhDQ7wGPjWMTN2EOlI35qiz2oUQna3SCpxFTLQYCZk/
	 CsWw3uqrYCDNyEtUEKzWIZ0DabzopHID45QGGny/Dai0FZrTIUwVv/ZcCPwaA4PXkEBXn
	 3fSElWuOFu/VP9FQwvqC8EJCdQUsF+88hXO6Q2xPLNZb4FlWiOBFOoVT1tvs7Avy6USDD
	 G1nGyODjI2idV2wC/2XXhxeFbWRFKUPFxm3iSn/XdyeiaX5xfWVwKUWq9cWhD5DeEKzmq
	 qHVdrjK33nZ8JWJos2w+szERDKNu3l5K68eqOIxHktYtlCrFZ+daIDkck/+Y1+weCYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YDO9OCV+;
	arc=none smtp.remote-ip=209.85.222.180
Received: from mail-qk1-f180.google.com (mail-qk1-f180.google.com [209.85.222.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53690606A338
	for <linux-cifs@vger.kernel.org>; Sun, 13 Dec 2026 00:05:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53690606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YDO9OCV+
Received: by mail-qk1-f180.google.com with SMTP id af79cd13be357-94b0361b7cfso43840285a.3
        for <linux-cifs@vger.kernel.org>; Sat, 12 Dec 2026 16:05:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797120340; x=1797725140; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Yewb55cbuelOZ1gN2CRBRk0VAnOWUMddFqP71zvdWuc=;
        b=YDO9OCV+WFFjG+t0DCoheRXbcskPdmEoCuRDnxgbPkY7yQBzR+hwPVGJ2bjjxjzfZ3
         t6L90DiOIMel4MjnNmOfYWVkGLu6TnK4iT5ciZqHxgcIThhZbJdjZvpM7XBYZ/3mNfZG
         4KDoocxr4RfJy7QvGxKfupfUpADEKoiC1oEmF0boRmJGdppBbKiijeeNdHajXq8uqGyW
         5zj8vy3fB3eXFqXSh4+/6bXTmCzgdykxpc4REBBiGN5e29+aIwNNbxt6/3OTZSQHa+zA
         wtmt5zuxZ+u6uWjiI9Z6Uk1kKiWc1vKtrmZvW4PqsRDZKvxo3EyT8vTgAgc7thSesBsw
         h7JQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797120340; x=1797725140;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Yewb55cbuelOZ1gN2CRBRk0VAnOWUMddFqP71zvdWuc=;
        b=q+0ayS2p/AO20CmimJaeSpoaf4j8yVHjsQuZTqvrU/Uj8vNJugy+ayn3OW1xNnwsQ7
         6ezlH4a0PA7tye+cnBVQgtn+lBk/QT+sc7sUKt9uR16vIw5MtQhj2+ckdsD5M2R+lqM1
         mLE3/lpZiMD3AFigwlDfqZWSD5RpyyANwn0RbchrTCuVCptd8IYoqNsoZJl8dS85FrIF
         y71z6afhwAU8kd0rIpbn4/VxJlNqHUWaiSpQ0gu38BC/t5mXYEBR0zEOWW0QLoOVabpp
         HBF/vQeM3qluJEpDjMgosEm3dxncexzmKI9Z1WlMwWxXyapYKNWqa/HvpDEiAVKPKRTc
         O1/Q==
X-Forwarded-Encrypted: i=1; AL+hErFN0HskL663Z6a1khvaT6DNbUU7U5Pj/M7ovD7Kuh13q+4Qgy/wXkED+sdwgzBj3H03p0GyX2vxPsnl@vger.kernel.org
X-Gm-Message-State: APuU4Z+EHN6SM+q0Kk97NYj6ydx585/n0PLbTGCRTGNIp7T9yF/06Fn5
	CU13R/4EODiGkiC8rcC8yfbGZDAr99G6td50TGoUHUpWMXgu5DbsxA9L
X-Gm-Gg: AZFdTZf6boaxfWai0KzKz5Bf5UIzJI9gAt2Yry5h4Z9OVzne+b/eKJZV8oIae5yraS8
	9Zklv0e0EsdabfeYYCTd42nsqKpBpIiGXz+iCtdeMMtxN2MjgHhUjZPY+yri0n+7G42WR0QTPv2
	LD6Z63iJbWcSwPJIhbAJwwnW/tIdxZfhrNprNHYUQNebBWSpUuJOM00If9m8W1FvMymqK1OHzS7
	UmZTuxlHvMX32CWt+thGpzB+obJeyPz8ehsb+Dg967ww2sJYWfYOMgdrJWj2tsetpCjnyJaCy3T
	MfvvD1v7TdPD0qHG5fQW/rbVd0R/PuSDZ8qo7qlwXPMmeYk2o6pjTMcDs1NGrY5UaBRJoQsbVcU
	PRx/NKXOJeqw+qxNmWRhVcxy7wbvfGiKjW0IrcOVHh/DhrpjjQ3nOGm365rMqLT+SThUU/ZYt3G
	y6IfF5O7cdUzrUYSr0N0AP5EGNktJsnGA8vaTaS42rhXJtbuY3u9sPfejBjOyYVIUG8ghh/+ffE
	shxKn8vb3IlIOmRH1E0cwkZKz/xHM5iJ2YtTlZrDYQwL4NbVFSnMxvefg3AOStpvswnuNDJzYX0
	f2prSu2AllTSjU61eNIgcfBmben+ADzFyrB4D9rcVZaBi1jTeThoBG0sUEYFlGw+rBe+1Pf/98a
	d+iL+drsVg6Dye1zV8uCkJtWChRi2QA93CT3UJ/ZNvuE0/eTh267Br5x79mjgYsM5bAnK+X0mj0
	lNyTLy2DbuXunMDjN8
X-Received: by 2002:a05:620a:d85:b0:93c:6e1d:96af with SMTP id af79cd13be357-94afdef6576mr500282985a.49.1797120340031;
        Sat, 12 Dec 2026 16:05:40 -0800 (PST)
Received: from wsfd-netdev58.anl.eng.rdu2.dc.redhat.com ([66.187.232.140])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94c27323300sm19211685a.23.2026.12.12.16.05.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 16:05:38 -0800 (PST)
From: Xin Long <lucien.xin@gmail.com>
To: network dev <netdev@vger.kernel.org>,
	quic@lists.linux.dev
Cc: davem@davemloft.net,
	kuba@kernel.org,
	Eric Dumazet <edumazet@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Stefan Metzmacher <metze@samba.org>,
	Moritz Buhl <mbuhl@openbsd.org>,
	Tyler Fanelli <tfanelli@redhat.com>,
	Pengtao He <hepengtao@xiaomi.com>,
	Thomas Dreibholz <dreibh@simula.no>,
	Jamie Bainbridge <jamie.bainbridge@gmail.com>,
	=?UTF-8?q?=C3=96mer=20Mete=20Kaya?= <omermetekaya0@gmail.com>,
	Yaroslav Syrytsia <me@ys.lc>,
	Shardul Bankar <shardul.b@mpiricsoftware.com>,
	Hiroshi Ioka <hirochachacha@gmail.com>,
	Cristian Calin <cristian.calin@simplekube.ro>,
	Marc Blanchet <marc.blanchet@viagenie.ca>,
	Geliang Tang <geliang@kernel.org>,
	linux-cifs@vger.kernel.org,
	Paulo Alcantara <pc@manguebit.org>,
	Namjae Jeon <linkinjeon@kernel.org>,
	Tom Talpey <tom@talpey.com>,
	Henrique Carvalho <henrique.carvalho@suse.com>,
	kernel-tls-handshake@lists.linux.dev,
	Chuck Lever <cel@kernel.org>,
	Jeff Layton <jlayton@kernel.org>,
	Steve Dickson <steved@redhat.com>,
	Hannes Reinecke <hare@suse.de>,
	Alexander Aring <aahringo@redhat.com>,
	David Howells <dhowells@redhat.com>,
	Matthieu Baerts <matttbe@kernel.org>,
	John Ericson <mail@johnericson.me>,
	Cong Wang <xiyou.wangcong@gmail.com>,
	"D . Wythe" <alibuda@linux.alibaba.com>,
	Jason Baron <jbaron@akamai.com>,
	illiliti <illiliti@protonmail.com>,
	Sabrina Dubroca <sd@queasysnail.net>,
	Marcelo Ricardo Leitner <marcelo.leitner@gmail.com>,
	Daniel Stenberg <daniel@haxx.se>,
	Andy Gospodarek <andrew.gospodarek@broadcom.com>,
	mef@scarletmail.rutgers.edu,
	paul@jakma.org,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Hangbin Liu <hangbin.liu@linux.dev>
Subject: [PATCH net-next 03/15] quic: implement outqueue sack and retransmission
Date: Sat, 12 Dec 2026 19:03:48 -0500
Message-ID: <b3c89f2ac831245f536e8e8427a0d40675ea615f.1797120240.git.lucien.xin@gmail.com>
X-Mailer: git-send-email 2.47.1
In-Reply-To: <cover.1797120240.git.lucien.xin@gmail.com>
References: <cover.1797120240.git.lucien.xin@gmail.com>
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This patch introduces support for acknowledging and retransmitting QUIC
frames via the outqueue layer.

- packet_sent_list: for tracking sent packets for loss detection

- transmitted_list: for tracking retransmittable frames

When acknowledgments (ACKs) are received, quic_outq_transmitted_sack()
processes them by matching packet numbers with entries in the
packet_sent_list and marking the corresponding frames as acknowledged.
Sent packets and retransmittable frames are recorded using
quic_outq_packet_sent_tail() and quic_outq_transmitted_tail()
respectively, allowing for efficient loss detection and frame tracking.

- quic_outq_transmitted_sack(): Acknowledge transmitted frames in sent
  packets within packet_sent_list.

- quic_outq_packet_sent_tail(): Append a sent packet to the
  packet_sent_list.

- quic_outq_transmitted_tail(): Append a sent frame to the
  transmitted_list.

Loss detection and retransmission logic is integrated through
quic_outq_retransmit_mark(), which identifies lost packets either in
response to an ACK or when a loss detection timer fires. Lost frames are
re-queued into their appropriate transmission lists to be resent. The
loss detection timer is managed using quic_outq_update_loss_timer() and
handled by quic_outq_transmit_pto() when it expires.

- quic_outq_retransmit_mark(): Detect and remove lost packets, moving
  lost frames back to the appropriate list for retransmission. This is
  invoked when receiving an ACK or during the loss detection timer handler.

- quic_outq_update_loss_timer(): Update the loss detection timer.

- quic_outq_transmit_pto(): Handle the loss detection timer.

These mechanisms enable reliable delivery of QUIC frames and ensure
retransmission of lost data, supporting robust transport behavior in the
face of network loss.

quic_packet_mss_update() now caps the MSS at the peer's
max_udp_payload_size and calls quic_outq_sync_window() to update
sk_sndbuf (unless SOCK_SNDBUF_LOCK is set) and wake writers.

During migration, quic_outq_update_path() now resets frame->path on the
control and transmitted lists, as well as the path for the next delayed
ACK. It is called after quic_path_unbind() in quic_timer_path_handler().
quic_outq_probe_path_alt() also clears sent->ecn entries in
packet_sent_list.

Signed-off-by: Xin Long <lucien.xin@gmail.com>
Signed-off-by: Hiroshi Ioka <hirochachacha@gmail.com>
Signed-off-by: Ömer Mete Kaya <omermetekaya0@gmail.com>
Signed-off-by: Shardul Bankar <shardul.b@mpiricsoftware.com>
---
Sashiko:
  - Ignore the concern about frames remaining stranded in packet.frame_list
    in the socket destruction. Frames in packet.frame_list are always moved
    back to the appropriate output queues if transmission fails, as handled
    in a later patch. Therefore, frames cannot remain stranded there and
    leak along with their associated memory charges when the socket is
    destroyed.

  - Ignore the concern about 32-bit overflow in the max_ack_delay *
    BIT(outq->pto_count) calculation. outq->pto_count is limited to
    QUIC_MAX_PTO_COUNT (8), and outq->max_ack_delay is limited to
    QUIC_MAX_ACK_DELAY (16384 * 1000) by later validation. Therefore, the
    multiplication remains well within the 32-bit range even on 32-bit
    architectures.

  - Ignore the concern about these functions lacking callers in this patch.
    quic_outq_transmitted_tail(), quic_outq_packet_sent_tail(), and
    quic_outq_transmitted_sack() are infrastructure for loss detection and
    ACK processing, and their callers are added in later patches. They are
    intentionally introduced before their call sites.

  - Ignore the concern about packet->frames being reset by
    quic_packet_create_and_xmit(). packet->frames is not reset after
    quic_packet_create_and_xmit() in the late patch, so it remains nonzero
    when this check is evaluated. Therefore, outq->count is correctly
    incremented when the transmitted packet contains ACK-eliciting frames.

  - Ignore the concern about an infinite loop when a frame exceeds the path
    MTU. quic_packet_tail() only rejects the frame when packet->frame_list
    already contains frames. Once those frames are transmitted, the packet
    becomes empty and the oversized frame is accepted with packet->ipfragok
    set, allowing IP fragmentation. Therefore, the same frame is not
    repeatedly rejected and retransmitted in an empty packet.

  - Ignore the concern about using GFP_KERNEL in
    quic_outq_psent_list_purge(). quic_outq_free() is called from
    quic_destroy_sock(), not from quic_sock_destruct() or an RCU callback,
    so this cleanup runs in process context where GFP_KERNEL is safe

  - Ignore the concern about abandoned packets being incorrectly processed
    as acknowledged in quic_outq_psent_list_purge().
    quic_outq_psent_sack_frames() is intentionally used during cleanup to
    release the frames and, in particular, correctly uncharge the socket's
    wmem accounting. This cleanup does not imply that the packets were
    actually acknowledged by the peer.

  - Ignore the concern about frames being stranded in packet->frame_list
    when quic_packet_create_and_xmit() fails. quic_outq_retransmit_list()
    is intentionally introduced here and will be called by later patches
    when implementing quic_packet_number_check(), quic_packet_app_create()
    and  quic_packet_handshake_create(). Those paths handle moving the
    frames back to the output queues when transmission fails, so this is
    completed by the subsequent patches.

  - Ignore the concern about integer overflow in window * 4 in
    quic_outq_sync_window(). The congestion window is bounded by
    cong->max_window, which is set to S32_MAX / 4, and window cannot exceed
    cong->max_window. Therefore, window * 4 cannot overflow a signed 32-bit
    integer, and the value passed to min_t(int, ...) remains valid.

  - Ignore the concern about backward traversal causing quadratic ACK
    processing in quic_outq_transmitted_sack(). ACK ranges are processed
    from largest to smallest, while sent packets are appended to
    packet_sent_list in increasing packet number order. Therefore,
    traversing the list backward matches the ACK processing order and
    efficiently locates newly acknowledged packets.

  - Ignore the concern about leaking socket write memory for
    non-retransmittable frames. All frames stored in frame_array are on
    transmitted_list when the packet is sent in a later patch, including
    non-retransmittable but ACK-eliciting frames. Therefore,
    list_empty(&frame->list) does not skip these frames under normal
    processing; the memory-uncharge path remains reachable.

  - Ignore the concern about falsely confirming a larger MTU in
    quic_outq_path_confirm(). The PMTU probe is guaranteed to use its
    recorded packet number through the transmission logic: PING frames have
    priority, bypass congestion-window restrictions, and are sent in a
    dedicated padded packet. Packet numbers are also tracked independently
    per encryption level. Therefore, a smaller packet cannot take the
    recorded probe packet number.

  - Ignore the concern about unacked_bytes underflow in
    quic_outq_retransmit_list(). unacked_bytes is incremented when frames
    are queued via quic_outq_wcharge(), not when transmitted. Therefore,
    subtracting the bytes of non-retransmittable frames correctly reverses
    their original accounting including frames that were never transmitted.

  - Ignore the concern about overriding ECN bleaching detection in
    quic_outq_transmitted_sack(). The ECN enable here is optimistic;
    quic_pnspace_validate_ecn() runs afterward and disables ECN if
    validation fails. Thus, bleaching detection correctly overrides the
    earlier enable.

  - Ignore the concern about inverted list ordering in
    quic_outq_packet_sent_tail(). Both insertion functions maintain the
    order Initial, Handshake, then Application (lower prio number = higher
    priority). Since Application packets remain at the tail, the early
    break in quic_outq_retransmit_mark() correctly skips them without
    missing Initial or Handshake retransmissions.

  - Ignore the concern about not retransmitting 0-RTT application data in a
    PTO probe before 1-RTT keys are installed. RFC 9002 does not require a
    PTO probe to retransmit application data; it only needs to elicit an
    ACK. Falling back to a PING is therefore valid, and the 0-RTT data can
    be retransmitted once 1-RTT keys are installed.
---
 net/quic/outqueue.c | 803 +++++++++++++++++++++++++++++++++++++++++++-
 net/quic/outqueue.h |  17 +
 net/quic/packet.c   |   7 +
 net/quic/packet.h   |  14 +
 net/quic/socket.h   |   7 +
 net/quic/timer.c    |   5 +
 6 files changed, 851 insertions(+), 2 deletions(-)

diff --git a/net/quic/outqueue.c b/net/quic/outqueue.c
index 5a6b48acbb22..738840485f43 100644
--- a/net/quic/outqueue.c
+++ b/net/quic/outqueue.c
@@ -299,6 +299,37 @@ static void quic_outq_transmit_stream(struct sock *sk, gfp_t gfp)
 	}
 }
 
+/* Sends pending frames at a specific encryption level from transmitted_list. */
+static void quic_outq_transmit_old(struct sock *sk, u8 level, gfp_t gfp)
+{
+	struct quic_packet *packet = quic_packet(sk);
+	struct quic_outqueue *outq = quic_outq(sk);
+	struct quic_frame *frame, *next;
+	struct list_head *head;
+
+	head = &outq->transmitted_list;
+	list_for_each_entry_safe(frame, next, head, list) {
+		if (!frame->level && level)
+			break;
+		if (frame->level != level)
+			continue;
+		if (!quic_frame_retransmittable(frame->type))
+			continue;
+		if (!quic_crypto(sk, frame->level)->send_ready)
+			break;
+		quic_packet_config(sk, frame->level, frame->path);
+		if (quic_outq_limit_check(sk, frame))
+			break;
+		if (quic_packet_tail(sk, frame))
+			continue;
+		if (quic_packet_create_and_xmit(sk, gfp))
+			break;
+		if (packet->frames)
+			outq->count++;
+		next = frame;
+	}
+}
+
 /* Sends all pending frames from outqueue. Returns the number of ACK-eliciting
  * packets sent.
  */
@@ -314,6 +345,27 @@ int quic_outq_transmit(struct sock *sk, gfp_t gfp)
 	return quic_outq_transmit_flush(sk, gfp);
 }
 
+/* Transmits at most one packet at the specified encryption level. */
+static int quic_outq_transmit_single(struct sock *sk, u8 level, gfp_t gfp)
+{
+	struct quic_outqueue *outq = quic_outq(sk);
+
+	outq->single = 1; /* Mark single-packet transmission. */
+	quic_outq_transmit_ctrl(sk, level, gfp);
+
+	if (level == QUIC_CRYPTO_APP) {
+		/* Transmit DATAGRAM and STREAM frames at app level. */
+		quic_outq_transmit_dgram(sk, gfp);
+		quic_outq_transmit_stream(sk, gfp);
+	}
+
+	/* Try sending frames in transmitted_list if no new frame was packed. */
+	quic_outq_transmit_old(sk, level, gfp);
+	outq->single = 0;
+
+	return quic_outq_transmit_flush(sk, gfp);
+}
+
 /* Frees socket send memory resources. */
 static void quic_outq_data_wfree(int len, struct sock *sk)
 {
@@ -502,6 +554,69 @@ void quic_outq_ctrl_tail(struct sock *sk, struct quic_frame *frame, bool cork,
 		quic_outq_transmit(sk, gfp);
 }
 
+/* Inserts a frame into transmitted_list in order by level and number (first
+ * packet number used).
+ */
+void quic_outq_transmitted_tail(struct sock *sk, struct quic_frame *frame)
+{
+	struct list_head *head = &quic_outq(sk)->transmitted_list;
+	struct quic_frame *pos;
+	u8 f_prio, p_prio;
+
+	/* Insert frame in priority order:
+	 *
+	 *   Initial (level == 1) > Handshake (level == 2) > Application
+	 *   (level == 0); At same level: first packet number used less >
+	 *   first packet number used greater.
+	 */
+	f_prio = quic_level_prio(frame->level);
+	list_for_each_entry_reverse(pos, head, list) {
+		p_prio = quic_level_prio(pos->level);
+
+		if (f_prio < p_prio)
+			continue;
+		if (f_prio > p_prio) {
+			head = &pos->list;
+			break;
+		}
+		if (frame->number >= pos->number) {
+			head = &pos->list;
+			break;
+		}
+	}
+
+	frame->transmitted = 1; /* Mark as in transmitted_list. */
+	list_add(&frame->list, head);
+}
+
+/* Inserts a sent packet into packet_sent_list in order by level. */
+void quic_outq_packet_sent_tail(struct sock *sk, struct quic_packet_sent *sent)
+{
+	struct list_head *head = &quic_outq(sk)->packet_sent_list;
+	struct quic_packet_sent *pos;
+	u8 s_prio, p_prio;
+
+	/* Insert sent packet in priority order:
+	 *
+	 *   Initial (level == 1) > Handshake (level == 2) > Application
+	 *   (level == 0).
+	 */
+	if (sent->level) {
+		s_prio = quic_level_prio(sent->level);
+		list_for_each_entry(pos, head, list) {
+			p_prio = quic_level_prio(pos->level);
+
+			if (s_prio > p_prio)
+				continue;
+			if (s_prio < p_prio) {
+				head = &pos->list;
+				break;
+			}
+		}
+	}
+	list_add_tail(&sent->list, head);
+}
+
 /* Transmit a probe packet (PING frame with padding) to assist with PLPMTUD. */
 void quic_outq_transmit_probe(struct sock *sk, gfp_t gfp)
 {
@@ -575,6 +690,665 @@ void quic_outq_transmit_app_close(struct sock *sk)
 	quic_outq_transmit_frame(sk, type, &level, 0, false, gfp);
 }
 
+/* Processes frames in a sent packet that have been ACKed. */
+static void quic_outq_psent_sack_frames(struct sock *sk,
+					struct quic_packet_sent *sent,
+					gfp_t gfp)
+{
+	struct quic_outqueue *outq = quic_outq(sk);
+	int len = 0, bytes = 0, i;
+	struct quic_frame *frame;
+
+	/* Release all frames held in this sent packet. */
+	for (i = 0; i < sent->frames; i++) {
+		frame = sent->frame_array[i];
+		if (list_empty(&frame->list)) {
+			/* It is already ACKed by another packet: just drop
+			 * reference held in frame_array.
+			 */
+			quic_frame_put(frame);
+			continue;
+		}
+		quic_frame_put(frame); /* Drop reference held in frame_array. */
+
+		len += quic_frame_size(frame);
+		bytes += frame->bytes;
+		/* Remove from send/transmitted list and release reference. */
+		if (!frame->transmitted && quic_frame_stream(frame->type))
+			outq->stream_list_len -= frame->len;
+		list_del_init(&frame->list);
+		frame->transmitted = 0;
+		quic_frame_ack(sk, frame, gfp);
+	}
+	outq->unacked_bytes -= bytes;
+	quic_outq_data_wfree(len, sk);
+}
+
+/* Confirms the path probe and triggers PLPMTUD state machine. */
+static void quic_outq_path_confirm(struct sock *sk, u8 level, s64 largest,
+				   s64 smallest, gfp_t gfp)
+{
+	struct quic_path_group *paths = quic_paths(sk);
+	bool raise_timer, complete;
+	u32 pathmtu, intv;
+
+	/* Check if this packet number confirms PLPMTUD probe in APP level. */
+	if (level != QUIC_CRYPTO_APP ||
+	    !quic_path_pl_confirm(paths, largest, smallest))
+		return;
+
+	/* Get new path MTU and check if raise timer is needed. */
+	pathmtu = quic_path_pl_recv(paths, &raise_timer, &complete);
+	if (pathmtu) {
+		pathmtu += quic_packet_taglen(quic_packet(sk));
+		quic_packet_mss_update(sk, pathmtu);
+	}
+	if (!complete) /* Continue sending probe if PLPMTUD incomplete. */
+		quic_outq_transmit_probe(sk, gfp);
+	if (raise_timer) { /* Reset the probe timer as raise timer if needed. */
+		intv = paths->plpmtud_interval * QUIC_PMTUD_RAISE_TIMER_FACTOR;
+		quic_timer_reset(sk, QUIC_TIMER_PMTU, intv);
+	}
+}
+
+/* rfc9002#section-a.7: OnAckReceived()
+ *
+ * Process ACK reception for transmitted packets: This function identifies
+ * newly acknowledged packets in the specified packet number space, updates
+ * congestion control and RTT measurements, removes acknowledged packets from
+ * tracking, and adjusts send window and pacing accordingly.
+ */
+void quic_outq_transmitted_sack(struct sock *sk, u8 level, s64 largest,
+				s64 smallest, s64 ack_largest, u32 ack_delay,
+				u64 *ack_largest_time, gfp_t gfp)
+{
+	struct quic_pnspace *space = quic_pnspace(sk, level);
+	struct quic_crypto *crypto = quic_crypto(sk, level);
+	struct quic_outqueue *outq = quic_outq(sk);
+	struct quic_cong *cong = quic_cong(sk);
+	struct quic_packet_sent *sent, *prev;
+	struct list_head *head;
+	u32 acked = 0;
+
+	quic_outq_path_confirm(sk, level, largest, smallest, gfp);
+	pr_debug("%s: largest: %llu, smallest: %llu\n", __func__, largest,
+		 smallest);
+
+	/* Iterate backwards over sent packets to efficiently process newly
+	 * ACKed packets.
+	 */
+	head = &outq->packet_sent_list;
+	list_for_each_entry_safe_reverse(sent, prev, head, list) {
+		if (level != sent->level)
+			continue;
+		if (sent->number > largest)
+			continue;
+		if (sent->number < smallest)
+			break;
+
+		outq->inflight -= sent->len;
+		space->inflight -= sent->len;
+		/* Process the frames contained in the acknowledged packet. */
+		quic_outq_psent_sack_frames(sk, sent, gfp);
+
+		/* rfc9000#section-13.4.2:
+		 *
+		 * To perform ECN validation for a new path:
+		 *
+		 * The endpoint monitors whether all packets sent with an ECT
+		 * codepoint are eventually deemed lost, indicating that ECN
+		 * validation has failed.
+		 */
+		if (sent->ecn) {
+			INET_ECN_xmit(sk);
+			quic_pnspace_inc_ecn_acked(space, sent->ecn);
+		}
+
+		if (sent->number == ack_largest) {
+			/* Update RTT if largest acknowledged is newly ACKed. */
+			quic_cong_rtt_update(cong, sent->sent_time, ack_delay);
+			if (ack_largest_time)
+				*ack_largest_time = sent->sent_time;
+
+			/* These two values derived from cong.pto. */
+			space->max_time_limit = cong->pto * 2;
+			crypto->key_update_time = cong->pto * 2;
+		}
+		/* Call cong.on_packet_acked() and sync send window. */
+		quic_cong_on_packet_acked(cong, sent->sent_time, sent->len,
+					  sent->number);
+		quic_outq_sync_window(sk, cong->window);
+
+		/* Mark the previous packet as a gap boundary if it is from the
+		 * same level. This prevents persistent congestion detection
+		 * from spanning an ACKed packet.
+		 */
+		if (!list_is_first(&sent->list, head) && prev->level == level)
+			prev->gap = 1;
+
+		acked += sent->len;
+		list_del(&sent->list);
+		kfree(sent);
+	}
+
+	/* Reset pto_count unless the client is unsure if the server has
+	 * validated the client's address.
+	 */
+	if (acked && quic_paths(sk)->validated)
+		outq->pto_count = 0;
+
+	quic_cong_pace_update(cong, READ_ONCE(sk->sk_max_pacing_rate));
+}
+
+static void quic_outq_psent_list_purge(struct sock *sk, u8 level, gfp_t gfp)
+{
+	struct quic_outqueue *outq = quic_outq(sk);
+	struct quic_packet_sent *sent, *next;
+	struct quic_pnspace *space;
+
+	list_for_each_entry_safe(sent, next, &outq->packet_sent_list, list) {
+		if (level != QUIC_CRYPTO_MAX && level != sent->level)
+			continue;
+
+		space = quic_pnspace(sk, sent->level);
+		space->inflight -= sent->len;
+		outq->inflight -= sent->len;
+		quic_outq_psent_sack_frames(sk, sent, gfp);
+
+		list_del(&sent->list);
+		kfree(sent);
+	}
+}
+
+/* Purge control_list frames of a discarded packet number space: they can no
+ * longer be sent once the space's keys are dropped.
+ */
+static void quic_outq_control_list_purge(struct sock *sk, u8 level)
+{
+	struct quic_outqueue *outq = quic_outq(sk);
+	struct quic_frame *frame, *next;
+	int len = 0, bytes = 0;
+
+	list_for_each_entry_safe(frame, next, &outq->control_list, list) {
+		if (frame->level != level)
+			continue;
+
+		if (frame->number < 0)
+			outq->unsent_bytes -= frame->bytes;
+		len += quic_frame_size(frame);
+		bytes += frame->bytes;
+		list_del_init(&frame->list);
+		quic_frame_put(frame);
+	}
+	outq->unacked_bytes -= bytes;
+	quic_outq_data_wfree(len, sk);
+}
+
+/* rfc9002#section-a.11: OnPacketNumberSpaceDiscarded()
+ *
+ * Discard the Initial or Handshake packet number space: drop the space's keys,
+ * remove its still-outstanding packets from bytes in flight (without treating
+ * them as acknowledged), reset the space's loss detection state, and re-arm the
+ * loss detection timer.
+ */
+void quic_outq_space_discard(struct sock *sk, u8 level, gfp_t gfp)
+{
+	struct quic_pnspace *space = quic_pnspace(sk, level);
+	struct quic_outqueue *outq = quic_outq(sk);
+
+	quic_outq_psent_list_purge(sk, level, gfp);
+	quic_outq_control_list_purge(sk, level);
+	quic_crypto_discard(quic_crypto(sk, level));
+
+	outq->pto_count = 0;
+	space->loss_time = 0;
+	space->last_sent_time = 0;
+	quic_outq_update_loss_timer(sk);
+}
+
+/* rfc9002#section-a.8: GetLossTimeAndSpace()
+ *
+ * Find the earliest loss detection timer among the three packet number spaces:
+ * Initial, Handshake, and Application. Return the earliest loss time and
+ * update the level to indicate which packet number space it belongs to.
+ */
+static u64 quic_outq_get_loss_time(struct sock *sk, u8 *level)
+{
+	struct quic_pnspace *s;
+	u64 time, t;
+
+	/* Start with Initial packet number space loss time. */
+	s = quic_pnspace(sk, QUIC_CRYPTO_INITIAL);
+	t = s->loss_time;
+	time = t;
+	*level = QUIC_CRYPTO_INITIAL;
+
+	/* Check Handshake packet number space for an earlier loss time. */
+	s = quic_pnspace(sk, QUIC_CRYPTO_HANDSHAKE);
+	t = s->loss_time;
+	if (t && (!time || time > t)) {
+		time = t;
+		*level = QUIC_CRYPTO_HANDSHAKE;
+	}
+
+	/* Check App packet number space for an even earlier loss time. */
+	s = quic_pnspace(sk, QUIC_CRYPTO_APP);
+	t = s->loss_time;
+	if (t && (!time || time > t)) {
+		time = t;
+		*level = QUIC_CRYPTO_APP;
+	}
+
+	return time;
+}
+
+/* rfc9002#section-a.8: GetPtoTimeAndSpace()
+ *
+ * Calculate the earliest Probe Timeout (PTO) expiration time across packet
+ * number spaces.  Returns the time at which the PTO expires and updates the
+ * level indicating the packet number space associated with the PTO timer.
+ */
+static u64 quic_outq_get_pto_time(struct sock *sk, u8 *level)
+{
+	u64 duration, t, time = 0, now = quic_ktime_get_us();
+	struct quic_outqueue *outq = quic_outq(sk);
+	struct quic_pnspace *s;
+
+	/* PTO duration scaled by (2 ^ pto_count). */
+	duration = (u64)quic_cong(sk)->pto * BIT(outq->pto_count);
+
+	if (!outq->inflight) {
+		/* If nothing is inflight, PTO is scheduled for the next
+		 * expected handshake or initial packet.
+		 */
+		*level = QUIC_CRYPTO_INITIAL;
+		if (quic_crypto(sk, QUIC_CRYPTO_HANDSHAKE)->send_ready)
+			*level = QUIC_CRYPTO_HANDSHAKE;
+		return now + duration;
+	}
+
+	/* Check Initial packet space PTO expiration time. */
+	s = quic_pnspace(sk, QUIC_CRYPTO_INITIAL);
+	if (s->inflight) {
+		t = s->last_sent_time + duration;
+		time = t;
+		*level = QUIC_CRYPTO_INITIAL;
+	}
+
+	/* Check Handshake packet space PTO expiration and choose earliest. */
+	s = quic_pnspace(sk, QUIC_CRYPTO_HANDSHAKE);
+	if (s->inflight) {
+		t = s->last_sent_time + duration;
+		if (!time || time > t) {
+			time = t;
+			*level = QUIC_CRYPTO_HANDSHAKE;
+		}
+	}
+
+	if (time)
+		return time;
+
+	/* rfc9002#section-6.2.1: no 1-RTT PTO before handshake confirmation. */
+	if (!quic_is_confirmed(sk))
+		return time;
+
+	/* Check Application packet space PTO expiration time. */
+	s =  quic_pnspace(sk, QUIC_CRYPTO_APP);
+	if (s->inflight) {
+		duration += (outq->max_ack_delay * BIT(outq->pto_count));
+		t = s->last_sent_time + duration;
+		if (!time || time > t) {
+			time = t;
+			*level = QUIC_CRYPTO_APP;
+		}
+	}
+
+	return time;
+}
+
+/* rfc9002#section-a.8: SetLossDetectionTimer()
+ *
+ * Update the loss detection timer for the socket based on the earliest loss
+ * time or PTO. If no loss time is found, and (no inflight packets exist with
+ * path validated OR path is blocked due to anti-amplification limit), stop the
+ * loss timer. Otherwise, set it to the earliest PTO time.
+ */
+void quic_outq_update_loss_timer(struct sock *sk)
+{
+	u64 t = jiffies_to_usecs(1), time, now = quic_ktime_get_us();
+	struct quic_path_group *paths = quic_paths(sk);
+	struct quic_outqueue *outq = quic_outq(sk);
+	u8 level;
+
+	time = quic_outq_get_loss_time(sk, &level);
+	if (time)
+		goto out;
+
+	if ((!outq->inflight && paths->validated) || paths->blocked)
+		return quic_timer_stop(sk, QUIC_TIMER_LOSS);
+
+	time = quic_outq_get_pto_time(sk, &level);
+	if (!time)
+		return quic_timer_stop(sk, QUIC_TIMER_LOSS);
+
+out:
+	if (time > now + t)
+		t = min_t(u64, time - now, U32_MAX);
+	quic_timer_reset(sk, QUIC_TIMER_LOSS, t);
+}
+
+/* Syncs the congestion window with the socket send buffer size.  Called after
+ * congestion control updates the window.
+ */
+void quic_outq_sync_window(struct sock *sk, u32 window)
+{
+	struct quic_outqueue *outq = quic_outq(sk);
+	int sndbuf;
+
+	if (outq->window == window)
+		return;
+	outq->window = window;
+
+	if (sk->sk_userlocks & SOCK_SNDBUF_LOCK)
+		return;
+
+	/* Dynamically adjust sk_sndbuf based on the congestion window,
+	 * but enforce the system-wide limit from sysctl_quic_wmem[2].
+	 */
+	sndbuf = min_t(int, window * 4, READ_ONCE(sysctl_quic_wmem[2]));
+	WRITE_ONCE(sk->sk_sndbuf, sndbuf);
+	if (sk_stream_wspace(sk) > 0)
+		sk->sk_write_space(sk); /* Wake blocked senders */
+}
+
+/* Put the timeout frame back to the corresponding outqueue for transmitting. */
+static void quic_outq_retransmit_frame(struct sock *sk,
+				       struct quic_frame *frame)
+{
+	struct quic_outqueue *outq = quic_outq(sk);
+	struct quic_frame *pos;
+	struct list_head *head;
+	u8 f_prio, p_prio;
+
+	head = &outq->control_list;
+	if (quic_frame_stream(frame->type)) {
+		head = &outq->stream_list;
+
+		outq->stream_list_len += frame->len;
+	}
+
+	/* Insert frame in priority order:
+	 *
+	 *   Initial (level == 1) > Handshake (level == 2) > Application
+	 *   (level == 0); At same level: first packet number used less > first
+	 *   packet number used greater > first packet number used negative.
+	 */
+	f_prio = quic_level_prio(frame->level);
+	list_for_each_entry(pos, head, list) {
+		p_prio = quic_level_prio(pos->level);
+
+		if (f_prio > p_prio)
+			continue;
+		if (f_prio < p_prio) {
+			head = &pos->list;
+			break;
+		}
+		if (pos->number < 0 || frame->number < pos->number) {
+			head = &pos->list;
+			break;
+		}
+	}
+	list_add_tail(&frame->list, head);
+	QUIC_INC_STATS(sock_net(sk), QUIC_MIB_FRM_RETRANS);
+}
+
+/* Retransmits retransmittable frames from a sent packet.  Called when a packet
+ * is declared lost.
+ */
+static void quic_outq_psent_retransmit_frames(struct sock *sk,
+					      struct quic_packet_sent *sent)
+{
+	struct quic_outqueue *outq = quic_outq(sk);
+	int len = 0, bytes = 0, i;
+	struct quic_frame *frame;
+
+	for (i = 0; i < sent->frames; i++) {
+		frame = sent->frame_array[i];
+		if (list_empty(&frame->list)) { /* ACKed by another packet. */
+			quic_frame_put(frame);
+			continue;
+		}
+		quic_frame_put(frame);
+
+		if (!frame->transmitted)
+			continue;  /* Already in queue for transmitting. */
+
+		list_del_init(&frame->list);
+		if (!quic_frame_retransmittable(frame->type)) {
+			len += quic_frame_size(frame);
+			bytes += frame->bytes;
+			quic_frame_put(frame);
+			continue;
+		}
+		/* Clear transmitted bit and enqueue for transmitting. */
+		frame->transmitted = 0;
+		quic_outq_retransmit_frame(sk, frame);
+	}
+	outq->unacked_bytes -= bytes;
+	quic_outq_data_wfree(len, sk);
+}
+
+/* rfc9002#section-a.10: DetectAndRemoveLostPackets()
+ *
+ * Identify and mark packets as lost in the specified packet number space.
+ * This function scans sent packets and moves those considered lost back to the
+ * send queue. It updates loss time, congestion control state, inflight bytes,
+ * and the send window accordingly.
+ */
+void quic_outq_retransmit_mark(struct sock *sk, u8 level)
+{
+	struct quic_pnspace *space = quic_pnspace(sk, level);
+	struct quic_outqueue *outq = quic_outq(sk);
+	struct quic_cong *cong = quic_cong(sk);
+	s64 probe = quic_paths(sk)->pl.number;
+	struct quic_packet_sent *sent, *next;
+	s64 max = space->max_pn_acked_seen;
+	u64 delay = cong->loss_delay;
+
+	space->loss_time = 0;
+	cong->time = quic_ktime_get_us();
+
+	/* Reset persistent congestion tracking for this round. */
+	cong->pc_start_time = 0;
+	cong->pc_detected = 0;
+
+	list_for_each_entry_safe(sent, next, &outq->packet_sent_list, list) {
+		if (level && !sent->level)
+			break;
+		if (level != sent->level)
+			continue;
+
+		/* rfc9002#section-6.1:
+		 *
+		 * A packet is declared lost if it meets all of the following
+		 * conditions:
+		 *
+		 * - The packet is unacknowledged, and was sent prior to an
+		 *   acknowledged packet.
+		 * - The packet was sent kPacketThreshold packets before an
+		 *   acknowledged packet, or it was sent long enough
+		 *   (loss_delay) in the past.
+		 */
+		max = space->max_pn_acked_seen;
+		if (sent->number > max)
+			break;
+
+		if (sent->sent_time + delay > cong->time &&
+		    sent->number + QUIC_KPACKET_THRESHOLD > max) {
+			if (!space->loss_time ||
+			    space->loss_time > sent->sent_time + delay)
+				space->loss_time = sent->sent_time + delay;
+			break;
+		}
+
+		outq->inflight -= sent->len;
+		space->inflight -= sent->len;
+		/* Move frames from the lost packet back to the send queue. */
+		quic_outq_psent_retransmit_frames(sk, sent);
+
+		/* Call cong.on_packet_lost() and sync send window, except for
+		 * a lost PMTU probe (rfc9000#section-14.4).
+		 */
+		if (sent->level || !probe || sent->number != probe) {
+			quic_cong_on_packet_lost(cong, sent->sent_time,
+						 sent->len, sent->number);
+			quic_outq_sync_window(sk, cong->window);
+		}
+
+		/* Reset persistent congestion tracking at ACKed packet gaps. */
+		if (sent->gap)
+			cong->pc_start_time = 0;
+
+		list_del(&sent->list);
+		kfree(sent);
+	}
+}
+
+/* Requeue all outstanding packets of a space for retransmission, e.g. on a
+ * Retry or Version Negotiation. Not a loss, so congestion control is untouched.
+ */
+void quic_outq_retransmit_all(struct sock *sk, u8 level)
+{
+	struct quic_pnspace *space = quic_pnspace(sk, level);
+	struct quic_outqueue *outq = quic_outq(sk);
+	struct quic_packet_sent *sent, *next;
+
+	space->loss_time = 0;
+
+	list_for_each_entry_safe(sent, next, &outq->packet_sent_list, list) {
+		if (level && !sent->level)
+			break;
+		if (level != sent->level)
+			continue;
+
+		outq->inflight -= sent->len;
+		space->inflight -= sent->len;
+		/* Move frames from the packet back to the send queue. */
+		quic_outq_psent_retransmit_frames(sk, sent);
+
+		list_del(&sent->list);
+		kfree(sent);
+	}
+}
+
+/* Removes each frame from the list and queues it for retransmission.  Called
+ * when packet construction fails using frames in the packet list.
+ */
+void quic_outq_retransmit_list(struct sock *sk, struct list_head *head)
+{
+	struct quic_packet *packet = quic_packet(sk);
+	struct quic_outqueue *outq = quic_outq(sk);
+	struct quic_frame *frame, *next;
+	struct quic_pnspace *space;
+	int len = 0, bytes = 0;
+
+	space = quic_pnspace(sk, packet->level);
+	/* Clear transmitted bit and put them in queue for transmitting. */
+	list_for_each_entry_safe(frame, next, head, list) {
+		list_del_init(&frame->list);
+		if (frame->number < 0) {
+			outq->unsent_bytes -= frame->bytes;
+			frame->number = space->next_pn;
+		}
+		if (!quic_frame_retransmittable(frame->type)) {
+			len += quic_frame_size(frame);
+			bytes += frame->bytes;
+			quic_frame_put(frame);
+			continue;
+		}
+		frame->transmitted = 0;
+		quic_outq_retransmit_frame(sk, frame);
+	}
+	outq->unacked_bytes -= bytes;
+	quic_outq_data_wfree(len, sk);
+}
+
+#define QUIC_MAX_PTO_COUNT	8
+
+/* rfc9002#section-a.9: OnLossDetectionTimeout()
+ *
+ * Handle Probe Timeout (PTO) expiration: This function is invoked when the
+ * loss detection timer expires.  It attempts to retransmit frames contained in
+ * the lost packets if any are detected.  Otherwise, it sends probe packets to
+ * elicit acknowledgments and maintain connection liveness.  It also manages
+ * the PTO count and resets the loss timer.
+ */
+void quic_outq_transmit_pto(struct sock *sk)
+{
+	struct quic_outqueue *outq = quic_outq(sk);
+	struct quic_probeinfo info = {};
+	gfp_t gfp = GFP_ATOMIC;
+	u64 time;
+	u8 level;
+
+	/* Retransmit frames if any loss time set */
+	time = quic_outq_get_loss_time(sk, &level);
+	if (time) {
+		/* Move frames from lost packets back to the send queue, update
+		 * the loss detection timer, and retransmit the frames.
+		 */
+		quic_outq_retransmit_mark(sk, level);
+		quic_outq_update_loss_timer(sk);
+		quic_outq_transmit(sk, gfp);
+		return;
+	}
+
+	/* The timer may have expired just before an ACK emptied the flight,
+	 * and run after it: quic_timer_stop() does not stop a timer handler
+	 * waiting for the socket lock or deferred to release_sock().  Stop
+	 * the timer as quic_outq_update_loss_timer() does.  Otherwise, with
+	 * nothing in flight, quic_outq_get_pto_time() picks the Handshake
+	 * level, whose keys the peer has discarded.
+	 */
+	if (!outq->inflight && quic_paths(sk)->validated)
+		return quic_timer_stop(sk, QUIC_TIMER_LOSS);
+
+	/* No loss detected, get PTO time and associated packet number space. */
+	if (!quic_outq_get_pto_time(sk, &level))
+		return quic_timer_stop(sk, QUIC_TIMER_LOSS);
+
+	/* Attempt to send one ACK-eliciting probe packets for PTO. */
+	if (quic_outq_transmit_single(sk, level, gfp))
+		goto out;
+
+	/* If still no packet can be sent, send a PING frame to elicit ACK. */
+	if (level) {
+		info.level = level;
+		info.size = QUIC_MIN_UDP_PAYLOAD;
+	}
+	quic_outq_transmit_frame(sk, QUIC_FRAME_PING, &info, 0, false, gfp);
+
+out:
+	if (outq->pto_count < QUIC_MAX_PTO_COUNT)
+		outq->pto_count++; /* Used in quic_outq_get_pto_time(). */
+	quic_outq_update_loss_timer(sk);
+}
+
+/* Clear the ECN marks of the packets in flight and stop sending ECT.  On a
+ * failed validation (rfc9000#section-13.4.2.2), also stop probing so that a
+ * late ACK of a probe cannot enable ECN again; otherwise, e.g. on a new path,
+ * restart the probes.
+ */
+void quic_outq_reset_ecn(struct sock *sk, bool fail)
+{
+	struct quic_packet_sent *sent;
+
+	list_for_each_entry(sent, &quic_outq(sk)->packet_sent_list, list)
+		sent->ecn = 0;
+	quic_paths(sk)->ecn_probes = fail ? U8_MAX : 0;
+	INET_ECN_dontxmit(sk);
+}
+
 /* Initiate probing of an alternative QUIC path to support path migration. */
 int quic_outq_probe_path_alt(struct sock *sk, bool cork, gfp_t gfp)
 {
@@ -606,8 +1380,10 @@ int quic_outq_probe_path_alt(struct sock *sk, bool cork, gfp_t gfp)
 
 	/* Alternate connection ID selected; start active probing. */
 	quic_path_set_alt_state(paths, QUIC_PATH_ALT_PROBING);
-	paths->ecn_probes = 0;
-	INET_ECN_dontxmit(sk);
+	/* Reset ECN state when switching/probing a new path to avoid cross-path
+	 * mixing.
+	 */
+	quic_outq_reset_ecn(sk, false);
 	/* Send PATH_CHALLENGE frame on the new path and reset path timer. */
 	quic_outq_transmit_frame(sk, QUIC_FRAME_PATH_CHALLENGE, NULL, 1, cork,
 				 gfp);
@@ -617,6 +1393,25 @@ int quic_outq_probe_path_alt(struct sock *sk, bool cork, gfp_t gfp)
 	return 0;
 }
 
+/* Resets the path ID of all frames in the control and transmitted lists, and
+ * the path the next delayed ACK will be sent on.
+ * Called after a path is unbound or swapped.
+ */
+void quic_outq_update_path(struct sock *sk)
+{
+	struct quic_pnspace *space = quic_pnspace(sk, QUIC_CRYPTO_APP);
+	struct quic_outqueue *outq = quic_outq(sk);
+	struct quic_frame *pos;
+
+	space->sack_path = 0;
+
+	list_for_each_entry(pos, &outq->control_list, list)
+		pos->path = 0;
+
+	list_for_each_entry(pos, &outq->transmitted_list, list)
+		pos->path = 0;
+}
+
 /* Create and queue a QUIC control frame for transmission.
  *
  * This function creates a new quic_frame with the given type and data, sets
@@ -746,6 +1541,8 @@ void quic_outq_init(struct sock *sk)
 	INIT_LIST_HEAD(&outq->stream_list);
 	INIT_LIST_HEAD(&outq->control_list);
 	INIT_LIST_HEAD(&outq->datagram_list);
+	INIT_LIST_HEAD(&outq->transmitted_list);
+	INIT_LIST_HEAD(&outq->packet_sent_list);
 }
 
 /* Purge frames from an outq list: only those for a given stream, or all if
@@ -794,6 +1591,8 @@ void quic_outq_free(struct sock *sk)
 {
 	struct quic_outqueue *outq = quic_outq(sk);
 
+	quic_outq_psent_list_purge(sk, QUIC_CRYPTO_MAX, GFP_KERNEL);
+	quic_outq_list_purge(sk, &outq->transmitted_list, NULL);
 	quic_outq_list_purge(sk, &outq->datagram_list, NULL);
 	quic_outq_list_purge(sk, &outq->control_list, NULL);
 	quic_outq_list_purge(sk, &outq->stream_list, NULL);
diff --git a/net/quic/outqueue.h b/net/quic/outqueue.h
index deb394508551..364b1741ba38 100644
--- a/net/quic/outqueue.h
+++ b/net/quic/outqueue.h
@@ -80,6 +80,8 @@ void quic_outq_stream_tail(struct sock *sk, struct quic_frame *frame,
 void quic_outq_dgram_tail(struct sock *sk, struct quic_frame *frame, bool cork);
 void quic_outq_ctrl_tail(struct sock *sk, struct quic_frame *frame, bool cork,
 			 gfp_t gfp);
+void quic_outq_transmit_pto(struct sock *sk);
+void quic_outq_update_path(struct sock *sk);
 
 int quic_outq_transmit_frame(struct sock *sk, u8 type, void *data, u8 path,
 			     bool cork, gfp_t gfp);
@@ -92,6 +94,20 @@ int quic_outq_stream_append(struct sock *sk, struct quic_msginfo *info,
 int quic_outq_probe_path_alt(struct sock *sk, bool cork, gfp_t gfp);
 int quic_outq_transmit(struct sock *sk, gfp_t gfp);
 
+void quic_outq_transmitted_sack(struct sock *sk, u8 level, s64 largest,
+				s64 smallest, s64 ack_largest, u32 ack_delay,
+				u64 *ack_largest_time, gfp_t gfp);
+void quic_outq_packet_sent_tail(struct sock *sk, struct quic_packet_sent *info);
+void quic_outq_transmitted_tail(struct sock *sk, struct quic_frame *frame);
+
+void quic_outq_retransmit_list(struct sock *sk, struct list_head *head);
+void quic_outq_retransmit_mark(struct sock *sk, u8 level);
+void quic_outq_retransmit_all(struct sock *sk, u8 level);
+void quic_outq_update_loss_timer(struct sock *sk);
+
+void quic_outq_space_discard(struct sock *sk, u8 level, gfp_t gfp);
+void quic_outq_reset_ecn(struct sock *sk, bool fail);
+
 void quic_outq_list_purge(struct sock *sk, struct list_head *head,
 			  struct quic_stream *stream);
 void quic_outq_transmit_close(struct sock *sk, u8 frame, u32 errcode, u8 level);
@@ -100,6 +116,7 @@ void quic_outq_transmit_app_close(struct sock *sk);
 
 void quic_outq_get_param(struct sock *sk, struct quic_transport_param *p);
 void quic_outq_set_param(struct sock *sk, struct quic_transport_param *p);
+void quic_outq_sync_window(struct sock *sk, u32 window);
 void quic_outq_init(struct sock *sk);
 void quic_outq_free(struct sock *sk);
 
diff --git a/net/quic/packet.c b/net/quic/packet.c
index f7b1495da5c5..5f82b899c781 100644
--- a/net/quic/packet.c
+++ b/net/quic/packet.c
@@ -838,10 +838,17 @@ static struct sk_buff *quic_packet_app_create(struct sock *sk, gfp_t gfp)
 void quic_packet_mss_update(struct sock *sk, u32 mss)
 {
 	struct quic_packet *packet = quic_packet(sk);
+	struct quic_outqueue *outq = quic_outq(sk);
 	struct quic_cong *cong = quic_cong(sk);
 
+	/* Limit MSS for regular QUIC packets to the max UDP payload size. */
+	if (outq->max_udp_payload_size && mss > outq->max_udp_payload_size)
+		mss = outq->max_udp_payload_size;
 	packet->mss = (u16)mss;
+
+	/* Update congestion control with new payload space (including tag). */
 	quic_cong_set_mss(cong, packet->mss);
+	quic_outq_sync_window(sk, cong->window);
 }
 
 /* Perform routing for the QUIC packet on the specified path, update header
diff --git a/net/quic/packet.h b/net/quic/packet.h
index 4177917fee50..76117964cdf2 100644
--- a/net/quic/packet.h
+++ b/net/quic/packet.h
@@ -38,6 +38,20 @@ struct quic_packet {
 	u8 level;             /* Encryption level used */
 };
 
+struct quic_packet_sent {
+	struct list_head list; /* Link in sent packet list for ACK tracking */
+	u64 sent_time;         /* Timestamp when packet was sent */
+	s64 number;            /* Packet number */
+	u8  level;             /* Packet number space */
+	u8  gap:1;             /* Gap in sent list after this packet */
+	u8  ecn:2;             /* ECN bits */
+
+	u16 frames; /* Number of frames held */
+	u16 len;    /* The sent packet length including taglen */
+
+	struct quic_frame *frame_array[]; /* Array of pointers to held frames */
+};
+
 #define QUIC_PACKET_INITIAL_V1		0
 #define QUIC_PACKET_0RTT_V1		1
 #define QUIC_PACKET_HANDSHAKE_V1	2
diff --git a/net/quic/socket.h b/net/quic/socket.h
index 8adaffa7df08..4d82027aa1fd 100644
--- a/net/quic/socket.h
+++ b/net/quic/socket.h
@@ -203,6 +203,13 @@ static inline bool quic_is_established(struct sock *sk)
 	return sk->sk_state == QUIC_SS_ESTABLISHED;
 }
 
+/* rfc9001#section-4.1.2: confirmed when the Handshake keys are discarded. */
+static inline bool quic_is_confirmed(struct sock *sk)
+{
+	return quic_is_established(sk) &&
+	       !quic_crypto(sk, QUIC_CRYPTO_HANDSHAKE)->send_ready;
+}
+
 static inline bool quic_is_listen(struct sock *sk)
 {
 	return sk->sk_state == QUIC_SS_LISTENING;
diff --git a/net/quic/timer.c b/net/quic/timer.c
index 3ac04c5aca2f..be47664622b2 100644
--- a/net/quic/timer.c
+++ b/net/quic/timer.c
@@ -43,6 +43,10 @@ static void quic_timer_sack_timeout(struct timer_list *t)
 
 void quic_timer_loss_handler(struct sock *sk)
 {
+	if (quic_is_closed(sk))
+		return;
+
+	quic_outq_transmit_pto(sk);
 }
 
 static void quic_timer_loss_timeout(struct timer_list *t)
@@ -74,6 +78,7 @@ void quic_timer_path_handler(struct sock *sk)
 		}
 		/* Probing failed; drop the alternate path. */
 		quic_path_unbind(sk, paths, 1);
+		quic_outq_update_path(sk);
 	}
 
 	/* Send PING to keep the path alive and help detect NAT rebinding. */
-- 
2.47.1

