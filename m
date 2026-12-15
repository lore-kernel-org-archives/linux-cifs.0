Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797347107;
	b=RYuDVr0w+E6rpkgwwnv+ADQ/KA4T4aeDjAmMdJIWn/bhI1qnZjBxNU6lptUb5jwM4W/U
	 1qAWDMMQH5SdP84DM/J+zQfaoFrlEDoxgW0CksKy3po2vw2JzHwyJ657Wvd/MF1776kgf
	 SuikuOEj97BhguKK8+rfsb6vF0TN/qX7lIszbdOF3FRfSYgdSyL6o0bbY+o/NwHdDp8WN
	 zDjTM9s/VcFNNwxqec5f5rgvbnwy5Mp93b5z7Y4MY1fz9mGhHVKLhVH+MdQboAlD2y31e
	 I5a9n75KhvV77ujwxzsTMgwXKtJKWA+4zZuZeABfx7WdD8TTqFFrv20JOOzZbEo84Kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797347107;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=b//Vaqr0Q9PE41mS3xXM7A9RJ1CXkGEiI0Smt84B/3Q=;
	b=Ue8gn+1STnDLlg9R0+//NDuLoCHZ4TffMBZMFW5E3/I7dzJA/Pb7Rkw+XHgSGCP56K2F
	 p0iXhGUEd+M0algVr0iNWyv/bWMGnd5qpw81WXFvD8xp7HI3w/HjtjexcJA10VODck5gs
	 sXA6Ftea0ibU/93V/rzaNVAzigMCTmPuTmN0/AbvMUTO8SHpTLInjgcowwv96zEK0pEn3
	 w155OAVLd5xAx+RVIa04DUY9aniI+OF0hMG0lvyJJDgQuVX/dmy1j3jdGBguzWOODTQ1z
	 Tnd6jXSByWymOay6TqfLkhZPsLv33boF5W612vlbThxJlkuu5sqMOI88YCafU6ujoNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EObpCT4N;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A13C606A31D;
	Tue, 15 Dec 2026 15:05:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EObpCT4N
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4DEC61F00936;
	Tue, 15 Dec 2026 15:05:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797347107;
	bh=b//Vaqr0Q9PE41mS3xXM7A9RJ1CXkGEiI0Smt84B/3Q=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=EObpCT4NuAa3R3RjR96HlniyxEidNppL6XcJAeL/2m47zb28cI7ZwdxktcvZDQO03
	 FHui+QKsa54SGoa4WWbC88ADuvyCPQXPCJmmb78RVbauhFlouiE72kEoix1gvFj6Bn
	 1+R6ttiJc17+RrP0aPLMn1PybtmphNSu6z3grFR+5sNfoyg6+Jm/b8C9Rl826pSfda
	 uVGyv8H2NUmnDvWgO+7E7KDayFvzI3eN1UD4Frq4EJJX26pLGZLZ+J3i7BJTmFRjSb
	 Q1HFnmjenKkgXsS6V5dxtSANayGeqpbQiYz/OFaf7mmznUzNH93ng0tc0W0bT7C3UQ
	 Q65Di2z2GHi9g==
Subject: Re: [PATCH net-next 06/15] quic: implement frame processing functions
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
Date: Tue, 15 Dec 2026 15:05:03 +0000
Message-ID: <179734710383.3136.120903604380438602@kernel.org>
In-Reply-To: <c3524f077f9c5bf9950f7f85ba3bae776ef5df79.1797120240.git.lucien.xin@gmail.com>
References: <c3524f077f9c5bf9950f7f85ba3bae776ef5df79.1797120240.git.lucien.xin@gmail.com>
X-sashiko-severity: High
Content-Type: text/plain; charset="utf-8"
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

Thank you for your contribution! Sashiko AI review found 8 potential
issue(s) to consider.

