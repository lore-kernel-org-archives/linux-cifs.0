Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797347094;
	b=AvdMZsc+pPud58fIEta530DYDFwFNce1pp7pha3pHctY5baj6DqCYpFRRJsmP/yPK6ZG
	 58+x/0qQR7Leq2Y3IK3Ec8WJxk06cSkLDmO8M7QtyM+7+BH0sO6lKQh6vnkftENof3vet
	 OmpLb/ehQIbKZtmR+yw3c2F97AYXddd0LyEORLRCtFtrvD21SrcwUgDS8EyTBx7xZZCgg
	 40dF4bRaqlndv6mKD3yQhSd9z/X9HHDlCGmvbpDP+SKS+AIUaEdTJPO5ExLjDjY/QazGQ
	 LblI7oMVrUMxYpoqr8jqNwbU2+I7YM3gSxIwEAVHFIj2IeLNfewYUIarKG4Q72O7KMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797347094;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=e4CoZ12neJdki3OD0Xr8i989eZ1H5HAfRa7SFeHP5y4=;
	b=xQDlf4qhysHHTYcgGL9liBPrCCluR27WaAX/1Se5klvA42Aief1I3AHpBUaaGMrMAtTz
	 syFCXdrTOWZ9SbJBnKFr2/tOXvspwRvF25xT70ZiUPnntHlMuumGhIeXyTGwF80Fpt6zC
	 2tD7E4+loV/O/Gc4qw7CWwj+P+nj8N4fH2Mlw1XoQ52d595Pn14Qtv7YxGlkrzonJfEk+
	 yNtORxFlOXm6mCJrX2V38ad3mVEpnyDJymjjGCsYsSGQ5KfjZ8WpwrnkdOm3NGO6GcwGf
	 1OYG9F3cnI5NfuIVhzbvjobGFil6+0hbSZ8xsTnt7JK6SD/QDI0QS1YEUUvcKohCPaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jvXVsPH0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA6E9606A31D;
	Tue, 15 Dec 2026 15:04:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jvXVsPH0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D2B2F1F01566;
	Tue, 15 Dec 2026 15:04:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797347094;
	bh=e4CoZ12neJdki3OD0Xr8i989eZ1H5HAfRa7SFeHP5y4=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=jvXVsPH0FKtcHTYGSejWXALkwlrUvVa/5Vv7GCtGy6ygaUlJZ97jR7hXgnBjgBYJ4
	 xxyA+mgQ/8nCo/qX5h5Y6Ti8HCXIy9Z6BaUK8ICWSccR0RIS8OF2ZADbu6/MHJU76i
	 Snuc1SvbZ60Z1FQpK4I+0uejk8xRg/KQe9arV5m2GuIr9ty3/hDXP9tDg/2t1Wm64o
	 l1l/jSUXhrINTpqOlc5ZRTyiKljqBL+vH0T2QdYDz/GVUc6qk3bi1NqbX/71NN7Pdn
	 DFKR60Ja+1CGXU8RluazgGuFzLuL+WOoY2izXSF9B09hqoSWkiGbFmpbVFSvcJwYZD
	 6lke4jnk2YGmg==
Subject: Re: [PATCH net-next 02/15] quic: implement outqueue transmission and
 flow control
From: netdev-bot+sashiko@kernel.org
To: lucien.xin@gmail.com
Cc: netdev@vger.kernel.org, quic@lists.linux.dev, davem@davemloft.net,
 kuba@kernel.org, edumazet@kernel.org, pabeni@redhat.com, horms@kernel.org,
 metze@samba.org, mbuhl@openbsd.org, tfanelli@redhat.com, hepengtao@xiaomi.com,
 dreibh@simula.no, jamie.bainbridge@gmail.com, omermetekaya0@gmail.com,
 me@ys.lc, shardul.b@mpiricsoftware.com, hirochachacha@gmail.com,
 cristian.calin@simplekube.ro, marc.blanchet@viagenie.ca, geliang@kernel.org,
 linux-cifs@vger.kernel.org, pc@manguebit.org, linkinjeon@kernel.org,
 tom@talpey.com, henrique.carvalho@suse.com,
 kernel-tls-handshake@lists.linux.dev, cel@kernel.org, jlayton@kernel.org,
 steved@redhat.com, hare@suse.de, aahringo@redhat.com, dhowells@redhat.com,
 matttbe@kernel.org, mail@johnericson.me, xiyou.wangcong@gmail.com,
 alibuda@linux.alibaba.com, jbaron@akamai.com, illiliti@protonmail.com,
 sd@queasysnail.net, marcelo.leitner@gmail.com, daniel@haxx.se,
 andrew.gospodarek@broadcom.com, mef@scarletmail.rutgers.edu, paul@jakma.org,
 kuniyu@google.com, hangbin.liu@linux.dev
Date: Tue, 15 Dec 2026 15:04:51 +0000
Message-ID: <179734709140.3136.13076690920298221565@kernel.org>
In-Reply-To: <94ca1d64b2e7684116f132ec9172060c62d0e004.1797120240.git.lucien.xin@gmail.com>
References: <94ca1d64b2e7684116f132ec9172060c62d0e004.1797120240.git.lucien.xin@gmail.com>
X-sashiko-severity: High
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found 10 potential
issue(s) to consider.

Critical: 0 · High: 2 · Medium: 4 · Low: 4

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] Control frames on outq->control_list are charged nothing to the
  socket, and the list has no length limit.
- [High] quic: quic_outq_list_purge() purges active RESET_STREAM frames
- [Medium] quic: unconditional sk_write_space() wakeups in
  quic_outq_data_wfree()
- [Medium] quic: outqueue transmit loops ignore quic_packet_config()
  errors
- [Medium] quic: wrong handshake level in app close and path keepalive
- [Medium] quic: quic_timer_path_handler() leaves stale dest alt CID set
  on failure
- [Low] When encryption completes asynchronously,
  quic_packet_encrypt_done() -> quic_packet_flush_txq() routes the…
- [Low] The commit message describes only struct quic_outqueue and its
  helpers.
- [Low] struct quic_stream documents send.frags as 'STREAM frames sent
  but not yet acked'.
- [Low] quic: quic_outq_transmit_probe() uses stale packet->level for
  taglen

--

quic: implement outqueue transmission and flow control

This patch adds struct quic_outqueue, which holds control, stream and
datagram frames waiting to be packed into QUIC packets and sent over UDP.
It also adds the helpers that queue and transmit frames, congestion and
anti-amplification checks, and connection and stream level flow control.

> This patch introduces struct quic_outqueue, which centralizes the
> transmission logic for QUIC frames. It organizes pending frames across

[Severity: Low]
This isn't a bug, but the commit message only describes struct
quic_outqueue and its helpers. The patch also makes these changes:

