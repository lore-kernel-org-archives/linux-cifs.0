Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797206783;
	b=V7T9K80PsCki48n+pLZxqFQMGbDz5NExxj8J+z40YdI3SfZciF7KjpjzBiHiOky+oT8a
	 fQy5OlT6+OdIB1NB9FUoKNUMWvAjX/VYhOICKc4vt87W8qDM2lmFpT9q0EBwpXWM50yUR
	 vyV5FOlqCLNBC07NJtSvZW4sT9mGIRRtF9v49VnTlL54HQUUTTgZRDIgThwqNg9hfCZGr
	 KZ/A6EqLRWH3euH+p9IwviSjoigoGfiusXTcwZku7oC7h1cOq9vbrR6FKjRtOn7AiE8Rk
	 cIXvU6y2ttgmrRbIWnY9WxSPqBupId8hrT/rzi+XfR1gFOlu7UVE8AjzA8XRy/DzqCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797206783;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=dJuu2dEDDogmaNH2iI+9GPERu4kdAIEpIUOlK8f6JFE=;
	b=pNXURGppe2Wz4c1/2vNgFA+9Qp3HNwYITLFuWOmPxJJ50OTq5F2VQewBTYJQWBAkD0lO
	 b2KwiK/DxjM5l9sFQmT0Cuh9NbB5XkB1Bf0dYX8BsGAeENpKCe4aIwZCkPD5G9eQbrXAc
	 5b12X45TAxdXa2IKBwdIjr5PPX5nlSYJZbigzy+Y1tSOu9dsdNhfxhq/zGN+ri/x5Y23U
	 TGvERTefjAb1aA4QnNogUnxnM/d+oM0kWiJ/476StgDgz1gEqvVdZBRZXf13zjQp0k+QM
	 DsVVVP5TUk/CEM4Ds7yBbReX+pHJvsMsqV/rfY1awNzY2LsBE1jD3W4kgzdASIkUF1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N14oGl5N;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D868606A31D
	for <linux-cifs@vger.kernel.org>; Mon, 14 Dec 2026 00:06:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N14oGl5N
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1C6D51F00936;
	Mon, 14 Dec 2026 00:06:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797206783;
	bh=dJuu2dEDDogmaNH2iI+9GPERu4kdAIEpIUOlK8f6JFE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=N14oGl5N9kTEmTd7Yh74aNilYXssu1hpIJIeLRhUXaK49vul5Or7j7phdAOTVc57v
	 5S5MCsCfUioL1suUz4AIQH2fl79dHGTqcZ2vzemqooKPgzpOyNCVobmrGqyUk1iXpH
	 td3iPGwaSpZ88COTcgYIHGnUk4pda29arSBGLMC20lOgllE6diA+MjGaQJDg2lhbLY
	 ZxIJt8KUUFNlILeBEnhqzTyPQfAXnIR93LyjKCnjiMADi6SUneD7ROvkKf8IxSj6EG
	 t6mR9+MxDXLnkKCZMtLLP0HXb5lBVUdaBZ7oCdnw9ceUF/QrHnr4kcR8clMiKiH5e/
	 z+jhwhLNSDqSQ==
Message-ID: <sashiko-outbox-267465@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next 02/15] quic: implement outqueue transmission
 and flow control
Reply-To: sashiko-reviews@lists.linux.dev
To: "Xin Long" <lucien.xin@gmail.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <94ca1d64b2e7684116f132ec9172060c62d0e004.1797120240.git.lucien.xin@gmail.com>
References: <cover.1797120240.git.lucien.xin@gmail.com>
 <94ca1d64b2e7684116f132ec9172060c62d0e004.1797120240.git.lucien.xin@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 00:06:22 +0000

Thank you for your contribution! Sashiko AI review found 11 potential
issues to consider:
- [High] quic: quic_outq_list_purge() purges active RESET_STREAM frames
- [High] quic: NULL deref in quic_v6_flow_route() on unbound path in
  flush_txq()
