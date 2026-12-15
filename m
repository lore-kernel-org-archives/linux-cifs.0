Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797347097;
	b=q3WqVrJ3t1bL9rpJhqUhd94Tnv8aJ7u7JJrsfQNwndkIRcPoU3S3gG1B8jDKokuYcv3Z
	 e5CTm8XpgWyxKWSUPHZVxgctR1tBmIi1+CMpw89AX8tHkyazBLOrtYmH7AMBNRV1RPdqk
	 dSId+4EWB6zUDx7HZtkodYVFFK9j+Ggz2gyYBVW2xhH8ZIf930tCzssmbnCh0uGgeVxiF
	 7zdh8LzmZjhNOq491WLdybHvanBv2OqatBkutMGHN8nGfQ6BAwxpG0lRp3o0kgXDSfu0d
	 LpadWvo5V49kNGbOghk9uhAZ0J5szUzW7h2V+7EA3tT7RdzZLtBkjTYFv7jZVFSf6/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797347097;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=c1zZs5YCpbRJEo7QFD0ncuRH8X9Yyckhe8Ca9cHttOw=;
	b=RvxvK5QfvFUc2/JffK66xsgb+TzavAviNUzBL5YQCT0GMOm6Tjj4qItx9SBOCwK0/FT8
	 NXnVE/IX05TZVEEbdDwzGJw+lN4ty1DAi4mxOioPdDug6d1uE/yxSpTR6ewd+dxwxQAYi
	 EyUersyo1SeD0RR1IZHlScuEawrBAhAlgZrO9Nz/Os8eFR0rAXXh525OBoeKtFaIgQLib
	 c9JMh4Q6Jjl+Yt8ws9Awdo+VW7VBPy5yXOahrCEZ5evfzb1NGZAqxb3QqFeNnzrtC8Q3q
	 jeOyvldr/0Jiw3kbcaMsZ6fel63HgdDu4z+6ZKM2lK5UKwIajgRem48WeazL2lJQmyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X5Vq777F;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91A61606A321;
	Tue, 15 Dec 2026 15:04:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X5Vq777F
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 117611F01564;
	Tue, 15 Dec 2026 15:04:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797347097;
	bh=c1zZs5YCpbRJEo7QFD0ncuRH8X9Yyckhe8Ca9cHttOw=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=X5Vq777F1VExOJQZpj5Fc3BIUOwSG0R6q5zPd5tDb6gn79fP05i+jkTr2L4jIHOLE
	 VF601AFjU6dFnoDdZ/STSrRd030Sl3Z8NZ/KidDa482HfAeD/3zN1wCgfSqMz7RPlM
	 7UU8vz3oAlwh3/tF8KxQFxU2/cY2QO5R5TqScq8OYX/6zOTF9+hPaSgjp/5Rd8YWJB
	 hMxZ4nzYF2sWOrgFTSc2tkVLeRTGKl2zyam/EqUn1ZidSgDNXRtyqQ365tiUdA+l2n
	 ZYYLyRsiTc9AOJeKFpKVBq4nfSK1HKAnuUkJsfemgRKTE7ggDUKaTzR1DutTGg9lJQ
	 b/+WLMCwkFBDQ==
Subject:
 Re: [PATCH net-next 03/15] quic: implement outqueue sack and retransmission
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
Date: Tue, 15 Dec 2026 15:04:54 +0000
Message-ID: <179734709465.3136.10376856175419219265@kernel.org>
In-Reply-To: <b3c89f2ac831245f536e8e8427a0d40675ea615f.1797120240.git.lucien.xin@gmail.com>
References: <b3c89f2ac831245f536e8e8427a0d40675ea615f.1797120240.git.lucien.xin@gmail.com>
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

Critical: 0 =C2=B7 High: 1 =C2=B7 Medium: 4 =C2=B7 Low: 5

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] quic: quic_outq_update_path() leaves stale path-1 skbs on
  sk_write_queue
- [Medium] quic_outq_get_pto_time() only arms the client anti-deadlock
  PTO when outq->inflight =3D=3D 0.
- [Medium] quic_timer_loss_handler() calls quic_outq_transmit_pto()
  without checking that the PTO deadline has actually passed.
- [Medium] Each call to quic_outq_transmitted_sack() for one ACK range
  walks packet_sent_list backward from the tail.
- [Medium] quic: missing send_ready and server checks in zero-inflight
  PTO handling
