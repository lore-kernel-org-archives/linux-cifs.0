Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797347119;
	b=Fj0mABNKVNAxWwielYYkd/zzOnqWzg9pSeA4FdIhoGKIfarxX3QjRzw++dGcl7yGldGw
	 DsbCmq9adZbriCzuLcr1KbvO8PisY63k/2Y6sSdyuKPQcTuW7IqCtyR8a8buvS1BQqF6p
	 w+BIJYRA+NmYf013L3d4cg5lIn+oQT+H9/fgvo+gh3C4nh9LBX6Gha3skoFEKW4UDZNrh
	 /tu66F9fH4y5e7ZNXfZdv6Z5HAex8KthEPKL5isDyLyZsuFWCKXTz6J49gOS7NZpywX0q
	 xxSkVnW1f7GlueBgRuHPjoSY7VJxeiL47PjyI7zQ/O+uxdSDM0ELnU1N3okiXHbBO1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797347119;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=AST+Ems0UKnjwfcaycETh4y1iM+49lUIIPbuiHUbFQE=;
	b=4yKaoJmr9cmQNZEcjPGKQHuRH88VYPJwLCRJW4og3umXj6v0+RuL9W60sYlZUkw05U2D
	 X98ZxgAOydJnS8ZtM99TVPVl55d///Qk1uZJyDk96S+u2CZF36AYHzafbauOZM93t6nQP
	 lpcVYD7tkTOoiMBx9I+Y25463ivflentbdgGsccBkES76sHgvQLZz6Yw69pxz5xlXcLbG
	 EUqxW/KOJ6sB/0CMBdr1G3bm2hK7CF1ASFC9Eh6bdIDvLlAfTWfpPQrp+zWBx4tQIK66Z
	 dQ+Aldd5S2WkMYKSheVrTqatWZbPAJsZVY/L0m3oCf4wOMkEczBYnJv9w2aVhL+OwZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rs11g0z1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B45D7606A33C;
	Tue, 15 Dec 2026 15:05:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rs11g0z1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DA9DB1F01567;
	Tue, 15 Dec 2026 15:05:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797347119;
	bh=AST+Ems0UKnjwfcaycETh4y1iM+49lUIIPbuiHUbFQE=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Rs11g0z1lbPVY25EibdMSNtacB9C5GmWjWXQ/Yrhp07jAkF7h2m7LPdijvjo5ls16
	 WYolMNSlxTivW7CuUISVxrjcDq4teVqcLwgWNX8k8WeDgKFWlc1cRswHC0qMynPWKv
	 ybqmOWaX+8rC8Phpf43L/tLmaWUhRfKUiQvtPanUcUTaC0XHDjGSEFSOwDSSgMBgAL
	 Ryyi0wRoohwjha1jSOSl00S2eRsmFqY5M0KXZf+D3B8Zty0n5VGrb5XjbycDU6VYVa
	 j4zndtdX8qfwM5JTCtXDAdhA/2xKV0xdHkyrJStyzYjHuYVEyCrDOkweLYm4g3bcUm
	 Rl37ESWPS+o2w==
Subject: Re: [PATCH net-next 11/15] quic: support socket options related to
 interaction after handshake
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
Date: Tue, 15 Dec 2026 15:05:16 +0000
Message-ID: <179734711641.3136.10114803713824530358@kernel.org>
In-Reply-To: <9b12157442befc6d0aa1c21b225b0c9e901f6f2b.1797120240.git.lucien.xin@gmail.com>
References: <9b12157442befc6d0aa1c21b225b0c9e901f6f2b.1797120240.git.lucien.xin@gmail.com>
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

Thank you for your contribution! Sashiko AI review found 7 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 4 · Low: 2

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] quic_sock_set_connection_id() (net/quic/socket.c) never checks a
  destination `info.active` against an upper bound.
- [Medium] quic: missing negative optlen check in quic_do_getsockopt()
- [Medium] quic: stale path and route cache on
  quic_sock_connection_migrate() error
- [Medium] quic: stale close_phrase not cleared in
  quic_outq_transmit_close()
- [Medium] quic: quic_sock_key_update() allowed when 1-RTT encryption is
  disabled
- [Low] QUIC_SOCKOPT_CONNECTION_ID's getter and setter treat struct
  quic_connection_id_info.prior_to inconsistently.
