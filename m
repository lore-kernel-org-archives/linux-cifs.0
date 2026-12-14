Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797206796;
	b=IUzL31xghOPMCiWjnlIgwLBcej6+Y16vLmjeflQlP2OE2IXWHwQa0Ih3jk/uvT6NPIl5
	 2No+WrNLihWHk5tqIbVyv+j/Fwic9x6mhsbqw3xsmajZAJz7zdRltBmCGPXvcYNfOV00O
	 P3P3MfsUJnQePxVvO93VDF/6ynC8XhgwCxOaKqHnvQ3DU0gy2YOayTcPC0BIiB6rMj3in
	 9+vGwPXNTiRaP8GbTrBF+UAgRCJ1ki66R51HaSKOTvOsJmkk/MShFGGgMBcXwCvg6bY9c
	 gCVpdy5Bv2TJ18Pl77xNKA5dyniPeFtyBZldIb4L2YzyKlYwe5xRey3bpvvl8bVcQng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797206796;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=fN56GhsbWEucxmb5K2iP4VLXkD1gptms72wiarzUt0E=;
	b=nSOHOVkaTEAA+Z9JWQrKTJVivFA3qZSDRvNdAcICs82u5sLsJb1Bxhe0Apxq9wCseRP3
	 hbx6ZpZ0gQI5xP5uvyp9rPkzqWP8ql9sQGCTHy3mPdLkcasaQLhHBwlBv+U600wT2u/oh
	 Hzm/jZF/AGTkR0T7LMcmKNezKq1TqnPxr/mqgUi2j2J4Ud3VUp+RgcA/0/5z4+01IDLRp
	 6VocYkQN8eCRZ7IFcWs0+P0HFL6fv2VyCoackh4ONKaTAaP43+pcWnN+B1L8aPL1E5cck
	 QSQivAGU6ji9FfK00/jz3HdIgryqhWA6YmflUJH2/9o6qVcKVbJ3anL4e20xb5k3oaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n3ZFPcwN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FB59606A327
	for <linux-cifs@vger.kernel.org>; Mon, 14 Dec 2026 00:06:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n3ZFPcwN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2A4AF1F00936;
	Mon, 14 Dec 2026 00:06:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797206796;
	bh=fN56GhsbWEucxmb5K2iP4VLXkD1gptms72wiarzUt0E=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=n3ZFPcwNKaO18LtrxAi/bltbMv5Y0WcolDIDqlb3++0GnXssgMlgzSk0lyjxiqKmG
	 MkMXjjzJgstTmtrUja4Oamex0XomJ5OWhDXpkWGDGjTUrhdwbRmk1UTxCNcxhfQDwE
	 dA4ezu8gesZLFyjAtmFdLiZDK+23yEE9xv2996SNb6hh88DhW8CrNMhe3nT/q+4MEw
	 AiZiHWx8bG7AiFAzHdYAlP9BkRXS1Y2VzE/tIMSALLKLI06z2mcimEh3X14L7XWObu
	 Ft+rrC0Kwpt+1RG5XMZgR75GBsnDq2rTAK2RemfQwn3kR2yh3sWiEySrr4xSdrOqNd
	 8x7opNX1ixq4w==
Message-ID: <sashiko-outbox-267476@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next 13/15] quic: support socket options related to
 setup during handshake
Reply-To: sashiko-reviews@lists.linux.dev
To: "Xin Long" <lucien.xin@gmail.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <a11d006f8c14954eb08c81f20f10fc821d8a3163.1797120240.git.lucien.xin@gmail.com>
References: <cover.1797120240.git.lucien.xin@gmail.com>
 <a11d006f8c14954eb08c81f20f10fc821d8a3163.1797120240.git.lucien.xin@gmail.com>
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
Date: Mon, 14 Dec 2026 00:06:35 +0000

Thank you for your contribution! Sashiko AI review found 11 potential
issues to consider:
- [High] net/quic: quic_sock_set_crypto_secret() races async AEAD on
  reinstall
- [Medium] quic: missing disable_compatible_version check when parsing
  version_information
- [Medium] quic: broken incompatible version negotiation in
  quic_packet_select_version()
- [Medium] quic: async crypto race with key reinstall in
  quic_packet_select_version()
- [Medium] quic: quic_sock_set_crypto_secret() wipes server session
  ticket master key
- [Medium] quic: splicing early_list to head of recv_list breaks frame
  priority order
- [Medium] quic: missing quic_path_unbind() on client preferred-address
  setup failure
- [Medium] quic: hardcoded INITIAL level drops client transport-param
  close frames
- [Medium] quic: HANDSHAKE_DONE before APP send key probes unbound
  preferred address
- [Low] quic: commit message misstates replaced fields in
  quic_stream_id_exceeds()