- [Low] The commit message leaves out several new exported APIs and
  protocol rules that this patch adds: - quic_outq_space_discard() (RFC=E2=80=
=A6
- [Low] quic_outq_retransmit_frame() inserts requeued frames into
  control_list by packet number.
- [Low] quic_outq_transmitted_sack() resets pto_count only 'if (acked &&
  quic_paths(sk)->validated)'.
- [Low] The early-stop check in quic_outq_transmit_pto() says it stops
  the timer 'as quic_outq_update_loss_timer() does'.
- [Low] The pr_debug() in quic_outq_transmitted_sack() prints the s64
  parameters 'largest' and 'smallest' with %llu instead of %lld.

--

quic: implement outqueue sack and retransmission

This patch adds packet_sent_list and transmitted_list to the QUIC outqueue
for ACK processing and loss detection. It also adds the loss detection
timer handling (PTO). In addition, it caps the MSS at the peer's
max_udp_payload_size, syncs sk_sndbuf with the congestion window, and
resets frame paths after migration.

> During migration, quic_outq_update_path() now resets frame->path on the
> control and transmitted lists, as well as the path for the next delayed
> ACK. It is called after quic_path_unbind() in quic_timer_path_handler().

[Severity: Low]
This isn't a bug, but this patch adds quic_outq_update_path() rather than
changing it, so "now resets" reads a bit oddly.

The commit message also leaves out several new interfaces and rules added
here:

  - quic_outq_space_discard() (rfc9002 A.11). It purges packet_sent_list
    and control_list for a level, drops the keys and resets pto_count.
  - quic_outq_control_list_purge().
  - quic_outq_retransmit_all(), which requeues frames on Retry/VN.
  - The fail mode of quic_outq_reset_ecn(). It sets paths->ecn_probes to
    U8_MAX, which stops ECN probing permanently.
  - quic_is_confirmed(), which holds back the 1-RTT PTO until the Handshake
    keys are discarded.
  - The PTO path, which resends old frames from transmitted_list through
    quic_outq_transmit_single() and quic_outq_transmit_old().

Could these be described in the commit message?

> diff --git a/net/quic/outqueue.c b/net/quic/outqueue.c
> index 5a6b48acbb22b..738840485f430 100644
> --- a/net/quic/outqueue.c
> +++ b/net/quic/outqueue.c

[ ... ]

> @@ -575,6 +690,665 @@ void quic_outq_transmit_app_close(struct sock *sk)

[ ... ]

