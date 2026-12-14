Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797206788;
	b=4HpoJT4uR8osL4FVGxRvX4K+WQ4WMR2JJUAZww04fCeZisPpY3JSERN0F3dn41WBhd9v
	 0m5WkVR484SMswvRJNJ3KZMPMqZiH9IR3Fde0F8F8NA7LFgOOPdrf3suDyN/WzjUlHZMH
	 ib61FN9Nxz8OnOyzeApoDpZLUs4XfmyPfKemNaWF2ByeBVqQ6MgTP9EJ/yIhcGYrkosQN
	 KvJUX8ZhjxTrTWtvaBZIiNI7OA9oDKh5UEAOB4INXDyWKwEkdrKLG2D8XXKFZg+fTS7iS
	 74jPafZ0EEfSZ7igQVnLcnDff5q8avP8Efg3HZ5Bm5BFUBW+WnkqdkR9hpyF/lO6IYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797206788;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=9w+4hdmjbjxDEvk0lAPOdIc+CACsrnxd82fylHmWkrY=;
	b=bwKh4TIuOTahGDeHc7+PbWQHxdg6fAYjsjM5fvIFs6emfsBTAWVmMjig5n4m3doNJIgK
	 c67kbjyiijMOdD9rp9QANUecK+a3GPCegiyFtyXZp1tXarXX3qF769GqjU6+4091EaH+X
	 nTfevR6UAGcRxcK8syZnYNHzQw/05oX61RiRI8ggwzEmfbA13E15exc+cv7hh5X847C02
	 Sg+Gi/E0C0Gkq/m0VPsW4lMyrFFpkwqTfwnK1Y+bWHTfKomvTpxttaeevM9qGC39B/Cuq
	 eorOu+zeWTcKMzKC2QTdfewPiCHksKSunMLjAbJg2T+nAO+nWqtVjdimYlTNmI+f8JQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bL1u5TLI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32497606A31D
	for <linux-cifs@vger.kernel.org>; Mon, 14 Dec 2026 00:06:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bL1u5TLI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EC1621F00936;
	Mon, 14 Dec 2026 00:06:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797206788;
	bh=9w+4hdmjbjxDEvk0lAPOdIc+CACsrnxd82fylHmWkrY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bL1u5TLI7jI8T6uZpqUONZPbY3Af+WrbWfGyi/mwrAaQ8fOHbvUrl3nw4tSu/TrQr
	 NTXz+pulfgYfRSVGr3SNWIM4Zr6ZYQLOT3ynA5SX74LaomFnVOfPloku8VRqoEMAMG
	 AIn48K69EbMjfNT7FJfgfy+MHtzJ2GZrdI0dQ8PUG7+sHcKnRgxoGZlbveLrAr8rny
	 2pmEHSFOvqUMmKPwdFHVA4pes2nCMzZWnTR50jkxk7piaP47FADlESPppE4TxeyhJu
	 C6qV7P+VJcBiI5ghmY2Ecue7uapRVNtKukO1RosFPFS3PdBRCz/yZDLyCDiDm+//9Z
	 m1cRS3mAFpVgA==
Message-ID: <sashiko-outbox-267468@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next 05/15] quic: implement frame creation functions
Reply-To: sashiko-reviews@lists.linux.dev
To: "Xin Long" <lucien.xin@gmail.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <ab35fa9ae85283a9aaf21325a24ca71893cf9644.1797120240.git.lucien.xin@gmail.com>
References: <cover.1797120240.git.lucien.xin@gmail.com>
 <ab35fa9ae85283a9aaf21325a24ca71893cf9644.1797120240.git.lucien.xin@gmail.com>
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
Date: Mon, 14 Dec 2026 00:06:25 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] quic: quic_frame_new_token_create() includes client UDP port
  in NEW_TOKEN
- [Medium] quic: path challenge entropy clobbered before alloc succeeds
- [Medium] quic: order-4 contiguous kmalloc() allocations on high-MTU TX
  paths
--

commit e72c50e4d41f777ff62a3785865d8998aea1e636
Author: Xin Long <lucien.xin@gmail.com>

quic: implement frame creation functions

This commit implements the frame creation callbacks in struct
quic_frame_ops along with quic_frame_stream_append() for the QUIC
transmit path.

> diff --git a/net/quic/frame.c b/net/quic/frame.c
> index b49b8f815361c..2ffcd5f2b5cab 100644
> --- a/net/quic/frame.c
> +++ b/net/quic/frame.c

[ ... ]

