Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797347128;
	b=N7If5dayesiOffeiY7Ae4DzItPOqtGBI1LkHCrPZJg4BHfErhseqxFMd3zEBpH74+cpc
	 BQDzY7ypyEH6gmQQ8QdYEWi/HogfOkOA3ctro3GlY4kBB6z87h1nsNHTrqdYKxwQquX9V
	 eEq82cOLnyDoh/0X12o0vnIW5j+Cwh9r3GSU/XPArkjEOQao+8O4hDMM2KwIqCAzxrEJ1
	 RXwdQ9cpMIbFgV5jQPVafOi5w0ulnlU3h7kM2jgTUXSmUH+8/jQGTOPv8s1AEIsKk2wYa
	 zbbsrJmAupI2owjjMLV4SWnGxGbsWAoVkfWGIXCXk6jLKc5kTIWmm//ZNi8NzXHIZgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797347128;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=wdfK7S3tYQdAbrDPK/MifLIKCHnWvfA8Z8PFH4sDiSA=;
	b=bYDhgF951GY1vhBq7eLFJsnMbN41Wm1E3H3gHRZBn+giDBy0ag4bqwjnILmpAkVrtjFW
	 QkNmULbi8Zrg+zJrdc833VHojJF7Kuzhybzjmd0PZxXjeNDPAp661ky0JfBIK0zFyHa0e
	 b5hxF3tvYSYZ3eLxbdD17UZ/O75wogmUzBB1I6NqrVXpZ9rCr7ZNma7VdscHPMlDWU90B
	 2AX7Cq80Uo/hhprw3+ZMgNFr7H68B4LzmVigODjmxsyUVklg4LoNmSofIVlYlJ3Y3u8jW
	 qaKPeXnblmAxYuhT0C66fMfQZSgPGCBzdre7DIRBeGnC+tFPdg3xoDaLBy9H26Q+dQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZjAKNH7W;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B60E606A31F;
	Tue, 15 Dec 2026 15:05:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZjAKNH7W
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F3DDF1F01565;
	Tue, 15 Dec 2026 15:05:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797347128;
	bh=wdfK7S3tYQdAbrDPK/MifLIKCHnWvfA8Z8PFH4sDiSA=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=ZjAKNH7Wt6x5bFe3hzolfwj1Wc8vMjp60H9ERJtoiJDV3of24wkoI4vEuqrT4JMGN
	 vyQ641dDyRMGCGbWy/8k7xlrH+sVOlUpJM9xCV1UGJFQqFze/sZcXhvq91eZnvmHFF
	 +pC1vTC4XrsRP0un/vYaQifygQvJ3Bzv8iymuomdApR2+a0ObdgPccv3aQZ8WcFRR0
	 XvyROUD49FPEqL6yfSWgZajnHZae2ggHujkWyCPrkifMWXIt+QPhF/IyCZrEnyTVFx
	 9bLT2DoGqx7BB1C8lMTcGoS4vyNUKig5qw1dALqhDP0cS6dKvIkWFn3moulh2YaElA
	 1y5C+H01xa0Yw==
Subject: Re: [PATCH net-next 14/15] quic: support socket ioctls and socket
 dump via procfs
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
Date: Tue, 15 Dec 2026 15:05:25 +0000
Message-ID: <179734712557.3136.15838905190802386591@kernel.org>
In-Reply-To: <eaeb938c1d0c8aab518a834896cd2de0c7a4e523.1797120240.git.lucien.xin@gmail.com>
References: <eaeb938c1d0c8aab518a834896cd2de0c7a4e523.1797120240.git.lucien.xin@gmail.com>
X-sashiko-severity: Medium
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

Thank you for your contribution! Sashiko AI review found 3 potential
issue(s) to consider.

Critical: 0 =C2=B7 High: 0 =C2=B7 Medium: 1 =C2=B7 Low: 2

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] quic: racy lockless hlist_nulls procfs walk can jump tables or
  loop
- [Low] The commit message documents a /proc/net/quic/conns format that
  the code does not produce.
