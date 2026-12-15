Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797347122;
	b=OkajJAFpW8VwUvocVBEx+7gMyKfANgmZabvz1K3UXv59RDTK4JkXR3irD1KIAVZvCwx+
	 6ek1h7VzDfgDDEKILunG0TTZ53myQpLm8nho4+DD1hAOour+QGuztnGqkixY4EoKmmCmA
	 xSv2XhaWCxEiwzDneIV7kip+6TszWjBQrUqKCLXjr5/8N2pecJt4ZGdkhUq0AAB6hC0/d
	 Oqt40PIwlPsOwtGvYEKSOPr1e/EIYQcA32EJiOjez+/nYDKkGRWjkPMZrIL3W8em/HFQs
	 rwdGb26ZFuOgJ4aswb7iBdcCbdHvURD86TH1VK359rn5+ugLumC69ctvjF+UAQdBUGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797347122;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=5QoXdoPwMN4MQxFBhd9ghZWpzh25JUoCapSf594kFOw=;
	b=N2xMEYC2WDOvWCLnvVgJZlwY7jPDHBJIelLMU7GBhg9ZuCS4xyY3BApIgFImAC/2lla2
	 hBW7sdYESwReCQTym+UkIJ12b+ta8BiXzWjTYTardFt2A5INKPw9rpvmZAfRJxKiQTjR2
	 9eTvogHylsZvGGyNAYn5ZtlDRzYNYdbONQY3NdLnw3jYlK7BnyiLoJctr0h3/EHOWoiBF
	 DWOy8il7vG2eYCFLnHvll+xxgE0KslZgneazhxgk24Es/T3OSaLmOdvEtxXj/cx1/1/uU
	 aXgh0/jBvdS1NUtzwWWWkl+2IIExemMdZb/XwYp5XE6y1UiDib+tuK7JeWEW3dliSnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cA3cIe7A;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FF5A606A680;
	Tue, 15 Dec 2026 15:05:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cA3cIe7A
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2D0711F01568;
	Tue, 15 Dec 2026 15:05:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797347122;
	bh=5QoXdoPwMN4MQxFBhd9ghZWpzh25JUoCapSf594kFOw=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=cA3cIe7ASjtni+Ri4nKWfA7/cp0dYDKtPpo5JhWdq0laKfVLaaiTmXBrRZ7mk/QCB
	 vP9Z1Gz2/Yyg2J7NASQ0NSHZ7tiZBssQapBQtej5X9Cmgbl/Ul4aJkgG7YAT3Zjbj1
	 vfP2j/nsaN70wU77EcIx7+thLQexIee2Fizvew1VMCzf3Nx9zExT9GNP/2LFyhuYXI
	 3MRNxlgFKhjTsdiCc0oReGsffVFyU3EZsvB/mhqEUPvllOYZZtQx17H8FIBFv947n1
	 9A0r+8ZaceK66DkXDrWMyHQKvUVKBNh/DK/3Y2FZMkMFXlgweDqa69ZC1PXMpIYwxb
	 JdyXYCSyvM8iw==
Subject: Re: [PATCH net-next 12/15] quic: support socket options related to
 settings prior to handshake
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
Date: Tue, 15 Dec 2026 15:05:19 +0000
Message-ID: <179734711976.3136.8047336832620412096@kernel.org>
In-Reply-To: <aa01e235a4b3af32d6c34cf9492e277dc5b878e6.1797120240.git.lucien.xin@gmail.com>
References: <aa01e235a4b3af32d6c34cf9492e277dc5b878e6.1797120240.git.lucien.xin@gmail.com>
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

Thank you for your contribution! Sashiko AI review found 10 potential
issue(s) to consider.

Critical: 0 =C2=B7 High: 2 =C2=B7 Medium: 6 =C2=B7 Low: 2

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] quic_sock_set_alpn() (net/quic/socket.c:2252) frees the old ALPN
  buffer straight away with kfree(alpns->data) at line 2276.
- [High] quic: local max_data sets sk_rcvbuf up to 2 GiB, bypassing rmem
  limits
- [Medium] quic_sock_set_config() (net/quic/socket.c:2232) rejects only
  quic_is_established(), so it runs on ESTABLISHING sockets: connecting=E2=80=
