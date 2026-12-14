Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797206789;
	b=iFG1dyB4fot7jBVlP1gf4w7+h4N4o+f73OKouzar9k4okVVnN9TyxN5HjNkkoLQB2afA
	 txB8N1RuEs+CWoGmxGPc/GZmXNQyABPpdihO7leBEMYf9Qm1b6pTATGU+bg951nVNjo+8
	 ozwgADUS78qyCZfkKC9B9ykvVoDX3Q59hOKlyJrGOxLMaYeLRHL54vr4iMS7/pLukRa1+
	 i5cI41PQaaeJ2/ZxjXvSa8bLP+7rvi3mS59EDnPcLR+iK6urRolW4kepMBGO1STs+jtWb
	 /MmgHZxpFg50WeXM7F0dD2PAv52xgOCKWbCK12myci7Q4Nhale0f7jbNPTZwxI0RxPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797206789;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=2CLVBriOtpHvQmcnFhIX4Nz6obwKsMu2WDZjygpqErg=;
	b=ElFzz92Wy6TvBpJzdRBXaEJ527GHD2s/1AkIRWM/OimUu+cIq8r9UIQGUJWv1R9LRqhO
	 9DPEZ18vZ1SiAxtsof8bKm2J+S3VzIuAlmpRGf/O9vTrXX+eqTx6hVad/yLW4Uv4BZ4Np
	 uq4rm7y9nLxGUZPpcpgyvauvNghXp7ovkjYzzSYpgw0h3p1HckbW+FpVSMKoqKjfvTZU6
	 768i1JDzUi7Q89ojqPEEKzEEoMjYBmIG9agzDWNeBjtgYvZrUTim3GnC1vjoHpmpStYfC
	 5pPZo7b07gMgS90RSKgilh/5pXGh4Ko8fb9omP5t993iMSRF3hkIaHp/NB0PoPloO4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f0XaljNQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39295606A32D
	for <linux-cifs@vger.kernel.org>; Mon, 14 Dec 2026 00:06:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f0XaljNQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 86E3E1F00936;
	Mon, 14 Dec 2026 00:06:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797206788;
	bh=2CLVBriOtpHvQmcnFhIX4Nz6obwKsMu2WDZjygpqErg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=f0XaljNQKYV5qIn/0TuKQH33Sj8i6KOD079pJ3AbyRQZO9WP4IzmwOnCugT6SIcXz
	 +swPPNvLTOTGXKFL50zAUTtgXXWsD9UinSUC7NZsGJ5oLk41uJ5ZQeYh4j+Vvrvnlc
	 fFUWksgOSlThKjP37a6vvMfqUEQdMiuCRP7bsHMkHSkyVHXtyMvt0o47XyRqrx2h7j
	 4GiXFzDn3dUuDdg0Mrnl4M6CFMOBjCQy86WmCQzCueV9K6kJjwFY8vU05MzbJMH2v3
	 ONQLJxV+C7sc5zbBbKKj1OEj6zoXhCQ94eO9yx2CgAtfpMr3B2DQKa6QT39PgLv9f8
	 k8EU+BBE/X67A==
Message-ID: <sashiko-outbox-267469@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next 06/15] quic: implement frame processing
 functions
Reply-To: sashiko-reviews@lists.linux.dev
To: "Xin Long" <lucien.xin@gmail.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <c3524f077f9c5bf9950f7f85ba3bae776ef5df79.1797120240.git.lucien.xin@gmail.com>
References: <cover.1797120240.git.lucien.xin@gmail.com>
 <c3524f077f9c5bf9950f7f85ba3bae776ef5df79.1797120240.git.lucien.xin@gmail.com>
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
Date: Mon, 14 Dec 2026 00:06:28 +0000

Thank you for your contribution! Sashiko AI review found 10 potential
issues to consider:
- [High] quic: quic_outq_list_purge() drops active RESET_STREAM and
  leaks bidi stream
- [High] quic: overlap trim bypasses sk_rcvbuf via pinned skb in
  quic_frame_rx_alloc()
- [High] quic: O(G*N) packet_sent_list rescans per ACK in
  quic_frame_ack_process()
- [High] quic: unguarded quic_outq_space_discard() per HANDSHAKE_DONE
  byte
