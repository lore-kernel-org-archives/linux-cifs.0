Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797206784;
	b=kNxfPx33bHYgnGCRS3d6uNrOf1NBG8p073cHmbnxvXoJYQRmJsyX3REQCv8dRw4C4PZd
	 f98V69aAvLr6mmopYxp7JPd/ihQcnqR1wWkNk7aG9snD1hIB4bREwwTa0P0n84KsaVpTk
	 4svXVZIJmEI3/lAq9MXGvh+i0SZsq6TFD6aAZ6hcSLPrlaOuW/kcUXAJjVMYD34EP4UoL
	 rE/DK4vLuf4rb+Z92qClaJNPEBbGH4P6iXzMHerJMV8J/YWDw7L14TDdUMIeCVqW7IloL
	 qtzAxs2RcpUpTD1gYZW9KoUUstRvazDxuSMPHjLTckYjoiU7QICRDMTneedmMNUjTCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797206784;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=bPrTvFP1sknk/Lth486Gv7qWu9eR+5sO/4hzt+UF0ME=;
	b=sohEAp/I2WL7cHp2ZHPqva0bUyltxk7jt4DCmUjWQM3iePmpOebIAC4JmmtjAo0nrR/T
	 n8G0Ouu5fUjn3yrnEaDWA2df8SEhoXNJ8I2HLhem4mToCAE11joIPtVMlHv6meQy4STey
	 SFG+zUoNoWRvatA/IpAeD2sTnl09VdGgubrtXuNtXgwzVxW+/dglVLGuHdgnuny2GaJCJ
	 fyYPAmyB399VFC/D/vyGlMpNh2+cNdpM3mMNBU1YmlPNqL1H7+utlsjWGNUoqtRggS0Gk
	 Wea8iEqI047Dq5jVhLqz605aBHNutfecg317mxpMI3R+wohsd91SGiWcZOuiSpuF0Fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="XD7/NcNR";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2810F606A31D
	for <linux-cifs@vger.kernel.org>; Mon, 14 Dec 2026 00:06:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XD7/NcNR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AA3671F00936;
	Mon, 14 Dec 2026 00:06:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797206783;
	bh=bPrTvFP1sknk/Lth486Gv7qWu9eR+5sO/4hzt+UF0ME=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XD7/NcNR+Qf54ONJGRFkMEgUrkgnsUwwPhsaI8c0CxmLAnfWsMjoSawFpR8wvVG2g
	 /UDmP/QWPONTlJfN/v04DXX4T8KHdAJ2klLEVMoCuQiS0Da2llzsdD/YOyo2NSSg2L
	 ISWoHCT0s0oO3TxhKRnq2/qYRbELqPWgI54YlPOqlvZY3X8lOTBt+iSB2AAX44XagP
	 yP/hHrCx0ILesWE6h74TnfAQt/e85v5PhQBOUCoR+W4NUOeSoC6TAF/5j6xxp9u/Qy
	 s3i4fniwEYZBu4/Zo6Nur2OBS+I3cywSIYM4dq9RZQbKSfc4pAHeOb0np9/7Pa6kcj
	 zgmSbKN26pBXw==
Message-ID: <sashiko-outbox-267466@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next 03/15] quic: implement outqueue sack and
 retransmission
Reply-To: sashiko-reviews@lists.linux.dev
To: "Xin Long" <lucien.xin@gmail.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <b3c89f2ac831245f536e8e8427a0d40675ea615f.1797120240.git.lucien.xin@gmail.com>
References: <cover.1797120240.git.lucien.xin@gmail.com>
 <b3c89f2ac831245f536e8e8427a0d40675ea615f.1797120240.git.lucien.xin@gmail.com>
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
Date: Mon, 14 Dec 2026 00:06:23 +0000

Thank you for your contribution! Sashiko AI review found 11 potential
issues to consider:
- [High] quic: quic_outq_update_path() leaves stale path-1 skbs on
  sk_write_queue
- [Medium] quic: handshake deadlock in quic_outq_get_pto_time() with
  0-RTT in flight
- [Medium] quic: missing quic_is_serv() check with paths->validated in
  PTO and ACK logic
- [Medium] quic: missing paths->blocked check after PTO probe in
  quic_outq_transmit_pto()
- [Medium] quic: stale deferred loss timer fires spurious PTO in
  quic_outq_transmit_pto()
- [Medium] quic: missing send_ready and server checks in zero-inflight
  PTO handling
- [Medium] quic: unbatched sk_write_space() wakeups in
  quic_outq_transmitted_sack()
