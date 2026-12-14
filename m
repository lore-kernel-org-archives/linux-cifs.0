Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797206795;
	b=krjQTgFClPud6VUasv+bue/WFKu5B3xLqmcWB7oK9epK8xz/Xxun/Ogf7Z6nL5ubTMBu
	 urILexFeu7fbXUD7WsaEWboMCkEPu3H/4+/P7GT0qM9XGjZF3qCNl9gBD+KOIUvv6uEZy
	 H4Xe5uEBBwwGlEJyq/2VgJXxty5m763sUS3GhMJbfj4sQkBsdRlERDFmJCdtO/HiU0N0T
	 qsvjWdduwEsmbDEPDKUE9sxSAP4Egw0i6yi15KTRpWuYBgXltsL0eV4jPDFcNtyy20V3Z
	 nGwBFTgVhNWBnSTI0NXwEZs9hj4CPE+zWquhvfihk10XcvYYWPk2D4lDOhG3R0tjyoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797206795;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=98Zcv9Hcfe2utf01nA55231l0i/EBl7ekP4MyK7WNTw=;
	b=ixrNn43diNR6phaRCtrO5jgNK513/gX8/+8gSbHghjoarBllqdGVN79gaXyEt1D8fwir
	 bnwRVHLGJx7D7KiN004gRXbQclkKYU/JD7YMjIu/ZH8X/sAll5r4XzKIWFanl416gvsk6
	 quS79F465o6aPz0i8XDA9FcUSMfRVA/n6KQrKaRVQwXuiKEenwBVWCyjP0tN9TO4VLsdk
	 VdnCyhZB+eQNeYoVI37xrdKMF4VnmBXR/f5fS19uwQzlU/VaS0snYbveY6jyW4SqKpxfL
	 4Lh9SXpmbQ/zcYkGKLq4zhqe+jC/hyDfwftSATsogypSOdFvA7fmlRwYXHMcsACwcYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RXsSoF3G;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C77A5606A32F
	for <linux-cifs@vger.kernel.org>; Mon, 14 Dec 2026 00:06:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RXsSoF3G
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8495A1F01564;
	Mon, 14 Dec 2026 00:06:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797206795;
	bh=98Zcv9Hcfe2utf01nA55231l0i/EBl7ekP4MyK7WNTw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RXsSoF3GwREgvhDcpLkXGP9ctSLwZxROgHtgEbhiITS7q/q2Oq4XVfq98cEX8dKJt
	 2OjtSFHdsK9qBbOphT0wSAfS/Qy3lwXM72zrZVHghwfa9wwaFSfMtmxOGoR9j0ffrM
	 qbdoTOa7l24o8/20m1luYC4XtPGmHjzv84GoGyiagzrSjXzch6oPcYFh180p7PKXtM
	 z3fnTy8EdFvxdb5IiAdj7Whvz3g1c3aCsX0/wPqUovrl1P2yiLZzzr+j/MG2+TGi8M
	 FxXjcS1UYGHyQcmzjbY2DqTAMcPag9SMqwQx8C/eAB4tMM5TjhHel6WXBIWir1J16H
	 phfvpidVqF2cw==
Message-ID: <sashiko-outbox-267475@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next 12/15] quic: support socket options related to
 settings prior to handshake
Reply-To: sashiko-reviews@lists.linux.dev
To: "Xin Long" <lucien.xin@gmail.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <aa01e235a4b3af32d6c34cf9492e277dc5b878e6.1797120240.git.lucien.xin@gmail.com>
References: <cover.1797120240.git.lucien.xin@gmail.com>
 <aa01e235a4b3af32d6c34cf9492e277dc5b878e6.1797120240.git.lucien.xin@gmail.com>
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
- [Critical] quic: RCU UAF on quic_alpn() in quic_sock_set_alpn() after
  listen(fd, 0)
- [High] quic: local max_data sets sk_rcvbuf up to 2 GiB, bypassing rmem
  limits
- [Medium] quic: server session ticket key on listen socket not
  inherited on accept
- [Medium] quic: local transport param update while establishing
  clobbers negotiated state
- [Medium] quic: remote transport param update zeroes
  cong->max_ack_delay when omitted
- [Medium] quic: small local max_data sets sk_rcvbuf below
  SOCK_MIN_RCVBUF and drops pkts
- [Medium] quic: quic_do_getsockopt() reads optlen as u32 and accepts
  negative lengths
- [Medium] quic: whitespace-only ALPN enables quic_alpn_demux_key with
  empty length
- [Medium] quic: quic_sock_set_config() resets live RTT and ssthresh
  during ESTABLISHING