- [High] quic: unconditional 5-queue linear scans in
  quic_frame_reset_stream_process()
- [Medium] quic: drop of ECN signal when time is zero in
  quic_frame_ack_process()
- [Medium] quic: probe alt path before retiring CIDs in
  quic_frame_new_conn_id_process()
- [Medium] quic: out-of-order RETIRE_CONNECTION_ID starves source CIDs
- [Medium] quic: unconditional O(N) outq list purges per stream in
  quic_frame_stream_ack()
- [Low] quic: pass u64 pointer for time in quic_frame_ack_process()
--

commit a68ed67084277001ece2dd21a5ce7ea381c55c5d
Author: Xin Long <lucien.xin@gmail.com>

quic: implement frame processing functions

This patch implements the frame processing and ACK callback functions in
struct quic_frame_ops, along with stream creation/lookup adjustments and
helper functions in family.c, outqueue.c, and pnspace.h.

> diff --git a/net/quic/frame.c b/net/quic/frame.c
> index 2ffcd5f2b5cab..5fcd497daaad0 100644
> --- a/net/quic/frame.c
> +++ b/net/quic/frame.c

[ ... ]

> @@ -1003,153 +1004,1254 @@ quic_frame_streams_blocked_bidi_create(struct =
sock *sk, void *data, u8 type,
>  	return frame;
>  }
> =20
> +/* Small payloads are copied: only the payload is charged to the socket,=
 not
> + * the skb truesize that a reference would pin.
> + */
> +#define QUIC_FRAME_RX_COPY_MAX	1024
> +
> +static struct quic_frame *quic_frame_rx_alloc(struct quic_frame *frame, =
u8 *p,
> +					      u16 len, gfp_t gfp)
> +{
> +	struct quic_frame *nframe;
> +
> +	if (len <=3D QUIC_FRAME_RX_COPY_MAX &&
> +	    (u32)len * 4 < frame->skb->truesize) {
> +		nframe =3D quic_frame_alloc(len, NULL, gfp);
> +		if (nframe)
> +			memcpy(nframe->data, p, len);
> +		return nframe;
> +	}
> +
> +	nframe =3D quic_frame_alloc(len, p, gfp);
> +	if (nframe)
> +		nframe->skb =3D skb_get(frame->skb);
> +	return nframe;
> +}

[Severity: High]
Can overlapping CRYPTO or STREAM frames bypass sk_rcvbuf accounting here?

Any frame with len > QUIC_FRAME_RX_COPY_MAX (1024) pins the full frame->skb
via skb_get(), while quic_inq_rcharge() charges only quic_frame_size(frame)
(frame->bytes + sizeof(*frame)) and ignores skb->truesize.  A remote peer,
including an unauthenticated peer sending Initial CRYPTO frames, can send
overlapping 1025-byte frames at offsets [0, 1025), [1, 1026), and so on.

quic_inq_handshake_tail() and quic_inq_stream_tail() trim the 1024-byte
overlap with quic_frame_rx_trim() and uncharge it via quic_inq_data_rfree(),
leaving each queued frame charged for 1 byte + sizeof(*frame) while keeping
the entire sk_buff pinned.  Copying out of frame->skb when trimming an
skb-backed frame (or accounting for the pinned skb->truesize) would prevent
this bypass.

[ ... ]

