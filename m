Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797206794;
	b=AkscCEnNBdBBb+iEqB9010mplEqcWK+3nmpEv+KScx9ZwzV8mHP6ZsTd4rz4/PShktk4
	 qXS405ryq1ZmJk6KVglnRBvlby/3vk+4lgzKZkb1rPT6GyMGBSYgxzFGV54MuTQONv6+X
	 CKHv/sILlZiO88OahzdDAFSbp9xPej/CZeyWuBTO3vT66d2vF77/fudKEKe9EiGX57Fuy
	 tIxAdHRu8WdAlX7vzEfmJsi+qMJqc7t+5Dr1nsjZhBIg5+gRttRmd8KPUPEo+H8anVHV5
	 xXzmUWx8eSjEo0/LJfDRmkmiwYrNerN16Rn+I+AUxh8486/b0xvzerldf8wTmQjHuOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797206794;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=4U824ICKwMaPPOi8IeHhrzpZbfp24zCtf07M0FCAtY4=;
	b=vYhTawpZR0azBKnjAVXXN7MVK4Frfsd5Dwabb5eHbex1/v7P9t/PopDu61lBHmD/LPNK
	 6Rbzr57MaLRMX78ahF1swJMdyehSMqBXgtmqvyVu4IUOB11gnBma/i6gys1xjzgYMrRF2
	 c4AGH5i8q9pA+I//fRPBuNVHO8eWSTWCsVPvpIwtOJmbI/P4GINrPW0kNxf+b2ca9KSGH
	 yN2YcTLWrcP3IB7Kn93haXb3jRCDvg4QC1nyDwMnZO4clRUx5TmTjh1nqSEC5Q5jCF0vh
	 kkV+xA5Iqvfr8V+Xp2uwoqrTW45OiOWlI/pQ4mmjgLmGFMsVBuKm0+9YcwM5+sBVSSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PZBQw15m;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 003D5606A327
	for <linux-cifs@vger.kernel.org>; Mon, 14 Dec 2026 00:06:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PZBQw15m
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B29341F00936;
	Mon, 14 Dec 2026 00:06:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797206793;
	bh=4U824ICKwMaPPOi8IeHhrzpZbfp24zCtf07M0FCAtY4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PZBQw15m5+ILe1OZC8gtV1M3xhOu0ct3Paxw6yiTXCLm5CgNvjMmLM9GihiddxEOs
	 Z1mq6zaUpXvq+7Nlbd4Mz1anYtVTa4ErbSIb9RVxjGoGRlx5BYbMCDLS7bocx8tEz4
	 OoNlPORyuhsprWizg5bGydVcF3dv82Fp/jGzYJIlorO9sjX2LH7X4qiagm/VTkaWMq
	 84LLuTpPD3pNAE41c+va5VPD01O8zmKrXLPh6oNUkDevLsZ5rqOBkx9h+oq6xoXdC+
	 6W28f7CF0G/7fkDBhGde17coBo1oKXztF01ZpNvjOeZxDWfDNr6st7m1b0lC75Fiwu
	 BB7jiWuH1YVkg==
Message-ID: <sashiko-outbox-267472@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next 09/15] quic: support
 bind/listen/connect/accept/close()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Xin Long" <lucien.xin@gmail.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <2669ef6a72ee8334b3066519943062c8f3ab1e15.1797120240.git.lucien.xin@gmail.com>
References: <cover.1797120240.git.lucien.xin@gmail.com>
 <2669ef6a72ee8334b3066519943062c8f3ab1e15.1797120240.git.lucien.xin@gmail.com>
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

Thank you for your contribution! Sashiko AI review found 12 potential
issues to consider:
- [High] quic: unreset packet->path on listen(0) corrupts connect()
  routing and unhashing
- [High] quic: uncleaned sk_tsq_flags after sk_clone() in quic_accept()
  causes refcount UAF
- [Medium] quic: missing port 0 and IPv4 broadcast/zeronet checks in
  user addr validation
- [Medium] quic: missing sk_dev_equal_l3scope() check in
  quic_v6_get_user_addr()
- [Medium] quic: missing sk_family and ipv6_only_sock checks for
  SO_REUSEPORT in quic_hash()
