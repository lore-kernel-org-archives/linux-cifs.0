Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797347113;
	b=F5kZSXtOO1o3WQi/xwU/clpHJ/+3L0bLK7Oln1i8JKpvyHBo2xnl8VKj4JkcUd69m+Xp
	 UX/9o0w0RUmsCs66BlOqvkgHDkMrUt8Z50RlqRlDaFklUK3ucLpT01JN2tV259K0gTeUb
	 M/xjyDLlSLokdWTysOnA0sgr/zBPSWKb/JSpTvrt5cS1OVXnKpw6AOkOZIRyuiqBtGxth
	 fMdYDAfXI1ffU01hvKMx33v7J6roo3LH61+tX5y0nDUgvAd/EkA+AzQoDUkkdbfCf8sj6
	 07CM5m5OGP+7NmkGzmpZZ2qiSeYqbhF1+MBKjYwsE39jd7qQVPBlNoGG0pQx2Ba/wPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797347113;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=B1651zNPn1nESdG7CODYwTWSusT/n1WnD/PXOa61HII=;
	b=5VC+Mb8eycdJRxs+pKrWP2jnfE2f06Wvp3BMryHH5opiiRg3e/Y8x0eAovrSPfHC3xMx
	 kssCc6kteEFcTUlKp6W8A/0KhLpOKOApVYR5TNg+30oOv7jEMXmn8HW2qR1jW24eAch9m
	 p6+ItLlm/GBiMBwQmAPWuTmQPL4ZemLC5O9DWqpZqU3yerxUQwLOZhdAtjGuZRpB7Rt3i
	 xeJRtVLpdjNSsdRDXlpnNsJTiLg6z0uLRM/+EGkDbGbakGermtx0HKCFQLb5Wx7pIDjbn
	 0ICzguxOitGDe1BmgBTjWAH+Y/AhFiXFFux0KD8eK5QeNWJocjalyzmNrt4ztJlu/Kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jh22pED8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A7F1606A684;
	Tue, 15 Dec 2026 15:05:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jh22pED8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A39591F01564;
	Tue, 15 Dec 2026 15:05:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797347113;
	bh=B1651zNPn1nESdG7CODYwTWSusT/n1WnD/PXOa61HII=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=jh22pED86eekQdz3KUjvwSyLbJnUvsnBQaIX06oBo4TTSLp0+CU4VWQ0ZenLBBVc6
	 rm8DCQeqc1zC50MmdX8KzihhesNW6rmZV6pA0agx3CP//Xej1OAgc+cCIKRxfBk/jt
	 WvCedYwYGflPJJRliMM+0V8Ivia0BWNeXMxdt2ZXEdyoVEhg3fQ8IQeKGuI+VdYE27
	 WE++HFrWkIK/PpHpfqoLQdcUlAzlenkKwCMyE+Tc3HrOpEM758eC9rqyc9RkLb8dDQ
	 unyQz2yAl5yt87ywdwdDTBVdPzbHVQblqWFTfoCQnkHgI1SmYj4YVH5ew+jYHNqLrt
	 07cDPL7ZrpUdg==
Subject:
 Re: [PATCH net-next 09/15] quic: support bind/listen/connect/accept/close()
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
Date: Tue, 15 Dec 2026 15:05:10 +0000
Message-ID: <179734711020.3136.11255411261973837395@kernel.org>
In-Reply-To: <2669ef6a72ee8334b3066519943062c8f3ab1e15.1797120240.git.lucien.xin@gmail.com>
References: <2669ef6a72ee8334b3066519943062c8f3ab1e15.1797120240.git.lucien.xin@gmail.com>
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

Thank you for your contribution! Sashiko AI review found 12 potential
issue(s) to consider.

Critical: 0 · High: 2 · Medium: 10 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] quic_accept() can return an accepted socket whose refcount is
  one lower than the number of real holders.
- [High] quic: unreset packet->path on listen(0) corrupts connect()
  routing and unhashing
- [Medium] The new exemption in quic_flow_route() lets an AF_INET6 ::
  source route to an IPv4 destination.
- [Medium] The commit message says: "If no ALPNs are set before listen(),
  the listening socket will only be able to accept client connections…
- [Medium] quic_listen_sock_lookup() skips the hlist_nulls restart check,
  with the comment "a listen sk can not rehashed".
