Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797347100;
	b=MSLOMtpm9kwg4yZkl+3CYR6N/i57WmWOTOT6XdyuGmEVB/VXXgedzTENfNWj1iKjp8x8
	 0bEhmzb8s/ohJEIB57NBne27yllZ8bEZPnRgMQCBGPh8ezEkH2jPl5sm6uSTnIz30i2vv
	 qScW27t65JVe6ghhKp0jTSTNEok2u9SBDKmKp3LZIw7cxFL7lkMOG6Zx3kZqmLnBlI/5i
	 cMa4kWNfWArFk3cfNod4tCuwIw5+tGPRUSouhg3rDWo9SwAKW1zXVxF9R1BwY+OA0xo4R
	 QXLJUNx9K9J58uDzpGObaW371Mqn8T8trPLHkFcdMvoyllP3mTJQZwnEoojM0Rx/ljg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797347100;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=VQpoh/6q/+aeeyfgLZuzZqm30YoWNnjId8KjtRCivm4=;
	b=ROBLhpaBSpXao9oI06GeLV4LQHTLAPOxqh6GiM9DEaPo3VpXdG/pOmyqU+8Oj8D59KoS
	 dUV8PGfPUiDbQTgB2W7GUfafqbwiByOOctgmI0be5auzX69HYQd7FmiTBmW1Alysxdmxw
	 aQEyKZHldfyjBOslGwzai75xnN3KD9wSEKcyInucpb3s/hXouKGPZnMAFks9uqoyiVfA/
	 yBukXhDcHDs2Db0QB4fRe0a2p+YiV/pMjol+UjMl40Uxbe2a9OvUtEUknjifbDqh4aWyJ
	 F7jYz6emT4P2vTAZbmPreo6m6Lc8spAlgPtoH1m/W9WZQpNwKfkoXUpvKScHKhNtd3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YtDNdQcV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1D6C606A32E;
	Tue, 15 Dec 2026 15:05:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YtDNdQcV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 045761F01565;
	Tue, 15 Dec 2026 15:04:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797347100;
	bh=VQpoh/6q/+aeeyfgLZuzZqm30YoWNnjId8KjtRCivm4=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=YtDNdQcVEfpkfMGQqRvoAlaPAluSjz2OUWlit8TtKaEldRHIhfN8ZiGfSyjudXMvL
	 T5I28pmLn9eC4JGlTEVYAYv73vR8gFdZF88aiXRFLOBdhk1jVPUZuNA/NUT5AUv2RG
	 hcL0vfJmKkUjTAZ1FQV0jEA6SZHGljBlpdLXsGfEBdhX8G8IRShWRf59lJgdg9HFpM
	 PaevzafL+mPeO6Pm6+gZm6N/MNBqaBq465wMD5bVhjxDxznkvQkr02Ygj7IOSLityM
	 hC0n0kQzEGHhGfJHVmzRd4/GUdBMIeiW+s1AjOMZBYLraViJXzIi1/4NkWw1tbYs+F
	 xMiFuJoJWcexw==
Subject:
 Re: [PATCH net-next 04/15] quic: implement inqueue receiving and flow control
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
Date: Tue, 15 Dec 2026 15:04:57 +0000
Message-ID: <179734709756.3136.8549579469455169154@kernel.org>
In-Reply-To: <56ddce34c055da49c1836e3c474952840546a241.1797120240.git.lucien.xin@gmail.com>
References: <56ddce34c055da49c1836e3c474952840546a241.1797120240.git.lucien.xin@gmail.com>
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

Thank you for your contribution! Sashiko AI review found 8 potential
issue(s) to consider.

Critical: 0 · High: 2 · Medium: 5 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The receive buffers undercount the memory that queued RX frames
  actually hold.
- [High] quic: clamp sk_rcvbuf to sysctl_quic_rmem bounds in
  quic_inq_set_param()
- [Medium] quic_inq_handshake_recv() is meant to make a client accept
  only NewSessionTicket in 1-RTT (APP-level) CRYPTO data, and to treat a…
- [Medium] quic: clamp ticket length to TLS message size in
  quic_inq_handshake_tail()
- [Medium] quic: halve window before hysteresis check in
  quic_inq_flow_control()
- [Medium] quic: reset timeout and taglen for remote params in
  quic_inq_set_param()
- [Medium] quic: race on sk_forward_alloc in quic_destroy_sock() before
  flush_work()
- [Low] The commit message does not mention that this patch adds the code
  that actually turns off 1-RTT packet protection.

--

quic: implement inqueue receiving and flow control

This patch adds struct quic_inqueue. It has separate lists for handshake
CRYPTO frames, STREAM frames, early data and fully reassembled messages,
plus receive-side reassembly, event delivery and MAX_DATA/MAX_STREAM_DATA
flow control. It also queues a CONNECTION_CLOSE event in
quic_outq_transmit_close() and applies a global quic_default_param in
quic_init_sock().

> diff --git a/net/quic/inqueue.c b/net/quic/inqueue.c
> new file mode 100644
> index 0000000000000..d87fdc92c682e
> --- /dev/null
> +++ b/net/quic/inqueue.c
> @@ -0,0 +1,744 @@

[ ... ]