- [Medium] quic: wrong handshake level in app close and path keepalive
- [Medium] quic: outqueue transmit loops ignore quic_packet_config()
  errors
- [Medium] quic: O(N^2) forward scan in quic_outq_ctrl_tail() for APP
  control frames
- [Medium] quic: single-packet-per-hrtimer pacing stall in
  quic_outq_delay_check()
- [Medium] quic: unconditional sk_write_space() wakeups in
  quic_outq_data_wfree()
- [Medium] quic: quic_packet_config() switches path without flushing
  packet->head
- [Medium] quic: quic_timer_path_handler() leaves stale dest alt CID set
  on failure
- [Low] quic: quic_outq_transmit_probe() uses stale packet->level for
  taglen
- [Low] quic: 32-bit overflow in anti-amplification check in
  quic_outq_limit_check()
--

commit c7bee449929d6813ad7038658ada2a2a56e9cd8a
Author: Xin Long <lucien.xin@gmail.com>

quic: implement outqueue transmission and flow control

This commit adds struct quic_outqueue and its transmission, queuing, and
flow-control helpers, along with deferred TX queue flushing and path,
PLPMTUD, and pacing timer handlers.

> diff --git a/net/quic/outqueue.c b/net/quic/outqueue.c
> new file mode 100644
> index 0000000000000..5a6b48acbb22b
> --- /dev/null
> +++ b/net/quic/outqueue.c
> @@ -0,0 +1,802 @@

[ ... ]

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
> +			paths->blocked =3D 1;
> +			return true;
> +		}
> +	}

[Severity: Low]
Can paths->ampl_rcvlen * 3 or paths->ampl_sndlen + len overflow u32 here?

Both fields in struct quic_path_group are u32 and grow monotonically while
!paths->validated.  Once paths->ampl_rcvlen exceeds U32_MAX / 3, the
multiplication wraps and falsely sets paths->blocked =3D 1, stalling the
server handshake.  Widening this comparison and the outq->inflight + len
check above to u64 would avoid 32-bit wraparound.

[ ... ]

