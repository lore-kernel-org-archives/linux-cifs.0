Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797206797;
	b=S2WFR1bBFoaMR/6rL+Vih3l4smT1MJ/Hrl3WyBqa0s1FSz5uaAmOvwQZYAd8V9q53cYQ
	 Vwpd7Pm9YR7+3KXLiBFlFFX/kg+ATVxTyaI+B1M7Up1rJn2s1gfNwMX46a1fjrRJrUTyG
	 xTCik0OXRwF/YderZZ+viPV+PFdsqH/ztVaNePBAD83cp6KwGPvsOuxqwG95Gnva+S1Xw
	 GLl4fssgw/8qPxVLFcBJczXnPqDWY7IgeB4XbxQU2iObAV7C7BGaUE1KCWQ2yPgtPYCv8
	 cUxaiWZ1cDCXecXHC+qEEiXEPgkZ31/zisKhBQ8LEK81XfwndQwF7CLIgeZhYfr2Prw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797206797;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=XR38rE7dpId2Y6V+NtbkKsvhsQETLBb/XK9W7gOT7EQ=;
	b=lazdd/s2Z8yUcJwO7BVCBSxnia6VucAuXaidne5IYuKzEFYTi3Wa5KRSla0XhKWyhFSE
	 Tk8lzMZGot5jSO3TCYLJbNtwG9nR4BczLCPMhzfywI1JOK2QSl+gattI2ZPUmxd4GCY/r
	 YWCuvx1ZKec/vXEwkncSYV8NiuDUZWo1wFFLtOrTgpRPnFWn25Ks+jXxRggrzp7qjYWeJ
	 IOFZg/usnF3kICeuTKRV1GJpISz9sBSC+gVjeTno9pUS5Bc9LCKc+1fKFOm46gK6uQvfm
	 24EPV37ZfD4+tODNtXxKrjPeTU/1csM4Qv2lxB2Mbhu13+fxSKgYIpxfyLLXCUS9gUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EGE5N7Sr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C241606A31D
	for <linux-cifs@vger.kernel.org>; Mon, 14 Dec 2026 00:06:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EGE5N7Sr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BEE851F00936;
	Mon, 14 Dec 2026 00:06:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797206796;
	bh=XR38rE7dpId2Y6V+NtbkKsvhsQETLBb/XK9W7gOT7EQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=EGE5N7SrveUyFCdUQaB1MlZhs8tRYT69RRPD8hy6/cCTEURi8VhQL6NCGEUrb2ZGw
	 i1P7KdLzrPgzbw9yOIGqp1wmQoE4qD9AyqYJeMXEmPFkRln/xUJGFJX57gElnaK3nJ
	 tOYFdw73xoNgdhhI+2awlLJ1ar8ojfFdUCUod59IwEw+pJlXSw8luYhrNnIwKnIx5K
	 tLs9y2M9QvhRVd/0Pi3gbylzbynB96Y1ro3fg8Fe07e+jKc6S+bxDeByMF6y/kghG/
	 PunbkF38+KS3lXLYoKjaKdtRjJhMMJFJN5Ugh5Q3Azd7fmfpP3hZWptQGVxn1bbVms
	 mt9ioXW1+6iHw==
Message-ID: <sashiko-outbox-267477@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next 14/15] quic: support socket ioctls and socket
 dump via procfs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Xin Long" <lucien.xin@gmail.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <eaeb938c1d0c8aab518a834896cd2de0c7a4e523.1797120240.git.lucien.xin@gmail.com>
References: <cover.1797120240.git.lucien.xin@gmail.com>
 <eaeb938c1d0c8aab518a834896cd2de0c7a4e523.1797120240.git.lucien.xin@gmail.com>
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
Date: Mon, 14 Dec 2026 00:06:36 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] quic: racy lockless hlist_nulls procfs walk can jump tables
  or loop
- [Medium] quic: O(N^2) rescan, sk_refcnt bouncing, and long RCU section
  in procfs dump
- [Low] quic: commit message contradicts /proc/net/quic/conns format and
  filtering
- [Low] quic: expose struct sock pointers via %pK in new /proc/net/quic
  files
- [Low] quic: unsynchronized reads of path[0], sk_state, outq, and
  packet in seq_show()
--

commit 67acccab67026e8b086c5d9cefcfc28e679ebc4d
Author: Xin Long <lucien.xin@gmail.com>

quic: support socket ioctls and socket dump via procfs