- [Low] quic: remote max_data and max_stream_data lack
  QUIC_VARINT_8BYTE_MAX bound
- [Low] quic: session ticket key material freed with kfree() not
  kfree_sensitive()
--

commit 3caa139bcedd6cfdf95b5ce507da38bdd4b408f6
Author: Xin Long <lucien.xin@gmail.com>

quic: support socket options related to settings prior to handshake

This patch implements the pre-handshake QUIC socket options
QUIC_SOCKOPT_TRANSPORT_PARAM, QUIC_SOCKOPT_CONFIG, QUIC_SOCKOPT_ALPN,
QUIC_SOCKOPT_TOKEN, and QUIC_SOCKOPT_SESSION_TICKET for setsockopt() and
getsockopt().

> diff --git a/net/quic/socket.c b/net/quic/socket.c
> index 04cb60617a0c5..4eeb942565760 100644
> --- a/net/quic/socket.c
> +++ b/net/quic/socket.c
> @@ -2068,6 +2068,248 @@ static int quic_sock_key_update(struct sock *sk, =
void *kopt, u32 optlen)

[ ... ]

> +	if (p->max_data) {
> +		if (!p->remote && p->max_data > (S32_MAX / 4))
> +			return -EINVAL;
> +		param->max_data =3D p->max_data;
> +	}

[Severity: High]
Can an unprivileged user bypass sysctl_rmem_max and sysctl_quic_rmem[2]
by setting a large local max_data here?

quic_inq_set_param() multiplies p->max_data by 4 and writes it directly to
sk->sk_rcvbuf whenever SOCK_RCVBUF_LOCK is unset, allowing sk->sk_rcvbuf
to reach nearly 2 GiB without CAP_NET_ADMIN.  Because sk_add_backlog() in
quic_packet_rcv() bounds backlog growth solely by sk->sk_rcvbuf, this lets
a local user queue up to ~2 GiB of un-accounted skb memory per socket.
Clamping sk->sk_rcvbuf to sysctl_quic_rmem[2] (as quic_outq_sync_window()
does for sk_sndbuf with sysctl_quic_wmem[2]) would prevent this.

[Severity: Medium]
What happens if a caller sets a small non-zero local max_data (for example
1 to 575 bytes) without SO_RCVBUF?

quic_inq_set_param() sets sk->sk_rcvbuf to p->max_data * 4 without a
SOCK_MIN_RCVBUF floor.  Once sk->sk_rcvbuf falls below a single
skb->truesize, incoming packets and handshake frames are dropped with
-ENOBUFS in quic_packet_backlog_tail() and the connection cannot complete
the handshake.

> +	if (p->max_stream_data_bidi_local) {
> +		if (!p->remote && p->max_stream_data_bidi_local > (S32_MAX / 8))
> +			return -EINVAL;
> +		param->max_stream_data_bidi_local =3D
> +			p->max_stream_data_bidi_local;
> +	}
> +	if (p->max_stream_data_bidi_remote) {
> +		if (!p->remote &&
> +		    p->max_stream_data_bidi_remote > (S32_MAX / 8))
> +			return -EINVAL;
> +		param->max_stream_data_bidi_remote =3D
> +			p->max_stream_data_bidi_remote;
> +	}
> +	if (p->max_stream_data_uni) {
> +		if (!p->remote && p->max_stream_data_uni > (S32_MAX / 8))
> +			return -EINVAL;
> +		param->max_stream_data_uni =3D p->max_stream_data_uni;
> +	}

[Severity: Low]
Should remote max_data and max_stream_data_* values be bounded by
QUIC_VARINT_8BYTE_MAX?

When p->remote is set, values up to U64_MAX are accepted, but
quic_put_var() assumes inputs fit in 62 bits and overwrites the top two
bits with QUIC_VARINT_8BYTE_PREFIX when encoding DATA_BLOCKED or
STREAM_DATA_BLOCKED frames.

[ ... ]