- [Low] The commit message is the only in-tree description of these
  socket options (Documentation/networking/quic.rst added later in the…

--

quic: support socket options related to interaction after handshake

This patch adds QUIC setsockopt() and getsockopt() handlers that let
applications interact with a connection after the handshake. They cover
event enabling, stream open/reset/stop-sending, connection ID management,
connection close information, connection migration and key updates.

> When enabled, notifications are returned via recvmsg() in msg_iov, with
> MSG_NOTIFICATION set in msg_flags. The first byte indicates the event
> type, matching a quic_event_type value defined in uapi quic.h.

[Severity: Low]
Documentation/networking/quic.rst, added later in the series, only points
to an external draft. That leaves this commit message as the only in-tree
description of these options, and a few parts of it don't match the code.

Should this say MSG_QUIC_NOTIFICATION? The UAPI header has:

include/uapi/linux/quic.h:
	MSG_QUIC_NOTIFICATION		= MSG_MORE,

MSG_NOTIFICATION is the SCTP flag. The earlier "quic: support sendmsg() and
recvmsg()" commit uses the correct name.

>   Delivered when a MAX_STREAMS frame is received.  Useful when
>   using MSG_STREAM_DONTWAIT to open a stream whose ID exceeds the current

The UAPI name is MSG_QUIC_STREAM_DONTWAIT; there is no MSG_STREAM_DONTWAIT.

>   stream_flags: Specifies flags for stream creation. It can be set to:
>
>     MSG_QUIC_STREAM_UNI: Open the next unidirectional stream.
>     MSG_QUIC_STREAM_DONTWAIT: Open the stream without blocking; this
>       allows the request to be processed asynchronously.

Is "processed asynchronously" accurate? In quic_sock_send_stream() the flag
only makes the send timeout zero:

	bool nonblock = sinfo->stream_flags & MSG_QUIC_STREAM_DONTWAIT;
	...
	long timeo = sock_sndtimeo(sk, nonblock);

So quic_wait_for_stream() fails immediately and nothing is queued. The
application has to retry after QUIC_EVENT_STREAM_MAX_STREAM.

Only UNI and DONTWAIT are documented here, but quic_sock_stream_open()
only rejects flags outside QUIC_MSG_STREAM_FLAGS:

	if (sinfo.stream_flags & ~QUIC_MSG_STREAM_FLAGS)
		return -EINVAL;

That mask also includes MSG_QUIC_STREAM_FIN and MSG_QUIC_STREAM_SNDBLOCK.
Are those two meant to be accepted silently on STREAM_OPEN?

>   stream_id: Specifies the ID of the stream to be reset.
>   errcode: An application protocol error code indicating the reason for
>     the stream stop_sending.

This isn't a bug, but the QUIC_SOCKOPT_STREAM_STOP_SENDING description of
stream_id looks copied from the STREAM_RESET section ("to be reset").

> diff --git a/net/quic/socket.c b/net/quic/socket.c
> index 98ad8b9e942d8..04cb60617a0c5 100644
> --- a/net/quic/socket.c
> +++ b/net/quic/socket.c
> @@ -1797,6 +1797,277 @@ static void quic_close(struct sock *sk, long timeout)

[ ... ]

> +static int quic_sock_set_connection_id(struct sock *sk, void *kopt, u32 len)
> +{
> +	struct quic_conn_id_set *id_set = quic_source(sk);
> +	struct quic_connection_id_info info = {};
> +	struct quic_conn_id *active;
> +	u64 number, first, last;
> +	gfp_t gfp = GFP_KERNEL;
> +
> +	if (!quic_is_established(sk))
> +		return -EINVAL;
> +
> +	quic_copy_common(&info, sizeof(info), kopt, len);
> +
> +	if (info.dest) {
> +		id_set = quic_dest(sk);

[Severity: Medium]
quic: quic_sock_key_update() allowed when 1-RTT encryption is disabled

Consequence and blast radius: Localized state-machine bug on an optional negotiated transport parameter (disable_1rtt_encryption) where setsockopt(QUIC_SOCKOPT_KEY_UPDATE) falsely succeeds, derives/installs unused AEAD keys, flips crypto->key_phase, and permanently wedges crypto->key_pending = 1 without performing any wire key update. Does not crash or corrupt memory. Actor, privilege, and threat-model boundary: Unprivileged local user on a QUIC socket where both peers negotiated disable_1rtt_encryption, no security boundary crossed. Likelihood and preconditions: Deterministic whenever QUIC_SOCKOPT_KEY_UPDATE is called on an established, confirmed connection with disable_1rtt_encryption negotiated.

Step-by-step proof:
1. When both endpoints negotiate disable_1rtt_encryption, quic_inq_set_param() (net/quic/inqueue.c:629-630) sets quic_packet(sk)->taglen = 0, while QUIC_CRYPTO_APP secrets remain installed during handshake so crypto->send_ready and crypto->recv_ready are 1.
2. quic_sock_key_update() (net/quic/socket.c:2046-2069) checks quic_is_established(sk), quic_is_confirmed(sk), and async_pending, but never checks whether 1-RTT encryption is enabled (quic_packet(sk)->taglen != 0). Calling it derives new keys via quic_crypto_key_update() and sets crypto->key_pending = 1, crypto->key_derived = 0, and crypto->key_phase = !crypto->key_phase.
3. On TX, quic_packet_app_create() sets hdr->key = 0 and quic_packet_xmit() (net/quic/packet.c:2882-2886) skips both quic_packet_key_update_schedule() and quic_crypto_encrypt() when !quic_packet_taglen(packet), so crypto->key_update_send_time remains 0 and no key phase update is ever sent on the wire.
4. On RX, quic_packet_app_process() (net/quic/packet.c:2054-2058) sets cb->resume = 1 when !taglen, causing quic_crypto_decrypt() (net/quic/crypto.c:736-744) to skip decryption and check time = crypto->key_update_send_time, which is permanently 0. Consequently crypto->key_pending can never clear. Verified not fixed in follow-up patches 12-15.

[ ... ]

> +	if (info.prior_to) {
> +		/* Retire connection IDs up to (but not including) prior_to. */
> +		number = info.prior_to;
> +		last = quic_conn_id_last_number(id_set);
> +		first = quic_conn_id_first_number(id_set);
> +		if (number > last || number <= first ||
> +		    number - first > id_set->max_count ||
> +		    number + id_set->max_count > U32_MAX)
> +			return -EINVAL;
> +	}

[Severity: Low]
Do the getter and the setter agree on what prior_to means?
quic_sock_get_connection_id() returns:

	info.prior_to = quic_conn_id_first_number(id_set);

The QUIC_EVENT_CONNECTION_ID notification built in
quic_frame_retire_conn_id_process() reports the same value.

Here, prior_to == first is rejected by "number <= first", although retiring
IDs below first does nothing. prior_to == 0, which also does nothing, is
accepted.

Suppose an application reads the struct with getsockopt(), changes only
active, and writes it back. It gets -EINVAL once any ID has been retired
(first > 0), but succeeds while first == 0.

The active check below allows an equal value so the call can be retried.
Should prior_to == first be handled the same way?

> +
> +	active = quic_conn_id_active(id_set);
> +	if (info.active) { /* Change active connection ID. */
> +		/* Ensure the new active ID is not below the current one.
> +		 * Allowing equal permits idempotent retry after a
> +		 * partial transmit failure below.
> +		 */
> +		if (info.active < quic_conn_id_number(active))
> +			return -EINVAL;
> +		/* The active ID must not fall in the retirement range;
> +		 * otherwise the transmit loop would free it.
> +		 */
> +		if (info.prior_to && info.active < info.prior_to)
> +			return -EINVAL;
> +		active = quic_conn_id_find(id_set, info.active);
> +		if (!active || quic_conn_id_dead(active))
> +			return -EINVAL;
> +		quic_conn_id_set_active(id_set, active);
> +	}

[Severity: High]
Can info.active point past quic_conn_id_last_number() here? With dest=1,
the only checks are a lower bound, the prior_to range, and that
quic_conn_id_find() returns a live entry.

quic_conn_id_find() walks the whole list. The dest list can hold
out-of-order NEW_CONNECTION_ID entries beyond [first, last], because
quic_frame_new_conn_id_process() only rejects a new seqno when:

	if (seqno - prior + 1 > id_set->max_count) {

max_count defaults to 7, and quic_conn_id_add() leaves count unchanged for
such gap entries. For example, with last == 0 the peer can send seqno 3.
setsockopt(QUIC_SOCKOPT_CONNECTION_ID, {dest=1, active=3}) then succeeds.

The commit message tells applications to infer valid IDs from prior_to and
active_connection_id_limit, so a well-behaved application could also pick
such a number.

After that, quic_conn_id_select_alt() in connid.h assumes active lies
within [first, last]:

	if (id_set->active->number != quic_conn_id_last_number(id_set)) {
		id_set->alt = list_next_entry(id_set->active, list);
		return true;
	}

Entry 3 is the list tail, so list_next_entry() returns
container_of(&id_set->head, ...). That is a fake CID overlapping the
quic_conn_id_set and the quic_sock memory just before it.

A local migration reaches this through:

quic_sock_connection_migrate()
  quic_outq_probe_path_alt()
    quic_conn_id_select_alt(id_set, false)

A peer-initiated migration reaches it through
quic_packet_path_alt_detect(), which calls quic_conn_id_select_alt(dest,
false).

The fake object then becomes the path 1 DCID. In quic_packet_create(), the
short header path does:

	active = quic_conn_id_choose(id_set, packet->path);
	quic_put_data((u8 *)hdr + QUIC_HLEN, active->data, active->len);

Here ->len comes from a byte of the id_set->alt pointer. Would this copy
kernel memory, including the raw id_set->active and id_set->alt pointers,
into the outgoing packet?

The fake pointer is also read by quic_conn_id_token_exists() and
quic_conn_id_number(). It becomes id_set->active through
quic_conn_id_swap_active() once path validation completes.

Should info.active also be rejected when it is above
quic_conn_id_last_number(id_set), the same way prior_to is checked against
last above?

> +
> +	if (!info.prior_to)
> +		return 0;

[ ... ]

> @@ -1843,7 +2263,33 @@ static int quic_setsockopt(struct sock *sk, int level, int optname,
>  int quic_do_getsockopt(struct sock *sk, int optname, sockptr_t optval,
>  		       sockptr_t optlen)
>  {
> -	return -EOPNOTSUPP;
> +	int retval = 0;
> +	u32 len;
> +
> +	if (copy_from_sockptr(&len, optlen, sizeof(len)))
> +		return -EFAULT;
> +
> +	lock_sock(sk);
> +	switch (optname) {
> +	case QUIC_SOCKOPT_EVENT:
> +		retval = quic_sock_get_event(sk, len, optval, optlen);
> +		break;
> +	case QUIC_SOCKOPT_STREAM_OPEN:
> +		retval = quic_sock_stream_open(sk, len, optval, optlen);
> +		break;
> +	case QUIC_SOCKOPT_CONNECTION_ID:
> +		retval = quic_sock_get_connection_id(sk, len, optval, optlen);
> +		break;
> +	case QUIC_SOCKOPT_CONNECTION_CLOSE:
> +		retval = quic_sock_get_connection_close(sk, len, optval,
> +							optlen);
> +		break;
> +	default:
> +		retval = -ENOPROTOOPT;
> +		break;
> +	}
> +	release_sock(sk);
> +	return retval;
>  }
>  EXPORT_SYMBOL_GPL(quic_do_getsockopt);
>  

[Severity: Medium]
quic: missing negative optlen check in quic_do_getsockopt()

Consequence and blast radius: Violates standard Linux getsockopt() ABI by accepting negative *optlen values, reading from and writing up to sizeof(struct) bytes to userspace optval, overwriting *optlen with a positive size, returning 0 instead of -EINVAL, and passing a negative max_optlen with err == 0 to BPF_CGROUP_RUN_PROG_GETSOCKOPT(). Does not cause kernel memory corruption or kernel info leaks because every handler clamps len to the size of a zero-initialized local struct. Actor, privilege, and threat-model boundary: Unprivileged local user calling getsockopt(fd, SOL_QUIC, ...), no kernel security boundary crossed. Likelihood and preconditions: Deterministic whenever userspace passes a negative *optlen.

Step-by-step proof:
1. do_sock_getsockopt() (net/socket.c:2479-2512) reads max_optlen into an int and invokes ops->getsockopt() (sock_common_getsockopt -> quic_getsockopt -> quic_do_getsockopt) without checking *optlen < 0, delegating negative-length validation to the protocol handler (unlike ops->getsockopt_iter).
2. quic_do_getsockopt() (net/quic/socket.c:2267-2270) declares u32 len and copies 4 bytes from optlen without checking if the signed int value is negative, turning a negative *optlen (e.g. -1) into 0xffffffffU.
3. All four handlers added in this patch (quic_sock_get_event, quic_sock_stream_open, quic_sock_get_connection_id, quic_sock_get_connection_close) clamp len via if (len > sizeof(...)) len = sizeof(...), copy data from/to optval, write sizeof(...) back to *optlen, and return 0 instead of -EINVAL (and variable-length handlers added in follow-up patches 12-13 likewise pass len < datalen checks when len is 0xffffffffU). Standard protocol handlers such as sctp_getsockopt() (net/sctp/socket.c:8206-8210) read int len and reject len < 0 with -EINVAL. Verified not fixed in follow-up patches 12-15.

[ ... ]

> @@ -1797,6 +1797,277 @@ static void quic_close(struct sock *sk, long timeout)
>  	sk_common_release(sk);
>  }
>  
> +static int quic_sock_set_event(struct sock *sk, void *kopt, u32 len)
> +{
> +	struct quic_inqueue *inq = quic_inq(sk);
> +	struct quic_event_option e = {};
> +
> +	quic_copy_common(&e, sizeof(e), kopt, len);
> +
> +	if (!e.type || e.type >= QUIC_EVENT_MAX)
> +		return -EINVAL;
> +
> +	if (e.on) { /* Enable event by setting its bit. */
> +		inq->events |= BIT(e.type);
> +		return 0;
> +	}
> +	inq->events &= ~BIT(e.type); /* Disable by clearing its bit. */
> +	return 0;
> +}
> +
> +static int quic_sock_stream_reset(struct sock *sk, void *kopt, u32 len)
> +{
> +	struct quic_stream_table *streams = quic_streams(sk);
> +	struct quic_errinfo info = {};
> +	struct quic_stream *stream;
> +	gfp_t gfp = GFP_KERNEL;
> +	int err;
> +
> +	if (!quic_is_established(sk))
> +		return -EINVAL;
> +
> +	quic_copy_common(&info, sizeof(info), kopt, len);
> +
> +	stream = quic_stream_get(streams, info.stream_id, 0, quic_is_serv(sk),
> +				 true, true, sock_net(sk), gfp);
> +	if (IS_ERR(stream))
> +		return PTR_ERR(stream);
> +
> +	/* rfc9000#section-3.1:
> +	 *
> +	 * From any state that is one of "Ready", "Send", or "Data Sent", an
> +	 * application can signal that it wishes to abandon transmission of
> +	 * stream data.  The endpoint sends a RESET_STREAM frame, which causes
> +	 * the stream to enter the "Reset Sent" state.
> +	 */
> +	if (stream->send.state >= QUIC_STREAM_SEND_STATE_RECVD)
> +		return -EINVAL;
> +
> +	err = quic_outq_transmit_reset_stream(sk, stream, &info, false, gfp);
> +	if (err)
> +		return err;
> +
> +	sk->sk_write_space(sk);
> +	return 0;
> +}
> +
> +static int quic_sock_stream_stop_sending(struct sock *sk, void *kopt, u32 len)
> +{
> +	struct quic_stream_table *streams = quic_streams(sk);
> +	struct quic_errinfo info = {};
> +	struct quic_stream *stream;
> +	gfp_t gfp = GFP_KERNEL;
> +
> +	if (!quic_is_established(sk))
> +		return -EINVAL;
> +
> +	quic_copy_common(&info, sizeof(info), kopt, len);
> +
> +	stream = quic_stream_get(streams, info.stream_id, 0, quic_is_serv(sk),
> +				 false, false, sock_net(sk), gfp);
> +	if (IS_ERR(stream))
> +		return PTR_ERR(stream);
> +
> +	/* rfc9000#section-3.3:
> +	 *
> +	 * A receiver MAY send a STOP_SENDING frame in any state where it has
> +	 * not received a RESET_STREAM frame -- that is, states other than
> +	 * "Reset Recvd" or "Reset Read".  However, there is little value in
> +	 * sending a STOP_SENDING frame in the "Data Recvd" state, as all
> +	 * stream data has been received.
> +	 */
> +	if (stream->recv.state >= QUIC_STREAM_RECV_STATE_RECVD)
> +		return -EINVAL;
> +
> +	/* A STOP_SENDING frame is already in flight; the kernel handles
> +	 * retransmission, so tell userspace the operation is in progress.
> +	 */
> +	if (stream->recv.stop_sent)
> +		return -EALREADY;
> +
> +	return quic_outq_transmit_frame(sk, QUIC_FRAME_STOP_SENDING, &info, 0,
> +					false, gfp);
> +}
> +
> +static int quic_sock_set_connection_id(struct sock *sk, void *kopt, u32 len)
> +{
> +	struct quic_conn_id_set *id_set = quic_source(sk);
> +	struct quic_connection_id_info info = {};
> +	struct quic_conn_id *active;
> +	u64 number, first, last;
> +	gfp_t gfp = GFP_KERNEL;
> +
> +	if (!quic_is_established(sk))
> +		return -EINVAL;
> +
> +	quic_copy_common(&info, sizeof(info), kopt, len);
> +
> +	if (info.dest) {
> +		id_set = quic_dest(sk);
> +		/* The alternative connection ID is reserved for the migration
> +		 * path.  Until the migration completes and this path becomes
> +		 * active, no modifications should be made to the destination
> +		 * connection ID set until then.
> +		 */
> +		if (id_set->alt)
> +			return -EAGAIN;
> +	}
> +
> +	if (info.prior_to) {
> +		/* Retire connection IDs up to (but not including) prior_to. */
> +		number = info.prior_to;
> +		last = quic_conn_id_last_number(id_set);
> +		first = quic_conn_id_first_number(id_set);
> +		if (number > last || number <= first ||
> +		    number - first > id_set->max_count ||
> +		    number + id_set->max_count > U32_MAX)
> +			return -EINVAL;
> +	}
> +
> +	active = quic_conn_id_active(id_set);
> +	if (info.active) { /* Change active connection ID. */
> +		/* Ensure the new active ID is not below the current one.
> +		 * Allowing equal permits idempotent retry after a
> +		 * partial transmit failure below.
> +		 */
> +		if (info.active < quic_conn_id_number(active))
> +			return -EINVAL;
> +		/* The active ID must not fall in the retirement range;
> +		 * otherwise the transmit loop would free it.
> +		 */
> +		if (info.prior_to && info.active < info.prior_to)
> +			return -EINVAL;
> +		active = quic_conn_id_find(id_set, info.active);
> +		if (!active || quic_conn_id_dead(active))
> +			return -EINVAL;
> +		quic_conn_id_set_active(id_set, active);
> +	}
> +
> +	if (!info.prior_to)
> +		return 0;
> +
> +	/* Retire source conn IDs via NEW_CONNECTION_ID frames. */
> +	if (!info.dest)
> +		return quic_outq_transmit_new_conn_id(sk, number, 0, false,
> +						      gfp);
> +
> +	/* Retire destination conn IDs via RETIRE_CONNECTION_ID frames. */
> +	return quic_outq_transmit_retire_conn_id(sk, number, 0, false, gfp);
> +}
> +
> +static int quic_sock_set_connection_close(struct sock *sk, void *kopt, u32 len)
> +{
> +	struct quic_outqueue *outq = quic_outq(sk);
> +	struct quic_connection_close c = {};
> +	u8 *data = NULL;
> +
> +	if (quic_is_closed(sk) || quic_is_listen(sk))
> +		return -EINVAL;
> +
> +	quic_copy_common(&c, sizeof(c) - 1, kopt, len);
> +
> +	if (strlen(c.phrase)) {
> +		data = kmemdup(c.phrase, strlen(c.phrase) + 1, GFP_KERNEL);
> +		if (!data)
> +			return -ENOMEM;
> +	}
> +
> +	kfree(outq->close_phrase);

[Severity: Medium]
quic: stale close_phrase not cleared in quic_outq_transmit_close()

Consequence and blast radius: Localized protocol and socket-state inconsistency bug where a pre-configured application close phrase is mistakenly transmitted in a kernel-generated transport CONNECTION_CLOSE frame and returned alongside the transport close_errcode and close_frame in getsockopt(QUIC_SOCKOPT_CONNECTION_CLOSE), contradicting the empty phrase in the QUIC_EVENT_CONNECTION_CLOSE notification. No memory leak or UAF occurs because quic_outq_free() frees outq->close_phrase on teardown. Actor, privilege, and threat-model boundary: Unprivileged local application setting QUIC_SOCKOPT_CONNECTION_CLOSE on a live connection that subsequently encounters a transport error; no security boundary crossed. Likelihood and preconditions: Deterministic whenever an application pre-sets a close phrase via QUIC_SOCKOPT_CONNECTION_CLOSE and a transport error triggers quic_outq_transmit_close() before close().

Step-by-step proof:
1. Before this patch, outq->close_phrase could only be set by quic_frame_connection_close_process() (net/quic/frame.c:2017), which immediately transitions the socket to QUIC_SS_CLOSED. This patch adds quic_sock_set_connection_close() (net/quic/socket.c:1958-1980), allowing applications to populate outq->close_phrase while the socket is live (ESTABLISHING or ESTABLISHED). (Note also that net/quic/outqueue.c did not exist at Baseline SHA.)
2. When a transport error occurs on that live socket (e.g. net/quic/packet.c:1420), quic_outq_transmit_close() (net/quic/outqueue.c:647-664) emits QUIC_EVENT_CONNECTION_CLOSE with an empty phrase and overwrites outq->close_errcode and outq->close_frame, but fails to call kfree(outq->close_phrase); outq->close_phrase = NULL (unlike quic_packet_local_close() at net/quic/packet.c:1116-1117).
3. quic_outq_transmit_close() then sends QUIC_FRAME_CONNECTION_CLOSE via quic_frame_connection_close_create() (net/quic/frame.c:851-865), which only suppresses outq->close_phrase when close_errcode == QUIC_TRANSPORT_ERROR_APPLICATION. For all other transport error codes, the stale application phrase is encoded on the wire.
4. Subsequent getsockopt(QUIC_SOCKOPT_CONNECTION_CLOSE) calls via quic_sock_get_connection_close() (net/quic/socket.c:2241-2242) also copy the stale application phrase alongside the transport error code and frame type. Verified not fixed in follow-up patches 12-15.

> +	outq->close_phrase = data;
> +	outq->close_errcode = c.errcode;
> +	outq->close_frame = 0;
> +	return 0;
> +}
> +
> +static int quic_sock_connection_migrate(struct sock *sk, struct sockaddr *addr,
> +					u32 addr_len)
> +{
> +	struct quic_path_group *paths = quic_paths(sk);
> +	union quic_addr a;
> +	int err;
> +
> +	err = quic_get_user_addr(sk, &a, addr, addr_len, true, false);
> +	if (err)
> +		return err;
> +	if (!a.v4.sin_port)
> +		return -EINVAL;
> +	/* Reject if connection is closed or address matches the current path's
> +	 * source.
> +	 */
> +	if (quic_is_closed(sk) || quic_is_listen(sk))
> +		return -EPIPE;
> +	if (quic_cmp_sk_addr(sk, quic_path_saddr(paths, 0), &a))
> +		return -EINVAL;
> +	if (paths->disable_saddr_alt)
> +		return -EINVAL;
> +
> +	if (quic_is_establishing(sk)) {
> +		/* Allows setting a preferred address before the handshake
> +		 * completes. The address may use a different address family
> +		 * (e.g., IPv4 vs IPv6).
> +		 */
> +		if (!quic_is_serv(sk))
> +			return -EINVAL;
> +		paths->pref_addr = 1;
> +		quic_path_set_saddr(paths, 1, &a);
> +		return 0;
> +	}
> +
> +	/* Migration requires matching address family. */
> +	if (a.sa.sa_family != quic_path_saddr(paths, 0)->sa.sa_family)
> +		return -EINVAL;
> +	/* Reject if migration in progress or preferred address active. */
> +	if (!quic_path_alt_state(paths, QUIC_PATH_ALT_NONE) || paths->pref_addr)
> +		return -EAGAIN;
> +
> +	/* Setup the source address on path 1 and bind to it. */
> +	quic_path_set_saddr(paths, 1, &a);
> +	err = quic_path_bind(sk, paths, 1);
> +	if (err) {
> +		memset(quic_path_saddr(paths, 1), 0, sizeof(a));
> +		return err;
> +	}
> +	/* Set path 1 destination addr same as path 0 and configure routing. */
> +	quic_path_set_daddr(paths, 1, quic_path_daddr(paths, 0));
> +	if (quic_packet_config(sk, QUIC_CRYPTO_APP, 1)) {
> +		err = -EINVAL;
> +		goto err;
> +	}
> +	/* Start connection migration using new path. */
> +	err = quic_outq_probe_path_alt(sk, false, GFP_KERNEL);
> +	if (err)
> +		goto err;
> +	return 0;
> +err:
> +	quic_path_unbind(sk, paths, 1); /* Cleanup path 1 on failure. */
> +	return err;
> +}
> +
> +static int quic_sock_key_update(struct sock *sk, void *kopt, u32 optlen)
> +{
> +	struct quic_crypto *crypto = quic_crypto(sk, QUIC_CRYPTO_APP);
> +	int err;
> +
> +	if (!quic_is_established(sk))
> +		return -EPIPE;
> +	/* rfc9001#section-6.1: no key update before handshake confirmation. */
> +	if (!quic_is_confirmed(sk))
> +		return -EAGAIN;
> +
> +	/* Cannot re-install key while async crypto is in progress. */
> +	if (unlikely(atomic_read(&crypto->async_pending[!crypto->key_phase])))
> +		return -EBUSY;
> +
> +	err = quic_crypto_key_update(crypto);
> +	if (err)
> +		return err;
> +
> +	crypto->key_pending = 1;
> +	crypto->key_derived = 0;
> +	crypto->key_phase = !crypto->key_phase;
> +	return 0;
> +}
> +
>  /**
>   * quic_do_setsockopt - set a QUIC socket option
>   * @sk: socket to configure

[Severity: Medium]
quic: stale path and route cache on quic_sock_connection_migrate() error

Consequence and blast radius: Partial error-path state cleanup that leaves packet->path == 1, sk->sk_dst_cache, and paths->fl pointing to a failed and unbound migration address, causing a subsequent migration attempt with a different source address to bypass route validation and transmit PATH_CHALLENGE packets with the stale route and unbound source IP/port. Does not crash or corrupt memory. Actor, privilege, and threat-model boundary: Unprivileged local user invoking setsockopt(QUIC_SOCKOPT_CONNECTION_MIGRATION), no security boundary crossed. Likelihood and preconditions: Requires quic_outq_probe_path_alt() to fail (e.g. -ENOMEM allocating RETIRE_CONNECTION_ID) followed by retrying migration with a different address before any path-0 packet resets packet->path.

Step-by-step proof:
1. quic_sock_connection_migrate() (net/quic/socket.c:1992-2037) requires a non-zero port, binds path 1 to source address A1 via quic_path_bind() (the non-zero port branch in net/quic/path.c:176-208 does not call __sk_dst_reset(sk)), sets path 1 daddr, and calls quic_packet_config(sk, QUIC_CRYPTO_APP, 1).
2. quic_packet_config() (net/quic/packet.c:2745-2752) updates packet->path from 0 to 1, calls __sk_dst_reset(sk), and calls quic_packet_route(sk), which stores A1 in paths->fl and caches A1's dst_entry in sk->sk_dst_cache.
3. If quic_outq_probe_path_alt(sk, false, GFP_KERNEL) then fails, execution jumps to err: (net/quic/socket.c:2041-2043), which calls quic_path_unbind(sk, paths, 1). quic_path_unbind() (net/quic/path.c:304-311) releases the UDP socket and zeroes path[1] addresses, but does not reset packet->path or call __sk_dst_reset(sk). (Similarly, if quic_packet_config() itself fails in quic_packet_route(), packet->path remains 1 pointing to the unbound/zeroed path 1.)
4. If userspace retries QUIC_SOCKOPT_CONNECTION_MIGRATION with a new source address A2 before any path-0 packet changes packet->path, quic_packet_config(sk, QUIC_CRYPTO_APP, 1) sees packet->path == 1 and skips __sk_dst_reset(sk). quic_v4_flow_route() (net/quic/family.c:56-57) and quic_v6_flow_route() (net/quic/family.c:95-96) immediately return 1 on the cached dst without routing A2 or updating paths->fl, so even an unroutable A2 passes validation and quic_packet_flush() transmits PATH_CHALLENGE via quic_lower_xmit() using the stale sk_dst_cache and paths->fl from A1. Verified not fixed in follow-up patches 12-15.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/cover.1797120240.git.lucien.xin%40gmail.com
