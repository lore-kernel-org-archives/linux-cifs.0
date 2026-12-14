Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797206786;
	b=m5qAAhTBk/TM7eRI/7vtf/WxoCwVEc6/iBwBpkb53BAAwux9pa9xsoxoaNrMWG/A3k+n
	 /AQZo9k1oE57uz+OD6Iu4OnMXkxPoCHt0XtRa2qyOMP1IUr77CWj09en7SB/ygZ199W2X
	 Ov/5IKrOW7mORxFPvBfH6696BADJqteMxJLEpH5VPW3VHKZTju3MRY6j/wqGPMhlIsuCc
	 DyOvqHoPmpKUZwblmvJ7m71N9LBzcL/7lanJtRMTu+6TFodG1JXCn9M+23i2AidrMro5P
	 B9/nKzaqamf85AAOtImq9vUvihdO4FkPRrQoI1tYcafwEGLqSRQ1Z0ODuAG2O0M3jcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797206786;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=1movi3hzNAg8rgQh+wYCZW568MiBjXRBpDQz7vNJQQ8=;
	b=rHcnNTj3wvQo/+zBPqvdVnzJZjlrH9sxqWRz+OUR3j2WAoKoZyQ2JyjPdNss8rVN8bEB
	 oV0Jh2FMrUIwxTWMihGwoPjkOeB8977u+FoCmL/oCAPICqOwQ2fE08w4d6/0tbvgiXuvn
	 PBXqkqu5F/OEVXFn91EqMynpfiCGA3q6turQJ6yrh+PRE2xnHbk2+r2/VO6WZdg0O+Ecq
	 pFZwPdqDXmxTyGsi6057a0Pn74Q2KgNt+LYjkxLDc69OMw8jTchIhzF/6dbIj4GtUfQ4E
	 FKfJOMDoiqpS9tXFSijsgR3qIpCsenTxykgrWTVBqZC1Cl++hwBZNhuyxBDXtzy0MIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HHhot4B7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBDE6606A31D
	for <linux-cifs@vger.kernel.org>; Mon, 14 Dec 2026 00:06:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HHhot4B7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 46B1C1F01563;
	Mon, 14 Dec 2026 00:06:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797206785;
	bh=1movi3hzNAg8rgQh+wYCZW568MiBjXRBpDQz7vNJQQ8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HHhot4B7e9jLC3nQW1++JBHY5oQ8I99JweNo0mYp0LM3/dlJc3tyq5Y+Xtz8Plc8d
	 EWETeTrdpjHgC/tZtZNMlkS1NyZvb3dsfKUNRpG7j9tmdhj/aPJoHQf5FD2hLvsHrc
	 suq0af+qxhzyZhhv6EwXRcFwJ7YlnkSj88xiPcw6CRipZ02yCfm6Z2CgnsVB0KNWRd
	 1pf1+bR/DPyByS/cerrVOR9Gt513rU8HrWoPd1FrFTT1rzZoBOX179ZjoOiDhdjE/9
	 FUSwF8AfpZt+i9SfKSl2tWFl2kkPXkEWu9GXQUZO2YpssacmAPbtfHcP/G+0SF0irh
	 Izr572dXnXibQ==
Message-ID: <sashiko-outbox-267467@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next 04/15] quic: implement inqueue receiving and
 flow control
Reply-To: sashiko-reviews@lists.linux.dev
To: "Xin Long" <lucien.xin@gmail.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <56ddce34c055da49c1836e3c474952840546a241.1797120240.git.lucien.xin@gmail.com>
References: <cover.1797120240.git.lucien.xin@gmail.com>
 <56ddce34c055da49c1836e3c474952840546a241.1797120240.git.lucien.xin@gmail.com>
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

Thank you for your contribution! Sashiko AI review found 9 potential
issues to consider:
- [High] quic: clamp sk_rcvbuf to sysctl_quic_rmem bounds in
  quic_inq_set_param()
- [Medium] quic: reset timeout and taglen for remote params in
  quic_inq_set_param()
- [Medium] quic: halve window before hysteresis check in
  quic_inq_flow_control()
- [Medium] quic: clamp ticket length to TLS message size in
  quic_inq_handshake_tail()