> +static int quic_sock_set_transport_param(struct sock *sk, void *kopt, u3=
2 len)
> +{
> +	struct quic_transport_param param =3D {}, p =3D {};
> +	int err;
> +
> +	if (quic_is_established(sk))
> +		return -EINVAL;
> +
> +	quic_copy_common(&p, sizeof(p), kopt, len);
> +
> +	/* Manually setting remote transport parameters is required only to
> +	 * enable 0-RTT data transmission during handshake initiation.
> +	 */
> +	if (p.remote && !quic_is_establishing(sk))
> +		return -EINVAL;

[Severity: Medium]
Can updating local transport parameters during QUIC_SS_ESTABLISHING
clobber state already negotiated from remote parameters?

If remote parameters have already been applied, a later local update runs
the !p->remote path in quic_inq_set_param(), which unconditionally
overwrites inq->timeout with inq->max_idle_timeout instead of keeping the
smaller remote timeout.  It also skips clearing quic_packet(sk)->taglen
when both peers enabled disable_1rtt_encryption, and resets inq->max_bytes
to inq->max_data even if 0-RTT stream data already advanced inq->highest.

> +	param.remote =3D !!p.remote;
> +	quic_sock_fetch_transport_param(sk, &param);
> +
> +	err =3D quic_param_check_and_copy(&p, &param);
> +	if (err)
> +		return err;
> +
> +	quic_sock_apply_transport_param(sk, &param);
> +	return 0;
> +}

[Severity: Medium]
Does setting remote transport parameters with p.max_ack_delay left as 0
overwrite cong->max_ack_delay with 0?

quic_outq_init() leaves outq->max_ack_delay at 0 while quic_cong_init()
initializes cong->max_ack_delay to QUIC_DEF_ACK_DELAY.  When p.remote is
set and p.max_ack_delay is 0, quic_sock_fetch_transport_param() reads 0
and quic_outq_set_param() assigns cong->max_ack_delay =3D 0, causing
quic_cong_rtt_update() to drop every RTT sample with a non-zero ack_delay.

[ ... ]

> +static int quic_sock_set_config(struct sock *sk, void *kopt, u32 len)
> +{
> +	struct quic_config config =3D {}, c =3D {};
> +	int err;
> +
> +	if (quic_is_established(sk))
> +		return -EINVAL;
> +
> +	quic_copy_common(&c, sizeof(c), kopt, len);
> +
> +	quic_sock_fetch_config(sk, &config);
> +
> +	err =3D quic_config_check_and_copy(&c, &config);
> +	if (err)
> +		return err;
> +
> +	quic_sock_apply_config(sk, &config);
> +	return 0;
> +}

[Severity: Medium]
Does calling QUIC_SOCKOPT_CONFIG during QUIC_SS_ESTABLISHING reset live
RTT measurements and ssthresh even when modifying an unrelated field?

quic_sock_apply_config() unconditionally calls quic_cong_set_srtt() and
quic_cong_set_algo().  After Initial or Handshake ACKs have updated RTT
and set cong->first_rtt_time, this overwrites smoothed_rtt and latest_rtt
back to initial_srtt without clearing first_rtt_time (forcing slow 7/8
EWMA decay and inflating PTO and pacing) and resets cong->ssthresh to
U32_MAX.

> +static int quic_sock_set_alpn(struct sock *sk, u8 *data, u32 len)
> +{
> +	struct quic_data tmp, *alpns =3D quic_alpn(sk);
> +	int err;
> +
> +	if (quic_is_listen(sk))
> +		return -EINVAL;
> +	/* +1 for each name's length byte, +2 for the ProtocolNameList length,
> +	 * matching the extension body the ClientHello parser bounds.
> +	 */
> +	if (!len || len + 1 + sizeof(__be16) > QUIC_ALPN_MAX_LEN)
> +		return -EINVAL;
> +
> +	tmp.len  =3D len + 1;
> +	tmp.data =3D kzalloc(tmp.len, GFP_KERNEL);
> +	if (!tmp.data)
> +		return -ENOMEM;
> +
> +	err =3D quic_data_from_string(&tmp, data, len);
> +	if (err) {
> +		quic_data_free(&tmp);
> +		return err;
> +	}

[Severity: Medium]
Should !tmp.len be rejected after quic_data_from_string()?

For whitespace-only input, quic_data_from_string() returns 0 with
tmp.len =3D=3D 0 while tmp.data remains non-NULL.  Because quic_hash() chec=
ks
quic_alpn(sk)->data rather than len, calling listen() on such a socket
enables the global quic_alpn_demux_key static branch, forcing all incoming
QUIC Initial packets onto the deferred workqueue ALPN parsing path even
though no ALPN was configured.

> +	kfree(alpns->data);
> +	*alpns =3D tmp;
> +	return 0;
> +}

[Severity: Critical]
Can this trigger an RCU use-after-free or slab out-of-bounds read in
quic_listen_sock_lookup() after a listening socket exits listen via
listen(fd, 0)?