- [Medium] The quic_accept() error path tears down a socket that is
  already visible to lookups, without holding its lock.
- [Medium] connect() on an IPv4 (or dual-stack IPv6) QUIC socket accepts
  a limited broadcast address (255.255.255.255) or a subnet-directed…
- [Medium] quic_accept() creates the accepted socket with sk_clone() and
  never calls a connection-request or child-clone LSM hook, such as…
- [Medium] quic: missing sk_family and ipv6_only_sock checks for
  SO_REUSEPORT in quic_hash()
- [Medium] quic: missing sk_dev_equal_l3scope() check in
  quic_v6_get_user_addr()
- [Medium] quic: lockless u64 and state/err reads in quic_inet_poll() and
  quic_outq_wspace()
- [Medium] quic: incomplete address, route, and timer rollback on
  quic_connect() error paths

--

quic: support bind/listen/connect/accept/close()

This patch adds bind(), listen(), connect(), accept(), poll(), close()
and shutdown() for QUIC sockets. It adds user address parsing, hashing
for listen and regular sockets with SO_REUSEPORT support, and creation
of accepted sockets via sk_clone() sharing the listener's UDP tunnel
socket.

> The ALPNs for sockets are configured via a socket option (added later)
> prior to calling listen(). If no ALPNs are set before listen(), the
> listening socket will only be able to accept client connections that
> do not specify any ALPN.

[Severity: Medium]
Is this description accurate?

In quic_packet_get_sock(), the final listener lookup uses an empty
alpns:

    sk = quic_listen_sock_lookup(skb, &daddr, &saddr, usk, &alpns);

In quic_listen_sock_lookup(), that makes every listener on the address
and port match:

    alpn_match = (!alpns->data || !quic_alpn(tmp)->len);

ALPN is only checked again in quic_packet_listen_process(), and only
when quic_alpn_demux_key is enabled. quic_hash() enables that key only
when some listener has ALPNs configured.

Even then, quic_listen_sock_switch() returns false when no listener
matches the client's ALPN, so the packet stays on the listener that was
picked first.

So an ALPN-less listener seems to accept clients that offer an ALPN. The
kernel ALPN matching works as a steering hint, not a filter. Should the
commit message be reworded, or is filtering intended here?

