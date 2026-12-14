Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797206795;
	b=LdZYNlj8+c9LY5+GBpLfACEVdUMvxzcenSMqYpIzsQOyoVKAhRzQJSeGq1DrqwuFs9By
	 A8ud+yLStXKZqMOmccHs/pMH/SpKnVGONMoVTqVuvxQlN6T00QfPyQNH1tTp0xUz/rIYx
	 3wZE1jyC5cirlc5XzURnRDnGNufOydc6SGnDSnqwCLR+6iXjZb6svngWGlhglcOtHnSav
	 Irjtvf1ekv3KjVuMzH73RSudA5vPo5Cl5WLbO6U5NTS8WQ7xG6qGEUBilTABNSp9S9Iw+
	 JQ5aavt9WSwfWKybysg5Tywhv9THWl3SHRZCpLSJ+zyJLUJhViOu10FN+QlrLUTHT9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797206795;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=zKM7/LZw7Hqf7R8YnrAKFC9fi9UYgbIM/RfX0JPxbmI=;
	b=m5khVT2Cer9HaP/J4RRlfYXDkcV1K4z+ki1EClwlQDF+CVDK8sJzEMkhZpvlRlFLsQ2o
	 kM/Fja8pXESCEZg6P7dXh4VS2+K5Ip+r1yu5/w4nsV83A/HFf6W6lvl1g0SAiEw9kK2UG
	 wKxYQ4DbTDWhHGQxvHxch5J+fj7gMa7hw8BqzhaMK10JuWb371+fSFeeRLVpl3e4dztW/
	 s0dKXCxy49cbdSDclmDrJ1qHzGDiaAu6eyjpCsSDUq9dqSUZ6LJmFNq3Iitbiny67zL9m
	 ttoFRgjsCHhwcyX0hB86uF8aHptXQY6PPzcGI0s8feRneaElMfpME/zVjSR7tPbbatQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DdDMNhqx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CD66606A31D
	for <linux-cifs@vger.kernel.org>; Mon, 14 Dec 2026 00:06:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DdDMNhqx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EDC491F00936;
	Mon, 14 Dec 2026 00:06:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797206795;
	bh=zKM7/LZw7Hqf7R8YnrAKFC9fi9UYgbIM/RfX0JPxbmI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DdDMNhqxCEIBSIlV3hj8IhbNFXT6iwJANlpqYfLCIYzMnL3GBfPbePs0I86kOdULO
	 y2TH3fEqMaOqEbaR5ygCygui50jeOhctp8fvq5PD1XPsrcHoKZeNiLZUyeTdhFjHKe
	 bEBKUwCuRqiNvlJ9C+SqO0/bxTZy3zvzxaFPKzOyiaTRf4fprUXLioCW8F/DtJRgnr
	 5T3xtbrG22Q8TkBD73NCXvx70pTQLSdCn3HmC45fIEqY6kWcv1Qrth3il8gh0fcfiQ
	 ItVJXu83DMB5BqIm7FPjTTKvjZGBfbCzNtRitEvAw4aytGKg4QSSvBgwILipYxPZQg
	 LtTd5JbkQQrAg==
Message-ID: <sashiko-outbox-267474@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next 11/15] quic: support socket options related to
 interaction after handshake
Reply-To: sashiko-reviews@lists.linux.dev
To: "Xin Long" <lucien.xin@gmail.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <9b12157442befc6d0aa1c21b225b0c9e901f6f2b.1797120240.git.lucien.xin@gmail.com>
References: <cover.1797120240.git.lucien.xin@gmail.com>
 <9b12157442befc6d0aa1c21b225b0c9e901f6f2b.1797120240.git.lucien.xin@gmail.com>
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
Date: Mon, 14 Dec 2026 00:06:34 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [Critical] quic: missing upper bound on info.active in
  quic_sock_set_connection_id()
- [Medium] quic: missing negative optlen check in quic_do_getsockopt()
- [Medium] quic: stale path and route cache on
  quic_sock_connection_migrate() error
- [Medium] quic: quic_sock_key_update() allowed when 1-RTT encryption is
  disabled
- [Medium] quic: stale close_phrase not cleared in
  quic_outq_transmit_close()
- [Medium] quic: missing release-acquire ordering on
  crypto->async_pending
- [Low] quic: commit message contradicts UAPI struct, flag names, and
  prior_to
--

commit 6f3ce0d520fdb6bd09d4a282ff533b64cc008260
Author: Xin Long <lucien.xin@gmail.com>

quic: support socket options related to interaction after handshake

This commit implements the post-handshake QUIC socket options in
quic_do_setsockopt() and quic_do_getsockopt(), covering events, stream
open/reset/stop-sending, connection IDs, connection close, connection
migration, and key updates.