=A6
- [Medium] QUIC_SOCKOPT_TRANSPORT_PARAM (quic_sock_set_transport_param,
  net/quic/socket.c:2154) lets userspace apply remote transport=E2=80=A6
- [Medium] quic: server session ticket key on listen socket not inherited
  on accept
- [Medium] quic: small local max_data sets sk_rcvbuf below
  SOCK_MIN_RCVBUF and drops pkts
- [Medium] quic: whitespace-only ALPN enables quic_alpn_demux_key with
  empty length
- [Medium] quic: quic_do_getsockopt() reads optlen as u32 and accepts
  negative lengths
- [Low] The commit message acts as the UAPI description for the new
  options, but it states one bound wrongly and leaves out several limits=E2=
=80=A6
- [Low] quic: session ticket key material freed with kfree() not
  kfree_sensitive()

--

quic: support socket options related to settings prior to handshake

This patch adds setsockopt/getsockopt handlers for
QUIC_SOCKOPT_TRANSPORT_PARAM, QUIC_SOCKOPT_CONFIG, QUIC_SOCKOPT_ALPN,
QUIC_SOCKOPT_TOKEN and QUIC_SOCKOPT_SESSION_TICKET. These options
configure a QUIC socket before the handshake begins.

> diff --git a/net/quic/socket.c b/net/quic/socket.c
> index 04cb60617a0c5..4eeb942565760 100644
> --- a/net/quic/socket.c
> +++ b/net/quic/socket.c

[ ... ]

> +static int quic_sock_set_transport_param(struct sock *sk, void *kopt, u32 =
len)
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
> +
> +	param.remote =3D !!p.remote;
> +	quic_sock_fetch_transport_param(sk, &param);
> +
> +	err =3D quic_param_check_and_copy(&p, &param);
> +	if (err)
> +		return err;
> +
> +	quic_sock_apply_transport_param(sk, &param);

[Severity: Medium]
quic: whitespace-only ALPN enables quic_alpn_demux_key with empty length

Consequence and blast radius: Breaks the struct quic_data invariant (len =3D=
=3D 0 implying data =3D=3D NULL), silently accepts empty whitespace-only ALPN=
 strings instead of rejecting them with -EINVAL, and causes listen() to activ=
ate the global quic_alpn_demux_key static branch even though the socket has n=
o effective ALPN (len =3D=3D 0). While enabled, quic_alpn_demux_key forces ev=
ery incoming QUIC Initial packet on all listening sockets across all network =
namespaces onto the deferred workqueue plus Initial decryption and ClientHell=
o ALPN parsing slow path, and drops pre-accept 0-RTT packets in quic_packet_l=
isten_process().
Actor, privilege, and threat-model boundary: Any local user able to create an=
d listen on a QUIC socket. No security boundary is crossed because any local =
user can already enable quic_alpn_demux_key by setting a valid non-empty ALPN.
Likelihood, trigger preconditions, and confidence: High confidence; triggered=
 whenever an application passes a whitespace-only string (e.g. a single space=
 with len >=3D 1) to QUIC_SOCKOPT_ALPN before calling listen().

Code proof:
1. In quic_sock_set_alpn() (net/quic/socket.c:2262-2277), len >=3D 1 passes t=
he length check, tmp.data is allocated via kzalloc(len + 1, GFP_KERNEL), and =
quic_data_from_string(&tmp, data, len) is called.
2. In quic_data_from_string() (net/quic/common.c:533-540), leading spaces are=
 skipped; if the input contains only spaces, the loop breaks immediately with=
 to->len =3D=3D 0 and returns 0, leaving tmp.data non-NULL.
3. quic_sock_set_alpn() does not check !tmp.len, so it stores tmp.data !=3D N=
ULL with tmp.len =3D=3D 0 into *quic_alpn(sk). Both quic_listen_sock_lookup()=
 (net/quic/socket.c:277) and quic_sock_get_alpn() (net/quic/socket.c:2548) ch=
