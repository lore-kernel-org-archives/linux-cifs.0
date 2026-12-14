Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797206793;
	b=xlnaCYwKb7aKASswmlBuArN/AHsUiHmeoGb4b3Ds1q17dx0NgoMDHNBQssYryNExR/ON
	 PgGVUGspwYI55sf9eQabAGEaPEb0lUdGH/oCWq5x8WjfczofDW5BRYrs2ok6RA5Gn9DEU
	 Cco8g83Za3a1Mqj4PbHsVYQKuKWfdzL2xrRZU/1MXJeArZSfL7Wfj+DvCgfHJUyK0dTSV
	 THC+2+A0KNfe0j2su/+h9XWgUf4kmUihL0bD2fBDUlVG7Gmeup8P2haineCyMCiz+ltaB
	 fuiHZ3jWSeLJY62O5KwgaCNvNRMPEfELEl+hxho5DJvNfGTyKaN1BUhWcGPmbAZDiAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797206793;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=2U74QWVhsnuG0n7uGnVpAP4A/rpIIf/Fo2JnvXl5jro=;
	b=OXzYJ6MddxHDZGCTTamRB+Hvp/gotboG7kovevUrAz5MWZSrahi3p/i5xPhWLYV3tMfL
	 KZ/1910vZTwF3KLNbVgsb8BaWMCNsaeVrencx4JIhOf4vMTNYZj5ENIeL3T8vjyrGqmht
	 XwgRkUaRCOYbq4DMqoxwNVUsZnCF83JPg4wE+mNeZ2/sLv/MomhQ9uu2RyzQ1cwmJiPn+
	 fAy9jMLeWHAzeNwtJQoCOdS7Tr2Tb5+eReUbQXx8ZTjx9o7gzZjMCzYqaCtgjE49qx+Kf
	 BCujSTUnQ7xQIIi7afFEERsfsmiW545BOOfkl9b3aSZU0PLTlgerj5LCjzkbqz72TUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I2ckGBad;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 627BE606A329
	for <linux-cifs@vger.kernel.org>; Mon, 14 Dec 2026 00:06:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I2ckGBad
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1E1DE1F00936;
	Mon, 14 Dec 2026 00:06:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797206793;
	bh=2U74QWVhsnuG0n7uGnVpAP4A/rpIIf/Fo2JnvXl5jro=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=I2ckGBade/p2uGDDJros/8b/5hpxlpjDqIe8XzLNukd2pgyI9qHI6hIlTnI2+tX/5
	 09SKmEi04wLSn88mZrNPR86uPXd3yyHj7aaar5MXDCtL6iJSb7rDOPQwfEJMn1XQCz
	 7uJRKWVpW0uicvsdOrMTySL5q95U9eNTjoFz9twBUnq8+DF6sbzWn8gxnnc8QArBjn
	 O8q+y4Uj579PSRpVZ1rhw87a9DVoPP3VAkuSxIDdAvqeU8a+sA1OntDUsQ1FSVx0h8
	 8vEPobOvb7S3LtWVcH6wR/t41USzlawV0XcqibsX79C9iDKuR9E0vRxWK5RKbnfXwt
	 n0kZkYhX2NNzQ==
Message-ID: <sashiko-outbox-267471@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next 08/15] quic: implement packet processing
 functions
Reply-To: sashiko-reviews@lists.linux.dev
To: "Xin Long" <lucien.xin@gmail.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <2f69afb5c539cbc27c04bbe76a11cb09af674901.1797120240.git.lucien.xin@gmail.com>
References: <cover.1797120240.git.lucien.xin@gmail.com>
 <2f69afb5c539cbc27c04bbe76a11cb09af674901.1797120240.git.lucien.xin@gmail.com>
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
Date: Mon, 14 Dec 2026 00:06:30 +0000

Thank you for your contribution! Sashiko AI review found 15 potential
issues to consider:
- [Critical] quic: u16 truncation on IPv6 jumbograms causes softirq
  infinite loop
- [High] quic: stale cb->sync across coalesced packets causes
  sleep-in-atomic
- [High] quic: unauthenticated version change corrupts state before
  decryption