Critical: 0 =C2=B7 High: 4 =C2=B7 Medium: 3 =C2=B7 Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] If a peer sends STOP_SENDING and then RESET_STREAM for the same
  bidirectional stream (for example an HTTP/3 request cancellation=E2=80=A6
- [High] quic: O(G*N) packet_sent_list rescans per ACK in
  quic_frame_ack_process()
- [High] quic: unguarded quic_outq_space_discard() per HANDSHAKE_DONE
  byte
- [High] quic: overlap trim bypasses sk_rcvbuf via pinned skb in
  quic_frame_rx_alloc()
- [Medium] quic: out-of-order RETIRE_CONNECTION_ID starves source CIDs
- [Medium] quic: probe alt path before retiring CIDs in
  quic_frame_new_conn_id_process()
- [Medium] quic: drop of ECN signal when time is zero in
  quic_frame_ack_process()
- [Low] The commit message lists the helper changes this patch makes
  outside frame.c: the 'local' parameter for quic_stream_get(),=E2=80=A6

--

quic: implement frame processing functions

This patch implements the .process() and .ack() callbacks in struct
quic_frame_ops for the QUIC receive path. Each frame type is decoded and
then either queued to the inqueue or used to update connection and stream
state. It also adds a 'local' parameter to quic_stream_get(), adds
quic_pnspace_has_ecn_acked(), and adds quic_outq_control_find().

> It also passes a 'local' parameter to quic_stream_get() to specify whether
> a newly created stream must be locally initiated, and derives the 'local'
> value from stream_id in quic_stream_put() and quic_stream_create(). It
> adds quic_pnspace_has_ecn_acked() in pnspace.h to check whether any
> ECN-marked packets have been ACKed, and adds quic_outq_control_find() in
> outqueue.c to find a queued control frame of the given type and path.

[Severity: Low]
This isn't a bug, but this paragraph lists the helpers added outside
frame.c and leaves out the new quic_set_sk_addr() in net/quic/family.c and
family.h. That helper is backed by quic_v4_set_sk_addr(),
quic_v6_set_sk_addr() and quic_v6_copy_sk_addr().

Its only caller is quic_frame_path_response_process(). On a validated
PATH_RESPONSE, that function does the following:

- unhashes the socket
- swaps the paths
- rewrites the inet/inet6 source and destination address fields
- rehashes the socket
- resets the cached dst
- swaps the active DCID

This changes the addresses that getsockname() and getpeername() return.

Could the commit message mention the new helper and the connection
migration done in quic_frame_path_response_process()?

> diff --git a/net/quic/frame.c b/net/quic/frame.c
> index 2ffcd5f2b5cab..5fcd497daaad0 100644
> --- a/net/quic/frame.c
> +++ b/net/quic/frame.c

[ ... ]

>  static int quic_frame_reset_stream_process(struct sock *sk,
>  					   struct quic_frame *frame, u8 type,
>  					   gfp_t gfp)
>  {
> -	return -EOPNOTSUPP;
> +	struct quic_stream_table *streams =3D quic_streams(sk);

[ ... ]

> +	/* Purge stream receive control frames, e.g. MAX_STREAM_DATA and
> +	 * STOP_SENDING.
> +	 */
> +	quic_outq_list_purge(sk, &outq->transmitted_list, stream);
> +	quic_outq_list_purge(sk, &outq->control_list, stream);

[Severity: High]
Can these purges drop our own RESET_STREAM? The case is a peer that sends
STOP_SENDING and then RESET_STREAM for the same bidi stream. An HTTP/3
request cancel that puts both frames in one packet would do this.

quic_frame_stop_sending_process() queues a corked RESET_STREAM with
frame->stream set, so it sits on outq->control_list. It then moves the
send side to RESET_SENT:

	err =3D quic_outq_transmit_frame(sk, QUIC_FRAME_RESET_STREAM, &info, 0,
				       true, gfp);
	...
	stream->send.state =3D update.state;

In the uapi enum, QUIC_STREAM_SEND_STATE_RESET_SENT comes after
QUIC_STREAM_SEND_STATE_RECVD. quic_frame_recv_ctrl() matches only
STOP_SENDING and MAX_STREAM_DATA. For every other frame type,
quic_outq_list_purge() keeps the frame only while this check holds:

	if (stream->send.state <
	    QUIC_STREAM_SEND_STATE_RECVD)
		continue;

Once send.state is RESET_SENT, the RESET_STREAM frame counts as
purgeable. These two calls then list_del_init() it and free it, even
though the comment above says only receive control frames are purged.

If the RESET_STREAM was already in flight, quic_outq_psent_sack_frames()
skips frames with an empty list. That means quic_frame_reset_stream_ack()
never runs, and it is the only code that moves send.state out of
RESET_SENT.

If it had not been sent yet, the peer never receives the RESET_STREAM
that RFC 9000 section 3.5 requires in response to STOP_SENDING.

> +
> +	/* Account remaining stream data as consumed for connection-level flow
> +	 * control. Otherwise inq->bytes diverges from peer outq->bytes after
> +	 * RESET_STREAM.
> +	 */

[ ... ]

> +	/* Release the receive stream. */
> +	quic_stream_put(streams, stream, quic_is_serv(sk), false);

For a bidi stream, this quic_stream_put() call then returns early because
send.state is still RESET_SENT:

	if (stream->send.state !=3D QUIC_STREAM_SEND_STATE_RECVD &&
	    stream->send.state !=3D QUIC_STREAM_SEND_STATE_RESET_RECVD)
		return;

Nothing seems to recover the stream after this. A retransmitted
STOP_SENDING hits the send.state >=3D RECVD check and is ignored.
QUIC_SOCKOPT_STREAM_RESET returns -EINVAL for the same reason.

Does this leave the stream in the table with streams_bidi never
decremented and bidi_pending never set? If so, the MAX_STREAMS credit for
it is never returned. After max_streams_bidi such cancellations, the peer
would be unable to open new bidi streams on the connection.

A STREAM frame with FIN that completes the receive side after
STOP_SENDING seems to hit the same problem.
quic_inq_stream_tail() also purges transmitted_list and control_list
before calling quic_stream_put(send=3Dfalse).

Later in the series, quic_frame_stop_sending_process() switches to
quic_outq_transmit_reset_stream(). That still sets RESET_SENT and puts the
RESET_STREAM on control_list. quic_outq_list_purge() and this function
stay the same, so the issue appears to remain at the end of the series.

> +out:
> +	return (int)(frame->len - len);
>  }

[ ... ]

> @@ -1003,153 +1004,1254 @@ quic_frame_streams_blocked_bidi_create(struct so=
ck *sk, void *data, u8 type,
>  	return frame;
>  }
> =20
> +/* Small payloads are copied: only the payload is charged to the socket, n=
ot
> + * the skb truesize that a reference would pin.
> + */
> +#define QUIC_FRAME_RX_COPY_MAX	1024
> +
> +static struct quic_frame *quic_frame_rx_alloc(struct quic_frame *frame, u8=
 *p,
> +					      u16 len, gfp_t gfp)
> +{
> +	struct quic_frame *nframe;
> +
> +	if (len <=3D QUIC_FRAME_RX_COPY_MAX &&

[Severity: High]
quic: overlap trim bypasses sk_rcvbuf via pinned skb in quic_frame_rx_alloc()

Consequence and blast radius: Severe kernel receive-buffer (sk_rcvbuf / sk_rm=
em_alloc / sk_mem_charge) and QUIC flow-control accounting bypass (25x to 700=
x amplification on standard 1280/1500-byte MTU links via overlap trimming, pl=
us direct uncharged truesize pinning for any len > 1024 on large-truesize skb=
s), allowing a single remote peer to pin hundreds of megabytes to gigabytes o=
f slab/page memory per socket and exhaust host memory (OOM DoS). Actor, privi=
lege, and threat-model boundary: Crosses the guaranteed remote network peer t=
o kernel system-availability boundary; reachable both on established connecti=
ons (STREAM frames) and by unauthenticated remote peers during the Initial ha=
ndshake (CRYPTO frames) before TLS authentication completes. Likelihood, prec=
onditions, and confidence: High confidence, deterministically triggerable und=
er default kernel and QUIC socket settings on standard Ethernet MTUs, verifie=
d across net/quic/frame.c, net/quic/frame.h, net/quic/inqueue.c, and net/quic=
/packet.c at both target commit and series end.

1. In quic_frame_rx_alloc() (net/quic/frame.c:1012-1029), payloads are copied=
 into a fresh kmalloc buffer only when len <=3D QUIC_FRAME_RX_COPY_MAX (1024)=
 and (u32)len * 4 < frame->skb->truesize. Any frame with len > 1024 (e.g., 10=
25 bytes) unconditionally pins the entire incoming sk_buff via nframe->skb =
=3D skb_get(frame->skb) regardless of frame->skb->truesize.
2. Receive socket memory accounting in quic_inq_rcharge() charges only quic_f=
rame_size(frame) =3D frame->bytes + sizeof(*frame) (net/quic/frame.h:192) to =
sk->sk_rmem_alloc and sk_mem_charge(), never charging frame->skb->truesize (a=
nd on the normal fast receive path in net/quic/packet.c:1677, skb_set_owner_s=
k_safe() does not charge skb->truesize either).
3. Even on standard 1280/1500-byte MTU links, a remote peer can send overlapp=
ing 1025-byte CRYPTO frames (Initial packets, unauthenticated) or STREAM fram=
es at offsets [0, 1025), [1, 1026), [2, 1027), ..., [k, k + 1025). Because qu=
ic_frame_rx_alloc() checks the pre-trim length (1025 > 1024), every frame pin=
s its full sk_buff via skb_get().
4. Then quic_inq_stream_tail() (net/quic/inqueue.c:135-139) or quic_inq_hands=
hake_tail() (net/quic/inqueue.c:412-416) computes overlap =3D 1024, calls qui=
c_frame_rx_trim(frame, 1024) (net/quic/frame.h:199-210, which only advances f=
rame->data and shrinks frame->len/bytes to 1 while keeping frame->skb pinned)=
, and calls quic_inq_data_rfree(1024, sk) to uncharge 1024 bytes.
5. Each queued frame on inq->recv_list therefore charges only 1 + sizeof(stru=
ct quic_frame) (~89 bytes) to sk_rmem_alloc and consumes only 1 byte of QUIC =
flow-control credit (and in-order overlapping Initial CRYPTO frames bypass QU=
IC_INQ_CRYPTO_OOO_MAX, which only applies when offset > crypto_offset), while=
 pinning a full sk_buff (2304 bytes to 64 KiB+).
6. Accounting for pinned skb->truesize or copying out of frame->skb when trim=
ming an skb-backed frame (and whenever len * 4 < skb->truesize regardless of =
QUIC_FRAME_RX_COPY_MAX) prevents this sk_rcvbuf bypass.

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
> +
>  static int quic_frame_crypto_process(struct sock *sk, struct quic_frame *f=
rame,
>  				     u8 type, gfp_t gfp)
>  {
> -	return -EOPNOTSUPP;
> +	struct quic_frame *nframe;
> +	u32 len =3D frame->len;
> +	u8 *p =3D frame->data;
> +	u64 offset, length;
> +	int err;
> +
> +	if (!quic_get_var(&p, &len, &offset))
> +		return -EINVAL;
> +	if (!quic_get_var(&p, &len, &length) || length > len)
> +		return -EINVAL;
> +	if (!length)
> +		goto out;
> +	/* rfc9000#section-19.6:
> +	 *
> +	 * The largest offset delivered on a stream -- the sum of the offset
> +	 * and data length -- cannot exceed 2^62-1. Receipt of a frame that
> +	 * exceeds this limit MUST be treated as a connection error of type
> +	 * FRAME_ENCODING_ERROR or CRYPTO_BUFFER_EXCEEDED.
> +	 */
> +	if (offset + length > QUIC_VARINT_8BYTE_MAX) {
> +		frame->errcode =3D QUIC_TRANSPORT_ERROR_FRAME_ENCODING;
> +		return -EINVAL;
> +	}
> +
> +	/* Allocate a new frame for the crypto payload. */
> +	nframe =3D quic_frame_rx_alloc(frame, p, length, gfp);
> +	if (!nframe)
> +		return -ENOMEM;
> +
> +	nframe->offset =3D offset;
> +	nframe->level =3D frame->level;
> +	nframe->bytes =3D nframe->len;
> +
> +	/* Submit the CRYPTO frame to inqueue for reassembly and processing. */
> +	err =3D quic_inq_handshake_recv(sk, nframe, gfp);
> +	if (err) {
> +		frame->errcode =3D nframe->errcode; /* Propagate error reason. */
> +		quic_frame_put(nframe);
> +		return err;
> +	}
> +out:
> +	len -=3D length;
> +	/* Return number of bytes consumed from the original frame. */
> +	return (int)(frame->len - len);
> +}
> +
> +static int quic_frame_stream_error(struct quic_stream *stream,
> +				   struct quic_frame *frame)
> +{
> +	int err =3D PTR_ERR(stream);
> +
> +	if (err =3D=3D -ENOSTR) /* Stream already released. */
> +		return 0;
> +	if (err =3D=3D -ENOMEM)
> +		return err;
> +	if (err =3D=3D -EAGAIN)
> +		frame->errcode =3D QUIC_TRANSPORT_ERROR_STREAM_LIMIT;
> +	else
> +		frame->errcode =3D QUIC_TRANSPORT_ERROR_STREAM_STATE;
> +	return err;
>  }
> =20
>  static int quic_frame_stream_process(struct sock *sk, struct quic_frame *f=
rame,
>  				     u8 type, gfp_t gfp)
>  {
> -	return -EOPNOTSUPP;
> +	struct quic_stream_table *streams =3D quic_streams(sk);
> +	u64 stream_id, payload_len, offset =3D 0;
> +	struct quic_stream *stream;
> +	struct quic_frame *nframe;
> +	u32 len =3D frame->len;
> +	u8 *p =3D frame->data;
> +	int err;
> +
> +	if (!quic_get_var(&p, &len, &stream_id))
> +		return -EINVAL;
> +	if (type & QUIC_STREAM_BIT_OFF) {
> +		if (!quic_get_var(&p, &len, &offset))
> +			return -EINVAL;
> +	}
> +
> +	payload_len =3D len;
> +	if (type & QUIC_STREAM_BIT_LEN) {
> +		if (!quic_get_var(&p, &len, &payload_len) || payload_len > len)
> +			return -EINVAL;
> +	}
> +	/* rfc9000#section-19.8:
> +	 *
> +	 * The largest offset delivered on a stream -- the sum of the offset
> +	 * and data length -- cannot exceed 2^62-1, as it is not possible to
> +	 * provide flow control credit for that data. Receipt of a frame that
> +	 * exceeds this limit MUST be treated as a connection error of type
> +	 * FRAME_ENCODING_ERROR or FLOW_CONTROL_ERROR.
> +	 */
> +	if (offset + payload_len > QUIC_VARINT_8BYTE_MAX) {
> +		frame->errcode =3D QUIC_TRANSPORT_ERROR_FRAME_ENCODING;
> +		return -EINVAL;
> +	}
> +
> +	/* Look up the stream for receiving data (may create it if valid). */
> +	stream =3D quic_stream_get(streams, (s64)stream_id, MSG_QUIC_STREAM_NEW,
> +				 quic_is_serv(sk), false, false, sock_net(sk),
> +				 gfp);
> +	if (IS_ERR(stream)) {
> +		/* rfc9000#section-4.6:
> +		 *
> +		 * An endpoint that receives a frame with a stream ID exceeding
> +		 * the limit it has sent MUST treat this as a connection error
> +		 * of type STREAM_LIMIT_ERROR.
> +		 *
> +		 * rfc9000#section-19.8:
> +		 *
> +		 * An endpoint MUST terminate the connection with error
> +		 * STREAM_STATE_ERROR if it receives a STREAM frame for a
> +		 * locally initiated stream that has not yet been created, or
> +		 * for a send-only stream.
> +		 */
> +		err =3D quic_frame_stream_error(stream, frame);
> +		if (err)
> +			return err;
> +		goto out;
> +	}
> +
> +	/* Follows the same processing logic as quic_frame_crypto_process(). */
> +	nframe =3D quic_frame_rx_alloc(frame, p, payload_len, gfp);
> +	if (!nframe)
> +		return -ENOMEM;
> +
> +	nframe->offset =3D offset;
> +	nframe->stream =3D stream;
> +	nframe->stream_fin =3D !!(type & QUIC_STREAM_BIT_FIN);
> +	nframe->level =3D frame->level;
> +	nframe->bytes =3D nframe->len;
> +
> +	err =3D quic_inq_stream_recv(sk, nframe, gfp);
> +	if (err) {
> +		frame->errcode =3D nframe->errcode;
> +		quic_frame_put(nframe);
> +		return err;
> +	}
> +
> +out:
> +	len -=3D payload_len;
> +	return (int)(frame->len - len);
>  }
> =20
>  static int quic_frame_ack_process(struct sock *sk, struct quic_frame *fram=
e,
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

[Severity: Medium]
quic: drop of ECN signal when time is zero in quic_frame_ack_process()

Consequence and blast radius: Permanent suppression of congestion window redu=
ction for an ECN-CE congestion signal when an ACK_ECN frame reports a newly i=
ncreased CE count while its largest acknowledged packet was already acknowled=
ged (or previously removed from packet_sent_list); no crash or memory corrupt=
ion, but congestion control fails to respond to network congestion. Actor, pr=
ivilege, and threat-model boundary: Occurs on normal network paths with packe=
t reordering on ECN-enabled connections; regular functional/protocol bug, not=
 a security vulnerability. Likelihood, preconditions, and confidence: High co=
nfidence, verified across net/quic/frame.c, net/quic/outqueue.c, net/quic/pns=
pace.h, and net/quic/cong.c, and still present at series end.

1. In quic_frame_ack_process() (net/quic/frame.c:1189), time is initialized t=
o 0 (and also declared as s64 instead of u64, causing a pointer-sign mismatch=
 with u64 *ack_largest_time).
2. In quic_outq_transmitted_sack() (net/quic/outqueue.c:813-817), *ack_larges=
t_time is assigned only when a packet with sent->number =3D=3D ack_largest is=
 still present on outq->packet_sent_list.
3. When an earlier CE-marked packet arrives out of order after a higher-numbe=
red packet was already acknowledged (so the peer sends an ACK_ECN with the sa=
me largest and an incremented ECN-CE count), ack_largest is no longer in outq=
->packet_sent_list and time remains 0.
4. At net/quic/frame.c:1312, quic_pnspace_set_ecn_peer(space, ecn_count) unco=
nditionally updates space->ecn_count[QUIC_ECN_PEER][QUIC_ECN_CE] to the highe=
r count and returns true.
5. At line 1313, quic_cong_on_process_ecn(cong, time) is called with time =3D=
=3D 0. Inside quic_cong_on_process_ecn() (net/quic/cong.c:122), quic_cong_in_=
recovery(cong, 0) evaluates 0 <=3D cong->recovery_time (net/quic/cong.h:128).=
 Because recovery_time is unsigned u64, 0 <=3D cong->recovery_time is uncondi=
tionally true even when recovery_time =3D=3D 0.
6. Consequently, cong->ops->on_process_ecn(cong) is skipped and the congestio=
n window is not reduced; because the stored peer CE counter was already incre=
mented, subsequent ACKs will not trigger recovery for that CE event either.

> +
> +	if (!quic_get_var(&p, &len, &largest) ||
> +	    !quic_get_var(&p, &len, &delay) ||
> +	    !quic_get_var(&p, &len, &count) ||
> +	    !quic_get_var(&p, &len, &first_range))
> +		return -EINVAL;
> +
> +	space =3D quic_pnspace(sk, level);
> +	if ((s64)largest >=3D space->next_pn) {
> +		/* rfc9000#section-13.1:
> +		 *
> +		 * An endpoint SHOULD treat receipt of an acknowledgment for a
> +		 * packet it did not send as a connection error of type
> +		 * PROTOCOL_VIOLATION, if it is able to detect the condition.
> +		 */
> +		frame->errcode =3D QUIC_TRANSPORT_ERROR_PROTOCOL_VIOLATION;
> +		return -EINVAL;
> +	}
> +
> +	/* rfc9000#section-19.3.1:
> +	 *
> +	 * smallest =3D largest - ack_range.
> +	 *
> +	 * If any computed packet number is negative, an endpoint MUST generate
> +	 * a connection error of type FRAME_ENCODING_ERROR.
> +	 */
> +	if (first_range > largest) {
> +		frame->errcode =3D QUIC_TRANSPORT_ERROR_FRAME_ENCODING;
> +		return -EINVAL;
> +	}
> +
> +	gap_p =3D p;
> +	gap_len =3D len;
> +	smallest =3D largest - first_range;
> +	for (i =3D 0; i < count; i++) {
> +		if (!quic_get_var(&p, &len, &gap) ||
> +		    !quic_get_var(&p, &len, &range))
> +			return -EINVAL;
> +		/* rfc9000#section-19.3.1:
> +		 *
> +		 * smallest =3D largest - ack_range;
> +		 * largest =3D previous_smallest - gap - 2.
> +		 *
> +		 * If any computed packet number is negative, an endpoint MUST
> +		 * generate a connection error of type FRAME_ENCODING_ERROR.
> +		 */
> +		if (gap + 2 > smallest || range > smallest - gap - 2) {
> +			frame->errcode =3D QUIC_TRANSPORT_ERROR_FRAME_ENCODING;
> +			return -EINVAL;
> +		}
> +		smallest =3D smallest - gap - 2 - range;
> +	}
> +
> +	if (type =3D=3D QUIC_FRAME_ACK_ECN &&
> +	    (!quic_get_var(&p, &len, &ecn_count[QUIC_ECN_ECT0]) ||
> +	     !quic_get_var(&p, &len, &ecn_count[QUIC_ECN_ECT1]) ||
> +	     !quic_get_var(&p, &len, &ecn_count[QUIC_ECN_CE])))
> +		return -EINVAL;
> +
> +	max_pn_acked =3D space->max_pn_acked_seen;
> +	quic_pnspace_reset_ecn_acked(space);
> +
> +	smallest =3D largest - first_range;
> +	/* Adjust by the ACK delay exponent, capping to avoid shift/u32
> +	 * overflow; an overlarge delay is dropped by the RTT update.
> +	 */
> +	delay =3D min_t(u64, delay, U32_MAX >> outq->ack_delay_exponent);
> +	delay <<=3D outq->ack_delay_exponent;
> +	if (quic_is_established(sk) && delay > cong->max_ack_delay)
> +		delay =3D cong->max_ack_delay;
> +
> +	/* rfc9002#section-7.8:
> +	 *
> +	 * Snapshot whether the sender was cwnd-limited before processing this
> +	 * ACK batch. One MSS of slack matches the send-path blocking check.
> +	 */
> +	cong->window_limited =3D outq->inflight + cong->mss > outq->window;
> +
> +	/* ACK transmitted packets within [smallest, largest] range. */
> +	quic_outq_transmitted_sack(sk, level, (s64)largest, (s64)smallest,

[Severity: High]
quic: O(G*N) packet_sent_list rescans per ACK in quic_frame_ack_process()

Consequence and blast radius: Processing a multi-range ACK frame rescans outq=
->packet_sent_list from the tail and recomputes pacing via div64_ul() up to 3=
3 times per ACK frame synchronously in softirq under the socket lock, causing=
 O(G * N) per-frame and O(K * G * N) per-packet CPU amplification, softirq st=
alls, and throughput collapse on high-BDP connections. Actor, privilege, and =
threat-model boundary: Any untrusted remote QUIC peer (client or server) on a=
n established connection can trigger this over the network without local priv=
ileges, crossing the remote network peer security boundary; benign high-BDP c=
onnections experiencing packet loss or reordering also hit it on the hot RX A=
CK path. Triggering path and proof: In net/quic/frame.c, quic_frame_ack_proce=
ss() calls quic_outq_transmitted_sack() once for the first ACK range and then=
 once per additional gap/range pair up to QUIC_PN_MAP_MAX_GABS (32, net/quic/=
pnspace.h:11), for up to 33 calls per ACK frame. Each call to quic_outq_trans=
mitted_sack() (net/quic/outqueue.c:787-846) restarts list_for_each_entry_safe=
_reverse(sent, prev, &outq->packet_sent_list, list) from the tail, skips all =
higher-numbered unacked packets until sent->number < smallest, and unconditio=
nally calls quic_cong_pace_update() (which executes div64_ul() in net/quic/co=
ng.c:194). Because ACK ranges within an ACK frame are strictly decreasing and=
 packet_sent_list is ordered by increasing packet number per level, restartin=
g from the tail rescans all remaining in-flight packets above each range inst=
ead of advancing a shared reverse cursor and updating pacing once. An untrust=
ed peer can pack ~17 minimal 32-range ACK frames into a single 1200-byte pack=
et (or hundreds into a larger UDP datagram up to QUIC_MAX_UDP_PAYLOAD =3D 655=
27) referencing older packet numbers, forcing hundreds to thousands of full t=
ail-to-head list traversals and 64-bit divisions per received packet in softi=
rq. Confirmed unchanged through series end (7f92a82df19003e0f467b668864c4a4ef=
b7987db).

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
> +
> +	if (type !=3D QUIC_FRAME_ACK_ECN) {
> +		/* ECN-marked packets acknowledged without ECN counts; skip
> +		 * reordered ACKs as below.
> +		 */
> +		if (space->max_pn_acked_seen > max_pn_acked &&
> +		    quic_pnspace_has_ecn_acked(space))
> +			quic_outq_reset_ecn(sk, true);
> +		goto out;
> +	}
> +
> +	/* rfc9000#section-13.4.2.1:
> +	 *
> +	 * Validating ECN counts from reordered ACK frames can result in
> +	 * failure. An endpoint MUST NOT fail ECN validation as a result of
> +	 * processing an ACK frame that does not increase the largest
> +	 * acknowledged packet number.
> +	 */
> +	if (space->max_pn_acked_seen > max_pn_acked &&
> +	    !quic_pnspace_validate_ecn(space, ecn_count)) {
> +		quic_outq_reset_ecn(sk, true);
> +		goto out;
> +	}
> +	if (quic_pnspace_set_ecn_peer(space, ecn_count)) {
> +		quic_cong_on_process_ecn(cong, time);
> +		quic_outq_sync_window(sk, cong->window);
> +	}
> +out:
> +	return (int)(frame->len - len);
>  }
> =20
>  static int quic_frame_new_conn_id_process(struct sock *sk,
>  					  struct quic_frame *frame, u8 type,
>  					  gfp_t gfp)
>  {
> -	return -EOPNOTSUPP;
> +	struct quic_conn_id_set *id_set =3D quic_dest(sk);
> +	u64 seqno, prior, length, first, last;
> +	struct quic_conn_id dcid =3D {};
> +	u8 *p =3D frame->data, *token;
> +	u32 len =3D frame->len;
> +	int err;
> +
> +	if (!quic_conn_id_active(id_set)->len) {
> +		/* rfc9000#section-19.15:
> +		 *
> +		 * An endpoint that is sending packets with a zero-length
> +		 * Destination Connection ID MUST treat receipt of a
> +		 * NEW_CONNECTION_ID frame as a connection error of type
> +		 * PROTOCOL_VIOLATION.
> +		 */
> +		frame->errcode =3D QUIC_TRANSPORT_ERROR_PROTOCOL_VIOLATION;
> +		return -EINVAL;
> +	}
> +	if (!quic_get_var(&p, &len, &seqno) || seqno > U32_MAX ||
> +	    !quic_get_var(&p, &len, &prior) ||
> +	    !quic_get_int(&p, &len, &length, 1))
> +		return -EINVAL;
> +	/* rfc9000#section-19.15: a Length outside 1..20 or a Retire Prior To
> +	 * greater than the Sequence Number is a FRAME_ENCODING_ERROR.
> +	 */
> +	if (!length || length > QUIC_CONN_ID_MAX_LEN || prior > seqno) {
> +		frame->errcode =3D QUIC_TRANSPORT_ERROR_FRAME_ENCODING;
> +		return -EINVAL;
> +	}
> +	if (length + QUIC_CONN_ID_TOKEN_LEN > len)
> +		return -EINVAL;
> +
> +	memcpy(dcid.data, p, length);
> +	dcid.len =3D (u8)length;
> +	token =3D p + length;
> +
> +	/* Reject prior beyond the last CID to limit out-of-order
> +	 * NEW_CONNECTION_ID frames cached in the list, unless the frame adds
> +	 * the next CID and retires all earlier ones.
> +	 */
> +	last =3D quic_conn_id_last_number(id_set);
> +	if (prior > last && seqno !=3D last + 1)
> +		return -EINVAL;
> +
> +	first =3D quic_conn_id_first_number(id_set);
> +	if (seqno < first) /* This seqno was already used, skip processing. */
> +		goto out;
> +	if (prior < first)
> +		prior =3D first;
> +	if (seqno - prior + 1 > id_set->max_count) {
> +		/* rfc9000#section-5.1.1:
> +		 *
> +		 * After processing a NEW_CONNECTION_ID frame and adding and
> +		 * retiring active connection IDs, if the number of active
> +		 * connection IDs exceeds the value advertised in its
> +		 * active_connection_id_limit transport parameter, an endpoint
> +		 * MUST close the connection with an error of type
> +		 * CONNECTION_ID_LIMIT_ERROR.
> +		 */
> +		frame->errcode =3D QUIC_TRANSPORT_ERROR_CONNECTION_ID_LIMIT;
> +		return -EINVAL;
> +	}
> +
> +	err =3D quic_conn_id_add(id_set, &dcid, seqno, token, gfp);

[Severity: Medium]
quic: probe alt path before retiring CIDs in quic_frame_new_conn_id_process()

Consequence and blast radius: Corrupts destination CID selection during path =
migration by aliasing id_set->active and id_set->alt to the same connection I=
D even when another unused CID is available (violating RFC 9000 Sections 5.1.=
2 and 9.5), and leaves path migration state mutated (QUIC_PATH_ALT_PENDING ->=
 QUIC_PATH_ALT_PROBING, ECN reset, PATH_CHALLENGE queued, QUIC_TIMER_PATH arm=
ed) if subsequent retirement fails with -ENOMEM. Actor, privilege, and threat=
-model boundary: Triggerable by a remote peer sending NEW_CONNECTION_ID with =
an increased Retire Prior To while path migration is pending; localized proto=
col/state bug on that connection rather than memory corruption or system DoS.=
 Likelihood, preconditions, and confidence: High confidence, verified in net/=
quic/frame.c, net/quic/connid.c, net/quic/connid.h, and net/quic/outqueue.c, =
and still present at series end.

1. In quic_frame_new_conn_id_process() (net/quic/frame.c:1387-1410), after qu=
ic_conn_id_add() inserts the new destination CID, lines 1394-1395 immediately=
 call quic_outq_probe_path_alt(sk, true, gfp) when paths is in QUIC_PATH_ALT_=
PENDING, before lines 1405-1410 retire CIDs below prior via quic_outq_transmi=
t_retire_conn_id().
2. Suppose id_set is in QUIC_PATH_ALT_PENDING with list {2, 4} (first =3D 2, =
count =3D 1, last =3D 2, active =3D CID 2, alt =3D NULL; CID 4 arrived out-of=
-order earlier) and the peer sends NEW_CONNECTION_ID(seqno =3D 3, prior =3D 3=
).
3. quic_conn_id_add() inserts CID 3 between 2 and 4, making list {2, 3, 4} wi=
th count =3D 3 and last =3D 4. Lines 1394-1395 then call quic_outq_probe_path=
_alt() -> quic_conn_id_select_alt(id_set, false) (net/quic/connid.h:93-95), w=
hich sees active->number (2) !=3D last (4), selects id_set->alt =3D list_next=
_entry(active) =3D CID 3, sets alt_state to QUIC_PATH_ALT_PROBING, resets ECN=
, queues PATH_CHALLENGE on path 1, and arms QUIC_TIMER_PATH.
4. Immediately afterward at line 1406, quic_outq_transmit_retire_conn_id(sk, =
3, ...) retires CID 2 via quic_conn_id_retire() (net/quic/connid.c:250-254). =
Because id_set->active =3D=3D CID 2 is retired, id_set->active is reassigned =
to list_first_entry(list), which is CID 3. Now id_set->active =3D=3D id_set->=
alt =3D=3D CID 3, causing both paths to collide on CID 3 even though CID 4 is=
 available and unused.
5. Furthermore, if quic_outq_transmit_retire_conn_id() fails (e.g. -ENOMEM in=
 quic_frame_alloc()), quic_frame_new_conn_id_process() returns the error whil=
e quic_outq_probe_path_alt() has already transitioned paths from QUIC_PATH_AL=
T_PENDING to QUIC_PATH_ALT_PROBING, reset ECN, queued PATH_CHALLENGE, and arm=
ed the path timer.
6. Performing CID retirement below prior before checking QUIC_PATH_ALT_PENDIN=
G and invoking quic_outq_probe_path_alt() avoids both aliasing active/alt CID=
s and mutating path state before a fallible step.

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
> +
> +	len -=3D (length + QUIC_CONN_ID_TOKEN_LEN);
> +	return (int)(frame->len - len);
>  }
> =20
>  static int quic_frame_retire_conn_id_process(struct sock *sk,
>  					     struct quic_frame *frame, u8 type,
>  					     gfp_t gfp)
>  {
> -	return -EOPNOTSUPP;
> +	struct quic_conn_id_set *id_set =3D quic_source(sk);
> +	struct quic_connection_id_info info =3D {};
> +	struct quic_conn_id *conn_id;
> +	u64 seqno, last, first;
> +	u32 len =3D frame->len;
> +	u8 *p =3D frame->data;
> +	int err;
> +
> +	if (!quic_conn_id_active(id_set)->len) {
> +		/* rfc9000#section-19.16:
> +		 *
> +		 * An endpoint that provides a zero-length connection ID MUST
> +		 * treat receipt of a RETIRE_CONNECTION_ID frame as a
> +		 * connection error of type PROTOCOL_VIOLATION.
> +		 */
> +		frame->errcode =3D QUIC_TRANSPORT_ERROR_PROTOCOL_VIOLATION;
> +		return -EINVAL;
> +	}
> +	if (!quic_get_var(&p, &len, &seqno))
> +		return -EINVAL;
> +
> +	if (QUIC_SKB_CB(frame->skb)->seqno =3D=3D seqno) {
> +		/* The sequence number specified in a RETIRE_CONNECTION_ID
> +		 * frame MUST NOT refer to the Destination Connection ID field
> +		 * of the packet in which the frame is contained. The peer MAY
> +		 * treat this as a connection error of type PROTOCOL_VIOLATION.
> +		 */
> +		frame->errcode =3D QUIC_TRANSPORT_ERROR_PROTOCOL_VIOLATION;
> +		return -EINVAL;
> +	}
> +	first =3D quic_conn_id_first_number(id_set);
> +	last  =3D quic_conn_id_last_number(id_set);
> +	if (seqno > last) {
> +		/* rfc9000#section-19.16:
> +		 *
> +		 * Receipt of a RETIRE_CONNECTION_ID frame containing a sequence
> +		 * number greater than any previously sent to the peer MUST be
> +		 * treated as a connection error of type PROTOCOL_VIOLATION.
> +		 */
> +		frame->errcode =3D QUIC_TRANSPORT_ERROR_PROTOCOL_VIOLATION;
> +		return -EINVAL;
> +	}
> +	if (seqno + 1 + id_set->max_count > U32_MAX)
> +		return -EINVAL;
> +	conn_id =3D quic_conn_id_find(id_set, seqno);
> +	if (seqno >=3D first && conn_id && !quic_conn_id_dead(conn_id)) {
> +		if (id_set->use_count =3D=3D 1) {
> +			/* Retiring the last active Connection ID is a
> +			 * PROTOCOL_VIOLATION.
> +			 */
> +			frame->errcode =3D
> +				QUIC_TRANSPORT_ERROR_PROTOCOL_VIOLATION;
> +			return -EINVAL;
> +		}
> +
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
> +	if (err)
> +		return err;
> +	return (int)(frame->len - len);
>  }
> =20
>  static int quic_frame_new_token_process(struct sock *sk,
>  					struct quic_frame *frame, u8 type,
>  					gfp_t gfp)
>  {
> -	return -EOPNOTSUPP;
> +	struct quic_data *token =3D quic_token(sk);
> +	u32 len =3D frame->len;
> +	u8 *p =3D frame->data;
> +	u64 length;
> +
> +	if (quic_is_serv(sk)) {
> +		/* rfc9000#section-19.7:
> +		 *
> +		 * A server MUST treat receipt of a NEW_TOKEN frame as a
> +		 * connection error of type PROTOCOL_VIOLATION.
> +		 */
> +		frame->errcode =3D QUIC_TRANSPORT_ERROR_PROTOCOL_VIOLATION;
> +		return -EINVAL;
> +	}
> +
> +	if (!quic_get_var(&p, &len, &length) || length > len ||
> +	    length > QUIC_TOKEN_MAX_LEN)
> +		return -EINVAL;
> +	if (!length) {
> +		/* rfc9000#section-19.7:
> +		 *
> +		 * The token MUST NOT be empty. A client MUST treat receipt of
> +		 * a NEW_TOKEN frame with an empty Token field as a connection
> +		 * error of type FRAME_ENCODING_ERROR.
> +		 */
> +		frame->errcode =3D QUIC_TRANSPORT_ERROR_FRAME_ENCODING;
> +		return -EINVAL;
> +	}
> +
> +	/* Store the token internally so user space can retrieve it via
> +	 * getsockopt().
> +	 */
> +	if (quic_data_dup(token, p, length, gfp))
> +		return -ENOMEM;
> +	/* Notify upper layers that a valid NEW_TOKEN was received. */
> +	quic_inq_event_recv(sk, QUIC_EVENT_NEW_TOKEN, token->data, token->len,
> +			    gfp);
> +
> +	len -=3D length;
> +	return (int)(frame->len - len);
>  }
> =20
>  static int quic_frame_handshake_done_process(struct sock *sk,
>  					     struct quic_frame *frame, u8 type,
>  					     gfp_t gfp)
>  {
> -	return -EOPNOTSUPP;
> +	struct quic_path_group *paths =3D quic_paths(sk);
> +
> +	if (quic_is_serv(sk)) {
> +		/* rfc9000#section-19.20:
> +		 *
> +		 * A server MUST treat receipt of a HANDSHAKE_DONE frame as a
> +		 * connection error of type PROTOCOL_VIOLATION.
> +		 */
> +		frame->errcode =3D QUIC_TRANSPORT_ERROR_PROTOCOL_VIOLATION;
> +		return -EINVAL;
> +	}
> +
> +	/* Handshake is complete and clean up transmitted handshake packets. */

[Severity: High]
quic: unguarded quic_outq_space_discard() per HANDSHAKE_DONE byte

Consequence and blast radius: A single received 1-RTT packet filled with 1-by=
te HANDSHAKE_DONE (0x1e) frames triggers ~1,200 (and up to ~65,000 in a max-s=
ized UDP datagram) full linear scans of outq->packet_sent_list and outq->cont=
rol_list, repeated loss-timer updates via quic_outq_update_loss_timer(), and =
repeated resets of outq->pto_count to 0 synchronously inside softirq under th=
e socket lock, causing severe softirq CPU amplification DoS and resetting PTO=
 backoff. Actor, privilege, and threat-model boundary: An untrusted remote QU=
IC server communicating with a kernel QUIC client over the network can trigge=
r this without local privileges by sending a crafted 1-RTT packet on an estab=
lished connection, crossing the remote network peer security boundary. Trigge=
ring path and proof: HANDSHAKE_DONE is permitted in 1-RTT packets (QUIC_A___R=
___1, net/quic/frame.c:2674) and has zero payload (quic_frame_handshake_done_=
process() returns 0), so quic_frame_process() advances by 1 byte per frame. B=
ecause quic_frame_handshake_done_process() (net/quic/frame.c:1561-1562) does =
not check whether the handshake space has already been discarded (for example=
 via !quic_crypto(sk, QUIC_CRYPTO_HANDSHAKE)->send_ready or quic_is_confirmed=
(sk)), every 0x1e byte unconditionally invokes quic_outq_space_discard(sk, QU=
IC_CRYPTO_HANDSHAKE, gfp) (net/quic/outqueue.c:900-913), which walks every in=
-flight APP packet in outq->packet_sent_list via quic_outq_psent_list_purge()=
, walks all of outq->control_list via quic_outq_control_list_purge(), zeroes =
outq->pto_count, and calls quic_outq_update_loss_timer() (reading ktime and r=
esetting/stopping the loss timer). With thousands of in-flight APP packets, a=
 single 1200-byte packet produces millions of list-node walks and over a thou=
sand timer updates in one softirq invocation. Confirmed unchanged through ser=
ies end (7f92a82df19003e0f467b668864c4a4efb7987db).

> +	paths->validated =3D 1;
> +	quic_outq_space_discard(sk, QUIC_CRYPTO_HANDSHAKE, gfp);
> +
> +	if (paths->pref_addr) {
> +		/* Initiate probing on the new path to validate it (e.g., send
> +		 * PATH_CHALLENGE).  This starts the connection migration
> +		 * procedure.
> +		 */
> +		quic_outq_probe_path_alt(sk, true, gfp);
> +		paths->pref_addr =3D 0;
> +	}
> +	return 0;
>  }
> =20
>  static int quic_frame_padding_process(struct sock *sk, struct quic_frame *=
frame,
>  				      u8 type, gfp_t gfp)
>  {
> -	return -EOPNOTSUPP;
> +	u8 *p =3D frame->data;
> +
> +	/* Some implementations put the PADDING frame ahead of other frames.
> +	 * We need to skip over zero bytes and find the first non-zero byte,
> +	 * which marks the start of the next frame.
> +	 */
> +	for (; p !=3D frame->data + frame->len && !(*p); p++)
> +		;
> +	return (int)(p - frame->data);
>  }
> =20
>  static int quic_frame_ping_process(struct sock *sk, struct quic_frame *fra=
me,
>  				   u8 type, gfp_t gfp)
>  {
> -	return -EOPNOTSUPP;
> +	return 0; /* No content. */
>  }
> =20
>  static int quic_frame_path_challenge_process(struct sock *sk,
>  					     struct quic_frame *frame, u8 type,
>  					     gfp_t gfp)
>  {
> -	return -EOPNOTSUPP;
> +	u8 entropy[QUIC_PATH_ENTROPY_LEN];
> +	struct quic_frame *pos;
> +	u32 len =3D frame->len;
> +	int err;
> +
> +	if (len < QUIC_PATH_ENTROPY_LEN)
> +		return -EINVAL;
> +	/* rfc9000#section-19.17:
> +	 *
> +	 * The recipient of this frame MUST generate a PATH_RESPONSE frame
> +	 * containing the same Data value.
> +	 */
> +	memcpy(entropy, frame->data, QUIC_PATH_ENTROPY_LEN);
> +
> +	/* Keep at most one unsent PATH_RESPONSE per path. */
> +	pos =3D quic_outq_control_find(sk, QUIC_FRAME_PATH_RESPONSE, frame->path);
> +	if (pos) {
> +		memcpy(pos->data + 1, entropy, QUIC_PATH_ENTROPY_LEN);
> +		goto out;
> +	}
> +
> +	err =3D quic_outq_transmit_frame(sk, QUIC_FRAME_PATH_RESPONSE, entropy,
> +				       frame->path, true, gfp);
> +	if (err)
> +		return err;
> +
> +out:
> +	len -=3D QUIC_PATH_ENTROPY_LEN;
> +	return (int)(frame->len - len);
>  }
> =20
>  static int quic_frame_reset_stream_process(struct sock *sk,
>  					   struct quic_frame *frame, u8 type,
>  					   gfp_t gfp)
>  {
> -	return -EOPNOTSUPP;
> +	struct quic_stream_table *streams =3D quic_streams(sk);
> +	struct quic_outqueue *outq =3D quic_outq(sk);
> +	struct quic_inqueue *inq =3D quic_inq(sk);
> +	struct quic_stream_update update =3D {};
> +	u64 stream_id, errcode, finalsz;
> +	struct quic_stream *stream;
> +	u32 len =3D frame->len;
> +	u8 *p =3D frame->data;
> +	int err;
> +
> +	if (!quic_get_var(&p, &len, &stream_id) ||
> +	    !quic_get_var(&p, &len, &errcode) ||
> +	    !quic_get_var(&p, &len, &finalsz))
> +		return -EINVAL;
> +
> +	stream =3D quic_stream_get(streams, (s64)stream_id, MSG_QUIC_STREAM_NEW,
> +				 quic_is_serv(sk), false, false, sock_net(sk),
> +				 gfp);
> +	if (IS_ERR(stream)) {
> +		/* rfc9000#section-19.4:
> +		 *
> +		 * An endpoint that receives a RESET_STREAM frame for a
> +		 * send-only stream MUST terminate the connection with error
> +		 * STREAM_STATE_ERROR.
> +		 */
> +		err =3D quic_frame_stream_error(stream, frame);
> +		if (err)
> +			return err;
> +		goto out;
> +	}
> +
> +	if (finalsz < stream->recv.highest ||
> +	    (stream->recv.state =3D=3D QUIC_STREAM_RECV_STATE_SIZE_KNOWN &&
> +	     stream->recv.finalsz !=3D finalsz)) {
> +		/* rfc9000#section-4.5:
> +		 *
> +		 * Once a final size for a stream is known, it cannot change.
> +		 * If a RESET_STREAM or STREAM frame is received indicating a
> +		 * change in the final size for the stream, an endpoint SHOULD
> +		 * respond with an error of type FINAL_SIZE_ERROR.
> +		 */
> +		frame->errcode =3D QUIC_TRANSPORT_ERROR_FINAL_SIZE;
> +		return -EINVAL;
> +	}
> +
> +	if (stream->recv.state >=3D QUIC_STREAM_RECV_STATE_RECVD) {
> +		if (finalsz !=3D stream->recv.offset) {
> +			frame->errcode =3D QUIC_TRANSPORT_ERROR_FINAL_SIZE;
> +			return -EINVAL;
> +		}
> +		goto out; /* Skip if stream has received all data or a reset. */
> +	}
> +
> +	if (finalsz > stream->recv.max_bytes ||
> +	    inq->highest + (finalsz - stream->recv.highest) > inq->max_bytes) {
> +		frame->errcode =3D QUIC_TRANSPORT_ERROR_FLOW_CONTROL;
> +		return -EINVAL;
> +	}
> +
> +	/* Notify that stream has received a reset. */
> +	update.id =3D (s64)stream_id;
> +	update.state =3D QUIC_STREAM_RECV_STATE_RESET_RECVD;
> +	update.errcode =3D errcode;
> +	update.finalsz =3D finalsz;
> +	quic_inq_event_recv(sk, QUIC_EVENT_STREAM_UPDATE, &update,
> +			    sizeof(update), gfp);
> +
> +	/* rfc9000#section-3.2:
> +	 *
> +	 * Receiving a RESET_STREAM frame in the "Recv" or "Size Known" state
> +	 * causes the stream to enter the "Reset Recvd" state.
> +	 */
> +	stream->recv.state =3D update.state;
> +	stream->recv.finalsz =3D update.finalsz;
> +	stream->recv.offset =3D update.finalsz;
> +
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
> +
> +	/* Account remaining stream data as consumed for connection-level flow
> +	 * control. Otherwise inq->bytes diverges from peer outq->bytes after
> +	 * RESET_STREAM.
> +	 */
> +	inq->highest +=3D (finalsz - stream->recv.highest);
> +	quic_inq_flow_control(sk, NULL, finalsz - stream->recv.bytes, gfp);
> +
> +	/* Advance recv.highest too, so bytes accounted here are not re-checked
> +	 * against the flow-control budget by a reordered STREAM frame.
> +	 */
> +	stream->recv.highest =3D finalsz;
> +
> +	/* Release the receive stream. */
> +	quic_stream_put(streams, stream, quic_is_serv(sk), false);
> +out:
> +	return (int)(frame->len - len);
>  }
> =20
>  static int quic_frame_stop_sending_process(struct sock *sk,
>  					   struct quic_frame *frame, u8 type,
>  					   gfp_t gfp)
>  {
> -	return -EOPNOTSUPP;
> +	struct quic_stream_table *streams =3D quic_streams(sk);
> +	struct quic_stream_update update =3D {};
> +	struct quic_stream *stream;
> +	struct quic_errinfo info;
> +	u64 stream_id, errcode;
> +	u32 len =3D frame->len;
> +	u8 *p =3D frame->data;
> +	int err;
> +
> +	if (!quic_get_var(&p, &len, &stream_id) ||
> +	    !quic_get_var(&p, &len, &errcode))
> +		return -EINVAL;
> +
> +	stream =3D quic_stream_get(streams, (s64)stream_id, MSG_QUIC_STREAM_NEW,
> +				 quic_is_serv(sk), true, false, sock_net(sk),
> +				 gfp);
> +	if (IS_ERR(stream)) {
> +		/* rfc9000#section-19.5:
> +		 *
> +		 * Receiving a STOP_SENDING frame for a locally initiated
> +		 * stream that has not yet been created MUST be treated as a
> +		 * connection error of type STREAM_STATE_ERROR.  An endpoint
> +		 * that receives a STOP_SENDING frame for a receive-only stream
> +		 * MUST terminate the connection with error STREAM_STATE_ERROR.
> +		 */
> +		err =3D quic_frame_stream_error(stream, frame);
> +		if (err)
> +			return err;
> +		goto out;
> +	}
> +
> +	if (stream->send.state >=3D QUIC_STREAM_SEND_STATE_RECVD)
> +		goto out;
> +
> +	/* rfc9000#section-3.1:
> +	 *
> +	 * Alternatively, an endpoint might receive a STOP_SENDING frame from
> +	 * its peer. In either case, the endpoint sends a RESET_STREAM frame,
> +	 * which causes the stream to enter the "Reset Sent" state.
> +	 */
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
> +	sk->sk_write_space(sk);
> +out:
> +	return (int)(frame->len - len);
>  }
> =20
>  static int quic_frame_max_data_process(struct sock *sk,
>  				       struct quic_frame *frame, u8 type,
>  				       gfp_t gfp)
>  {
> -	return -EOPNOTSUPP;
> +	struct quic_outqueue *outq =3D quic_outq(sk);
> +	u32 len =3D frame->len;
> +	u8 *p =3D frame->data;
> +	u64 max_bytes;
> +
> +	if (!quic_get_var(&p, &len, &max_bytes))
> +		return -EINVAL;
> +
> +	if (max_bytes > outq->max_bytes) {
> +		/* Update only if the peer increases the allowed send data.
> +		 * Wake up processes blocked while attempting to send more
> +		 * data.
> +		 */
> +		outq->max_bytes =3D max_bytes;
> +		sk->sk_write_space(sk);
> +	}
> +
> +	return (int)(frame->len - len);
>  }
> =20
>  static int quic_frame_max_stream_data_process(struct sock *sk,
>  					      struct quic_frame *frame, u8 type,
>  					      gfp_t gfp)
>  {
> -	return -EOPNOTSUPP;
> +	struct quic_stream_table *streams =3D quic_streams(sk);
> +	struct quic_stream_max_data data;
> +	struct quic_stream *stream;
> +	u64 max_bytes, stream_id;
> +	u32 len =3D frame->len;
> +	u8 *p =3D frame->data;
> +	int err;
> +
> +	if (!quic_get_var(&p, &len, &stream_id) ||
> +	    !quic_get_var(&p, &len, &max_bytes))
> +		return -EINVAL;
> +
> +	stream =3D quic_stream_get(streams, (s64)stream_id, MSG_QUIC_STREAM_NEW,
> +				 quic_is_serv(sk), true, false, sock_net(sk),
> +				 gfp);
> +	if (IS_ERR(stream)) {
> +		/* rfc9000#section-19.10:
> +		 *
> +		 * Receiving a MAX_STREAM_DATA frame for a locally initiated
> +		 * stream that has not yet been created MUST be treated as a
> +		 * connection error of type STREAM_STATE_ERROR. An endpoint
> +		 * that receives a MAX_STREAM_DATA frame for a receive-only
> +		 * stream MUST terminate the connection with error
> +		 * STREAM_STATE_ERROR.
> +		 */
> +		err =3D quic_frame_stream_error(stream, frame);
> +		if (err)
> +			return err;
> +		goto out;
> +	}
> +
> +	if (max_bytes > stream->send.max_bytes) {
> +		/* Update only if the peer increases the allowed send data.
> +		 * Wake up processes blocked while attempting to send more
> +		 * data.
> +		 */
> +		stream->send.max_bytes =3D max_bytes;
> +		sk->sk_write_space(sk);
> +		/* Notify the application of updated per-stream flow control.
> +		 * This is useful for userspace to prioritize or schedule data
> +		 * transmission across multiple streams.
> +		 */
> +		data.id =3D stream->id;
> +		data.max_data =3D max_bytes;
> +		quic_inq_event_recv(sk, QUIC_EVENT_STREAM_MAX_DATA, &data,
> +				    sizeof(data), gfp);
> +	}
> +out:
> +	return (int)(frame->len - len);
>  }
> =20
> +#define QUIC_MAX_STREAMS_LIMIT	BIT_ULL(60)
> +
>  static int quic_frame_max_streams_uni_process(struct sock *sk,
>  					      struct quic_frame *frame,
>  					      u8 type, gfp_t gfp)
>  {
> -	return -EOPNOTSUPP;
> +	struct quic_stream_table *streams =3D quic_streams(sk);
> +	s64 stream_id =3D streams->send.max_uni_stream_id;
> +	u32 len =3D frame->len;
> +	u8 *p =3D frame->data;
> +	u64 max;
> +
> +	if (!quic_get_var(&p, &len, &max))
> +		return -EINVAL;
> +
> +	if (max > QUIC_MAX_STREAMS_LIMIT) {
> +		/* rfc9000#section-19.11:
> +		 *
> +		 * This value cannot exceed 2^60, as it is not possible to
> +		 * encode stream IDs larger than 2^62-1. Receipt of a frame
> +		 * that permits opening of a stream larger than this limit MUST
> +		 * be treated as a connection error of type
> +		 * FRAME_ENCODING_ERROR.
> +		 */
> +		frame->errcode =3D QUIC_TRANSPORT_ERROR_FRAME_ENCODING;
> +		return -EINVAL;
> +	}
> +
> +	/* rfc9000#section-19.11:
> +	 *
> +	 * Loss or reordering can cause an endpoint to receive a MAX_STREAMS
> +	 * frame with a lower stream limit than was previously received.
> +	 * MAX_STREAMS frames that do not increase the stream limit MUST be
> +	 * ignored.
> +	 */
> +	if (max <=3D quic_stream_id_to_streams(stream_id))
> +		goto out;
> +
> +	type =3D QUIC_STREAM_TYPE_CLIENT_UNI;
> +	if (quic_is_serv(sk))
> +		type =3D QUIC_STREAM_TYPE_SERVER_UNI;
> +	/* Notify the application of updated maximum uni-directional stream ID
> +	 * allowed to open.
> +	 */
> +	stream_id =3D quic_stream_streams_to_id(max, type);
> +	quic_inq_event_recv(sk, QUIC_EVENT_STREAM_MAX_STREAM, &stream_id,
> +			    sizeof(stream_id), gfp);
> +
> +	streams->send.max_uni_stream_id =3D stream_id;
> +	/* Wake up processes blocked while attempting to open a stream. */
> +	sk->sk_write_space(sk);
> +out:
> +	return (int)(frame->len - len);
>  }
> =20
>  static int quic_frame_max_streams_bidi_process(struct sock *sk,
>  					       struct quic_frame *frame,
>  					       u8 type, gfp_t gfp)
>  {
> -	return -EOPNOTSUPP;
> +	struct quic_stream_table *streams =3D quic_streams(sk);
> +	u32 len =3D frame->len;
> +	u8 *p =3D frame->data;
> +	s64 stream_id;
> +	u64 max;
> +
> +	if (!quic_get_var(&p, &len, &max))
> +		return -EINVAL;
> +
> +	/* Similar to quic_frame_max_streams_uni_process(), but applies to
> +	 * bidirectional streams.
> +	 */
> +	if (max > QUIC_MAX_STREAMS_LIMIT) {
> +		frame->errcode =3D QUIC_TRANSPORT_ERROR_FRAME_ENCODING;
> +		return -EINVAL;
> +	}
> +
> +	stream_id =3D streams->send.max_bidi_stream_id;
> +	if (max <=3D quic_stream_id_to_streams(stream_id))
> +		goto out;
> +
> +	type =3D QUIC_STREAM_TYPE_CLIENT_BIDI;
> +	if (quic_is_serv(sk))
> +		type =3D QUIC_STREAM_TYPE_SERVER_BIDI;
> +	stream_id =3D quic_stream_streams_to_id(max, type);
> +	quic_inq_event_recv(sk, QUIC_EVENT_STREAM_MAX_STREAM, &stream_id,
> +			    sizeof(stream_id), gfp);
> +
> +	streams->send.max_bidi_stream_id =3D stream_id;
> +	sk->sk_write_space(sk);
> +out:
> +	return (int)(frame->len - len);
>  }
> =20
>  static int quic_frame_connection_close_process(struct sock *sk,
>  					       struct quic_frame *frame,
>  					       u8 type, gfp_t gfp)
>  {
> -	return -EOPNOTSUPP;
> +	struct quic_outqueue *outq =3D quic_outq(sk);
> +	struct quic_connection_close c =3D {};
> +	u64 err_code, phrase_len, ftype =3D 0;
> +	u8 *p =3D frame->data, *data =3D NULL;
> +	u32 len =3D frame->len;
> +
> +	if (!quic_get_var(&p, &len, &err_code))
> +		return -EINVAL;
> +	if (type =3D=3D QUIC_FRAME_CONNECTION_CLOSE &&
> +	    !quic_get_var(&p, &len, &ftype))
> +		return -EINVAL;
> +
> +	if (!quic_get_var(&p, &len, &phrase_len) || phrase_len > len)
> +		return -EINVAL;
> +
> +	/* Notify that the peer closed connection with error info. */
> +	if (phrase_len) {
> +		if (phrase_len > QUIC_CLOSE_PHRASE_BUFFER_SIZE - 1)
> +			phrase_len =3D QUIC_CLOSE_PHRASE_BUFFER_SIZE - 1;
> +		memcpy(c.phrase, p, phrase_len);
> +		data =3D kmemdup(c.phrase, phrase_len + 1, gfp);
> +	}
> +	if (type =3D=3D QUIC_FRAME_CONNECTION_CLOSE)
> +		QUIC_INC_STATS(sock_net(sk), QUIC_MIB_FRM_INCLOSES);
> +	c.errcode =3D err_code;
> +	c.frame =3D ftype;
> +	quic_inq_event_recv(sk, QUIC_EVENT_CONNECTION_CLOSE, &c, sizeof(c),
> +			    gfp);
> +
> +	/* Save close frame info so that user space can retrieve it via
> +	 * getsockopt().
> +	 */
> +	outq->close_errcode =3D err_code;
> +	outq->close_frame =3D ftype;
> +	kfree(outq->close_phrase);
> +	outq->close_phrase =3D data;
> +
> +	quic_set_state(sk, QUIC_SS_CLOSED);
> +	pr_debug("%s: level: %d, errcode: %u, frame: %u\n", __func__,
> +		 frame->level, c.errcode, c.frame);
> +
> +	/* Stop processing further frames after a CLOSE frame. */
> +	return (int)frame->len;
>  }
> =20
>  static int quic_frame_data_blocked_process(struct sock *sk,
>  					   struct quic_frame *frame, u8 type,
>  					   gfp_t gfp)
>  {
> -	return -EOPNOTSUPP;
> +	struct quic_inqueue *inq =3D quic_inq(sk);
> +	u64 window, max_bytes, recv_max_bytes;
> +	u32 len =3D frame->len;
> +	u8 *p =3D frame->data;
> +	int err;
> +
> +	if (!quic_get_var(&p, &len, &max_bytes))
> +		return -EINVAL;
> +
> +	/* rfc9000#section-19.12:
> +	 *
> +	 * DATA_BLOCKED frames can be used as input to tuning of flow control
> +	 * algorithms.
> +	 *
> +	 * Like quic_inq_flow_control() but without the window-growth threshold.
> +	 */
> +	window =3D inq->max_data;
> +	if (sk_under_memory_pressure(sk))
> +		window >>=3D 1;
> +	recv_max_bytes =3D inq->max_bytes;
> +	if (recv_max_bytes >=3D inq->bytes + window)
> +		goto out;
> +
> +	inq->max_bytes =3D inq->bytes + window;
> +	err =3D quic_outq_transmit_frame(sk, QUIC_FRAME_MAX_DATA, inq, 0, true,
> +				       gfp);
> +	if (err) {
> +		/* If sending fails, restore previous max_bytes value. */
> +		inq->max_bytes =3D recv_max_bytes;
> +		return err;
> +	}
> +out:
> +	return (int)(frame->len - len);
>  }
> =20
>  static int quic_frame_stream_data_blocked_process(struct sock *sk,
>  						  struct quic_frame *frame,
>  						  u8 type, gfp_t gfp)
>  {
> -	return -EOPNOTSUPP;
> +	struct quic_stream_table *streams =3D quic_streams(sk);
> +	u64 stream_id, max_bytes, recv_max_bytes;
> +	u32 window, len =3D frame->len;
> +	struct quic_stream *stream;
> +	u8 *p =3D frame->data;
> +	int err;
> +
> +	if (!quic_get_var(&p, &len, &stream_id) ||
> +	    !quic_get_var(&p, &len, &max_bytes))
> +		return -EINVAL;
> +
> +	stream =3D quic_stream_get(streams, (s64)stream_id, MSG_QUIC_STREAM_NEW,
> +				 quic_is_serv(sk), false, false, sock_net(sk),
> +				 gfp);
> +	if (IS_ERR(stream)) {
> +		/* rfc9000#section-19.13:
> +		 *
> +		 * An endpoint that receives a STREAM_DATA_BLOCKED frame for a
> +		 * send-only stream MUST terminate the connection with error
> +		 * STREAM_STATE_ERROR.
> +		 */
> +		err =3D quic_frame_stream_error(stream, frame);
> +		if (err)
> +			return err;
> +		goto out;
> +	}
> +
> +	if (stream->recv.state >=3D QUIC_STREAM_RECV_STATE_RECVD)
> +		goto out; /* Skip if stream has received all data or a reset. */
> +
> +	/* Follows the same processing logic as
> +	 * quic_frame_data_blocked_process().
> +	 */
> +	window =3D stream->recv.window;
> +	if (sk_under_memory_pressure(sk))
> +		window >>=3D 1;
> +	recv_max_bytes =3D stream->recv.max_bytes;
> +	if (recv_max_bytes >=3D stream->recv.bytes + window)
> +		goto out;
> +
> +	stream->recv.max_bytes =3D stream->recv.bytes + window;
> +	err =3D quic_outq_transmit_frame(sk, QUIC_FRAME_MAX_STREAM_DATA, stream,
> +				       0, true, gfp);
> +	if (err) {
> +		stream->recv.max_bytes =3D recv_max_bytes;
> +		return err;
> +	}
> +out:
> +	return (int)(frame->len - len);
>  }
> =20
>  static int quic_frame_streams_blocked_uni_process(struct sock *sk,
>  						  struct quic_frame *frame,
>  						  u8 type, gfp_t gfp)
>  {
> -	return -EOPNOTSUPP;
> +	struct quic_stream_table *streams =3D quic_streams(sk);
> +	s64 stream_id =3D streams->recv.max_uni_stream_id;
> +	u32 len =3D frame->len;
> +	u8 *p =3D frame->data;
> +	u64 max;
> +	int err;
> +
> +	if (!quic_get_var(&p, &len, &max))
> +		return -EINVAL;
> +	if (max > QUIC_MAX_STREAMS_LIMIT) {
> +		/* rfc9000#section-19.14:
> +		 *
> +		 * This value cannot exceed 2^60, as it is not possible to
> +		 * encode stream IDs larger than 2^62-1. Receipt of a frame
> +		 * that encodes a larger stream ID MUST be treated as a
> +		 * connection error of type STREAM_LIMIT_ERROR or
> +		 * FRAME_ENCODING_ERROR.
> +		 */
> +		frame->errcode =3D QUIC_TRANSPORT_ERROR_FRAME_ENCODING;
> +		return -EINVAL;
> +	}
> +	if (max >=3D quic_stream_id_to_streams(stream_id))
> +		goto out; /* Peer already knows the current limit. */
> +	/* Prevent resource exhaustion: Only send MAX_STREAMS response if we
> +	 * haven't already sent one that's awaiting acknowledgment.
> +	 */
> +	if (streams->recv.uni_blocked)
> +		goto out;
> +	max =3D quic_stream_id_to_streams(stream_id);
> +	err =3D quic_outq_transmit_frame(sk, QUIC_FRAME_MAX_STREAMS_UNI, &max, 0,
> +				       true, gfp);
> +	if (err)
> +		return err;
> +	streams->recv.uni_blocked =3D 1;
> +out:
> +	return (int)(frame->len - len);
>  }
> =20
>  static int quic_frame_streams_blocked_bidi_process(struct sock *sk,
>  						   struct quic_frame *frame,
>  						   u8 type, gfp_t gfp)
>  {
> -	return -EOPNOTSUPP;
> +	struct quic_stream_table *streams =3D quic_streams(sk);
> +	u32 len =3D frame->len;
> +	u8 *p =3D frame->data;
> +	s64 stream_id;
> +	u64 max;
> +	int err;
> +
> +	if (!quic_get_var(&p, &len, &max))
> +		return -EINVAL;
> +	/* Follows the same processing logic as
> +	 * quic_frame_streams_blocked_uni_process().
> +	 */
> +	if (max > QUIC_MAX_STREAMS_LIMIT) {
> +		frame->errcode =3D QUIC_TRANSPORT_ERROR_FRAME_ENCODING;
> +		return -EINVAL;
> +	}
> +	stream_id =3D streams->recv.max_bidi_stream_id;
> +	if (max >=3D quic_stream_id_to_streams(stream_id))
> +		goto out;
> +	if (streams->recv.bidi_blocked)
> +		goto out;
> +	max =3D quic_stream_id_to_streams(stream_id);
> +	err =3D quic_outq_transmit_frame(sk, QUIC_FRAME_MAX_STREAMS_BIDI, &max, 0,
> +				       true, gfp);
> +	if (err)
> +		return err;
> +	streams->recv.bidi_blocked =3D 1;
> +out:
> +	return (int)(frame->len - len);
>  }
> =20
>  static int quic_frame_path_response_process(struct sock *sk,
>  					    struct quic_frame *frame, u8 type,
>  					    gfp_t gfp)
>  {
> -	return -EOPNOTSUPP;
> +	struct quic_path_group *paths =3D quic_paths(sk);
> +	u8 local, entropy[QUIC_PATH_ENTROPY_LEN];
> +	union quic_addr *sa, *da;
> +	u32 len =3D frame->len;
> +
> +	if (len < QUIC_PATH_ENTROPY_LEN)
> +		return -EINVAL;
> +
> +	/* Verify path challenge entropy. */
> +	memcpy(entropy, frame->data, QUIC_PATH_ENTROPY_LEN);
> +	if (crypto_memneq(paths->entropy, entropy, QUIC_PATH_ENTROPY_LEN))
> +		goto out;
> +
> +	if (!quic_path_alt_state(paths, QUIC_PATH_ALT_PROBING))
> +		goto out;
> +
> +	/* If this was a probe for connection migration, Promotes the alternate
> +	 * path (path[1]) to become the new active path.
> +	 */
> +	sk->sk_prot->unhash(sk);
> +	quic_path_swap(paths);
> +	sa =3D quic_path_saddr(paths, 0);
> +	da =3D quic_path_daddr(paths, 0);
> +	quic_set_sk_addr(sk, sa, true);
> +	quic_set_sk_addr(sk, da, false);
> +	sk->sk_prot->hash(sk);
> +	/* Notify application of updated path; indicate whether it is a local
> +	 * address change.
> +	 */
> +	if (!quic_cmp_sk_addr(sk, quic_path_saddr(paths, 1), sa)) {
> +		local =3D 1;
> +		quic_inq_event_recv(sk, QUIC_EVENT_CONNECTION_MIGRATION,
> +				    &local, sizeof(local), gfp);
> +	}
> +	if (!quic_cmp_sk_addr(sk, quic_path_daddr(paths, 1), da)) {
> +		local =3D 0;
> +		quic_inq_event_recv(sk, QUIC_EVENT_CONNECTION_MIGRATION,
> +				    &local, sizeof(local), gfp);
> +	}
> +
> +	/* Update path ID for all control and transmitted frames, reset route,
> +	 * and use the active connection ID for the new path.
> +	 */
> +	frame->path =3D 0;
> +	__sk_dst_reset(sk);
> +	quic_outq_update_path(sk);
> +	quic_conn_id_swap_active(quic_dest(sk));
> +
> +out:
> +	len -=3D 8;
> +	return (int)(frame->len - len);
>  }
> =20
>  static struct quic_frame *

[Severity: Medium]
quic: out-of-order RETIRE_CONNECTION_ID starves source CIDs

Consequence and blast radius: Breaks RFC 9000 Section 5.1.2 replacement CID i=
ssuance on out-of-order RETIRE_CONNECTION_ID frames, permanently stranding pe=
ers with active_connection_id_limit =3D=3D 2 at a single active CID (making f=
urther CID rotation or path migration impossible and leaving dead SCIDs hashe=
d indefinitely) without causing kernel crash or memory corruption. Actor, pri=
vilege, and threat-model boundary: Occurs during normal interoperability with=
 any RFC 9000 peer that retires connection IDs out of sequence order; localiz=
ed protocol bug on that connection. Likelihood, preconditions, and confidence=
: High confidence, verified in net/quic/frame.c, net/quic/connid.c, net/quic/=
connid.h, and net/quic/outqueue.c, and still present at series end.

1. In quic_frame_retire_conn_id_process() (net/quic/frame.c:1452-1483), any s=
eqno <=3D last is accepted as long as id_set->use_count > 1, including out-of=
-order retirements where seqno > first (for example, retiring SCID 1 out of {=
0, 1} while packets use DCID 0).
2. quic_conn_id_retire() (net/quic/connid.c:239-247) marks retired->dead =3D =
true and decrements id_set->use_count, then walks from the head of id_set->he=
ad and breaks on the first non-dead entry. When seqno > first, the head entry=
 (first) is not dead, so neither first nor id_set->count changes, and the ret=
ired SCID is not unlinked or removed from the global source CID hashtable.
3. Line 1477 refreshes first =3D quic_conn_id_first_number(id_set) (unchanged=
), and line 1491 calls quic_outq_transmit_new_conn_id(sk, first, frame->path,=
 true, gfp).
4. In quic_outq_transmit_new_conn_id() (net/quic/outqueue.c:1464-1466), max i=
s computed as id_set->max_count + prior (where prior =3D=3D first) and the lo=
op starts at seqno =3D quic_conn_id_last_number(id_set) + 1 =3D first + id_se=
t->count. Whenever id_set->count =3D=3D id_set->max_count, last + 1 =3D=3D ma=
x, so the loop executes zero iterations and sends zero replacement NEW_CONNEC=
TION_ID frames.
5. Repeating out-of-order retirements drops id_set->use_count to 1 without is=
suing any replacement CIDs. For a peer advertising active_connection_id_limit=
 =3D=3D 2 (the RFC 9000 minimum), retiring CID 1 leaves the peer with only CI=
D 0 and unable to rotate CIDs or migrate paths, as retiring CID 0 triggers PR=
OTOCOL_VIOLATION at lines 1441 and 1466.

--=20
Sashiko AI review =C2=B7 https://netdev-ai.bots.linux.dev/sashiko/#/patchset/=
cover.1797120240.git.lucien.xin%40gmail.com
