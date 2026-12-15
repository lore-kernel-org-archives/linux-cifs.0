Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797347116;
	b=TLvLRWKmoWnL9krxHeMBLXUvYHEiCjzXBfMjIrCz8etjUc60VVud6VK/gym1PNwEdLd9
	 4tanS9q1Gl25BDxbTDXuegK1f2bI3UATw7RC/MATFqQo1QhNOveqfOX1WdBcowepDka5j
	 kUhd/usxvAmpP7C6UJ63p/ok9KlT1P8FsO+spPKHouLiLD2oekSnF2UjUe/dbZ1Yy2xyh
	 nmZlF4OBrhDlvKkBZsQyPvBIL0RzI4IiKCjhlm90HznooXF3d/8A1x1LIZKEK89EA9gY/
	 //J7aUcAHScwh1QxdCboYeSrfZVYVrB75Zh60HAHJwfc/RW1L+qfQFiKB/m0SgGQAkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797347116;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=tOcD8XADXlXrU0v7+rYzD8gszeBn2+gVnfDWOBMkoZA=;
	b=gQMfXFyja2++NCLAILK837XmfjkvRfj/y+6UKMgC0sfuDd2EFUzJO8ZjNRskziWcNpxe
	 mTD/pUbwd8I9Sdjz8NlI468K6TzcwGdd2PDxDkdI48KmDoXuBYpg9mFyLQ236/E4H9oDj
	 cvsCAGo1pLDvKCSvroBxSiTnxWclV2xb2+yDJsBtpgBPHoRM54SaHF/PpuyaX/Iptrg67
	 868iM9aBkLtbOR+djtQaHGU4ync963TQmrXPp+XSS728NQZ+5XU+dzqG3EtRS8n/ZN+eN
	 3ism/HuFnofgPAPNCa6MsXTWUBp/sMxLXeZrR7SddJX1iZBngo5ZCHNbKzDlB90HQdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NmzQHo+F;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A091F606A697;
	Tue, 15 Dec 2026 15:05:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NmzQHo+F
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D5A6D1F01567;
	Tue, 15 Dec 2026 15:05:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797347116;
	bh=tOcD8XADXlXrU0v7+rYzD8gszeBn2+gVnfDWOBMkoZA=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=NmzQHo+FysbB77UfEY/DUeDwk9e8ACeXUfqATlf5SeSHI8/oP69vQ79UaB/15/haQ
	 p+CYgleJHYLFZEIv1lvQCZslyXTKIxDO1b62IgbvsBJOfKExIR/98vEkmz57F9hWlD
	 yfFK4TIBxxavWcyV/6p7qH1l/X3YKYVNGEBGob1fMHvRFPcuNEWBLzIuqJJoQSnekT
	 s4+irRl7LOPkaQIxZu5AQWB9cgTR7gLgFUQS+ywneI88zzFL7Ix2+6fI/jbfCoYEbq
	 3FRUzznpva6kfjGY3xFWRDRpqUNWvusVmdUCJ/8U2Vm5G+/DJb6zfFILfIxTBFh0w7
	 v8d6Nz5GRX01g==
Subject: Re: [PATCH net-next 10/15] quic: support sendmsg() and recvmsg()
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
Date: Tue, 15 Dec 2026 15:05:13 +0000
Message-ID: <179734711345.3136.8086115384232246041@kernel.org>
In-Reply-To: <5001703e3cd0f5fbea7970b1aa83e23a89d3e1c3.1797120240.git.lucien.xin@gmail.com>
References: <5001703e3cd0f5fbea7970b1aa83e23a89d3e1c3.1797120240.git.lucien.xin@gmail.com>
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

Thank you for your contribution! Sashiko AI review found 13 potential
issue(s) to consider.

Critical: 0 · High: 2 · Medium: 7 · Low: 4

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] quic: zero-length datagram sends bypass memory accounting in
  quic_sendmsg()
- [High] quic: quic_outq_stream_append() exposes O(M^2) flist walk under
  lock_sock()
- [Medium] In quic_sendmsg(), the handshake (QUIC_HANDSHAKE_INFO) send
  path checks crypto->send_ready for the requested level only once,…
- [Medium] quic_wait_for_send() and quic_wait_for_stream_send() call
  prepare_to_wait(sk_sleep(sk), &wait, TASK_INTERRUPTIBLE) and then…
- [Medium] quic: unconditional quic_write_space() wakes DEFINE_WAIT
  sleepers on every ACK
- [Medium] quic: quic_sendmsg() opens streams before rejecting zero-byte
  non-FIN sends
- [Medium] quic: early -EPIPE in quic_msghdr_parse() triggers SIGPIPE on
  handshakes
- [Medium] quic: signed underflow hangs explicit stream waits in
  quic_wait_for_stream()
- [Medium] net/quic: missing sk_write_space() wakeup in
  quic_frame_reset_stream_process()
- [Low] On each frame-creating send path, quic_sendmsg() reserves
  forward-alloc memory with sk_wmem_schedule(sk, len), where len is…
- [Low] The new UAPI struct quic_stream_info (include/uapi/linux/quic.h)
  has a `__u32 reserved` field.
- [Low] The commit message is the only detailed description of the new
  sendmsg() UAPI; the later Documentation/networking/quic.rst patch has…
- [Low] quic: quic_sendmsg() leaks msg_flags stream flags over
  QUIC_STREAM_INFO

--

quic: support sendmsg() and recvmsg()

This patch implements quic_sendmsg() and quic_recvmsg() for QUIC sockets.
sendmsg() handles handshake (CRYPTO), datagram and stream messages. It
parses the QUIC_HANDSHAKE_INFO and QUIC_STREAM_INFO cmsgs and waits for
stream credit and send buffer space. recvmsg() delivers handshake,
datagram, stream and event frames from the receive list, along with the
matching cmsg or msg_flags.

> sendmsg() returns the number of bytes accepted by kernel or -1 in case of
> an error.

[Severity: Low]
The commit message is the only detailed description of the new sendmsg()
semantics. The quic.rst added later in the series doesn't cover errno or
signal behaviour. Could the following user-visible behaviours be
documented?

- quic_wait_for_stream_send() returns -ENOSPC when the stream's own
  flow-control quota is exhausted. quic_sendmsg() converts it to -EAGAIN
  when no QUIC_STREAM_INFO cmsg was supplied, so the same state produces
  a different errno depending on whether the cmsg is attached.

- quic_sock_send_stream() returns -EINVAL immediately when a stream open
  goes beyond the peer's limit while the app send keys are not ready
  (0-RTT). That is indistinguishable from a malformed stream ID, and
  MSG_QUIC_STREAM_DONTWAIT has no effect there.