- [Low] quic: out-of-order EARLY send secret wedges 1-RTT TX via
  outq->data_level
--

commit 1c4982587aaff40907b8b01246d97b9316a48d91
Author: Xin Long <lucien.xin@gmail.com>

quic: support socket options related to setup during handshake

This patch adds the QUIC_SOCKOPT_TRANSPORT_PARAM_EXT and
QUIC_SOCKOPT_CRYPTO_SECRET socket options for handshake setup, adds RCU
protection for dst_dev_rcu(dst)->ifindex in quic_v6_flow_route(), and caps
live send streams against QUIC_MAX_STREAMS in quic_stream_id_exceeds().

> It also replaces streams->send.streams_bidi/uni with QUIC_MAX_STREAMS in
> quic_stream_id_exceeds() to cap live send streams, since these counters,
> like outq->max_data, reflect peer-advertised limits negotiated during
> the handshake and should not be used as local resource limits on the
> send side.

[Severity: Low]
This isn't a bug, but the commit message says this replaces
streams->send.streams_bidi/uni with QUIC_MAX_STREAMS, whereas the diff in
net/quic/stream.c keeps streams->send.streams_bidi/uni on the left-hand side
and replaces streams->send.max_streams_bidi/uni.

> diff --git a/net/quic/frame.c b/net/quic/frame.c
> index aa10c860a39f2..8b8307b4c5bed 100644
> --- a/net/quic/frame.c
> +++ b/net/quic/frame.c
> @@ -2955,3 +2955,624 @@ int quic_frame_stream_append(struct sock *sk, str=
uct quic_frame *frame,

[ ... ]

> +		case QUIC_TRANSPORT_PARAM_VERSION_INFORMATION:
> +			err =3D quic_frame_get_version_info(versions, &count, &p,
> +							  &len, is_serv);
> +			if (err)
> +				return err;
> +			err =3D quic_packet_select_version(sk, versions, count);
> +			if (err)
> +				return err;
> +			params->disable_compatible_version =3D 0;
> +			break;

[Severity: Medium]
Should this check quic_inq(sk)->disable_compatible_version before calling
quic_packet_select_version()?

If a server sets local disable_compatible_version =3D 1 and configures a
preferred version (for example QUIC_VERSION_V2 via QUIC_SOCKOPT_CONFIG), a
client initiating with QUIC_VERSION_V1 and version_information will still
trigger quic_packet_select_version() to switch packet->version and Initial
keys to QUIC_VERSION_V2.  quic_frame_build_transport_params_ext() then omits
version_information because local disable_compatible_version is set, leaving
the server sending QUIC_VERSION_V2 packets without version_information and
causing compliant peers to abort the handshake.

> diff --git a/net/quic/packet.c b/net/quic/packet.c
> index 476cdb1e7d70a..42a7017ee680a 100644
> --- a/net/quic/packet.c
> +++ b/net/quic/packet.c
> @@ -150,6 +150,100 @@ static int quic_packet_version_change(struct sock *=
sk,

[ ... ]

> +		if (!quic_packet_version_compatible(original, chosen))
> +			return err;
> +		if (quic_paths(sk)->version) {
> +			/* The set includes the Negotiated Version, which is
> +			 * 'chosen' (checked above).
> +			 */
> +			if (best > chosen)
> +				return err;
> +		}

[Severity: Medium]
Does this break incompatible version negotiation when the client starts with
an unsupported initial version?

When a client initiates with a non-V1/V2 version (such as a GREASE version)
and reacts to a Version Negotiation packet in quic_packet_version_process(),
packet->version is updated to the negotiated version (e.g. QUIC_VERSION_V2)
and paths->version is set to 1, while inq->version remains the initial
unsupported version.  When the server then sends version_information,
quic_packet_version_compatible(original, chosen) always returns false and
aborts the handshake with -EPROTONOSUPPORT.  Should the compatibility check
against original apply only when !paths->version?

[ ... ]

> +	/* Change to selected best version. */
> +	return quic_packet_version_change(sk, quic_path_orig_dcid(paths), best);
> +}

[Severity: Medium]
Can quic_packet_version_change() overwrite Initial keys while async Initial
packets are still deferred on sk_write_queue or sk_receive_queue?

quic_packet_version_change() only checks crypto->async_pending[0], but
quic_crypto_done() decrements async_pending before queuing the completed skb
for deferred processing under lock_sock(sk):

CPU0 (setsockopt)                 CPU1 (async crypto)
lock_sock(sk)
...
                                  quic_crypto_done()
                                    atomic_dec(&crypto->async_pending[0])
                                    quic_packet_encrypt_done()
                                      __skb_queue_tail(&sk_write_queue, skb)
                                      set QUIC_TXQ_DEFERRED
  quic_packet_select_version()
    quic_packet_version_change()
      async_pending[0] =3D=3D 0
      quic_crypto_initial_keys_install()
release_sock(sk)
  quic_release_cb()
    quic_packet_flush_txq()
      quic_crypto_header_protect()  <-- uses new version's tx_hp_tfm

A deferred Initial TX packet then gets header-protected with the new
version's tx_hp_tfm over an old-version header and payload, making it
undecryptable.  Similarly, a deferred Initial RX packet resumed by
quic_packet_flush_rxq() sees the old header version differ from
packet->version in quic_packet_handshake_header_process() and schedules
quic_packet_version_change() to revert the version and keys back.

> diff --git a/net/quic/socket.c b/net/quic/socket.c
> index 4eeb942565760..8b94432d08e2c 100644
> --- a/net/quic/socket.c
> +++ b/net/quic/socket.c
> @@ -2310,6 +2310,214 @@ static int quic_sock_set_session_ticket(struct so=
ck *sk, u8 *data, u32 len)

[ ... ]

> +	err =3D quic_frame_parse_transport_params_ext(sk, &param, p, len);
> +	if (err) {
> +		if (err =3D=3D -EBUSY)
> +			return err;
> +		errcode =3D QUIC_TRANSPORT_ERROR_TRANSPORT_PARAM;
> +		if (err =3D=3D -EPROTONOSUPPORT)
> +			errcode =3D QUIC_TRANSPORT_ERROR_VERSION_NEGOTIATION;
> +		quic_outq_transmit_close(sk, 0, errcode, QUIC_CRYPTO_INITIAL);
> +		return err;
> +	}

[Severity: Medium]
Does hardcoding QUIC_CRYPTO_INITIAL here drop CONNECTION_CLOSE frames on the
client?

A server sends its transport parameters in EncryptedExtensions inside a
Handshake packet.  When the client processes that packet in
quic_packet_handshake_process(), it calls quic_outq_space_discard(sk,
QUIC_CRYPTO_INITIAL, gfp), clearing QUIC_CRYPTO_INITIAL's send_ready.  If
parameter parsing then fails, quic_outq_transmit_ctrl() skips sending the
CONNECTION_CLOSE frame because send_ready is 0, and the socket closes witho=
ut
notifying the peer.  Selecting QUIC_CRYPTO_HANDSHAKE when Initial send keys
are already discarded would allow the close frame to be sent.

[ ... ]

> +	crypto =3D quic_crypto(sk, s.level);
> +	if ((s.send ? crypto->send_ready : crypto->recv_ready)) {
> +		memzero_explicit(s.secret, sizeof(s.secret));
> +		return -EINVAL;
> +	}
> +
> +	/* Install keys into the crypto context. */
> +	err =3D quic_crypto_set_secret(crypto, &s, packet->version);

[Severity: High]
Can userspace re-install QUIC_CRYPTO_HANDSHAKE secrets while async Handshake
AEAD requests are still in flight?

On a client in QUIC_SS_ESTABLISHING, receiving HANDSHAKE_DONE after
installing only the APP receive secret discards Handshake keys without
draining crypto->async_pending[0] or leaving QUIC_SS_ESTABLISHING, allowing=
 a
second setsockopt() to reconfigure the live tfm:

CPU0 (client setsockopt)          CPU1 (async AEAD worker)
install HANDSHAKE secret
...
quic_crypto_payload_protect()
  atomic_inc(&async_pending[0])
  crypto_aead_encrypt/decrypt()   in-flight on tx_tfm[0]/rx_tfm[0]
install APP recv secret (send=3D0)
  HANDSHAKE_DONE received
    quic_outq_space_discard(HANDSHAKE)
      recv_ready =3D send_ready =3D 0
install HANDSHAKE secret again
  quic_crypto_set_secret()
    crypto_aead_setkey(tfm, ...)  <-- data race with in-flight AEAD

Calling crypto_aead_setauthsize(), crypto_aead_setkey(), and
crypto_skcipher_setkey() concurrently with in-flight async AEAD requests
violates the crypto API concurrency contract, risking torn key schedules in
software async providers or crashes in async hardware offload drivers, and
also re-enables discarded Handshake keys.  Rejecting reinstall when
crypto->async_pending[phase] is non-zero (or once a level has been discarde=
d)
would close this race.

[ ... ]

> +			if (s.level =3D=3D QUIC_CRYPTO_EARLY) {
> +				outq->data_level =3D QUIC_CRYPTO_EARLY;
> +				quic_outq_transmit(sk, gfp);
> +			}

[Severity: Low]
Can installing a QUIC_CRYPTO_EARLY send secret after a QUIC_CRYPTO_APP send
secret wedge 1-RTT transmission?

If userspace installs QUIC_CRYPTO_APP with send=3D1 while recv_ready is sti=
ll
0, the socket stays in QUIC_SS_ESTABLISHING with outq->data_level set to
QUIC_CRYPTO_APP.  A subsequent QUIC_CRYPTO_EARLY send secret overwrites
outq->data_level with QUIC_CRYPTO_EARLY, and when the APP receive secret
later completes the handshake, out: discards QUIC_CRYPTO_EARLY without
restoring outq->data_level to QUIC_CRYPTO_APP, stalling all later stream and
datagram transmission.

[ ... ]

> +	/* Free previously stored TLS session ticket and QUIC token data,
> +	 * allowing reception of fresh NewSessionTicket message and regular
> +	 * token in NEW_TOKEN frames from the peer during handshake completion.
> +	 */
> +	quic_data_free(quic_ticket(sk));
> +	quic_data_free(quic_token(sk));

[Severity: Medium]
Does this wipe a server-configured session ticket master key when the server
installs its APP receive secret?

quic_sock_get_session_ticket() returns the pre-set master key stored in
quic_ticket(sk) if present, and servers never accept 1-RTT NewSessionTicket
or NEW_TOKEN frames.  Guarding these frees with !quic_is_serv(sk) would
preserve a custom master key set via QUIC_SOCKOPT_SESSION_TICKET.

> +	if (!list_empty(&inq->early_list)) {
> +		/* If any 0-RTT data was buffered (early_list), move it to the
> +		 * main receive list (recv_list) so it becomes available to the
> +		 * application.
> +		 */
> +		list_for_each_entry(pos, &inq->early_list, list)
> +			inq->unread_bytes +=3D pos->bytes;
> +		list_splice_init(&inq->early_list, &inq->recv_list);
> +		sk->sk_data_ready(sk);
> +	}

[Severity: Medium]
Should this use list_splice_tail_init() instead of list_splice_init()?

inq->recv_list keeps handshake CRYPTO frames and event frames ahead of
application data (for instance, a 0-RTT STREAM frame with FIN queues data on
early_list while quic_inq_stream_tail() queues QUIC_EVENT_STREAM_UPDATE on
recv_list).  Splicing early_list at the head of recv_list causes
quic_recvmsg() to deliver 0-RTT application data ahead of pending handshake
CRYPTO frames and events.

[ ... ]

> +	if (!crypto->send_ready)
> +		return 0;
> +done:
> +	/* Both send and receive keys are ready; handshake complete. */
> +	if (!quic_is_serv(sk)) {
> +		/* Userspace may set app crypto secret before sending handshake
> +		 * crypto data. Cork app-level frames if no handshake data has
> +		 * been sent yet to avoid flushing them before handshake msgs.
> +		 */
> +		cork =3D !quic_crypto(sk, QUIC_CRYPTO_HANDSHAKE)->send_offset;
> +		if (!paths->pref_addr)
> +			goto out;

[Severity: Medium]
Can a client receiving HANDSHAKE_DONE before installing its APP send secret
probe an unbound preferred address?

When the APP receive secret is installed first, this returns early before
done: routes and binds path 1.  If the client sends Client Finished before
installing the APP send secret and the server's HANDSHAKE_DONE arrives in
between, quic_frame_handshake_done_process() calls quic_outq_probe_path_alt=
()
and clears paths->pref_addr.  When the APP send secret is later installed,
done: skips path 1 setup because !paths->pref_addr, so PATH_CHALLENGE is se=
nt
with UDP source port 0 and an unbound path[1].udp_sk, breaking preferred
address migration.

> +		if (quic_packet_config(sk, QUIC_CRYPTO_APP, 1)) {
> +			paths->pref_addr =3D 0; /* Ignore preferred address. */
> +			goto out;
> +		}
> +		/* If the local address for new path is different from the
> +		 * current one, bind to the new address.
> +		 */
> +		a =3D quic_path_saddr(paths, 1);
> +		a->v4.sin_port =3D quic_path_saddr(paths, 0)->v4.sin_port;
> +		if (!quic_cmp_sk_addr(sk, quic_path_saddr(paths, 0), a)) {
> +			a->v4.sin_port =3D 0;
> +			if (quic_path_bind(sk, paths, 1)) {
> +				/* Ignore preferred address. */
> +				paths->pref_addr =3D 0;
> +				goto out;
> +			}
> +		}

[Severity: Medium]
Should both error paths also call quic_path_unbind(sk, paths, 1)?

Clearing only paths->pref_addr leaves the rejected preferred address (with a
non-zero sin_port) in paths->path[1].daddr.  Because quic_path_detect_alt()
only records a new peer address when !quic_path_daddr(paths, 1)->v4.sin_por=
t,
that stale address permanently breaks peer connection migration and NAT
rebinding detection for the connection.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797120240.gi=
t.lucien.xin@gmail.com?part=3D13