This commit implements SIOCINQ, SIOCOUTQ, and SIOCOUTQNSD ioctls for QUIC
sockets and adds /proc/net/quic/conns and /proc/net/quic/eps to dump
connection and listening sockets per network namespace.

> The state dump is organized per network namespace (netns) and appears
> in the following format:
>
> LOCAL_ADDRESS   REMOTE_ADDRESS  UDP_ADDRESS     STATE   WINDOW  MSS   ...
> 127.0.0.1:1234  127.0.0.1:43019 0.0.0.0:1234    1       131926  65491
> 0.0.0.0:1234    0.0.0.0:0       0.0.0.0:1234    10      0       0
> 127.0.0.1:43019 127.0.0.1:1234  127.0.0.1:43019 1       132351  65491

[Severity: Low]
Does this example match the output of /proc/net/quic/conns?

quic_conns_seq_show() prints SOCK and STATE before LOCAL_ADDRESS and
appends UID and INODE at the end.  It also iterates only chash
(listen =3D false), while quic_hash() puts listening sockets in lhash, so
the state 10 listening row shown above only appears in /proc/net/quic/eps.

> diff --git a/net/quic/protocol.c b/net/quic/protocol.c
> index 1643dcb12d2b9..8b215fa0e06d9 100644
> --- a/net/quic/protocol.c
> +++ b/net/quic/protocol.c
> @@ -197,6 +197,196 @@ struct quic_net *quic_net(struct net *net)

[ ... ]

> +static struct sock *quic_get_bucket_sock(struct seq_file *seq, bool list=
en)
> +{
> +	struct quic_iter_state *st =3D seq->private;
> +	struct net *net =3D seq_file_net(seq);
> +	struct hlist_nulls_node *node;
> +	struct quic_shash_head *head;
> +	struct sock *sk;
> +	u32 size;
> +
> +	size =3D listen ? quic_listen_sock_hash_size() : quic_sock_hash_size();
> +	for (; st->bucket < size; st->bucket++) {
> +		head =3D listen ? quic_listen_sock_head(st->bucket) :
> +				quic_sock_head(st->bucket);
> +		sk_nulls_for_each_rcu(sk, node, &head->head) {
> +			if (net =3D=3D sock_net(sk) &&
> +			    likely(refcount_inc_not_zero(&sk->sk_refcnt)))
> +				return sk;
> +		}
> +	}
> +	return NULL;
> +}

[ ... ]

> +static struct sock *quic_get_next_sock(struct seq_file *seq, struct sock=
 *sk,
> +				       bool listen)
> +{
> +	struct quic_iter_state *st =3D seq->private;
> +	struct net *net =3D seq_file_net(seq);
> +	struct hlist_nulls_node *node;
> +	struct sock *nsk;
> +
> +	node =3D rcu_dereference_raw(sk->sk_nulls_node.next);
> +	sock_put(sk);
> +
> +	while (!is_a_nulls(node)) {
> +		nsk =3D hlist_nulls_entry(node, struct sock, sk_nulls_node);
> +		if (net =3D=3D sock_net(nsk) &&
> +		    likely(refcount_inc_not_zero(&nsk->sk_refcnt)))
> +			return nsk;
> +		node =3D rcu_dereference_raw(node->next);
> +	}
> +
> +	st->bucket++;
> +	return quic_get_bucket_sock(seq, listen);
> +}

[Severity: Medium]
Can this lockless hlist_nulls traversal loop indefinitely or jump into the
wrong hash table when a socket is rehashed concurrently?

Neither quic_get_bucket_sock() nor quic_get_next_sock() holds head->lock
or validates get_nulls_value(node) against st->bucket.  When two listening
sockets share an lhash bucket (head -> sk2 -> sk1), unhashing and
rehashing at the bucket head reverses their order:

CPU0 (read /proc/net/quic/eps)      CPU1
quic_eps_seq_show(sk1)
                                    quic_inet_listen(sk1, 0)
                                      unhash(sk1)
                                    quic_inet_listen(sk1, N)
                                      hash(sk1)  /* head -> sk1 -> sk2 */
quic_get_next_sock(sk1)
  node =3D sk1->sk_nulls_node.next    /* points back to sk2 */
  returns sk2                       <-- revisits earlier socket

Alternating listen(fd, 0) and listen(fd, N) on sk1 and sk2 keeps
quic_get_next_sock() stepping backwards between them without reaching EOF,
growing *pos and causing unbounded RCU read-side spinning in
quic_get_idx_sock().