> +int quic_inq_stream_recv(struct sock *sk, struct quic_frame *frame,
> +			 gfp_t gfp)
> +{

[ ... ]

> +	/* Restrict out-of-order buffering to a smaller one . */
> +	if (stream->recv.offset < offset)
> +		rcvbuf = QUIC_RCVBUF_OOO_LIMIT(sk);
> +	if (sk_rmem_alloc_get(sk) + frame->bytes > rcvbuf ||
> +	    !__sk_rmem_schedule(sk, frame->bytes, false)) {
> +		QUIC_INC_STATS(net, QUIC_MIB_FRM_RCVBUFDROP);
> +		return -ENOBUFS;
> +	}

[Severity: High]
Does the receive accounting undercount the memory that queued RX frames
hold?

The admission check here looks only at frame->bytes. After that,
quic_inq_rcharge()->quic_inq_data_rcharge() adds only quic_frame_size(frame)
to sk_rmem_alloc, which is frame->bytes + sizeof(struct quic_frame).

An RX frame can keep its own reference to the received skb, though.
quic_frame_free() calls consume_skb(frame->skb), and quic_frame_rx_trim()
moves frame->data forward inside the shared skb data. The skb truesize is
never charged while queued frames keep the skb alive.

A later patch in the series partly mitigates this in quic_frame_rx_alloc().
It copies the payload only when:

    if (len <= QUIC_FRAME_RX_COPY_MAX &&
        (u32)len * 4 < frame->skb->truesize) {

QUIC_FRAME_RX_COPY_MAX is 1024. Any larger payload still gets
nframe->skb = skb_get(frame->skb), whatever the size of the skb.

Could a peer send large UDP datagrams that each carry one out-of-order
STREAM frame of about 1025 bytes plus padding? Such datagrams can be up to
65527 bytes, for example reassembled from IP fragments and then linearized
by skb_linearize() in packet.c. No receive-side check seems to limit the
datagram length to max_udp_payload_size.

Each such frame would be charged about 1.1KB but would pin a skb of about
64KB, or about 128KB after linearization. In the direct softirq path the
skb is attached with skb_set_owner_sk_safe(), which uses the sock_efree
destructor and does not charge rmem. So its truesize never appears in
sk_rmem_alloc.

The default max_data is 65535 * 32, about 2MB. That leaves room for about
2000 non-overlapping frames within the connection flow control window. The
result would be roughly 128-256MB pinned per connection while only about
2.3MB is charged. Neither sk_rcvbuf nor the global quic memory limits would
catch this.

quic_inq_handshake_recv() uses the same check for out-of-order CRYPTO
frames, up to QUIC_INQ_CRYPTO_OOO_MAX per level. Initial packets can
trigger that path.

Should queued frames be charged for the skb truesize they pin? Or should
the payload be copied out whenever the skb is much larger than the payload?

[ ... ]

> +int quic_inq_handshake_recv(struct sock *sk, struct quic_frame *frame,
> +			    gfp_t gfp)
> +{

[ ... ]

> +	/* rfc9001#section-4.4, section-6: post-handshake, a server accepts no
> +	 * 1-RTT CRYPTO; a client only NewSessionTicket.
> +	 */
> +	if (level == QUIC_CRYPTO_APP &&
> +	    (quic_is_serv(sk) ||
> +	     (!offset && frame->data[0] != TLS_MT_NEW_SESSION_TICKET))) {
> +		frame->errcode = QUIC_TRANSPORT_ERROR_PROTOCOL_VIOLATION;
> +		if (!offset && frame->data[0] == TLS_MT_KEY_UPDATE)
> +			frame->errcode = QUIC_TRANSPORT_ERROR_CRYPTO +
> +					 TLS_ALERT_UNEXPECTED_MESSAGE;
> +		return -EINVAL;
> +	}

[Severity: Medium]
Is the message type checked only for the first message in the 1-RTT CRYPTO
stream?

Both checks require offset == 0. The server's first NewSessionTicket at
offset 0 is accepted. After that, any later TLS message at offset > 0
skips this check completely. That includes a KeyUpdate (type 24) or any
other type that is not a NewSessionTicket.

Such a message is then reassembled and passed to quic_inq_handshake_tail().
For level 0, that function only appends to the ticket buffer while:

	if (!crypto->ticket_ready &&
	    crypto->recv_offset <= QUIC_TICKET_MAX_LEN &&
	    crypto->recv_offset == ticket->len + frame->bytes) {

In every other case it jumps to the out label and frees the frame without
returning an error.

Wouldn't a post-handshake KeyUpdate from the peer then be dropped silently?
RFC 9001 section 6 requires closing the connection with CRYPTO_ERROR +
unexpected_message (0x010a) instead. This is also unchanged at the end of
the series, since quic_frame_crypto_process() adds no further check.

[ ... ]

> +/* Configure inqueue from transport parameters. */
> +void quic_inq_set_param(struct sock *sk, struct quic_transport_param *p)
> +{
> +	struct quic_inqueue *inq = quic_inq(sk);
> +
> +	if (p->remote) {
> +		if (p->max_idle_timeout &&
> +		    (!inq->max_idle_timeout ||
> +		     p->max_idle_timeout < inq->max_idle_timeout))
> +			inq->timeout = p->max_idle_timeout;
> +
> +		if (inq->disable_1rtt_encryption && p->disable_1rtt_encryption)
> +			quic_packet(sk)->taglen = 0;
> +		return;
> +	}

[Severity: Medium]
Can a second application of remote transport parameters leave stale
state behind here?

The remote branch only ever lowers inq->timeout and only ever clears
quic_packet(sk)->taglen. Nothing resets inq->timeout to
inq->max_idle_timeout or restores the AEAD tag length before the new
remote values are evaluated.

Later in the series, a 0-RTT client first installs the saved remote
parameters through QUIC_SOCKOPT_TRANSPORT_PARAM. It then installs the
server's fresh ones through QUIC_SOCKOPT_TRANSPORT_PARAM_EXT. Both end
up in quic_sock_apply_transport_param() with p->remote set.

Suppose the resumed session had negotiated disable_1rtt_encryption
and the new handshake does not. Then taglen stays 0. The transmit
path skips AEAD encryption when taglen is 0, so 1-RTT packets would
go out in cleartext even though the peer did not agree to that. The
receive side would also skip decryption of packets the peer still
protects, so the connection breaks.

Similarly, if the saved max_idle_timeout was shorter and the new one
is larger or 0 (disabled), inq->timeout stays at the old value and
the connection can hit the idle timeout early.

Should the remote branch first reset inq->timeout and the tag length
to their local values, and then apply the peer's parameters? Or is
the second application blocked somewhere that I'm missing?

[Severity: Low]
This isn't a bug, but should the commit message say that this is where
1-RTT packet protection actually gets disabled?

At this commit, this is the only place in net/quic that sets taglen to 0.
The packet transmit path in packet.c skips AEAD encryption in that case:

	/* Skip encryption if taglen == 0 (e.g., disable_1rtt_encryption). */
	if (!quic_packet_taglen(packet))
		goto xmit;

The commit message covers the inqueue lists, reassembly, flow control, the
CONNECTION_CLOSE event and the default parameters. It does not mention
that the inqueue transport parameter handler can negotiate encryption away
(draft-banks-quic-disable-encryption) when both sides opt in.

[ ... ]

> @@ -0,0 +1,744 @@
> +// SPDX-License-Identifier: GPL-2.0-or-later
> +/* QUIC kernel implementation
> + * (C) Copyright Red Hat Corp. 2023
> + *
> + * This file is part of the QUIC kernel implementation
> + *
> + * Incoming frame queue management.
> + *
> + * Written or modified by:
> + *    Xin Long <lucien.xin@gmail.com>
> + */
> +
> +#include <net/proto_memory.h>
> +
> +#include "socket.h"
> +
> +/* Frees socket receive memory resources. */
> +void quic_inq_data_rfree(int len, struct sock *sk)
> +{
> +	if (!len)
> +		return;
> +
> +	atomic_sub(len, &sk->sk_rmem_alloc);

[Severity: Medium]
Is it safe to run quic_inq_free() at this point in
quic_destroy_sock()?

quic_close() drops the socket lock with release_sock() and then calls
sk_common_release(). That calls ->destroy() without lock_sock()
held. quic_packet_free() does flush_work(quic_work(sk)), but it only
runs after quic_outq_free() and the newly added quic_inq_free().

quic_inq_free() goes through quic_inq_list_purge() and
quic_inq_data_rfree(). There, sk_mem_uncharge() does a plain update
of sk->sk_forward_alloc and may call sk_mem_reclaim().

quic_packet_deferred_work() may be pending at this point, for
example after quic_packet_deferred_schedule() deferred a received
packet. It can take lock_sock() as soon as quic_close() releases it
and free skbs from deferred_list. Their sock_rfree() destructor calls
sk_mem_uncharge() on the same socket.

These two unsynchronized updates can lose a change to
sk_forward_alloc or reclaim the same memory twice. That corrupts
quic_memory_allocated and the memcg socket accounting. It can also
trip the WARN_ON_ONCE(sk->sk_forward_alloc) in inet_sock_destruct().

quic_outq_free() was already called before the flush. This patch
adds another path that uncharges socket memory there.

Can the deferred work also still reach quic_inq_stream_recv() and
the other receive helpers on a closed socket? If so, it would be
changing the same lists that quic_inq_free() is purging.

Would moving quic_packet_free() (and quic_timer_free()) ahead of
quic_outq_free() and quic_inq_free() avoid this? Or is something
else keeping the work from running here?

> +	sk_mem_uncharge(sk, len);
> +}
> +
> +/* Charges socket receive memory for new frame. */
> +static void quic_inq_data_rcharge(int len, struct sock *sk)
> +{
> +	if (!len)
> +		return;
> +
> +	atomic_add(len, &sk->sk_rmem_alloc);
> +	sk_mem_charge(sk, len);
> +}
> +
> +static void quic_inq_rfree(struct quic_frame *frame, struct sock *sk)
> +{
> +	quic_inq_data_rfree(quic_frame_size(frame), sk);
> +}
> +
> +static void quic_inq_rcharge(struct quic_frame *frame, struct sock *sk)
> +{
> +	quic_inq_data_rcharge(quic_frame_size(frame), sk);
> +}
> +
> +#define QUIC_INQ_RWND_SHIFT	4
> +
> +/* Update receive flow control windows and send MAX_DATA or MAX_STREAM_DATA
> + * frames if needed.
> + */
> +void quic_inq_flow_control(struct sock *sk, struct quic_stream *stream,
> +			   u32 bytes, gfp_t gfp)
> +{
> +	struct quic_pnspace *space = quic_pnspace(sk, QUIC_CRYPTO_APP);
> +	struct quic_inqueue *inq = quic_inq(sk);
> +	u8 frame, transmit = 0;
> +	u64 max_bytes;
> +	u32 window;
> +
> +	if (!bytes)
> +		return;
> +
> +	inq->bytes += bytes; /* Account for bytes read at connection. */
> +
> +	 /* Check and update connection-level flow control. */
> +	window = inq->max_data;
> +	if (inq->bytes + window - inq->max_bytes <

[Severity: Medium]
Does the memory pressure halving come too late here to keep the
hysteresis working?

The first test suppresses updates smaller than 1/16 of the window.
It is evaluated against the full inq->max_data. Only after that
is window halved when sk_under_memory_pressure() is true. The
second test then only checks that the halved window still moves
inq->max_bytes forward.

Once memory pressure is active and one update has been sent,
inq->max_bytes is the earlier inq->bytes plus max_data / 2. On the
next read of d bytes, the first test computes max_data / 2 + d. That
is always above max_data >> 4, and the second test passes for any
d >= 1. So every recvmsg() that consumes data queues a new MAX_DATA
frame that moves the limit forward by only d bytes, sets need_sack
and calls quic_outq_transmit().

The stream level block repeats the same ordering for MAX_STREAM_DATA
with stream->recv.window.

The peer acks MAX_DATA and MAX_STREAM_DATA frames immediately. That
makes this a control packet exchange on every read. Each update
allocates a new quic_frame, which stays on the transmitted list until
it is acked. All of this happens exactly while the socket is under
memory pressure.

Would it be better to halve window first and then apply the
QUIC_INQ_RWND_SHIFT check against the effective window? That needs
some care with the unsigned subtraction, since inq->max_bytes can
then be larger than inq->bytes + window.

> +	    max_t(u32, 1, (window >> QUIC_INQ_RWND_SHIFT)))
> +		goto stream_out;
> +
> +	/* Reduce window increment if memory pressure detected. */
> +	if (sk_under_memory_pressure(sk))
> +		window >>= 1;
> +	if (inq->max_bytes >= inq->bytes + window)
> +		goto stream_out;
> +	frame = QUIC_FRAME_MAX_DATA;
> +	max_bytes = inq->max_bytes;
> +	inq->max_bytes = inq->bytes + window;
> +	if (quic_outq_transmit_frame(sk, frame, inq, 0, true, gfp)) {
> +		inq->max_bytes = max_bytes;
> +		goto stream_out;
> +	}
> +	transmit = 1;
> +
> +stream_out:
> +	if (!stream)
> +		goto out;
> +
> +	stream->recv.bytes += bytes; /* Account for bytes read at stream. */
> +
> +	/* Check and update stream-level flow control. */
> +	window = stream->recv.window;
> +	if (stream->recv.state >= QUIC_STREAM_RECV_STATE_RECVD ||
> +	    stream->recv.bytes + window - stream->recv.max_bytes <
> +	    max_t(u32, 1, (window >> QUIC_INQ_RWND_SHIFT)))
> +		goto out;
> +
> +	if (sk_under_memory_pressure(sk))
> +		window >>= 1;
> +	if (stream->recv.max_bytes >= stream->recv.bytes + window)
> +		goto out;
> +	frame = QUIC_FRAME_MAX_STREAM_DATA;
> +	max_bytes = stream->recv.max_bytes;
> +	stream->recv.max_bytes = stream->recv.bytes + window;
> +	if (quic_outq_transmit_frame(sk, frame, stream, 0, true, gfp)) {
> +		stream->recv.max_bytes = max_bytes;
> +		goto out;
> +	}
> +	transmit = 1;
> +
> +out:
> +	if (transmit) {
> +		space->need_sack = 1; /* Bundle an ACK frame with it. */
> +		quic_outq_transmit(sk, gfp);
> +	}
> +}
> +
> +/* Deliver stream frame in order. Returns true when all stream data has been
> + * delivered.
> + */
> +static bool quic_inq_stream_tail(struct sock *sk, struct quic_stream *stream,
> +				 struct quic_frame *frame, gfp_t gfp)
> +{
> +	struct quic_outqueue *outq = quic_outq(sk);
> +	struct quic_inqueue *inq = quic_inq(sk);
> +	struct quic_stream_update update = {};
> +	bool fin = frame->stream_fin;
> +	struct list_head *head;
> +	u64 overlap;
> +
> +	/* Calculate overlap between stream's current recv offset and frame
> +	 * offset.
> +	 */
> +	overlap = stream->recv.offset - frame->offset;
> +	if (overlap) { /* Drop overlapping prefix and fix memory accounting. */
> +		quic_frame_rx_trim(frame, overlap);
> +		quic_inq_data_rfree(overlap, sk);
> +	}
> +	stream->recv.offset += frame->bytes; /* Advance receive offset. */
> +
> +	/* Queue frame for app delivery: early 0-RTT frames go to early_list,
> +	 * moved to recv_list after handshake.
> +	 */
> +	head = &inq->recv_list;
> +	if (frame->level && !quic_crypto(sk, QUIC_CRYPTO_APP)->recv_ready)
> +		head = &inq->early_list;
> +	else
> +		inq->unread_bytes += frame->bytes;
> +	frame->level = QUIC_CRYPTO_APP;
> +	frame->stream_id = stream->id; /* Reuse frame->offset field. */
> +	list_add_tail(&frame->list, head);
> +	if (!fin)
> +		goto out;
> +
> +	/* Notify that the stream has been fully received. */
> +	update.id = stream->id;
> +	update.state = QUIC_STREAM_RECV_STATE_RECVD;
> +	update.finalsz = stream->recv.offset;
> +	quic_inq_event_recv(sk, QUIC_EVENT_STREAM_UPDATE, &update,
> +			    sizeof(update), gfp);
> +	/* rfc9000#section-3.2:
> +	 *
> +	 * Once all data for the stream has been received, the receiving part
> +	 * enters the "Data Recvd" state.
> +	 */
> +	stream->recv.state = update.state;
> +	stream->recv.finalsz = update.finalsz;
> +
> +	/* Detach stream from recv_list frames and purge from stream_list. */
> +	list_for_each_entry(frame, head, list) {
> +		if (frame->stream_id == stream->id)
> +			frame->stream = NULL;
> +	}
> +	quic_inq_list_purge(sk, &inq->stream_list, stream);
> +	/* Purge outgoing recv control frames (e.g. MAX_STREAM_DATA) that
> +	 * reference this stream, to prevent use-after-free on ACK.
> +	 */
> +	quic_outq_list_purge(sk, &outq->transmitted_list, stream);
> +	quic_outq_list_purge(sk, &outq->control_list, stream);
> +	/* Release stream and update limits for new streams. */
> +	quic_stream_put(quic_streams(sk), stream, quic_is_serv(sk), false);
> +
> +out:
> +	sk->sk_data_ready(sk); /* Notify socket that data is available. */
> +	return fin;
> +}
> +
> +#define QUIC_RCVBUF_OOO_LIMIT(sk)	((sk)->sk_rcvbuf / 4 * 3)
> +/* Max distance of buffered CRYPTO data from the in-order point, per level. */
> +#define QUIC_INQ_CRYPTO_OOO_MAX		(256 * 1024)
> +
> +/* Process an incoming QUIC stream frame.
> + *
> + * Validates memory limits, flow control limits, and deduplicates before
> + * queuing.  Inserts frame either in-order or out-of-order depending on stream
> + * state.
> + *
> + * Returns 0 on success, -ENOBUFS if memory/flow limits are hit, or -EINVAL on
> + * protocol violation.
> + */
> +int quic_inq_stream_recv(struct sock *sk, struct quic_frame *frame,
> +			 gfp_t gfp)
> +{
> +	u64 offset = frame->offset, off, highest = 0;
> +	struct quic_stream *stream = frame->stream;
> +	struct quic_inqueue *inq = quic_inq(sk);
> +	struct quic_stream_update update = {};
> +	struct net *net = sock_net(sk);
> +	int rcvbuf = sk->sk_rcvbuf;
> +	s64 stream_id = stream->id;
> +	struct list_head *head;
> +	struct quic_frame *pos;
> +	bool size_known;
> +
> +	/* The final size is known in every state past RECV. */
> +	size_known = (stream->recv.state >= QUIC_STREAM_RECV_STATE_SIZE_KNOWN);
> +	off = offset + frame->bytes;
> +
> +	/* rfc9000#section-4.5:
> +	 *
> +	 * Once a final size for a stream is known, it cannot change.  If a
> +	 * RESET_STREAM or STREAM frame is received indicating a change in the
> +	 * final size for the stream, an endpoint SHOULD respond with an error
> +	 * of type FINAL_SIZE_ERROR.
> +	 */
> +	if (frame->stream_fin) {
> +		if (off < stream->recv.highest ||
> +		    (size_known && stream->recv.finalsz != off)) {
> +			frame->errcode = QUIC_TRANSPORT_ERROR_FINAL_SIZE;
> +			return -EINVAL;
> +		}
> +	}
> +
> +	/* Discard duplicate frames that are fully covered by the current
> +	 * receive offset.  However, do not discard if this frame carries a FIN
> +	 * and the stream has not yet received any FIN, to ensure proper
> +	 * handling of stream termination.
> +	 */
> +	if (stream->recv.offset >= off) {
> +		if (size_known || !frame->stream_fin) {
> +			quic_frame_put(frame);
> +			return 0;
> +		}
> +	}
> +
> +	if (off > stream->recv.highest) { /* Beyond current highest seen. */
> +		/* rfc9000#section-4.1:
> +		 *
> +		 * A receiver MUST close the connection with an error of type
> +		 * FLOW_CONTROL_ERROR if the sender violates the advertised
> +		 * connection or stream data limits.
> +		 */
> +		highest = off - stream->recv.highest;
> +		/* Beyond previous highest offset. */
> +		if (inq->highest + highest > inq->max_bytes ||
> +		    stream->recv.highest + highest > stream->recv.max_bytes) {
> +			frame->errcode = QUIC_TRANSPORT_ERROR_FLOW_CONTROL;
> +			return -ENOBUFS;
> +		}
> +		/* Check for violation of known final size (protocol error). */
> +		if (size_known && off > stream->recv.finalsz) {
> +			frame->errcode = QUIC_TRANSPORT_ERROR_FINAL_SIZE;
> +			return -EINVAL;
> +		}
> +	}
> +
> +	if (stream->recv.state >= QUIC_STREAM_RECV_STATE_RECVD ||
> +	    (!frame->bytes && !frame->stream_fin)) {
> +		quic_frame_put(frame);
> +		return 0;
> +	}
> +
> +	/* Restrict out-of-order buffering to a smaller one . */
> +	if (stream->recv.offset < offset)
> +		rcvbuf = QUIC_RCVBUF_OOO_LIMIT(sk);
> +	if (sk_rmem_alloc_get(sk) + frame->bytes > rcvbuf ||
> +	    !__sk_rmem_schedule(sk, frame->bytes, false)) {
> +		QUIC_INC_STATS(net, QUIC_MIB_FRM_RCVBUFDROP);
> +		return -ENOBUFS;
> +	}
> +
> +	if (!stream->recv.highest) { /* Notify first data on stream. */
> +		update.id = stream->id;
> +		update.state = QUIC_STREAM_RECV_STATE_RECV;
> +		quic_inq_event_recv(sk, QUIC_EVENT_STREAM_UPDATE, &update,
> +				    sizeof(update), gfp);
> +	}
> +	head = &inq->stream_list;
> +	if (stream->recv.offset < offset) { /* Out-of-order: insert in order. */
> +		list_for_each_entry(pos, head, list) {
> +			if (pos->stream->id < stream_id)
> +				continue;
> +			if (pos->stream->id > stream_id) {
> +				head = &pos->list;
> +				break;
> +			}
> +			if (pos->offset > offset) {
> +				head = &pos->list;
> +				break;
> +			}
> +			if (pos->offset + pos->bytes >= offset + frame->bytes &&
> +			    (pos->stream_fin || !frame->stream_fin)) {
> +				/* Duplicate or overlapping frame.  Keep if it
> +				 * has FIN while the other does not.
> +				 */
> +				quic_frame_put(frame);
> +				return 0;
> +			}
> +		}
> +
> +		if (!frame->stream_fin || size_known)
> +			goto add;
> +
> +		/* Notify that the stream has known the final size. */
> +		update.id = stream->id;
> +		update.state = QUIC_STREAM_RECV_STATE_SIZE_KNOWN;
> +		update.finalsz = off;
> +		quic_inq_event_recv(sk, QUIC_EVENT_STREAM_UPDATE, &update,
> +				    sizeof(update), gfp);
> +
> +		/* rfc9000#section-3.2:
> +		 *
> +		 * When a STREAM frame with a FIN bit is received, the final
> +		 * size of the stream is known; The receiving part of the
> +		 * stream then enters the "Size Known" state.
> +		 */
> +		stream->recv.state = update.state;
> +		stream->recv.finalsz = update.finalsz;
> +add:
> +		quic_inq_rcharge(frame, sk);
> +		list_add_tail(&frame->list, head);
> +		stream->recv.frags++;
> +		inq->highest += highest;
> +		stream->recv.highest += highest;
> +		return 0;
> +	}
> +
> +	/* In-order: directly handled and queued. */
> +	quic_inq_rcharge(frame, sk);
> +	inq->highest += highest;
> +	stream->recv.highest += highest;
> +	if (quic_inq_stream_tail(sk, stream, frame, gfp) || !stream->recv.frags)
> +		return 0;
> +
> +	/* Check the buffered frames list and merge any frames contiguous with
> +	 * the current stream offset to maintain ordered data delivery.
> +	 */
> +	list_for_each_entry_safe(frame, pos, head, list) {
> +		if (frame->stream->id < stream_id)
> +			continue;
> +		if (frame->stream->id > stream_id)
> +			break;
> +		if (frame->offset > stream->recv.offset)
> +			break;
> +		list_del(&frame->list);
> +		stream->recv.frags--;
> +		if (stream->recv.offset >= frame->offset + frame->bytes &&
> +		    !frame->stream_fin) {
> +			/* Duplicate frame. Do not discard if it has FIN. */
> +			quic_inq_rfree(frame, sk);
> +			quic_frame_put(frame);
> +			continue;
> +		}
> +		if (quic_inq_stream_tail(sk, stream, frame, gfp))
> +			break;
> +	}
> +	return 0;
> +}
> +
> +/* Purge frames from an inq list: only those for a given stream, or all if
> + * stream is NULL.
> + */
> +void quic_inq_list_purge(struct sock *sk, struct list_head *head,
> +			 struct quic_stream *stream)
> +{
> +	struct quic_inqueue *inq = quic_inq(sk);
> +	struct quic_frame *frame, *next;
> +	int len = 0, bytes = 0;
> +
> +	list_for_each_entry_safe(frame, next, head, list) {
> +		if (stream && frame->stream != stream)
> +			continue;
> +		list_del(&frame->list);
> +		len += quic_frame_size(frame);
> +		bytes += frame->bytes - frame->read_offset;
> +		quic_frame_put(frame);
> +	}
> +	if (head == &inq->recv_list)
> +		inq->unread_bytes -= bytes;
> +	quic_inq_data_rfree(len, sk);
> +}
> +
> +/* Handle in-order crypto (handshake) frame delivery.
> + *
> + * Similar to quic_inq_stream_tail(), but with special handling for New Session
> + * Ticket Message in crypto frame (level == 0). Tickets are saved in
> + * quic_ticket() and exposed to userspace via getsockopt().
> + */
> +static void quic_inq_handshake_tail(struct sock *sk, struct quic_frame *frame,
> +				    gfp_t gfp)
> +{
> +	struct quic_crypto *crypto = quic_crypto(sk, frame->level);
> +	struct quic_data *ticket = quic_ticket(sk);
> +	struct quic_inqueue *inq = quic_inq(sk);
> +	u64 overlap, type, length;
> +	struct list_head *head;
> +	struct quic_frame *pos;
> +	u32 len;
> +	u8 *p;
> +
> +	overlap = crypto->recv_offset - frame->offset;
> +	if (overlap) {
> +		quic_frame_rx_trim(frame, overlap);
> +		quic_inq_data_rfree(overlap, sk);
> +	}
> +	crypto->recv_offset += frame->bytes;
> +
> +	if (frame->level) {
> +		/* For handshake messages, insert frame before any data/event
> +		 * frames.
> +		 */
> +		head = &inq->recv_list;
> +		list_for_each_entry(pos, head, list) {
> +			if (!pos->level) {
> +				head = &pos->list;
> +				break;
> +			}
> +		}
> +
> +		inq->unread_bytes += frame->bytes;
> +		frame->offset = -1; /* Reset for stream ID reuse. */
> +		list_add_tail(&frame->list, head);
> +		sk->sk_data_ready(sk);
> +		return;
> +	}
> +
> +	/* Special handling for New Session Ticket Message (level == 0). */
> +	if (!crypto->ticket_ready &&
> +	    crypto->recv_offset <= QUIC_TICKET_MAX_LEN &&
> +	    crypto->recv_offset == ticket->len + frame->bytes) {
> +		/* Append received frame data to ticket buffer. On failure,
> +		 * abandon ticket assembly and suppress further processing to
> +		 * avoid using a partial or corrupted ticket.
> +		 */
> +		if (quic_data_append(ticket, frame->data, frame->bytes, gfp)) {
> +			pr_debug("%s: offset: %llu, len: %u\n", __func__,
> +				 crypto->recv_offset, frame->bytes);
> +			quic_data_free(ticket);
> +			goto out;
> +		}
> +
> +		if (ticket->len < 4)
> +			goto out;
> +		/* Parse TLS message if ≥4-byte header available */
> +		p = ticket->data;
> +		len = ticket->len;
> +		quic_get_int(&p, &len, &type, 1);
> +		quic_get_int(&p, &len, &length, 3);
> +
> +		if (ticket->len < length + 4)
> +			goto out;
> +		/* Full TLS message available; mark ticket ready. */
> +		crypto->ticket_ready = 1;
> +		/* Notify userspace with the full ticket message. Applications
> +		 * can receive it via NEW_SESSION_TICKET event or getsockopt().
> +		 */
> +		quic_inq_event_recv(sk, QUIC_EVENT_NEW_SESSION_TICKET,
> +				    ticket->data, ticket->len, gfp);
> +	}
> +out:
> +	quic_inq_rfree(frame, sk);
> +	quic_frame_put(frame); /* Copied to ticket buffer; release frame. */
> +}
> +
> +#define TLS_MT_NEW_SESSION_TICKET	4
> +#define TLS_MT_KEY_UPDATE		24
> +#define TLS_ALERT_UNEXPECTED_MESSAGE	10
> +
> +/* Process an incoming QUIC crypto (handshake) frame.
> + *
> + * This function behaves similarly to quic_inq_stream_recv(), but operates on
> + * different crypto levels instead of streams.
> + *
> + * Returns: 0 on success, -ENOBUFS if buffer limits are exceeded, or -EINVAL on
> + * protocol violation.
> + */
> +int quic_inq_handshake_recv(struct sock *sk, struct quic_frame *frame,
> +			    gfp_t gfp)
> +{
> +	u64 offset = frame->offset, crypto_offset;
> +	struct quic_inqueue *inq = quic_inq(sk);
> +	int rcvbuf = sk->sk_rcvbuf;
> +	struct quic_crypto *crypto;
> +	u8 level = frame->level;
> +	struct list_head *head;
> +	struct quic_frame *pos;
> +
> +	crypto = quic_crypto(sk, level);
> +	crypto_offset = crypto->recv_offset;
> +	pr_debug("%s: recv_offset: %llu, offset: %llu, level: %u, len: %u\n",
> +		 __func__, crypto_offset, offset, level, frame->bytes);
> +
> +	if (crypto_offset >= offset + frame->bytes) {
> +		quic_frame_put(frame);
> +		return 0;
> +	}
> +
> +	/* rfc9001#section-4.1.3: no new data at a previous level. */
> +	if ((level == QUIC_CRYPTO_INITIAL &&
> +	     quic_crypto(sk, QUIC_CRYPTO_HANDSHAKE)->recv_ready) ||
> +	    (level == QUIC_CRYPTO_HANDSHAKE &&
> +	     quic_crypto(sk, QUIC_CRYPTO_APP)->recv_ready)) {
> +		frame->errcode = QUIC_TRANSPORT_ERROR_PROTOCOL_VIOLATION;
> +		return -EINVAL;
> +	}
> +
> +	/* rfc9001#section-4.4, section-6: post-handshake, a server accepts no
> +	 * 1-RTT CRYPTO; a client only NewSessionTicket.
> +	 */
> +	if (level == QUIC_CRYPTO_APP &&
> +	    (quic_is_serv(sk) ||
> +	     (!offset && frame->data[0] != TLS_MT_NEW_SESSION_TICKET))) {
> +		frame->errcode = QUIC_TRANSPORT_ERROR_PROTOCOL_VIOLATION;
> +		if (!offset && frame->data[0] == TLS_MT_KEY_UPDATE)
> +			frame->errcode = QUIC_TRANSPORT_ERROR_CRYPTO +
> +					 TLS_ALERT_UNEXPECTED_MESSAGE;
> +		return -EINVAL;
> +	}
> +
> +	if (crypto_offset < offset)
> +		rcvbuf = QUIC_RCVBUF_OOO_LIMIT(sk);
> +	if (sk_rmem_alloc_get(sk) + frame->bytes > rcvbuf ||
> +	    !__sk_rmem_schedule(sk, frame->bytes, false)) {
> +		/* rfc9000#section-7.5:
> +		 *
> +		 * If an endpoint's buffer is exceeded during the handshake, it
> +		 * can expand its buffer temporarily to complete the handshake.
> +		 * If an endpoint does not expand its buffer, it MUST close the
> +		 * connection with a CRYPTO_BUFFER_EXCEEDED error code.
> +		 */
> +		QUIC_INC_STATS(sock_net(sk), QUIC_MIB_FRM_RCVBUFDROP);
> +		frame->errcode = QUIC_TRANSPORT_ERROR_CRYPTO_BUF_EXCEEDED;
> +		return -ENOBUFS;
> +	}
> +
> +	head = &inq->handshake_list;
> +	if (offset > crypto_offset) {
> +		/* offset < 2^62 and bytes < 2^16: no overflow. */
> +		if (offset + frame->bytes - crypto_offset >
> +		    QUIC_INQ_CRYPTO_OOO_MAX) {
> +			frame->errcode =
> +				QUIC_TRANSPORT_ERROR_CRYPTO_BUF_EXCEEDED;
> +			return -ENOBUFS;
> +		}
> +		list_for_each_entry(pos, head, list) {
> +			if (pos->level < level)
> +				continue;
> +			if (pos->level > level) {
> +				head = &pos->list;
> +				break;
> +			}
> +			if (pos->offset > offset) {
> +				head = &pos->list;
> +				break;
> +			}
> +			if (pos->offset + pos->bytes >= offset + frame->bytes) {
> +				quic_frame_put(frame);
> +				return 0;
> +			}
> +		}
> +		quic_inq_rcharge(frame, sk);
> +		list_add_tail(&frame->list, head);
> +		return 0;
> +	}
> +
> +	quic_inq_rcharge(frame, sk);
> +	quic_inq_handshake_tail(sk, frame, gfp);
> +
> +	list_for_each_entry_safe(frame, pos, head, list) {
> +		if (frame->level < level)
> +			continue;
> +		if (frame->level > level)
> +			break;
> +		if (frame->offset > crypto->recv_offset)
> +			break;
> +		list_del(&frame->list);
> +		if (crypto->recv_offset >= frame->offset + frame->bytes) {
> +			quic_inq_rfree(frame, sk);
> +			quic_frame_put(frame);
> +			continue;
> +		}
> +		quic_inq_handshake_tail(sk, frame, gfp);
> +	}
> +	return 0;
> +}
> +
> +/* Populate transport parameters from inqueue. */
> +void quic_inq_get_param(struct sock *sk, struct quic_transport_param *p)
> +{
> +	struct quic_inqueue *inq = quic_inq(sk);
> +
> +	if (p->remote)
> +		return;
> +
> +	p->disable_compatible_version = inq->disable_compatible_version;
> +	p->disable_1rtt_encryption = inq->disable_1rtt_encryption;
> +	p->max_datagram_frame_size = inq->max_datagram_frame_size;
> +	p->max_udp_payload_size = inq->max_udp_payload_size;
> +	p->ack_delay_exponent = inq->ack_delay_exponent;
> +	p->max_idle_timeout = inq->max_idle_timeout;
> +	p->grease_quic_bit = inq->grease_quic_bit;
> +	p->stateless_reset = inq->stateless_reset;
> +	p->max_ack_delay = inq->max_ack_delay;
> +	p->max_data = inq->max_data;
> +}
> +
> +/* Configure inqueue from transport parameters. */
> +void quic_inq_set_param(struct sock *sk, struct quic_transport_param *p)
> +{
> +	struct quic_inqueue *inq = quic_inq(sk);
> +
> +	if (p->remote) {
> +		if (p->max_idle_timeout &&
> +		    (!inq->max_idle_timeout ||
> +		     p->max_idle_timeout < inq->max_idle_timeout))
> +			inq->timeout = p->max_idle_timeout;
> +
> +		if (inq->disable_1rtt_encryption && p->disable_1rtt_encryption)
> +			quic_packet(sk)->taglen = 0;
> +		return;
> +	}
> +
> +	inq->disable_compatible_version = !!p->disable_compatible_version;
> +	inq->disable_1rtt_encryption = !!p->disable_1rtt_encryption;
> +	inq->max_datagram_frame_size = p->max_datagram_frame_size;
> +	inq->max_udp_payload_size = p->max_udp_payload_size;
> +	inq->ack_delay_exponent = p->ack_delay_exponent;
> +	inq->max_idle_timeout = p->max_idle_timeout;
> +	inq->grease_quic_bit = !!p->grease_quic_bit;
> +	inq->stateless_reset = !!p->stateless_reset;
> +	inq->max_ack_delay = p->max_ack_delay;
> +	inq->max_data = p->max_data;
> +
> +	inq->timeout = inq->max_idle_timeout;
> +	inq->max_bytes = inq->max_data;
> +	if (!(sk->sk_userlocks & SOCK_RCVBUF_LOCK))
> +		WRITE_ONCE(sk->sk_rcvbuf, (int)p->max_data * 4);

[Severity: High]
Should the receive buffer size computed here be clamped to the
sysctl_quic_rmem[] limits?

This is separate from the multiplication overflow covered in the
notes below the changelog. sk->sk_rcvbuf is set to max_data * 4
whenever SOCK_RCVBUF_LOCK is not set, with no lower or upper bound.
The send side counterpart, quic_outq_sync_window(), clamps
sk->sk_sndbuf against sysctl_quic_wmem[2]. sysctl_quic_rmem[2],
however, does not seem to be enforced anywhere in net/quic.

With the default from quic_transport_param_init(), max_data is
65535 * 32. Every socket therefore starts with roughly 8MB of
sk_rcvbuf, about twice the 4MB that sysctl_quic_rmem[2] is set to at
most.

A later patch lets an unprivileged user set the local max_data
anywhere in [1, S32_MAX / 4] with QUIC_SOCKOPT_TRANSPORT_PARAM. The
upper end gives an sk_rcvbuf of S32_MAX - 3, about 2GB per socket,
without SO_RCVBUFFORCE or CAP_NET_ADMIN. At that size, int sums such
as sk_rmem_alloc_get(sk) + frame->bytes can wrap if the global quic
memory limits let sk_rmem_alloc grow that far. Those sums appear in
quic_inq_stream_recv(), quic_inq_handshake_recv() and
quic_inq_dgram_recv().

The lower end gives an sk_rcvbuf of 4 bytes. The first CRYPTO frame
then fails with CRYPTO_BUFFER_EXCEEDED. The listener backlog limit
derived from sk_rcvbuf / sk_max_ack_backlog also becomes 0, so all
incoming connection requests are dropped.

Would clamping between SOCK_MIN_RCVBUF (or sysctl_quic_rmem[0]) and
READ_ONCE(sysctl_quic_rmem[2]), the way the send side does, be the
right fix here?

> +}
> +
> +/* Process an incoming QUIC event and handle it for delivery. */
> +int quic_inq_event_recv(struct sock *sk, u8 event, void *data, u32 len,
> +			gfp_t gfp)
> +{
> +	struct quic_inqueue *inq = quic_inq(sk);
> +	struct quic_frame *frame, *pos;
> +	struct list_head *head;
> +	u8 *p;
> +
> +	if (!event || event >= QUIC_EVENT_MAX)
> +		return -EINVAL;
> +
> +	if (!(quic_inq(sk)->events & BIT(event)))
> +		return 0;  /* Event type not subscribed by user. */
> +
> +	if (sk_rmem_alloc_get(sk) + 1 + len > sk->sk_rcvbuf ||
> +	    !__sk_rmem_schedule(sk, 1 + len, false)) {
> +		pr_debug("%s: nobuf: %u, len: %u\n", __func__, event, len);
> +		return -ENOBUFS;
> +	}
> +
> +	frame = quic_frame_alloc(1 + len, NULL, gfp);
> +	if (!frame) {
> +		pr_debug("%s: nomem: %u, len: %u\n", __func__, event, len);
> +		return -ENOMEM;
> +	}
> +	p = quic_put_data(frame->data, &event, 1);
> +	quic_put_data(p, data, len);
> +	frame->event = 1; /* Mark this frame as an event. */
> +	frame->bytes = frame->len;
> +
> +	/* Insert event frame ahead of stream or dgram data. */
> +	head = &inq->recv_list;
> +	list_for_each_entry(pos, head, list) {
> +		if (!pos->level && !pos->event) {
> +			head = &pos->list;
> +			break;
> +		}
> +	}
> +	quic_inq_rcharge(frame, sk);
> +	inq->unread_bytes += frame->bytes;
> +	list_add_tail(&frame->list, head);
> +	sk->sk_data_ready(sk);
> +	return 0;
> +}
> +
> +/* Process an incoming QUIC datagram frame. */
> +int quic_inq_dgram_recv(struct sock *sk, struct quic_frame *frame)
> +{
> +	struct quic_inqueue *inq = quic_inq(sk);
> +	struct list_head *head;
> +
> +	if (sk_rmem_alloc_get(sk) + frame->bytes > sk->sk_rcvbuf ||
> +	    !__sk_rmem_schedule(sk, frame->bytes, false)) {
> +		QUIC_INC_STATS(sock_net(sk), QUIC_MIB_FRM_RCVBUFDROP);
> +		return -ENOBUFS;
> +	}
> +
> +	quic_inq_rcharge(frame, sk);
> +	frame->dgram = 1; /* Mark frame as datagram for delivery. */
> +
> +	/* Queue frame for app delivery: early 0-RTT frames go to early_list,
> +	 * moved to recv_list after handshake.
> +	 */
> +	head = &inq->recv_list;
> +	if (frame->level && !quic_crypto(sk, QUIC_CRYPTO_APP)->recv_ready)
> +		head = &inq->early_list;
> +	else
> +		inq->unread_bytes += frame->bytes;
> +	frame->level = QUIC_CRYPTO_APP;
> +	list_add_tail(&frame->list, head);
> +	sk->sk_data_ready(sk);
> +	return 0;
> +}
> +
> +void quic_inq_init(struct sock *sk)
> +{
> +	struct quic_inqueue *inq = quic_inq(sk);
> +
> +	INIT_LIST_HEAD(&inq->handshake_list);
> +	INIT_LIST_HEAD(&inq->stream_list);
> +	INIT_LIST_HEAD(&inq->early_list);
> +	INIT_LIST_HEAD(&inq->recv_list);
> +}
> +
> +void quic_inq_free(struct sock *sk)
> +{
> +	struct quic_inqueue *inq = quic_inq(sk);
> +
> +	quic_inq_list_purge(sk, &inq->handshake_list, NULL);
> +	quic_inq_list_purge(sk, &inq->stream_list, NULL);
> +	quic_inq_list_purge(sk, &inq->early_list, NULL);
> +	quic_inq_list_purge(sk, &inq->recv_list, NULL);
> +}

[Severity: Medium]
Is the ticket handed to userspace trimmed to the TLS message that was
actually parsed?

The completeness test compares ticket->len with length + 4. Once
it passes, crypto->ticket_ready is set and the
QUIC_EVENT_NEW_SESSION_TICKET event is queued with ticket->len bytes.
The ticket buffer is also left at ticket->len for the getsockopt()
path.

CRYPTO frames are not aligned to TLS message boundaries. Servers
commonly send two NewSessionTicket messages back to back (OpenSSL does
by default). The frame that completes the first ticket can therefore
also carry the start of the second one. For example, a 900 byte first
ticket plus 300 bytes of the second in one 1200 byte CRYPTO frame
leaves ticket->len at 1200 while length + 4 is 900.

Userspace would then get the first NewSessionTicket followed by a
truncated piece of the next message. Depending on how the TLS library
parses that buffer, resumption may fail or the trailing bytes may be
misinterpreted.

Should ticket->len be clamped to length + 4 before ticket_ready is set
and the event is queued?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/cover.1797120240.git.lucien.xin%40gmail.com
