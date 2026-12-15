Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797347125;
	b=hX32fEIsK+w7UiPHIhjTIJX6fVcC2U9XOmVHsWxVgM0FCuQs4hbXtt5blLV9dPFspSFK
	 zmbP9ag2ZD/eqDaNqLDzA4mR0iosZz0XKLZRSXQOgtCQGIXylVzA1Ws66DXcHZzt6J4Cu
	 CgnqomzF8ZbBEnyS5ERRlErPbwFSQeW7TVtJBfTB2wDUxV4pQwREx2wxFhnqNlHhDUXRz
	 4c5+TBx5eBldo7ckuPO5ZyI12gbRZ+E1QnMXf2bc9hGqAd4WO7LRS5GQjhHHXC7YzMVzl
	 GKPxCimT9CA8oXIBvBvOFyAMhsepsb3zz8EQM1HMJsfQ0NX4xGgE97SxOTIIgC2r+pA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797347125;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=rJ+2vwjmqWangUoTTC5cm6vSi6DdyDy0N7t8KXNbjR0=;
	b=Cns316j7uxA2g4hVEtjbSlb3LzhwY90L2yJuCZyEuwT9qOqrMM/0Pz4c/XPVEQs/icgZ
	 WR565jP0yf9r5iTwloUg3mg5l0sZJs27s1p4hu4KwZc/KFOhXX3I4SVKatQ8BjTbyaZDQ
	 XR4Ukw1Wj/ohrjk4ySkjkBRTzoyHbc7u94wZq7Z9i8f2NKpaBoIIY5/JnpWxG6vwBlPBj
	 0sGa40zb9vXYp+DM0FlLoO+4hKHlfoRBSJ4CY54BxPbCzHqmHVsmwb2X2mgDcaYrb5I7B
	 zTKWie0xllPz0UXPZoDDrbe8Ki1arxAz3xXeM1KSIZ+4JbwK2Rjqj034eXOev/u/syA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ehDRfKr5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88F6A606A31D;
	Tue, 15 Dec 2026 15:05:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ehDRfKr5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 16E4B1F01569;
	Tue, 15 Dec 2026 15:05:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797347125;
	bh=rJ+2vwjmqWangUoTTC5cm6vSi6DdyDy0N7t8KXNbjR0=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=ehDRfKr5224CjlY5JOfTL6BtWH6bLxc9bW3t9cEy1hNuemvm/ZF8gIspDAQYaFTd+
	 uoKk1ZFJ1YPP9i31DZkNruzBllBMNtzuCJSdVoiUEcY2seuD7q9ZtEP0HVxVBDpK6n
	 6W2sb6flJRp9eMUwaLKcJDQ2crGVWtT5b7mEB/GILeGPYgIxz9iDH4aPLvOd2uPjoX
	 y+p+V2YI3yEBA7tslMgXZm/6xbNnns7N88zHnzL16nmDQX7Si/5PcgN2dz4iHDj9ce
	 f4Vu/oZZt4oWJ9DgLFR7JG3Jx0SnePaB7aAeztUxVpDcfqc0c3vcKaZzWxahxCjQly
	 bo3+WfUoX6Pgw==
Subject: Re: [PATCH net-next 13/15] quic: support socket options related to
 setup during handshake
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
Date: Tue, 15 Dec 2026 15:05:22 +0000
Message-ID: <179734712266.3136.8300139791903071396@kernel.org>
In-Reply-To: <a11d006f8c14954eb08c81f20f10fc821d8a3163.1797120240.git.lucien.xin@gmail.com>
References: <a11d006f8c14954eb08c81f20f10fc821d8a3163.1797120240.git.lucien.xin@gmail.com>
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

Thank you for your contribution! Sashiko AI review found 9 potential
issue(s) to consider.

Critical: 0 =C2=B7 High: 1 =C2=B7 Medium: 6 =C2=B7 Low: 2

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] net/quic: quic_sock_set_crypto_secret() races async AEAD on
  reinstall