quic_inet_listen() handles backlog =3D=3D 0 by calling quic_unhash(sk)
(__sk_nulls_del_node_init_rcu() without synchronize_rcu()) and setting
sk->sk_state =3D QUIC_SS_CLOSED.  An immediate setsockopt(QUIC_SOCKOPT_ALPN)
then passes the quic_is_listen(sk) check and synchronously frees
alpns->data and overwrites *alpns while RCU readers still walk the listen
hash chain:

CPU0                                CPU1
quic_listen_sock_lookup()
  rcu_read_lock()
  sk_nulls_for_each_rcu(tmp, ...)
                                    quic_inet_listen(sk, 0)
                                      quic_unhash(sk)
                                      quic_set_state(sk, QUIC_SS_CLOSED)
                                    quic_sock_set_alpn()
                                      kfree(alpns->data)
                                      *alpns =3D tmp
  quic_data_has(quic_alpn(tmp), ...)
    dereference d1->data            <-- use-after-free

This is reachable by any unprivileged local user alternating listen(fd, 1),
listen(fd, 0), and setsockopt(QUIC_SOCKOPT_ALPN) while sending loopback
Initial packets.  Waiting for an RCU grace period or replacing the ALPN
buffer with RCU-protected allocation and kfree_rcu() would avoid the race.

[ ... ]

> +static int quic_sock_set_session_ticket(struct sock *sk, u8 *data, u32 l=
en)
> +{
> +	if (len < QUIC_TICKET_MIN_LEN || len > QUIC_TICKET_MAX_LEN)
> +		return -EINVAL;
> +
> +	return quic_data_dup(quic_ticket(sk), data, len, GFP_KERNEL);
> +}

[Severity: Medium]
Should a session ticket master key configured on a listening (or
pre-listen) socket be copied to accepted sockets in
quic_accept_sock_init(), or rejected here?

Right now quic_sock_set_session_ticket() succeeds on a listening socket,
but quic_accept_sock_init() copies ALPN, tx_secret[1], events, config, and
transport parameters while omitting quic_ticket(sk).  Accepted sockets
therefore ignore the configured master key and fall back to deriving a
peer-IP-bound key instead.

> @@ -2118,6 +2360,21 @@ int quic_do_setsockopt(struct sock *sk, int optnam=
e, sockptr_t optval,

[ ... ]

> +	case QUIC_SOCKOPT_SESSION_TICKET:
> +		retval =3D quic_sock_set_session_ticket(sk, kopt, optlen);
> +		break;
>  	default:
>  		retval =3D -ENOPROTOOPT;
>  		break;

[Severity: Low]
Should the session ticket key material be scrubbed before freeing kopt
and quic_ticket(sk)->data?

quic_sock_get_session_ticket() clears its stack key buffer with
memzero_explicit(), but QUIC_SOCKOPT_SESSION_TICKET frees kopt in
quic_do_setsockopt(), replaced ticket buffers in quic_data_dup(), and
quic_ticket(sk) in quic_destroy_sock() via plain kfree() instead of
kfree_sensitive().

[ ... ]

> @@ -2284,6 +2675,21 @@ int quic_do_getsockopt(struct sock *sk, int optnam=
e, sockptr_t optval,
>  		retval =3D quic_sock_get_connection_close(sk, len, optval,
>  							optlen);
>  		break;
> +	case QUIC_SOCKOPT_TRANSPORT_PARAM:
> +		retval =3D quic_sock_get_transport_param(sk, len, optval, optlen);
> +		break;
> +	case QUIC_SOCKOPT_CONFIG:
> +		retval =3D quic_sock_get_config(sk, len, optval, optlen);
> +		break;
> +	case QUIC_SOCKOPT_ALPN:
> +		retval =3D quic_sock_get_alpn(sk, len, optval, optlen);
> +		break;
> +	case QUIC_SOCKOPT_TOKEN:
> +		retval =3D quic_sock_get_token(sk, len, optval, optlen);
> +		break;
> +	case QUIC_SOCKOPT_SESSION_TICKET:
> +		retval =3D quic_sock_get_session_ticket(sk, len, optval, optlen);
> +		break;
>  	default:
>  		retval =3D -ENOPROTOOPT;
>  		break;

[Severity: Medium]
Should quic_do_getsockopt() reject negative *optlen values with -EINVAL?

do_sock_getsockopt() leaves *optlen sign validation to ops->getsockopt
handlers, and quic_do_getsockopt() reads *optlen into unsigned u32 len
without checking (int)len < 0.  Passing a negative length such as -1 turns
into 0xffffffffU, bypassing the size checks in these newly added
quic_sock_get_*() handlers and writing to userspace optval instead of
returning -EINVAL.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797120240.gi=
t.lucien.xin@gmail.com?part=3D12
