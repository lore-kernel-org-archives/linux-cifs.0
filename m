Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797347103;
	b=lwNu8J1smG8dSx7jHVgHm4Z/fRYEbMsKBR8BJ42QSmopFtBJWYiYUZLrTt4gTQ/FHDUb
	 jryMqWKnQmsNnMJqCxEGS9S0bu/c+drn7OXLsK93Bztj1HM/IijMvhPCT5t0FVuvD1Gjk
	 V1g1Iy6J4iG6EB7oGUfeC0rSsvZolQH4g+echWF+8M1k/fVeh3HLMzl19Cs9F/z7I17q+
	 4HXRVUoPb4808QadrgudE7P4U2BarR68zc7heZrOMdCFsf8C98hEt8BFl8RshLCK0wMcd
	 +sJr4zK71Eua/n+fj0gWM0lCXYFY0VkG7Jg9c4bbnqlyAsI5uvpFEaNcZUkMQNZ3OVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797347103;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=9wFHyZsVN/kN5CzudK6pr7NbiUH0t7D5wRwKfNM0W48=;
	b=MJvpG6mFx/FtLoqXQPLn7a91aAHeOEulJQpc0R5V0D+ztNgOWRet1eaS65b9XeQrEpoS
	 qqHEioaiJOqWMKkgpTn2ilY/6kCgtP2sUsee6jHBY+4bW5z1+zhhZsL5cZimvjmDU6SjX
	 IKaRnZ/plwFQyIuUgdn1wbRxTAkzgpgKv5aXQbFxiEdeQlRyJeUtSVzTNNLOZNY6O3coG
	 SIUelD+Wed+XsxxIOr4OUshg0dv+0o6by5dkZL1vWazAxad7qcMws5dRyzAxDdqPwo3jh
	 x9axyf/yJtK/kNuIGj4/u/6u2D3a0zm36rbdkn8i1VhuKFibgS8t6HQn8CpfMa/n0gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f7Glyiv+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAB76606A322;
	Tue, 15 Dec 2026 15:05:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f7Glyiv+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1F9321F01567;
	Tue, 15 Dec 2026 15:05:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797347103;
	bh=9wFHyZsVN/kN5CzudK6pr7NbiUH0t7D5wRwKfNM0W48=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=f7Glyiv+eHNYNB8AhV1oIZmXe1noyuqJZ0X+nritH1lYyK7K3EH01OY8d7joVH+fs
	 /z9cVrUmsbmJUJmBt1RcI4miYUd8sDq+xrXfHhegOJVIgaWy9XHEUpOaI7LqsFz1mN
	 ssM7zXba4OfXgcuZXuEmmmpgYnHaUEKAckGel0jVzCjUlAS4D3i8OOodwF+ukK4zR1
	 4RP39FWSi7RFsjGagAUI5Bugrto5MQDyJq/+TMtEzEt3Cx+OfnvPTsn3dKfgnBc65p
	 0sZQA5MM2jstA7Eyzz359E7V8IitD6tzj+XNWDtR6vG4G/I2FhS1MGYFrBRCqfV8eu
	 0F9k0bQ08Y5vA==
Subject: Re: [PATCH net-next 05/15] quic: implement frame creation functions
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
Date: Tue, 15 Dec 2026 15:05:00 +0000
Message-ID: <179734710067.3136.14773751136215101806@kernel.org>
In-Reply-To: <ab35fa9ae85283a9aaf21325a24ca71893cf9644.1797120240.git.lucien.xin@gmail.com>
References: <ab35fa9ae85283a9aaf21325a24ca71893cf9644.1797120240.git.lucien.xin@gmail.com>
X-sashiko-severity: Medium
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] quic: quic_frame_new_token_create() includes client UDP port
  in NEW_TOKEN

--

