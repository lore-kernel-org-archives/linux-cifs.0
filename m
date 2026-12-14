Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797206794;
	b=zjl6rQ6so/Bz+Fg5hwxDu5JMbmvzTLRb6LZY2qXLN01j9sjjQMh8Y5wYO4WgHmvQ8aEI
	 U3QR7lk/CmcPuLVYVIsDhqZyJ1uLoesvBnJn8rLTy2r8ajYNKKTGW46Hc5F8PwnS1hhum
	 W81GJyY0Ui0fx6xWfm1iyfEAn9CfNXB/K9hDMxAlpFgBCv25XqIuCDaiyi5TK70edSL4w
	 vjOF25JkYAH0k/1uq+OD/HdQf1UVfJ3CXN5RwrTRk87Sd1uTzz92rlJqVRl4KzZ4lAgsH
	 /1r4qaYJJwum56AJz75XTkav/v2Gh4+5fwir0af730h/g26gfMNW1L30bw4V9y+SSVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797206794;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=BjV8dMP3iN4Ori2amXy7xpktJdzmq7/HsxXAuL8xucc=;
	b=ZdY6SherbZjX1xa0sgVR5wGHhCnv+UREqYoyXdqOYe1tf8PRYCRzNjMbhyvxYaSY5pBG
	 SKT8iVV2jUUfbPpwd1HhpXH9JIkhdFJdSG1Vy8gfhF7uE/mVEBjQi904qVSjEP5C1ScXN
	 JB9kD/1vEOGhal/D29nYW0Pe6xGItzrk1IkyRu78K9KEySXGQiC7xhtATVyJSxHvw4P69
	 B2C2FDWEMNLqwyXfMd3XC8QejEIs+hsqQqNQN8Y/07Forb2tB6nRsZ4msj6h4mefD8KMY
	 hHlPdjx8YsKjB5vVCOSN2aul1ihOhGp9c3vd+Wus3LfEyHrlztOUWDQ5hS3ZMzreFCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gpW97hXS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B126606A327
	for <linux-cifs@vger.kernel.org>; Mon, 14 Dec 2026 00:06:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gpW97hXS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5560E1F00936;
	Mon, 14 Dec 2026 00:06:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797206794;
	bh=BjV8dMP3iN4Ori2amXy7xpktJdzmq7/HsxXAuL8xucc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gpW97hXSYaqdAzsdoggMEdvE4FTl5JHxbABKRyItEJsKUgbmU1GZZP7zEmjUUQQcP
	 /4YfNAJfkQ+eJy7OqPXhcbVEdh+FPB+1YlR74c+pbtzqpa4evdGRiRada9rkThf5YH
	 kPWOGgN4/9wxMlMCaryNWqG34FJzmcTF8ppuN265pMgWwrTWd1jTcEQTnPGPnypsmy
	 zLQLIdc1Zr/NVxkvE8lgzJQV0PKHoJoICSDhY5aVz3oWI4Kwh2YdrRUoyZIv/RM8yQ
	 QcjiCeDqSV6wv0YBbB3lO4JuFMbtbWYjgoOd7nbWAjRD89o7P2SmIC/PhSwCp/bdaS
	 MHXVw1HF+X2zQ==
Message-ID: <sashiko-outbox-267473@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next 10/15] quic: support sendmsg() and recvmsg()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Xin Long" <lucien.xin@gmail.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <5001703e3cd0f5fbea7970b1aa83e23a89d3e1c3.1797120240.git.lucien.xin@gmail.com>
References: <cover.1797120240.git.lucien.xin@gmail.com>
 <5001703e3cd0f5fbea7970b1aa83e23a89d3e1c3.1797120240.git.lucien.xin@gmail.com>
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
Date: Mon, 14 Dec 2026 00:06:33 +0000

Thank you for your contribution! Sashiko AI review found 16 potential
issues to consider:
- [High] quic: zero-length datagram sends bypass memory accounting in
  quic_sendmsg()
- [High] quic: quic_outq_stream_append() exposes O(M^2) flist walk under
  lock_sock()
- [Medium] net/quic: missing sk_write_space() wakeup in
  quic_frame_reset_stream_process()
- [Medium] net/quic: __sk_rmem_schedule() under-schedules
  quic_inq_rcharge() in inqueue.c
- [Medium] quic: early -EPIPE in quic_msghdr_parse() triggers SIGPIPE on
  handshakes
- [Medium] quic: quic_msghdr_parse() omits zero check on
  quic_stream_info reserved