eck alpns->len and treat the socket as having no ALPN.
4. However, quic_hash() (net/quic/socket.c:666-667) tests if (quic_alpn(sk)->=
data) and calls static_branch_inc(&quic_alpn_demux_key), activating deferred =
workqueue ALPN parsing (net/quic/packet.c:1013-1029) and pre-accept 0-RTT dro=
ps (net/quic/packet.c:975-979) globally. Verified unchanged through series en=
d.

[Severity: Medium]
quic: server session ticket key on listen socket not inherited on accept

Consequence and blast radius: A server configuring a custom session-ticket ma=
ster key on a listening socket (or prior to listen()) receives a silent succe=
ss return (0), yet accepted sockets never inherit the key and silently fall b=
ack to peer-IP-derived keys, breaking server-wide ticket keys and resumption =
across peer IP changes unless configured per accepted socket. No crash, memor=
y corruption, or security boundary violation occurs because accepted sockets =
fall back to a derived key. Actor and privilege: Local server application con=
figuring a QUIC listening socket. Likelihood and preconditions: Deterministic=
 whenever QUIC_SOCKOPT_SESSION_TICKET is set on a listening or pre-listen soc=
ket.

Code proof:
1. quic_sock_set_session_ticket() (net/quic/socket.c:2305-2311) has no state =
restriction and stores the provided master key in quic_ticket(sk) on listenin=
g or pre-listen sockets, returning 0.
2. Every other pre-handshake server socket option configured on a listening s=
ocket (ALPN, tx_secret[1], events, config, and transport_param) is copied to =
the accepted socket in quic_accept_sock_init() (net/quic/socket.c:1621-1636),=
 but quic_ticket(sk) is never copied.
3. quic_sock_get_session_ticket() (net/quic/socket.c:2593-2594) returns -EPIP=
E on listening sockets, and nowhere in the tree (verified through series end =
commit 7f92a82df190) is quic_ticket(listen_sk) read or duplicated onto accept=
ed sockets, leaving quic_ticket(nsk)->len =3D=3D 0 so accepted sockets ignore=
 the configured key and derive a peer-IP-bound key instead.

[Severity: Medium]
This allows remote parameters to be applied during ESTABLISHING and
local parameters to be applied more than once. quic_inq_set_param()
updates the receive-side state step by step rather than recomputing it.
Is the resulting state still correct after repeated applications?

The remote branch only ever lowers the timeout and only ever clears
taglen. The local branch overwrites the timeout:

net/quic/inqueue.c:quic_inq_set_param() {
    ...
		if (p->max_idle_timeout &&
		    (!inq->max_idle_timeout ||
		     p->max_idle_timeout < inq->max_idle_timeout))
			inq->timeout =3D p->max_idle_timeout;

		if (inq->disable_1rtt_encryption && p->disable_1rtt_encryption)
			quic_packet(sk)->taglen =3D 0;
		return;
    ...
	inq->timeout =3D inq->max_idle_timeout;
    ...
}

Three sequences look problematic.

Suppose cached 0-RTT remote params with disable_1rtt_encryption are
pushed here, and the peer's real params, applied later through
QUIC_SOCKOPT_TRANSPORT_PARAM_EXT, don't carry it. taglen then stays 0,
because only quic_packet_init() sets it back to QUIC_TAG_LEN. Would
1-RTT packets then be sent and received without protection, even though
that was never negotiated?

Suppose the cached remote max_idle_timeout R1 is below the local value L,
and the real remote value R2 is >=3D L or 0. inq->timeout stays at R1
instead of min(L, R2). Can the idle timer close the connection too
early in that case?

A local TRANSPORT_PARAM call after remote params were applied takes the
local branch, which assigns inq->timeout =3D inq->max_idle_timeout. The
notes say local updates during ESTABLISHING are intended, and an
all-zero call re-applies the fetched values. Does this drop the min
with the peer's idle timeout, so the connection stays alive past the
negotiated value?