- [High] quic: missing ack-every-N-packets threshold delays 1-RTT ACKs
- [High] quic: packet-number gap fails to trigger immediate ACK
- [Medium] quic: missing closed-socket checks after frame processing in
  RX path
- [Medium] quic: quic_packet_retry_process() accepts zero-length Retry
  tokens
- [Medium] quic: 0-RTT errors fail to send CONNECTION_CLOSE via
  QUIC_CRYPTO_EARLY
- [Medium] quic: quic_packet_handshake_process() unconditionally resets
  QUIC_TIMER_PATH
- [Medium] quic: quic_packet_app_process() skips path detection on
  out-of-order packets
- [Medium] quic: stale cb->path after path swap sends ACK on old path
- [Medium] quic: stale cb->crypto_err breaks trailing cleartext 1-RTT
  coalesced packet
- [Medium] quic: quic_packet_retry_process() leaves quic_token()
  overwritten on error
- [Medium] quic: RCU race publishing paths->retry and paths->retry_dcid
- [Medium] quic: deferred quic_timer_sack_handler() race closes active
  connections
--

commit 961144d88fc671cd8fee1f0258c63c9e8f2c8adc
Author: Xin Long <lucien.xin@gmail.com>

quic: implement packet processing functions

This patch implements long-header handshake and short-header 1-RTT packet
processing in net/quic/packet.c, adds the SACK/idle timer handler in
net/quic/timer.c, and wires up async RX decryption deferral, stream reset
purging, ECN extraction, and Retry token timeout scaling.

> diff --git a/net/quic/packet.c b/net/quic/packet.c
> index b9a553fa0af7a..6102dddbaecac 100644
> --- a/net/quic/packet.c
> +++ b/net/quic/packet.c

[ ... ]