> When enabled, notifications are returned via recvmsg() in msg_iov, with
> MSG_NOTIFICATION set in msg_flags. The first byte indicates the event
> type, matching a quic_event_type value defined in uapi quic.h.

[ ... ]

>   Delivered when a MAX_STREAMS frame is received.  Useful when
>   using MSG_STREAM_DONTWAIT to open a stream whose ID exceeds the current

[ ... ]

>      dest:     1 =3D destination, 0 =3D source
>      active:   Currently active CID index
>      prior_to: Lowest retired CID number
>
> - QUIC_EVENT_CONNECTION_CLOSE
>
>   Delivered when a CONNECTION_CLOSE frame is received.
>
>   Data format:
>
>     struct quic_connection_close {
>       uint32_t errcode;
>       uint8_t  frame;
>       uint8_t  reserved[3];
>     #define QUIC_CLOSE_PHRASE_BUFFER_SIZE 64
>       uint8_t  phrase[QUIC_CLOSE_PHRASE_BUFFER_SIZE];
>     };

[Severity: Low]
A few details in the commit message disagree with include/uapi/linux/quic.h
and the implementation:

- struct quic_connection_close (here and in section 6) is defined with
  __u32 frame and no reserved[3] array, not uint8_t frame plus reserved[3].
- The msg_flags constants are MSG_QUIC_NOTIFICATION and
  MSG_QUIC_STREAM_DONTWAIT, not MSG_NOTIFICATION and MSG_STREAM_DONTWAIT.
- For QUIC_EVENT_CONNECTION_ID, prior_to is populated from
  quic_conn_id_first_number(), which is the lowest remaining unretired CID
  number rather than the lowest retired one.

> diff --git a/net/quic/socket.c b/net/quic/socket.c
> index 98ad8b9e942d8..04cb60617a0c5 100644
> --- a/net/quic/socket.c
> +++ b/net/quic/socket.c
> @@ -1797,6 +1797,277 @@ static void quic_close(struct sock *sk, long time=
out)
>  	sk_common_release(sk);
>  }

[ ... ]

> +	active =3D quic_conn_id_active(id_set);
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
> +		active =3D quic_conn_id_find(id_set, info.active);
> +		if (!active || quic_conn_id_dead(active))
> +			return -EINVAL;
> +		quic_conn_id_set_active(id_set, active);
> +	}

[Severity: Critical]
Can userspace select an out-of-order destination CID here and trigger type
confusion in quic_conn_id_select_alt()?

When a peer sends a NEW_CONNECTION_ID frame with a gap in sequence numbers
(for example seqno 2 while only 0 is present), quic_conn_id_add() appends
it to the tail of id_set->head without incrementing id_set->count, so its
number stays above quic_conn_id_last_number(id_set).

quic_conn_id_find() walks all of id_set->head, and nothing here rejects
info.active > quic_conn_id_last_number(id_set).  If userspace sets that
tail entry as active and then triggers migration via
QUIC_SOCKOPT_CONNECTION_MIGRATION, quic_conn_id_select_alt() runs:

net/quic/connid.h:quic_conn_id_select_alt() {
	...
	if (id_set->active->number !=3D quic_conn_id_last_number(id_set)) {
		id_set->alt =3D list_next_entry(id_set->active, list);
		return true;
	}
	...
}

Because id_set->active is at the tail, list_next_entry() steps onto
&id_set->head and points id_set->alt into struct quic_sock.
quic_packet_app_create() then reads active->len from that bogus pointer and
copies up to 255 bytes of kernel heap memory into the outgoing UDP header.

Rejecting info.active > quic_conn_id_last_number(id_set) would keep
id_set->active within the consecutive prefix.

[ ... ]

> +static int quic_sock_set_connection_close(struct sock *sk, void *kopt, u=
32 len)
> +{
> +	struct quic_outqueue *outq =3D quic_outq(sk);
> +	struct quic_connection_close c =3D {};
> +	u8 *data =3D NULL;
> +
> +	if (quic_is_closed(sk) || quic_is_listen(sk))
> +		return -EINVAL;
> +
> +	quic_copy_common(&c, sizeof(c) - 1, kopt, len);
> +
> +	if (strlen(c.phrase)) {
> +		data =3D kmemdup(c.phrase, strlen(c.phrase) + 1, GFP_KERNEL);
> +		if (!data)
> +			return -ENOMEM;
> +	}
> +
> +	kfree(outq->close_phrase);
> +	outq->close_phrase =3D data;
> +	outq->close_errcode =3D c.errcode;
> +	outq->close_frame =3D 0;
> +	return 0;
> +}

[Severity: Medium]
Does populating outq->close_phrase on a live socket leak the application
close phrase into transport-layer CONNECTION_CLOSE frames?