- [Medium] quic: signed underflow hangs explicit stream waits in
  quic_wait_for_stream()
- [Medium] quic: quic_sendmsg() opens streams before rejecting zero-byte
  non-FIN sends
- [Medium] quic: payload-only sk_wmem_schedule() under-schedules
  quic_frame_size()
- [Medium] quic: stale crypto->send_ready after wait strands CRYPTO
  frames
- [Medium] quic: unconditional quic_write_space() wakes DEFINE_WAIT
  sleepers on every ACK
- [Low] quic: quic_sendmsg() leaks msg_flags stream flags over
  QUIC_STREAM_INFO
- [Low] quic: quic_wait_for_stream_send() omits flow-control check and
  ignores flags
- [Low] quic: inconsistent negative wspace check for FIN-only sends in
  quic_sendmsg()
- [Low] quic: stale encryption level across blocking waits in
  quic_sendmsg()
- [Low] quic: quic_sendmsg() omits loop corking, calls
  quic_outq_transmit() per frame
--

commit 80f7d583a1fd27093a3fb4e1470ff76f5d847679
Author: Xin Long <lucien.xin@gmail.com>

quic: support sendmsg() and recvmsg()

This commit implements sendmsg() and recvmsg() for QUIC sockets,
supporting handshake, datagram, stream, and event messages along with
their control message metadata and blocking wait loops.

> diff --git a/net/quic/socket.c b/net/quic/socket.c
> index 439608b0eed44..98ad8b9e942d8 100644
> --- a/net/quic/socket.c
> +++ b/net/quic/socket.c
> @@ -755,15 +755,765 @@ static void quic_unhash(struct sock *sk)

[ ... ]