> diff --git a/net/quic/frame.c b/net/quic/frame.c
> --- a/net/quic/frame.c
> +++ b/net/quic/frame.c
> @@ -23,157 +25,982 @@
>   *  ACK Range (..) ...,
>   *  [ECN Counts (..)],
>   * }
> + *
> + * ACK Range {
> + *   Gap (i),
> + *   ACK Range Length (i),
> + * }
> + *
> + * ECN Counts {
> + *   ECT0 Count (i),
> + *   ECT1 Count (i),
> + *   ECN-CE Count (i),
> + * }
> + *
> + * Receivers send ACK or ACK_ECN frames to inform senders of packets they have
> + * received and processed. The ACK frame contains one or more ACK Ranges. ACK
> + * Ranges identify acknowledged packets. If ACK_ECN frames also contain the
> + * cumulative count of QUIC packets with associated ECN marks received on the
> + * connection up until this point.
>   */
> -
>  static struct quic_frame *
>  quic_frame_ack_create(struct sock *sk, void *data, u8 type, gfp_t gfp)
>  {
> -	return NULL;
> +	struct quic_gap_ack_block gabs[QUIC_PN_MAP_MAX_GABS];
> +	u64 largest, smallest, range, delay, *ecn_count;
> +	struct quic_inqueue *inq = quic_inq(sk);
> +	u8 *p, level = *((u8 *)data);
> +	struct quic_pnspace *space;
> +	u32 frame_len, num_gabs, i;
> +	struct quic_frame *frame;
> +
> +	space = quic_pnspace(sk, level);
> +	/* If ECN counts are present, use ACK_ECN frame type. */
> +	type += quic_pnspace_has_ecn_local(space);
> +	/* Collect gap-based ACK blocks from the PN space. */
> +	num_gabs = quic_pnspace_num_gabs(space, gabs);
> +
> +	/* Determine the Largest Acknowledged and First ACK Range. */
> +	largest = space->max_pn_seen;
> +	smallest = space->min_pn_seen;
> +	if (num_gabs)
> +		smallest = space->base_pn + gabs[num_gabs - 1].end;
> +	/* rfc9000#section-19.3.1: smallest = largest - ack_range. */
> +	range = largest - smallest;
> +	/* Calculate ACK Delay, adjusted by the ACK delay exponent. */
> +	delay = quic_ktime_get_us() - space->max_pn_time;
> +	delay >>= inq->ack_delay_exponent;
> +
> +	/* Estimate the maximum frame length:
> +	 *   type + 4 * varints + ranges + ECN Counts.
> +	 */
> +	frame_len = 1 + quic_var_len(largest) + quic_var_len(delay) +
> +		    quic_var_len(num_gabs) + quic_var_len(range) +
> +		    quic_var_len(QUIC_PN_MAP_SIZE) * 2 * num_gabs +
> +		    sizeof(*ecn_count) * QUIC_ECN_MAX;
> +	frame = quic_frame_alloc(frame_len, NULL, gfp);
> +	if (!frame)
> +		return ERR_PTR(-ENOMEM);
> +	p = quic_put_var(frame->data, type);
> +	p = quic_put_var(p, largest); /* Largest Acknowledged. */
> +	p = quic_put_var(p, delay); /* ACK Delay. */
> +	p = quic_put_var(p, num_gabs); /* ACK Count. */
> +	p = quic_put_var(p, range); /* First ACK Range. */
> +
> +	if (num_gabs) { /* Encode additional ACK Ranges and Gaps if present. */
> +		for (i = num_gabs - 1; i > 0; i--) {
> +			/* Gap. */
> +			p = quic_put_var(p, gabs[i].end - gabs[i].start);
> +			/* ACK Range Length. */
> +			p = quic_put_var(p,
> +					 gabs[i].start - gabs[i - 1].end - 2);
> +		}
> +		/* Final gap and range. */
> +		p = quic_put_var(p, gabs[0].end - gabs[0].start); /* Gap. */
> +		largest = gabs[0].start - 1 + space->base_pn - 1;
> +		range = largest - space->min_pn_seen;
> +		p = quic_put_var(p, range); /* ACK Range Length. */
> +	}
> +	if (type == QUIC_FRAME_ACK_ECN) {
> +		ecn_count = space->ecn_count[QUIC_ECN_LOCAL];
> +		p = quic_put_var(p, ecn_count[QUIC_ECN_ECT0]); /* ECT0 Count. */
> +		p = quic_put_var(p, ecn_count[QUIC_ECN_ECT1]); /* ECT1 Count. */
> +		p = quic_put_var(p, ecn_count[QUIC_ECN_CE]); /* ECN-CE Count. */
> +	}
> +	/* Finalize frame metadata. */
> +	frame->type = type;
> +	frame->len = (u16)(p - frame->data);
> +	frame->dlen = frame->len;
> +	frame->level = level;
> +
> +	return frame;
>  }
>  
> +/* rfc9000#section-19.2:
> + *
> + * PING Frame {
> + *   Type (i) = 0x01,
> + * }
> + *
> + * Endpoints can use PING frames to verify that their peers are still alive or
> + * to check reachability to the peer.
> + *
> + * It is also used for PMTUD probing. When probe size is provided, it fills the
> + * rest of the frame with zeros and sets the padding flag.
> + */
>  static struct quic_frame *
>  quic_frame_ping_create(struct sock *sk, void *data, u8 type, gfp_t gfp)
>  {
> -	return NULL;
> +	struct quic_probeinfo *info = data;
> +	u8 *p, buf[QUIC_FRAME_BUF_SMALL];
> +	struct quic_frame *frame;
> +	u32 overhead, frame_len;
> +
> +	p = quic_put_var(buf, type);
> +	frame_len = (u32)(p - buf);
> +
> +	frame = quic_frame_alloc(frame_len, NULL, gfp);
> +	if (!frame)
> +		return ERR_PTR(-ENOMEM);
> +	frame->level = info->level;
> +	quic_put_data(frame->data, buf, frame_len);
> +
> +	/* If a probe size is specified and larger than the overhead, request
> +	 * padding to reach that total size.
> +	 */
> +	overhead = quic_packet_overhead(sk, info->level, 0);
> +	if (info->size > overhead + frame_len)
> +		frame->padding = info->size - overhead - frame_len;
> +	return frame;
>  }
>  
> +/* rfc9000#section-19.1:
> + *
> + * PADDING Frame {
> + *   Type (i) = 0x00,
> + * }
> + *
> + * A PADDING frame (type=0x00) has no semantic value. PADDING frames can be
> + * used to increase the size of a packet.
> + */
>  static struct quic_frame *
>  quic_frame_padding_create(struct sock *sk, void *data, u8 type, gfp_t gfp)
>  {
> -	return NULL;
> +	struct quic_frame *frame;
> +	u32 *frame_len = data;
> +
> +	frame = quic_frame_alloc(*frame_len + 1, NULL, gfp);
> +	if (!frame)
> +		return ERR_PTR(-ENOMEM);
> +	quic_put_var(frame->data, type);
> +	memset(frame->data + 1, 0, *frame_len);
> +
> +	return frame;
>  }
>  
> +/* rfc9000#section-19.7:
> + *
> + *
> + * NEW_TOKEN Frame {
> + *   Type (i) = 0x07,
> + *   Token Length (i),
> + *   Token (..),
> + * }
> + *
> + * The NEW_TOKEN frame is used by servers to provide address validation tokens
> + * to clients.  These tokens can be used by clients to skip address validation
> + * in future connections.
> + */
>  static struct quic_frame *
>  quic_frame_new_token_create(struct sock *sk, void *data, u8 type, gfp_t gfp)
>  {
> -	return NULL;
> +	struct quic_crypto *crypto = quic_crypto(sk, QUIC_CRYPTO_INITIAL);
> +	struct quic_conn_id_set *id_set = quic_source(sk);
> +	struct quic_path_group *paths = quic_paths(sk);
> +	struct quic_outqueue *outq = quic_outq(sk);
> +	u8 *p, buf[QUIC_FRAME_BUF_LARGE];
> +	struct quic_frame *frame;
> +	u32 tlen;
> +	int err;
> +
> +	/* Write token flags into buffer: QUIC_TOKEN_FLAG_REGULAR means regular
> +	 * token.
> +	 */
> +	buf[0] = QUIC_TOKEN_FLAG_REGULAR;
> +	/* Generate token into buf; includes client's address and conn ID. */
> +	err = quic_crypto_generate_token(crypto, quic_path_daddr(paths, 0),
> +					 sizeof(union quic_addr),
> +					 quic_conn_id_active(id_set),
> +					 buf, &tlen);
> +	if (err)
> +		return ERR_PTR(err);
> +
> +	frame = quic_frame_alloc(tlen + 1 + quic_var_len(tlen), NULL, gfp);
> +	if (!frame)
> +		return ERR_PTR(-ENOMEM);
> +	p = quic_put_var(frame->data, type);
> +	p = quic_put_var(p, tlen);
> +	p = quic_put_data(p, buf, tlen);
> +	frame->len = (u16)(p - frame->data);
> +	frame->dlen = frame->len;
> +	outq->token_pending = 1; /* Mark token pending until it gets ACKed. */
> +
> +	return frame;
> +}
> +
> +static struct quic_frame_frag *quic_frame_frag_alloc(u16 len)
> +{
> +	struct quic_frame_frag *frag;
> +
> +	frag = kmalloc(sizeof(*frag) + len, GFP_KERNEL);
> +	if (frag) {
> +		frag->dlen = len;
> +		frag->next = NULL;
> +	}
> +
> +	return frag;
>  }
>  
> -/* STREAM Frame {
> +/* rfc9000#section-19.8:
> + *
> + * STREAM Frame {
>   *  Type (i) = 0x08..0x0f,
>   *  Stream ID (i),
>   *  [Offset (i)],
>   *  [Length (i)],
>   *  Stream Data (..),
>   * }
> + *
> + * STREAM frames implicitly create a stream and carry stream data. The Type
> + * field in the STREAM frame takes the form 0b00001XXX (or the set of values
> + * from 0x08 to 0x0f). The three low-order bits of the frame type determine the
> + * fields that are present in the frame: The OFF bit (0x04); The LEN bit
> + * (0x02); The FIN bit (0x01).
>   */
> -
>  static struct quic_frame *
>  quic_frame_stream_create(struct sock *sk, void *data, u8 type, gfp_t gfp)
>  {
> -	return NULL;
> +	struct quic_msginfo *info = data;
> +	struct quic_frame_frag *frag;
> +	u32 max_frame_len, hlen = 1;
> +	struct quic_stream *stream;
> +	struct quic_frame *frame;
> +	u64 msg_len, wspace;
> +	u8 *p, nodelay = 0;
> +
> +	stream = info->stream;
> +	/* Estimate header length: type (1 byte) + varint stream ID. */
> +	hlen += quic_var_len(stream->id);
> +	/* If there is a non-zero offset, include it and set OFF bit. */
> +	if (stream->send.bytes) {
> +		type |= QUIC_STREAM_BIT_OFF;
> +		hlen += quic_var_len(stream->send.bytes); /* varint Offset. */
> +	}
> +	max_frame_len = quic_packet_max_payload(quic_packet(sk)); /* MSS. */
> +	msg_len = iov_iter_count(info->msg); /* Total user message length. */
> +	wspace = quic_outq_wspace(sk, stream); /* Flow control limit. */
> +
> +	/* Trim msg_len to respect flow control and MSS constraints. */
> +	if (msg_len <= wspace) { /* All data fits in flow control limit. */
> +		if (msg_len <= max_frame_len - hlen) { /* Fits in MSS. */
> +			/* If fully fits, include FIN bit if requested. */
> +			if (info->flags & MSG_QUIC_STREAM_FIN)
> +				type |= QUIC_STREAM_BIT_FIN;
> +		} else { /* Limit to MSS and mark as nodelay. */
> +			nodelay = 1;
> +			msg_len = max_frame_len - hlen;
> +		}
> +	} else { /* Limit to flow control limit. */
> +		msg_len = wspace;
> +		if (msg_len > max_frame_len - hlen) {
> +			/* Limit to MSS and mark as nodelay. */
> +			nodelay = 1;
> +			msg_len = max_frame_len - hlen;
> +		}
> +	}
> +
> +	/* Use LEN when data is small so more frames can be appended;
> +	 * omit LEN when data is big as it extends to the end of the packet.
> +	 */
> +	if (msg_len + hlen + quic_var_len(msg_len) < max_frame_len) {
> +		type |= QUIC_STREAM_BIT_LEN;
> +		hlen += quic_var_len(QUIC_MAX_UDP_PAYLOAD);
> +	}
> +
> +	frame = quic_frame_alloc(hlen, NULL, gfp);
> +	if (!frame)
> +		return ERR_PTR(-ENOMEM);
> +	frame->stream = stream;
> +
> +	if (msg_len) { /* Allocate and attach frame fragment for the payload. */
> +		frag = quic_frame_frag_alloc(msg_len);
> +		if (!frag) {
> +			quic_frame_put(frame);
> +			return ERR_PTR(-ENOMEM);
> +		}
> +		/* Copy user data into the frame fragment. */
> +		if (!copy_from_iter_full(frag->data, msg_len, info->msg)) {
> +			quic_frame_put(frame);
> +			kfree(frag);
> +			return ERR_PTR(-EFAULT);
> +		}
> +		frame->flist = frag;
> +	}
> +
> +	/* Encode STREAM frame header. */
> +	p = quic_put_var(frame->data, type);
> +	p = quic_put_var(p, stream->id);
> +	if (type & QUIC_STREAM_BIT_OFF)
> +		p = quic_put_var(p, stream->send.bytes);
> +	if (type & QUIC_STREAM_BIT_LEN)
> +		p = quic_put_var(p, msg_len);
> +	else
> +		frame->last = 1;
> +
> +	/* Finalize frame metadata. */
> +	frame->type = type;
> +	frame->dlen = (u16)(p - frame->data);
> +	frame->bytes = (u16)msg_len;
> +	frame->len = frame->dlen + frame->bytes;
> +	frame->nodelay = nodelay;
> +	frame->stream_fin = !!(type & QUIC_STREAM_BIT_FIN);
> +
> +	return frame;
>  }
>  
> +/* rfc9000#section-19.20:
> + *
> + * HANDSHAKE_DONE Frame {
> + *   Type (i) = 0x1e,
> + * }
> + *
> + * The server uses a HANDSHAKE_DONE frame (type=0x1e) to signal confirmation of
> + * the handshake to the client.
> + */
>  static struct quic_frame *
>  quic_frame_handshake_done_create(struct sock *sk, void *data, u8 type,
>  				 gfp_t gfp)
>  {
> -	return NULL;
> +	u8 *p, buf[QUIC_FRAME_BUF_SMALL];
> +	struct quic_frame *frame;
> +	u32 frame_len;
> +
> +	p = quic_put_var(buf, type);
> +	frame_len = (u32)(p - buf);
> +
> +	frame = quic_frame_alloc(frame_len, NULL, gfp);
> +	if (!frame)
> +		return ERR_PTR(-ENOMEM);
> +	quic_put_data(frame->data, buf, frame_len);
> +
> +	return frame;
>  }
>  
> +/* rfc9000#section-19.6:
> + *
> + * CRYPTO Frame {
> + *   Type (i) = 0x06,
> + *   Offset (i),
> + *   Length (i),
> + *   Crypto Data (..),
> + * }
> + *
> + * A CRYPTO frame (type=0x06) is used to transmit cryptographic handshake
> + * messages. It can be sent in all packet types except 0-RTT. The CRYPTO frame
> + * offers the cryptographic protocol an in-order stream of bytes. CRYPTO frames
> + * are functionally identical to STREAM frames, except that they do not bear a
> + * stream identifier.
> + */
>  static struct quic_frame *
>  quic_frame_crypto_create(struct sock *sk, void *data, u8 type, gfp_t gfp)
>  {
> -	return NULL;
> +	u32 max_frame_len, wspace, hlen = 1;
> +	struct quic_msginfo *info = data;
> +	struct quic_crypto *crypto;
> +	struct quic_frame *frame;
> +	u64 msg_len, offset;
> +	u8 *p;
> +
> +	max_frame_len = quic_packet_max_payload(quic_packet(sk)); /* MSS. */
> +	/* Reserve space for a possible retry token in Client Initial. */
> +	if (info->level == QUIC_CRYPTO_INITIAL && !quic_is_serv(sk))
> +		max_frame_len -= (quic_var_len(QUIC_TOKEN_MAX_LEN) +
> +				  QUIC_TOKEN_MAX_LEN);
> +	crypto = quic_crypto(sk, info->level);
> +	msg_len = iov_iter_count(info->msg);
> +	wspace = sk_stream_wspace(sk);
> +
> +	offset = crypto->send_offset;
> +	hlen += quic_var_len(offset);
> +	hlen += quic_var_len(max_frame_len);
> +	/* Trim msg_len to respect socket sndbuf and MSS constraints. */
> +	if (msg_len > wspace)
> +		msg_len = wspace;
> +	if (msg_len > max_frame_len - hlen)
> +		msg_len = max_frame_len - hlen;
> +
> +	frame = quic_frame_alloc(msg_len + hlen, NULL, gfp);
> +	if (!frame)
> +		return ERR_PTR(-ENOMEM);
> +	p = quic_put_var(frame->data, type);
> +	p = quic_put_var(p, offset);
> +	p = quic_put_var(p, msg_len);
> +	if (!copy_from_iter_full(p, msg_len, info->msg)) {
> +		quic_frame_put(frame);
> +		return ERR_PTR(-EFAULT);
> +	}
> +	p += msg_len;
> +
> +	frame->bytes = (u16)msg_len;
> +	frame->len = (u16)(p - frame->data);
> +	frame->dlen = frame->len;
> +	frame->level = info->level;
> +
> +	return frame;
>  }
>  
> +/* rfc9000#section-19.16:
> + *
> + * RETIRE_CONNECTION_ID Frame {
> + *   Type (i) = 0x19,
> + *   Sequence Number (i),
> + * }
> + *
> + * An endpoint sends a RETIRE_CONNECTION_ID frame (type=0x19) to indicate that
> + * it will no longer use a connection ID that was issued by its peer.
> + */
>  static struct quic_frame *
>  quic_frame_retire_conn_id_create(struct sock *sk, void *data, u8 type,
>  				 gfp_t gfp)
>  {
> -	return NULL;
> +	struct quic_conn_id_set *id_set = quic_dest(sk);
> +	struct quic_connection_id_info info = {};
> +	u8 *p, buf[QUIC_FRAME_BUF_SMALL];
> +	struct quic_conn_id *active;
> +	struct quic_frame *frame;
> +	u64 *seqno = data; /* Sequence number to retire. */
> +	u32 frame_len;
> +
> +	p = quic_put_var(buf, type);
> +	p = quic_put_var(p, *seqno);
> +	frame_len = (u32)(p - buf);
> +
> +	frame = quic_frame_alloc(frame_len, NULL, gfp);
> +	if (!frame)
> +		return ERR_PTR(-ENOMEM);
> +	quic_put_data(frame->data, buf, frame_len);
> +	/* Remove the specified connection ID from the destination CID set. */
> +	quic_conn_id_retire(id_set, *seqno);
> +
> +	/* Notify the QUIC stack that a CID has been retired. */
> +	info.dest = 1;
> +	info.prior_to =  quic_conn_id_first_number(id_set);
> +	active = quic_conn_id_active(id_set);
> +	info.active = quic_conn_id_number(active);
> +	quic_inq_event_recv(sk, QUIC_EVENT_CONNECTION_ID, &info, sizeof(info),
> +			    gfp);
> +
> +	return frame;
>  }
>  
> +/* rfc9000#section-19.15:
> + *
> + * NEW_CONNECTION_ID Frame {
> + *   Type (i) = 0x18,
> + *   Sequence Number (i),
> + *   Retire Prior To (i),
> + *   Length (8),
> + *   Connection ID (8..160),
> + *   Stateless Reset Token (128),
> + * }
> + *
> + * An endpoint sends a NEW_CONNECTION_ID frame (type=0x18) to provide its peer
> + * with alternative connection IDs that can be used to break linkability when
> + * migrating connections.
> + */
>  static struct quic_frame *
>  quic_frame_new_conn_id_create(struct sock *sk, void *data, u8 type, gfp_t gfp)
>  {
> -	return NULL;
> +	struct quic_crypto *crypto = quic_crypto(sk, QUIC_CRYPTO_INITIAL);
> +	u8 *p, buf[QUIC_FRAME_BUF_LARGE], token[QUIC_CONN_ID_TOKEN_LEN];
> +	struct quic_conn_id_set *id_set = quic_source(sk);
> +	u32 frame_len, tlen = QUIC_CONN_ID_TOKEN_LEN;
> +	struct quic_conn_id scid = {};
> +	u64 seqno, *prior = data; /* Retire Prior To. */
> +	struct quic_frame *frame;
> +	int err;
> +
> +	/* Compute the next sequence number for the new connection ID. */
> +	seqno = quic_conn_id_last_number(id_set) + 1;
> +
> +	p = quic_put_var(buf, type);
> +	p = quic_put_var(p, seqno);
> +	p = quic_put_var(p, *prior);
> +	/* Generate value for the new source connection ID (SCID). */
> +	quic_conn_id_generate(&scid);
> +	p = quic_put_int(p, scid.len, 1);
> +	p = quic_put_data(p, scid.data, scid.len);
> +	/* rfc9000#section-10.3:
> +	 *
> +	 * A stateless reset token is specific to a connection ID. An endpoint
> +	 * issues a stateless reset token by including the value in the
> +	 * Stateless Reset Token field of a NEW_CONNECTION_ID frame.
> +	 */
> +	err = quic_crypto_derive_secret(crypto, scid.data, scid.len,
> +					"stateless_reset", token, tlen);
> +	if (err)
> +		return ERR_PTR(err);
> +	p = quic_put_data(p, token, tlen);
> +	frame_len = (u32)(p - buf);
> +
> +	frame = quic_frame_alloc(frame_len, NULL, gfp);
> +	if (!frame)
> +		return ERR_PTR(-ENOMEM);
> +	quic_put_data(frame->data, buf, frame_len);
> +
> +	/* Register the new SCID in the connection ID set with the new sequence
> +	 * number.
> +	 */
> +	err = quic_conn_id_add(id_set, &scid, seqno, sk, gfp);
> +	if (err) {
> +		quic_frame_put(frame);
> +		return ERR_PTR(err);
> +	}
> +
> +	return frame;
>  }
>  
> +/* rfc9000#section-19.18:
> + *
> + * PATH_RESPONSE Frame {
> + *   Type (i) = 0x1b,
> + *   Data (64),
> + * }
> + *
> + * A PATH_RESPONSE frame (type=0x1b) is sent in response to a PATH_CHALLENGE
> + * frame.
> + */
>  static struct quic_frame *
>  quic_frame_path_response_create(struct sock *sk, void *data, u8 type, gfp_t gfp)
>  {
> -	return NULL;
> +	u8 *p, buf[QUIC_FRAME_BUF_SMALL], *entropy = data;
> +	struct quic_frame *frame;
> +	u32 frame_len;
> +
> +	p = quic_put_var(buf, type);
> +	p = quic_put_data(p, entropy, QUIC_PATH_ENTROPY_LEN);
> +	frame_len = (u32)(p - buf);
> +
> +	frame = quic_frame_alloc(frame_len, NULL, gfp);
> +	if (!frame)
> +		return ERR_PTR(-ENOMEM);
> +	quic_put_data(frame->data, buf, frame_len);
> +
> +	return frame;
>  }
>  
> +/* rfc9000#section-19.17:
> + *
> + * PATH_CHALLENGE Frame {
> + *   Type (i) = 0x1a,
> + *   Data (64),
> + * }
> + *
> + * Endpoints can use PATH_CHALLENGE frames (type=0x1a) to check reachability to
> + * the peer and for path validation during connection migration.
> + */
>  static struct quic_frame *
>  quic_frame_path_challenge_create(struct sock *sk, void *data, u8 type,
>  				 gfp_t gfp)
>  {
> -	return NULL;
> +	u8 *p, *entropy, buf[QUIC_FRAME_BUF_SMALL];
> +	struct quic_frame *frame;
> +	u32 frame_len;
> +
> +	entropy = quic_paths(sk)->entropy;
> +	/* Generate new entropy each time. */
> +	get_random_bytes(entropy, QUIC_PATH_ENTROPY_LEN);
> +
> +	p = quic_put_var(buf, type);
> +	p = quic_put_data(p, entropy, QUIC_PATH_ENTROPY_LEN);
> +	frame_len = (u32)(p - buf);
> +
> +	frame = quic_frame_alloc(frame_len, NULL, gfp);
> +	if (!frame)
> +		return ERR_PTR(-ENOMEM);
> +	quic_put_data(frame->data, buf, frame_len);
> +
> +	return frame;
>  }
>  
> +/* rfc9000#section-19.4:
> + *
> + * RESET_STREAM Frame {
> + *   Type (i) = 0x04,
> + *   Stream ID (i),
> + *   Application Protocol Error Code (i),
> + *   Final Size (i),
> + * }
> + *
> + * An endpoint uses a RESET_STREAM frame (type=0x04) to abruptly terminate the
> + * sending part of a stream.
> + */
>  static struct quic_frame *
>  quic_frame_reset_stream_create(struct sock *sk, void *data, u8 type, gfp_t gfp)
>  {
> -	return NULL;
> +	struct quic_stream_table *streams = quic_streams(sk);
> +	struct quic_errinfo *info = data; /* Error info. */
> +	u8 *p, buf[QUIC_FRAME_BUF_LARGE];
> +	struct quic_stream *stream;
> +	struct quic_frame *frame;
> +	u32 frame_len;
> +
> +	stream = quic_stream_find(streams, info->stream_id, sock_net(sk));
> +	if (WARN_ON_ONCE(!stream))
> +		return ERR_PTR(-ENOENT);
> +
> +	p = quic_put_var(buf, type);
> +	p = quic_put_var(p, info->stream_id);
> +	p = quic_put_var(p, info->errcode);
> +	p = quic_put_var(p, stream->send.bytes);
> +	frame_len = (u32)(p - buf);
> +
> +	frame = quic_frame_alloc(frame_len, NULL, gfp);
> +	if (!frame)
> +		return ERR_PTR(-ENOMEM);
> +	quic_put_data(frame->data, buf, frame_len);
> +	stream->send.errcode = info->errcode;
> +	frame->stream = stream;
> +
> +	/* Clear active stream ID if this stream was active. */
> +	if (streams->active_stream_id == stream->id)
> +		streams->active_stream_id = -1;
> +
> +	return frame;
>  }
>  
> +/* rfc9000#section-19.5:
> + *
> + * STOP_SENDING Frame {
> + *   Type (i) = 0x05,
> + *   Stream ID (i),
> + *   Application Protocol Error Code (i),
> + * }
> + *
> + * An endpoint uses a STOP_SENDING frame (type=0x05) to communicate that
> + * incoming data is being discarded on receipt per application request.
> + * STOP_SENDING requests that a peer cease transmission on a stream.
> + */
>  static struct quic_frame *
>  quic_frame_stop_sending_create(struct sock *sk, void *data, u8 type, gfp_t gfp)
>  {
> -	return NULL;
> +	struct quic_stream_table *streams = quic_streams(sk);
> +	struct quic_errinfo *info = data; /* Error info. */
> +	u8 *p, buf[QUIC_FRAME_BUF_SMALL];
> +	struct quic_stream *stream;
> +	struct quic_frame *frame;
> +	u32 frame_len;
> +
> +	stream = quic_stream_find(streams, info->stream_id, sock_net(sk));
> +	if (WARN_ON_ONCE(!stream))
> +		return ERR_PTR(-ENOENT);
> +
> +	p = quic_put_var(buf, type);
> +	p = quic_put_var(p, info->stream_id);
> +	p = quic_put_var(p, info->errcode);
> +	frame_len = (u32)(p - buf);
> +
> +	frame = quic_frame_alloc(frame_len, NULL, gfp);
> +	if (!frame)
> +		return ERR_PTR(-ENOMEM);
> +	quic_put_data(frame->data, buf, frame_len);
> +	stream->recv.stop_sent = 1; /* Mark stop sending request sent. */
> +	frame->stream = stream;
> +
> +	return frame;
>  }
>  
> +/* rfc9000#section-19.9:
> + *
> + * MAX_DATA Frame {
> + *   Type (i) = 0x10,
> + *   Maximum Data (i),
> + * }
> + *
> + * A MAX_DATA frame (type=0x10) is used in flow control to inform the peer of
> + * the maximum amount of data that can be sent on the connection as a whole.
> + */
>  static struct quic_frame *
>  quic_frame_max_data_create(struct sock *sk, void *data, u8 type, gfp_t gfp)
>  {
> -	return NULL;
> +	u8 *p, buf[QUIC_FRAME_BUF_SMALL];
> +	struct quic_inqueue *inq = data;
> +	struct quic_frame *frame;
> +	u32 frame_len;
> +
> +	p = quic_put_var(buf, type);
> +	p = quic_put_var(p, inq->max_bytes);
> +	frame_len = (u32)(p - buf);
> +
> +	frame = quic_frame_alloc(frame_len, NULL, gfp);
> +	if (!frame)
> +		return ERR_PTR(-ENOMEM);
> +	quic_put_data(frame->data, buf, frame_len);
> +
> +	return frame;
>  }
>  
> +/* rfc9000#section-19.10:
> + *
> + * MAX_STREAM_DATA Frame {
> + *   Type (i) = 0x11,
> + *   Stream ID (i),
> + *   Maximum Stream Data (i),
> + * }
> + *
> + * A MAX_STREAM_DATA frame (type=0x11) is used in flow control to inform a peer
> + * of the maximum amount of data that can be sent on a stream.
> + */
>  static struct quic_frame *
>  quic_frame_max_stream_data_create(struct sock *sk, void *data, u8 type,
>  				  gfp_t gfp)
>  {
> -	return NULL;
> +	struct quic_stream *stream = data;
> +	u8 *p, buf[QUIC_FRAME_BUF_SMALL];
> +	struct quic_frame *frame;
> +	u32 frame_len;
> +
> +	p = quic_put_var(buf, type);
> +	p = quic_put_var(p, stream->id);
> +	p = quic_put_var(p, stream->recv.max_bytes);
> +	frame_len = (u32)(p - buf);
> +
> +	frame = quic_frame_alloc(frame_len, NULL, gfp);
> +	if (!frame)
> +		return ERR_PTR(-ENOMEM);
> +	quic_put_data(frame->data, buf, frame_len);
> +	frame->stream = stream;
> +
> +	return frame;
>  }
>  
> +/* rfc9000#section-19.11:
> + *
> + * MAX_STREAMS (_UNI or _BIDI) Frame {
> + *   Type (i) = 0x12..0x13,
> + *   Maximum Streams (i),
> + * }
> + *
> + * A MAX_STREAMS frame (type=0x12 or 0x13) informs the peer of the cumulative
> + * number of streams of a given type it is permitted to open. A
> + * MAX_STREAMS_BIDI frame applies to bidirectional streams, and a
> + * MAX_STREAMS_UNI frame applies to unidirectional streams.
> + */
>  static struct quic_frame *
>  quic_frame_max_streams_uni_create(struct sock *sk, void *data, u8 type,
>  				  gfp_t gfp)
>  {
> -	return NULL;
> +	u8 *p, buf[QUIC_FRAME_BUF_SMALL];
> +	struct quic_frame *frame;
> +	u64 *max = data;
> +	u32 frame_len;
> +
> +	p = quic_put_var(buf, type);
> +	p = quic_put_var(p, *max);
> +	frame_len = (u32)(p - buf);
> +
> +	frame = quic_frame_alloc(frame_len, NULL, gfp);
> +	if (!frame)
> +		return ERR_PTR(-ENOMEM);
> +	quic_put_data(frame->data, buf, frame_len);
> +
> +	return frame;
>  }
>  
> +/* Similar to quic_frame_max_streams_uni_create(). */
>  static struct quic_frame *
>  quic_frame_max_streams_bidi_create(struct sock *sk, void *data, u8 type,
>  				   gfp_t gfp)
>  {
> -	return NULL;
> +	u8 *p, buf[QUIC_FRAME_BUF_SMALL];
> +	struct quic_frame *frame;
> +	u64 *max = data;
> +	u32 frame_len;
> +
> +	p = quic_put_var(buf, type);
> +	p = quic_put_var(p, *max);
> +	frame_len = (u32)(p - buf);
> +
> +	frame = quic_frame_alloc(frame_len, NULL, gfp);
> +	if (!frame)
> +		return ERR_PTR(-ENOMEM);
> +	quic_put_data(frame->data, buf, frame_len);
> +
> +	return frame;
>  }
>  
> +/* rfc9000#section-19.19:
> + *
> + * CONNECTION_CLOSE or CONNECTION_CLOSE_APP Frame {
> + *   Type (i) = 0x1c..0x1d,
> + *   Error Code (i),
> + *   [Frame Type (i)],
> + *   Reason Phrase Length (i),
> + *   Reason Phrase (..),
> + * }
> + *
> + * An endpoint sends a CONNECTION_CLOSE or CONNECTION_CLOSE_APP frame to notify
> + * its peer that the connection is being closed. The CONNECTION_CLOSE frame is
> + * used to signal errors at only the QUIC layer, or the absence of errors (with
> + * the NO_ERROR code). The CONNECTION_CLOSE_APP is used to signal an error with
> + * the application that uses QUIC.
> + */
>  static struct quic_frame *
>  quic_frame_connection_close_create(struct sock *sk, void *data, u8 type,
>  				   gfp_t gfp)
>  {
> -	return NULL;
> +	u8 *p, buf[QUIC_FRAME_BUF_LARGE], *phrase, *level = data;
> +	struct quic_outqueue *outq = quic_outq(sk);
> +	u32 frame_len, phrase_len = 0, ftype;
> +	struct quic_frame *frame;
> +
> +	p = quic_put_var(buf, type);
> +	p = quic_put_var(p, outq->close_errcode);
> +
> +	phrase = outq->close_phrase;
> +	ftype = outq->close_frame;
> +	if (type == QUIC_FRAME_CONNECTION_CLOSE) {
> +		if (outq->close_errcode == QUIC_TRANSPORT_ERROR_APPLICATION) {
> +			phrase = NULL;
> +			ftype = 0;
> +		}
> +		p = quic_put_var(p, ftype);
> +	}
> +
> +	if (phrase)
> +		phrase_len = strlen(phrase);
> +	p = quic_put_var(p, phrase_len);
> +	p = quic_put_data(p, phrase, phrase_len);
> +
> +	frame_len = (u32)(p - buf);
> +
> +	frame = quic_frame_alloc(frame_len, NULL, gfp);
> +	if (!frame)
> +		return ERR_PTR(-ENOMEM);
> +	if (type == QUIC_FRAME_CONNECTION_CLOSE)
> +		QUIC_INC_STATS(sock_net(sk), QUIC_MIB_FRM_OUTCLOSES);
> +	frame->level = *level;
> +	quic_put_data(frame->data, buf, frame_len);
> +
> +	pr_debug("%s: level: %d, errcode: %u, frame: %u\n", __func__,
> +		 frame->level, outq->close_errcode, outq->close_frame);
> +
> +	return frame;
>  }
>  
> +/* rfc9000#section-19.12:
> + *
> + * DATA_BLOCKED Frame {
> + *   Type (i) = 0x14,
> + *   Maximum Data (i),
> + * }
> + *
> + * A sender SHOULD send a DATA_BLOCKED frame (type=0x14) when it wishes to send
> + * data but is unable to do so due to connection-level flow control.
> + */
>  static struct quic_frame *
>  quic_frame_data_blocked_create(struct sock *sk, void *data, u8 type, gfp_t gfp)
>  {
> -	return NULL;
> +	struct quic_outqueue *outq = data;
> +	u8 *p, buf[QUIC_FRAME_BUF_SMALL];
> +	struct quic_frame *frame;
> +	u32 frame_len;
> +
> +	p = quic_put_var(buf, type);
> +	p = quic_put_var(p, outq->max_bytes);
> +	frame_len = (u32)(p - buf);
> +
> +	frame = quic_frame_alloc(frame_len, NULL, gfp);
> +	if (!frame)
> +		return ERR_PTR(-ENOMEM);
> +	quic_put_data(frame->data, buf, frame_len);
> +
> +	return frame;
>  }
>  
> +/* rfc9000#section-19.13:
> + *
> + * STREAM_DATA_BLOCKED Frame {
> + *   Type (i) = 0x15,
> + *   Stream ID (i),
> + *   Maximum Stream Data (i),
> + * }
> + *
> + * A sender SHOULD send a STREAM_DATA_BLOCKED frame (type=0x15) when it wishes
> + * to send data but is unable to do so due to stream-level flow control. This
> + * frame is analogous to DATA_BLOCKED.
> + */
>  static struct quic_frame *
>  quic_frame_stream_data_blocked_create(struct sock *sk, void *data, u8 type,
>  				      gfp_t gfp)
>  {
> -	return NULL;
> +	struct quic_stream *stream = data;
> +	u8 *p, buf[QUIC_FRAME_BUF_SMALL];
> +	struct quic_frame *frame;
> +	u32 frame_len;
> +
> +	p = quic_put_var(buf, type);
> +	p = quic_put_var(p, stream->id);
> +	p = quic_put_var(p, stream->send.max_bytes);
> +	frame_len = (u32)(p - buf);
> +
> +	frame = quic_frame_alloc(frame_len, NULL, gfp);
> +	if (!frame)
> +		return ERR_PTR(-ENOMEM);
> +	quic_put_data(frame->data, buf, frame_len);
> +	frame->stream = stream;
> +
> +	return frame;
>  }
>  
> +/* rfc9000#section-19.14:
> + *
> + * STREAMS_BLOCKED (_UNI or _BIDI) Frame {
> + *   Type (i) = 0x16..0x17,
> + *   Maximum Streams (i),
> + * }
> + *
> + * A sender SHOULD send a STREAMS_BLOCKED frame when it wishes to open a stream
> + * but is unable to do so due to the maximum stream limit set by its peer. A
> + * STREAMS_BLOCKED_BIDI frame is used to indicate reaching the bidirectional
> + * stream limit, and a STREAMS_BLOCKED_UNI frame is used to indicate reaching
> + * the unidirectional stream limit.
> + */
>  static struct quic_frame *
>  quic_frame_streams_blocked_uni_create(struct sock *sk, void *data, u8 type,
>  				      gfp_t gfp)
>  {
> -	return NULL;
> +	struct quic_stream_table *streams = quic_streams(sk);
> +	s64 max = streams->send.max_uni_stream_id;
> +	u8 *p, buf[QUIC_FRAME_BUF_SMALL];
> +	struct quic_frame *frame;
> +	u32 frame_len;
> +
> +	p = quic_put_var(buf, type);
> +	p = quic_put_var(p, quic_stream_id_to_streams(max));
> +	frame_len = (u32)(p - buf);
> +
> +	frame = quic_frame_alloc(frame_len, NULL, gfp);
> +	if (!frame)
> +		return ERR_PTR(-ENOMEM);
> +	quic_put_data(frame->data, buf, frame_len);
> +	streams->send.uni_blocked = 1;
> +
> +	return frame;
>  }
>  
> +/* Similar to quic_frame_streams_blocked_uni_create(). */
>  static struct quic_frame *
>  quic_frame_streams_blocked_bidi_create(struct sock *sk, void *data, u8 type,
>  				       gfp_t gfp)
>  {
> -	return NULL;
> +	struct quic_stream_table *streams = quic_streams(sk);
> +	s64 max = streams->send.max_bidi_stream_id;
> +	u8 *p, buf[QUIC_FRAME_BUF_SMALL];
> +	struct quic_frame *frame;
> +	u32 frame_len;
> +
> +	p = quic_put_var(buf, type);
> +	p = quic_put_var(p, quic_stream_id_to_streams(max));
> +	frame_len = (u32)(p - buf);
> +
> +	frame = quic_frame_alloc(frame_len, NULL, gfp);
> +	if (!frame)
> +		return ERR_PTR(-ENOMEM);
> +	quic_put_data(frame->data, buf, frame_len);
> +	streams->send.bidi_blocked = 1;
> +
> +	return frame;
>  }
>  
>  static int quic_frame_crypto_process(struct sock *sk, struct quic_frame *frame,

[Severity: Medium]
quic: quic_frame_new_token_create() includes client UDP port in NEW_TOKEN

Consequence and blast radius: Regular address validation tokens issued via NEW_TOKEN frames fail verification whenever a client opens a subsequent QUIC connection from a different ephemeral UDP source port (or IPv6 scope ID), defeating NEW_TOKEN address validation and forcing an unnecessary Retry round-trip; connectivity is preserved via Retry fallback and no crash or memory corruption occurs. Actor, privilege, and threat-model boundary: Triggered by any remote QUIC client reconnecting with a server-issued NEW_TOKEN when validate_peer_address is enabled; no Linux kernel threat-model security boundary is crossed. Likelihood and preconditions: Deterministic on normal subsequent connections from new client UDP sockets, and confirmed unfixed through the final commit of the series (7f92a82df190).

1. Per RFC 9000 Sections 8.1.3, 8.1.4, and 19.7, a server sends a NEW_TOKEN frame on an established connection so the client can present that regular token in a future connection to skip Retry address validation, even when the client uses a different UDP source port.
2. In quic_frame_new_token_create() (net/quic/frame.c:209-214), buf[0] is set to QUIC_TOKEN_FLAG_REGULAR and quic_crypto_generate_token() is called with quic_path_daddr(paths, 0) and length sizeof(union quic_addr). On an accepted server socket, quic_path_daddr(paths, 0) is copied from req->saddr, which was populated by quic_v4_get_msg_addrs() or quic_v6_get_msg_addrs() with the current connection's UDP source port in v4.sin_port or v6.sin6_port (and skb->skb_iif in v6.sin6_scope_id).
3. When the client later initiates a new connection presenting that regular token, quic_packet_listen_process() populates packet->saddr with the new connection's ephemeral UDP source port and passes &packet->saddr with sizeof(packet->saddr) to quic_crypto_verify_token().
4. quic_crypto_verify_token() compares all addrlen bytes verbatim via crypto_memneq(p, addr, addrlen) without masking or excluding the UDP port (or IPv6 scope ID) for QUIC_TOKEN_FLAG_REGULAR tokens. Any change in the client's ephemeral UDP source port causes verification to return -EINVAL and fall back to sending a Retry packet.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/cover.1797120240.git.lucien.xin%40gmail.com