- [Medium] quic: unconditional connection-wide list scans on every FIN
  in quic_inq_stream_tail()
- [Medium] quic: redundant per-frame sk_data_ready() wakeups in OOO
  drain and early_list
- [Medium] quic: race on sk_forward_alloc in quic_destroy_sock() before
  flush_work()
- [Low] quic: free partial ticket buffer on max len in
  quic_inq_handshake_tail()
- [Low] quic: validate 1-RTT CRYPTO type past offset 0 in
  quic_inq_handshake_recv()
--

commit 620cc9ef3b408d8db76f675a0105323e4f780970
Author: Xin Long <lucien.xin@gmail.com>

quic: implement inqueue receiving and flow control

This patch adds quic_inqueue to reassemble incoming CRYPTO, STREAM,
DATAGRAM, and event frames and handle receive-side flow control, and wires
it into socket initialization, destruction, and connection close.

> diff --git a/net/quic/inqueue.c b/net/quic/inqueue.c
> new file mode 100644
> index 0000000000000..d87fdc92c682e
> --- /dev/null
> +++ b/net/quic/inqueue.c

[ ... ]

> +	 /* Check and update connection-level flow control. */
> +	window =3D inq->max_data;
> +	if (inq->bytes + window - inq->max_bytes <
> +	    max_t(u32, 1, (window >> QUIC_INQ_RWND_SHIFT)))
> +		goto stream_out;
> +
> +	/* Reduce window increment if memory pressure detected. */
> +	if (sk_under_memory_pressure(sk))
> +		window >>=3D 1;
> +	if (inq->max_bytes >=3D inq->bytes + window)
> +		goto stream_out;

[Severity: Medium]
Does checking the hysteresis threshold before halving window under memory
pressure defeat flow-control batching?

Once memory pressure is active and inq->max_bytes advances to
inq->bytes + max_data / 2, every later read computes
inq->bytes + max_data - inq->max_bytes >=3D max_data / 2, which always
exceeds max_data >> QUIC_INQ_RWND_SHIFT.  After halving window,
inq->bytes + window is still above inq->max_bytes, so every read queues a
new MAX_DATA frame, sets space->need_sack, and triggers immediate
transmission and peer ACKs while under memory pressure.

The same ordering repeats below for stream-level MAX_STREAM_DATA.  Halving
window first, checking max_bytes >=3D bytes + window, and then applying the
hysteresis check against the halved window would preserve batching.

[ ... ]

> +	/* Queue frame for app delivery: early 0-RTT frames go to early_list,
> +	 * moved to recv_list after handshake.
> +	 */
> +	head =3D &inq->recv_list;
> +	if (frame->level && !quic_crypto(sk, QUIC_CRYPTO_APP)->recv_ready)
> +		head =3D &inq->early_list;
> +	else
> +		inq->unread_bytes +=3D frame->bytes;

[ ... ]

> +	/* Detach stream from recv_list frames and purge from stream_list. */
> +	list_for_each_entry(frame, head, list) {
> +		if (frame->stream_id =3D=3D stream->id)
> +			frame->stream =3D NULL;
> +	}
> +	quic_inq_list_purge(sk, &inq->stream_list, stream);
> +	/* Purge outgoing recv control frames (e.g. MAX_STREAM_DATA) that
> +	 * reference this stream, to prevent use-after-free on ACK.
> +	 */
> +	quic_outq_list_purge(sk, &outq->transmitted_list, stream);
> +	quic_outq_list_purge(sk, &outq->control_list, stream);

[Severity: Medium]
Can these four unconditional list walks on every received stream FIN become
a bottleneck on multiplexed connections?

When a burst of short FIN-bearing streams arrives before userspace drains
inq->recv_list, walking the entire recv_list on each FIN is quadratic.
quic_inq_list_purge() also walks all of inq->stream_list even when
stream->recv.frags is zero (and does not stop early on the sorted list),
and quic_outq_list_purge() scans every unacknowledged outgoing frame on
outq->transmitted_list and outq->control_list even for streams that never
queued a receive-side control frame.

Guarding the stream_list purge with stream->recv.frags and tracking whether
a stream has pending receive control frames would avoid most of these
scans.