- [Medium] quic: O(K^2) list scan in quic_outq_retransmit_frame() on
  bulk packet loss
- [Medium] quic: O(K*N) backward scan in quic_outq_transmitted_tail() on
  retransmission
- [Medium] quic: missing pacing rate update in
  quic_outq_retransmit_mark() after loss
- [Low] quic: missing paths->blocked check in quic_outq_transmit_pto()
--

commit f2c82d9079acf5e8702dcdb8f4bc45e76f1bd7db
Author: Xin Long <lucien.xin@gmail.com>

quic: implement outqueue sack and retransmission

This patch adds ACK processing, loss detection, PTO handling, and
retransmission support to the QUIC outqueue layer, along with path update
and MSS/window synchronization helpers.

> diff --git a/net/quic/outqueue.c b/net/quic/outqueue.c
> index 5a6b48acbb22b..738840485f430 100644
> --- a/net/quic/outqueue.c
> +++ b/net/quic/outqueue.c

[ ... ]

> @@ -502,6 +554,69 @@ void quic_outq_ctrl_tail(struct sock *sk, struct qui=
c_frame *frame, bool cork,
>  		quic_outq_transmit(sk, gfp);
>  }
> =20
> +/* Inserts a frame into transmitted_list in order by level and number (f=
irst
> + * packet number used).
> + */
> +void quic_outq_transmitted_tail(struct sock *sk, struct quic_frame *fram=
e)
> +{
> +	struct list_head *head =3D &quic_outq(sk)->transmitted_list;
> +	struct quic_frame *pos;
> +	u8 f_prio, p_prio;
> +
> +	/* Insert frame in priority order:
> +	 *
> +	 *   Initial (level =3D=3D 1) > Handshake (level =3D=3D 2) > Application
> +	 *   (level =3D=3D 0); At same level: first packet number used less >
> +	 *   first packet number used greater.
> +	 */
> +	f_prio =3D quic_level_prio(frame->level);
> +	list_for_each_entry_reverse(pos, head, list) {
> +		p_prio =3D quic_level_prio(pos->level);
> +
> +		if (f_prio < p_prio)
> +			continue;
> +		if (f_prio > p_prio) {
> +			head =3D &pos->list;
> +			break;
> +		}
> +		if (frame->number >=3D pos->number) {
> +			head =3D &pos->list;
> +			break;
> +		}
> +	}
> +
> +	frame->transmitted =3D 1; /* Mark as in transmitted_list. */
> +	list_add(&frame->list, head);
> +}

[Severity: Medium]
Does scanning transmitted_list backward from the tail scale poorly when
retransmitting lost frames?

frame->number retains the first packet number ever used for that frame.
When K older lost frames are retransmitted while N newer frames remain in
flight on transmitted_list, each retransmitted frame has a smaller number
than all N newer frames and walks across the entire list under the socket
lock, incurring O(K * N) pointer chases during loss recovery.

[ ... ]

> @@ -575,6 +690,665 @@ void quic_outq_transmit_app_close(struct sock *sk)
>  	quic_outq_transmit_frame(sk, type, &level, 0, false, gfp);
>  }

[ ... ]