- [Low] quic_conns_seq_show() (net/quic/protocol.c) reads sk->sk_state,
  outq->window, outq->inflight and quic_packet(sk)->mss (through=E2=80=A6

--

quic: support socket ioctls and socket dump via procfs

This commit adds SIOCINQ, SIOCOUTQ and SIOCOUTQNSD ioctl support to QUIC
sockets. It also adds /proc/net/quic/conns, which dumps connection
sockets per netns, and /proc/net/quic/eps, which dumps listening sockets.

> The state dump is organized per network namespace (netns) and appears
> in the following format:
>
> LOCAL_ADDRESS   REMOTE_ADDRESS  UDP_ADDRESS     STATE   WINDOW  MSS   ...
> 127.0.0.1:1234  127.0.0.1:43019 0.0.0.0:1234    1       131926  65491
> 0.0.0.0:1234    0.0.0.0:0       0.0.0.0:1234    10      0       0
> 127.0.0.1:43019 127.0.0.1:1234  127.0.0.1:43019 1       132351  65491

[Severity: Low]
Does this sample match what /proc/net/quic/conns prints? The header
written by quic_conns_seq_show() is:

    seq_printf(seq, "SOCK\tSTATE\tLOCAL_ADDRESS\tREMOTE_ADDRESS\t"
                    "UDP_ADDRESS\tWINDOW\tMSS\tIN_FLIGHT\t"
                    "TX_QUEUE\tRX_QUEUE\tSNDBUF\tRCVBUF\t"
                    "UID\tINODE\n");

Each row starts with the %pK socket pointer and sk_state, followed by the
addresses. So STATE comes before the addresses. The output also has SOCK,
UID and INODE columns, and the sample shows none of them.

The second row looks like a listening socket, since 10 is
QUIC_SS_LISTENING. quic_hash() adds listening sockets only to the listen
hash through quic_listen_sock_head(). quic_conns_seq_start() calls:

    return quic_get_idx_sock(seq, *pos - 1, false);

That call walks only quic_sock_head(). Wouldn't that row appear only in
/proc/net/quic/eps?

Is this sample from an earlier version of the patch, before eps was split
out? Could it be updated to match the current output?

> diff --git a/net/quic/protocol.c b/net/quic/protocol.c
> index 1643dcb12d2b9..8b215fa0e06d9 100644
> --- a/net/quic/protocol.c
> +++ b/net/quic/protocol.c

[ ... ]

> +static int quic_conns_seq_show(struct seq_file *seq, void *v)
> +{
> +	struct quic_path_group *paths;
> +	struct quic_outqueue *outq;
> +	struct sock *sk =3D v;
> +	struct net *net;
> +	uid_t uid;
> +
> +	if (v =3D=3D SEQ_START_TOKEN) {
> +		seq_printf(seq, "SOCK\tSTATE\tLOCAL_ADDRESS\tREMOTE_ADDRESS\t"
> +				"UDP_ADDRESS\tWINDOW\tMSS\tIN_FLIGHT\t"
> +				"TX_QUEUE\tRX_QUEUE\tSNDBUF\tRCVBUF\t"
> +				"UID\tINODE\n");
> +		return 0;
> +	}
> +
> +	net =3D seq_file_net(seq);
> +	seq_printf(seq, "%pK\t%d\t", sk, sk->sk_state);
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
Do these plain loads of outq->window, outq->inflight and
quic_packet(sk)->mss race with the socket owner? quic_conns_seq_show()
holds only rcu_read_lock() and a socket reference, not the socket lock.
Meanwhile the transmit and ack paths write these fields, for example:

net/quic/packet.c:
    outq->inflight +=3D sent->len;
    ...
    packet->mss =3D (u16)mss;

net/quic/outqueue.c:
    outq->window =3D window;

The same seq_printf() wraps sk_wmem_queued, sk_sndbuf and sk_rcvbuf in
READ_ONCE(), but window, inflight and mss get no annotation. The
sk->sk_state read in the first seq_printf() above is also a plain load.

Could KCSAN report these as data races? Would READ_ONCE() here, with
matching WRITE_ONCE() on the writer side, be more consistent?

Also, quic_packet_mss() computes packet->mss - quic_packet_taglen(packet)
from two separate loads. Can the printed MSS therefore come from two
different states?

> +
> +	uid =3D from_kuid_munged(seq_user_ns(seq), sock_net_uid(net, sk));
> +	seq_printf(seq, "%u\t%llu\n", uid, sock_i_ino(sk));
> +
> +	return 0;
> +}

[ ... ]

> @@ -197,6 +197,196 @@ struct quic_net *quic_net(struct net *net)
>  }
> =20
>  #if IS_ENABLED(CONFIG_PROC_FS)
> +struct quic_iter_state {
> +	struct seq_net_private p;
> +	u32 bucket;
> +};
> +
> +static struct sock *quic_get_bucket_sock(struct seq_file *seq, bool listen)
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
> +
> +static struct sock *quic_get_first_sock(struct seq_file *seq, bool listen)
> +{
> +	struct quic_iter_state *st =3D seq->private;
> +
> +	st->bucket =3D 0;
> +	return quic_get_bucket_sock(seq, listen);
> +}
> +
> +static struct sock *quic_get_next_sock(struct seq_file *seq, struct sock *=
sk,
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
> +
> +static int quic_conns_seq_show(struct seq_file *seq, void *v)
> +{
> +	struct quic_path_group *paths;
> +	struct quic_outqueue *outq;
> +	struct sock *sk =3D v;
> +	struct net *net;
> +	uid_t uid;
> +
> +	if (v =3D=3D SEQ_START_TOKEN) {
> +		seq_printf(seq, "SOCK\tSTATE\tLOCAL_ADDRESS\tREMOTE_ADDRESS\t"
> +				"UDP_ADDRESS\tWINDOW\tMSS\tIN_FLIGHT\t"
> +				"TX_QUEUE\tRX_QUEUE\tSNDBUF\tRCVBUF\t"
> +				"UID\tINODE\n");
> +		return 0;
> +	}
> +
> +	net =3D seq_file_net(seq);
> +	seq_printf(seq, "%pK\t%d\t", sk, sk->sk_state);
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
> +
> +	uid =3D from_kuid_munged(seq_user_ns(seq), sock_net_uid(net, sk));
> +	seq_printf(seq, "%u\t%llu\n", uid, sock_i_ino(sk));
> +
> +	return 0;
> +}
> +
> +static void *quic_conns_seq_start(struct seq_file *seq, loff_t *pos)
> +{
> +	rcu_read_lock();
> +
> +	if (!*pos)
> +		return SEQ_START_TOKEN;
> +
> +	return quic_get_idx_sock(seq, *pos - 1, false);
> +}
> +
> +static void *quic_conns_seq_next(struct seq_file *seq, void *v, loff_t *po=
s)
> +{
> +	struct sock *sk;
> +
> +	++*pos;
> +	if (v =3D=3D SEQ_START_TOKEN)
> +		sk =3D quic_get_first_sock(seq, false);
> +	else
> +		sk =3D quic_get_next_sock(seq, v, false);
> +	return sk;
> +}
> +
> +static void quic_conns_seq_stop(struct seq_file *seq, void *v)
> +{
> +	if (v && v !=3D SEQ_START_TOKEN)
> +		sock_put((struct sock *)v);
> +
> +	rcu_read_unlock();
> +}
> +
> +static int quic_eps_seq_show(struct seq_file *seq, void *v)
> +{
> +	struct quic_path_group *paths;
> +	struct sock *sk =3D v;
> +	struct net *net;
> +	uid_t uid;
> +
> +	if (v =3D=3D SEQ_START_TOKEN) {
> +		seq_printf(seq, "SOCK\tSTATE\tLOCAL_ADDRESS\tUDP_ADDRESS\t"
> +				"UID\tINODE\n");
> +		return 0;
> +	}
> +
> +	net =3D seq_file_net(seq);
> +	seq_printf(seq, "%pK\t%d\t", sk, sk->sk_state);
> +
> +	paths =3D quic_paths(sk);
> +	quic_seq_dump_addr(seq, quic_path_saddr(paths, 0));
> +	quic_seq_dump_addr(seq, quic_path_uaddr(paths, 0));
> +
> +	uid =3D from_kuid_munged(seq_user_ns(seq), sock_net_uid(net, sk));
> +	seq_printf(seq, "%u\t%llu\n", uid, sock_i_ino(sk));
> +
> +	return 0;
> +}
> +
> +static void *quic_eps_seq_start(struct seq_file *seq, loff_t *pos)
> +{
> +	rcu_read_lock();
> +
> +	if (!*pos)
> +		return SEQ_START_TOKEN;
> +
> +	return quic_get_idx_sock(seq, *pos - 1, true);
> +}
> +
> +static void *quic_eps_seq_next(struct seq_file *seq, void *v, loff_t *pos)
> +{
> +	struct sock *sk;
> +
> +	++*pos;
> +	if (v =3D=3D SEQ_START_TOKEN)
> +		sk =3D quic_get_first_sock(seq, true);
> +	else
> +		sk =3D quic_get_next_sock(seq, v, true);
> +	return sk;
> +}
> +
> +static void quic_eps_seq_stop(struct seq_file *seq, void *v)
> +{
> +	if (v && v !=3D SEQ_START_TOKEN)
> +		sock_put((struct sock *)v);
> +
> +	rcu_read_unlock();
> +}
> +
>  static const struct snmp_mib quic_snmp_list[] =3D {
>  	SNMP_MIB_ITEM("QuicConnCurrentEstabs", QUIC_MIB_CONN_CURRENTESTABS),
>  	SNMP_MIB_ITEM("QuicConnPassiveEstabs", QUIC_MIB_CONN_PASSIVEESTABS),

[Severity: Medium]
quic: racy lockless hlist_nulls procfs walk can jump tables or loop

Severity calibration: Consequence includes cross-table traversal (dumping con=
nected chash sockets inside /proc/net/quic/eps), skipping/duplicating buckets=
 during connection migration, and backward list traversal allowing non-termin=
ating /proc/net/quic/eps reads that escalate into unbounded RCU read-side spi=
nning inside quic_get_idx_sock(); no memory corruption or UAF occurs because =
SOCK_RCU_FREE keeps struct sock valid across rcu_read_lock(). Actor/threat-mo=
del boundary: Triggerable by an unprivileged local user in the same netns via=
 concurrent listen()/connect() syscalls and reading mode-0444 /proc/net/quic/=
eps, but CONFIG_IP_QUIC is marked Experimental in net/quic/Kconfig so this is=
 a regular bug rather than a Critical security vulnerability. Likelihood/prec=
onditions: Bucket jumps occur whenever connection migration races with /proc/=
net/quic/conns reads, while cross-table jumps and non-terminating backward lo=
ops require active concurrent listen(fd, 0)/listen(fd, N) or listen(fd, 0)/co=
nnect() transitions racing with seq_next.

1. quic_get_bucket_sock() and quic_get_next_sock() walk quic_hashinfo.chash a=
nd quic_hashinfo.lhash solely under rcu_read_lock(), without acquiring the pe=
r-bucket head->lock (spin_lock_bh) and without checking get_nulls_value(node)=
 =3D=3D st->bucket. Furthermore, quic_get_next_sock() uses rcu_dereference_ra=
w() instead of hlist_nulls_next_rcu(), bypassing lockdep RCU validation.
2. Between seq_show() returning and quic_get_next_sock() resuming from node =
=3D rcu_dereference_raw(sk->sk_nulls_node.next), another CPU can unhash sk vi=
a __sk_nulls_del_node_init_rcu() and rehash it via __sk_nulls_add_node_rcu(),=
 overwriting sk->sk_nulls_node.next.
3. Cross-table jump (lhash to chash): Calling listen(fd, 0) in quic_inet_list=
en() (net/quic/protocol.c:63-68, 123-124) unhashes sk from lhash and sets QUI=
C_SS_CLOSED. A subsequent connect() in quic_connect() (net/quic/socket.c:608,=
 665) hashes the same sk into chash. A concurrent /proc/net/quic/eps reader c=
alling quic_get_next_sock(seq, sk, true) then follows sk->sk_nulls_node.next =
straight into a chash bucket and dumps connected sockets while skipping the r=
est of lhash[st->bucket].
4. Bucket jump on migration: Connection migration in quic_frame_path_response=
_process() (net/quic/frame.c:2221-2227) unhashes sk from chash[B] and rehashe=
s it at the head of chash[B'], causing quic_get_next_sock() to jump into chas=
h[B'], terminate on nulls(B') without validating get_nulls_value(node) !=3D s=
t->bucket, and advance st->bucket to B + 1.
5. Unbounded backward loop: Although the patch changelog notes that perfectly=
 consistent debug dumps are not required, unhashing and rehashing at the head=
 of the same bucket reverses node order (head -> sk2 -> sk1 becomes head -> s=
k1 -> sk2 via listen(fd, 0) followed by listen(fd, N)). Two sockets alternati=
ng listen(0)/listen(N) in the same lhash bucket cause quic_get_next_sock() to=
 step backwards from sk1 to sk2 and sk2 to sk1 indefinitely without reaching =
EOF, continuously increasing *pos and causing unbounded RCU read-side spinnin=
g in quic_get_idx_sock(). Holding the per-bucket spin_lock_bh(&head->lock) ac=
ross bucket iteration (as TCP/UDP procfs iterators do) avoids all three failu=
re modes.

--=20
Sashiko AI review =C2=B7 https://netdev-ai.bots.linux.dev/sashiko/#/patchset/=
cover.1797120240.git.lucien.xin%40gmail.com