>  static int quic_frame_ack_process(struct sock *sk, struct quic_frame *fr=
ame,
>  				  u8 type, gfp_t gfp)
>  {
> -	return -EOPNOTSUPP;
> +	u64 largest, smallest, first_range, range, delay, count, gap, i;
> +	u8 *gap_p, *p =3D frame->data, level =3D frame->level;
> +	struct quic_outqueue *outq =3D quic_outq(sk);
> +	struct quic_cong *cong =3D quic_cong(sk);
> +	u32 gap_len, len =3D frame->len;
> +	u64 ecn_count[QUIC_ECN_MAX];
> +	struct quic_pnspace *space;
> +	s64 max_pn_acked, time =3D 0;

[Severity: Low]
Should time be u64 rather than s64?  quic_outq_transmitted_sack() expects
u64 *ack_largest_time and quic_cong_on_process_ecn() expects u64 time, so
passing &time causes a pointer-signedness mismatch.

[ ... ]

> +	/* ACK transmitted packets within [smallest, largest] range. */
> +	quic_outq_transmitted_sack(sk, level, (s64)largest, (s64)smallest,
> +				   (s64)largest, delay, &time, gfp);
> +	quic_pnspace_set_max_pn_acked_seen(space, (s64)largest);
> +
> +	for (i =3D 0; i < count; i++) {
> +		if (!quic_get_var(&gap_p, &gap_len, &gap) ||
> +		    !quic_get_var(&gap_p, &gap_len, &range))
> +			return -EINVAL;
> +		if (gap + 2 > smallest || range > smallest - gap - 2) {
> +			frame->errcode =3D QUIC_TRANSPORT_ERROR_FRAME_ENCODING;
> +			return -EINVAL;
> +		}
> +		largest =3D smallest - gap - 2;
> +		smallest =3D largest - range;
> +		/* Only process first QUIC_PN_MAP_MAX_GABS to limit resources */
> +		if (i >=3D QUIC_PN_MAP_MAX_GABS)
> +			break;
> +		quic_outq_transmitted_sack(sk, level, (s64)largest,
> +					   (s64)smallest, -1, 0, NULL, gfp);
> +	}

[Severity: High]
Can multi-range ACK frames cause O(G * N) rescans of outq->packet_sent_list
in softirq?

Each call to quic_outq_transmitted_sack() restarts
list_for_each_entry_safe_reverse() from the tail of outq->packet_sent_list
and runs quic_cong_pace_update() (a 64-bit div64_ul()), up to 33 times per
ACK frame.  A remote peer can pack many 32-range ACK frames referencing old=
er
packet numbers into a single packet, amplifying CPU work under the socket
lock.  Because ACK ranges are strictly decreasing and packet_sent_list is
ordered by packet number per level, carrying a reverse cursor across the
ranges and updating pacing once would avoid the rescans.

[ ... ]

> +	if (quic_pnspace_set_ecn_peer(space, ecn_count)) {
> +		quic_cong_on_process_ecn(cong, time);
> +		quic_outq_sync_window(sk, cong->window);
> +	}

[Severity: Medium]
Can an ECN-CE signal be silently dropped here when time stays 0?

quic_outq_transmitted_sack() only sets *ack_largest_time if ack_largest is
still on outq->packet_sent_list.  When an earlier CE-marked packet arrives
out of order after largest was already acknowledged, time remains 0,
quic_pnspace_set_ecn_peer() advances the stored peer CE counter, and
quic_cong_on_process_ecn(cong, 0) returns early because
quic_cong_in_recovery(cong, 0) evaluates 0 <=3D cong->recovery_time, which =
is
always true for u64.  The congestion window is not reduced, and later ACKs
will not re-trigger recovery for that CE event.

[ ... ]

> +	err =3D quic_conn_id_add(id_set, &dcid, seqno, token, gfp);
> +	if (err)
> +		return err;
> +
> +	/* If path migration is pending due to missing connection IDs, trigger
> +	 * probing on the alternate path to continue the migration.
> +	 */
> +	if (quic_path_alt_state(quic_paths(sk), QUIC_PATH_ALT_PENDING))
> +		quic_outq_probe_path_alt(sk, true, gfp);
> +
> +out:
> +	/* rfc9000#section-5.1.2:
> +	 *
> +	 * Upon receipt of an increased Retire Prior To field, the peer MUST
> +	 * stop using the corresponding connection IDs and retire them with
> +	 * RETIRE_CONNECTION_ID frames before adding the newly provided
> +	 * connection ID to the set of active connection IDs.
> +	 */
> +	if (prior > first && prior <=3D quic_conn_id_last_number(id_set)) {
> +		err =3D quic_outq_transmit_retire_conn_id(sk, prior, frame->path,
> +							true, gfp);
> +		if (err)
> +			return err;
> +	}

[Severity: Medium]
Can probing the alternate path before retiring CIDs below prior alias
id_set->active and id_set->alt?

If id_set holds {2, 4} (active =3D 2) in QUIC_PATH_ALT_PENDING and a
NEW_CONNECTION_ID frame arrives with seqno =3D 3 and prior =3D 3,
quic_conn_id_add() inserts CID 3 and quic_outq_probe_path_alt() selects
id_set->alt =3D 3.  quic_outq_transmit_retire_conn_id() then retires CID 2,
and quic_conn_id_retire() reassigns id_set->active to the first remaining
entry (CID 3), leaving both paths on CID 3 even though CID 4 is unused.

Also, if quic_outq_transmit_retire_conn_id() fails with -ENOMEM, path state
has already moved to QUIC_PATH_ALT_PROBING with PATH_CHALLENGE queued and
the path timer armed.  Retiring CIDs below prior before calling
quic_outq_probe_path_alt() would avoid both issues.

[ ... ]

> +		/* Notify application of connection IDs change. */
> +		quic_conn_id_retire(id_set, seqno);
> +		first =3D quic_conn_id_first_number(id_set);
> +		info.prior_to =3D first;
> +		conn_id =3D quic_conn_id_active(id_set);
> +		info.active =3D quic_conn_id_number(conn_id);
> +		quic_inq_event_recv(sk, QUIC_EVENT_CONNECTION_ID, &info,
> +				    sizeof(info), gfp);
> +	}
> +
> +	/* rfc9000#section-5.1.2:
> +	 *
> +	 * Sending a RETIRE_CONNECTION_ID frame indicates that the connection
> +	 * ID will not be used again and requests that the peer replace it with
> +	 * a new connection ID using a NEW_CONNECTION_ID frame.
> +	 */
> +	err =3D quic_outq_transmit_new_conn_id(sk, first, frame->path, true,
> +					     gfp);