Similarly, listen(fd, 0) followed by quic_connect() moves sk from lhash
into chash so /proc/net/quic/eps jumps into chash, and connection
migration in quic_frame_path_response_process() causes bucket jumps in
chash.  quic_get_next_sock() also uses rcu_dereference_raw() instead of
hlist_nulls_next_rcu(), bypassing lockdep RCU checks.  Holding
spin_lock_bh(&head->lock) across bucket iteration (as TCP and UDP procfs
iterators do) avoids these races.

> +
> +static struct sock *quic_get_idx_sock(struct seq_file *seq, loff_t pos,
> +				      bool listen)
> +{
> +	struct sock *sk =3D quic_get_first_sock(seq, listen);
> +
> +	while (sk && pos--)
> +		sk =3D quic_get_next_sock(seq, sk, listen);
> +	return sk;
> +}

[Severity: Medium]
Does restarting from bucket 0 on every seq_file chunk make full procfs
dumps O(N^2) while bouncing sk_refcnt cachelines under a single RCU
section?

seq_read_iter() reads in PAGE_SIZE chunks and calls stop() then start() on
each chunk.  Because quic_iter_state only tracks bucket and
quic_get_idx_sock() calls quic_get_first_sock(), every 4 KB chunk rescans
from bucket 0 across up to 16,384 buckets (quic_hash_tables_init()) and
all prior sockets.

Each skipped socket also executes refcount_inc_not_zero(&sk->sk_refcnt)
and sock_put(sk) even though quic_init_sock() sets SOCK_RCU_FREE and
rcu_read_lock() is held throughout, bouncing sk_refcnt cachelines against
live traffic.  Holding a single uninterrupted rcu_read_lock() across the
entire scan without cond_resched() also risks RCU stalls and scheduling
latency spikes at high socket counts.  Caching the last position, bucket,
and offset in quic_iter_state (as tcp_seq_start() does) and relying on
SOCK_RCU_FREE avoids the quadratic rescan and refcount traffic.

[ ... ]

> +static int quic_conns_seq_show(struct seq_file *seq, void *v)
> +{

[ ... ]

> +	net =3D seq_file_net(seq);
> +	seq_printf(seq, "%pK\t%d\t", sk, sk->sk_state);

[Severity: Low]
Should these new procfs files omit the %pK SOCK pointer column?

Commit 7c0ec6288b49 ("net: Replace %pK output with 0") removed %pK socket
pointers from /proc/net/* dumps across net/, keeping a literal 0 only in
existing files for ABI compatibility, because kernel policy prohibits new
%p/%pK pointer exposures.  Both /proc/net/quic/conns and
/proc/net/quic/eps are new world-readable (0444) files with no legacy ABI
to preserve.

> +
> +	paths =3D quic_paths(sk);
> +	quic_seq_dump_addr(seq, quic_path_saddr(paths, 0));
> +	quic_seq_dump_addr(seq, quic_path_daddr(paths, 0));
> +	quic_seq_dump_addr(seq, quic_path_uaddr(paths, 0));
> +
> +	outq =3D quic_outq(sk);
> +	seq_printf(seq, "%u\t%u\t%u\t%u\t%u\t%u\t%u\t", outq->window,
> +		   quic_packet_mss(quic_packet(sk)), outq->inflight,
> +		   READ_ONCE(sk->sk_wmem_queued), sk_rmem_alloc_get(sk),
> +		   READ_ONCE(sk->sk_sndbuf), READ_ONCE(sk->sk_rcvbuf));

[Severity: Low]
Can concurrent socket teardown or path migration race with these
unsynchronized reads in quic_conns_seq_show() and quic_eps_seq_show()?

Holding sk_refcnt does not prevent quic_close() -> sk_common_release() ->
quic_destroy_sock() -> quic_path_unbind() from zeroing path[0] addresses
with memset() concurrently.  If sa_family is cleared before the address is
printed, quic_af_ipv4() evaluates false and quic_v6_seq_dump_addr()
formats partially zeroed IPv4 memory as IPv6.

quic_path_swap() also updates path[0] under paths->path_seq, and
sk->sk_state, outq->window, outq->inflight, and quic_packet_mss() are read
with plain loads racing against socket-lock writers, triggering KCSAN data
races and torn output.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797120240.gi=
t.lucien.xin@gmail.com?part=3D14