> +void quic_outq_transmitted_sack(struct sock *sk, u8 level, s64 largest,
> +				s64 smallest, s64 ack_largest, u32 ack_delay,
> +				u64 *ack_largest_time, gfp_t gfp)
> +{

[ ... ]

> +	quic_outq_path_confirm(sk, level, largest, smallest, gfp);
> +	pr_debug("%s: largest: %llu, smallest: %llu\n", __func__, largest,
> +		 smallest);

[Severity: Low]
This isn't a bug, but largest and smallest are s64. Should this use %lld
rather than %llu?

> +
> +	/* Iterate backwards over sent packets to efficiently process newly
> +	 * ACKed packets.
> +	 */
> +	head =3D &outq->packet_sent_list;
> +	list_for_each_entry_safe_reverse(sent, prev, head, list) {
> +		if (level !=3D sent->level)
> +			continue;
> +		if (sent->number > largest)
> +			continue;
> +		if (sent->number < smallest)
> +			break;

[Severity: High]
quic: quic_outq_update_path() leaves stale path-1 skbs on sk_write_queue

Consequence and blast radius: Kernel NULL pointer dereference in quic_v6_flow=
_route() (dereferencing inet6_sk(sk)->dst_cookie on a PF_INET socket, where i=
net6_sk(sk) is NULL), causing an immediate kernel oops/panic in BH or release=
_sock() context. On PF_INET6 sockets, if packet->path remains 1 after path un=
bind (for example in quic_packet_path_alt_process() or if the PING allocation=
 fails in quic_timer_path_handler()), quic_packet_flush_txq() can also reuse =
a stale cached dst and transmit on an unbound path.
Actor, privilege, and threat-model boundary: Crosses a Linux kernel threat-mo=
del security boundary. Path 1 probing and subsequent unbind can be triggered =
both by an unprivileged local user (via connection migration socket options) =
and by a remote network peer (sending a 1-RTT packet from a different address=
 to trigger server-side alternate path probing, then dropping probes until ti=
meout or completing migration).
Likelihood, preconditions, and confidence: High confidence (verified through =
the final commit of the series, where the issue remains unfixed). Triggering =
the crash requires an asynchronous AEAD crypto transform (supported because q=
uic_crypto_set_cipher() calls crypto_alloc_aead(cipher->aead, 0, 0) without m=
asking CRYPTO_ALG_ASYNC, and non-CLOSE TX frames leave cb->sync =3D=3D 0 so q=
uic_crypto_payload_protect() returns -EINPROGRESS) plus overlap between async=
 encryption completion and path-1 unbind.

Execution path proof:
1. On an established PF_INET QUIC socket (quic_prot has ipv6_pinfo_offset =3D=
=3D 0, so inet6_sk(sk) returns NULL), alternate path probing sends PATH_CHALL=
ENGE (or PATH_RESPONSE/ACK) frames on path 1. quic_packet_pack_frames() sets =
QUIC_SKB_CB(skb)->path =3D 1, and quic_packet_xmit() submits async AEAD encry=
ption with cb->crypto_done =3D quic_packet_encrypt_done.
2. When alternate path probing fails in quic_timer_path_handler() (net/quic/t=
imer.c:80-81), or when connection migration finishes in quic_packet_path_alt_=
process() (added in commit "quic: implement packet processing functions"), qu=
ic_path_unbind(sk, paths, 1) zeroes paths->path[1].daddr and paths->path[1].s=
addr (setting sa_family to 0) and calls quic_outq_update_path(sk).
3. quic_outq_update_path() only resets space->sack_path, outq->control_list, =
and outq->transmitted_list. It does not drop or handle path-1 skbs queued on =
sk->sk_write_queue (nor can it prevent in-flight async-encrypted skbs from ar=
riving in quic_packet_encrypt_done() with cb->path =3D=3D 1), and it does not=
 reset packet->path or the cached dst. Notably, when the socket is locked by =
userspace, quic_release_cb() runs QUIC_F_PATH_DEFERRED (quic_timer_path_handl=
er()) strictly before QUIC_F_TXQ_DEFERRED (quic_packet_flush_txq()), so an al=
ready-completed path-1 skb on sk->sk_write_queue is flushed right after path =
1 is zeroed.
4. quic_packet_flush_txq() dequeues the skb with cb->path =3D=3D 1 and calls =
quic_packet_config(sk, cb->level, 1) -> quic_packet_route(sk) -> quic_flow_ro=
ute(sk, da, sa, &paths->fl) with zeroed da and sa (sa_family =3D=3D 0).
5. In quic_flow_route() (net/quic/family.c:356-360, unchanged with respect to=
 sa_family =3D=3D 0 at series end), the family mismatch check is skipped beca=
use sa->sa.sa_family =3D=3D 0, and quic_af_ipv4(da) evaluates (da->sa.sa_fami=
ly =3D=3D AF_INET) as false, dispatching to quic_v6_flow_route().
6. quic_v6_flow_route() (net/quic/family.c:90-96) immediately evaluates __sk_=
dst_check(sk, np->dst_cookie) with np =3D inet6_sk(sk) =3D=3D NULL, crashing =
the kernel.

Note on path swaps: The sole caller of quic_path_swap() at series end (quic_f=
rame_path_response_process() in net/quic/frame.c) does call __sk_dst_reset(sk=
) before quic_outq_update_path(sk), so stale route reuse on path swap itself =
is not an issue; the concrete defect is the handling of unbound path-1 skbs a=
cross quic_outq_update_path(), quic_packet_flush_txq(), and quic_flow_route().
[comment truncated]

[Severity: Medium]
Can a peer make this walk visit every outstanding sent packet for each ACK
range?

Suppose a range lies entirely below all outstanding packet numbers at this
level. Every entry then hits one of the continue statements. The only break
is on a same-level entry with sent->number < smallest, so the whole
packet_sent_list is walked for that range.

Acknowledging old packet numbers again is allowed. The ACK decoder only
rejects largest >=3D next_pn or negative numbers.

Later in the series, quic_frame_ack_process() calls this function for the
first range plus up to QUIC_PN_MAP_MAX_GABS (32) more ranges per ACK frame:

    if (i >=3D QUIC_PN_MAP_MAX_GABS)
        break;
    quic_outq_transmitted_sack(sk, level, (s64)largest,
                               (s64)smallest, -1, 0, NULL, gfp);

quic_frame_process() does not limit the number of ACK frames per packet.
One 1200-byte datagram could then carry about 17 small ACK frames. That is
roughly 17 * 33 * N list visits in softirq or under the socket lock.

Here N is the number of outstanding packets. N stays large because packets
above max_pn_acked_seen are never declared lost.

The changelog note about backward traversal covers ranges that match recent
sends. Would an early exit help once the walk has passed all entries at this
level?

[ ... ]

> +	/* Reset pto_count unless the client is unsure if the server has
> +	 * validated the client's address.
> +	 */
> +	if (acked && quic_paths(sk)->validated)
> +		outq->pto_count =3D 0;

[Severity: Low]
On a server, does this check do what the comment describes?

The comment, like rfc9002 A.7 PeerCompletedAddressValidation(), describes a
client-only condition. On a server that predicate is always true.

On the server, though, paths->validated means the server has validated the
client's address, as used in quic_outq_limit_check():

    if (quic_is_serv(sk) && !paths->validated) {

It is only set after a client Handshake packet has been processed.

So a server that gets Initial ACKs before any client Handshake packet keeps
its pto_count backoff. That is the case where the server's Handshake flight
was lost. The next Handshake PTO then comes 2^pto_count times later than the
RFC intends.

The "nothing in flight" checks in quic_outq_update_loss_timer() and
quic_outq_transmit_pto() use the same server-side meaning. As a result, an
unvalidated server with nothing in flight arms an anti-deadlock PTO, which
the RFC reserves for clients.

The effect lasts until the first client Handshake packet sets validated and
quic_outq_space_discard() clears pto_count.

[ ... ]

> +static u64 quic_outq_get_pto_time(struct sock *sk, u8 *level)
> +{

[ ... ]

> +	if (!outq->inflight) {
> +		/* If nothing is inflight, PTO is scheduled for the next
> +		 * expected handshake or initial packet.
> +		 */
> +		*level =3D QUIC_CRYPTO_INITIAL;
> +		if (quic_crypto(sk, QUIC_CRYPTO_HANDSHAKE)->send_ready)
> +			*level =3D QUIC_CRYPTO_HANDSHAKE;
> +		return now + duration;
> +	}

[Severity: Medium]
quic: missing send_ready and server checks in zero-inflight PTO handling

Consequence and blast radius: (1) Repeated slab allocation and queueing of un=
sendable, zero-charged QUIC_FRAME_PING frames onto outq->control_list on ever=
y PTO interval until handshake completion or idle socket timeout (rate-limite=
d by exponential PTO backoff up to 2^8 * pto and freed on socket close, so gr=
owth per socket is slow rather than an instant OOM); (2) a server before clie=
nt address validation arms PTO with zero packets in flight and sends unprompt=
ed 1200-byte PING probes, violating RFC 9002 section 6.2.2.1. Actor, privileg=
e, and threat-model boundary: Reachable by an unauthenticated remote network =
peer during QUIC handshake; impact is contained to slow per-socket slab accum=
ulation bypassing sk_sndbuf and spurious server handshake probes without cras=
hes or memory corruption. Likelihood and preconditions: Structurally reachabl=
e during standard TLS 1.3 handshake key installation (quic_sock_set_crypto_se=
cret() installing Handshake RX secret before Handshake TX secret) and on a se=
rver receiving a client Initial ACK before a Handshake packet; unchanged thro=
ugh the end of the series (7f92a82df19003e0f467b668864c4a4efb7987db).

1. In net/quic/outqueue.c:960-968, when !outq->inflight, quic_outq_get_pto_ti=
me() sets *level =3D QUIC_CRYPTO_INITIAL (upgrading to QUIC_CRYPTO_HANDSHAKE =
if HANDSHAKE->send_ready is set) and unconditionally returns now + duration w=
ithout checking quic_crypto(sk, QUIC_CRYPTO_INITIAL)->send_ready.
2. On a client, when userspace installs the Handshake receive key via QUIC_SO=
CKOPT_CRYPTO_SECRET (net/quic/socket.c:2420-2439) before installing the Hands=
hake send key, buffered Handshake packets are processed in quic_packet_handsh=
ake_process() (net/quic/packet.c:1804-1824). If the server's Handshake packet=
 carries no ACK (!packet->has_sack), paths->validated stays 0 while quic_outq=
_space_discard(sk, QUIC_CRYPTO_INITIAL, gfp) discards Initial keys (INITIAL->=
send_ready =3D 0) and empties outq->inflight to 0, then calls quic_outq_updat=
e_loss_timer(sk).
3. With outq->inflight =3D=3D 0, paths->validated =3D=3D 0, INITIAL->send_rea=
dy =3D=3D 0, and HANDSHAKE->send_ready =3D=3D 0, quic_outq_get_pto_time() sti=
ll returns QUIC_CRYPTO_INITIAL and a non-zero time, arming QUIC_TIMER_LOSS. O=
n each PTO firing, quic_outq_transmit_single(sk, QUIC_CRYPTO_INITIAL, gfp) tr=
ansmits nothing because !send_ready, so quic_outq_transmit_pto() falls throug=
h to quic_outq_transmit_frame(sk, QUIC_FRAME_PING, &info, 0, false, gfp). Bec=
ause quic_frame_size(frame) returns 0 for PING frames (frame->bytes =3D=3D 0 =
and frame->stream_fin =3D=3D 0), 0 bytes are charged to sk_wmem_alloc/sk_wmem=
_queued (bypassing sk_sndbuf), the frame remains stranded in control_list whi=
le !send_ready, outq->inflight stays 0, and QUIC_TIMER_LOSS is re-armed repea=
tedly.
4. Furthermore, quic_outq_update_loss_timer() (line 1027) and quic_outq_trans=
mit_pto() (line 1313) only check (!outq->inflight && paths->validated) withou=
t checking quic_is_serv(sk). Per RFC 9002 section 6.2.2.1, only a client arms=
 PTO when no packets are in flight before peer address validation; a server w=
ith outq->inflight =3D=3D 0 and !paths->validated (for example after a client=
 ACKs the server Initial without sending a Handshake packet) erroneously arms=
 PTO and sends unprompted 1200-byte PING probes.

[ ... ]

> +	if (time)
> +		return time;
> +
> +	/* rfc9002#section-6.2.1: no 1-RTT PTO before handshake confirmation. */
> +	if (!quic_is_confirmed(sk))
> +		return time;

[Severity: Medium]
Can a client with 0-RTT data in flight end up with no loss timer here?

Later in the series, quic_packet_sent() books 0-RTT packets into the APP
space and adds them to outq->inflight:

    sent->level =3D packet->level % QUIC_CRYPTO_EARLY;
    ...
    outq->inflight +=3D sent->len;

Take a client in this state:

  - it has sent 0-RTT data
  - its Initial has been ACKed by the server's Initial
  - it has not yet received a server Handshake packet

The Initial and Handshake inflight are both 0, but outq->inflight is not.
So:

  - the !outq->inflight branch is skipped
  - the Initial and Handshake spaces leave time at 0
  - !quic_is_confirmed(sk) is true, so 0 is returned
  - quic_outq_update_loss_timer() and quic_outq_transmit_pto() then call
    quic_timer_stop(sk, QUIC_TIMER_LOSS)

rfc9002 section 6.2.2.1 says the client must keep a PTO armed until it has
received a Handshake ACK and the handshake is confirmed, even if there are
no packets in flight.

Now suppose the server's Handshake flight is lost and the server reaches its
3x anti-amplification limit. The server stops its own timer because
paths->blocked is set, so neither side sends anything. The connection would
then wait for the idle timeout unless a keepalive interval is set.

[ ... ]

> +static void quic_outq_retransmit_frame(struct sock *sk,
> +				       struct quic_frame *frame)
> +{

[ ... ]

> +	f_prio =3D quic_level_prio(frame->level);
> +	list_for_each_entry(pos, head, list) {
> +		p_prio =3D quic_level_prio(pos->level);
> +
> +		if (f_prio > p_prio)
> +			continue;
> +		if (f_prio < p_prio) {
> +			head =3D &pos->list;
> +			break;
> +		}
> +		if (pos->number < 0 || frame->number < pos->number) {
> +			head =3D &pos->list;
> +			break;
> +		}
> +	}
> +	list_add_tail(&frame->list, head);

[Severity: Low]
Does this ordering conflict with the one quic_outq_ctrl_tail() keeps on the
same control_list?

Within a level, quic_outq_ctrl_tail() orders frames as Ping >
Non-ack-eliciting > Ack-eliciting:

    if (frame_prio < quic_frame_prio(pos->type)) {

That puts PINGs first, and quic_outq_limit_check() exempts them from cwnd.

Here, a requeued frame is placed in front of any same-level entry with
pos->number < 0. That includes a PING or ACK that is queued but not yet
sent.

quic_outq_transmit_ctrl() breaks at the first frame that fails
quic_outq_limit_check(). Suppose a PING is still queued (for example
because the server is amplification-blocked). Then
quic_outq_retransmit_mark() or quic_outq_retransmit_all() requeues lost
ack-eliciting control frames. A cwnd-limited retransmitted frame could sit
ahead of the PING and hold it back.

Would that weaken the "PING frames have priority" property that the PMTU
probe note in the changelog relies on?

[ ... ]

> +void quic_outq_transmit_pto(struct sock *sk)
> +{

[ ... ]

> +	/* The timer may have expired just before an ACK emptied the flight,
> +	 * and run after it: quic_timer_stop() does not stop a timer handler
> +	 * waiting for the socket lock or deferred to release_sock().  Stop
> +	 * the timer as quic_outq_update_loss_timer() does.  Otherwise, with
> +	 * nothing in flight, quic_outq_get_pto_time() picks the Handshake
> +	 * level, whose keys the peer has discarded.
> +	 */
> +	if (!outq->inflight && quic_paths(sk)->validated)
> +		return quic_timer_stop(sk, QUIC_TIMER_LOSS);

[Severity: Low]
The comment says this stops the timer the way quic_outq_update_loss_timer()
does. Should it also check paths->blocked, like that function?

    if ((!outq->inflight && paths->validated) || paths->blocked)
        return quic_timer_stop(sk, QUIC_TIMER_LOSS);

The loss timer can be armed just before the server becomes
amplification-blocked:

  1. A packet is sent and quic_outq_update_loss_timer() runs with
     blocked =3D=3D 0, which arms the timer.
  2. The next frame fails quic_outq_limit_check(), which sets blocked =3D 1.
     No later quic_outq_update_loss_timer() call follows.

When that timer fires, quic_outq_transmit_single() is blocked, so a PING
is queued that cannot be sent. pto_count is then incremented, and only
after that does quic_outq_update_loss_timer() stop the timer.

So by the time the server is unblocked, the PTO backoff has doubled.

> +
> +	/* No loss detected, get PTO time and associated packet number space. */
> +	if (!quic_outq_get_pto_time(sk, &level))
> +		return quic_timer_stop(sk, QUIC_TIMER_LOSS);
> +
> +	/* Attempt to send one ACK-eliciting probe packets for PTO. */
> +	if (quic_outq_transmit_single(sk, level, gfp))
> +		goto out;

[Severity: Medium]
Can this send a spurious PTO probe if the handler runs after the timer has
been re-armed to a later deadline?

quic_timer_loss_handler() calls quic_outq_transmit_pto() without checking
that the PTO deadline has passed. The handler can run late in two ways.

First, quic_timer_timeout() defers it when the user owns the socket.
release_sock() runs __release_sock() first, which processes the backlogged
ACKs. Only after that does quic_release_cb() call
quic_timer_loss_handler().

Second, the timer callback can be spinning in bh_lock_sock() while another
CPU processes an ACK.

In both cases the loss timer is re-armed first. ACK processing does it via
quic_outq_transmitted_sack() (which sets pto_count to 0),
quic_outq_retransmit_mark() and quic_outq_update_loss_timer(). New sends do
it too. Either way, QUIC_TIMER_LOSS is moved to a future deadline with
mod_timer():

    if (timeout && !mod_timer(t, jiffies + usecs_to_jiffies(timeout)))
        sock_hold(sk);

The stale handler then runs anyway. With inflight > 0 and no loss_time, it
passes the new !inflight && validated check. quic_outq_get_pto_time() then
returns a non-zero future time.

A probe goes out through quic_outq_transmit_single(), which bypasses cwnd
because outq->single is set, or a PING is queued. pto_count is then
incremented right after valid ACK progress.

The comment above notes that quic_timer_stop() cannot stop a handler that
is waiting for the lock or deferred, but only the empty-flight case is
handled. tcp_write_timer_handler() handles the general case by checking
time_after(icsk_timeout, jiffies) and re-arming.

Would a similar deadline check work here?

[ ... ]

--=20
Sashiko AI review =C2=B7 https://netdev-ai.bots.linux.dev/sashiko/#/patchset/=
cover.1797120240.git.lucien.xin%40gmail.com