> +	head =3D &outq->control_list;
> +	list_for_each_entry_safe(frame, next, head, list) {
> +		if (!frame->level && level) /* Initial/Handshake before 1-RTT */
> +			break;
> +		if (frame->level !=3D level)
> +			continue;
> +		quic_packet_config(sk, frame->level, frame->path);
> +		if (quic_outq_limit_check(sk, frame))
> +			break;

[Severity: Medium]
Should the return value of quic_packet_config() be checked here, as well
as in quic_outq_transmit_dgram() and quic_outq_transmit_stream()?

When routing fails in quic_flow_route() (for example after a route is
deleted or an interface goes down), ignoring the error lets the loop
dequeue frames into packet->frame_list, encrypt them, and then silently
drop the skb in quic_lower_xmit() when sk_dst_get(sk) is NULL.
Non-retransmittable frames such as DATAGRAM, ACK, or PATH_CHALLENGE are
permanently lost instead of staying queued, and
quic_outq_transmit_stream() decrements stream_list_len and triggers a
spurious delayed ACK.

[ ... ]

> +static bool quic_outq_delay_check(struct sock *sk, u8 level, bool nodela=
y)
> +{
> +	struct quic_packet *packet =3D quic_packet(sk);
> +	struct quic_outqueue *outq =3D quic_outq(sk);
> +	u64 pacing_time;
> +
> +	if (level || outq->close_pending)
> +		return false; /* No delay for early data/closing conn */
> +
> +	pacing_time =3D quic_cong(sk)->pacing_time;
> +	if (pacing_time > ktime_get_ns()) { /* Delay data TX in PACE timer. */
> +		quic_timer_start(sk, QUIC_TIMER_PACE, pacing_time);
> +		return true;
> +	}

[Severity: Medium]
Won't this cap paced transmission to one MSS packet per hrtimer wakeup?

quic_cong_update_pacing_time() sets cong->pacing_time to at least
now + len_ns / 2 after every single packet, so the next iteration of
quic_outq_transmit_stream() or quic_outq_transmit_dgram() immediately sees
pacing_time > ktime_get_ns(), arms QUIC_TIMER_PACE, and breaks out of the
loop with no burst allowance.  When hrtimer wakeup latency exceeds the
per-packet pacing interval, bulk throughput is throttled to one packet per
timer firing with continuous softirq churn.

It also calls ktime_get_ns() on every frame even when pacing_time is 0.

[ ... ]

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
> +		sk->sk_write_space(sk);
> +}

[Severity: Medium]
Can calling sk->sk_write_space(sk) whenever sk_stream_wspace(sk) > 0 cause
wakeup storms and waitqueue lock contention?

quic_write_space() does not check sock_writeable() or SOCK_NOSPACE, so it
takes wq->wait.lock and wakes sleepers on sk->sk_wq on every call.  When
sk_sndbuf is saturated, freeing a single frame wakes blocked writers only
for them to send one frame and sleep again, and every ACKed packet wakes
unrelated readers or epoll waiters sleeping on sk->sk_wq.  Gating the
wakeup on sk_stream_is_writeable() or SOCK_NOSPACE would avoid this.

[ ... ]

> +	f_prio =3D quic_level_prio(frame->level);
> +	frame_prio =3D quic_frame_prio(frame->type);
> +	list_for_each_entry(pos, head, list) {
> +		p_prio =3D quic_level_prio(pos->level);
> +
> +		if (f_prio > p_prio)
> +			continue;
> +		if (f_prio < p_prio) {
> +			head =3D &pos->list;
> +			break;
> +		}
> +		if (frame_prio < quic_frame_prio(pos->type)) {
> +			head =3D &pos->list;
> +			break;
> +		}
> +	}
> +
> +	quic_outq_wcharge(frame, sk);
> +	list_add_tail(&frame->list, head);

[Severity: Medium]
Does inserting APP-level ACK-eliciting control frames walk the entire
control_list every time?

quic_level_prio(QUIC_CRYPTO_APP) returns the maximum value QUIC_CRYPTO_MAX
and quic_frame_prio() returns the maximum value 2 for ACK-eliciting
non-PING frames, so the forward scan can never break early and always
traverses the whole list just to append at the tail.  Because
quic_frame_size() returns 0 for control frames, control_list depth is not
bounded by sk_sndbuf; while cwnd-limited, queueing N frames like
MAX_STREAM_DATA or RESET_STREAM costs O(N^2) under the socket lock.
Scanning in reverse or skipping the scan for lowest-priority frames would
make the common append O(1).

[ ... ]

> +void quic_outq_transmit_probe(struct sock *sk, gfp_t gfp)
> +{
> +	struct quic_pnspace *space =3D quic_pnspace(sk, QUIC_CRYPTO_APP);
> +	u32 taglen =3D quic_packet_taglen(quic_packet(sk));
> +	struct quic_path_group *paths =3D quic_paths(sk);
> +	struct quic_probeinfo info =3D {};
> +	u32 pathmtu;
> +
> +	if (!quic_is_established(sk))
> +		return;
> +
> +	/* Save the packet number used for confirming the probe via ACK. */
> +	pathmtu =3D quic_path_pl_send(paths, space->next_pn);
> +	if (pathmtu) /* Pathmtu may drop if probe failures exceeds. */
> +		quic_packet_mss_update(sk, pathmtu + taglen);

[Severity: Low]
Can quic_packet_taglen(quic_packet(sk)) return the wrong tag length here?

quic_packet_taglen() only returns packet->taglen when packet->level =3D=3D
QUIC_CRYPTO_APP and falls back to QUIC_TAG_LEN (16) otherwise.  If
disable_1rtt_encryption is negotiated (packet->taglen =3D=3D 0) and a prior
Handshake packet left packet->level non-zero on an established client,
this inflates the fallback MSS passed to quic_packet_mss_update() by
16 bytes.  Reading quic_packet(sk)->taglen directly would avoid relying on
packet->level.

[ ... ]

> +	if (quic_is_establishing(sk)) {
> +		/* Handshake in progress: send in INITIAL/HANDSHAKE packets. */
> +		level =3D quic_paths(sk)->validated ? QUIC_CRYPTO_HANDSHAKE :
> +						    QUIC_CRYPTO_INITIAL;

[Severity: Medium]
Should this check quic_crypto(sk, QUIC_CRYPTO_HANDSHAKE)->send_ready
instead of quic_paths(sk)->validated (and likewise in
quic_timer_path_handler())?

Address validation does not track encryption key availability.  When a
client processes the server's first Handshake packet without a Handshake
ACK, paths->validated stays 0 while Initial keys are discarded
(send_ready =3D 0) and Handshake keys are ready (send_ready =3D 1).  If the
client then aborts the handshake (for example on a certificate error) and
closes the socket, quic_outq_transmit_app_close() queues the TLS alert
CONNECTION_CLOSE at QUIC_CRYPTO_INITIAL, where quic_outq_transmit_ctrl()
returns early because send_ready is 0.  Handshake keepalive PINGs in
quic_timer_path_handler() are dropped the same way.

[ ... ]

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

[Severity: High]
Does the else branch mistakenly purge active QUIC_FRAME_RESET_STREAM
frames while stream->send.state is QUIC_STREAM_SEND_STATE_RESET_SENT?

In include/uapi/linux/quic.h, QUIC_STREAM_SEND_STATE_RESET_SENT (4) is
greater than QUIC_STREAM_SEND_STATE_RECVD (3), even though RESET_SENT is
not terminal (quic_stream_put() waits for RECVD or RESET_RECVD).  When
the send side of a bidirectional stream is reset and the receive side then
finishes (e.g., via FIN or peer RESET_STREAM), purging receive control
frames hits this else branch for the pending QUIC_FRAME_RESET_STREAM
frame, evaluates 4 < 3 as false, and unlinks and frees it.  The
RESET_STREAM frame is then never sent or acknowledged, leaving the stream
stuck in RESET_SENT and leaking the stream and its MAX_STREAMS slot until
the connection closes.

[ ... ]

> diff --git a/net/quic/packet.c b/net/quic/packet.c
> index c8663e3042a84..f7b1495da5c59 100644
> --- a/net/quic/packet.c
> +++ b/net/quic/packet.c

[ ... ]

> @@ -935,12 +935,51 @@ int quic_packet_config(struct sock *sk, u8 level, u=
8 path)
>  	return quic_packet_route(sk);
>  }
> =20
> +static int quic_packet_xmit(struct sock *sk, struct sk_buff *skb, gfp_t =
gfp);
> +
> +void quic_packet_flush_txq(struct sock *sk)
> +{
> +	struct sk_buff_head *head;
> +	struct quic_skb_cb *cb;
> +	struct sk_buff *skb;
> +
> +	head =3D &sk->sk_write_queue;
> +	if (quic_is_closed(sk)) { /* Socket closed: drop all pending skbs. */
> +		__skb_queue_purge(head);
> +		return;
> +	}
> +
> +	while ((skb =3D __skb_dequeue(head)) !=3D NULL) {
> +		cb =3D QUIC_SKB_CB(skb);
> +		if (quic_packet_config(sk, cb->level, cb->path)) {
> +			kfree_skb(skb);
> +			continue;
> +		}

[Severity: High]
Can this trigger a NULL pointer dereference in quic_v6_flow_route() when
an async-encrypted skb for path 1 is flushed after path 1 is unbound?

If quic_crypto_encrypt() returns -EINPROGRESS for a path-1 packet and
quic_timer_path_handler() then drops path 1 via quic_path_unbind(),
paths->path[1].daddr and saddr are zeroed (sa_family =3D=3D 0) while the skb
still carries cb->path =3D=3D 1.  In quic_release_cb(), QUIC_F_PATH_DEFERRED
runs before QUIC_F_TXQ_DEFERRED.

When quic_packet_flush_txq() calls quic_packet_config(sk, cb->level, 1) ->
quic_packet_route() -> quic_flow_route(), quic_af_ipv4(da) is false for
the zeroed address and execution dispatches to quic_v6_flow_route(), which
dereferences inet6_sk(sk)->dst_cookie (NULL on AF_INET sockets).

> +		cb->resume =3D 1; /* Mark this skb as encrypted before sending. */
> +		quic_packet_xmit(sk, skb, GFP_ATOMIC);
> +	}
> +	quic_packet_flush(sk);
> +}

[Severity: Medium]
Can switching paths in quic_packet_config() misroute or drop a buffered
long-header skb in packet->head?

quic_packet_config() overwrites packet->path, calls __sk_dst_reset(sk),
and reroutes paths->fl without first calling quic_packet_flush(sk).  On an
established client before HANDSHAKE_DONE discards Handshake keys, a
Handshake packet on path 0 can be left buffered in packet->head (via
quic_packet_bundle()) immediately before an APP packet on path 1 is
processed in the same quic_outq_transmit() or quic_packet_flush_txq()
batch.  The buffered path-0 Handshake skb is then coalesced with the
path-1 packet, flushed to path 1's destination address, or dropped if
path-1 routing fails.

[ ... ]

> diff --git a/net/quic/timer.c b/net/quic/timer.c
> index e40157e790ee5..3ac04c5aca2f8 100644
> --- a/net/quic/timer.c
> +++ b/net/quic/timer.c
> @@ -51,8 +51,41 @@ static void quic_timer_loss_timeout(struct timer_list =
*t)
>  			   QUIC_LOSS_DEFERRED, quic_timer_loss_handler);
>  }
> =20
> +#define QUIC_MAX_ALT_PROBES	3
> +
>  void quic_timer_path_handler(struct sock *sk)
>  {
> +	struct quic_path_group *paths =3D quic_paths(sk);
> +	struct quic_probeinfo info =3D {};
> +	gfp_t gfp =3D GFP_ATOMIC;
> +	u64 timeout;
> +
> +	if (quic_is_closed(sk))
> +		return;
> +
> +	if (quic_path_alt_state(paths, QUIC_PATH_ALT_PROBING)) {
> +		/* Increment probe attempts; give up if exceeded max allowed. */
> +		if (paths->alt_probes++ < QUIC_MAX_ALT_PROBES) {
> +			quic_outq_transmit_frame(sk, QUIC_FRAME_PATH_CHALLENGE,
> +						 NULL, 1, false, gfp);
> +			timeout =3D max_t(u32, quic_cong(sk)->pto * 2,
> +					QUIC_MIN_PATH_TIMEOUT);
> +			goto out;
> +		}
> +		/* Probing failed; drop the alternate path. */
> +		quic_path_unbind(sk, paths, 1);
> +	}

[Severity: Medium]
Should this also clear quic_dest(sk)->alt via
quic_conn_id_set_alt(quic_dest(sk), NULL) when probing fails?

Leaving id_set->alt set after quic_path_unbind() causes
quic_conn_id_select_alt() to return immediately on a later active
migration and reuse the stale (or active, after a failed NAT-rebinding
probe) destination connection ID instead of selecting a fresh one,
violating RFC 9000 Section 9.5.  It also leaves destination connection ID
updates via setsockopt() failing with -EAGAIN until a later migration
succeeds.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797120240.gi=
t.lucien.xin@gmail.com?part=3D2