- It replaces the kfree_skb() stub in quic_packet_encrypt_done() with
  deferred transmission. This uses sk_write_queue, the new
  QUIC_TXQ_DEFERRED flag, quic_packet_flush_txq(), and new
  QUIC_F_TXQ_DEFERRED handling in quic_release_cb().

- It turns three empty timer handlers into working code:
  quic_timer_path_handler() (keepalive PING, alternate path probing
  limited by QUIC_MAX_ALT_PROBES, quic_path_unbind() on failure),
  quic_timer_pmtu_handler() and quic_timer_pace_handler().

- It moves validate_peer_address from struct quic_packet to struct
  quic_outqueue.

Could the commit message mention these changes?

> diff --git a/net/quic/outqueue.c b/net/quic/outqueue.c
> new file mode 100644
> index 0000000000000..5a6b48acbb22b
> --- /dev/null
> +++ b/net/quic/outqueue.c
> @@ -0,0 +1,802 @@

[ ... ]

> +static void quic_outq_wcharge(struct quic_frame *frame, struct sock *sk)
> +{
> +	struct quic_outqueue *outq = quic_outq(sk);
> +
> +	outq->unsent_bytes += frame->bytes;
> +	outq->unacked_bytes += frame->bytes;
> +	quic_outq_data_wcharge(quic_frame_size(frame), sk);
> +}

[ ... ]

> +void quic_outq_ctrl_tail(struct sock *sk, struct quic_frame *frame, bool cork,
> +			 gfp_t gfp)
> +{
> +	struct list_head *head = &quic_outq(sk)->control_list;
> +	u8 f_prio, p_prio, frame_prio;
> +	struct quic_frame *pos;
> +

[ ... ]

> +	quic_outq_wcharge(frame, sk);
> +	list_add_tail(&frame->list, head);
> +	if (!cork)
> +		quic_outq_transmit(sk, gfp);
> +}

[Severity: High]
Are control frames charged to the socket at all? quic_outq_wcharge()
charges quic_frame_size(frame). That function returns 0 for any frame
that has no payload bytes and no FIN:

net/quic/frame.h:quic_frame_size() {
	if (!frame->bytes && !frame->stream_fin)
		return 0;
	return frame->bytes + sizeof(*frame);
}

frame->bytes is only set for STREAM, CRYPTO and DATAGRAM frames. So no
control frame changes sk_wmem_alloc, sk_wmem_queued or sk_forward_alloc,
and control_list has no length limit.

When quic_outq_limit_check() returns true because the congestion window
is full, quic_outq_transmit_ctrl() breaks out of its loop and the frames
stay on control_list.

Later in the series, quic_frame_new_conn_id_process() calls
quic_outq_transmit_retire_conn_id() each time retire_prior_to advances.
That queues one RETIRE_CONNECTION_ID frame per retired CID:

quic_frame_new_conn_id_process()
  quic_outq_transmit_retire_conn_id()
    quic_outq_transmit_frame()
      quic_outq_ctrl_tail()      <- charges 0 bytes

Suppose a peer keeps sending NEW_CONNECTION_ID frames with increasing
seqno and retire_prior_to, and never sends ACKs. Can control_list then
grow without bound?

Without ACKs, inflight stays at the window and no loss is declared. PTO
probes send only one packet per backoff interval.

RFC 9000 Section 5.1.2 says an endpoint SHOULD limit the number of
RETIRE_CONNECTION_ID frames it has not yet had acknowledged. Should
control frames count against sk_sndbuf, or should the number of
outstanding RETIRE_CONNECTION_ID frames be capped?

[ ... ]

> diff --git a/net/quic/packet.c b/net/quic/packet.c
> index c8663e3042a84..f7b1495da5c59 100644
> --- a/net/quic/packet.c
> +++ b/net/quic/packet.c

[ ... ]

> @@ -935,12 +935,51 @@ int quic_packet_config(struct sock *sk, u8 level, u8 path)
>  	return quic_packet_route(sk);
>  }
>  
> +static int quic_packet_xmit(struct sock *sk, struct sk_buff *skb, gfp_t gfp);
> +
> +void quic_packet_flush_txq(struct sock *sk)
> +{

[ ... ]

> +	while ((skb = __skb_dequeue(head)) != NULL) {
> +		cb = QUIC_SKB_CB(skb);
> +		if (quic_packet_config(sk, cb->level, cb->path)) {
> +			kfree_skb(skb);
> +			continue;
> +		}
> +		cb->resume = 1; /* Mark this skb as encrypted before sending. */
> +		quic_packet_xmit(sk, skb, GFP_ATOMIC);
> +	}
> +	quic_packet_flush(sk);
> +}

[Severity: Low]
The skb stores only cb->path and cb->level, and the socket lock is not
held while an async AEAD request is pending. If path[cb->path] changes
during that time, is the packet routed using the new path state?

There seem to be two ways for path[1] to change before the completion
runs:

quic_timer_path_handler()
  quic_path_unbind(sk, paths, 1)      <- zeroes path[1] addresses

or PATH_RESPONSE processing calling quic_path_swap(), which swaps path[0]
and path[1].

When encryption completes, the packet is routed using whatever path[1]
holds at that point:

quic_packet_encrypt_done()
  quic_packet_flush_txq()
    quic_packet_config(sk, cb->level, 1)

After an unbind, the IPv4 lookup would use daddr 0, and
quic_v4_flow_route() would write the resolved source address back into
path[1].saddr.

After a swap, a packet built with the new DCID would be sent to the old
peer address.

Would it make sense to record the routing state when the packet is
submitted, or to drop the skb if the path has changed?

[ ... ]