> +	head =3D &outq->packet_sent_list;
> +	list_for_each_entry_safe_reverse(sent, prev, head, list) {
> +		if (level !=3D sent->level)
> +			continue;
> +		if (sent->number > largest)
> +			continue;
> +		if (sent->number < smallest)
> +			break;
> +
> +		outq->inflight -=3D sent->len;
> +		space->inflight -=3D sent->len;
> +		/* Process the frames contained in the acknowledged packet. */
> +		quic_outq_psent_sack_frames(sk, sent, gfp);

[ ... ]

> +		/* Call cong.on_packet_acked() and sync send window. */
> +		quic_cong_on_packet_acked(cong, sent->sent_time, sent->len,
> +					  sent->number);
> +		quic_outq_sync_window(sk, cong->window);

[Severity: Medium]
Can this loop trigger an sk_write_space() wakeup storm on bulk ACKs?

For every acknowledged packet in the range, quic_outq_psent_sack_frames()
calls quic_outq_data_wfree() (performing an atomic decrement on
sk_wmem_alloc and calling sk_write_space()), and quic_outq_sync_window()
calls sk_write_space() a second time whenever cong->window grows.  Because
quic_write_space() takes the waitqueue spinlock and invokes epoll/poll
callbacks whenever skwq_has_sleeper(wq) is true without SOCK_NOSPACE or
sock_writeable() gating, an ACK covering N packets can cause up to 2N
spinlock-protected wakeups and N atomic decrements on the softirq hot path.

Accumulating the freed length across the loop and calling
quic_outq_data_wfree() and quic_outq_sync_window() once after the loop
would avoid this.

[ ... ]

> +	/* Reset pto_count unless the client is unsure if the server has
> +	 * validated the client's address.
> +	 */
> +	if (acked && quic_paths(sk)->validated)
> +		outq->pto_count =3D 0;

[Severity: Medium]
Should this check quic_is_serv(sk) alongside paths->validated?

On a server socket, paths->validated starts at 0 until a client Handshake
packet is processed, whereas RFC 9002 section 6.2.2.1 only applies the
address-validation restriction to clients.  Without quic_is_serv(sk), a
server receiving an Initial ACK before a Handshake packet fails to reset
outq->pto_count here.

The same missing quic_is_serv(sk) check in quic_outq_update_loss_timer()
and quic_outq_transmit_pto() keeps QUIC_TIMER_LOSS armed on a server when
outq->inflight is 0 and causes it to send unprompted 1200-byte padded PING
probes to an unvalidated peer, consuming anti-amplification budget.

[ ... ]

> +static u64 quic_outq_get_pto_time(struct sock *sk, u8 *level)
> +{
> +	u64 duration, t, time =3D 0, now =3D quic_ktime_get_us();
> +	struct quic_outqueue *outq =3D quic_outq(sk);
> +	struct quic_pnspace *s;
> +
> +	/* PTO duration scaled by (2 ^ pto_count). */
> +	duration =3D (u64)quic_cong(sk)->pto * BIT(outq->pto_count);
> +
> +	if (!outq->inflight) {
> +		/* If nothing is inflight, PTO is scheduled for the next
> +		 * expected handshake or initial packet.
> +		 */
> +		*level =3D QUIC_CRYPTO_INITIAL;
> +		if (quic_crypto(sk, QUIC_CRYPTO_HANDSHAKE)->send_ready)
> +			*level =3D QUIC_CRYPTO_HANDSHAKE;
> +		return now + duration;
> +	}

[Severity: Medium]
Can this branch arm QUIC_TIMER_LOSS when neither Initial nor Handshake
send keys are ready?

On a client, if userspace installs the Handshake receive key before the
Handshake send key and a buffered server Handshake packet without an ACK
discards Initial keys, both INITIAL->send_ready and HANDSHAKE->send_ready
are 0 while outq->inflight is 0 and paths->validated is 0.
quic_outq_get_pto_time() still returns QUIC_CRYPTO_INITIAL and a non-zero
deadline, so each PTO firing transmits nothing in
quic_outq_transmit_single() and falls through in quic_outq_transmit_pto()
to queue an unsendable QUIC_FRAME_PING onto control_list.

Because quic_frame_size() returns 0 for PING frames, those stranded frames
charge 0 bytes to sk_wmem_alloc and bypass sk_sndbuf on every PTO interval
until handshake completion or idle timeout.  Separately, the zero-inflight
checks in quic_outq_update_loss_timer() and quic_outq_transmit_pto() also
lack a quic_is_serv(sk) check, letting a server arm PTO with nothing in
flight before client address validation.

[ ... ]

> +	/* rfc9002#section-6.2.1: no 1-RTT PTO before handshake confirmation. */
> +	if (!quic_is_confirmed(sk))
> +		return time;

[Severity: Medium]
Can this cause a 0-RTT handshake deadlock when only 0-RTT packets remain
in flight?

quic_pnspace(sk, QUIC_CRYPTO_EARLY) maps 0-RTT onto space[QUIC_CRYPTO_APP],
so 0-RTT packets increment outq->inflight.  If the client's Initial packets
are acknowledged or discarded while the server is anti-amplification
blocked (leaving Initial and Handshake inflight at 0, but outq->inflight
non-zero from 0-RTT), quic_outq_get_pto_time() skips the !outq->inflight
anti-deadlock branch and returns 0 here because !quic_is_confirmed(sk).

quic_outq_update_loss_timer() then stops QUIC_TIMER_LOSS on the client
even though !paths->validated, while the server's loss timer is also
stopped by paths->blocked, deadlocking the handshake until idle timeout.

[ ... ]

> +/* Put the timeout frame back to the corresponding outqueue for transmit=
ting. */
> +static void quic_outq_retransmit_frame(struct sock *sk,
> +				       struct quic_frame *frame)
> +{
> +	struct quic_outqueue *outq =3D quic_outq(sk);
> +	struct quic_frame *pos;
> +	struct list_head *head;
> +	u8 f_prio, p_prio;
> +
> +	head =3D &outq->control_list;
> +	if (quic_frame_stream(frame->type)) {
> +		head =3D &outq->stream_list;
> +
> +		outq->stream_list_len +=3D frame->len;
> +	}
> +
> +	/* Insert frame in priority order:
> +	 *
> +	 *   Initial (level =3D=3D 1) > Handshake (level =3D=3D 2) > Application
> +	 *   (level =3D=3D 0); At same level: first packet number used less > f=
irst
> +	 *   packet number used greater > first packet number used negative.
> +	 */
> +	f_prio =3D quic_level_prio(frame->level);
> +	list_for_each_entry(pos, head, list) {
> +		p_prio =3D quic_level_prio(pos->level);
> +
> +		if (f_prio > p_prio)
> +			continue;
> +		if (f_prio < p_prio) {
> +			head =3D &pos->list;
> +			break;
> +		}
> +		if (pos->number < 0 || frame->number < pos->number) {
> +			head =3D &pos->list;
> +			break;
> +		}
> +	}
> +	list_add_tail(&frame->list, head);
> +	QUIC_INC_STATS(sock_net(sk), QUIC_MIB_FRM_RETRANS);
> +}

[Severity: Medium]
Does restarting this list scan from the head on every frame cause O(K^2)
work during bulk packet loss?

Both quic_outq_retransmit_mark() and quic_outq_retransmit_all() iterate
packet_sent_list in ascending packet-number order.  Each re-queued frame
therefore walks past all previously re-queued frames in stream_list or
control_list, causing K*(K-1)/2 linked-list traversals in softirq/BH
context while holding the socket BH lock on a large loss event.

Maintaining an insertion cursor across the loop or tracking the boundary
before unsent frames would keep bulk retransmission linear.

[ ... ]

> +		/* Call cong.on_packet_lost() and sync send window, except for
> +		 * a lost PMTU probe (rfc9000#section-14.4).
> +		 */
> +		if (sent->level || !probe || sent->number !=3D probe) {
> +			quic_cong_on_packet_lost(cong, sent->sent_time,
> +						 sent->len, sent->number);
> +			quic_outq_sync_window(sk, cong->window);
> +		}

[Severity: Medium]
Should quic_outq_retransmit_mark() also update cong->pacing_rate after
cong->window is reduced?

quic_cong_pace_update() is only called at the end of
quic_outq_transmitted_sack(), which runs before quic_outq_retransmit_mark()
on ACK receipt and does not run at all when quic_outq_transmit_pto()
handles a loss timeout.  As a result, retransmissions after congestion
loss or persistent congestion collapse are paced at the stale pre-loss
pacing rate until a subsequent ACK arrives, causing bursts that worsen
queue overflow.

[ ... ]

> +	if (!outq->inflight && quic_paths(sk)->validated)
> +		return quic_timer_stop(sk, QUIC_TIMER_LOSS);

[Severity: Low]
Does this stale-timer check miss || quic_paths(sk)->blocked?

quic_outq_update_loss_timer() stops QUIC_TIMER_LOSS when paths->blocked is
set, but if the timer already fired and was deferred to release_sock()
before the server hit the 3x anti-amplification limit, this guard lets
quic_outq_transmit_pto() proceed.  quic_outq_transmit_single() then
transmits nothing, and the fallback queues a stale 1200-byte padded PING
at the head of control_list (ahead of CRYPTO frames) while incrementing
outq->pto_count.

> +
> +	/* No loss detected, get PTO time and associated packet number space. */
> +	if (!quic_outq_get_pto_time(sk, &level))
> +		return quic_timer_stop(sk, QUIC_TIMER_LOSS);

[Severity: Medium]
Can a deferred QUIC_TIMER_LOSS callback fire a spurious PTO after an ACK
has already re-armed the timer for a later deadline?

  CPU0 (user)                       CPU1 (softirq)
  lock_sock(sk)
                                    quic_timer_loss_timeout()
                                      bh_lock_sock(sk)
                                      sock_owned_by_user(sk) =3D=3D true
                                      set QUIC_LOSS_DEFERRED
  release_sock(sk)
    __release_sock() -> backlog ACK
      outq->pto_count =3D 0
      quic_outq_update_loss_timer()  (re-arms timer in future)
    quic_release_cb()
      quic_timer_loss_handler()
        quic_outq_transmit_pto()     <-- fires PTO before new deadline

Because quic_outq_transmit_pto() never checks timer_pending() or whether
the timestamp returned by quic_outq_get_pto_time() has actually passed, a
deferred timer runs even after a backlog ACK reset pto_count and moved the
deadline forward, sending a spurious probe and incrementing pto_count.
The same deferral window also hits the omitted paths->blocked check above.

> +
> +	/* Attempt to send one ACK-eliciting probe packets for PTO. */
> +	if (quic_outq_transmit_single(sk, level, gfp))
> +		goto out;
> +
> +	/* If still no packet can be sent, send a PING frame to elicit ACK. */
> +	if (level) {
> +		info.level =3D level;
> +		info.size =3D QUIC_MIN_UDP_PAYLOAD;
> +	}
> +	quic_outq_transmit_frame(sk, QUIC_FRAME_PING, &info, 0, false, gfp);
> +
> +out:
> +	if (outq->pto_count < QUIC_MAX_PTO_COUNT)
> +		outq->pto_count++; /* Used in quic_outq_get_pto_time(). */
> +	quic_outq_update_loss_timer(sk);

[Severity: Medium]
Should paths->blocked be checked after quic_outq_transmit_single() returns
0?

When a server with !paths->validated enters quic_outq_transmit_pto() with
remaining anti-amplification budget smaller than the PTO probe,
quic_outq_limit_check() inside quic_outq_transmit_single() sets
paths->blocked =3D 1 and returns true, so quic_outq_transmit_single()
returns 0.  Falling through unconditionally queues an unsendable 1200-byte
padded PING at the front of control_list (priority 0, ahead of CRYPTO
frames at priority 2) and spuriously increments outq->pto_count.

[ ... ]

> @@ -617,6 +1393,25 @@ int quic_outq_probe_path_alt(struct sock *sk, bool =
cork, gfp_t gfp)
>  	return 0;
>  }
> =20
> +/* Resets the path ID of all frames in the control and transmitted lists=
, and
> + * the path the next delayed ACK will be sent on.
> + * Called after a path is unbound or swapped.
> + */
> +void quic_outq_update_path(struct sock *sk)
> +{
> +	struct quic_pnspace *space =3D quic_pnspace(sk, QUIC_CRYPTO_APP);
> +	struct quic_outqueue *outq =3D quic_outq(sk);
> +	struct quic_frame *pos;
> +
> +	space->sack_path =3D 0;
> +
> +	list_for_each_entry(pos, &outq->control_list, list)
> +		pos->path =3D 0;
> +
> +	list_for_each_entry(pos, &outq->transmitted_list, list)
> +		pos->path =3D 0;
> +}

[Severity: High]
Can leaving path-1 skbs on sk->sk_write_queue after path unbind cause a
NULL pointer dereference in quic_v6_flow_route() on PF_INET sockets?

With an asynchronous AEAD crypto transform, alternate path probing queues
encrypted path-1 skbs (QUIC_SKB_CB(skb)->path =3D=3D 1) on sk->sk_write_que=
ue
for quic_packet_flush_txq().  When probing fails in
quic_timer_path_handler(), quic_path_unbind(sk, paths, 1) zeroes
paths->path[1].daddr and saddr (setting sa_family to 0) and calls
quic_outq_update_path(sk), which does not touch sk->sk_write_queue or
packet->path.

When release_sock() drains deferred work, quic_release_cb() runs
QUIC_F_PATH_DEFERRED before QUIC_F_TXQ_DEFERRED, so quic_packet_flush_txq()
dequeues the path-1 skb right after path 1 is zeroed and calls
quic_packet_config() -> quic_packet_route() -> quic_flow_route():

net/quic/family.c:quic_flow_route() {
	...
	if (sa->sa.sa_family && da->sa.sa_family !=3D sa->sa.sa_family)
		return -EINVAL;

	return quic_af_ipv4(da) ? quic_v4_flow_route(sk, da, sa, fl) :
				  quic_v6_flow_route(sk, da, sa, fl);
}

With sa_family =3D=3D 0, quic_af_ipv4(da) is false, so quic_flow_route()
dispatches to quic_v6_flow_route(), which dereferences
inet6_sk(sk)->dst_cookie where inet6_sk(sk) is NULL on a PF_INET socket.
On PF_INET6 sockets, leaving packet->path and the cached dst intact can
also reuse a stale route for the unbound path.

Rejecting !da->sa.sa_family (and validating the address family against the
socket family) in quic_flow_route(), along with cleaning up path-1 skbs on
sk->sk_write_queue and resetting packet->path / cached dst on unbind,
would prevent this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797120240.gi=
t.lucien.xin@gmail.com?part=3D3