> +static int quic_packet_retry_process(struct sock *sk, struct sk_buff *sk=
b)
> +{

[ ... ]

> +	hlen =3D QUIC_LONG_HLEN(&packet->dcid, &packet->scid);
> +	len =3D skb->len - hlen;
> +	if (len < QUIC_TAG_LEN ||
> +	    len - QUIC_TAG_LEN > QUIC_TOKEN_MAX_LEN) {
> +		err =3D -EINVAL;
> +		goto err;
> +	}

[Severity: Medium]
Should the length check reject len <=3D QUIC_TAG_LEN rather than
len < QUIC_TAG_LEN?

RFC 9000 section 17.2.5.2 requires clients to discard Retry packets with a
zero-length Retry Token.  With len =3D=3D QUIC_TAG_LEN, quic_data_dup() is
called with length 0, freeing any cached token, switching Initial keys and
active DCID, latching paths->retry =3D 1 (so any later valid Retry is
discarded), and retransmitting Initial with an empty token.

[ ... ]

> +	/* Save the Retry token into quic_token(). */
> +	err =3D quic_data_dup(quic_token(sk), p, len - QUIC_TAG_LEN, gfp);
> +	if (err)
> +		goto err;
> +	/* Update crypto keys with new DCID (like version negotiation). */
> +	err =3D quic_packet_version_change(sk, &packet->scid, version);
> +	if (err)
> +		goto err;

[Severity: Medium]
Does a failure in quic_packet_version_change() leave quic_token(sk)
overwritten with the new Retry token?

If quic_packet_version_change() fails (for example, with -EBUSY while async
Initial crypto is pending), the error path drops the skb without restoring
quic_token(sk).  Later Initial retransmissions in
quic_packet_handshake_create() will then send the new Retry token while
still using the original DCID and Initial keys.  Calling
quic_packet_version_change() before quic_data_dup() would avoid partial
state updates.

[ ... ]

> +	paths->retry =3D 1;
> +	paths->retry_dcid =3D *active;

[Severity: Medium]
Can setting paths->retry =3D 1 before writing paths->retry_dcid race with
lockless RCU readers in quic_sock_lookup()?

CPU0 (process, lock_sock)         CPU1 (softirq, rcu_read_lock)
quic_packet_retry_process()
  paths->retry =3D 1;
                                  quic_sock_lookup()
                                    odcid =3D quic_path_orig_dcid(paths)
                                    read_seqcount_begin(&paths->path_seq)
                                    quic_conn_id_cmp(odcid, dcid)
                                      <-- reads torn/uninit retry_dcid
  paths->retry_dcid =3D *active;

Because quic_connect() hashes the client socket before the Retry arrives,
quic_sock_lookup() reads paths->retry outside paths->path_seq and compares
retry_dcid without write_seqcount_begin()/end() or a release barrier,
causing transient lookup mismatches.  In addition, paths->retry is a 1-bit
bitfield sharing a byte in struct quic_path_group with fields mutated under
the socket lock (including the newly added serv_scid), creating a data race
with RCU readers.

[ ... ]

> +static int quic_packet_process_error(struct sock *sk, struct sk_buff *sk=
b,
> +				     int err)
> +{

[ ... ]

> +send:
> +	quic_outq_transmit_close(sk, cb->errframe, cb->errcode, cb->level);
> +	kfree_skb(skb);
> +	return err;
> +}

[Severity: Medium]
When a 0-RTT packet triggers a transport error, does passing cb->level
(QUIC_CRYPTO_EARLY) to quic_outq_transmit_close() prevent the
CONNECTION_CLOSE frame from ever being transmitted?

quic_packet_handshake_header_process() sets
packet->level =3D QUIC_CRYPTO_EARLY for 0-RTT packets, which is copied into
cb->level.  However, quic_outq_transmit() only drains control frames for
QUIC_CRYPTO_INITIAL, QUIC_CRYPTO_HANDSHAKE, and QUIC_CRYPTO_APP, so a
CONNECTION_CLOSE queued at QUIC_CRYPTO_EARLY is never sent before the
socket transitions to QUIC_SS_CLOSED, leaving the peer waiting until idle
timeout.  Mapping QUIC_CRYPTO_EARLY to a valid server transmit level (per
RFC 9000 section 10.2.3) would ensure the close is sent.

[ ... ]

> +static int quic_packet_handshake_header_process(struct sock *sk,
> +						struct sk_buff *skb, gfp_t gfp)
> +{

[ ... ]

> +	if (version !=3D packet->version) {
> +		/* Version negotiation is already complete on this non-listen
> +		 * socket; skip the packet if the negotiated version is
> +		 * unsupported.
> +		 */
> +		if (type !=3D QUIC_PACKET_INITIAL ||
> +		    !quic_packet_compatible_versions(version))
> +			return -EINVAL;
> +		if (quic_packet_deferred_schedule(skb))
> +			return -EINPROGRESS;
> +		/* Update crypto keys for the new negotiated version. */
> +		err =3D quic_packet_version_change(sk, quic_path_orig_dcid(paths),
> +						 version);
> +		if (err)
> +			return err;
> +	}

[Severity: High]
Can a single unauthenticated forged Initial packet permanently corrupt
packet->version and the Initial crypto keys here?

quic_packet_version_change() overwrites packet->version and both Initial
TX/RX keys before quic_crypto_decrypt() authenticates the packet, and
decryption failure in quic_packet_handshake_process() skips the packet
without rolling back.  Once the peer moves on to Handshake packets, every
legitimate Handshake packet is rejected because version !=3D packet->version
and type !=3D QUIC_PACKET_INITIAL, and outgoing packets and subsequent key
derivations also use the corrupted packet->version, breaking connection
establishment.

[ ... ]

> +	/* Read Payload Length. */
> +	if (!quic_get_var(&p, &len, &length) || length > (u64)len)
> +		return -EINVAL;
> +	cb->length =3D (u16)length;
> +	cb->number_offset =3D (u16)(p - skb->data);
> +	return 0;
> +}

[Severity: Critical]
Can cb->length and cb->number_offset truncate to zero on an IPv6 UDP
jumbogram and cause an infinite loop in softirq context?

udpv6_rcv() delivers IPv6 jumbograms with skb->len > U16_MAX to
quic_udp_rcv().  A crafted >=3D 65536-byte Initial packet whose token pushes
p - skb->data to 65536 with payload length =3D=3D 0 truncates both
cb->number_offset and cb->length to 0; decryption then fails in
quic_crypto_header_protect(), jumps to next: in
quic_packet_handshake_process(), and executes skb_pull(skb, 0), spinning
forever in while (skb->len > 0) under bh_lock_sock(sk).

Similarly, quic_packet_app_process() silently truncates
cb->length =3D (u16)(skb->len - cb->number_offset) on IPv6 jumbograms.
Rejecting packets with skb->len > U16_MAX on entry would prevent both.

[ ... ]

> +		/* Process this 'coalesced' frame. */
> +		err =3D quic_frame_process(sk, &frame, gfp);
> +		if (err) {
> +			QUIC_INC_STATS(net, QUIC_MIB_PKT_INVFRMDROP);
> +			break;
> +		}

[Severity: Medium]
Should the RX path stop processing when quic_frame_process() closes the
socket?

When a CONNECTION_CLOSE frame is received,
quic_frame_connection_close_process() transitions sk to QUIC_SS_CLOSED and
returns success (quic_frame_process() returns 0).  Without a
quic_is_closed(sk) check, quic_packet_handshake_process() keeps processing
remaining coalesced packets and runs its post-loop epilogue, which can call
quic_outq_transmit() on the closed socket and re-arm QUIC_TIMER_SACK and
QUIC_TIMER_PATH (the same epilogue also runs if
quic_packet_version_process() closes sk).

quic_packet_app_process() has the same gap after quic_frame_process(): it
falls through to quic_packet_app_process_done(), where
quic_is_established(sk) is now false, causing it to queue migration or
MAX_STREAMS frames and arm QUIC_TIMER_SACK and QUIC_TIMER_PATH on the
closed socket.

[ ... ]

> +		if (packet->ack_immediate || cb->number < space->max_pn_seen)
> +			ack_immediate =3D true;

[Severity: High]
Does checking cb->number < space->max_pn_seen after quic_pnspace_mark()
miss packet-number gaps caused by dropped packets?

Both quic_packet_handshake_process() and quic_packet_app_process() call
quic_pnspace_mark() beforehand, which updates
space->max_pn_seen =3D cb->number.  When packet N is dropped and N+1, N+2,
N+3 arrive in order, cb->number < space->max_pn_seen is false on every
packet, so neither this check nor the identical one in
quic_packet_app_process_done() triggers an immediate ACK, stalling fast
retransmit until the 25 ms QUIC_TIMER_SACK expires.  Checking
quic_pnspace_has_gap(space) (or comparing against the prior max_pn_seen)
would catch gaps immediately.

[ ... ]

> +next:
> +		err =3D 0;
> +		cb->resume =3D 0; /* Clear resume for next decryption */
> +		/* Reset to mark header decryption incomplete. */
> +		cb->number_len =3D 0;
> +		/* Advance skb pointer to next QUIC packet. */
> +		skb_pull(skb, cb->number_offset + cb->length);
> +	}