> diff --git a/net/quic/stream.h b/net/quic/stream.h
> index 6e17b354e193a..791da0cf22230 100644
> --- a/net/quic/stream.h
> +++ b/net/quic/stream.h
> @@ -38,7 +38,7 @@ struct quic_stream {
>  		/* Sending-side stream level flow control */
>  		u64 last_max_bytes; /* Max send offset advertised by peer */
>  		u64 max_bytes;      /* Max offset allowed to send */
> -		u64 bytes;          /* Bytes already sent to peer */
> +		u64 bytes;          /* Bytes queued (flow-control offset) */
>  
>  		u32 errcode; /* App error code for RESET_STREAM */
>  		u32 frags;   /* STREAM frames sent but not yet acked */

[Severity: Low]
This isn't a bug, but should the frags comment be updated too?
quic_outq_stream_tail() increments the counter when the frame is queued
on stream_list, which may be before it is sent:

	stream->send.frags++;
	stream->send.bytes += frame->bytes;

[ ... ]

> @@ -0,0 +1,802 @@
> +// SPDX-License-Identifier: GPL-2.0-or-later
> +/* QUIC kernel implementation
> + * (C) Copyright Red Hat Corp. 2023
> + *
> + * This file is part of the QUIC kernel implementation
> + *
> + * Outgoing frame queue management.
> + *
> + * Written or modified by:
> + *    Xin Long <lucien.xin@gmail.com>
> + */
> +
> +#include "socket.h"
> +
> +/* Return true a frame can not be transmitted based on congestion control and
> + * Anti-Amplification.
> + */
> +static bool quic_outq_limit_check(struct sock *sk, struct quic_frame *frame)
> +{
> +	struct quic_path_group *paths = quic_paths(sk);
> +	struct quic_packet *packet = quic_packet(sk);
> +	struct quic_outqueue *outq = quic_outq(sk);
> +	u32 len;
> +
> +	/* If in single-packet mode, allow only one packet to transmit. */
> +	if (outq->single && outq->count)
> +		return true;
> +
> +	len = packet->len + frame->len + frame->padding;
> +	/* Such packets are padded to 1200 bytes later. */
> +	if ((frame->level == QUIC_CRYPTO_INITIAL &&
> +	     quic_frame_ack_eliciting(frame->type)) ||
> +	    quic_frame_path_validating(frame->type))
> +		len = max_t(u32, len, QUIC_MIN_UDP_PAYLOAD);
> +
> +	/* Enforce congestion control for ack-eliciting frames except PING. */
> +	if (!outq->single && quic_frame_ack_eliciting(frame->type) &&
> +	    !quic_frame_ping(frame->type)) {
> +		if (outq->inflight + len > outq->window)
> +			return true;
> +	}
> +
> +	/* rfc9000#section-21.1.1.1: Anti-amplification limit for server before
> +	 * path validation.
> +	 */
> +	if (quic_is_serv(sk) && !paths->validated) {
> +		if (paths->ampl_sndlen + len > paths->ampl_rcvlen * 3) {
> +			paths->blocked = 1;
> +			return true;
> +		}
> +	}
> +
> +	return false;
> +}
> +
> +/* Flush any appended frames or coalesced/bundled packets. */
> +static int quic_outq_transmit_flush(struct sock *sk, gfp_t gfp)
> +{
> +	struct quic_packet *packet = quic_packet(sk);
> +	struct quic_outqueue *outq = quic_outq(sk);
> +	int count = outq->count;
> +
> +	outq->count = 0;
> +	if (!quic_packet_empty(packet) &&
> +	    !quic_packet_create_and_xmit(sk, gfp) && packet->frames)
> +		count++;
> +	quic_packet_flush(sk);
> +
> +	return count;
> +}
> +
> +/* Transmits control frames at a given encryption level (Initial, Handshake,
> + * 1-RTT)).
> + */
> +static void quic_outq_transmit_ctrl(struct sock *sk, u8 level, gfp_t gfp)
> +{
> +	struct quic_pnspace *space = quic_pnspace(sk, level);
> +	struct quic_packet *packet = quic_packet(sk);
> +	struct quic_outqueue *outq = quic_outq(sk);
> +	struct quic_frame *frame, *next;
> +	struct list_head *head;
> +
> +	if (!quic_crypto(sk, level)->send_ready)
> +		return;
> +
> +	if (space->need_sack) {
> +		/* Transmit SACK (ACK for crypto space) first if needed. */
> +		if (!quic_outq_transmit_frame(sk, QUIC_FRAME_ACK, &level,
> +					      space->sack_path, true, gfp))
> +			space->need_sack = 0;
> +	}
> +
> +	head = &outq->control_list;
> +	list_for_each_entry_safe(frame, next, head, list) {
> +		if (!frame->level && level) /* Initial/Handshake before 1-RTT */
> +			break;
> +		if (frame->level != level)
> +			continue;
> +		quic_packet_config(sk, frame->level, frame->path);

[Severity: Medium]
quic_packet_config() returns the error from quic_packet_route() when
quic_flow_route() fails, for example after the route is removed or the
link goes down, or when the alternate path is unroutable. The loops in
quic_outq_transmit_ctrl(), quic_outq_transmit_dgram() and
quic_outq_transmit_stream() ignore that return value.

When that happens on an empty packet, quic_packet_tail() still moves
the frame onto packet->frame_list, quic_packet_create_and_xmit() gives
it a packet number, encrypts it and counts it as in flight, and then
quic_lower_xmit() frees the skb because sk_dst_get() returns NULL.

DATAGRAM, ACK, PING, PATH_CHALLENGE, PATH_RESPONSE and
CONNECTION_CLOSE frames are lost instead of staying on the queue for
the next attempt. quic_outq_transmit_stream() also decrements
stream_list_len and sets sent, which also pulls a pending delayed ACK
into the failing path, and quic_outq_transmit_flush() reports the
dropped packets as transmitted.

quic_packet_flush_txq() in this same patch does check the return
value. Should the transmit loops break out when quic_packet_config()
fails?

> +		if (quic_outq_limit_check(sk, frame))
> +			break;
> +		if (quic_packet_tail(sk, frame))
> +			continue; /* Frame appended. */
> +		/* Flush already appended frames before processing this one. */
> +		if (quic_packet_create_and_xmit(sk, gfp))
> +			break;
> +		if (packet->frames)
> +			outq->count++;
> +		next = frame; /* Re-append this frame. */
> +	}
> +}
> +
> +/* Applies pacing and Nagle’s algorithm. Returns true if sending should be
> + * delayed, false if immediate send.
> + */
> +static bool quic_outq_delay_check(struct sock *sk, u8 level, bool nodelay)
> +{
> +	struct quic_packet *packet = quic_packet(sk);
> +	struct quic_outqueue *outq = quic_outq(sk);
> +	u64 pacing_time;
> +
> +	if (level || outq->close_pending)
> +		return false; /* No delay for early data/closing conn */
> +
> +	pacing_time = quic_cong(sk)->pacing_time;
> +	if (pacing_time > ktime_get_ns()) { /* Delay data TX in PACE timer. */
> +		quic_timer_start(sk, QUIC_TIMER_PACE, pacing_time);
> +		return true;
> +	}
> +
> +	if (nodelay) /* If the frame is not the last part of a msg. */
> +		return false;
> +	/* If there’s already data queued in the packet, send immediately. */
> +	if (!quic_packet_empty(packet))
> +		return false;
> +	/* If Nagle is disabled via config or no data is in flight, and
> +	 * MSG_MORE isn't set, allow immediate send.
> +	 */
> +	if ((outq->stream_data_nodelay || !outq->inflight) &&
> +	    !outq->force_delay)
> +		return false;
> +	/* If enough stream data is available to build a full-sized packet,
> +	 * send immediately.
> +	 */
> +	if (outq->stream_list_len >= quic_packet_max_payload(packet))
> +		return false;
> +	return true; /* Otherwise, delay sending to coalesce more data. */
> +}
> +
> +/* Transmit application datagrams (QUIC DATAGRAM frames). */
> +static void quic_outq_transmit_dgram(struct sock *sk, gfp_t gfp)
> +{
> +	struct quic_packet *packet = quic_packet(sk);
> +	struct quic_outqueue *outq = quic_outq(sk);
> +	struct quic_frame *frame, *next;
> +	struct list_head *head;
> +
> +	if (!quic_crypto(sk, outq->data_level)->send_ready)
> +		return;
> +
> +	head = &outq->datagram_list;
> +	list_for_each_entry_safe(frame, next, head, list) {
> +		quic_packet_config(sk, outq->data_level, frame->path);
> +		if (quic_outq_limit_check(sk, frame))
> +			break;
> +		if (quic_outq_delay_check(sk, outq->data_level, true))
> +			break;
> +		if (quic_packet_tail(sk, frame))
> +			continue;
> +		if (quic_packet_create_and_xmit(sk, gfp))
> +			break;
> +		if (packet->frames)
> +			outq->count++;
> +		next = frame;
> +	}
> +}
> +
> +/* Applies stream and connection-level flow control. Returns 1 if blocked, 0
> + * otherwise.  Send a STREAM_DATA_BLOCKED or DATA_BLOCKED frame if blocked and
> + * sndblock is true.
> + */
> +int quic_outq_flow_control(struct sock *sk, struct quic_stream *stream,
> +			   u32 bytes, bool sndblock, gfp_t gfp)
> +{
> +	struct quic_outqueue *outq = quic_outq(sk);
> +	u8 frame, blocked = 0, transmit = 0;
> +
> +	/* Check connection-level flow control. */
> +	if (outq->bytes + bytes <= outq->max_bytes)
> +		goto stream_out;
> +
> +	/* Send a DATA_BLOCKED frame only after the previous one is ACKed, and
> +	 * max_bytes has been updated via a received MAX_DATA frame.
> +	 */
> +	if (!outq->max_bytes || outq->last_max_bytes < outq->max_bytes) {
> +		frame = QUIC_FRAME_DATA_BLOCKED;
> +		if (sndblock && !outq->data_blocked &&
> +		    !quic_outq_transmit_frame(sk, frame, outq, 0, true, gfp)) {
> +			outq->last_max_bytes = outq->max_bytes;
> +			outq->data_blocked = 1;
> +			transmit = 1;
> +		}
> +	}
> +	blocked = 1;
> +
> +stream_out:
> +	/* Check stream-level flow control. */
> +	if (stream->send.bytes + bytes <= stream->send.max_bytes)
> +		goto out;
> +
> +	/* Send a STREAM_DATA_BLOCKED frame only after the previous one is
> +	 * ACKed, and stream->send.max_bytes has been updated via a received
> +	 * MAX_STREAM_DATA frame.
> +	 */
> +	if (!stream->send.max_bytes ||
> +	    stream->send.last_max_bytes < stream->send.max_bytes) {
> +		frame = QUIC_FRAME_STREAM_DATA_BLOCKED;
> +		if (sndblock && !stream->send.data_blocked &&
> +		    !quic_outq_transmit_frame(sk, frame, stream, 0, true,
> +					      gfp)) {
> +			stream->send.last_max_bytes = stream->send.max_bytes;
> +			stream->send.data_blocked = 1;
> +			transmit = 1;
> +		}
> +	}
> +	blocked = 1;
> +
> +out:
> +	if (transmit)
> +		quic_outq_transmit(sk, gfp);
> +
> +	return blocked;
> +}
> +
> +/* Returns available writable space considering stream limits if stream is set,
> + * otherwise connection limits.
> + */
> +u64 quic_outq_wspace(struct sock *sk, struct quic_stream *stream)
> +{
> +	struct quic_outqueue *outq = quic_outq(sk);
> +	int wspace = sk_stream_wspace(sk);
> +	u64 len;
> +
> +	if (wspace <= 0 || outq->max_bytes <= outq->bytes)
> +		return 0;
> +	len = min_t(u64, wspace, outq->max_bytes - outq->bytes);
> +
> +	if (!stream)
> +		return len;
> +
> +	if (stream->send.max_bytes <= stream->send.bytes)
> +		return 0;
> +
> +	return min_t(u64, len, stream->send.max_bytes - stream->send.bytes);
> +}
> +
> +/* Sends stream data frames. */
> +static void quic_outq_transmit_stream(struct sock *sk, gfp_t gfp)
> +{
> +	struct quic_pnspace *space = quic_pnspace(sk, QUIC_CRYPTO_APP);
> +	struct quic_packet *packet = quic_packet(sk);
> +	struct quic_outqueue *outq = quic_outq(sk);
> +	struct quic_frame *frame, *next;
> +	struct list_head *head;
> +	bool sent = false;
> +
> +	/* Although frame->level is always App, stream data may need to be sent
> +	 * at App or Early level depending on key availability. Use
> +	 * outq->data_level to select the level.
> +	 */
> +	if (!quic_crypto(sk, outq->data_level)->send_ready)
> +		return;
> +
> +	head = &outq->stream_list;
> +	list_for_each_entry_safe(frame, next, head, list) {
> +		quic_packet_config(sk, outq->data_level, frame->path);
> +		if (quic_outq_limit_check(sk, frame))
> +			break;
> +		if (quic_outq_delay_check(sk, outq->data_level, frame->nodelay))
> +			break;
> +		if (quic_packet_tail(sk, frame)) {
> +			sent = true;
> +			outq->stream_list_len -= frame->len;
> +			continue;
> +		}
> +		if (quic_packet_create_and_xmit(sk, gfp))
> +			break;
> +		if (packet->frames)
> +			outq->count++;
> +		next = frame;
> +	}
> +
> +	/* Bundle an ACK frame if there is a pending delayed ACK. */
> +	if (sent && space->sack_pending) {
> +		space->need_sack = 1;
> +		space->sack_path = 0;
> +		space->sack_pending = 0;
> +		quic_outq_transmit_ctrl(sk, QUIC_CRYPTO_APP, gfp);
> +	}
> +}
> +
> +/* Sends all pending frames from outqueue. Returns the number of ACK-eliciting
> + * packets sent.
> + */
> +int quic_outq_transmit(struct sock *sk, gfp_t gfp)
> +{
> +	quic_outq_transmit_ctrl(sk, QUIC_CRYPTO_INITIAL, gfp);
> +	quic_outq_transmit_ctrl(sk, QUIC_CRYPTO_HANDSHAKE, gfp);
> +	quic_outq_transmit_ctrl(sk, QUIC_CRYPTO_APP, gfp);
> +
> +	quic_outq_transmit_dgram(sk, gfp);
> +	quic_outq_transmit_stream(sk, gfp);
> +
> +	return quic_outq_transmit_flush(sk, gfp);
> +}
> +
> +/* Frees socket send memory resources. */
> +static void quic_outq_data_wfree(int len, struct sock *sk)
> +{
> +	if (!len)
> +		return;
> +
> +	WARN_ON_ONCE(refcount_sub_and_test(len, &sk->sk_wmem_alloc));
> +	sk_wmem_queued_add(sk, -len);
> +	sk_mem_uncharge(sk, len);
> +
> +	if (sk_stream_wspace(sk) > 0)

[Severity: Medium]
quic_outq_data_wfree() calls sk->sk_write_space() as soon as any send
buffer space is free. There is no hysteresis like the
sk_stream_is_writeable() / sk_stream_min_wspace() check used by
sk_stream_write_space(), and no SOCK_NOSPACE gating. quic_write_space()
also skips sock_writeable() on purpose and wakes the waitqueue whenever
skwq_has_sleeper() is true.

Later in the series quic_outq_psent_sack_frames() calls this once per
acknowledged packet from the quic_outq_transmitted_sack() loop. That
means a bulk sender blocked on sk_sndbuf is woken after a single
~1200 byte frame is freed, queues one more frame and sleeps again. It
also means every ACKed packet takes wq->wait.lock in BH context when
any poll or epoll waiter is on sk->sk_wq, even if nobody is waiting
for send space.

Could the wakeup be gated on SOCK_NOSPACE and a minimum free space, the
way TCP does it? If the stream-limit waiters need an unconditional
wakeup, could they be woken from the place where the stream limit is
raised instead?

> +		sk->sk_write_space(sk);
> +}
> +
> +/* Charges memory to socket for new frame. */
> +static void quic_outq_data_wcharge(int len, struct sock *sk)
> +{
> +	if (!len)
> +		return;
> +
> +	refcount_add(len, &sk->sk_wmem_alloc);
> +	sk_wmem_queued_add(sk, len);
> +	sk_mem_charge(sk, len);
> +}
> +
> +static void quic_outq_wcharge(struct quic_frame *frame, struct sock *sk)
> +{
> +	struct quic_outqueue *outq = quic_outq(sk);
> +
> +	outq->unsent_bytes += frame->bytes;
> +	outq->unacked_bytes += frame->bytes;
> +	quic_outq_data_wcharge(quic_frame_size(frame), sk);
> +}
> +
> +/* Appends data to an existing stream frame at the tail of the stream_list if
> + * possible.
> + */
> +int quic_outq_stream_append(struct sock *sk, struct quic_msginfo *info,
> +			    bool pack)
> +{
> +	struct quic_stream_table *streams = quic_streams(sk);
> +	struct quic_outqueue *outq = quic_outq(sk);
> +	struct quic_stream *stream = info->stream;
> +	struct quic_frame *frame;
> +	struct list_head *head;
> +	int len, bytes;
> +
> +	head = &outq->stream_list;
> +	if (list_empty(head))
> +		return -ENOENT;
> +	/* Append only if it's the same stream, the frame is last part of a msg
> +	 * (i.e., !nodelay) and it hasn't been transmitted yet (number < 0).
> +	 */
> +	frame = list_last_entry(head, struct quic_frame, list);
> +	if (frame->stream != stream || frame->nodelay || frame->number >= 0)
> +		return -EINVAL;
> +
> +	len = frame->len;
> +	bytes = quic_frame_stream_append(sk, frame, info, pack);
> +	/* If append failed or this was a size probe, return immediately. */
> +	if (bytes < 0 || !pack)
> +		return bytes;
> +
> +	/* If FIN bit is now set and the stream was in SEND state, mark it SENT
> +	 * and clear active_stream_id if it matches.
> +	 */
> +	if (frame->type & QUIC_STREAM_BIT_FIN &&
> +	    stream->send.state == QUIC_STREAM_SEND_STATE_SEND) {
> +		if (streams->active_stream_id == stream->id)
> +			streams->active_stream_id = -1;
> +		stream->send.state = QUIC_STREAM_SEND_STATE_SENT;
> +	}
> +
> +	/* Update accounting. */
> +	stream->send.bytes += bytes;
> +
> +	outq->bytes += bytes;
> +	outq->stream_list_len += (frame->len - len);
> +	outq->unsent_bytes += bytes;
> +	outq->unacked_bytes += bytes;
> +	quic_outq_data_wcharge(bytes, sk);
> +
> +	return bytes;
> +}
> +
> +/* Queues a stream frame at the tail of the stream list and optionally triggers
> + * transmission.
> + */
> +void quic_outq_stream_tail(struct sock *sk, struct quic_frame *frame, bool cork)
> +{
> +	struct quic_stream_table *streams = quic_streams(sk);
> +	struct quic_stream *stream = frame->stream;
> +	struct quic_outqueue *outq = quic_outq(sk);
> +
> +	/* rfc9000#section-3.1:
> +	 *
> +	 * Sending the first STREAM or STREAM_DATA_BLOCKED frame causes a
> +	 * sending part of a stream to enter the "Send" state.
> +	 *
> +	 * After the application indicates that all stream data has been sent
> +	 * and a STREAM frame containing the FIN bit is sent, the sending part
> +	 * of the stream enters the "Data Sent" state.
> +	 */
> +	if (stream->send.state == QUIC_STREAM_SEND_STATE_READY)
> +		stream->send.state = QUIC_STREAM_SEND_STATE_SEND;
> +
> +	if (frame->type & QUIC_STREAM_BIT_FIN &&
> +	    stream->send.state == QUIC_STREAM_SEND_STATE_SEND) {
> +		/* Clear active_stream_id if it matches the finished stream. */
> +		if (streams->active_stream_id == stream->id)
> +			streams->active_stream_id = -1;
> +		stream->send.state = QUIC_STREAM_SEND_STATE_SENT;
> +	}
> +
> +	/* Update accounting. */
> +	stream->send.frags++;
> +	stream->send.bytes += frame->bytes;
> +
> +	outq->bytes += frame->bytes;
> +	outq->stream_list_len += frame->len;
> +	quic_outq_wcharge(frame, sk);
> +
> +	list_add_tail(&frame->list, &outq->stream_list);
> +	if (!cork) /* If not corked, trigger transmission immediately. */
> +		quic_outq_transmit(sk, GFP_KERNEL);
> +}
> +
> +/* Queues a datagram frame at the tail of the datagram list and optionally
> + * transmits.
> + */
> +void quic_outq_dgram_tail(struct sock *sk, struct quic_frame *frame, bool cork)
> +{
> +	quic_outq_wcharge(frame, sk);
> +	list_add_tail(&frame->list, &quic_outq(sk)->datagram_list);
> +	if (!cork)
> +		quic_outq_transmit(sk, GFP_KERNEL);
> +}
> +
> +/* Map level 0 (QUIC_CRYPTO_APP) to lowest priority. */
> +static u8 quic_level_prio(u8 level)
> +{
> +	return level ?: QUIC_CRYPTO_MAX;
> +}
> +
> +static u8 quic_frame_prio(u8 type)
> +{
> +	return !quic_frame_ping(type) * (1 + quic_frame_ack_eliciting(type));
> +}
> +
> +/* Queues a control frame in control_list in correct order and optionally
> + * transmits.
> + */
> +void quic_outq_ctrl_tail(struct sock *sk, struct quic_frame *frame, bool cork,
> +			 gfp_t gfp)
> +{
> +	struct list_head *head = &quic_outq(sk)->control_list;
> +	u8 f_prio, p_prio, frame_prio;
> +	struct quic_frame *pos;
> +
> +	/* Insert frame in priority order:
> +	 *
> +	 *   Initial (level == 1) > Handshake (level == 2) > Application
> +	 *   (level == 0); At same level: Ping > Non-ack-eliciting >
> +	 *   Ack-eliciting.
> +	 */
> +	f_prio = quic_level_prio(frame->level);
> +	frame_prio = quic_frame_prio(frame->type);
> +	list_for_each_entry(pos, head, list) {
> +		p_prio = quic_level_prio(pos->level);
> +
> +		if (f_prio > p_prio)
> +			continue;
> +		if (f_prio < p_prio) {
> +			head = &pos->list;
> +			break;
> +		}
> +		if (frame_prio < quic_frame_prio(pos->type)) {
> +			head = &pos->list;
> +			break;
> +		}
> +	}
> +
> +	quic_outq_wcharge(frame, sk);
> +	list_add_tail(&frame->list, head);
> +	if (!cork)
> +		quic_outq_transmit(sk, gfp);
> +}
> +
> +/* Transmit a probe packet (PING frame with padding) to assist with PLPMTUD. */
> +void quic_outq_transmit_probe(struct sock *sk, gfp_t gfp)
> +{
> +	struct quic_pnspace *space = quic_pnspace(sk, QUIC_CRYPTO_APP);
> +	u32 taglen = quic_packet_taglen(quic_packet(sk));
> +	struct quic_path_group *paths = quic_paths(sk);
> +	struct quic_probeinfo info = {};
> +	u32 pathmtu;
> +
> +	if (!quic_is_established(sk))
> +		return;
> +
> +	/* Save the packet number used for confirming the probe via ACK. */
> +	pathmtu = quic_path_pl_send(paths, space->next_pn);
> +	if (pathmtu) /* Pathmtu may drop if probe failures exceeds. */
> +		quic_packet_mss_update(sk, pathmtu + taglen);
> +	/* Set probe packet size and encryption level. */
> +	info.size = paths->pl.probe_size;
> +	info.level = QUIC_CRYPTO_APP;
> +	if (quic_outq_transmit_frame(sk, QUIC_FRAME_PING, &info, 0, false, gfp))
> +		paths->pl.number = 0;
> +
> +	/* Restart the PLPMTUD timer for future probes if this one fails. */
> +	quic_timer_reset(sk, QUIC_TIMER_PMTU, paths->plpmtud_interval);
> +}
> +
> +/* Queue and send a CONNECTION_CLOSE frame to terminate the connection. */
> +void quic_outq_transmit_close(struct sock *sk, u8 type, u32 errcode, u8 level)
> +{
> +	struct quic_outqueue *outq = quic_outq(sk);
> +	gfp_t gfp = GFP_KERNEL;
> +
> +	outq->close_errcode = errcode;
> +	outq->close_frame = type;
> +
> +	quic_outq_transmit_frame(sk, QUIC_FRAME_CONNECTION_CLOSE, &level, 0,
> +				 false, gfp);
> +	quic_set_state(sk, QUIC_SS_CLOSED);
> +}
> +
> +/* Send an application-level CONNECTION_CLOSE frame, typically called by
> + * close() or shutdown().
> + */
> +void quic_outq_transmit_app_close(struct sock *sk)
> +{
> +	struct quic_outqueue *outq = quic_outq(sk);
> +	gfp_t gfp = GFP_KERNEL;
> +	u8 type, level;
> +
> +	if (quic_is_closed(sk) || quic_is_listen(sk))
> +		return;
> +
> +	if (quic_is_establishing(sk)) {
> +		/* Handshake in progress: send in INITIAL/HANDSHAKE packets. */
> +		level = quic_paths(sk)->validated ? QUIC_CRYPTO_HANDSHAKE :

[Severity: Medium]
quic_outq_transmit_app_close() and quic_timer_path_handler() both
pick the handshake level from paths->validated. That flag tracks
address validation rather than key availability, while
quic_outq_transmit_ctrl() only sends frames at a level whose
quic_crypto(sk, level)->send_ready is set.

Later in the series, when a client processes the server's first
Handshake packet and that packet carries no Handshake ACK,
paths->validated stays 0 while quic_outq_space_discard() drops the
Initial keys and clears send_ready for QUIC_CRYPTO_INITIAL. Handshake
send_ready is already 1 at that point.

If the client's TLS handshake then fails, for example on a bad server
certificate, and the application closes the socket, the
CONNECTION_CLOSE carrying the TLS alert is queued at
QUIC_CRYPTO_INITIAL. quic_outq_transmit_ctrl() returns early for that
level, so the TLS alert never reaches the peer, which only notices when
its idle timer fires. The keepalive PING in quic_timer_path_handler()
is queued at the same unsendable level.

Should both places pick the level from
quic_crypto(sk, QUIC_CRYPTO_HANDSHAKE)->send_ready instead of
paths->validated?

> +						    QUIC_CRYPTO_INITIAL;
> +		type = QUIC_FRAME_CONNECTION_CLOSE;
> +		/* Keep a TLS alert (rfc9001#section-4.8). */
> +		if (outq->close_errcode < QUIC_TRANSPORT_ERROR_CRYPTO ||
> +		    outq->close_errcode > QUIC_TRANSPORT_ERROR_CRYPTO + 0xff)
> +			outq->close_errcode = QUIC_TRANSPORT_ERROR_APPLICATION;
> +		goto out;
> +	}
> +
> +	level = QUIC_CRYPTO_APP;
> +	type = QUIC_FRAME_CONNECTION_CLOSE_APP;
> +	outq->close_pending = 1;
> +	quic_outq_transmit(sk, gfp); /* Flush before sending close frame. */
> +
> +out:
> +	quic_outq_transmit_frame(sk, type, &level, 0, false, gfp);
> +}
> +
> +/* Initiate probing of an alternative QUIC path to support path migration. */
> +int quic_outq_probe_path_alt(struct sock *sk, bool cork, gfp_t gfp)
> +{
> +	struct quic_conn_id_set *id_set = quic_dest(sk);
> +	struct quic_path_group *paths = quic_paths(sk);
> +	u64 number, timeout;
> +	int err;
> +
> +	/* Try to select an alternate connection ID for the new path. */

[Severity: Medium]
quic_path_unbind() resets alt_state to QUIC_PATH_ALT_NONE, but
quic_dest(sk)->alt, which quic_conn_id_select_alt() set when the probe
started from quic_outq_probe_path_alt() or, later in the series, from
quic_packet_path_alt_process(), is left in place. The success path in
quic_packet_path_alt_process() does call
quic_conn_id_set_alt(quic_dest(sk), NULL), and nothing else seems to
clear it on failure.

With id_set->alt still set, quic_conn_id_select_alt() returns true
immediately, so the next quic_outq_probe_path_alt() reuses that CID
instead of picking an unused one or sending RETIRE_CONNECTION_ID. After
a failed NAT rebinding probe, id_set->alt equals id_set->active, so a
later active migration would probe the new path with the currently
active DCID, which RFC 9000 Section 9.5 does not allow.

It also looks like quic_sock_set_connection_id() returns -EAGAIN while
id_set->alt is non-NULL, so userspace cannot update or retire
destination connection IDs until some later migration succeeds, even
though no migration is in progress.

Should the failure path here also clear the alternate destination CID?

> +	if (!quic_conn_id_select_alt(id_set, false)) {
> +		/* If a probe is already pending, we cannot proceed. */
> +		if (quic_path_alt_state(paths, QUIC_PATH_ALT_PENDING))
> +			return -EINVAL;
> +
> +		/* No alternate ID available; retire the old connection ID and
> +		 * request a new connection ID to prepare for migration.
> +		 */
> +		number = quic_conn_id_first_number(id_set);
> +		err = quic_outq_transmit_frame(sk,
> +					       QUIC_FRAME_RETIRE_CONNECTION_ID,
> +					       &number, 0, cork, gfp);
> +		if (err)
> +			return err;
> +
> +		/* Mark path migration as pending. */
> +		quic_path_set_alt_state(paths, QUIC_PATH_ALT_PENDING);
> +		return 0;
> +	}
> +
> +	/* Alternate connection ID selected; start active probing. */
> +	quic_path_set_alt_state(paths, QUIC_PATH_ALT_PROBING);
> +	paths->ecn_probes = 0;
> +	INET_ECN_dontxmit(sk);
> +	/* Send PATH_CHALLENGE frame on the new path and reset path timer. */
> +	quic_outq_transmit_frame(sk, QUIC_FRAME_PATH_CHALLENGE, NULL, 1, cork,
> +				 gfp);
> +
> +	timeout = max_t(u32, quic_cong(sk)->pto * 2, QUIC_MIN_PATH_TIMEOUT);
> +	quic_timer_reset(sk, QUIC_TIMER_PATH, timeout);
> +	return 0;
> +}
> +
> +/* Create and queue a QUIC control frame for transmission.
> + *
> + * This function creates a new quic_frame with the given type and data, sets
> + * the path for the frame, and appends it to the control frame queue.
> + */
> +int quic_outq_transmit_frame(struct sock *sk, u8 type, void *data, u8 path,
> +			     bool cork, gfp_t gfp)
> +{
> +	struct quic_frame *frame;
> +
> +	frame = quic_frame_create(sk, type, data, gfp);
> +	if (IS_ERR(frame))
> +		return PTR_ERR(frame);
> +
> +	frame->path = path;
> +	quic_outq_ctrl_tail(sk, frame, cork, gfp);
> +	return 0;
> +}
> +
> +/* Send NEW_CONNECTION_ID frames.
> + *
> + * This function sends multiple NEW_CONNECTION_ID frames for any connection IDs
> + * with sequence numbers between (last known + 1) and (max_count + prior - 1).
> + */
> +int quic_outq_transmit_new_conn_id(struct sock *sk, u64 prior, u8 path,
> +				   bool cork, gfp_t gfp)
> +{
> +	struct quic_conn_id_set *id_set = quic_source(sk);
> +	u64 max, seqno;
> +	int err;
> +
> +	/* Compute the maximum sequence number to send. */
> +	max = id_set->max_count + prior;
> +	for (seqno = quic_conn_id_last_number(id_set) + 1; seqno < max;
> +	     seqno++) {
> +		err = quic_outq_transmit_frame(sk, QUIC_FRAME_NEW_CONNECTION_ID,
> +					       &prior, path, true, gfp);
> +		if (err)
> +			return err;
> +	}
> +	if (!cork)
> +		quic_outq_transmit(sk, gfp);
> +	return 0;
> +}
> +
> +/* Send RETIRE_CONNECTION_ID frames.
> + *
> + * This function queues RETIRE_CONNECTION_ID frames for all sequence numbers
> + * from the first known ID up to the specified prior sequence number.
> + */
> +int quic_outq_transmit_retire_conn_id(struct sock *sk, u64 prior, u8 path,
> +				      bool cork, gfp_t gfp)
> +{
> +	struct quic_conn_id_set *id_set = quic_dest(sk);
> +	u64 seqno;
> +	int err;
> +
> +	for (seqno = quic_conn_id_first_number(id_set); seqno < prior;
> +	     seqno++) {
> +		err = quic_outq_transmit_frame(sk,
> +					       QUIC_FRAME_RETIRE_CONNECTION_ID,
> +					       &seqno, path, true, gfp);
> +		if (err)
> +			return err;
> +	}
> +	if (!cork)
> +		quic_outq_transmit(sk, gfp);
> +	return 0;
> +}
> +
> +/* Configure outqueue from transport parameters. */
> +void quic_outq_set_param(struct sock *sk, struct quic_transport_param *p)
> +{
> +	struct quic_outqueue *outq = quic_outq(sk);
> +	struct quic_cong *cong = quic_cong(sk);
> +
> +	if (!p->remote)
> +		return;
> +
> +	outq->disable_compatible_version = !!p->disable_compatible_version;
> +	outq->disable_1rtt_encryption = !!p->disable_1rtt_encryption;
> +	outq->max_datagram_frame_size = p->max_datagram_frame_size;
> +	outq->max_udp_payload_size = p->max_udp_payload_size;
> +	outq->ack_delay_exponent = p->ack_delay_exponent;
> +	outq->max_idle_timeout = p->max_idle_timeout;
> +	outq->grease_quic_bit = !!p->grease_quic_bit;
> +	outq->stateless_reset = !!p->stateless_reset;
> +	outq->max_ack_delay = p->max_ack_delay;
> +	outq->max_data = p->max_data;
> +
> +	outq->max_bytes = outq->max_data;
> +	cong->max_ack_delay = outq->max_ack_delay;
> +
> +	/* max_datagram_frame_size or max_udp_payload_size changed; reset
> +	 * socket route so quic_packet_route() recalculates MSS.
> +	 */
> +	__sk_dst_reset(sk);
> +	quic_packet_route(sk);
> +}
> +
> +/* Populate transport parameters from outqueue. */
> +void quic_outq_get_param(struct sock *sk, struct quic_transport_param *p)
> +{
> +	struct quic_outqueue *outq = quic_outq(sk);
> +
> +	if (!p->remote)
> +		return;
> +
> +	p->disable_compatible_version = outq->disable_compatible_version;
> +	p->disable_1rtt_encryption = outq->disable_1rtt_encryption;
> +	p->max_datagram_frame_size = outq->max_datagram_frame_size;
> +	p->max_udp_payload_size = outq->max_udp_payload_size;
> +	p->ack_delay_exponent = outq->ack_delay_exponent;
> +	p->max_idle_timeout = outq->max_idle_timeout;
> +	p->grease_quic_bit = outq->grease_quic_bit;
> +	p->stateless_reset = outq->stateless_reset;
> +	p->max_ack_delay = outq->max_ack_delay;
> +	p->max_data = outq->max_data;
> +}
> +
> +void quic_outq_init(struct sock *sk)
> +{
> +	struct quic_outqueue *outq = quic_outq(sk);
> +
> +	outq->ack_delay_exponent = QUIC_DEF_ACK_DELAY_EXPONENT;
> +
> +	INIT_LIST_HEAD(&outq->stream_list);
> +	INIT_LIST_HEAD(&outq->control_list);
> +	INIT_LIST_HEAD(&outq->datagram_list);
> +}
> +
> +/* Purge frames from an outq list: only those for a given stream, or all if
> + * stream is NULL.
> + */
> +void quic_outq_list_purge(struct sock *sk, struct list_head *head,
> +			  struct quic_stream *stream)
> +{
> +	struct quic_outqueue *outq = quic_outq(sk);
> +	struct quic_frame *frame, *next;
> +	int len = 0, bytes = 0;
> +
> +	list_for_each_entry_safe(frame, next, head, list) {
> +		if (stream) {
> +			if (frame->stream != stream)
> +				continue;
> +			/* Purge the frames only after the corresponding stream
> +			 * side closes.
> +			 */
> +			if (quic_frame_recv_ctrl(frame->type)) {
> +				if (stream->recv.state <
> +				    QUIC_STREAM_RECV_STATE_RECVD)
> +					continue;
> +			} else {
> +				if (stream->send.state <
> +				    QUIC_STREAM_SEND_STATE_RECVD)
> +					continue;
> +			}
> +		}
> +
> +		if (head == &outq->stream_list)
> +			outq->stream_list_len -= frame->len;
> +		if (frame->number < 0)
> +			outq->unsent_bytes -= frame->bytes;
> +
> +		len += quic_frame_size(frame);
> +		bytes += frame->bytes;
> +		list_del_init(&frame->list);
> +		quic_frame_put(frame);
> +	}
> +	outq->unacked_bytes -= bytes;
> +	quic_outq_data_wfree(len, sk);
> +}
> +
> +void quic_outq_free(struct sock *sk)
> +{
> +	struct quic_outqueue *outq = quic_outq(sk);
> +
> +	quic_outq_list_purge(sk, &outq->datagram_list, NULL);
> +	quic_outq_list_purge(sk, &outq->control_list, NULL);
> +	quic_outq_list_purge(sk, &outq->stream_list, NULL);
> +	kfree(outq->close_phrase);
> +	outq->close_phrase = NULL;
> +}

[Severity: High]
QUIC_STREAM_SEND_STATE_RESET_SENT is 4 and
QUIC_STREAM_SEND_STATE_RECVD is 3, so this check treats RESET_SENT as a
closed send side. RESET_SENT is not terminal though; quic_stream_put()
waits for RECVD or RESET_RECVD.

Later in the series quic_outq_transmit_reset_stream(), called for a
local reset or from quic_frame_stop_sending_process(), sets
RESET_SENT and queues a RESET_STREAM frame with frame->stream set to
the stream. If the receive half of the same bidirectional stream then
finishes, through a FIN in quic_inq_stream_tail() or a peer
RESET_STREAM in quic_frame_reset_stream_process(), the stream's frames
are purged from control_list and transmitted_list with
quic_outq_list_purge().

quic_frame_recv_ctrl(QUIC_FRAME_RESET_STREAM) is false, the send state
check passes, and the RESET_STREAM frame is freed:

- If it was still on control_list, for example corked while handling
  STOP_SENDING and FIN in the same packet, it is never sent.

- If it was on transmitted_list, it is never retransmitted on loss, and
  quic_outq_psent_sack_frames() skips quic_frame_ack() for it because
  its list node is empty.

Either way send.state never reaches RESET_RECVD, so quic_stream_put()
never frees the stream and its MAX_STREAMS slot stays used for the
lifetime of the connection. A peer that cancels bidirectional streams
the way HTTP/3 does can hit this routinely.

Should the send side test here match quic_stream_put() and only treat
RECVD and RESET_RECVD as closed?

[Severity: Low]
quic_packet_taglen() returns packet->taglen only when packet->level is
QUIC_CRYPTO_APP, and QUIC_TAG_LEN otherwise. The probe is always sent
at QUIC_CRYPTO_APP, but packet->level here is whatever the last
configured or processed packet left behind. On an established client
that has just handled a Handshake packet before HANDSHAKE_DONE, that is
still QUIC_CRYPTO_HANDSHAKE.

If disable_1rtt_encryption was negotiated, packet->taglen is 0, so
taglen comes out as 16. When quic_path_pl_send() returns a fallback
pathmtu after QUIC_MAX_PROBES failures, the MSS passed to
quic_packet_mss_update() is then 16 bytes larger than the path allows.

Later in the series quic_packet_rcv_err_pmtu() sets packet->level to
QUIC_CRYPTO_APP before calling quic_packet_taglen(). Should
quic_outq_transmit_probe() use packet->taglen directly here, or set the
level the same way?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/cover.1797120240.git.lucien.xin%40gmail.com
