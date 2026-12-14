Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797206791;
	b=vbNOx3ikLnmfXKjsfNKYoZQnShGCzTdaWM01Pgoub0+7QgmByLrDyXCpCaPfFsDoHPMZ
	 mbaVvltEv4jCaOZ9SvJud5UUxue1yAeVLjTgNvSKZhx9E9HcA/xwV/et1cnN5FU5ap6+p
	 lBLPq/Usn8Odk+Pkmd+gG+yy52eyswcSASFf3Lz1Sl1voERbL/6Kqd6xtoH/ziNrbg1Jn
	 dQWQcqp6xySShGZVLDdVDzjg261LyHGfCXRAMdGyiDoEjJyE3Qz8WfObAG0gUeu1MxEf5
	 x9JRwQvH0PWcjbzpfawZ8Mt8ZmiCxRICv2vbSHxlZ/5kT7GZMP5Z9xA5Q3SEt9K/5cQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797206791;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=MikBMiBY3v3eT0Ef48RyOHp8pGkHjMwEINbrkeawwgc=;
	b=e4WnTc4LgAisY9lht3k+mEYu1soE6yj6oZNn2F3kJbZSN77PIJ0PieH7dA+uE00W32B+
	 n9puyuCwmcD++oZyRZwvjHsA655OMUBl4es46zwAStfT5pXgMI+/HiYO4f5WwT8CQ1Lmv
	 5hSk2opPmfWIwwORz0/+/uoPeuaLfimXvdoS/KsHrZk6Lidw71YwzVPXBumajQ2OFwb5E
	 WKjgEZp2s1crj7hmrBK81cJzYPCWM+GCyp4tVWHhgRsU2dAIJBCLGiPRD8xtK+mUyNMzt
	 ct9aVSxALbd6dM9MmH4OHeT6NVexLneimrtJH4euCgmsXl2PCo7kmYi40QT+D0mHGUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=drpVDmfv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F27B0606A31D
	for <linux-cifs@vger.kernel.org>; Mon, 14 Dec 2026 00:06:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=drpVDmfv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 25AFB1F01563;
	Mon, 14 Dec 2026 00:06:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797206790;
	bh=MikBMiBY3v3eT0Ef48RyOHp8pGkHjMwEINbrkeawwgc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=drpVDmfvbMLxnCr4+L80zT2/x/RfFWwkOT2FnK9E5UPIFGYOWBqxSpExW19ul+3XY
	 apUjgKxrCIrTaWBI0Cjv12AnGVIB4lSyeGoTh01cQ8NgV1TSdrL42/8cn7g9Lne/NY
	 LF/6da0FsoirUe0Gg3F2aCWAbdgkg1uRirr4zS9SxbwQ9O8B5x4v9vKj4r7PRIXBvu
	 3/fdIvs3uHCWZ0nV+RkTz9cvGYtjNSs0xj8qkUUA+YrcUjccv9eSofz4e5TWVA7ceH
	 MHa0Fkc96MCbAW5SsbRdz4BHjQ3ew4Vm5JnUUyR+foIgC3zcqN0UONZo1iZFNi05Fp
	 EGXjeuLy9gTYg==
Message-ID: <sashiko-outbox-267470@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next 07/15] quic: implement packet creation
 functions
Reply-To: sashiko-reviews@lists.linux.dev
To: "Xin Long" <lucien.xin@gmail.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <61003fcc64f59fb46a1c21279db1e5359c225594.1797120240.git.lucien.xin@gmail.com>
References: <cover.1797120240.git.lucien.xin@gmail.com>
 <61003fcc64f59fb46a1c21279db1e5359c225594.1797120240.git.lucien.xin@gmail.com>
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
Date: Mon, 14 Dec 2026 00:06:28 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] quic: quic_packet_local_close() does not stop in-progress
  packet TX
- [Medium] quic: quic_packet_key_update_schedule() storms workqueue per
  TX packet
--