> diff --git a/net/quic/family.c b/net/quic/family.c
> index 61fc730d2a415..9e118da14df59 100644
> --- a/net/quic/family.c
> +++ b/net/quic/family.c
> @@ -266,6 +266,125 @@ static u8 quic_v6_get_msg_ecn(struct sk_buff *skb)
>  	return (ipv6_get_dsfield(ipv6_hdr(skb)) & INET_ECN_MASK);
>  }
>  
> +static int quic_v4_get_user_addr(struct sock *sk, union quic_addr *a,
> +				 struct sockaddr *addr, int addr_len, bool bind,
> +				 bool any)
> +{
> +	struct net *net = sock_net(sk);
> +	__be32 s_addr;
> +	bool is_any;
> +	int tb_id;
> +
> +	if (addr_len < sizeof(struct sockaddr_in) || addr->sa_family != AF_INET)
> +		return -EINVAL;
> +	s_addr = quic_addr(addr)->v4.sin_addr.s_addr;
> +	if (ipv4_is_multicast(s_addr))
> +		return -EINVAL;
> +	is_any = (s_addr == htonl(INADDR_ANY));
> +	if (is_any && !any)
> +		return -EINVAL;

[Severity: Medium]
Should connect() destinations also be checked for broadcast here?

For connect() (bind == false), only multicast and INADDR_ANY are
rejected. That means 255.255.255.255 or a subnet-directed broadcast
address gets through.

quic_v4_flow_route() then accepts the route from ip_route_output_flow()
without checking rt->rt_flags for RTCF_BROADCAST or RTCF_MULTICAST.

The other protocols check this:

- tcp_v4_connect() rejects such routes with -ENETUNREACH.
- udp_sendmsg() requires SO_BROADCAST.
- SCTP rejects lbcast.

Later in this series, quic_v4_get_pref_addr() also rejects
ipv4_is_lbcast() for peer-supplied preferred addresses.

Without a check, can an unprivileged user make the kernel send padded
Initial packets, plus their retransmissions, to a broadcast domain
without setting SO_BROADCAST?

[ ... ]

> @@ -397,7 +516,12 @@ void quic_udp_conf_init(struct sock *sk, struct udp_port_cfg *conf,
>  int quic_flow_route(struct sock *sk, union quic_addr *da, union quic_addr *sa,
>  		    struct flowi *fl)
>  {
> -	if (sa->sa.sa_family && da->sa.sa_family != sa->sa.sa_family)
> +	/* Exempt only an IPv6 wildcard source: its dual-stack tunnel socket
> +	 * can reach either family. An IPv4 wildcard stays tied to its AF_INET
> +	 * socket and must not serve an IPv6 destination.
> +	 */
> +	if (sa->sa.sa_family && da->sa.sa_family != sa->sa.sa_family &&
> +	    !(sa->sa.sa_family == AF_INET6 && quic_v6_is_any_addr(sa)))
>  		return -EINVAL;

[Severity: Medium]
Is the tunnel socket actually guaranteed to be dual-stack here?

quic_v6_udp_conf_init() never sets udp_port_cfg.ipv6_v6only, and it
does not copy the QUIC socket's IPV6_V6ONLY state.
udp_sock_create6() goes through sock_create_kern(), so inet6_create()
takes the tunnel socket's flag from the sysctl:

    sk->sk_ipv6only = READ_ONCE(net->ipv6.sysctl.bindv6only);

Here is a sequence that fails with net.ipv6.bindv6only=1:

1. The user clears IPV6_V6ONLY on the QUIC socket.
2. The user binds to [::]:port.
3. The user calls connect() with an IPv4 or IPv4-mapped address.

quic_v6_get_user_addr() only checks ipv6_only_sock() on the QUIC socket.
This exemption then lets the route through, and connect() returns 0.

The IPv4 replies never arrive, because the IPv4 UDP lookup skips
v6-only sockets, so the handshake silently times out.

Should quic_v6_udp_conf_init() set cfg->ipv6_v6only from the QUIC
socket, or otherwise make sure the tunnel socket is dual-stack?

> diff --git a/net/quic/protocol.c b/net/quic/protocol.c
> index a510f2ad26635..1643dcb12d2b9 100644
> --- a/net/quic/protocol.c
> +++ b/net/quic/protocol.c
> @@ -44,7 +44,91 @@ static int quic_inet_connect(struct socket *sock, struct sockaddr_unsized *addr,
>  
>  static int quic_inet_listen(struct socket *sock, int backlog)
>  {

[ ... ]

> +	if (!backlog) {
> +		if (quic_is_listen(sk)) {
> +			/* Exit listen state if backlog is zero. */
> +			err = 0;
> +			goto free;
> +		}
> +		goto out;
> +	}

[ ... ]

> +free:
> +	sk->sk_prot->unhash(sk);
> +	quic_set_state(sk, QUIC_SS_CLOSED);
> +	sk->sk_max_ack_backlog = 0;
> +	paths->validated = 0;
> +
> +	quic_conn_id_set_free(source);
> +	quic_conn_id_set_free(dest);
> +	quic_crypto_free(crypto);
> +	goto out;
>  }

[Severity: High]
Does exiting the listen state here leave the listener's per-path
state behind?

While listening, quic_packet_refuse_close_create_and_xmit() stores the
refused client's addresses in paths->path[1] and sends the
CONNECTION_CLOSE on path 1. Along the way, quic_packet_config() sets
packet->path to 1 and quic_packet_route() arms QUIC_TIMER_PMTU.

The listen(fd, 0) path resets the state, backlog, validated flag, CIDs
and crypto, but not packet->path, paths->path[1], outq->close_errcode
or the PMTU timer.

The socket is unhashed but still bound afterwards, so connect() is
allowed:

1. quic_connect() sets path[0] daddr and calls quic_packet_route(),
   which uses packet->path and so routes the stale path 1. A wildcard
   path[0] saddr is left unresolved.
2. quic_hash() hashes the socket with that wildcard saddr.
3. The first transmit on path 0 goes through quic_packet_config(sk,
   level, 0), which reroutes and rewrites path[0] saddr in place to a
   concrete address. The socket is not rehashed.
4. On close(), quic_unhash() computes quic_sock_hash() from the new
   saddr, takes that bucket's lock, and unlinks the socket from the
   original bucket.

The last step edits a hash chain without holding its lock, which can
corrupt the regular socket table if another socket is added to or
removed from that bucket at the same time.

Should listen(fd, 0) reset packet->path and clear path[1], the close
error and the PMTU timer? Or should connect() be refused on a socket
that has been listening?

[Severity: Medium]
Does this path break the assumption in quic_listen_sock_lookup() that a
listen socket cannot be rehashed?

    /* No need to check get_nulls_value(node) != hash for !sk, as
     * hashtable size is fixed and a listen sk can not rehashed.
     */

After listen(fd, 0), the socket is unhashed via
__sk_nulls_del_node_init_rcu(), which keeps n->next. The socket stays
bound, since saddr and the UDP tunnel socket are kept.

quic_connect() only checks sk_unhashed(sk). So a later connect()
succeeds, and quic_hash() adds the same sk_nulls_node to the regular
socket table.

An RCU reader in quic_listen_sock_lookup() that is currently on this
socket can then follow ->next into a chain of the regular table. Two
things can go wrong:

- It can miss real listeners later in the original bucket.
- It can return a non-listening socket as the match, such as this former
  listener, which has the same saddr and usock.

The listen lookup never checks the nulls value, so the Client Initial
would be misrouted or dropped without notice.

Should quic_listen_sock_lookup() do a nulls restart like
quic_sock_lookup() does, or should connect() be refused on a former
listener?

> diff --git a/net/quic/socket.c b/net/quic/socket.c
> index a19157204070a..439608b0eed44 100644
> --- a/net/quic/socket.c
> +++ b/net/quic/socket.c

[ ... ]

> @@ -519,16 +766,280 @@ static int quic_recvmsg(struct sock *sk, struct msghdr *msg, size_t len,

[ ... ]

> +/* Finalize setup for an accept QUIC socket. */
> +static int quic_accept_sock_setup(struct sock *sk,
> +				  struct quic_request_sock *req)
> +{

[ ... ]

> +	/* Generate and add destination and source connection IDs. */
> +	quic_conn_id_generate(&conn_id);
> +	err = quic_conn_id_add(quic_source(sk), &conn_id, 0, sk, gfp);
> +	if (err)
> +		goto out;
> +	err = quic_conn_id_add(quic_dest(sk), &req->scid, 0, NULL, gfp);
> +	if (err)
> +		goto out;
> +
> +	/* Install initial encryption keys for handshake. */
> +	err = quic_crypto_set_cipher(crypto, TLS_CIPHER_AES_GCM_128);
> +	if (err)
> +		goto out;

[ ... ]

> +out:
> +	release_sock(sk);
> +	return err;
> +}
> +
>  static struct sock *quic_accept(struct sock *sk, struct proto_accept_arg *arg)
>  {
> -	arg->err = -EOPNOTSUPP;
> -	return NULL;
> +	struct quic_request_sock *req;

[ ... ]

> +	nsk = sk_clone(sk, GFP_KERNEL, false);
> +	if (!nsk) {
> +		err = -ENOMEM;
> +		goto out;
> +	}

[Severity: Medium]
Should accepted sockets get connection-request and clone LSM hooks
here? TCP uses security_inet_conn_request() and
security_inet_csk_clone(), and SCTP uses security_sctp_assoc_request()
and security_sctp_sk_clone().

Incoming Initial packets arrive on the kernel-owned UDP tunnel socket.
Per-socket receive checks therefore run against that socket, not the
QUIC listener.

sk_clone() only calls security_sk_clone(), which copies the listener's
labels. Nothing derives a peer label from the request skb, and nothing
lets the LSM refuse the connection.

Even at the end of the series, the only LSM call under net/quic seems to
be security_sk_classify_flow().

On systems with SELinux, Smack or labeled networking, can peer-based
policy and SO_PEERSEC be enforced for QUIC connections?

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
Can nsk inherit deferred-work bits in sk_tsq_flags from the listener
here?

sk_clone() copies the listener with sock_copy() and does not reset
sk_tsq_flags. The memset above only covers the area after struct
inet_sock.

quic_timer_timeout(), quic_packet_encrypt_done(),
quic_packet_decrypt_done() and quic_packet_rcv_err() all defer work on
an owned socket like this:

    if (sock_owned_by_user(sk)) {
        if (!test_and_set_bit(defer_bit, &sk->sk_tsq_flags))
            sock_hold(sk);

quic_accept() owns the listener up to sk_clone(). A bit set in that
window is copied to nsk without a matching sock_hold(nsk).

The first release_sock(nsk) in quic_accept_sock_setup() then runs
quic_release_cb(nsk), which drops a reference nsk never took:

    if (flags & QUIC_F_PMTU_DEFERRED) {
        quic_timer_pmtu_handler(sk);
        __sock_put(sk);
    }

Once the idle timer has taken its reference, the refcount ends up one
lower than the number of holders (the file and the timer). When either
one drops its reference, the socket is freed while the other still uses
it.

A remote peer can cause these bits to be set on the listener. For
example, quic_packet_refuse_close_create_and_xmit() routes, which can
arm the PMTU timer, and encrypts, possibly asynchronously, while
quic_accept() holds the lock.

Should the QUIC deferred bits be cleared on nsk after sk_clone()?

> +
> +	req = list_first_entry(quic_reqs(sk), struct quic_request_sock, list);
> +
> +	err = quic_accept_sock_init(nsk, sk);
> +	if (err)
> +		goto free;
> +
> +	err = quic_accept_sock_setup(nsk, req);
> +	if (err) {
> +		quic_request_sock_free(sk, req);
> +		goto free;
> +	}

[ ... ]

> +free:
> +	quic_set_state(nsk, QUIC_SS_CLOSED);
> +	sk_common_release(nsk);
> +	nsk = NULL;
> +	goto out;
>  }

[Severity: Medium]
Is this teardown safe against the receive path?

When quic_accept_sock_setup() fails, nsk may already be published in
the global source CID hashtable. Any of the later steps can fail: the
dest CID add, quic_crypto_set_cipher(),
quic_crypto_initial_keys_install() or quic_crypto_set_token_secret().

At that point nsk->sk_state is still QUIC_SS_LISTENING, copied from the
listener, and quic_accept_sock_setup() has already called
release_sock(nsk).

quic_set_state() and sk_common_release() here then run without nsk's
socket lock. quic_destroy_sock() frees outq, inq, pnspace, streams and
paths before the CID is removed from the hashtable.

Could a softirq quic_packet_rcv() find nsk by that CID, take
bh_lock_sock(nsk), see it is not owned, and process the packet while
these structures are being freed?

The CID is freshly random and has not been sent to the peer yet, so
hitting this needs a guess. Still, the teardown does not seem to be
serialized against the receive path.

[ ... ]

> @@ -490,22 +523,236 @@ static void quic_destroy_sock(struct sock *sk)
>  static int quic_bind(struct sock *sk, struct sockaddr_unsized *addr,
>  		     int addr_len)
>  {
> -	return -EOPNOTSUPP;
> +	struct quic_path_group *paths = quic_paths(sk);
> +	union quic_addr *sa, a;
> +	int err = -EINVAL;
> +
> +	lock_sock(sk);
> +
> +	if (quic_path_saddr(paths, 0)->v4.sin_port)
> +		goto out;
> +	err = quic_get_user_addr(sk, &a, (struct sockaddr *)addr, addr_len,
> +				 true, true);
> +	if (err)
> +		goto out;
> +
> +	sa = quic_path_saddr(paths, 0);
> +
> +	quic_path_set_saddr(paths, 0, &a);
> +	err = quic_path_bind(sk, paths, 0);
> +	if (err) {
> +		memset(sa, 0, sizeof(*sa));
> +		goto out;
> +	}
> +	quic_set_sk_addr(sk, sa, true);
> +
> +out:
> +	release_sock(sk);
> +	return err;
>  }
>  
>  static int quic_connect(struct sock *sk, struct sockaddr_unsized *addr,
>  			int addr_len)
>  {
> -	return -EOPNOTSUPP;
> +	struct quic_crypto *crypto = quic_crypto(sk, QUIC_CRYPTO_INITIAL);
> +	struct quic_conn_id_set *source = quic_source(sk);
> +	struct quic_path_group *paths = quic_paths(sk);
> +	struct quic_conn_id_set *dest = quic_dest(sk);
> +	struct quic_packet *packet = quic_packet(sk);
> +	struct quic_outqueue *outq = quic_outq(sk);
> +	struct quic_conn_id conn_id = {}, *active;
> +	struct quic_inqueue *inq = quic_inq(sk);
> +	gfp_t gfp = GFP_KERNEL;
> +	union quic_addr *sa, a;
> +	int err = -EINVAL;
> +
> +	lock_sock(sk);
> +	if (!sk_unhashed(sk))
> +		goto out;
> +	err = quic_get_user_addr(sk, &a, (struct sockaddr *)addr, addr_len,
> +				 false, false);
> +	if (err)
> +		goto out;
> +
> +	/* Set destination address and resolve route (may also auto-set source
> +	 * address).
> +	 */
> +	quic_path_set_daddr(paths, 0, &a);
> +	__sk_dst_reset(sk);
> +	err = quic_packet_route(sk);
> +	if (err)
> +		goto out;
> +	quic_set_sk_addr(sk, &a, false);

[Severity: Medium]
What state does a failed connect() leave behind?

Before quic_path_bind() and the CID and crypto setup run, the socket
has already been changed:

- path[0] daddr is set to the target.
- quic_packet_route() may rewrite a zero or wildcard path[0] saddr in
  place. quic_v4_flow_route() can even turn an AF_INET6 [::] saddr
  into AF_INET with a concrete IPv4 address.
- sk_dst_cache is set, and quic_timer_reset() arms QUIC_TIMER_PMTU,
  which holds a socket reference.
- quic_set_sk_addr() has written the peer and local addresses into sk.

None of this is undone at the out or free labels. Some consequences:

- On a socket bound to [::]:port, a failed IPv4 connect() leaves
  path[0] saddr as AF_INET. A later IPv6 connect() then fails with
  -EINVAL in quic_flow_route(), and getsockname() reports a stale
  address.
- If quic_path_bind() fails on an unbound socket, a later listen()
  auto-binds to the stale specific address rather than the wildcard,
  since quic_inet_listen() only fills in sa_family when it is zero.
- The PMTU timer stays armed with its reference held, and may fire
  later, for example after the socket has become a listener.

Should the error paths restore path[0] saddr and daddr, reset the
socket addresses and the cached dst, and stop QUIC_TIMER_PMTU?

> +
> +	sa = quic_path_saddr(paths, 0);
> +	if (!sa->v4.sin_port) { /* Auto-bind if not already bound. */
> +		err = quic_path_bind(sk, paths, 0);
> +		if (err)
> +			goto out;
> +	}
> +	quic_set_sk_addr(sk, sa, true);
> +
> +	/* Generate and add destination and source connection IDs. */
> +	quic_conn_id_generate(&conn_id);
> +	err = quic_conn_id_add(dest, &conn_id, 0, NULL, gfp);
> +	if (err)
> +		goto out;
> +	/* Save original DCID for validating server's transport parameters. */
> +	paths->orig_dcid = conn_id;
> +	quic_conn_id_generate(&conn_id);
> +	err = quic_conn_id_add(source, &conn_id, 0, sk, gfp);
> +	if (err)
> +		goto free;
> +	active = quic_conn_id_active(dest);
> +
> +	/* Install initial encryption keys for handshake. */
> +	err = quic_crypto_set_cipher(crypto, TLS_CIPHER_AES_GCM_128);
> +	if (err)
> +		goto free;
> +	if (outq->version)
> +		packet->version = outq->version;
> +	inq->version = packet->version;
> +	err = quic_crypto_initial_keys_install(crypto, active, packet->version,
> +					       false);
> +	if (err)
> +		goto free;
> +	err = quic_crypto_set_token_secret(crypto);
> +	if (err)
> +		goto free;
> +
> +	/* Add socket to hash table, change state to ESTABLISHING, and start
> +	 * idle timer.
> +	 */
> +	quic_set_state(sk, QUIC_SS_ESTABLISHING);
> +	err = sk->sk_prot->hash(sk);
> +	if (err)
> +		goto free;
> +	quic_timer_start(sk, QUIC_TIMER_IDLE, inq->timeout);
> +	quic_timer_start(sk, QUIC_TIMER_PATH, paths->keepalive_interval);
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
>  
>  static int quic_hash(struct sock *sk)
>  {
> -	return 0;
> +	struct quic_path_group *npaths, *paths = quic_paths(sk);
> +	struct quic_data *alpns = quic_alpn(sk);
> +	struct net *net = sock_net(sk);
> +	struct hlist_nulls_node *node;
> +	struct quic_shash_head *head;
> +	union quic_addr *sa, *da;
> +	struct sock *nsk;
> +	int err = 0, any;
> +	u32 hash;
> +
> +	sa = quic_path_saddr(paths, 0);
> +	da = quic_path_daddr(paths, 0);
> +	if (!quic_is_listen(sk)) {
> +		/* Hash a regular socket with source and dest addrs/ports. */
> +		head = quic_sock_head(quic_sock_hash(net, sa, da));
> +		spin_lock_bh(&head->lock);
> +		__sk_nulls_add_node_rcu(sk, &head->head);
> +		spin_unlock_bh(&head->lock);
> +		return 0;
> +	}
> +
> +	if (quic_alpn(sk)->data)
> +		static_branch_inc(&quic_alpn_demux_key);
> +
> +	/* Hash a listen socket with source port only. */
> +	hash = quic_listen_sock_hash(net, ntohs(sa->v4.sin_port));
> +	head = quic_listen_sock_head(hash);
> +	spin_lock_bh(&head->lock);
> +
> +	any = quic_is_any_addr(sa);
> +	sk_nulls_for_each(nsk, node, &head->head) {
> +		if (net != sock_net(nsk))
> +			continue;
> +		npaths = quic_paths(nsk);
> +		if (memcmp(quic_path_saddr(npaths, 0), sa, sizeof(*sa)))
> +			continue;
> +		if (quic_path_usock(paths, 0) != quic_path_usock(npaths, 0))
> +			continue;
> +
> +		/* Take the ALPNs into account, which allows directing the
> +		 * request to different listening sockets based on the ALPNs.
> +		 */
> +		if (!quic_data_cmp(alpns, quic_alpn(nsk))) {
> +			err = -EADDRINUSE;
> +			if (!sk->sk_reuseport || !nsk->sk_reuseport)
> +				goto out;

[Severity: Medium]
Is it safe to call quic_outq_wspace() from poll without the socket
lock?

quic_outq_wspace() does plain loads of the u64 outq->max_bytes and
outtq->bytes, and reads each of them twice:

    if (wspace <= 0 || outq->max_bytes <= outq->bytes)
        return 0;
    len = min_t(u64, wspace, outq->max_bytes - outq->bytes);

Both fields are written under the socket lock by sendmsg() and by
MAX_DATA handling.

If a send moves outq->bytes past outq->max_bytes between the check and
the subtraction, the result wraps to a huge value and poll() reports
EPOLLOUT with no space available. That can happen on 64-bit too. On
32-bit, the u64 loads can also tear when a counter crosses a 4 GiB
boundary, giving a spurious or a missed EPOLLOUT.

The sk->sk_state reads through quic_is_listen() and quic_is_closed(),
and the sk->sk_err read, are plain loads as well. tcp_poll() uses
inet_sk_state_load() and READ_ONCE() for these.

Should poll take a single READ_ONCE() snapshot of each field, with
matching WRITE_ONCE() on the writers? And how should the 32-bit case
be handled?

[Severity: Medium]
Should the link-local case check sin6_scope_id against
sk->sk_bound_dev_if?

A link-local address is accepted here as long as sin6_scope_id is
non-zero and names some device in the netns. __ip6_datagram_connect()
and tcp_v6_connect() also require:

    if (!sk_dev_equal_l3scope(sk, usin->sin6_scope_id))
        return -EINVAL;

The scope_id is then kept in the path address, and quic_get_dev_if()
prefers it over sk->sk_bound_dev_if for any link-local address. That
result becomes flowi6_oif in quic_v6_flow_route() and bind_ifindex in
quic_v6_udp_conf_init().

So a socket confined with SO_BINDTODEVICE, or placed in a VRF, can
bind() or connect() to a link-local address on another interface and
send its traffic out of that interface. Should this return -EINVAL
when sk_dev_equal_l3scope() fails, for both bind() and connect()?

> +
> +			/* Support SO_REUSEPORT: allow multiple sockets with
> +			 * same addr/port/ALPNs.
> +			 */
> +			err = reuseport_add_sock(sk, nsk, any);
> +			if (err)
> +				goto out;
> +			__sk_nulls_add_node_rcu(sk, &head->head);
> +			goto out;
> +		}
> +		/* If ALPNs partially match, also consider address in use. */
> +		if (quic_data_match(alpns, quic_alpn(nsk))) {
> +			err = -EADDRINUSE;
> +			goto out;
> +		}
> +	}
> +
> +	if (sk->sk_reuseport) { /* Allocate reuseport group if enabled. */
> +		err = reuseport_alloc(sk, any);
> +		if (err)
> +			goto out;
> +	}
> +	__sk_nulls_add_node_rcu(sk, &head->head);
> +
> +out:
> +	spin_unlock_bh(&head->lock);
> +
> +	if (err && quic_alpn(sk)->data)
> +		static_branch_dec(&quic_alpn_demux_key);
> +	return err;
>  }
>  
>  static void quic_unhash(struct sock *sk)
>  {
> +	struct quic_path_group *paths = quic_paths(sk);
> +	struct quic_request_sock *req, *tmp;
> +	struct net *net = sock_net(sk);
> +	struct quic_shash_head *head;
> +	union quic_addr *sa, *da;
> +	u32 hash;
> +
> +	if (sk_unhashed(sk))
> +		return;
> +
> +	sa = quic_path_saddr(paths, 0);
> +	da = quic_path_daddr(paths, 0);
> +	if (quic_is_listen(sk)) {
> +		/* Unhash listening socket; drop pending requests. */
> +		list_for_each_entry_safe(req, tmp, quic_reqs(sk), list)
> +			quic_request_sock_free(sk, req);
> +		if (quic_alpn(sk)->data)
> +			static_branch_dec(&quic_alpn_demux_key);
> +		hash = quic_listen_sock_hash(net, ntohs(sa->v4.sin_port));
> +		head = quic_listen_sock_head(hash);
> +		goto out;
> +	}
> +	head = quic_sock_head(quic_sock_hash(net, sa, da));
> +
> +out:
> +	spin_lock_bh(&head->lock);
> +	/* If socket was part of a reuseport group, detach it. */
> +	if (rcu_access_pointer(sk->sk_reuseport_cb))
> +		reuseport_detach_sock(sk);
> +	__sk_nulls_del_node_init_rcu(sk);
> +	spin_unlock_bh(&head->lock);
>  }
>  
>  static int quic_sendmsg(struct sock *sk, struct msghdr *msg, size_t msg_len)

[Severity: Medium]
Should quic_hash() also require a matching sk_family and
ipv6_only_sock() before calling reuseport_add_sock()?

The only conditions for joining nsk's group are the netns, a memcmp()
of the path[0] saddr, the same UDP tunnel socket and identical ALPNs.
inet_reuseport_add_sock() additionally requires:

    sk2->sk_family == sk->sk_family &&
    ipv6_only_sock(sk2) == ipv6_only_sock(sk) &&

Two setups seem to get through:

- Two AF_INET6 listeners on [::]:443, one with IPV6_V6ONLY=0 and one
  with IPV6_V6ONLY=1. With a dual-stack tunnel socket (the default),
  both match the same tunnel socket and end up in one group.
- An AF_INET listener on 127.0.0.1:443 and a dual-stack AF_INET6
  listener on ::ffff:127.0.0.1:443. quic_v6_get_user_addr() converts
  the mapped address to AF_INET, so the stored saddr is identical and
  both use the same AF_INET tunnel socket.

For an IPv4 Client Initial, quic_listen_sock_lookup() skips the v6only
listener in quic_v6_cmp_sk_addr() and picks the dual-stack one. Then
reuseport_select_sock() can return any member of the group, including
the v6only listener.

That delivers IPv4 connections to an IPV6_V6ONLY socket and mixes
address families in one reuseport group. Should a mismatch here fail
with -EADDRINUSE, or be skipped so the socket gets its own group?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/cover.1797120240.git.lucien.xin%40gmail.com