- A zero-length handshake send, or a zero-length stream send without
  MSG_QUIC_STREAM_FIN, returns -EMSGSIZE.

- sk_stream_error() is only called when
  !has_hinfo && !(flags & MSG_QUIC_DATAGRAM). On a closed socket,
  handshake and datagram sends return -EPIPE without SIGPIPE, while
  stream sends raise SIGPIPE unless MSG_NOSIGNAL is set.

> diff --git a/net/quic/socket.c b/net/quic/socket.c
> index 439608b0eed44..98ad8b9e942d8 100644
> --- a/net/quic/socket.c
> +++ b/net/quic/socket.c
> @@ -755,15 +755,765 @@ static void quic_unhash(struct sock *sk)

[ ... ]

> +		case QUIC_STREAM_INFO:
> +			quic_copy_common(sinfo, sizeof(*sinfo), CMSG_DATA(cmsg),
> +					 cmsg->cmsg_len - CMSG_LEN(0));
> +			if (sinfo->stream_flags & ~QUIC_MSG_STREAM_FLAGS)
> +				return -EINVAL;
> +			*has_sinfo = true;
> +			break;

[Severity: Low]
The new struct quic_stream_info has a __u32 reserved field, but
quic_msghdr_parse() only validates stream_flags. Should a non-zero
sinfo->reserved be rejected with -EINVAL?

As written, current kernels accept any value there. The field then can't
be given a meaning later without changing behaviour for binaries that
never zeroed it.

[ ... ]