> +	/* Release stream and update limits for new streams. */
> +	quic_stream_put(quic_streams(sk), stream, quic_is_serv(sk), false);
> +
> +out:
> +	sk->sk_data_ready(sk); /* Notify socket that data is available. */
> +	return fin;
> +}

[Severity: Medium]
Should sk->sk_data_ready(sk) be skipped for early_list frames and batched
outside the out-of-order merge loop?

When 0-RTT data arrives before the application RX key is ready, both
quic_inq_stream_tail() and quic_inq_dgram_recv() queue the frame onto
inq->early_list where it is not yet readable, so calling sk_data_ready()
wakes readers and epoll waiters spuriously.

In addition, when an in-order frame fills a gap in quic_inq_stream_recv(),
draining K contiguous frames from inq->stream_list calls
quic_inq_stream_tail() and sk_data_ready() once per frame instead of once
after the loop (the same per-frame wakeup happens in
quic_inq_handshake_recv()).

[ ... ]

> +	/* Special handling for New Session Ticket Message (level =3D=3D 0). */
> +	if (!crypto->ticket_ready &&
> +	    crypto->recv_offset <=3D QUIC_TICKET_MAX_LEN &&
> +	    crypto->recv_offset =3D=3D ticket->len + frame->bytes) {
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

[Severity: Low]
Should ticket be freed with quic_data_free() when crypto->recv_offset
exceeds QUIC_TICKET_MAX_LEN?

If an earlier frame already appended partial ticket data and a later frame
pushes crypto->recv_offset past QUIC_TICKET_MAX_LEN, assembly can never
complete, but the partial buffer stays allocated in quic_ticket(sk) until
socket destruction instead of being discarded like on quic_data_append()
failure.

> +
> +		if (ticket->len < 4)
> +			goto out;
> +		/* Parse TLS message if =E2=89=A54-byte header available */
> +		p =3D ticket->data;
> +		len =3D ticket->len;
> +		quic_get_int(&p, &len, &type, 1);
> +		quic_get_int(&p, &len, &length, 3);
> +
> +		if (ticket->len < length + 4)
> +			goto out;
> +		/* Full TLS message available; mark ticket ready. */
> +		crypto->ticket_ready =3D 1;
> +		/* Notify userspace with the full ticket message. Applications
> +		 * can receive it via NEW_SESSION_TICKET event or getsockopt().
> +		 */
> +		quic_inq_event_recv(sk, QUIC_EVENT_NEW_SESSION_TICKET,
> +				    ticket->data, ticket->len, gfp);
> +	}

[Severity: Medium]
Should ticket->len be clamped to length + 4 once the full TLS message is
available?

Standard TLS 1.3 servers such as OpenSSL send multiple NewSessionTicket
messages back-to-back, so the CRYPTO frame that completes the first ticket
often includes leading bytes of the second.  Delivering ticket->len without
clamping exposes trailing truncated bytes in both
QUIC_EVENT_NEW_SESSION_TICKET and getsockopt().

[ ... ]

> +	/* rfc9001#section-4.4, section-6: post-handshake, a server accepts no
> +	 * 1-RTT CRYPTO; a client only NewSessionTicket.
> +	 */
> +	if (level =3D=3D QUIC_CRYPTO_APP &&
> +	    (quic_is_serv(sk) ||
> +	     (!offset && frame->data[0] !=3D TLS_MT_NEW_SESSION_TICKET))) {
> +		frame->errcode =3D QUIC_TRANSPORT_ERROR_PROTOCOL_VIOLATION;
> +		if (!offset && frame->data[0] =3D=3D TLS_MT_KEY_UPDATE)
> +			frame->errcode =3D QUIC_TRANSPORT_ERROR_CRYPTO +
> +					 TLS_ALERT_UNEXPECTED_MESSAGE;
> +		return -EINVAL;
> +	}

[Severity: Low]
Can a server bypass this 1-RTT CRYPTO message-type check by sending a
forbidden message after an initial NewSessionTicket?

Because frame->data[0] is only checked when !offset, a TLS KeyUpdate or
CertificateRequest arriving at offset > 0 passes here and is silently
dropped in quic_inq_handshake_tail() instead of closing the connection with
the error required by RFC 9001.

[ ... ]