- [Medium] When the handshake completes on the server,
  quic_sock_set_crypto_secret() runs `err =3D quic_path_bind(sk, paths,=E2=80=
=A6
- [Medium] The client accepts a preferred_address from the server without
  rejecting loopback destinations.
- [Medium] quic: broken incompatible version negotiation in
  quic_packet_select_version()
- [Medium] quic: splicing early_list to head of recv_list breaks frame
  priority order
- [Medium] quic: hardcoded INITIAL level drops client transport-param
  close frames
- [Medium] quic: async crypto race with key reinstall in
  quic_packet_select_version()
- [Low] The commit message says the quic_stream_id_exceeds() change
  "replaces streams->send.streams_bidi/uni with QUIC_MAX_STREAMS".
- [Low] On a server with a preferred address configured,
  getsockopt(QUIC_SOCKOPT_TRANSPORT_PARAM_EXT) changes connection state.

--

quic: support socket options related to setup during handshake

This patch adds QUIC_SOCKOPT_TRANSPORT_PARAM_EXT, which builds and parses
the QUIC transport parameters extension. It also adds
QUIC_SOCKOPT_CRYPTO_SECRET, which installs handshake, 0-RTT and 1-RTT
secrets from userspace. Finally, it adds RCU protection around
dst_dev_rcu() in quic_v6_flow_route() and changes the local send stream cap
in quic_stream_id_exceeds() to QUIC_MAX_STREAMS.

> It also replaces streams->send.streams_bidi/uni with QUIC_MAX_STREAMS in
> quic_stream_id_exceeds() to cap live send streams, since these counters,
> like outq->max_data, reflect peer-advertised limits negotiated during
> the handshake and should not be used as local resource limits on the
> send side.

[Severity: Low]
Is this description accurate? The diff keeps streams->send.streams_bidi/uni,
the live stream count, on the left-hand side. What it replaces is
streams->send.max_streams_bidi/uni on the right-hand side:

-		return nstreams + streams->send.streams_uni >
-		       streams->send.max_streams_uni;
+		return nstreams + streams->send.streams_uni > QUIC_MAX_STREAMS;

Could the message name send.max_streams_bidi/uni instead?

This also looks like a functional fix that the message doesn't mention.
send.max_streams_* is only set from transport parameters in
quic_stream_set_param(). quic_frame_max_streams_uni_process() and its bidi
counterpart only update send.max_*_stream_id:

	streams->send.max_uni_stream_id =3D stream_id;

So the old check capped concurrently open local streams at the peer's
initial limit for the whole connection, even after the peer raised it
with MAX_STREAMS. Would it be worth saying so in the changelog?

> diff --git a/net/quic/family.c b/net/quic/family.c
> index 9e118da14df59..c4d06deabd4af 100644
> --- a/net/quic/family.c
> +++ b/net/quic/family.c

[ ... ]

> @@ -385,6 +388,91 @@ static int quic_v6_get_user_addr(struct sock *sk, unio=
n quic_addr *a,
>  	return 0;
>  }
> =20
> +static void quic_v4_get_pref_addr(struct sock *sk, union quic_addr *addr,
> +				  u8 **pp, u32 *plen)
> +{
> +	u8 *p =3D *pp;
> +
> +	memcpy(&addr->v4.sin_addr, p, QUIC_ADDR4_LEN);
> +	p +=3D QUIC_ADDR4_LEN;
> +	memcpy(&addr->v4.sin_port, p, QUIC_PORT_LEN);
> +	p +=3D QUIC_PORT_LEN;
> +	addr->v4.sin_family =3D AF_INET;
> +	/* Skip over IPv6 address and port, not used for AF_INET sockets. */
> +	p +=3D QUIC_ADDR6_LEN;
> +	p +=3D QUIC_PORT_LEN;
> +
> +	if (!addr->v4.sin_port || quic_v4_is_any_addr(addr) ||
> +	    ipv4_is_multicast(addr->v4.sin_addr.s_addr) ||
> +	    ipv4_is_lbcast(addr->v4.sin_addr.s_addr))
> +		memset(addr, 0, sizeof(*addr));
> +	*plen -=3D (p - *pp);
> +	*pp =3D p;
> +}
> +
> +static void quic_v6_get_pref_addr(struct sock *sk, union quic_addr *addr,
> +				  u8 **pp, u32 *plen)
> +{

[ ... ]

> +	type =3D ipv6_addr_type(&addr->v6.sin6_addr);
> +	if (!addr->v6.sin6_port || !(type & IPV6_ADDR_UNICAST)) {
> +		memset(addr, 0, sizeof(*addr));
> +		if (ipv6_only_sock(sk))
> +			goto out;
> +		/* Fallback to IPv4 if IPv6 address is not usable. */
> +		return quic_v4_get_pref_addr(sk, addr, pp, plen);
> +	}

[Severity: Medium]
Should these checks also reject loopback destinations?

A preferred_address of 127.0.0.0/8 from the server passes
quic_v4_get_pref_addr(). ::1 passes quic_v6_get_pref_addr(), because
ipv6_addr_type() returns IPV6_ADDR_LOOPBACK | IPV6_ADDR_UNICAST for it.

quic_frame_parse_transport_params_ext() then stores the address as the
daddr of path 1:

	paths->pref_addr =3D 1;
	quic_path_set_daddr(paths, 1, &addr);

When the handshake completes, quic_sock_set_crypto_secret() routes and
binds path 1. quic_frame_handshake_done_process() then calls
quic_outq_probe_path_alt(), which sends PATH_CHALLENGE probes to that
address. Each probe starts with a 1-RTT header that carries a destination
connection ID of up to 20 bytes chosen by the server.

Can a remote server use this to make the client send UDP datagrams to
loopback-only services on the client host? RFC 9000 section 21.5.6
recommends that endpoints not migrate to a loopback address provided by a
service at a non-loopback address.

[ ... ]

> diff --git a/net/quic/frame.c b/net/quic/frame.c
> index aa10c860a39f2..8b8307b4c5bed 100644
> --- a/net/quic/frame.c
> +++ b/net/quic/frame.c
> @@ -2955,3 +2955,624 @@ int quic_frame_stream_append(struct sock *sk, struc=
t quic_frame *frame,

[ ... ]

> +/* Construct full encoded transport parameters extension for QUIC connecti=
on. */
> +int quic_frame_build_transport_params_ext(struct sock *sk,
> +					  struct quic_transport_param *params,
> +					  u8 *data, u32 *len)
> +{

[ ... ]

> +	if (paths->pref_addr) {
> +		/* Write preferred address parameter with an associated conn ID
> +		 * and stateless reset token.
> +		 */
> +		scid =3D quic_conn_id_find(id_set, 1);
> +		if (!scid) {
> +			quic_conn_id_generate(&conn_id);
> +			err =3D quic_conn_id_add(id_set, &conn_id, 1, sk,
> +					       GFP_KERNEL);
> +			if (err)
> +				return err;
> +			scid =3D &conn_id;
> +		}

[Severity: Medium]
quic: broken incompatible version negotiation in quic_packet_select_version()

Consequence and blast radius: Deterministic handshake failure (-EPROTONOSUPPO=
RT / VERSION_NEGOTIATION_ERROR) breaking RFC 9368 incompatible Version Negoti=
ation whenever a client initiates with any non-V1/V2 version (such as a GREAS=
E or future version) and negotiates to QUIC v2 (or to QUIC v1 with a server s=
ending version_information); no kernel crash, memory corruption, or security =
boundary violation. Actor, privilege, and threat-model boundary: Local unpriv=
ileged QUIC client setting a non-V1/V2 config.version via QUIC_SOCKOPT_CONFIG=
 and connecting to a compliant QUIC server. Likelihood and preconditions: Sec=
ondary protocol path (default initial version is QUIC_VERSION_V1), determinis=
tically triggered on every incompatible Version Negotiation handshake from an=
 unsupported initial version.

1. quic_config_check_and_copy() (net/quic/socket.c:2201-2202) accepts any non=
-zero config->version (e.g., a GREASE version such as 0x1a2a3a4a to exercise =
RFC 9368 incompatible Version Negotiation), and quic_connect() (net/quic/sock=
et.c:612-616) stores that version in both packet->version and inq->version wh=
ile installing Initial keys using the default V1 salt.
2. When the server responds with a Version Negotiation packet advertising [QU=
IC_VERSION_V2, QUIC_VERSION_V1], quic_packet_version_process() (net/quic/pack=
et.c:1402-1424) selects best =3D QUIC_VERSION_V2, calls quic_packet_version_c=
hange() to set packet->version =3D QUIC_VERSION_V2, retransmits the Initial p=
acket, and sets paths->version =3D 1 without updating inq->version.
3. When the server proceeds on QUIC_VERSION_V2 and sends the version_informat=
ion transport parameter (chosen =3D V2, available =3D [V2, V1]) =E2=80=94 whi=
ch is mandatory after Version Negotiation for non-V1 versions and enforced by=
 net/quic/frame.c:3572-3575 =E2=80=94 the client invokes quic_packet_select_v=
ersion().
4. In quic_packet_select_version() (net/quic/packet.c:218-232), the client br=
anch unconditionally executes if (!quic_packet_version_compatible(original, c=
hosen)) return err; before checking quic_paths(sk)->version. Because original=
 (inq->version) is still the initial unsupported version, quic_packet_compati=
ble_versions(original) returns NULL and quic_packet_version_compatible() retu=
rns false.
5. As a result, quic_packet_select_version() always returns -EPROTONOSUPPORT =
and quic_sock_set_transport_params_ext() sends CONNECTION_CLOSE with QUIC_TRA=
NSPORT_ERROR_VERSION_NEGOTIATION, making incompatible Version Negotiation to =
QUIC v2 (or to QUIC v1 when version_information is sent) from any non-V1/V2 i=
nitial version impossible. The compatibility check against original applies o=
nly to compatible version negotiation (!paths->version), not after incompatib=
le Version Negotiation.

[Severity: Low]
This isn't a functional bug as far as I can tell. A later call finds the
existing CID through quic_conn_id_find() and reuses it, so nothing is
duplicated or leaked.

However, the commit message describes the get operation as only
generating the extension. On a server with a preferred address,
getsockopt(QUIC_SOCKOPT_TRANSPORT_PARAM_EXT) also adds a source connection
ID to the global source CID hashtable. It can therefore fail with -ENOMEM
or -EEXIST.

quic_sock_get_transport_params_ext() also checks the user buffer length
only after this has happened, and doesn't report the length it needs:

	err =3D quic_frame_build_transport_params_ext(sk, &param, data, &datalen);
	if (err)
		return err;
	if (len < datalen)
		return -EINVAL;

That -EINVAL convention matches quic_sock_get_session_ticket(). Could the
changelog mention that the get side may allocate and publish a connection
ID?

[ ... ]

> diff --git a/net/quic/socket.c b/net/quic/socket.c
> index 4eeb942565760..8b94432d08e2c 100644
> --- a/net/quic/socket.c
> +++ b/net/quic/socket.c
> @@ -2310,6 +2310,214 @@ static int quic_sock_set_session_ticket(struct sock=
 *sk, u8 *data, u32 len)

[ ... ]

> +static int quic_sock_set_crypto_secret(struct sock *sk, void *kopt, u32 le=
n)
> +{

[ ... ]

> +	/* Clean up transmitted handshake packets and disable handshake keys. */
> +	quic_outq_space_discard(sk, QUIC_CRYPTO_HANDSHAKE, gfp);
> +	if (paths->pref_addr) {
> +		/* If a preferred address is set, bind to it to allow client
> +		 * use at any time.
> +		 */
> +		err =3D quic_path_bind(sk, paths, 1);
> +		if (err)
> +			goto err;
> +	}

[Severity: Medium]
Can quic_path_bind() return a transient -EAGAIN here?

All server connections with the same preferred address share one
quic_udp_sock, which quic_udp_sock_lookup() finds by address. When the
last reference is dropped, quic_udp_sock_put() only queues the teardown:

	if (refcount_dec_and_test(&us->refcnt))
		queue_work(quic_wq, &us->work);

The entry stays hashed until quic_udp_sock_put_work() runs. A connection
that finishes its handshake in that window hits this in quic_path_bind():

			if (!quic_udp_sock_get(us)) {
				mutex_unlock(&head->lock);
				return -EAGAIN;
			}

The comment there says the caller should retry soon. Here the code jumps
to the err label instead and sends CONNECTION_CLOSE with
QUIC_TRANSPORT_ERROR_INTERNAL. By then quic_outq_space_discard() has
already discarded the handshake keys, so the connection cannot be retried.

Would it make sense to handle -EAGAIN here, either by retrying or by
ignoring the preferred address as the client path does? The client side
doesn't seem affected. It clears the port before calling quic_path_bind(),
so it takes the ephemeral port loop, which never returns -EAGAIN.

[ ... ]

> @@ -2310,6 +2310,214 @@ static int quic_sock_set_session_ticket(struct sock=
 *sk, u8 *data, u32 len)
>  	return quic_data_dup(quic_ticket(sk), data, len, GFP_KERNEL);
>  }
> =20
> +static int quic_sock_set_transport_params_ext(struct sock *sk, u8 *p, u32 =
len)
> +{
> +	struct quic_transport_param param =3D {};
> +	u32 errcode;
> +	int err;
> +
> +	if (!quic_is_establishing(sk))
> +		return -EINVAL;
> +
> +	param.remote =3D 1;
> +	err =3D quic_frame_parse_transport_params_ext(sk, &param, p, len);
> +	if (err) {
> +		if (err =3D=3D -EBUSY)
> +			return err;
> +		errcode =3D QUIC_TRANSPORT_ERROR_TRANSPORT_PARAM;
> +		if (err =3D=3D -EPROTONOSUPPORT)
> +			errcode =3D QUIC_TRANSPORT_ERROR_VERSION_NEGOTIATION;
> +		quic_outq_transmit_close(sk, 0, errcode, QUIC_CRYPTO_INITIAL);

[Severity: Medium]
quic: async crypto race with key reinstall in quic_packet_select_version()

Consequence and blast radius: Corrupts deferred Initial TX packets by applyin=
g the new QUIC version's header protection key over an old-version header/pay=
load, and silently reverts packet->version and Initial keys back to the old v=
ersion when a deferred Initial RX packet resumes in quic_release_cb(), breaki=
ng compatible version negotiation and handshake progress; no kernel crash, me=
mory corruption, or security boundary violation. Actor, privilege, and threat=
-model boundary: Local QUIC endpoint performing compatible version negotiatio=
n via setsockopt(QUIC_SOCKOPT_TRANSPORT_PARAM_EXT) on a system with an asynch=
ronous AEAD crypto driver while Initial packets are in flight. Likelihood and=
 preconditions: Requires an asynchronous AEAD crypto driver and a narrow timi=
ng race where quic_crypto_done() completes while lock_sock(sk) is held by QUI=
C_SOCKOPT_TRANSPORT_PARAM_EXT.

1. During the handshake, normal Initial TX/RX packets run with cb->sync =3D=
=3D 0 (only CONNECTION_CLOSE and retry/listen paths set cb->sync =3D 1). With=
 an async AEAD driver, quic_crypto_payload_protect() (net/quic/crypto.c:570-5=
78) increments crypto->async_pending[0] and returns -EINPROGRESS.
2. On CPU 0, userspace calls setsockopt(SOL_QUIC, QUIC_SOCKOPT_TRANSPORT_PARA=
M_EXT), which acquires lock_sock(sk) in quic_do_setsockopt() (setting sock_ow=
ned_by_user(sk) true) and enters quic_sock_set_transport_params_ext() -> quic=
_frame_parse_transport_params_ext() -> quic_packet_select_version().
3. Concurrently on CPU 1, the in-flight Initial AEAD operation completes in q=
uic_crypto_done() (net/quic/crypto.c:479), which decrements crypto->async_pen=
ding[0] to 0 BEFORE calling cb->crypto_done(skb) (quic_packet_encrypt_done() =
for TX or quic_packet_decrypt_done() for RX). Because sock_owned_by_user(sk) =
is true, quic_packet_encrypt_done() queues the skb to sk->sk_write_queue and =
sets QUIC_TXQ_DEFERRED, and quic_packet_decrypt_done() queues the skb to sk->=
sk_receive_queue and sets QUIC_RXQ_DEFERRED, deferring resumption to release_=
sock(sk) -> quic_release_cb(sk).
4. CPU 0 then executes quic_packet_version_change() (net/quic/packet.c:138-14=
9). Because crypto->async_pending[0] is already 0 and neither sk->sk_write_qu=
eue nor sk->sk_receive_queue is checked, the async_pending guard passes and q=
uic_crypto_initial_keys_install() overwrites crypto->tx_tfm[0], crypto->rx_tf=
m[0], crypto->tx_hp_tfm, and crypto->rx_hp_tfm with the new QUIC version's ke=
ys and updates packet->version to the new version.
5. When CPU 0 calls release_sock(sk) -> quic_release_cb(sk) (net/quic/socket.=
c:2997-3004):
   - A deferred Initial TX packet is resumed by quic_packet_flush_txq() -> qu=
ic_packet_xmit() -> quic_crypto_encrypt() with cb->resume =3D 1, which runs q=
uic_crypto_header_protect() using the overwritten tx_hp_tfm (new version) on =
a packet built and payload-encrypted under the old version, producing an unde=
cryptable packet.
   - A deferred Initial RX packet is resumed by quic_packet_flush_rxq() (whic=
h sets cb->resume =3D 1, cb->backlog =3D 0) -> quic_packet_process() -> quic_=
packet_handshake_header_process() (net/quic/packet.c:1567-1582). Seeing the o=
ld version in the long header differ from the newly updated packet->version, =
it schedules quic_packet_deferred_work() -> quic_packet_version_change(), sil=
ently reverting packet->version and Initial keys back to the old version.

[Severity: Medium]
quic: hardcoded INITIAL level drops client transport-param close frames

Consequence and blast radius: Deterministically prevents QUIC clients from tr=
ansmitting CONNECTION_CLOSE on the wire whenever transport parameter parsing =
or compatible version negotiation fails, violating RFC 9000 Section 7.3/7.4 a=
nd RFC 9368 Section 4 and leaving peer servers hanging until idle timeout. No=
 kernel crash, memory corruption, or leak occurs. Actor, privilege, and threa=
t-model boundary: Triggered on any QUIC client receiving invalid or incompati=
ble server transport parameters over the network; localized protocol error-ha=
ndling defect with no security boundary violation. Likelihood and preconditio=
ns: 100% deterministic on every client-side quic_sock_set_transport_params_ex=
t() error path.

1. A QUIC server sends its transport parameters in TLS EncryptedExtensions, w=
hich is carried in a QUIC_CRYPTO_HANDSHAKE packet.
2. When the client processes that Server Handshake packet in quic_packet_hand=
shake_process() (net/quic/packet.c:1804-1824), it calls quic_outq_space_disca=
rd(sk, QUIC_CRYPTO_INITIAL, gfp), which invokes quic_crypto_discard(quic_cryp=
to(sk, QUIC_CRYPTO_INITIAL)) and clears quic_crypto(sk, QUIC_CRYPTO_INITIAL)-=
>send_ready to 0.
3. Userspace then reads EncryptedExtensions and passes the transport paramete=
rs extension to setsockopt(QUIC_SOCKOPT_TRANSPORT_PARAM_EXT) -> quic_sock_set=
_transport_params_ext(). If quic_frame_parse_transport_params_ext() fails (e.=
g., TRANSPORT_PARAMETER_ERROR or VERSION_NEGOTIATION_ERROR), line 2330 hardco=
des QUIC_CRYPTO_INITIAL in quic_outq_transmit_close(sk, 0, errcode, QUIC_CRYP=
TO_INITIAL).
4. quic_outq_transmit_close() (net/quic/outqueue.c:661-663) creates a CONNECT=
ION_CLOSE frame with frame->level =3D QUIC_CRYPTO_INITIAL (net/quic/frame.c:8=
73) and attempts transmission via quic_outq_transmit(). Inside quic_outq_tran=
smit_ctrl() (net/quic/outqueue.c:83-84), if (!quic_crypto(sk, level)->send_re=
ady) return; immediately aborts transmission because Initial send keys were a=
lready discarded, and quic_outq_transmit_close() then transitions the socket =
to QUIC_SS_CLOSED without ever sending CONNECTION_CLOSE. Checked follow-up pa=
tches 14-15 through 7f92a82df19003e0f467b668864c4a4efb7987db; not resolved la=
ter in the series.

> +		return err;
> +	}
> +
> +	quic_sock_apply_transport_param(sk, &param);
> +	return 0;
> +}
> +
> +static int quic_sock_set_crypto_secret(struct sock *sk, void *kopt, u32 le=
n)
> +{
> +	struct quic_path_group *paths =3D quic_paths(sk);
> +	struct quic_packet *packet =3D quic_packet(sk);
> +	struct quic_outqueue *outq =3D quic_outq(sk);
> +	struct quic_inqueue *inq =3D quic_inq(sk);
> +	struct quic_crypto_secret s =3D {};
> +	struct quic_crypto *crypto;
> +	struct sk_buff_head tmpq;
> +	struct quic_frame *pos;
> +	gfp_t gfp =3D GFP_KERNEL;
> +	struct sk_buff *skb;
> +	union quic_addr *a;
> +	bool cork =3D false;
> +	int err;
> +
> +	if (!quic_is_establishing(sk))
> +		return -EINVAL;
> +
> +	quic_copy_common(&s, sizeof(s), kopt, len);
> +
> +	/* Accept only supported levels: Handshake, 0-RTT (Early), or 1-RTT
> +	 * (App).  The initial secret was already derived in-kernel using the
> +	 * original destination connection ID.
> +	 */
> +	if (s.level !=3D QUIC_CRYPTO_APP &&
> +	    s.level !=3D QUIC_CRYPTO_EARLY &&
> +	    s.level !=3D QUIC_CRYPTO_HANDSHAKE) {
> +		memzero_explicit(s.secret, sizeof(s.secret));
> +		return -EINVAL;
> +	}
> +
> +	crypto =3D quic_crypto(sk, s.level);

[Severity: High]
net/quic: quic_sock_set_crypto_secret() races async AEAD on reinstall

Consequence and blast radius: Calling crypto_aead_setkey(), crypto_aead_setau=
thsize(), and crypto_skcipher_setkey() concurrently with in-flight asynchrono=
us AEAD encrypt/decrypt requests on the same crypto_aead transform violates t=
he kernel crypto API concurrency contract, causing data races and torn key sc=
hedules in software async providers (such as cryptd or pcrypt) and potential =
TFM/descriptor state corruption or crashes in async hardware crypto offload d=
rivers; it also permits re-enabling discarded Handshake keys after HANDSHAKE_=
DONE in violation of RFC 9001 Section 4.9.2. Actor, privilege, and threat-mod=
el boundary: Reachable by an unprivileged local user with no elevated capabil=
ities via setsockopt(SOL_QUIC, QUIC_SOCKOPT_CRYPTO_SECRET) on an AF_INET/AF_I=
NET6 IPPROTO_QUIC client socket (combinable with a peer or user-controlled lo=
opback server), crossing the unprivileged syscall boundary. Likelihood and pr=
econditions: Triggering requires an async AEAD backend returning -EINPROGRESS=
 (such as hardware crypto offload, pcrypt, or simd_aead falling back to crypt=
d under softirq FPU contention) and timing the second setsockopt while an asy=
nc Handshake AEAD operation is still pending, so this is calibrated at High r=
ather than Critical.

Step-by-step execution path:
1. On a client QUIC socket in QUIC_SS_ESTABLISHING, userspace installs QUIC_C=
RYPTO_HANDSHAKE RX and/or TX secrets via setsockopt(SOL_QUIC, QUIC_SOCKOPT_CR=
YPTO_SECRET). quic_crypto_set_secret() (net/quic/crypto.c:819) allocates cryp=
to->cipher, rx_tfm[0], tx_tfm[0], rx_hp_tfm, and tx_hp_tfm via crypto_alloc_a=
ead(..., 0, 0) (which permits async transforms) and sets crypto->recv_ready /=
 crypto->send_ready.
2. Incoming Handshake packets in quic_packet_handshake_process() (net/quic/pa=
cket.c:1723) call quic_crypto_decrypt() and outgoing Handshake packets in qui=
c_packet_xmit() (net/quic/packet.c:2983) call quic_crypto_encrypt() with cb->=
sync =3D=3D 0. In quic_crypto_payload_protect() (net/quic/crypto.c:570-579), =
!cb->sync increments crypto->async_pending[0] and submits crypto_aead_encrypt=
()/crypto_aead_decrypt(). When the async AEAD provider returns -EINPROGRESS o=
r -EBUSY, the async worker/hardware continues using crypto->rx_tfm[0] or cryp=
to->tx_tfm[0] without holding lock_sock(sk) until quic_crypto_done() (net/qui=
c/crypto.c:479) decrements crypto->async_pending[0].
3. Userspace installs only the QUIC_CRYPTO_APP RX secret (s.send =3D 0), leav=
ing crypto->send_ready =3D=3D 0 so quic_sock_set_crypto_secret() returns 0 at=
 net/quic/socket.c:2446 and sk remains in QUIC_SS_ESTABLISHING.
4. A 1-RTT packet carrying HANDSHAKE_DONE (either drained from packet->backlo=
g_list at net/quic/socket.c:2439-2441 or received immediately afterward) invo=
kes quic_frame_handshake_done_process() (net/quic/frame.c:1562) -> quic_outq_=
space_discard(sk, QUIC_CRYPTO_HANDSHAKE, gfp) (net/quic/outqueue.c:907) -> qu=
ic_crypto_discard() (net/quic/crypto.h:73-77), which resets crypto->recv_read=
y =3D 0 and crypto->send_ready =3D 0 without waiting for crypto->async_pendin=
g[0] to drain or marking the Handshake level permanently discarded.
5. Because sk is still in QUIC_SS_ESTABLISHING and recv_ready/send_ready are =
now 0, userspace calls setsockopt(SOL_QUIC, QUIC_SOCKOPT_CRYPTO_SECRET) a sec=
ond time with s.level =3D=3D QUIC_CRYPTO_HANDSHAKE and the same s.type. quic_=
sock_set_crypto_secret() passes both checks at net/quic/socket.c:2354 and 237=
1 and calls quic_crypto_set_secret() (net/quic/crypto.c:819) -> quic_crypto_k=
eys_derive_and_install() (net/quic/crypto.c:177-222), which overwrites crypto=
->rx_secret[0]/tx_secret[0] and rx_iv[0]/tx_iv[0] and calls crypto_aead_setau=
thsize(tfm, QUIC_TAG_LEN), crypto_aead_setkey(tfm, key, keylen), and crypto_s=
kcipher_setkey(hp_tfm, hp_key, keylen) on the same tfm while atomic_read(&cry=
pto->async_pending[0]) > 0.
[comment truncated]

> +	if ((s.send ? crypto->send_ready : crypto->recv_ready)) {
> +		memzero_explicit(s.secret, sizeof(s.secret));
> +		return -EINVAL;
> +	}
> +
> +	/* Install keys into the crypto context. */
> +	err =3D quic_crypto_set_secret(crypto, &s, packet->version);
> +	memzero_explicit(s.secret, sizeof(s.secret));
> +	if (err)
> +		return err;
> +
> +	if (s.level !=3D QUIC_CRYPTO_APP) {
> +		if (s.send) { /* 0-RTT or Handshake send key is ready. */
> +			/* If 0-RTT send key is ready, set data_level to EARLY.
> +			 * This allows quic_outq_transmit_stream() to emit
> +			 * stream frames in 0-RTT packets.
> +			 */
> +			if (s.level =3D=3D QUIC_CRYPTO_EARLY) {
> +				outq->data_level =3D QUIC_CRYPTO_EARLY;
> +				quic_outq_transmit(sk, gfp);
> +			}
> +			return 0;
> +		}
> +		/* 0-RTT or Handshake receive key is ready; decrypt and process
> +		 * all buffered 0-RTT or Handshake packets.
> +		 */
> +		__skb_queue_head_init(&tmpq);
> +		skb_queue_splice_init(&packet->backlog_list, &tmpq);
> +		while ((skb =3D __skb_dequeue(&tmpq)) !=3D NULL)
> +			quic_packet_process(sk, skb, gfp);
> +		/* quic_packet_process() may close socket. */
> +		if (quic_is_closed(sk))
> +			return -EPIPE;
> +		return 0;
> +	}
> +
> +	if (s.send) {
> +		/* App send key is ready, set data_level to APP. This allows
> +		 * quic_outq_transmit_stream() to emit stream frames in 1-RTT
> +		 * packets.
> +		 */
> +		outq->data_level =3D QUIC_CRYPTO_APP;
> +		if (!crypto->recv_ready)
> +			return 0;
> +		/* Both send and receive keys are ready; handshake complete. */
> +		goto done;
> +	}
> +
> +	/* Free previously stored TLS session ticket and QUIC token data,
> +	 * allowing reception of fresh NewSessionTicket message and regular
> +	 * token in NEW_TOKEN frames from the peer during handshake completion.
> +	 */
> +	quic_data_free(quic_ticket(sk));
> +	quic_data_free(quic_token(sk));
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
> +	/* App receive key is ready; decrypt and process all buffered App/1-RTT
> +	 * packets.
> +	 */
> +	__skb_queue_head_init(&tmpq);
> +	skb_queue_splice_init(&packet->backlog_list, &tmpq);
> +	while ((skb =3D __skb_dequeue(&tmpq)) !=3D NULL)
> +		quic_packet_process(sk, skb, gfp);
> +	if (quic_is_closed(sk)) /* quic_packet_process() may close socket. */
> +		return -EPIPE;
> +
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
> +		/* The peer offered a preferred address (stored in path 1).
> +		 * Route the new path and set its local address, leaving
> +		 * pref_addr set for handshake-done probing; the failure paths
> +		 * below clear it to ignore the preferred address.
> +		 */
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
> +		goto out;
> +	}
> +
> +	/* Clean up transmitted handshake packets and disable handshake keys. */
> +	quic_outq_space_discard(sk, QUIC_CRYPTO_HANDSHAKE, gfp);
> +	if (paths->pref_addr) {
> +		/* If a preferred address is set, bind to it to allow client
> +		 * use at any time.
> +		 */
> +		err =3D quic_path_bind(sk, paths, 1);
> +		if (err)
> +			goto err;
> +	}
> +
> +	/* Send NEW_TOKEN and HANDSHAKE_DONE frames (server only). */
> +	err =3D quic_outq_transmit_frame(sk, QUIC_FRAME_NEW_TOKEN, NULL, 0, true,
> +				       gfp);
> +	if (err)
> +		goto err;
> +	err =3D quic_outq_transmit_frame(sk, QUIC_FRAME_HANDSHAKE_DONE, NULL, 0,
> +				       true, gfp);
> +	if (err)
> +		goto err;
> +out:
> +	quic_crypto_discard(quic_crypto(sk, QUIC_CRYPTO_EARLY));
> +	/* Send NEW_CONNECTION_ID frames to reach maximum connection IDs. */
> +	err =3D quic_outq_transmit_new_conn_id(sk, 0, 0, cork, gfp);
> +	if (err)
> +		goto err;
> +	/* Enter established state, and start PLPMTUD timer. */
> +	quic_set_state(sk, QUIC_SS_ESTABLISHED);
> +	quic_timer_start(sk, QUIC_TIMER_PMTU, paths->plpmtud_interval);
> +	/* The server is confirmed now; arm the 1-RTT PTO. */
> +	if (quic_is_serv(sk))
> +		quic_outq_update_loss_timer(sk);
> +	return 0;
> +err:
> +	quic_outq_transmit_close(sk, 0, QUIC_TRANSPORT_ERROR_INTERNAL,
> +				 QUIC_CRYPTO_APP);
> +	return err;
> +}
> +
>  /**
>   * quic_do_setsockopt - set a QUIC socket option
>   * @sk: socket to configure

[Severity: Medium]
quic: splicing early_list to head of recv_list breaks frame priority order

Consequence and blast radius: Breaks the inq->recv_list priority ordering inv=
ariant (handshake CRYPTO frames before event frames before application data),=
 causing quic_recvmsg() to deliver 0-RTT application data ahead of pending ha=
ndshake CRYPTO frames or queued event notifications, which can disrupt 0-RTT =
handshake completion or event ordering. No crash, memory corruption, or leak =
occurs. Actor, privilege, and threat-model boundary: Triggerable on a QUIC se=
rver by a remote peer sending 0-RTT data (such as a 0-RTT STREAM frame with F=
IN or 0-RTT data arriving before unread handshake/event frames are consumed),=
 affecting only that QUIC connection. Likelihood and preconditions: Occurs re=
liably on 0-RTT connections whenever early_list is non-empty and recv_list co=
ntains an unread handshake CRYPTO frame or event frame (such as QUIC_EVENT_ST=
REAM_UPDATE emitted by quic_inq_stream_tail() on a 0-RTT FIN).

1. inq->recv_list enforces a strict ordering across frame classes: quic_inq_h=
andshake_tail() (net/quic/inqueue.c:423-433) inserts handshake CRYPTO frames =
(pos->level !=3D 0) ahead of all non-handshake frames, and quic_inq_event_rec=
v() (net/quic/inqueue.c:683-692) inserts event frames (pos->event =3D=3D 1) a=
head of stream and datagram data frames.
2. When a 0-RTT stream frame arrives with FIN before the APP receive key is i=
nstalled, quic_inq_stream_tail() (net/quic/inqueue.c:145-161) queues the stre=
am data on inq->early_list while calling quic_inq_event_recv() to place QUIC_=
EVENT_STREAM_UPDATE onto inq->recv_list. Unread handshake CRYPTO frames may a=
lso still be queued on inq->recv_list when the server installs the APP receiv=
e key.
3. In quic_sock_set_crypto_secret() at net/quic/socket.c:2432, list_splice_in=
it(&inq->early_list, &inq->recv_list) inserts all 0-RTT data frames at the he=
ad of inq->recv_list rather than the tail.
4. Because quic_recvmsg() (net/quic/socket.c:1431) consumes from the head of =
inq->recv_list, userspace receives 0-RTT application data ahead of pending ha=
ndshake CRYPTO frames and events. Using list_splice_tail_init(&inq->early_lis=
t, &inq->recv_list) places 0-RTT data after existing handshake/event frames w=
hile still preceding any 1-RTT backlog packets processed immediately afterwar=
d. Checked follow-up patches 14-15 through 7f92a82df19003e0f467b668864c4a4efb=
7987db; not resolved later in the series.

--=20
Sashiko AI review =C2=B7 https://netdev-ai.bots.linux.dev/sashiko/#/patchset/=
cover.1797120240.git.lucien.xin%40gmail.com