> +/* Parse control messages for stream or handshake metadata from msghdr. =
*/
> +static int quic_msghdr_parse(struct sock *sk, struct msghdr *msg,
> +			     struct quic_handshake_info *hinfo,
> +			     struct quic_stream_info *sinfo,
> +			     bool *has_hinfo, bool *has_sinfo)
> +{
> +	struct quic_stream_table *streams;
> +	struct cmsghdr *cmsg;
> +	s64 active;
> +
> +	if (msg->msg_flags & ~QUIC_MSG_FLAGS) /* Reject unsupported flags. */
> +		return -EINVAL;
> +
> +	if (quic_is_closed(sk) || quic_is_listen(sk))
> +		return -EPIPE;

[Severity: Medium]
Does returning -EPIPE here before parsing control messages leave has_hinfo
false on handshake sends?

At the error exit of quic_sendmsg(), sk_stream_error() is skipped when
has_hinfo is set so handshake sends do not raise SIGPIPE.  If the peer
closes the connection before sendmsg() is called with QUIC_HANDSHAKE_INFO
(and without MSG_NOSIGNAL), this early return sends SIGPIPE to the caller.

> +	sinfo->stream_id =3D -1;
> +	/* Iterate over control messages and parse QUIC-level metadata. */
> +	for_each_cmsghdr(cmsg, msg) {
> +		if (!CMSG_OK(msg, cmsg))
> +			return -EINVAL;
> +
> +		if (cmsg->cmsg_level !=3D SOL_QUIC)
> +			continue;
> +
> +		switch (cmsg->cmsg_type) {
> +		case QUIC_HANDSHAKE_INFO:
> +			quic_copy_common(hinfo, sizeof(*hinfo), CMSG_DATA(cmsg),
> +					 cmsg->cmsg_len - CMSG_LEN(0));
> +			*has_hinfo =3D true;
> +			break;
> +		case QUIC_STREAM_INFO:
> +			quic_copy_common(sinfo, sizeof(*sinfo), CMSG_DATA(cmsg),
> +					 cmsg->cmsg_len - CMSG_LEN(0));
> +			if (sinfo->stream_flags & ~QUIC_MSG_STREAM_FLAGS)
> +				return -EINVAL;
> +			*has_sinfo =3D true;
> +			break;

[Severity: Medium]
Should QUIC_STREAM_INFO also reject non-zero values in sinfo->reserved?

struct quic_stream_info defines an explicit reserved field, and sinfo is
zero-initialized on the stack before quic_copy_common().  Accepting
non-zero garbage in sinfo->reserved now prevents future kernels from
repurposing that field without breaking existing userspace binaries.

[ ... ]

> +		/* Re-resolve an automatic ID each pass: another thread may
> +		 * advance next_*_stream_id while we sleep, leaving it stale.
> +		 */
> +		if (auto_id) {
> +			sinfo->stream_id =3D streams->send.next_bidi_stream_id;
> +			if (sinfo->stream_flags & MSG_QUIC_STREAM_UNI)
> +				sinfo->stream_id =3D
> +					streams->send.next_uni_stream_id;
> +		}
> +		if (quic_sock_stream_available(sk, sinfo->stream_id,
> +					       sinfo->stream_flags, GFP_ATOMIC))
> +			break;

[Severity: Medium]
Can an explicit stream_id wrap to a huge unsigned value in
quic_stream_id_exceeds() and hang quic_wait_for_stream() indefinitely?

When auto_id is false, sinfo->stream_id is not updated across sleeps.  If
another thread advances next_bidi_stream_id past sinfo->stream_id while
the socket lock is released:

CPU0                                  CPU1
quic_wait_for_stream(id=3D400)
  release_sock(sk)
                                      peer raises MAX_STREAMS
                                      opens stream 408
                                        next_bidi_stream_id =3D 412
                                      streams close (streams_bidi =3D=3D 0)
  lock_sock(sk)
  quic_sock_stream_available(400)
    quic_stream_id_exceeds(400)       <-- underflows to U64_MAX - 1

net/quic/stream.c:quic_stream_id_exceeds() {
	...
	stream_id -=3D streams->send.next_bidi_stream_id;
	nstreams =3D quic_stream_id_to_streams(stream_id);

	return nstreams + streams->send.streams_bidi >
	       streams->send.max_streams_bidi;
}

Because quic_stream_id_to_streams() casts the shifted negative s64 to u64,
nstreams wraps near U64_MAX whenever stream_id <=3D next - 8 and
streams_bidi is smaller than the gap.  quic_stream_id_exceeds() then
falsely returns true forever, hanging the waiter (and emitting spurious
STREAMS_BLOCKED frames if MSG_QUIC_STREAM_SNDBLOCK is set) instead of
returning to quic_stream_get().

> +		release_sock(sk);
> +		*timeo =3D schedule_timeout(*timeo);
> +		lock_sock(sk);

[Severity: Medium]
Can a caller waiting in quic_wait_for_stream() for a bidirectional stream
slot hang indefinitely when the peer closes a stream with RESET_STREAM?

When a local bidirectional stream finishes sending while its receive side
is still open, quic_stream_put() does not decrement
streams->send.streams_bidi.  If the peer later closes the receive side via
RESET_STREAM, quic_frame_reset_stream_process() calls quic_stream_put()
and frees the slot, but unlike quic_frame_stream_ack() and
quic_frame_reset_stream_ack(), it never calls sk->sk_write_space(sk).
With QUIC_EVENT_STREAM_UPDATE unsubscribed (the default), nothing wakes
sk_sleep(sk).

[ ... ]

> +/* Check if a QUIC stream is writable. */
> +static bool quic_sock_stream_writable(struct sock *sk,
> +				      struct quic_stream *stream,
> +				      u32 flags, int len, gfp_t gfp)
> +{
> +	/* Check if flow control limits allow sending 'len' bytes. */
> +	if (quic_outq_flow_control(sk, stream, len,
> +				   flags & MSG_QUIC_STREAM_SNDBLOCK, gfp))
> +		return false;
> +	/* Check socket send buffer space and memory scheduling capacity. */
> +	if (sk_stream_wspace(sk) < len || !sk_wmem_schedule(sk, len))
> +		return false;
> +	return true;
> +}

[Severity: Low]
Is the negative sk_stream_wspace(sk) check consistent for FIN-only sends
(len =3D=3D 0)?

When sk_stream_wspace(sk) is negative (for instance after sizeof(*frame)
overhead pushes sk_wmem_queued past sk_sndbuf), sk_stream_wspace(sk) < 0
evaluates true and enters quic_wait_for_stream_send().  There, a
non-blocking call fails with -EAGAIN, whereas a blocking call checks
0 <=3D quic_outq_wspace(sk, stream), which clamps negative wspace to 0 and
breaks out immediately without waiting.

> +/* Wait until a QUIC stream is writable for sending data. */
> +static int quic_wait_for_stream_send(struct sock *sk,
> +				     struct quic_stream *stream,
> +				     u32 flags, long *timeo, int len)
> +{

[ ... ]

> +		wspace =3D (len <=3D quic_outq_wspace(sk, stream));
> +		if (wspace && sk_wmem_schedule(sk, len))
> +			break;

[Severity: Low]
Why does quic_wait_for_stream_send() accept a flags parameter without
using it or calling quic_outq_flow_control() in the loop?

If the initial wait was triggered by send-buffer space and another sender
exhausts the flow-control window while sleeping, or if a peer MAX_DATA /
MAX_STREAM_DATA update is still smaller than len, subsequent iterations go
back to sleep without emitting DATA_BLOCKED or STREAM_DATA_BLOCKED even
when MSG_QUIC_STREAM_SNDBLOCK is set.

[ ... ]

> +		crypto =3D quic_crypto(sk, level);
> +		if (!crypto->send_ready) {
> +			/* Cannot send until crypto keys are ready. */
> +			err =3D -EINVAL;
> +			goto err;
> +		}
> +		if (!msg_len) {
> +			err =3D -EMSGSIZE;
> +			goto err;
> +		}
> +
> +		/* Prepare the message info used by the frame creator. */
> +		msginfo.level =3D level;
> +		msginfo.msg =3D &msg->msg_iter;
> +		/* Send until all data from the message iterator is consumed. */
> +		while (iov_iter_count(&msg->msg_iter) > 0) {
> +			if (sk_stream_wspace(sk) < len ||
> +			    !sk_wmem_schedule(sk, len)) {
> +				if (outq->force_delay) {
> +					/* Push buffered data if MSG_MORE was
> +					 * used.
> +					 */
> +					outq->force_delay =3D 0;
> +					quic_outq_transmit(sk, gfp);
> +				}
> +				err =3D quic_wait_for_send(sk, &timeo, len);
> +				if (err) {
> +					/* Return error only if nothing sent. */
> +					if (!bytes)
> +						goto err;
> +					goto out;
> +				}
> +			}

[Severity: Medium]
Can crypto->send_ready become false while quic_wait_for_send() drops
lock_sock(sk), stranding new CRYPTO frames on outq->control_list?

CPU0                                  CPU1 / <softirq>
quic_sendmsg(level=3DINITIAL)
  crypto->send_ready =3D=3D 1
  quic_wait_for_send()
    release_sock(sk)
                                      quic_outq_space_discard(INITIAL)
                                        quic_outq_control_list_purge()
                                          sk_write_space()  (wakes CPU0)
                                        quic_crypto_discard()
                                          crypto->send_ready =3D 0
    lock_sock(sk)
  quic_frame_create(CRYPTO)
  quic_outq_ctrl_tail()               <-- permanently stranded

quic_outq_transmit_ctrl() returns immediately when !crypto->send_ready,
and quic_outq_space_discard() will not run again for that level.  The
newly queued CRYPTO frames stay charged to sk_wmem_queued until socket
close, permanently consuming send-buffer quota.

[ ... ]

> +			len =3D frame->bytes;
> +			if (!sk_wmem_schedule(sk, len)) {
> +				/* Memory pressure: roll back the iterator and
> +				 * discard the frame.
> +				 */
> +				iov_iter_revert(msginfo.msg, len);
> +				quic_frame_put(frame);
> +				/* Retry next frame with len =3D frame->bytes. */
> +				continue;
> +			}
> +			bytes +=3D frame->bytes;
> +			/* Pass the delay flag to outqueue. */
> +			outq->force_delay =3D delay;
> +			/* Advance crypto offset. */
> +			crypto->send_offset +=3D frame->bytes;
> +			quic_outq_ctrl_tail(sk, frame, delay, gfp);
> +			len =3D 1; /* Reset minimal len guess for next frame. */
> +		}
> +		goto out;
> +	}

[Severity: Medium]
Does calling sk_wmem_schedule(sk, frame->bytes) under-schedule the actual
charge applied by quic_outq_wcharge()?

quic_outq_ctrl_tail(), quic_outq_dgram_tail(), and quic_outq_stream_tail()
all charge quic_frame_size(frame), which is frame->bytes + sizeof(*frame)
for non-empty frames and for 0-byte FIN stream frames.  The handshake,
datagram, and stream paths in quic_sendmsg() only schedule payload bytes,
so when sk->sk_forward_alloc is between frame->bytes and
frame->bytes + sizeof(*frame) (or 0 for a FIN-only frame),
sk_mem_charge() drives sk->sk_forward_alloc negative, bypassing
__sk_mem_schedule() by sizeof(*frame) and reporting a wrapped ~4 GiB
SK_MEMINFO_FWD_ALLOC value.

> +	level =3D quic_is_established(sk) ? QUIC_CRYPTO_APP : QUIC_CRYPTO_EARLY;

[Severity: Low]
Can level go stale if the connection transitions to QUIC_SS_ESTABLISHED
while a 0-RTT datagram or stream sendmsg() blocks in quic_wait_for_send(),
quic_wait_for_stream(), or quic_wait_for_stream_send()?

Passing stale QUIC_CRYPTO_EARLY to quic_packet_update() after waking
configures long-header overhead instead of 1-RTT short-header overhead,
which can reject near-MSS 1-RTT datagrams with -EMSGSIZE and under-size
remaining stream frames in that sendmsg() call.

> +	if (flags & MSG_QUIC_DATAGRAM) { /* Datagram Messages Send Path. */
> +		if (!outq->max_datagram_frame_size) {
> +			/* Peer doesn't allow datagrams. */
> +			err =3D -EINVAL;
> +			goto err;
> +		}
> +		if (msg_len > sk->sk_sndbuf) {
> +			err =3D -EMSGSIZE;
> +			goto err;
> +		}
> +		len =3D msg_len;
> +		if (sk_stream_wspace(sk) < len || !sk_wmem_schedule(sk, len)) {

[Severity: High]
Can zero-length datagram sends bypass all socket memory accounting and
cause system OOM?

Unlike the handshake and non-FIN stream paths, the datagram path does not
reject msg_len =3D=3D 0.  With len =3D=3D 0, sk_stream_wspace() and
sk_wmem_schedule(sk, 0) both succeed, quic_frame_datagram_create()
allocates a struct quic_frame and a 2-byte buffer with frame->bytes =3D=3D 0
and frame->stream_fin =3D=3D 0, and quic_frame_size() returns 0 so
quic_outq_dgram_tail() charges nothing to sk_wmem_alloc, sk_wmem_queued,
or sk_mem_charge().

An unprivileged user sending 0-byte datagrams with MSG_QUIC_DATAGRAM |
MSG_MORE in a tight loop can queue frames onto outq->datagram_list without
bound until OOM.  Rejecting !msg_len with -EMSGSIZE would also match
quic_frame_datagram_process(), which drops 0-byte datagrams on RX.

[ ... ]

> +	/* Stream Messages Send Path. */
> +	stream =3D quic_sock_send_stream(sk, &sinfo);
> +	if (IS_ERR(stream)) {
> +		err =3D PTR_ERR(stream);
> +		goto err;
> +	}
> +
> +	/* Logic is similar to handshake messages send path. */
> +	msginfo.stream =3D stream;
> +	msginfo.msg =3D &msg->msg_iter;
> +	msginfo.flags =3D sinfo.stream_flags;
> +	flags |=3D sinfo.stream_flags;

[Severity: Low]
Does ORing sinfo.stream_flags into flags leak MSG_QUIC_STREAM_SNDBLOCK
from msg->msg_flags when QUIC_STREAM_INFO cmsg is present?

quic_msghdr_parse() only inherits stream flags from msg->msg_flags when
QUIC_STREAM_INFO is absent, and quic_sock_send_stream() honors that by
reading sinfo->stream_flags.  Passing the merged flags to
quic_sock_stream_writable() causes it to still see
MSG_QUIC_STREAM_SNDBLOCK from msg->msg_flags even when the cmsg leaves
stream_flags clear; passing sinfo.stream_flags instead keeps precedence
consistent.

> +	if (!msg_len) { /* Allow stream FIN without data. */
> +		if (!(sinfo.stream_flags & MSG_QUIC_STREAM_FIN)) {
> +			err =3D -EMSGSIZE;
> +			goto err;
> +		}
> +		len =3D 0;
> +	}

[Severity: Medium]
Should the !msg_len && !(sinfo.stream_flags & MSG_QUIC_STREAM_FIN) check
happen before quic_sock_send_stream()?

As written, a 0-byte non-FIN send with MSG_QUIC_STREAM_NEW can block in
quic_wait_for_stream(), allocate and hash new stream(s), consume peer
MAX_STREAMS quota, and overwrite streams->active_stream_id before failing
with -EMSGSIZE, leaving those streams orphaned in
QUIC_STREAM_SEND_STATE_READY until socket teardown.

[ ... ]

> +		/* Reuse the last queued frame before committing any data. */
> +		if (!bytes) {
> +			/* Probe appendable size. */
> +			len =3D quic_outq_stream_append(sk, &msginfo, false);
> +			if (len >=3D 0) {
> +				if (!sk_wmem_schedule(sk, len))
> +					continue;
> +				len =3D quic_outq_stream_append(sk, &msginfo,
> +							      true);

[Severity: High]
Does calling quic_outq_stream_append() from sendmsg() expose an O(M^2)
list walk under lock_sock(sk) and unaccounted slab allocations?

net/quic/frame.c:quic_frame_stream_append() {
	...
	if (frame->flist) {
		pos =3D frame->flist;
		while (pos->next)
			pos =3D pos->next;
		pos->next =3D frag;
	} else {
		frame->flist =3D frag;
	}
	...
}

On loopback (MTU 65536), consecutive 1-byte writes with MSG_MORE or
pacing delay can append ~65,000 struct quic_frame_frag objects to a single
unsent STREAM frame, causing ~2.1 billion pointer-chasing hops while
holding lock_sock(sk) and stalling the CPU and socket softirq processing.
In addition, quic_outq_stream_append() only charges payload bytes, leaving
the per-fragment struct quic_frame_frag slab overhead unaccounted.

[ ... ]

> +		bytes +=3D frame->bytes;
> +		outq->force_delay =3D delay;
> +		quic_outq_stream_tail(sk, frame, delay);
> +		len =3D 1;
> +		/* Allow FIN-only frame by checking iov_iter_count() after send
> +		 * with do-while.
> +		 */
> +	} while (iov_iter_count(msginfo.msg) > 0);

[Severity: Low]
Is passing delay directly as cork inside the per-frame send loops
intended, or should the loops cork while iov_iter_count() > 0?

On large bulk sends without MSG_MORE, both quic_outq_stream_tail() and
quic_outq_ctrl_tail() invoke the full quic_outq_transmit() pipeline on
every MSS-sized frame even after pacing or CWND blocks transmission,
repeatedly running quic_packet_config() and ktime_get_ns() under
lock_sock(sk).

[ ... ]

> +/* Wait for an incoming QUIC packet. */
> +static int quic_wait_for_packet(struct sock *sk, struct list_head *head,
> +				u32 flags)
> +{
> +	long timeo =3D sock_rcvtimeo(sk, flags & MSG_DONTWAIT);
> +	DEFINE_WAIT(wait);
> +	int err =3D 0;
> +
> +	if (quic_is_listen(sk))
> +		return -ENOTCONN;
> +
> +	for (;;) {
> +		if (!list_empty(head))
> +			break;
> +		prepare_to_wait(sk_sleep(sk), &wait, TASK_INTERRUPTIBLE);

[Severity: Medium]
Will unconditional quic_write_space() calls on every ACK cause a wakeup
storm for threads sleeping in quic_wait_for_packet() and the send wait
loops?

All four wait loops use plain DEFINE_WAIT(wait) (autoremove_wake_function,
which ignores the poll key mask) on sk_sleep(sk) without SOCK_NOSPACE
gating.  Every newly acknowledged TX packet runs quic_outq_data_wfree() ->
quic_write_space() whenever sk_stream_wspace(sk) > 0, waking sleeping
recvmsg() readers and flow-controlled stream waiters on every ACK and
causing repeated lock_sock(sk) contention on full-duplex workloads.

[ ... ]

> +	inq->unread_bytes -=3D bytes;
> +	quic_inq_data_rfree(len, sk); /* Release receive memory accounting. */

[Severity: Medium]
While quic_recvmsg() uncharges quic_frame_size(frame) (frame->bytes +
sizeof(*frame)) here, do the receive enqueue paths in net/quic/inqueue.c
under-schedule __sk_rmem_schedule() by omitting sizeof(*frame)?

net/quic/inqueue.c:quic_inq_stream_recv() {
	...
	if (sk_rmem_alloc_get(sk) + frame->bytes > rcvbuf ||
	    !__sk_rmem_schedule(sk, frame->bytes, false)) {
		QUIC_INC_STATS(net, QUIC_MIB_FRM_RCVBUFDROP);
		return -ENOBUFS;
	}
	...
}

quic_inq_stream_recv(), quic_inq_handshake_recv(), quic_inq_event_recv(),
and quic_inq_dgram_recv() all check sk_rcvbuf and schedule forward memory
using only payload bytes (0 for FIN-only frames), then call
quic_inq_rcharge() which charges quic_frame_size(frame).  This drives
sk->sk_forward_alloc negative (wrapping SK_MEMINFO_FWD_ALLOC to ~4 GiB)
and allows frames to exceed sk_rcvbuf and memory limits by sizeof(*frame).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797120240.gi=
t.lucien.xin@gmail.com?part=3D10