[Severity: High]
Can a stale cb->sync =3D 1 survive into the next coalesced packet and cause
a sleep-in-atomic bug?

When ALPN demuxing is enabled, quic_packet_get_alpn() sets cb->sync =3D 1
and cb->resume =3D 1 without clearing cb->sync.  If quic_listen_sock_switch=
()
then finds an already-accepted socket in quic_accept_sock_exists(), it
calls local_bh_disable(), bh_lock_sock_nested(sk), and
sk->sk_backlog_rcv(sk, skb) -> quic_packet_handshake_process(sk, skb,
GFP_ATOMIC).  After the Initial packet takes the cb->resume path and
advances at next:, cb->sync is still 1, so decrypting a subsequent
coalesced packet with an async AEAD backend calls crypto_wait_req() in
quic_crypto_payload_protect() while BH is disabled and sk->sk_lock.slock
is held.

[ ... ]

> +out:
> +	quic_timer_reset(sk, QUIC_TIMER_PATH, paths->keepalive_interval);
> +
> +	if (err)
> +		return quic_packet_process_error(sk, skb, err);

[Severity: Medium]
Does this unconditionally overwrite QUIC_TIMER_PATH on errors and during
active path-migration probing?

QUIC_TIMER_PATH is shared between QUIC_PATH_ALT_PROBING and keepalive, and
quic_packet_app_process_done() only resets it after success when
!quic_path_alt_state(paths, QUIC_PATH_ALT_PROBING).  Because
quic_packet_process() sends any long-header packet here even on an
established socket, a stale or malformed long-header packet arriving during
migration probing hits out: with err !=3D 0 and replaces the short probe
timer with paths->keepalive_interval, stalling probe retransmission or
fallback.