[Severity: Medium]
Can out-of-order RETIRE_CONNECTION_ID frames starve the peer of replacement
connection IDs?

When seqno > first, quic_conn_id_retire() marks the entry dead and
decrements use_count, but stops unlinking at the first non-dead head entry
so first and id_set->count stay unchanged.  quic_outq_transmit_new_conn_id()
then loops from last + 1 (first + count) to first + max_count and sends zero
replacements whenever count =3D=3D max_count.  A peer with
active_connection_id_limit =3D=3D 2 that retires CID 1 while using CID 0 is=
 left
with a single active CID and cannot rotate CIDs or migrate paths.

[ ... ]

>  static int quic_frame_handshake_done_process(struct sock *sk,
>  					     struct quic_frame *frame, u8 type,
>  					     gfp_t gfp)
>  {
> -	return -EOPNOTSUPP;
> +	struct quic_path_group *paths =3D quic_paths(sk);

[ ... ]

> +	/* Handshake is complete and clean up transmitted handshake packets. */
> +	paths->validated =3D 1;
> +	quic_outq_space_discard(sk, QUIC_CRYPTO_HANDSHAKE, gfp);

[Severity: High]
Can a server pack a 1-RTT packet with 1-byte HANDSHAKE_DONE frames to
amplify softirq CPU work here?

Because quic_frame_handshake_done_process() does not check whether the
handshake space was already discarded, each 0x1e byte calls
quic_outq_space_discard(), which linearly scans all of
outq->packet_sent_list and outq->control_list, zeroes outq->pto_count, and
updates the loss timer.  A single 1200-byte packet can trigger ~1200 full
scans, timer updates, and PTO resets under the socket lock.  Guarding the
discard on whether the handshake keys are still active would avoid repeated
work.

[ ... ]

> +	/* rfc9000#section-19.4:
> +	 *
> +	 * A receiver of RESET_STREAM can discard any data that it already
> +	 * received on that stream.
> +	 */
> +	quic_inq_list_purge(sk, &inq->stream_list, stream);
> +	quic_inq_list_purge(sk, &inq->early_list, stream);
> +	quic_inq_list_purge(sk, &inq->recv_list, stream);
> +
> +	/* Purge stream receive control frames, e.g. MAX_STREAM_DATA and
> +	 * STOP_SENDING.
> +	 */
> +	quic_outq_list_purge(sk, &outq->transmitted_list, stream);
> +	quic_outq_list_purge(sk, &outq->control_list, stream);

[Severity: High]
Can a remote peer trigger five connection-wide queue scans per 4-byte
RESET_STREAM frame here?

Each RESET_STREAM unconditionally walks all three receive lists and two
transmit lists even for a newly opened stream with zero buffered data or
control frames.  A peer can pack hundreds of RESET_STREAM frames into one
packet to open and immediately reset new streams while keeping frames queued
on other streams, causing O(K * N) list walks in softirq.  Gating the purges
on existing per-stream state (such as recv.frags, recv.offset > recv.bytes,
and recv.stop_sent / MAX_STREAM_DATA state) would avoid unnecessary scans.

[ ... ]

> +	info.stream_id =3D (s64)stream_id;
> +	info.errcode =3D errcode;
> +	err =3D quic_outq_transmit_frame(sk, QUIC_FRAME_RESET_STREAM, &info, 0,
> +				       true, gfp);
> +	if (err)
> +		return err;
> +
> +	/* Notify that stream has received a stop_sending and sent a reset. */
> +	update.id =3D (s64)stream_id;
> +	update.state =3D QUIC_STREAM_SEND_STATE_RESET_SENT;
> +	update.errcode =3D errcode;
> +	update.finalsz =3D stream->send.bytes;
> +	quic_inq_event_recv(sk, QUIC_EVENT_STREAM_UPDATE, &update,
> +			    sizeof(update), gfp);
> +
> +	stream->send.state =3D update.state;

[Severity: High]
Can quic_outq_list_purge() drop this active RESET_STREAM frame and
permanently leak the bidirectional stream?

In include/uapi/linux/quic.h, QUIC_STREAM_SEND_STATE_RESET_SENT (4) is
numerically greater than QUIC_STREAM_SEND_STATE_RECVD (3).  If the peer
sends STOP_SENDING followed by RESET_STREAM (or STREAM with FIN) on a
bidirectional stream before our RESET_STREAM is acknowledged,
quic_frame_reset_stream_process() calls quic_outq_list_purge() on
outq->transmitted_list and outq->control_list, where the check
stream->send.state < QUIC_STREAM_SEND_STATE_RECVD fails to skip RESET_SENT
and purges our RESET_STREAM frame.

quic_stream_put() then refuses to delete the stream because send.state is
neither RECVD nor RESET_RECVD, and because the RESET_STREAM frame was
unlinked, quic_frame_reset_stream_ack() can never run.  The struct
quic_stream and its bidirectional stream limit slot remain leaked for the
lifetime of the connection.

[ ... ]

> @@ -1276,11 +2457,45 @@ static void quic_frame_new_token_ack(struct sock =
*sk, struct quic_frame *frame,
>  static void quic_frame_stream_ack(struct sock *sk, struct quic_frame *fr=
ame,
>  				  gfp_t gfp)
>  {
> +	struct quic_stream_table *streams =3D quic_streams(sk);
> +	struct quic_stream *stream =3D frame->stream;
> +	struct quic_outqueue *outq =3D quic_outq(sk);
> +	struct quic_stream_update update =3D {};
> +
> +	stream->send.frags--;
> +	if (stream->send.frags ||
> +	    stream->send.state !=3D QUIC_STREAM_SEND_STATE_SENT)
> +		return; /* Skip if data in flight or stream not "Sent". */

[ ... ]

> +	/* Release the send stream. */
> +	quic_outq_list_purge(sk, &outq->transmitted_list, stream);
> +	quic_outq_list_purge(sk, &outq->control_list, stream);
> +	quic_outq_list_purge(sk, &outq->stream_list, stream);
> +	quic_stream_put(streams, stream, quic_is_serv(sk), true);

[Severity: Medium]
Are all three connection-wide queue purges needed here when
stream->send.frags reaches 0?

Every TX STREAM frame increments stream->send.frags and decrements it here
only after being unlinked, so when frags hits 0 in
QUIC_STREAM_SEND_STATE_SENT, no STREAM frames for this stream remain on
outq->stream_list or outq->transmitted_list.  The only send-side frame that
can still reference stream is STREAM_DATA_BLOCKED, tracked by
stream->send.data_blocked.  Unconditionally scanning all three lists turns
completing batches of short multiplexed streams into O(N^2) work in softirq.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797120240.gi=
t.lucien.xin@gmail.com?part=3D6