> +void quic_inq_set_param(struct sock *sk, struct quic_transport_param *p)
> +{
> +	struct quic_inqueue *inq =3D quic_inq(sk);
> +
> +	if (p->remote) {
> +		if (p->max_idle_timeout &&
> +		    (!inq->max_idle_timeout ||
> +		     p->max_idle_timeout < inq->max_idle_timeout))
> +			inq->timeout =3D p->max_idle_timeout;
> +
> +		if (inq->disable_1rtt_encryption && p->disable_1rtt_encryption)
> +			quic_packet(sk)->taglen =3D 0;
> +		return;
> +	}

[Severity: Medium]
Should quic_inq_set_param() reset inq->timeout to inq->max_idle_timeout and
quic_packet(sk)->taglen to QUIC_TAG_LEN before applying remote parameters?

During 0-RTT session resumption, remote transport parameters are applied
first from the saved session and then again from the server's new
handshake.  If the saved parameters had disable_1rtt_encryption set and the
new handshake omits it, quic_packet(sk)->taglen stays 0, sending 1-RTT
packets unencrypted and skipping 1-RTT decryption.  A shorter saved
max_idle_timeout similarly stays stuck if the new handshake raises or
clears it.

[ ... ]

> +	inq->timeout =3D inq->max_idle_timeout;
> +	inq->max_bytes =3D inq->max_data;
> +	if (!(sk->sk_userlocks & SOCK_RCVBUF_LOCK))
> +		WRITE_ONCE(sk->sk_rcvbuf, (int)p->max_data * 4);
> +}

[Severity: High]
Should sk->sk_rcvbuf be clamped between sysctl_quic_rmem[0] and
READ_ONCE(sysctl_quic_rmem[2]) here, matching quic_outq_sync_window()?

Without an upper clamp, even default sockets set sk_rcvbuf to ~8 MiB
(above the 4 MiB sysctl_quic_rmem[2]), and an unprivileged user can set
p->max_data up to S32_MAX / 4 via setsockopt to raise sk_rcvbuf to ~2 GiB,
bypassing sysctl_quic_rmem[2] and CAP_NET_ADMIN limits.  Near S32_MAX, the
signed addition sk_rmem_alloc_get(sk) + frame->bytes in
quic_inq_stream_recv(), quic_inq_handshake_recv(), and
quic_inq_dgram_recv() can also overflow INT_MAX and wrap negative.

Without a lower clamp, a small non-zero max_data such as 1 sets sk_rcvbuf
to 4, causing initial CRYPTO frames and listener backlog requests to be
dropped.

[ ... ]

> diff --git a/net/quic/socket.c b/net/quic/socket.c
> index 7174d83dbc96f..6a99e6ed4d790 100644
> --- a/net/quic/socket.c
> +++ b/net/quic/socket.c

[ ... ]

> @@ -443,6 +460,7 @@ static void quic_destroy_sock(struct sock *sk)
>  	u8 i;
> =20
>  	quic_outq_free(sk);
> +	quic_inq_free(sk);
>  	quic_timer_free(sk);
>  	quic_packet_free(sk);

[Severity: Medium]
Can quic_inq_free() race with quic_packet_deferred_work() on
sk->sk_forward_alloc?

quic_close() releases lock_sock(sk) before sk_common_release() calls
quic_destroy_sock(), and quic_inq_free() runs before quic_packet_free()
flushes quic_work(sk):

CPU0                              kworker
quic_close()
  release_sock(sk)
  sk_common_release(sk)
    quic_destroy_sock(sk)
                                  quic_packet_deferred_work()
                                    lock_sock(sk)
      quic_inq_free(sk)             ...
        sk_mem_uncharge(sk, ...)      sock_rfree()
                                        sk_mem_uncharge(sk, ...) <-- race
      quic_packet_free(sk)
        flush_work(quic_work(sk))

Concurrent non-atomic sk_forward_alloc updates and __sk_mem_reclaim() calls
can corrupt socket memory accounting and trigger
WARN_ON_ONCE(sk->sk_forward_alloc) in inet_sock_destruct().  Calling
quic_packet_free() and quic_timer_free() before quic_outq_free() and
quic_inq_free() would avoid this race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797120240.gi=
t.lucien.xin@gmail.com?part=3D4