> +	return 0;
> +}
> +
> +/* Validate and copy configs. */
> +static int quic_config_check_and_copy(struct quic_config *c,
> +				      struct quic_config *config)
> +{

[ ... ]

> +	if (c->initial_smoothed_rtt) {
> +		if (c->initial_smoothed_rtt < QUIC_RTT_MIN ||
> +		    c->initial_smoothed_rtt > QUIC_RTT_MAX)
> +			return -EINVAL;
> +		config->initial_smoothed_rtt =3D c->initial_smoothed_rtt;
> +	}

[Severity: Medium]
quic: small local max_data sets sk_rcvbuf below SOCK_MIN_RCVBUF and drops pkts

Consequence and blast radius: Setting a small non-zero local max_data (which =
is valid per RFC 9000) shrinks sk->sk_rcvbuf below SOCK_MIN_RCVBUF and below =
a single skb->truesize, causing incoming packets, handshake frames, datagrams=
, and events on that socket to be dropped with -ENOBUFS / QUIC_MIB_PKT_RCVDRO=
P and wedging the connection so even the handshake cannot complete. Impact is=
 confined to the caller's own socket with no kernel crash or memory corruptio=
n. Actor and privilege: Any local application configuring its own QUIC socket=
 via QUIC_SOCKOPT_TRANSPORT_PARAM without SO_RCVBUF. Likelihood and precondit=
ions: Deterministic whenever a small local max_data (e.g. 1..575 bytes) is se=
t on a socket without SOCK_RCVBUF_LOCK.

Code proof:
1. quic_param_check_and_copy() (net/quic/socket.c:2106-2110) only checks the =
upper bound !p->remote && p->max_data > (S32_MAX / 4) and imposes no lower bo=
und on local max_data.
2. quic_sock_apply_transport_param() calls quic_inq_set_param() (net/quic/inq=
ueue.c:647-648), which executes WRITE_ONCE(sk->sk_rcvbuf, (int)p->max_data * =
4) whenever SOCK_RCVBUF_LOCK is not set, without clamping to SOCK_MIN_RCVBUF.
3. When sk->sk_rcvbuf is smaller than a single skb->truesize or frame length,=
 sk_add_backlog(sk, skb, READ_ONCE(sk->sk_rcvbuf)) (net/quic/socket.c:144, ne=
t/quic/packet.c:557) and sk_rmem_alloc_get(sk) + len > sk->sk_rcvbuf checks i=
n quic_packet_deferred_schedule() (net/quic/packet.c:267), quic_packet_backlo=
g_tail() (net/quic/packet.c:1429), quic_inq_handshake_recv() (net/quic/inqueu=
e.c:493), quic_inq_stream_recv() (net/quic/inqueue.c:210), quic_inq_event_rec=
v() (net/quic/inqueue.c:666), and quic_inq_dgram_recv() (net/quic/inqueue.c:7=
03) reject incoming packets and events with -ENOBUFS.

[Severity: High]
quic: local max_data sets sk_rcvbuf up to 2 GiB, bypassing rmem limits

Consequence and blast radius: Sets sk->sk_rcvbuf up to 2,147,483,644 bytes (~=
2 GiB), bypassing sysctl_rmem_max and sysctl_quic_rmem[2] (default 4 MiB). Be=
cause sk_add_backlog() in quic_packet_rcv() and quic_accept_sock_exists() che=
cks only READ_ONCE(sk->sk_rcvbuf) without __sk_rmem_schedule() or sysctl_quic=
_mem enforcement, up to ~2 GiB of un-accounted skb memory per socket can accu=
mulate in sk->sk_backlog while lock_sock(sk) is held, and per-socket receive =
thresholds (QUIC_RCVBUF_OOO_LIMIT, quic_inq_stream_recv(), and quic_request_s=
ock_backlog_tail()) are inflated to ~1.5-2 GiB, enabling local OOM denial of =
service.
Actor, privilege, and threat-model boundary: Any unprivileged local user can =
create an AF_INET or AF_INET6 IPPROTO_QUIC socket (registered in quic_protosw=
_init() with no capability check) and invoke setsockopt(SOL_QUIC, QUIC_SOCKOP=
T_TRANSPORT_PARAM). This crosses the Linux kernel threat-model capability bou=
ndary by allowing unprivileged users without CAP_NET_ADMIN to bypass the memo=
ry buffer ceiling enforced by SO_RCVBUF / SO_RCVBUFFORCE.
Likelihood, trigger preconditions, and confidence: High confidence and determ=
inistically reachable via a single setsockopt() call on any newly created QUI=
C socket (where SOCK_RCVBUF_LOCK is unset), though sustaining backlog growth =
requires incoming packets while lock_sock(sk) is held.

Code proof:
1. In quic_param_check_and_copy() (net/quic/socket.c:2106-2110), local p->max=
_data is validated only against S32_MAX / 4 (536,870,911 bytes).
2. quic_sock_set_transport_param() calls quic_sock_apply_transport_param() ->=
 quic_inq_set_param() (net/quic/inqueue.c:647-648), which executes WRITE_ONCE=
(sk->sk_rcvbuf, (int)p->max_data * 4) whenever SOCK_RCVBUF_LOCK is not set, w=
ithout clamping against sysctl_quic_rmem[2] (net/quic/protocol.c:484-486) or =
sysctl_rmem_max, unlike sk->sk_sndbuf in quic_outq_sync_window() (net/quic/ou=
tqueue.c:1064) which clamps to READ_ONCE(sysctl_quic_wmem[2]).
3. In net/quic/packet.c:555-557 and net/quic/socket.c:142-144, sk_add_backlog=
(sk, skb, READ_ONCE(sk->sk_rcvbuf)) bounds backlog queuing exclusively by sk-=
>sk_rcvbuf. Verified no follow-up patch in the series changes this behavior.

[ ... ]

> +	if (c->plpmtud_probe_interval) {
> +		if (c->plpmtud_probe_interval < QUIC_MIN_PROBE_TIMEOUT ||
> +		    c->plpmtud_probe_interval >
> +		    U32_MAX / QUIC_PMTUD_RAISE_TIMER_FACTOR)
> +			return -EINVAL;
> +		config->plpmtud_probe_interval =3D c->plpmtud_probe_interval;
> +	}

[Severity: Low]
This isn't a bug, but the commit message describes initial_smoothed_rtt
as:

      at least QUIC_RTT_MIN (1000)
      less than QUIC_RTT_MAX (6000000)

The check above only rejects values greater than QUIC_RTT_MAX, so
6000000 is accepted. Should the text say "at most"?

The commit message serves as the UAPI description for these options,
but it leaves out several limits the code enforces.

plpmtud_probe_interval is capped at U32_MAX /
QUIC_PMTUD_RAISE_TIMER_FACTOR here.

For local (remote =3D=3D 0) parameters, quic_param_check_and_copy() rejects
max_data > S32_MAX / 4, max_stream_data_* > S32_MAX / 8, and
max_streams_bidi/uni > QUIC_MAX_STREAMS.

The commit message gives only the defaults for these fields.
Documentation/networking/quic.rst at the end of the series doesn't list
the caps either. Could these limits be documented?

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

[Severity: Medium]
Only quic_is_established() is rejected, so this also runs on
ESTABLISHING sockets. That covers connecting clients and accepted server
sockets while the handshake is in progress.

quic_sock_apply_config() calls the congestion helpers whether or not
the caller changed those fields:

	quic_cong_set_srtt(cong, config->initial_smoothed_rtt);
	quic_cong_set_algo(cong, config->congestion_control_algo);

Those helpers reinitialize the live state:

net/quic/cong.c:quic_cong_set_algo() {
	...
	cong->algo =3D algo;
	cong->ssthresh =3D U32_MAX;
	cong->ops =3D &quic_congs[algo];
	cong->ops->on_init(cong);
}

quic_cong_set_srtt() also overwrites latest_rtt, smoothed_rtt and
rttvar with the initial value and recomputes the PTO.

Suppose a CONFIG call during the handshake only changes an unrelated
field, such as stream_data_nodelay or keepalive_probe_interval. Does it
discard the RTT estimate taken from Initial/Handshake ACKs and undo any
ssthresh reduction from loss or ECN?

The commit message says CONFIG is meant to configure the connection
before the handshake. Should the state check enforce that? Or should
the congestion state only be reset when those fields actually change?

> +	return 0;
> +}
> +
> +static int quic_sock_set_alpn(struct sock *sk, u8 *data, u32 len)
> +{
> +	struct quic_data tmp, *alpns =3D quic_alpn(sk);
> +	int err;
> +
> +	if (quic_is_listen(sk))
> +		return -EINVAL;

[ ... ]

> +	kfree(alpns->data);
> +	*alpns =3D tmp;
> +	return 0;
> +}