- [Medium] quic: incomplete address, route, and timer rollback on
  quic_connect() error paths
- [Medium] quic: premature CID publish and unlocked teardown on
  quic_accept_sock_setup() error
- [Medium] quic: lockless u64 and state/err reads in quic_inet_poll()
  and quic_outq_wspace()
- [Medium] quic: unprotected path[0] clearing in quic_destroy_sock()
  races with RCU lookups
- [Medium] quic: O(N) wildcard SO_REUSEPORT scan in
  quic_listen_sock_lookup()
- [Medium] quic: unconditional global quic_alpn_demux_key activation in
  quic_hash()
- [Medium] quic: listening sock lock held across crypto setup and replay
  in quic_accept()
--

commit 881d96c058baaca092cd14d9bdf6985b73b3684b
Author: Xin Long <lucien.xin@gmail.com>

quic: support bind/listen/connect/accept/close()

This patch implements bind(), listen(), connect(), accept(), poll(),
close(), and shutdown() for QUIC sockets, along with SO_REUSEPORT
support in listener hashing and lookup.

> diff --git a/net/quic/family.c b/net/quic/family.c
> index 61fc730d2a415..9e118da14df59 100644
> --- a/net/quic/family.c
> +++ b/net/quic/family.c
> @@ -266,6 +266,125 @@ static u8 quic_v6_get_msg_ecn(struct sk_buff *skb)
>  	return (ipv6_get_dsfield(ipv6_hdr(skb)) & INET_ECN_MASK);
>  }
> =20
> +static int quic_v4_get_user_addr(struct sock *sk, union quic_addr *a,
> +				 struct sockaddr *addr, int addr_len, bool bind,
> +				 bool any)
> +{
> +	struct net *net =3D sock_net(sk);
> +	__be32 s_addr;
> +	bool is_any;
> +	int tb_id;
> +
> +	if (addr_len < sizeof(struct sockaddr_in) || addr->sa_family !=3D AF_IN=
ET)
> +		return -EINVAL;
> +	s_addr =3D quic_addr(addr)->v4.sin_addr.s_addr;
> +	if (ipv4_is_multicast(s_addr))
> +		return -EINVAL;
> +	is_any =3D (s_addr =3D=3D htonl(INADDR_ANY));
> +	if (is_any && !any)
> +		return -EINVAL;

[Severity: Medium]
Should quic_v4_get_user_addr() and quic_v6_get_user_addr() reject port 0
when !any, and should IPv4 reject broadcast and zeronet (0.0.0.0/8)
destinations?

Right now connect() with sin_port or sin6_port =3D=3D 0 succeeds, sets
inet_dport to 0, and sends packets to UDP port 0, while a subsequent
getpeername() fails with -ENOTCONN in inet_getname() / inet6_getname().

On IPv4, quic_v4_get_user_addr() also allows INADDR_BROADCAST and
0.0.0.0/8, and quic_v4_flow_route() does not reject routes with
RTCF_MULTICAST or RTCF_BROADCAST, allowing connect() and transmit to
broadcast addresses without SO_BROADCAST.

[ ... ]

> +static int quic_v6_get_user_addr(struct sock *sk, union quic_addr *a,
> +				 struct sockaddr *addr, int addr_len, bool bind,
> +				 bool any)
> +{
[ ... ]
> +	local =3D (bind && !is_any && !ipv6_can_nonlocal_bind(net, inet_sk(sk))=
);
> +	if (type & IPV6_ADDR_LINKLOCAL) {
> +		if (!ua->v6.sin6_scope_id)
> +			return -EINVAL;
> +
> +		rcu_read_lock();
> +		dev =3D dev_get_by_index_rcu(net, ua->v6.sin6_scope_id);
> +		if (!dev) {
> +			rcu_read_unlock();
> +			return -EINVAL;
> +		}

[Severity: Medium]
Does this need a sk_dev_equal_l3scope(sk, ua->v6.sin6_scope_id) check
against sk->sk_bound_dev_if?

Because quic_get_dev_if() unconditionally returns a->v6.sin6_scope_id
over sk->sk_bound_dev_if for link-local addresses, an AF_INET6 socket
confined to a device or VRF via sk->sk_bound_dev_if can bind() or
connect() to link-local addresses on any other interface in the
namespace.

[ ... ]

> diff --git a/net/quic/protocol.c b/net/quic/protocol.c
> index a510f2ad26635..1643dcb12d2b9 100644
> --- a/net/quic/protocol.c
> +++ b/net/quic/protocol.c
> @@ -44,7 +44,91 @@ static int quic_inet_connect(struct socket *sock, stru=
ct sockaddr_unsized *addr,
> =20
>  static int quic_inet_listen(struct socket *sock, int backlog)
>  {
[ ... ]
> +free:
> +	sk->sk_prot->unhash(sk);
> +	quic_set_state(sk, QUIC_SS_CLOSED);
> +	sk->sk_max_ack_backlog =3D 0;
> +	paths->validated =3D 0;
> +
> +	quic_conn_id_set_free(source);
> +	quic_conn_id_set_free(dest);
> +	quic_crypto_free(crypto);
> +	goto out;
>  }

[Severity: High]
Does exiting listen state via listen(sk, 0) leave quic_packet(sk)->path
set to 1 and corrupt a later connect() and close()?

If a listening socket sends a refusal CLOSE via
quic_packet_refuse_close_create_and_xmit(), quic_packet_config() sets
packet->path to 1 and arms QUIC_TIMER_PMTU.  When listen(sk, 0) jumps
to free:, packet->path stays 1, so a later quic_connect() sets path[0]
daddr but quic_packet_route() routes stale path[1] instead, leaving a
wildcard path[0].saddr unresolved when sk is hashed.

When the first packet is later transmitted on path 0,
quic_packet_config() switches back to path 0 and quic_packet_route()
overwrites path[0].saddr in place with a concrete IP without rehashing.
On close(), quic_unhash() then hashes the concrete IP and locks the
wrong bucket spinlock while unlinking sk from the wildcard bucket.

paths->path[1], outq->close_errcode, and QUIC_TIMER_PMTU are also left
uncleaned here.

[ ... ]

> @@ -56,7 +140,55 @@ static int quic_inet_getname(struct socket *sock, str=
uct sockaddr *uaddr,
>  static __poll_t quic_inet_poll(struct file *file, struct socket *sock,
>  			       poll_table *wait)
>  {
[ ... ]
> +	if (quic_is_listen(sk))
> +		return !list_empty(quic_reqs(sk)) ? (EPOLLIN | EPOLLRDNORM) : 0;
> +
> +	mask =3D 0;
> +	/* Error check. */
> +	if (sk->sk_err || !skb_queue_empty_lockless(&sk->sk_error_queue))
> +		mask |=3D EPOLLERR |
> +			(sock_flag(sk, SOCK_SELECT_ERR_QUEUE) ? EPOLLPRI : 0);
[ ... ]
> +	/* Writable check. */
> +	if (quic_outq_wspace(sk, NULL) > 0) {
> +		mask |=3D EPOLLOUT | EPOLLWRNORM;
> +	} else {
> +		sk_set_bit(SOCKWQ_ASYNC_NOSPACE, sk);
> +		/* Race breaker the same way as tcp_poll(). */
> +		smp_mb__after_atomic();
> +		/* Do writeable check again after the bit is set to avoid a
> +		 * lost I/O signal, similar to sctp_poll().
> +		 */
> +		if (quic_outq_wspace(sk, NULL) > 0)
> +			mask |=3D EPOLLOUT | EPOLLWRNORM;
> +	}
> +	return mask;
>  }

[Severity: Medium]
Can lockless reads in quic_inet_poll() -> quic_outq_wspace() race with
concurrent updates to outq->max_bytes and outq->bytes?

net/quic/outqueue.c:quic_outq_wspace() {
    ...
	if (wspace <=3D 0 || outq->max_bytes <=3D outq->bytes)
		return 0;
	len =3D min_t(u64, wspace, outq->max_bytes - outq->bytes);
    ...
}

Even on 64-bit platforms, reloading outq->bytes between the comparison
and the subtraction can underflow outq->max_bytes - outq->bytes when a
concurrent send advances outq->bytes, falsely reporting EPOLLOUT.  On
32-bit platforms, plain u64 loads can tear across 4 GiB boundaries.

sk->sk_state (via quic_is_listen() and quic_is_closed()) and sk->sk_err
are also read locklessly without READ_ONCE().

> diff --git a/net/quic/socket.c b/net/quic/socket.c
> index a19157204070a..439608b0eed44 100644
> --- a/net/quic/socket.c
> +++ b/net/quic/socket.c
[ ... ]
> @@ -292,6 +303,13 @@ struct sock *quic_listen_sock_lookup(struct sk_buff =
*skb, union quic_addr *sa,
>  	 * hashtable size is fixed and a listen sk can not rehashed.
>  	 */
>  out:
> +	if (sk && sk->sk_reuseport) {
> +		tmp =3D reuseport_select_sock(sk, quic_addr_hash(net, da),
> +					    skb, 0);
> +		if (tmp)
> +			sk =3D tmp;
> +	}
> +
>  	if (sk && unlikely(!refcount_inc_not_zero(&sk->sk_refcnt)))
>  		sk =3D NULL;
>  	rcu_read_unlock();

[Severity: Medium]
Does quic_listen_sock_lookup() do an O(N) scan across all wildcard
SO_REUSEPORT listeners on every incoming Client Initial packet?

quic_hash() inserts every SO_REUSEPORT socket into the same port-only
hash chain, and quic_listen_sock_lookup() only breaks out early when
!quic_is_any_addr(a).  For wildcard-bound SO_REUSEPORT listeners, the
loop visits every sibling in the group and repeats address and ALPN
matching N times before reuseport_select_sock() runs, degrading
connection-rate scaling with worker count.

[ ... ]

>  static int quic_connect(struct sock *sk, struct sockaddr_unsized *addr,
>  			int addr_len)
>  {
[ ... ]
> +	/* Set destination address and resolve route (may also auto-set source
> +	 * address).
> +	 */
> +	quic_path_set_daddr(paths, 0, &a);
> +	__sk_dst_reset(sk);
> +	err =3D quic_packet_route(sk);
> +	if (err)
> +		goto out;
> +	quic_set_sk_addr(sk, &a, false);
> +
> +	sa =3D quic_path_saddr(paths, 0);
> +	if (!sa->v4.sin_port) { /* Auto-bind if not already bound. */
> +		err =3D quic_path_bind(sk, paths, 0);
> +		if (err)
> +			goto out;
> +	}
> +	quic_set_sk_addr(sk, sa, true);
[ ... ]
> +out:
> +	release_sock(sk);
> +	return err;
> +free:
> +	quic_set_state(sk, QUIC_SS_CLOSED);
> +	quic_conn_id_set_free(source);
> +	quic_conn_id_set_free(dest);
> +	quic_crypto_free(crypto);
> +	goto out;
>  }

[Severity: Medium]
Should the error paths in quic_connect() roll back the path addresses,
socket addresses, cached route, and QUIC_TIMER_PMTU?

quic_packet_route() overwrites a zero or IPv6-wildcard path[0].saddr
in place (potentially changing its family to AF_INET) and arms
QUIC_TIMER_PMTU before fallible bind, connection ID, and crypto calls.
If any of those fail, a later IPv6 connect() on an AF_INET6 wildcard
socket fails with -EINVAL in quic_flow_route(), a later listen()
auto-binds to the stale specific IP, and QUIC_TIMER_PMTU stays armed
holding a socket reference.

>  static int quic_hash(struct sock *sk)
>  {
[ ... ]
> +	if (quic_alpn(sk)->data)
> +		static_branch_inc(&quic_alpn_demux_key);

[Severity: Medium]
Does incrementing quic_alpn_demux_key for any single listener with ALPN
defeat the softirq fast path for all QUIC listeners host-wide?

Because QUIC services typically configure an ALPN even when only one
listener binds a port, enabling this global key forces every incoming
Client Initial packet across all ports and network namespaces into
quic_wq and performs HKDF key derivation plus AEAD decryption before
validate_peer_address Retry checks, even where
quic_listen_sock_switch() can never switch sockets.

[ ... ]

> +		if (!quic_data_cmp(alpns, quic_alpn(nsk))) {
> +			err =3D -EADDRINUSE;
> +			if (!sk->sk_reuseport || !nsk->sk_reuseport)
> +				goto out;
> +
> +			/* Support SO_REUSEPORT: allow multiple sockets with
> +			 * same addr/port/ALPNs.
> +			 */
> +			err =3D reuseport_add_sock(sk, nsk, any);

[Severity: Medium]
Should quic_hash() check sk->sk_family =3D=3D nsk->sk_family and
ipv6_only_sock(sk) =3D=3D ipv6_only_sock(nsk) before calling
reuseport_add_sock()?

Dual-stack and IPV6_V6ONLY listeners bound to [::]:port share the same
UDP tunnel socket, so placing them in the same reuseport group lets
reuseport_select_sock() deliver IPv4 connections to an IPV6_V6ONLY
socket.  Likewise, an AF_INET listener and a dual-stack AF_INET6
listener on an IPv4-mapped address normalize to the same union quic_addr
and get grouped together.

[ ... ]

> +static int quic_accept_sock_setup(struct sock *sk,
> +				  struct quic_request_sock *req)
> +{
[ ... ]
> +	/* Generate and add destination and source connection IDs. */
> +	quic_conn_id_generate(&conn_id);
> +	err =3D quic_conn_id_add(quic_source(sk), &conn_id, 0, sk, gfp);
> +	if (err)
> +		goto out;
> +	err =3D quic_conn_id_add(quic_dest(sk), &req->scid, 0, NULL, gfp);
> +	if (err)
> +		goto out;
> +
> +	/* Install initial encryption keys for handshake. */
> +	err =3D quic_crypto_set_cipher(crypto, TLS_CIPHER_AES_GCM_128);
> +	if (err)
> +		goto out;
[ ... ]
> +out:
> +	release_sock(sk);
> +	return err;
> +}

[Severity: Medium]
Can an error after quic_conn_id_add() here cause a NULL pointer
dereference or use-after-free on nsk?

sk_clone() copies sk_state =3D=3D QUIC_SS_LISTENING into nsk, and
quic_conn_id_add() publishes nsk into quic_source_conn_id_head while
crypto->secret_tfm is still NULL.  If a later step fails, out: releases
nsk without closing it, unhashing the CID, or stopping QUIC_TIMER_PMTU,
and quic_accept() tears down nsk without holding lock_sock(nsk):

CPU0                              CPU1 (<softirq>)
quic_accept_sock_setup(nsk)
  quic_conn_id_add(..., nsk)
  quic_crypto_set_cipher() -> err
  release_sock(nsk)
                                  quic_conn_id_lookup() -> nsk
                                  bh_lock_sock(nsk)
                                  quic_packet_listen_process()
                                    quic_crypto_derive_secret()
                                      crypto->secret_tfm  <-- NULL deref
quic_accept() free:
  sk_common_release(nsk)
    quic_destroy_sock(nsk)        <-- frees sub-structs under BH user

If a Client Initial arrives instead of a short-header packet, it can
also enqueue a quic_request_sock onto nsk->reqs that is never freed
because nsk is not hashed in the listen table.

>  static struct sock *quic_accept(struct sock *sk, struct proto_accept_arg=
 *arg)
>  {
[ ... ]
> +	nsk =3D sk_clone(sk, GFP_KERNEL, false);
> +	if (!nsk) {
> +		err =3D -ENOMEM;
> +		goto out;
> +	}
> +
> +	/* Clear QUIC-specific fields only (between inet_sock and ipv6_pinfo).
> +	 * For IPv6 sockets, ipv6_pinfo was copied by sk_clone() and must be
> +	 * preserved, though some pointers need special handling.
> +	 */
> +	memset((void *)nsk + sizeof(struct inet_sock), 0,
> +	       sizeof(struct quic_sock) - sizeof(struct inet_sock));
> +
> +	/* sk_clone() increments sockets_allocated. quic_init_sock() will
> +	 * account it again, so undo the extra increment.
> +	 */
> +	sk_sockets_allocated_dec(nsk);
> +	sock_put(nsk); /* sk_clone() increments refcnt to 2; drop the extra. */

[Severity: High]
Can sk_clone() copy a set QUIC_PMTU_DEFERRED bit from sk->sk_tsq_flags
into nsk and cause a refcount underflow and use-after-free?

If the listener previously armed QUIC_TIMER_PMTU (for example via
quic_packet_refuse_close_create_and_xmit() -> quic_packet_route()) and
it expires while quic_accept() holds lock_sock(sk), sk_clone() copies
the bit without a matching sock_hold(nsk):

CPU0                              CPU1 (<softirq>)
quic_accept(sk)
  lock_sock(sk)
                                  quic_timer_timeout(sk)
                                    set QUIC_PMTU_DEFERRED in sk_tsq_flags
                                    sock_hold(sk)
  nsk =3D sk_clone(sk)
    /* copies sk_tsq_flags */
  sock_put(nsk) /* refcnt =3D 1 */
  quic_accept_sock_setup(nsk)
    release_sock(nsk)
      quic_release_cb(nsk)
        __sock_put(nsk)           <-- unmatched put; refcount underflow/UAF

sk_clone() also copies a non-zero sk_ack_backlog from sk.  Resetting
nsk->sk_tsq_flags =3D 0 and nsk->sk_ack_backlog =3D 0 right after
sk_clone() avoids both issues.

> +	err =3D quic_accept_sock_init(nsk, sk);
> +	if (err)
> +		goto free;
> +
> +	err =3D quic_accept_sock_setup(nsk, req);
> +	if (err) {
> +		quic_request_sock_free(sk, req);
> +		goto free;
> +	}
> +
> +	/* Record the creation time of this accept socket in microseconds.
> +	 * Used by quic_accept_sock_exists() to determine if a packet from
> +	 * sk_backlog of listen socket predates this socket.
> +	 */
> +	quic_pnspace(sk, QUIC_CRYPTO_INITIAL)->time =3D quic_ktime_get_us();
> +	quic_request_sock_free(sk, req);
> +out:
> +	release_sock(sk);

[Severity: Medium]
Does holding the listening socket's lock_sock(sk) across
quic_accept_sock_init() and quic_accept_sock_setup() create a
serialization bottleneck?

While sk stays locked, quic_accept_sock_setup() performs seven
crypto_alloc_*() calls, HKDF key derivation, and full Initial packet
replay on req->backlog_list.  Incoming Client Initial packets in softirq
then queue into sk->sk_backlog (risking drops when sk_rcvbuf fills),
and concurrent accept() callers are serialized.

[ ... ]

>  static void quic_close(struct sock *sk, long timeout)
>  {
>  	lock_sock(sk);
> =20
> +	quic_outq_transmit_app_close(sk);
> +	sk->sk_prot->unhash(sk);
>  	quic_set_state(sk, QUIC_SS_CLOSED);
> =20
>  	release_sock(sk);

[Severity: Medium]
Does quic_close() -> sk_common_release() -> quic_destroy_sock() race
with concurrent RCU lookups when clearing path[0]?

quic_unhash() removes sk with RCU deletion, and sk_common_release()
immediately calls quic_destroy_sock() -> quic_path_unbind() before
sock_put(sk) and without waiting for an RCU grace period:

CPU0                              CPU1 (<softirq>)
                                  quic_listen_sock_lookup()
                                    rcu_read_lock()
                                    /* finds sk on nulls chain */
quic_close(sk)
  quic_unhash(sk)
  sk_common_release(sk)
    quic_destroy_sock(sk)
      quic_path_unbind(sk, ..., 0)
        memset(saddr, 0, ...)       quic_cmp_sk_addr(sk, ...)  <-- data race

Because sk_refcnt is still non-zero during quic_destroy_sock(), store
reordering between zeroing sin_addr and clearing path->usk can make a
closing specific-IP listener transiently match as a wildcard listener
and drop a packet meant for another live listener.  Deferring
quic_path_unbind() to quic_sock_destruct() (after SOCK_RCU_FREE) would
avoid the race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797120240.gi=
t.lucien.xin@gmail.com?part=3D9