> +/* Wait until send buffer has enough space for sending. */
> +static int quic_wait_for_send(struct sock *sk, long *timeo, int len)
> +{
> +	DEFINE_WAIT(wait);
> +	long vm_wait;
> +	bool wspace;
> +	int err = 0;
> +
> +	for (;;) {
> +		prepare_to_wait(sk_sleep(sk), &wait, TASK_INTERRUPTIBLE);

[Severity: Medium]
All four new wait loops (quic_wait_for_packet(),
quic_wait_for_stream(), quic_wait_for_send() and
quic_wait_for_stream_send()) sleep on sk_sleep(sk) with a plain
DEFINE_WAIT(), so autoremove_wake_function() wakes them for any key.

On every newly acked packet, quic_outq_psent_sack_frames() calls
quic_outq_data_wfree(), which does:

	if (sk_stream_wspace(sk) > 0)
		sk->sk_write_space(sk);

quic_write_space() then calls wake_up_interruptible_sync_poll() with
EPOLLOUT whenever skwq_has_sleeper() is true. Nothing checks
SOCK_NOSPACE, and none of the new loops sets it.

Doesn't this mean a thread sleeping here in quic_recvmsg() on a
full-duplex connection is woken on every ACK, takes lock_sock(), finds
recv_list still empty and goes back to sleep?

A sender blocked on stream or connection flow control in
quic_wait_for_stream_send() is also woken on every ACK, even when
quic_outq_wspace() hasn't changed. The same goes for
quic_wait_for_stream(). With several threads on one socket, that is a
steady stream of wakeups and lock_sock() contention on the ACK path.

TCP only reaches sk_write_space() from tcp_check_space() when
SOCK_NOSPACE is set. __skb_wait_for_more_packets() uses
receiver_wake_function() to ignore wakeups without EPOLLIN.

Would it make sense to set SOCK_NOSPACE before sleeping in the send
waits and gate quic_write_space() on it? And to filter on the poll key
in quic_wait_for_packet()?

[ ... ]

> +		wspace = (len <= sk_stream_wspace(sk));
> +		if (wspace && sk_wmem_schedule(sk, len))
> +			break;

[Severity: Medium]
Is it safe to call sk_wmem_schedule() here, after prepare_to_wait() has
set TASK_INTERRUPTIBLE? It can end up in a memcg charge:

sk_wmem_schedule()
  __sk_mem_schedule()
    __sk_mem_raise_allocated()
      mem_cgroup_sk_charge(sk, amt, gfp_memcg_charge())

gfp_memcg_charge() returns GFP_KERNEL in process context. When the
socket's memcg is over its limit, the charge can enter memcg reclaim or
OOM handling and sleep while the task state is not TASK_RUNNING.

These loops are entered right after an sk_wmem_schedule() failure, which
is when memcg reclaim is most likely. On CONFIG_DEBUG_ATOMIC_SLEEP
kernels, wouldn't this trigger the "do not call blocking ops when
!TASK_RUNNING" warning? It would also reset the task to TASK_RUNNING, so
the following schedule_timeout() returns at once.

quic_wait_for_stream_send() has the same pattern. TCP only checks
sk_stream_memory_free() in its wait condition. sctp_wait_for_sndbuf()
does the same as this code, so the pattern seems to come from SCTP rather
than being safe by design.

[ ... ]

> +		crypto = quic_crypto(sk, level);
> +		if (!crypto->send_ready) {
> +			/* Cannot send until crypto keys are ready. */
> +			err = -EINVAL;
> +			goto err;
> +		}

[Severity: Medium]
quic_sock_send_stream() runs before the !msg_len check below. Take a
zero-length sendmsg() with MSG_QUIC_STREAM_NEW set and
MSG_QUIC_STREAM_FIN clear. It can block in quic_wait_for_stream() and
send STREAMS_BLOCKED. It then goes through quic_stream_get() ->
quic_stream_create().

That allocates and hashes the new stream, and for an explicit ID also
all lower IDs of the same type. It advances next_*_stream_id, counts
the streams against the peer's MAX_STREAMS limit and overwrites
streams->active_stream_id.

The !msg_len check then fails the call with -EMSGSIZE, and none of this
is undone. The stream stays in QUIC_STREAM_SEND_STATE_READY and keeps
its concurrency slot for the life of the connection. For an
automatically assigned ID, the caller is never told which stream was
opened.

The handshake path rejects !msg_len before touching any state. Could
the zero-length check for the stream path be moved above
quic_sock_send_stream()? It only depends on msg_len and
sinfo.stream_flags, and both are known once quic_msghdr_parse()
returns.

[ ... ]

> +		while (iov_iter_count(&msg->msg_iter) > 0) {
> +			if (sk_stream_wspace(sk) < len ||
> +			    !sk_wmem_schedule(sk, len)) {
> +				if (outq->force_delay) {
> +					/* Push buffered data if MSG_MORE was
> +					 * used.
> +					 */
> +					outq->force_delay = 0;
> +					quic_outq_transmit(sk, gfp);
> +				}
> +				err = quic_wait_for_send(sk, &timeo, len);
> +				if (err) {
> +					/* Return error only if nothing sent. */
> +					if (!bytes)
> +						goto err;
> +					goto out;
> +				}
> +			}

[Severity: Medium]
Can the keys for this level be discarded while quic_wait_for_send() has
the socket lock dropped?

send_ready is only checked once, before the loop. While the sender
sleeps, the user does not own the socket, so incoming packets are
processed directly. On the client, a HANDSHAKE_DONE frame leads to:

quic_frame_handshake_done_process()
  quic_outq_space_discard(sk, QUIC_CRYPTO_HANDSHAKE, gfp)
    quic_outq_control_list_purge(sk, level)
    quic_crypto_discard(quic_crypto(sk, level))

A Handshake packet that discards the Initial space does the same for
QUIC_CRYPTO_INITIAL. On the server, a setsockopt() from another thread
that completes the handshake can do it too.

After lock_sock() returns, the loop keeps creating CRYPTO frames at this
level. It advances crypto->send_offset and queues the frames with
quic_outq_ctrl_tail(). However, quic_outq_transmit_ctrl() skips a level
with no send keys:

	if (!quic_crypto(sk, level)->send_ready)
		return;

The purge for this level has already run. Would these frames then stay on
control_list, charged against the send buffer, until quic_outq_free() at
close? sendmsg() would also return a byte count for data that is never
sent.

Should send_ready be rechecked after quic_wait_for_send() returns?

[ ... ]

> +		frame = quic_frame_create(sk, QUIC_FRAME_STREAM, &msginfo, gfp);
> +		if (IS_ERR(frame)) {
> +			if (!bytes) {
> +				err = PTR_ERR(frame);
> +				goto err;
> +			}
> +			goto out;
> +		}
> +		len = frame->bytes;
> +		if (!sk_wmem_schedule(sk, len)) {
> +			iov_iter_revert(msginfo.msg, len);
> +			quic_frame_put(frame);
> +			continue;
> +		}
> +		bytes += frame->bytes;
> +		outq->force_delay = delay;
> +		quic_outq_stream_tail(sk, frame, delay);

[Severity: Low]
The reservation here covers frame->bytes, but
quic_outq_stream_tail()->quic_outq_wcharge() charges
quic_frame_size(frame):

static inline int quic_frame_size(struct quic_frame *frame)
{
	if (!frame->bytes && !frame->stream_fin)
		return 0;
	return frame->bytes + sizeof(*frame);
}

Can sk_forward_alloc go negative by up to sizeof(struct quic_frame) for
each enqueue? That memory would not be counted in the protocol's
memory_allocated or in the memcg.

For a FIN-only send, len is 0. sk_wmem_schedule(sk, 0) reserves nothing,
yet sizeof(struct quic_frame) is still charged.

The handshake path has the same mismatch: it calls
sk_wmem_schedule(sk, frame->bytes) before quic_outq_ctrl_tail(). So does
the datagram path, which schedules msg_len before
quic_outq_dgram_tail().

The deficit appears bounded, since later sk_wmem_schedule() calls restore
it and the uncharge on free is symmetric. Would it still make sense to
schedule quic_frame_size(frame) here instead?

[ ... ]

> @@ -755,15 +755,765 @@ static void quic_unhash(struct sock *sk)
>  	spin_unlock_bh(&head->lock);
>  }
>  
> +static inline void quic_copy_common(void *dst, size_t dlen, const void *src,
> +				    size_t slen)
> +{
> +	size_t len = min_t(size_t, dlen, slen);
> +
> +	if (!len)
> +		return;
> +	memcpy(dst, src, len);
> +}
> +
> +#define QUIC_MSG_STREAM_FLAGS \
> +	(MSG_QUIC_STREAM_NEW | MSG_QUIC_STREAM_FIN | MSG_QUIC_STREAM_UNI | \
> +	 MSG_QUIC_STREAM_DONTWAIT | MSG_QUIC_STREAM_SNDBLOCK)
> +
> +#define QUIC_MSG_FLAGS \
> +	(QUIC_MSG_STREAM_FLAGS | MSG_BATCH | MSG_MORE | MSG_DONTWAIT | \
> +	 MSG_NOSIGNAL | MSG_WAITALL | MSG_QUIC_DATAGRAM | MSG_CMSG_COMPAT | \
> +	 MSG_SPLICE_PAGES)
> +
> +/* Parse control messages for stream or handshake metadata from msghdr. */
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
> +
> +	sinfo->stream_id = -1;
> +	/* Iterate over control messages and parse QUIC-level metadata. */
> +	for_each_cmsghdr(cmsg, msg) {
> +		if (!CMSG_OK(msg, cmsg))
> +			return -EINVAL;
> +
> +		if (cmsg->cmsg_level != SOL_QUIC)
> +			continue;
> +
> +		switch (cmsg->cmsg_type) {
> +		case QUIC_HANDSHAKE_INFO:
> +			quic_copy_common(hinfo, sizeof(*hinfo), CMSG_DATA(cmsg),
> +					 cmsg->cmsg_len - CMSG_LEN(0));
> +			*has_hinfo = true;
> +			break;
> +		case QUIC_STREAM_INFO:
> +			quic_copy_common(sinfo, sizeof(*sinfo), CMSG_DATA(cmsg),
> +					 cmsg->cmsg_len - CMSG_LEN(0));
> +			if (sinfo->stream_flags & ~QUIC_MSG_STREAM_FLAGS)
> +				return -EINVAL;
> +			*has_sinfo = true;
> +			break;
> +		default:
> +			return -EINVAL;
> +		}
> +	}
> +
> +	if (*has_hinfo) /* Handshake metadata present; skip stream handling. */
> +		return 0;
> +
> +	if (!*has_sinfo) /* No stream info; inherit flags from msg_flags. */
> +		sinfo->stream_flags |= (msg->msg_flags & QUIC_MSG_STREAM_FLAGS);
> +
> +	if (msg->msg_flags & MSG_DONTWAIT)
> +		sinfo->stream_flags |= MSG_QUIC_STREAM_DONTWAIT;
> +
> +	if (sinfo->stream_id != -1)
> +		return 0;
> +
> +	/* No explicit stream; use the most recently opened stream. */
> +	streams = quic_streams(sk);
> +	active = streams->active_stream_id;
> +	if (active != -1) {
> +		sinfo->stream_id = active;
> +		return 0;
> +	}
> +	/* No active stream; leave stream_id as -1 so quic_sock_send_stream()
> +	 * resolves it to the next available ID under the lock.
> +	 */
> +	return 0;
> +}
> +
> +/* Returns true if stream_id is within allowed limits or false otherwise.
> + * If MSG_QUIC_STREAM_SNDBLOCK is set, may send a STREAMS_BLOCKED frame.
> + */
> +static bool quic_sock_stream_available(struct sock *sk, s64 stream_id,
> +				       u32 flags, gfp_t gfp)
> +{
> +	struct quic_stream_table *streams = quic_streams(sk);
> +	u8 type, blocked;
> +
> +	if (!quic_stream_id_exceeds(streams, stream_id, true))
> +		return true;
> +
> +	if (!(flags & MSG_QUIC_STREAM_SNDBLOCK))
> +		return false;
> +
> +	blocked = streams->send.bidi_blocked;
> +	type = QUIC_FRAME_STREAMS_BLOCKED_BIDI;
> +	if (stream_id & QUIC_STREAM_TYPE_UNI_MASK) {
> +		blocked = streams->send.uni_blocked;
> +		type = QUIC_FRAME_STREAMS_BLOCKED_UNI;
> +	}
> +
> +	if (!blocked)
> +		quic_outq_transmit_frame(sk, type, NULL, 0, false, gfp);
> +	return false;
> +}
> +
> +/* Wait until the requested send stream becomes available. */
> +static int quic_wait_for_stream(struct sock *sk, struct quic_stream_info *sinfo,
> +				bool auto_id, long *timeo)
> +{
> +	struct quic_stream_table *streams = quic_streams(sk);
> +	DEFINE_WAIT(wait);
> +	int err = 0;
> +
> +	for (;;) {
> +		prepare_to_wait(sk_sleep(sk), &wait, TASK_INTERRUPTIBLE);
> +		if (quic_is_closed(sk)) {
> +			err = -EPIPE;
> +			pr_debug("%s: sk closed\n", __func__);
> +			break;
> +		}
> +		if (sk->sk_err) {
> +			err = sock_error(sk);
> +			pr_debug("%s: sk_err: %d\n", __func__, err);
> +			break;
> +		}
> +		if (signal_pending(current)) {
> +			err = sock_intr_errno(*timeo);
> +			break;
> +		}
> +		if (!*timeo) {
> +			err = -EAGAIN;
> +			break;
> +		}
> +		/* Re-resolve an automatic ID each pass: another thread may
> +		 * advance next_*_stream_id while we sleep, leaving it stale.
> +		 */
> +		if (auto_id) {
> +			sinfo->stream_id = streams->send.next_bidi_stream_id;
> +			if (sinfo->stream_flags & MSG_QUIC_STREAM_UNI)
> +				sinfo->stream_id =
> +					streams->send.next_uni_stream_id;
> +		}
> +		if (quic_sock_stream_available(sk, sinfo->stream_id,

[Severity: Medium]
When auto_id is false, sinfo->stream_id is not re-resolved after
lock_sock(). It goes straight to quic_sock_stream_available() and on to
quic_stream_id_exceeds(), which assumes
stream_id >= next_*_stream_id:

	stream_id -= streams->send.next_bidi_stream_id;
	nstreams = quic_stream_id_to_streams(stream_id);

quic_stream_get() guarantees that, since it only gets there after
quic_stream_find() and quic_stream_id_closed() have both failed. The
call in this loop has no such guarantee.

Suppose this thread waits on an explicit ID. While it sleeps, another
thread opens a higher stream of the same type. That creates our stream
too and moves next_bidi_stream_id past it, so the subtraction goes
negative. quic_stream_id_to_streams() turns, say, -8 into
(u64)-2 + 1, which is close to U64_MAX.

The sum with streams_bidi only wraps back to a small value while enough
of those new streams are still open. Once some have been closed, the
comparison against max_streams_bidi is true.

The loop then keeps reporting the stream as unavailable, and sends
STREAMS_BLOCKED each pass if MSG_QUIC_STREAM_SNDBLOCK is set. With the
default SO_SNDTIMEO it sleeps until a signal, although the stream
already exists or is closed. Since next_*_stream_id only grows, this
never resolves itself.

Should quic_wait_for_stream() break out to the quic_stream_get() retry
once stream_id < next_*_stream_id? Or should quic_stream_id_exceeds()
return false for IDs below next_*_stream_id?

> +					       sinfo->stream_flags, GFP_ATOMIC))
> +			break;
> +
> +		release_sock(sk);
> +		*timeo = schedule_timeout(*timeo);

[Severity: Medium]
quic_wait_for_stream() relies on sk->sk_write_space(sk) to be woken
when a stream slot frees up. For a local bidirectional stream,
quic_stream_put() only decrements streams->send.streams_bidi once both
directions are finished.

Suppose the send side finishes first (FIN or RESET_STREAM acked).
quic_frame_stream_ack() and quic_frame_reset_stream_ack() call
quic_stream_put(), which returns early because the receive side is
still open. They then call sk->sk_write_space(sk), but no slot has been
released at that point.

The slot is released later, when the peer's RESET_STREAM arrives and
quic_frame_reset_stream_process() calls quic_stream_put(..., false).
That decrements streams_bidi and deletes the stream, but this path
never calls sk->sk_write_space(sk).

QUIC_EVENT_STREAM_UPDATE is not subscribed by default, and then
quic_inq_event_recv() doesn't call sk_data_ready() either. Unless
control frames for the stream get purged from the outqueue, nothing
else wakes sk_sleep(sk).

A sender blocked here at the stream concurrency limit is then not woken
when the slot opens. With the default SO_SNDTIMEO it sleeps until a
signal or some unrelated wakeup.

Should quic_frame_reset_stream_process() call sk->sk_write_space(sk)
after quic_stream_put(), as the ACK paths do?

> +		lock_sock(sk);
> +	}
> +	finish_wait(sk_sleep(sk), &wait);
> +	return err;
> +}
> +
> +/* Get the send stream object for the given stream ID.  May wait if the stream
> + * isn't immediately available.
> + */
> +static struct quic_stream *quic_sock_send_stream(struct sock *sk,
> +						 struct quic_stream_info *sinfo)
> +{
> +	bool nonblock = sinfo->stream_flags & MSG_QUIC_STREAM_DONTWAIT;
> +	struct quic_crypto *crypto = quic_crypto(sk, QUIC_CRYPTO_APP);
> +	struct quic_stream_table *streams = quic_streams(sk);
> +	long timeo = sock_sndtimeo(sk, nonblock);
> +	bool auto_id = (sinfo->stream_id == -1);
> +	bool is_serv = quic_is_serv(sk);
> +	struct quic_stream *stream;
> +	gfp_t gfp = GFP_KERNEL;
> +	int err;
> +
> +retry:
> +	if (auto_id) {
> +		sinfo->stream_id = streams->send.next_bidi_stream_id;
> +		if (sinfo->stream_flags & MSG_QUIC_STREAM_UNI)
> +			sinfo->stream_id = streams->send.next_uni_stream_id;
> +	}
> +
> +	stream = quic_stream_get(streams, sinfo->stream_id, sinfo->stream_flags,
> +				 is_serv, true, true, sock_net(sk), gfp);
> +	if (!IS_ERR(stream))
> +		goto out;
> +	if (PTR_ERR(stream) != -EAGAIN)
> +		return stream;
> +
> +	/* App send keys are not ready yet, likely sending 0-RTT data.  Do not
> +	 * wait for stream availability if it's beyond the current limit;
> +	 * return an error immediately instead.
> +	 */
> +	if (!crypto->send_ready)
> +		return ERR_PTR(-EINVAL);
> +
> +	if (!quic_sock_stream_available(sk, sinfo->stream_id,
> +					sinfo->stream_flags, GFP_KERNEL)) {
> +		err = quic_wait_for_stream(sk, sinfo, auto_id, &timeo);
> +		if (err)
> +			return ERR_PTR(err);
> +	}
> +
> +	/* After sleeping, another thread may have consumed the ID we waited on.
> +	 * Re-resolve and retry so the new ID also goes through the availability
> +	 * check.
> +	 */
> +	goto retry;
> +out:
> +	if ((sinfo->stream_flags & MSG_QUIC_STREAM_NEW) &&
> +	    stream->send.state != QUIC_STREAM_SEND_STATE_READY)
> +		return ERR_PTR(-EINVAL);
> +	if (stream->send.state >= QUIC_STREAM_SEND_STATE_SENT)
> +		return ERR_PTR(-EINVAL); /* Closed/finished stream. */
> +	return stream;
> +}
> +
> +/* Wait until send buffer has enough space for sending. */
> +static int quic_wait_for_send(struct sock *sk, long *timeo, int len)
> +{
> +	DEFINE_WAIT(wait);
> +	long vm_wait;
> +	bool wspace;
> +	int err = 0;
> +
> +	for (;;) {
> +		prepare_to_wait(sk_sleep(sk), &wait, TASK_INTERRUPTIBLE);
> +		if (quic_is_closed(sk)) {
> +			err = -EPIPE;
> +			pr_debug("%s: sk closed\n", __func__);
> +			break;
> +		}
> +		if (sk->sk_err) {
> +			err = sock_error(sk);
> +			pr_debug("%s: sk_err: %d\n", __func__, err);
> +			break;
> +		}
> +		if (signal_pending(current)) {
> +			err = sock_intr_errno(*timeo);
> +			break;
> +		}
> +		if (!*timeo) {
> +			err = -EAGAIN;
> +			break;
> +		}
> +		wspace = (len <= sk_stream_wspace(sk));
> +		if (wspace && sk_wmem_schedule(sk, len))
> +			break;
> +
> +		release_sock(sk);
> +		if (wspace) {
> +			/* Memory pressure, not lack of buffer space: no wakeup
> +			 * is coming, so poll with a bounded timeout.
> +			 */
> +			vm_wait = get_random_u32_below(HZ / 5) + 2;
> +			if (vm_wait > *timeo)
> +				vm_wait = *timeo;
> +			vm_wait -= schedule_timeout(vm_wait);
> +			if (*timeo != MAX_SCHEDULE_TIMEOUT)
> +				*timeo -= vm_wait;
> +		} else {
> +			*timeo = schedule_timeout(*timeo);
> +		}
> +		lock_sock(sk);
> +	}
> +	finish_wait(sk_sleep(sk), &wait);
> +	return err;
> +}
> +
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
> +
> +/* Wait until a QUIC stream is writable for sending data. */
> +static int quic_wait_for_stream_send(struct sock *sk,
> +				     struct quic_stream *stream,
> +				     u32 flags, long *timeo, int len)
> +{
> +	struct quic_stream_table *streams = quic_streams(sk);
> +	s64 stream_id = stream->id;
> +	DEFINE_WAIT(wait);
> +	long vm_wait;
> +	bool wspace;
> +	int err = 0;
> +
> +	for (;;) {
> +		prepare_to_wait(sk_sleep(sk), &wait, TASK_INTERRUPTIBLE);
> +		if (quic_is_closed(sk)) {
> +			err = -EPIPE;
> +			pr_debug("%s: sk closed\n", __func__);
> +			break;
> +		}
> +		if (sk->sk_err) {
> +			err = sock_error(sk);
> +			pr_debug("%s: sk_err: %d\n", __func__, err);
> +			break;
> +		}
> +		if (signal_pending(current)) {
> +			err = sock_intr_errno(*timeo);
> +			break;
> +		}
> +		if (!*timeo) {
> +			err = -EAGAIN;
> +			/* Return ENOSPC when the stream's own flow-control
> +			 * quota is exhausted, so apps know switching streams
> +			 * may help.
> +			 */
> +			if (stream->send.bytes + len > stream->send.max_bytes)
> +				err = -ENOSPC;
> +			break;
> +		}
> +		wspace = (len <= quic_outq_wspace(sk, stream));
> +		if (wspace && sk_wmem_schedule(sk, len))
> +			break;
> +
> +		release_sock(sk);
> +		if (wspace) {
> +			/* Buffer space and flow control allow the send, so the
> +			 * block is memory pressure: no wakeup is coming, poll
> +			 * with a bounded timeout.
> +			 */
> +			vm_wait = get_random_u32_below(HZ / 5) + 2;
> +			if (vm_wait > *timeo)
> +				vm_wait = *timeo;
> +			vm_wait -= schedule_timeout(vm_wait);
> +			if (*timeo != MAX_SCHEDULE_TIMEOUT)
> +				*timeo -= vm_wait;
> +		} else {
> +			*timeo = schedule_timeout(*timeo);
> +		}
> +		lock_sock(sk);
> +
> +		/* Re-fetch the stream after sleeping. It may have been closed,
> +		 * reset, or freed while the socket lock was released.
> +		 */
> +		stream = quic_stream_find(streams, stream_id, sock_net(sk));
> +		if (!stream ||
> +		    stream->send.state >= QUIC_STREAM_SEND_STATE_SENT) {
> +			err = -EINVAL;
> +			break;
> +		}
> +	}
> +	finish_wait(sk_sleep(sk), &wait);
> +	return err;
> +}
> +
>  static int quic_sendmsg(struct sock *sk, struct msghdr *msg, size_t msg_len)
>  {
> -	return -EOPNOTSUPP;
> +	bool delay, has_hinfo = false, has_sinfo = false;
> +	struct quic_outqueue *outq = quic_outq(sk);
> +	struct quic_handshake_info hinfo = {};
> +	struct quic_stream_info sinfo = {};
> +	struct quic_msginfo msginfo = {};
> +	int err = 0, bytes = 0, len = 1;
> +	struct quic_crypto *crypto;
> +	struct quic_stream *stream;
> +	u32 flags = msg->msg_flags;
> +	struct quic_frame *frame;
> +	gfp_t gfp = GFP_KERNEL;
> +	long timeo;
> +	u8 level;
> +
> +	lock_sock(sk);
> +	err = quic_msghdr_parse(sk, msg, &hinfo, &sinfo, &has_hinfo,
> +				&has_sinfo);
> +	if (err)
> +		goto err;
> +
> +	timeo = sock_sndtimeo(sk, msg->msg_flags & MSG_DONTWAIT);
> +
> +	delay = !!(flags & MSG_MORE); /* Determine if this is a delayed send. */
> +	if (has_hinfo) { /* Handshake Messages Send Path. */
> +		level = hinfo.crypto_level;
> +		/* Initial, Handshake and App (TLS NewSessionTicket) only. */
> +		if (level >= QUIC_CRYPTO_EARLY) {
> +			err = -EINVAL;
> +			goto err;
> +		}
> +		crypto = quic_crypto(sk, level);
> +		if (!crypto->send_ready) {
> +			/* Cannot send until crypto keys are ready. */
> +			err = -EINVAL;
> +			goto err;
> +		}
> +		if (!msg_len) {
> +			err = -EMSGSIZE;
> +			goto err;
> +		}
> +
> +		/* Prepare the message info used by the frame creator. */
> +		msginfo.level = level;
> +		msginfo.msg = &msg->msg_iter;
> +		/* Send until all data from the message iterator is consumed. */
> +		while (iov_iter_count(&msg->msg_iter) > 0) {
> +			if (sk_stream_wspace(sk) < len ||
> +			    !sk_wmem_schedule(sk, len)) {
> +				if (outq->force_delay) {
> +					/* Push buffered data if MSG_MORE was
> +					 * used.
> +					 */
> +					outq->force_delay = 0;
> +					quic_outq_transmit(sk, gfp);
> +				}
> +				err = quic_wait_for_send(sk, &timeo, len);
> +				if (err) {
> +					/* Return error only if nothing sent. */
> +					if (!bytes)
> +						goto err;
> +					goto out;
> +				}
> +			}
> +			/* Set packet context (overhead, MSS, etc.) before
> +			 * fragmentation.
> +			 */
> +			if (quic_packet_update(sk, level, !bytes)) {
> +				if (!bytes) {
> +					err = -ENETUNREACH;
> +					goto err;
> +				}
> +				goto out;
> +			}
> +			frame = quic_frame_create(sk, QUIC_FRAME_CRYPTO,
> +						  &msginfo, gfp);
> +			if (IS_ERR(frame)) {
> +				if (!bytes) {
> +					/* Return error only if nothing sent. */
> +					err = PTR_ERR(frame);
> +					goto err;
> +				}
> +				goto out;
> +			}
> +			len = frame->bytes;
> +			if (!sk_wmem_schedule(sk, len)) {
> +				/* Memory pressure: roll back the iterator and
> +				 * discard the frame.
> +				 */
> +				iov_iter_revert(msginfo.msg, len);
> +				quic_frame_put(frame);
> +				/* Retry next frame with len = frame->bytes. */
> +				continue;
> +			}
> +			bytes += frame->bytes;
> +			/* Pass the delay flag to outqueue. */
> +			outq->force_delay = delay;
> +			/* Advance crypto offset. */
> +			crypto->send_offset += frame->bytes;
> +			quic_outq_ctrl_tail(sk, frame, delay, gfp);
> +			len = 1; /* Reset minimal len guess for next frame. */
> +		}
> +		goto out;
> +	}
> +
> +	level = quic_is_established(sk) ? QUIC_CRYPTO_APP : QUIC_CRYPTO_EARLY;
> +	if (flags & MSG_QUIC_DATAGRAM) { /* Datagram Messages Send Path. */
> +		if (!outq->max_datagram_frame_size) {
> +			/* Peer doesn't allow datagrams. */
> +			err = -EINVAL;
> +			goto err;
> +		}
> +		if (msg_len > sk->sk_sndbuf) {

[Severity: High]
The handshake path and the stream path without FIN both reject
msg_len == 0, but the datagram path has no such check. With
msg_len == 0, len is 0, so the sk_stream_wspace() and
sk_wmem_schedule() checks pass trivially.

quic_frame_datagram_create() still allocates a struct quic_frame and a
small data buffer. However, frame->bytes and frame->stream_fin are both
0, so quic_frame_size() returns 0:

	if (!frame->bytes && !frame->stream_fin)
		return 0;

quic_outq_dgram_tail() -> quic_outq_wcharge() then ends in
quic_outq_data_wcharge(0, sk). That returns without touching
sk_wmem_alloc, sk_wmem_queued or sk_forward_alloc. The allocations are
not __GFP_ACCOUNT either.

Consider an unprivileged loop of empty MSG_QUIC_DATAGRAM sends with
MSG_MORE, or sends made while quic_outq_transmit_dgram() can't transmit
yet. Each one adds a frame to outq->datagram_list. Nothing bounds this:
not SO_SNDBUF, not the QUIC memory limits, not the memcg. That looks
like a way to exhaust kernel memory.

On the receive side, quic_frame_datagram_process() drops zero-length
datagrams anyway. Should the datagram path reject !msg_len with
-EMSGSIZE like the other paths? Or should these frames at least be
charged sizeof(*frame)?

> +			err = -EMSGSIZE;
> +			goto err;
> +		}
> +		len = msg_len;
> +		if (sk_stream_wspace(sk) < len || !sk_wmem_schedule(sk, len)) {
> +			if (outq->force_delay) {
> +				outq->force_delay = 0;
> +				quic_outq_transmit(sk, gfp);
> +			}
> +			err = quic_wait_for_send(sk, &timeo, len);
> +			if (err)
> +				goto err;
> +		}
> +		if (quic_packet_update(sk, level, true)) {
> +			err = -ENETUNREACH;
> +			goto err;
> +		}
> +		frame = quic_frame_create(sk, QUIC_FRAME_DATAGRAM,
> +					  &msg->msg_iter, gfp);
> +		if (IS_ERR(frame)) {
> +			err = PTR_ERR(frame);
> +			goto err;
> +		}
> +		bytes += frame->bytes;
> +		outq->force_delay = delay;
> +		quic_outq_dgram_tail(sk, frame, delay);
> +		goto out;
> +	}
> +
> +	/* Stream Messages Send Path. */
> +	stream = quic_sock_send_stream(sk, &sinfo);
> +	if (IS_ERR(stream)) {
> +		err = PTR_ERR(stream);
> +		goto err;
> +	}
> +
> +	/* Logic is similar to handshake messages send path. */
> +	msginfo.stream = stream;
> +	msginfo.msg = &msg->msg_iter;
> +	msginfo.flags = sinfo.stream_flags;
> +	flags |= sinfo.stream_flags;

[Severity: Low]
quic_msghdr_parse() takes stream flags from msg->msg_flags only when no
QUIC_STREAM_INFO cmsg is present. quic_sock_send_stream() and
msginfo.flags follow that and use sinfo.stream_flags only.

flags, however, starts out as msg->msg_flags, and sinfo.stream_flags is
ORed into it. Stream bits from msg_flags therefore survive even when
the cmsg is present. flags is then passed to
quic_sock_stream_writable(), which tests MSG_QUIC_STREAM_SNDBLOCK when
calling quic_outq_flow_control().

Suppose a caller passes QUIC_STREAM_INFO with stream_flags == 0 and
MSG_QUIC_STREAM_SNDBLOCK in msg_flags. The stream-open path sends no
STREAMS_BLOCKED, but the send path does emit DATA_BLOCKED and
STREAM_DATA_BLOCKED frames.

The only effect is extra advisory frames. Still, the send path doesn't
follow the flag precedence that the commit message documents.

Could quic_sock_stream_writable() be given sinfo.stream_flags instead?
sk_stream_error() only needs MSG_NOSIGNAL, which flags already carries
from msg_flags.

> +
> +	if (!msg_len) { /* Allow stream FIN without data. */
> +		if (!(sinfo.stream_flags & MSG_QUIC_STREAM_FIN)) {
> +			err = -EMSGSIZE;
> +			goto err;
> +		}
> +		len = 0;
> +	}
> +
> +	do {
> +		if (!quic_sock_stream_writable(sk, stream, flags, len, gfp)) {
> +			if (outq->force_delay) {
> +				outq->force_delay = 0;
> +				quic_outq_transmit(sk, gfp);
> +			}
> +			err = quic_wait_for_stream_send(sk, stream, flags,
> +							&timeo, len);
> +			if (err) {
> +				/* Return -ENOSPC (flow control limit hit) only
> +				 * if stream info cmsg was set; otherwise treat
> +				 * it as -EAGAIN.
> +				 */
> +				if (err == -ENOSPC && !has_sinfo)
> +					err = -EAGAIN;
> +				if (!bytes)
> +					goto err;
> +				goto out;
> +			}
> +		}
> +
> +		if (quic_packet_update(sk, level, !bytes)) {
> +			if (!bytes) {
> +				err = -ENETUNREACH;
> +				goto err;
> +			}
> +			goto out;
> +		}
> +
> +		/* Reuse the last queued frame before committing any data. */
> +		if (!bytes) {
> +			/* Probe appendable size. */
> +			len = quic_outq_stream_append(sk, &msginfo, false);
> +			if (len >= 0) {
> +				if (!sk_wmem_schedule(sk, len))
> +					continue;
> +				len = quic_outq_stream_append(sk, &msginfo,

[Severity: High]
This is the first place quic_outq_stream_append() is reachable from
userspace. Each append with pack == true goes through
quic_frame_stream_append(). That kmallocs a new struct quic_frame_frag
and walks frame->flist from the head to find the tail:

	pos = frame->flist;
	while (pos->next)
		pos = pos->next;
	pos->next = frag;

The last frame in stream_list stays appendable while it is unsent and
not nodelay, for instance under MSG_MORE or while waiting on cwnd or
pacing. During that time a run of 1-byte sends keeps appending to that
one frame.

The frame can grow to packet->mss bytes. On loopback with the default
max_udp_payload_size that is about 65500. That means up to ~65000
fragments and on the order of 2 * 10^9 pointer hops for one frame, all
under lock_sock(). Incoming packets for the socket sit in the backlog
meanwhile. Even at a 1500-byte MTU it is several hundred thousand hops
per frame.

Separately, quic_outq_stream_append() charges only the payload bytes,
via quic_outq_data_wcharge(bytes, sk). The per-fragment kmalloc
overhead is not counted in sk_wmem_queued or the memcg. With 1-byte
writes, that overhead is many times the charged size.

Would it be better to keep a tail pointer for flist, cap the number of
fragments per frame, or copy small appends into an existing buffer?
Should the fragment overhead be included in the charge as well?

> +							      true);
> +				if (len >= 0) { /* Appended. */
> +					bytes += len;
> +					outq->force_delay = delay;
> +					if (!delay)
> +						quic_outq_transmit(sk, gfp);
> +					len = 1;
> +					continue;
> +				}
> +			}
> +		}
> +
> +		frame = quic_frame_create(sk, QUIC_FRAME_STREAM, &msginfo, gfp);
> +		if (IS_ERR(frame)) {
> +			if (!bytes) {
> +				err = PTR_ERR(frame);
> +				goto err;
> +			}
> +			goto out;
> +		}
> +		len = frame->bytes;
> +		if (!sk_wmem_schedule(sk, len)) {
> +			iov_iter_revert(msginfo.msg, len);
> +			quic_frame_put(frame);
> +			continue;
> +		}
> +		bytes += frame->bytes;
> +		outq->force_delay = delay;
> +		quic_outq_stream_tail(sk, frame, delay);
> +		len = 1;
> +		/* Allow FIN-only frame by checking iov_iter_count() after send
> +		 * with do-while.
> +		 */
> +	} while (iov_iter_count(msginfo.msg) > 0);
> +out:
> +	err = bytes; /* Return total bytes sent. */
> +err:
> +	/* Handle error and possibly send SIGPIPE. */
> +	if (err < 0 && !has_hinfo && !(flags & MSG_QUIC_DATAGRAM))
> +		err = sk_stream_error(sk, flags, err);
> +	release_sock(sk);
> +	return err;
> +}
> +
> +/* Wait for an incoming QUIC packet. */
> +static int quic_wait_for_packet(struct sock *sk, struct list_head *head,
> +				u32 flags)
> +{
> +	long timeo = sock_rcvtimeo(sk, flags & MSG_DONTWAIT);
> +	DEFINE_WAIT(wait);
> +	int err = 0;
> +
> +	if (quic_is_listen(sk))
> +		return -ENOTCONN;
> +
> +	for (;;) {
> +		if (!list_empty(head))
> +			break;
> +		prepare_to_wait(sk_sleep(sk), &wait, TASK_INTERRUPTIBLE);
> +		if (quic_is_closed(sk)) {
> +			err = -ENOTCONN;
> +			pr_debug("%s: sk closed\n", __func__);
> +			break;
> +		}
> +		if (sk->sk_err) {
> +			err = sock_error(sk);
> +			pr_debug("%s: sk_err: %d\n", __func__, err);
> +			break;
> +		}
> +		if (signal_pending(current)) {
> +			err = sock_intr_errno(timeo);
> +			break;
> +		}
> +		if (!timeo) {
> +			err = -EAGAIN;
> +			break;
> +		}
> +
> +		release_sock(sk);
> +		timeo = schedule_timeout(timeo);
> +		lock_sock(sk);
> +	}
> +	finish_wait(sk_sleep(sk), &wait);
> +	return err;
>  }
>  
> -static int quic_recvmsg(struct sock *sk, struct msghdr *msg, size_t len,
> +static int quic_recvmsg(struct sock *sk, struct msghdr *msg, size_t msg_len,
>  			int flags)
>  {
> -	return -EOPNOTSUPP;
> +	u32 copy, copied = 0, freed = 0, len = 0, bytes = 0;
> +	struct quic_inqueue *inq = quic_inq(sk);
> +	struct quic_handshake_info hinfo = {};
> +	struct quic_stream_info sinfo = {};
> +	struct quic_stream *stream = NULL;
> +	struct quic_frame *frame, *next;
> +	struct list_head *head;
> +	s64 stream_id = -1;
> +	int err, fin;
> +
> +	if (unlikely(flags & MSG_ERRQUEUE))
> +		return inet_recv_error(sk, msg, msg_len);
> +
> +	lock_sock(sk);
> +
> +	head = &inq->recv_list;
> +
> +	err = quic_wait_for_packet(sk, head, flags);
> +	if (err)
> +		goto out;
> +
> +	/* Iterate over each received frame in the list. */
> +	list_for_each_entry_safe(frame, next, head, list) {
> +		/* Determine how much data to copy: the minimum of the
> +		 * remaining data in the frame and the remaining user buffer
> +		 * space.
> +		 */
> +		copy = min_t(u32, frame->bytes - frame->read_offset,
> +			     msg_len - copied);
> +		if (copy) { /* Copy data from frame to user message iterator. */
> +			copy = copy_to_iter(frame->data + frame->read_offset,
> +					    copy, &msg->msg_iter);
> +			if (!copy) {
> +				if (!copied) {
> +					/* Return err only if nothing copied. */
> +					err = -EFAULT;
> +					goto out;
> +				}
> +				break;
> +			}
> +			copied += copy; /* Accumulate total copied bytes. */
> +		}
> +		fin = frame->stream_fin;
> +		stream = frame->stream;
> +		stream_id = frame->stream_id;
> +		if (frame->event) { /* An Event received. */
> +			msg->msg_flags |= MSG_QUIC_NOTIFICATION;
> +		} else if (frame->level) {
> +			/* Attach handshake info if crypto level present. */
> +			hinfo.crypto_level = frame->level;
> +			put_cmsg(msg, SOL_QUIC, QUIC_HANDSHAKE_INFO,
> +				 sizeof(hinfo), &hinfo);
> +		} else if (frame->dgram) { /* A Datagram Message received. */
> +			msg->msg_flags |= MSG_QUIC_DATAGRAM;
> +		}
> +		if (copy != frame->bytes - frame->read_offset) {
> +			/* Partial copy: update read_offset and exit loop. */
> +			if (!(flags & MSG_PEEK)) {
> +				frame->read_offset += copy;
> +				inq->unread_bytes -= copy;
> +			}
> +			break;
> +		}
> +		if (!(flags & MSG_PEEK)) {
> +			if (stream_id != -1) /* Stream frame. */
> +				freed += frame->bytes;
> +
> +			len += quic_frame_size(frame);
> +			bytes += frame->bytes - frame->read_offset;
> +			list_del(&frame->list);
> +			quic_frame_put(frame);
> +		}
> +		if (stream_id == -1) { /* Non-stream frame. */
> +			msg->msg_flags |= MSG_EOR;
> +			break;
> +		}
> +		if (fin) {
> +			sinfo.stream_flags |= MSG_QUIC_STREAM_FIN;
> +			break;
> +		}
> +
> +		/* Stop if next frame is not part of this stream or no more
> +		 * data to copy.
> +		 */
> +		if (list_entry_is_head(next, head, list) || copied >= msg_len)
> +			break;
> +		if (next->stream_id == -1 || next->stream_id != stream_id)
> +			break;
> +	}
> +
> +	if (stream_id != -1) {
> +		/* Attach stream info if stream data was processed. */
> +		sinfo.stream_id = stream_id;
> +		put_cmsg(msg, SOL_QUIC, QUIC_STREAM_INFO, sizeof(sinfo),
> +			 &sinfo);
> +		if (msg->msg_flags & MSG_CTRUNC)
> +			msg->msg_flags |= sinfo.stream_flags;
> +
> +		/* Update flow control accounting for freed bytes. */
> +		quic_inq_flow_control(sk, stream, freed, GFP_KERNEL);
> +	}
> +
> +	inq->unread_bytes -= bytes;
> +	quic_inq_data_rfree(len, sk); /* Release receive memory accounting. */
> +	err = (int)copied;
> +out:
> +	release_sock(sk);
> +	return err;
>  }
>  
>  /* Wait until a new connection request is available on the listen socket. */

[Severity: Medium]
This check runs before the cmsg loop, so *has_hinfo is still false when
it returns -EPIPE.

The error path in quic_sendmsg() deliberately skips sk_stream_error()
for handshake sends:

	if (err < 0 && !has_hinfo && !(flags & MSG_QUIC_DATAGRAM))
		err = sk_stream_error(sk, flags, err);

Take a QUIC_HANDSHAKE_INFO send without MSG_NOSIGNAL on a socket that
is already closed. It takes this early return with has_hinfo false, so
sk_stream_error() raises SIGPIPE. If the socket instead closes while
the same send sleeps in quic_wait_for_send(), has_hinfo is true and no
signal is sent.

A TLS handshake helper that doesn't ignore SIGPIPE would be killed if
the peer aborts the handshake just before it sends its next flight.

Should the closed/listen check move after the cmsg loop? Or should the
SIGPIPE decision be based on state that is already known before this
return?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/cover.1797120240.git.lucien.xin%40gmail.com