[ ... ]

> +static int quic_packet_app_process_done(struct sock *sk, struct sk_buff =
*skb,
> +					gfp_t gfp)
> +{

[ ... ]

> +	if (packet->ack_immediate || cb->number < space->max_pn_seen ||
> +	    cb->path) {
> +		space->need_sack =3D 1; /* ACK needed for this packet space. */
> +		space->sack_path =3D cb->path; /* ACK on same path as packet. */
> +		space->sack_pending =3D 0;
> +		goto out;
> +	}

[Severity: Medium]
Is cb->path stale here after quic_frame_path_response_process() swaps
paths?

When a 1-RTT packet carrying PATH_RESPONSE arrives on the alternate path
(cb->path =3D=3D 1), quic_frame_path_response_process() calls
quic_path_swap(paths) and updates the local frame->path =3D 0, but cb->path
is never synced from frame.path in quic_packet_app_process().  As a result,
space->sack_path =3D cb->path schedules the ACK on path 1 (now the old path)
instead of the newly active path 0, and quic_packet_path_alt_process()
returns early on if (cb->path) instead of finalizing migration if the
packet also carried a non-probing frame.

> +	/* Start ack delay timer to generate ACK frames on 1-RTT level then
> +	 * transmit all pending ACKs.
> +	 */
> +	if (inq->sack_flag =3D=3D QUIC_SACK_FLAG_NONE)
> +		quic_timer_reset(sk, QUIC_TIMER_SACK, inq->max_ack_delay);
> +	inq->sack_flag =3D QUIC_SACK_FLAG_APP;
> +	space->sack_pending =3D 1;

[Severity: High]
Does deferring every in-order non-FIN 1-RTT STREAM packet without an
ack-every-N-packets counter stall unidirectional slow start for
max_ack_delay?

Non-FIN STREAM frames leave packet->ack_immediate =3D=3D 0, and
quic_inq_flow_control() only triggers an ACK after userspace reads at least
1/16th of the receive window (65,535 bytes by default), which is well above
initial CWND (14,720 bytes).  Every in-order flight below 64 KB therefore
waits the full 25 ms max_ack_delay for QUIC_TIMER_SACK, adding 75+ ms of
stalls during slow start and collapsing ACK clocking whenever CWND is below
window / 16.  Tracking ack-eliciting packets since the last ACK (per RFC
9000 section 13.2.2) would avoid this.

[ ... ]

> +	taglen =3D quic_packet_taglen(packet);
> +	if (!taglen) { /* Indicates disable_1rtt_encryption was negotiated. */
> +		cb->number_len =3D quic_hdr(skb)->pnl + 1;
> +		cb->resume =3D 1;
> +	}

[Severity: Medium]
Can a stale cb->crypto_err from an earlier failed async long-header
decryption cause a valid trailing cleartext 1-RTT packet to be dropped
here?

When a coalesced long-header packet fails async decryption,
quic_crypto_done() stores the error (such as -EBADMSG) in cb->crypto_err,
and quic_packet_handshake_process() jumps to next: without clearing
cb->crypto_err.  When the trailing short-header packet enters
quic_packet_app_process() with disable_1rtt_encryption negotiated, setting
cb->resume =3D 1 causes quic_crypto_decrypt() to return the stale
cb->crypto_err, dropping the valid 1-RTT packet and incrementing
QUIC_CRYPTO_APP rx_fails.  Clearing cb->crypto_err at next: would prevent
this.

[ ... ]

> +	if (cb->number >=3D space->max_pn_seen) {
> +		/* Only detect migration on the latest PN seen. */
> +		err =3D quic_packet_path_alt_detect(sk, skb, gfp);
> +		if (err)
> +			goto err;
> +	}
> +
> +	/* Prepare a 'coalesced' frame for parsing and processing. */
> +	frame.data =3D skb->data + cb->number_offset + cb->number_len;
> +	frame.len =3D cb->length - cb->number_len - taglen;
> +	frame.path =3D cb->path;

[Severity: Medium]
Does gating quic_packet_path_alt_detect() on
cb->number >=3D space->max_pn_seen send PATH_RESPONSE on the wrong path for
reordered packets?

If a peer sends a 1-RTT packet carrying PATH_CHALLENGE on a higher-latency
alternate path and it arrives behind a higher-numbered packet on the active
path, quic_packet_path_alt_detect() is skipped and cb->path stays 0.
quic_frame_path_challenge_process() then sends PATH_RESPONSE on path 0
instead of the alternate path (violating RFC 9000 section 8.2.2), and
quic_packet_app_process_done() also directs the immediate ACK to path 0.

> diff --git a/net/quic/timer.c b/net/quic/timer.c
> index be47664622b26..24aed1590cf71 100644
> --- a/net/quic/timer.c
> +++ b/net/quic/timer.c
> @@ -33,6 +33,34 @@ static void quic_timer_timeout(struct quic_timer *t, i=
nt type, int defer_bit,
> =20
>  void quic_timer_sack_handler(struct sock *sk)
>  {

[ ... ]

> +	if (inq->sack_flag =3D=3D QUIC_SACK_FLAG_NONE) {
> +		/* Idle timer expired, close the connection. */
> +		quic_inq_event_recv(sk, QUIC_EVENT_CONNECTION_CLOSE, &c,
> +				    sizeof(c), gfp);
> +		quic_set_state(sk, QUIC_SS_CLOSED);
> +
> +		pr_debug("%s: idle timeout\n", __func__);
> +		return;
> +	}
> +
> +	if (inq->sack_flag =3D=3D QUIC_SACK_FLAG_APP && space->sack_pending) {
> +		space->need_sack =3D 1; /* Request APP-level ACK. */
> +		space->sack_path =3D 0; /* Send ACK on active path. */
> +		space->sack_pending =3D 0;
> +	}
> +
> +	/* Transmit queued frames, including ACKs. */
> +	quic_outq_transmit(sk, gfp);
> +	inq->sack_flag =3D QUIC_SACK_FLAG_NONE; /* Start as idle timer. */
> +	quic_timer_start(sk, QUIC_TIMER_IDLE, inq->timeout);
>  }

[Severity: Medium]
Can a deferred quic_timer_sack_handler() prematurely close an active
connection after incoming packets re-arm the shared SACK/idle timer?

CPU0 (user, lock_sock)            CPU1 (timer softirq)
lock_sock(sk)
                                  quic_timer_sack_timeout()
                                    /* sock_owned_by_user(sk) */
                                    set_bit(QUIC_SACK_DEFERRED, ...)
release_sock(sk)
  __release_sock(sk)
    quic_packet_app_process_done()
      quic_timer_reset(sk, QUIC_TIMER_IDLE, inq->timeout)
  quic_release_cb(sk)
    quic_timer_sack_handler(sk)
      /* sack_flag =3D=3D QUIC_SACK_FLAG_NONE */
      quic_set_state(sk, QUIC_SS_CLOSED)  <-- closes live socket

release_sock() drains sk->sk_backlog before calling quic_release_cb(), so a
received packet can re-arm QUIC_TIMER_IDLE before the deferred handler
runs.  Because quic_timer_sack_handler() does not check
timer_pending(quic_timer(sk, QUIC_TIMER_SACK)), it immediately closes the
live connection.

Similarly, if the backlogged packet was ack-eliciting, it arms
QUIC_TIMER_SACK for max_ack_delay (~25 ms) and sets sack_flag to
QUIC_SACK_FLAG_APP.  The deferred handler then clears sack_flag to
QUIC_SACK_FLAG_NONE and calls quic_timer_start(), which is a no-op while
timer_pending() is true, leaving the 25 ms deadline armed to close the
connection as an idle timeout.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797120240.gi=
t.lucien.xin@gmail.com?part=3D8