commit 8307d1238d96a6f240e51b9322f09459671d2afb
Author: Xin Long <lucien.xin@gmail.com>

quic: implement packet creation functions

This commit implements short-header, long-header, and listening-socket
response packet creation, along with local close on packet number or
AEAD limit exhaustion and deferred key updates near the TX limit.

> diff --git a/net/quic/packet.c b/net/quic/packet.c
> index 5f82b899c7810..b9a553fa0af7a 100644
> --- a/net/quic/packet.c
> +++ b/net/quic/packet.c

[ ... ]

> @@ -769,6 +1051,22 @@ static int quic_packet_listen_process(struct sock *=
sk, struct sk_buff *skb,
>  	return 0;
>  }
> =20
> +static void quic_packet_local_close(struct sock *sk, u32 errcode, gfp_t =
gfp)
> +{
> +	struct quic_outqueue *outq =3D quic_outq(sk);
> +	struct quic_connection_close c =3D {};
> +
> +	c.errcode =3D errcode;
> +	outq->close_errcode =3D errcode;
> +	outq->close_frame =3D 0;
> +	kfree(outq->close_phrase);
> +	outq->close_phrase =3D NULL;
> +
> +	quic_inq_event_recv(sk, QUIC_EVENT_CONNECTION_CLOSE, &c, sizeof(c),
> +			    gfp);
> +	quic_set_state(sk, QUIC_SS_CLOSED);
> +}

[Severity: Medium]
Can packets still be created and transmitted after quic_packet_local_close()
transitions the socket to QUIC_SS_CLOSED?

Both quic_packet_number_check() and quic_packet_xmit() call this helper
mid-transmission, while packet->head may still hold a coalesced packet and
crypto->send_ready remains set.

Because quic_outq_transmit() and quic_outq_transmit_flush() do not check
quic_is_closed(sk) and only gate on send_ready, buffered packets or frames
at other levels still get sent after closing, and quic_outq_transmit_pto()
can fall through to send a PING and re-arm QUIC_TIMER_LOSS.

Clearing send_ready (or checking quic_is_closed(sk) in the transmit and
flush paths) and freeing packet->head here would stop post-close
transmission and timer re-arming.

[ ... ]

> @@ -1032,6 +1761,20 @@ static int quic_packet_bundle(struct sock *sk, str=
uct sk_buff *skb)
>  	goto out;
>  }
> =20
> +/* rfc9001#section-6.6: near the confidentiality limit, so defer the key=
 update
> + * to the workqueue, as the TX path may be atomic but setkey can sleep.
> + */
> +static void quic_packet_key_update_schedule(struct sock *sk)
> +{
> +	struct quic_crypto *crypto =3D quic_crypto(sk, QUIC_CRYPTO_APP);
> +
> +	if (likely(!quic_crypto_near_txlimit(crypto)))
> +		return;
> +	sock_hold(sk);
> +	if (!queue_work(quic_wq, quic_work(sk)))
> +		sock_put(sk);
> +}

[Severity: Medium]
Will quic_packet_key_update_schedule() storm quic_wq once tx_count crosses
3/4 of txlimit?

quic_packet_xmit() calls this on every 1-RTT packet, checking only
quic_crypto_near_txlimit().  Yet quic_packet_key_update() and
quic_crypto_key_update() return without rotating keys when key_pending is
set, !quic_is_confirmed(sk), !recv_ready, or async_pending[!phase] !=3D 0.

While any of those holds (for example, key_pending waiting for 2 * PTO to
elapse on a high-throughput link), every subsequent TX packet across the
remaining 1/4 of txlimit re-queues quic_work(sk) on the unbound quic_wq,
causing per-packet sock_hold()/sock_put() churn and lock_sock() contention.

Checking quic_is_confirmed(sk), !crypto->key_pending, crypto->recv_ready,
and !atomic_read(&crypto->async_pending[!crypto->key_phase]) here would
avoid scheduling no-op work items.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797120240.gi=
t.lucien.xin@gmail.com?part=3D7