> +static struct quic_frame *
> +quic_frame_new_token_create(struct sock *sk, void *data, u8 type, gfp_t =
gfp)
> +{
> +	struct quic_crypto *crypto =3D quic_crypto(sk, QUIC_CRYPTO_INITIAL);
> +	struct quic_conn_id_set *id_set =3D quic_source(sk);
> +	struct quic_path_group *paths =3D quic_paths(sk);
> +	struct quic_outqueue *outq =3D quic_outq(sk);
> +	u8 *p, buf[QUIC_FRAME_BUF_LARGE];
> +	struct quic_frame *frame;
> +	u32 tlen;
> +	int err;
> +
> +	/* Write token flags into buffer: QUIC_TOKEN_FLAG_REGULAR means regular
> +	 * token.
> +	 */
> +	buf[0] =3D QUIC_TOKEN_FLAG_REGULAR;
> +	/* Generate token into buf; includes client's address and conn ID. */
> +	err =3D quic_crypto_generate_token(crypto, quic_path_daddr(paths, 0),
> +					 sizeof(union quic_addr),
> +					 quic_conn_id_active(id_set),
> +					 buf, &tlen);

[Severity: Medium]
Should a regular NEW_TOKEN omit the client's UDP source port?

quic_path_daddr(paths, 0) includes the current connection's ephemeral UDP
source port (and IPv6 scope ID), and passing sizeof(union quic_addr)
embeds all of it in the token.

When the client opens a future connection from a different source port,
quic_crypto_verify_token() compares all sizeof(union quic_addr) bytes
with crypto_memneq() and returns -EINVAL, defeating NEW_TOKEN address
validation and forcing a Retry round-trip.

[ ... ]

> +static struct quic_frame_frag *quic_frame_frag_alloc(u16 len)
> +{
> +	struct quic_frame_frag *frag;
> +
> +	frag =3D kmalloc(sizeof(*frag) + len, GFP_KERNEL);
> +	if (frag) {
> +		frag->dlen =3D len;
> +		frag->next =3D NULL;
> +	}
> +
> +	return frag;
> +}

[Severity: Medium]
Can this trigger order-4 contiguous kmalloc() allocations on loopback or
high-MTU paths?

quic_packet_route() clamps PMTU up to QUIC_PATH_MAX_PMTU (65535), so
quic_packet_max_payload() reaches ~65 KB on loopback.  On 4 KB-page
kernels, kmalloc() calls over 32 KB require order-4 pages, exceeding
PAGE_ALLOC_COSTLY_ORDER and bypassing SLUB and per-CPU page lists.

That contends on the buddy zone lock on every large packet and risks
compaction stalls or -ENOMEM under fragmentation.  The same applies to
quic_frame_alloc() in quic_frame_crypto_create() and
quic_frame_datagram_create().

Since frame->data and frame->flist fragments are only copied into TX skbs,
chunking fragments to slab-cached sizes or using kvmalloc()/kvfree() would
avoid order-4 allocations.

[ ... ]

> +static struct quic_frame *
> +quic_frame_path_challenge_create(struct sock *sk, void *data, u8 type,
> +				 gfp_t gfp)
> +{
> +	u8 *p, *entropy, buf[QUIC_FRAME_BUF_SMALL];
> +	struct quic_frame *frame;
> +	u32 frame_len;
> +
> +	entropy =3D quic_paths(sk)->entropy;
> +	/* Generate new entropy each time. */
> +	get_random_bytes(entropy, QUIC_PATH_ENTROPY_LEN);
> +
> +	p =3D quic_put_var(buf, type);
> +	p =3D quic_put_data(p, entropy, QUIC_PATH_ENTROPY_LEN);
> +	frame_len =3D (u32)(p - buf);
> +
> +	frame =3D quic_frame_alloc(frame_len, NULL, gfp);
> +	if (!frame)
> +		return ERR_PTR(-ENOMEM);

[Severity: Medium]
Does overwriting quic_paths(sk)->entropy before quic_frame_alloc() corrupt
the active path challenge if allocation fails?

When quic_timer_path_handler() retries QUIC_FRAME_PATH_CHALLENGE with
GFP_ATOMIC while an earlier probe is in flight, a failed
quic_frame_alloc() leaves paths->entropy holding the unsent challenge
bytes.

Any valid PATH_RESPONSE matching the earlier probe is then rejected by
quic_frame_path_response_process(), delaying or aborting connection
migration.  Generating into a local buffer and updating paths->entropy
only after quic_frame_alloc() succeeds avoids this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797120240.gi=
t.lucien.xin@gmail.com?part=3D5