[Severity: High]
Can this free the ALPN buffer while quic_listen_sock_lookup() is still
reading it?

The quic_is_listen() check is the only guard. A listening socket can
leave the listen state through listen(fd, 0):

net/quic/protocol.c:quic_inet_listen() {
	...
		if (quic_is_listen(sk)) {
			/* Exit listen state if backlog is zero. */
			err =3D 0;
			goto free;
		}
	...
free:
	sk->sk_prot->unhash(sk);
	quic_set_state(sk, QUIC_SS_CLOSED);
	...
}

quic_unhash() uses __sk_nulls_del_node_init_rcu(). Nothing waits for a
grace period before the socket lock is released.

quic_listen_sock_lookup() reads the listener's ALPN under
rcu_read_lock() only, before it takes any reference:

	alpn_match =3D (!alpns->data || !quic_alpn(tmp)->len);
	...
	if (quic_data_has(quic_alpn(tmp), &alpn)) {

That seems to allow this sequence:

CPU1 (softirq)                     CPU2 (socket owner)
quic_listen_sock_lookup()
  finds sk in listen hash
                                   listen(fd, 0)
                                     unhash, QUIC_SS_CLOSED
                                   setsockopt(QUIC_SOCKOPT_ALPN)
                                     quic_is_listen() is false
                                     kfree(alpns->data)
  quic_data_has(quic_alpn(tmp), ...)
    reads freed buffer

"*alpns =3D tmp" also stores data and len separately. Could the reader
pair the new len with the old pointer, or the reverse, and read past the
end of a buffer?

quic_sock_destruct() already defers this free for these readers:

	/* Deferred ALPN free for RCU readers in quic_listen_sock_lookup(). */
	quic_data_free(quic_alpn(sk));

The notes with this patch cover inet_shutdown() and quic_disconnect(),
but not listen(fd, 0), which does move the socket to QUIC_SS_CLOSED.

Should the old buffer be freed only after an RCU grace period here?
Should data and len also be published together so readers see a
matching pair?

[ ... ]

> @@ -2247,6 +2504,140 @@ static int quic_sock_get_connection_close(struct so=
ck *sk, u32 len,
>  	return 0;
>  }
> =20
> +static int quic_sock_get_transport_param(struct sock *sk, u32 len,
> +					 sockptr_t optval, sockptr_t optlen)
> +{
> +	struct quic_transport_param param =3D {};
> +
> +	if (len > sizeof(param))
> +		len =3D sizeof(param);
> +
> +	if (copy_from_sockptr(&param, optval, len))
> +		return -EFAULT;
> +
> +	quic_sock_fetch_transport_param(sk, &param);
> +
> +	if (copy_to_sockptr(optlen, &len, sizeof(len)) ||
> +	    copy_to_sockptr(optval, &param, len))
> +		return -EFAULT;
> +	return 0;
> +}
> +
> +static int quic_sock_get_config(struct sock *sk, u32 len, sockptr_t optval,
> +				sockptr_t optlen)
> +{
> +	struct quic_config config =3D {};
> +
> +	if (len > sizeof(config))
> +		len =3D sizeof(config);
> +
> +	quic_sock_fetch_config(sk, &config);
> +	if (copy_to_sockptr(optlen, &len, sizeof(len)) ||
> +	    copy_to_sockptr(optval, &config, len))
> +		return -EFAULT;
> +	return 0;
> +}
> +
> +static int quic_sock_get_alpn(struct sock *sk, u32 len, sockptr_t optval,
> +			      sockptr_t optlen)
> +{
> +	struct quic_data *alpns =3D quic_alpn(sk);
> +	u8 data[QUIC_ALPN_MAX_LEN];
> +	int err;
> +
> +	if (!alpns->len) {
> +		len =3D 0;
> +		goto out;
> +	}
> +	if (len < alpns->len - 1)
> +		return -EINVAL;
> +
> +	len =3D QUIC_ALPN_MAX_LEN;
> +	err =3D quic_data_to_string(data, &len, alpns);
> +	if (err)
> +		return err;
> +
> +out:
> +	if (copy_to_sockptr(optlen, &len, sizeof(len)) ||
> +	    copy_to_sockptr(optval, data, len))
> +		return -EFAULT;
> +	return 0;
> +}
> +
> +static int quic_sock_get_token(struct sock *sk, u32 len, sockptr_t optval,
> +			       sockptr_t optlen)
> +{
> +	struct quic_data *token =3D quic_token(sk);
> +
> +	if (quic_is_serv(sk) || len < token->len)
> +		return -EINVAL;
> +	len =3D token->len;
> +
> +	if (copy_to_sockptr(optlen, &len, sizeof(len)) ||
> +	    copy_to_sockptr(optval, token->data, len))
> +		return -EFAULT;
> +	return 0;
> +}
> +
> +#define QUIC_TICKET_MASTER_KEY_LEN		64
> +
> +static int quic_sock_get_session_ticket(struct sock *sk, u32 len,
> +					sockptr_t optval, sockptr_t optlen)
> +{
> +	u8 *ticket =3D quic_ticket(sk)->data, key[QUIC_TICKET_MASTER_KEY_LEN];
> +	u32 tlen =3D quic_ticket(sk)->len;
> +	struct quic_crypto *crypto;
> +	union quic_addr a;
> +	int err;
> +
> +	if (quic_is_listen(sk))
> +		return -EPIPE;
> +
> +	if (!quic_is_serv(sk)) {
> +		/* For clients, retrieve the received TLS NewSessionTicket
> +		 * message after the handshake completes, or the session data
> +		 * while the handshake is in progress.
> +		 */
> +		crypto =3D quic_crypto(sk, QUIC_CRYPTO_APP);
> +		if (!quic_is_establishing(sk) && !crypto->ticket_ready)
> +			tlen =3D 0;
> +		goto copy;
> +	}
> +
> +	if (quic_is_closed(sk))
> +		return -EPIPE;
> +
> +	/* For servers, return the master key used for session resumption. If
> +	 * already set, use it. Otherwise, derive key using the peer address.
> +	 */
> +	if (!tlen) {
> +		crypto =3D quic_crypto(sk, QUIC_CRYPTO_INITIAL);
> +		memcpy(&a, quic_path_daddr(quic_paths(sk), 0), sizeof(a));
> +		a.v4.sin_port =3D 0;
> +		ticket =3D key;
> +		tlen =3D QUIC_TICKET_MASTER_KEY_LEN;
> +		err =3D quic_crypto_derive_secret(crypto, &a, sizeof(a),
> +						"session_ticket", ticket, tlen);
> +		if (err)
> +			goto out;
> +	}
> +
> +copy:
> +	if (len < tlen) {
> +		err =3D -EINVAL;
> +		goto out;
> +	}
> +	len =3D tlen;
> +
> +	err =3D 0;
> +	if (copy_to_sockptr(optlen, &len, sizeof(len)) ||
> +	    copy_to_sockptr(optval, ticket, len))
> +		err =3D -EFAULT;
> +out:
> +	memzero_explicit(key, sizeof(key));
> +	return err;
> +}
> +
>  /**
>   * quic_do_getsockopt - get a QUIC socket option
>   * @sk: socket to query

[Severity: Medium]
quic: quic_do_getsockopt() reads optlen as u32 and accepts negative lengths

Consequence and blast radius: Passing a negative *optlen to getsockopt(SOL_QU=
IC, ...) silently succeeds and writes option bytes into userspace optval inst=
ead of returning -EINVAL, violating the POSIX/Linux getsockopt(2) UAPI contra=
ct across all five newly added quic_sock_get_* handlers (as well as the four =
earlier handlers). No kernel memory corruption or kernel OOB read occurs beca=
use each handler caps or compares copies against kernel buffer sizes, though =
userspace callers expecting -EINVAL on negative optlen can have their buffer =
overwritten. Actor and privilege: Any unprivileged local user calling getsock=
opt(SOL_QUIC, ...). Likelihood and preconditions: Deterministic whenever nega=
tive *optlen is passed to getsockopt(SOL_QUIC, ...). Note on preexisting stat=
us: At Baseline SHA (82560a7ce5dd), quic_do_getsockopt() was a stub returning=
 -EOPNOTSUPP; the unchecked u32 len read was introduced in earlier series pat=
ch 6f3ce0d520fd after Baseline SHA, and this patch adds five new handlers dep=
ending on it.

Code proof:
1. QUIC sockets use ops->getsockopt (sock_common_getsockopt -> quic_getsockop=
t -> quic_do_getsockopt), where do_sock_getsockopt() (net/socket.c:2498-2505)=
 passes optlen directly to the protocol handler without checking *optlen < 0.
2. quic_do_getsockopt() (net/quic/socket.c:2658-2661) reads optlen into unsig=
ned u32 len without rejecting (int)len < 0.
3. A negative value like -1 becomes 0xffffffffU, which is clamped to sizeof(s=
truct) in quic_sock_get_transport_param() and quic_sock_get_config() and bypa=
sses len < required_len checks in quic_sock_get_alpn(), quic_sock_get_token()=
, and quic_sock_get_session_ticket(), returning 0 instead of -EINVAL.

[ ... ]

> @@ -2118,6 +2360,21 @@ int quic_do_setsockopt(struct sock *sk, int optname,=
 sockptr_t optval,
>  	case QUIC_SOCKOPT_KEY_UPDATE:
>  		retval =3D quic_sock_key_update(sk, kopt, optlen);
>  		break;
> +	case QUIC_SOCKOPT_TRANSPORT_PARAM:
> +		retval =3D quic_sock_set_transport_param(sk, kopt, optlen);
> +		break;
> +	case QUIC_SOCKOPT_CONFIG:
> +		retval =3D quic_sock_set_config(sk, kopt, optlen);
> +		break;
> +	case QUIC_SOCKOPT_ALPN:
> +		retval =3D quic_sock_set_alpn(sk, kopt, optlen);
> +		break;
> +	case QUIC_SOCKOPT_TOKEN:
> +		retval =3D quic_sock_set_token(sk, kopt, optlen);
> +		break;
> +	case QUIC_SOCKOPT_SESSION_TICKET:
> +		retval =3D quic_sock_set_session_ticket(sk, kopt, optlen);
> +		break;
>  	default:
>  		retval =3D -ENOPROTOOPT;
>  		break;

[Severity: Low]
quic: session ticket key material freed with kfree() not kfree_sensitive()

Consequence and blast radius: Defense-in-depth hardening gap against cryptogr=
aphic key-material data remanence in kernel slab memory; does not cross a sec=
urity boundary on its own without a separate uninitialized-memory disclosure =
bug, so calibrated at Low per the kernel threat model and crypto zeroization =
guidelines. Actor and privilege: Any server setting a session-ticket master k=
ey or client setting TLS resumption data via QUIC_SOCKOPT_SESSION_TICKET. Lik=
elihood and preconditions: Happens on every setsockopt(QUIC_SOCKOPT_SESSION_T=
ICKET) call, overwrite, and socket teardown.

Code proof:
1. This patch introduces QUIC_SOCKOPT_SESSION_TICKET, which carries server se=
ssion-ticket master keys and client TLS session resumption data containing re=
sumption secrets. In quic_sock_get_session_ticket() (net/quic/socket.c:2637),=
 the author explicitly scrubs the derived stack master key with memzero_expli=
cit(key, sizeof(key)), and in follow-up patch 13 (1c4982587aaf), quic_do_sets=
ockopt() explicitly scrubs kopt with memzero_explicit(kopt, optlen) for QUIC_=
SOCKOPT_CRYPTO_SECRET.
2. However, for QUIC_SOCKOPT_SESSION_TICKET, quic_do_setsockopt() (net/quic/s=
ocket.c:2375-2383) frees kopt with plain kfree(kopt) without memzero_explicit=
(), quic_sock_set_session_ticket() stores the key material in quic_ticket(sk)=
 via quic_data_dup() (net/quic/common.c:406) which frees overwritten buffers =
with plain kfree(to->data), and quic_destroy_sock() (net/quic/socket.c:516) f=
rees quic_ticket(sk) via quic_data_free() (plain kfree()).

--=20
Sashiko AI review =C2=B7 https://netdev-ai.bots.linux.dev/sashiko/#/patchset/=
cover.1797120240.git.lucien.xin%40gmail.com