When a transport error triggers quic_outq_transmit_close() before close(),
it overwrites outq->close_errcode and outq->close_frame without freeing and
clearing outq->close_phrase.

quic_frame_connection_close_create() then sends the stale application
phrase on the wire (except for QUIC_TRANSPORT_ERROR_APPLICATION), and
quic_sock_get_connection_close() returns it with the transport error code.

Freeing and clearing outq->close_phrase in quic_outq_transmit_close(), as
quic_packet_local_close() does, would avoid this.

[ ... ]

> +	/* Set path 1 destination addr same as path 0 and configure routing. */
> +	quic_path_set_daddr(paths, 1, quic_path_daddr(paths, 0));
> +	if (quic_packet_config(sk, QUIC_CRYPTO_APP, 1)) {
> +		err =3D -EINVAL;
> +		goto err;
> +	}
> +	/* Start connection migration using new path. */
> +	err =3D quic_outq_probe_path_alt(sk, false, GFP_KERNEL);
> +	if (err)
> +		goto err;
> +	return 0;
> +err:
> +	quic_path_unbind(sk, paths, 1); /* Cleanup path 1 on failure. */
> +	return err;
> +}

[Severity: Medium]
Does the err path leave packet->path =3D=3D 1 and sk_dst_cache pointing to =
the
failed migration address?

quic_packet_config() sets packet->path =3D 1 and caches the route and
paths->fl for the first address, while quic_path_unbind() only releases the
UDP socket and zeroes path[1].

If quic_outq_probe_path_alt() fails and userspace retries with a different
source address before any path-0 packet runs, quic_packet_config() sees
packet->path =3D=3D 1 and skips __sk_dst_reset(sk).

quic_v4_flow_route() and quic_v6_flow_route() then short-circuit on the
cached dst, bypassing routing for the new address and sending
PATH_CHALLENGE with the stale route and unbound source address.

> +
> +static int quic_sock_key_update(struct sock *sk, void *kopt, u32 optlen)
> +{
> +	struct quic_crypto *crypto =3D quic_crypto(sk, QUIC_CRYPTO_APP);
> +	int err;
> +
> +	if (!quic_is_established(sk))
> +		return -EPIPE;
> +	/* rfc9001#section-6.1: no key update before handshake confirmation. */
> +	if (!quic_is_confirmed(sk))
> +		return -EAGAIN;

[Severity: Medium]
Should this also reject key updates when 1-RTT encryption is disabled
(!quic_packet(sk)->taglen)?

When disable_1rtt_encryption is negotiated, quic_packet_xmit() skips
encryption and never sets crypto->key_update_send_time.  quic_crypto_decryp=
t()
needs a non-zero key_update_send_time to clear crypto->key_pending, so a key
update here leaves crypto->key_pending permanently stuck at 1.

> +
> +	/* Cannot re-install key while async crypto is in progress. */
> +	if (unlikely(atomic_read(&crypto->async_pending[!crypto->key_phase])))
> +		return -EBUSY;
> +
> +	err =3D quic_crypto_key_update(crypto);

[Severity: Medium]
Is unordered atomic_read() enough to synchronize with async crypto
completion on weakly ordered architectures?

CPU0                              CPU1
quic_crypto_done()                quic_sock_key_update()
  /* reads tx_tfm / rx_tfm */       atomic_read(&crypto->async_pending[...])
  atomic_dec(&crypto->                /* sees 0 without acquire */
             async_pending[...])    quic_crypto_key_update()
    /* no release barrier */          crypto_aead_setkey()  <-- races with
                                                                tfm reads

Without a release barrier before atomic_dec() in quic_crypto_done() paired
with atomic_read_acquire() here, crypto_aead_setauthsize() and
crypto_aead_setkey() can race with the completing async AEAD operation on
arm64, powerpc, or riscv.

[ ... ]

> @@ -1843,7 +2263,33 @@ static int quic_setsockopt(struct sock *sk, int le=
vel, int optname,
>  int quic_do_getsockopt(struct sock *sk, int optname, sockptr_t optval,
>  		       sockptr_t optlen)
>  {
> -	return -EOPNOTSUPP;
> +	int retval =3D 0;
> +	u32 len;
> +
> +	if (copy_from_sockptr(&len, optlen, sizeof(len)))
> +		return -EFAULT;

[Severity: Medium]
Should len be an int and rejected with -EINVAL when negative?

do_sock_getsockopt() does not reject *optlen < 0 before calling the
protocol handler.  Reading it into u32 wraps a negative value such as -1 to
0xffffffffU, which each handler clamps to sizeof(...).

As a result, getsockopt() copies data and returns 0 instead of -EINVAL, and
passes a negative max_optlen with err =3D=3D 0 to
BPF_CGROUP_RUN_PROG_GETSOCKOPT().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797120240.gi=
t.lucien.xin@gmail.com?part=3D11
