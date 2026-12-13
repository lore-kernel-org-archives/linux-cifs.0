Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797120354;
	b=0asCo55gyAFYniJsr2wNnJaOZ2x3ZsxKXDC3pBVwBM+rnfT5UN8pNrsW9efav6NwzEKl
	 Yfa0pVHjvJ714CUmoJhT7DCzEqbXxIUx0+PBDByKXAqfliGSQeCYm5gIOsbfZTGQR69CE
	 fl9pugw8jILTTGmItLd+mTZ8OCAXdiiHFbi/T8Qw109Xs7eCIVNNfWcENICUMb9UfiSyK
	 NhGzdNGs7p4ZtNTgbt/OouoInwBj9yd/qh2c6+joEvfUU1jyWpCsU8E9fGUOI+C29+TMa
	 VBJUFwSyr5JwDxtI1QxL/NpJR+Uqdhycw7d5uOozkYMH5idv1TXEi0NLSDP0YoWVufA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797120354;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=uu0K/83Wbkeeyh2QFcbET0veFpdyg7NNsF9Z58ya4PA=;
	b=ySJQMPmFU7CB2PhTT7LWH1BS48xMkpIyfjCgLtiM7riAp5wpsbY+7nHkBc0YlY6Cpyx4
	 HWOmo9D5rdyPyqCs7MjjwdTvjEYmDvbq7bnD/vX3r46k0cTdNopjqkXC36gSHJWgI+tpb
	 DNhDTsmqK8BgnRJTMq42y/n6IhWzwWPX03FHYL84ijofezZMbAlIM7K09O52iACcFfTyP
	 /BwZrul/6lm5cZtVrXEnMyK+M/pIWSRC2rEacm8Cbgnb6GfXGPPNk66DMl0d08LXQcQ8u
	 X7p5E27pOYqVdYQoqaB3mDYX6Mn9LGlZ8FThySicUxwM2uwjrCj5bCHoyTvFsk540MA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VPPHZQjP;
	arc=none smtp.remote-ip=209.85.222.179
Received: from mail-qk1-f179.google.com (mail-qk1-f179.google.com [209.85.222.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 477D8606A31D
	for <linux-cifs@vger.kernel.org>; Sun, 13 Dec 2026 00:05:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 477D8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VPPHZQjP
Received: by mail-qk1-f179.google.com with SMTP id af79cd13be357-949657a20d7so211618885a.1
        for <linux-cifs@vger.kernel.org>; Sat, 12 Dec 2026 16:05:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797120352; x=1797725152; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=uu0K/83Wbkeeyh2QFcbET0veFpdyg7NNsF9Z58ya4PA=;
        b=VPPHZQjPDvKAZwxDhafi+1Ko5rP+lDSWyrRvSirtZ5OpvrozqZ4VAxOCj7eSir4jwM
         CmjkRwvpl2Y+xn0hh3PD25/Fo/z/WwiJRhsNz0mtCcBldG2vjIsgCPRbySzKZpd+JhzA
         J0M+wdcb5a6neqeTQ/N5BqGt/bAPkPU7+Slm2kVL0oNX94AT6z3p/5hkszfTA9DkACMP
         xr2slF0lu2FD0qZPkHgNUaMKFWzgAnVTRa1K3JIzNwW+RT9JjmTm+J8bZOgZ4oyCPEFY
         uWlPoYHS3bQzBr5mQxumsWpE1hditKAhNuIcaQ6XKDHs+OkgsJXFHG5bx1kfHOeeLVWN
         zxRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797120352; x=1797725152;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uu0K/83Wbkeeyh2QFcbET0veFpdyg7NNsF9Z58ya4PA=;
        b=A+8KvaZjJ00/26biuC9fZtDE+lQqSe8jjFDguFV50I8cybGiQxQqjxHAwmbUjnSs/q
         XY6/XZjZyM7CxvZQxuRgLmr0RD4m/MUdv0E9dg9Pec7/lRs8ZQwz6BbaQ1spOaQe5qr+
         Ic8bzQBfdPadKdCsN4n4S2eCKOEUwpsEZSmkd0Qt8pf9kVcf47noSdn5b7BElk+FiOFB
         a0hra5E5LHsy6zEbflIHZiKaEUhIcSk0CeotlUxzR+jUcB69a241URzwgC2lJ9l1DHQ8
         N3ts/G7SFXagc/0J/1B5TgR6W6eekIiAJqJbuCFPX9laukw98nN7B+Xb63pPqITol/a/
         ZrPw==
X-Forwarded-Encrypted: i=1; AL+hErE7olb18qr2eqRN5wJBeKWdLVvoTr99WOcVgB81racW13FQ6glYpUeZW1bqOyHhSKPB3Hk5G3eKKSC1@vger.kernel.org
X-Gm-Message-State: APuU4Z/baM3Itr8qsVz83lX9xQm/IatH44K7ITnbGCyxZacyUOCIQHlF
	ScF8Xe2lZcx8Yz26BVFyxyoCuqbJwYV4ZqbQ5W7j4v1YwxlmHWx7j6/x
X-Gm-Gg: AZFdTZeY3DVY+Bni1Uq8+DgltKCr8KT+4lVzgOLgaPlCfXOKsBXUHIZGLZjzv4EtJAM
	nhruki8YY47iDU4odP5i3L6OP1yIfMZKchSG8pzvszlbBQiyz8aGY0K7Zj41tHK+y1lLoKblmwb
	Nti/dFMYud7aTt5Lkzof7TBSfUzdO5DVyH0SAlBVnQE57ZeHGet0sHjaPs56jyzUwoNAe3Q5roa
	BjKKmaWH6XsYLLDOlVvbjf7z2AiSVFXtk0fZtJRSwlOEloS8McMsJP73RVYOAddq9Cbjqw343gd
	ehMje+clk7VZw+hueB54j0MsWRUe67mXl6n+CM09/twgNbfV3duPW/2UUqz3krLu4jMydXFCvti
	YmkhtwKfTXfOpP/R2kshKXbYttIk9jEFpG+FzSCERuD149EQT+cyi4QkJNOZoe79RZBoUrjmzfg
	1DbaZmdlcbxF4SWdTAtIc0F5sWyyGoC4ydwDNPYDSFqKLFZlUhMBfeuagEt381EIrGp70Byxi0D
	Gid7+DsVxzZuQIul24QIONgE6bMNqaTcFGtOsThUowm6wKC+aq/jpXtoA5UjufEf3fFH9zG6Thq
	by5t5sZFzT+RqWa1WOoq4uFFCKqtraiOTy5y/ludPU39H/6PNGHaOCXkcOmM6QAFn6jPV6RKsYQ
	6GUTYAW3XAUZ29jplJYkmqaHmh5Yp40DMkFOxyscI2i+eiAo21MwhYZYPE4AWNeZmLXwtwGk=
X-Received: by 2002:a05:620a:6310:20b0:939:6dfa:48fd with SMTP id af79cd13be357-94b0038214emr257079185a.51.1797120351660;
        Sat, 12 Dec 2026 16:05:51 -0800 (PST)
Received: from wsfd-netdev58.anl.eng.rdu2.dc.redhat.com ([66.187.232.140])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94c27323300sm19211685a.23.2026.12.12.16.05.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 16:05:50 -0800 (PST)
From: Xin Long <lucien.xin@gmail.com>
To: network dev <netdev@vger.kernel.org>,
	quic@lists.linux.dev
Cc: davem@davemloft.net,
	kuba@kernel.org,
	Eric Dumazet <edumazet@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Stefan Metzmacher <metze@samba.org>,
	Moritz Buhl <mbuhl@openbsd.org>,
	Tyler Fanelli <tfanelli@redhat.com>,
	Pengtao He <hepengtao@xiaomi.com>,
	Thomas Dreibholz <dreibh@simula.no>,
	Jamie Bainbridge <jamie.bainbridge@gmail.com>,
	=?UTF-8?q?=C3=96mer=20Mete=20Kaya?= <omermetekaya0@gmail.com>,
	Yaroslav Syrytsia <me@ys.lc>,
	Shardul Bankar <shardul.b@mpiricsoftware.com>,
	Hiroshi Ioka <hirochachacha@gmail.com>,
	Cristian Calin <cristian.calin@simplekube.ro>,
	Marc Blanchet <marc.blanchet@viagenie.ca>,
	Geliang Tang <geliang@kernel.org>,
	linux-cifs@vger.kernel.org,
	Paulo Alcantara <pc@manguebit.org>,
	Namjae Jeon <linkinjeon@kernel.org>,
	Tom Talpey <tom@talpey.com>,
	Henrique Carvalho <henrique.carvalho@suse.com>,
	kernel-tls-handshake@lists.linux.dev,
	Chuck Lever <cel@kernel.org>,
	Jeff Layton <jlayton@kernel.org>,
	Steve Dickson <steved@redhat.com>,
	Hannes Reinecke <hare@suse.de>,
	Alexander Aring <aahringo@redhat.com>,
	David Howells <dhowells@redhat.com>,
	Matthieu Baerts <matttbe@kernel.org>,
	John Ericson <mail@johnericson.me>,
	Cong Wang <xiyou.wangcong@gmail.com>,
	"D . Wythe" <alibuda@linux.alibaba.com>,
	Jason Baron <jbaron@akamai.com>,
	illiliti <illiliti@protonmail.com>,
	Sabrina Dubroca <sd@queasysnail.net>,
	Marcelo Ricardo Leitner <marcelo.leitner@gmail.com>,
	Daniel Stenberg <daniel@haxx.se>,
	Andy Gospodarek <andrew.gospodarek@broadcom.com>,
	mef@scarletmail.rutgers.edu,
	paul@jakma.org,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Hangbin Liu <hangbin.liu@linux.dev>
Subject: [PATCH net-next 07/15] quic: implement packet creation functions
Date: Sat, 12 Dec 2026 19:03:52 -0500
Message-ID: <61003fcc64f59fb46a1c21279db1e5359c225594.1797120240.git.lucien.xin@gmail.com>
X-Mailer: git-send-email 2.47.1
In-Reply-To: <cover.1797120240.git.lucien.xin@gmail.com>
References: <cover.1797120240.git.lucien.xin@gmail.com>
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This patch implements quic_packet_app_create() for building short
header packets, and quic_packet_handshake_create() for building
long header packets. Both use quic_packet_pack_frames() to pack
frames into packets.

After constructing a packet, a packet_sent structure is allocated
to hold references to the included frames. This is then enqueued
into the packet_sent_list in the outqueue, enabling SACK processing
and packet loss detection.

This packet is then encrypted and possibly bundled with other packets
and sent out via UDP tunnels.

Data path: socket -> outqueue -> frame -> [packet] -> UDP tunnel

Additionally, this patch implements packet creation and transmission
for Retry, Version Negotiation, Stateless Reset, and CONNECTION_CLOSE
refusal responses, activating these response paths for listening
sockets.

It also queues a CONNECTION_CLOSE event to userspace and transitions
the socket to QUIC_SS_CLOSED when encryption fails with -EKEYEXPIRED.
The connection is closed with -EPIPE when the packet number space is
exhausted.

The patch also adds quic_packet_key_update_schedule() and calls it in
quic_packet_xmit() to schedule a key update when the confidentiality
limit reaches 3/4. The new quic_crypto_near_txlimit() helper in crypto.h
performs the limit check.

Signed-off-by: Xin Long <lucien.xin@gmail.com>
Signed-off-by: Ömer Mete Kaya <omermetekaya0@gmail.com>
Signed-off-by: Shardul Bankar <shardul.b@mpiricsoftware.com>
---
Sashiko:
  - Ignore the concern about using GFP_KERNEL in
    quic_packet_retry_create_and_xmit() and
    quic_packet_version_create_and_xmit(). Both functions are called from
    process context in a workqueue, not from the softirq receive path, so
    GFP_KERNEL allocations are safe here.

  - Ignore the concern about cb->sync and cb->ecn being uninitialized in
    quic_packet_pack_frames(). alloc_skb() clears the skb control buffer
    via skbuff_clear(), so these fields are zero-initialized before use.

  - Ignore the concern about sent being created without ACK-eliciting
    frames or frame_array retaining uninitialized trailing entries in
    quic_packet_pack_frames(). sent is only created in
    quic_packet_handshake_create() and quic_packet_app_create() when there
    are ACK-eliciting frames in the list. Therefore, when i == 0, sent is
    NULL and quic_packet_pack_frames() returns early without appending
    anything to packet_sent_list.

  - Ignore the concern about __GFP_ACCOUNT and memcg charging on the RX
    path. In SoftIRQ context, falling back to the root memcg is acceptable
    for these allocations, and this is currently what we can do on the RX
    path.

  - Ignore the concern about packet->len overflowing in
    quic_packet_handshake_create() and quic_packet_app_create() and causing
    an undersized SKB allocation. quic_packet_tail() already checks that
    packet->len + frame->len + frame->padding does not exceed
    packet->mss[frame->dgram](< 65536) before adding the frame. Therefore,
    packet->len cannot overflow through this path, and the subsequent SKB
    allocation is safe.

  - Ignore the concern about the destination/source addresses in the
    response packet in quic_packet_retry_create_and_xmit(),
    quic_packet_version_create_and_xmit() and
    quic_packet_stateless_reset_create_and_xmit(). When the addresses are
    obtained from the received skb, packet->daddr is set to the remote peer
    address and packet->saddr is set to local address in the later patch.
    Therefore, quic_flow_route() correctly routes the response to the peer,
    and the same addressing convention applies to the version and
    stateless-reset response paths.

  - Ignore the concern about the connection ID length mismatch between
    quic_packet_handshake_create() and quic_packet_overhead(). For
    long-header packets, the path is always 0, so quic_conn_id_choose(dest,
    path) selects the same active connection ID that is written by this
    code. Therefore, the reserved header space and the actual DCID length
    always match.

  - Ignore the concern about hdr->fixed being set for Version Negotiation
    packets. RFC 9000 Section 17.2.1 defines the remaining 7 bits of the
    first byte as Unused and explicitly allows the server to set the most
    significant bit of that field (0x40) to 1, so Version Negotiation
    packets can appear to have the Fixed Bit set. Clients MUST ignore the
    value of these bits. Therefore, setting hdr->fixed = 1 is valid and
    does not violate RFC 9000.

  - Ignore the concern about __sk_dst_reset(sk) thrashing the listen
    socket's route cache in quic_packet_retry_create_and_xmit(),
    quic_packet_version_create_and_xmit() and
    quic_packet_stateless_reset_create_and_xmit(). These calls are
    intentional because the source or destination address may have changed,
    so the existing route may no longer be valid. The route must therefore
    be cleared and recomputed before transmitting the response packet.

  - Ignore the concern about quic_packet_refuse_close_create_and_xmit()
    corrupting shared listening-socket state. For a listening socket,
    only path[0] addresses are used for connection lookup. The path[1]
    addresses, connection IDs, and Initial crypto keys are per-peer
    transmit state and are intentionally updated for each refusal response.
    Therefore, updating them for one rejected client does not affect lookup
    or authentication of other incoming connections.

  - Ignore the concern about using GFP_KERNEL in
    quic_packet_refuse_close_create_and_xmit(). Invalid Initial packets are
    deferred to the workqueue before this error-handling path is executed,
    so this function always runs in process context. Therefore, GFP_KERNEL
    is safe here.

  - Ignore the concern about using packet->saddr instead of packet->daddr
    as da in quic_packet_retry_create_and_xmit(). Although packet->saddr is
    named as the source address, in this context it contains the client's
    remote address because the packet was received from the client.
    Therefore, it is correct address to use when generating Retry token.

  - Ignore the concerns about uninitialized reads when setting the
    quichshdr bitfields. The fields form, fixed, type, reserved, and pnl
    together cover the entire 8-bit header byte, and all are explicitly
    assigned before the header is used. This is also the established
    pattern used throughout this file.

  - Ignore the concern about authenticating uninitialized tag memory.
    quic_crypto_get_retry_tag() excludes the tag space from the input
    copied from the skb and constructs the pseudo-packet in a
    zero-initialized buffer. The AEAD operation uses the pseudo-packet as
    associated data and generates the integrity tag separately, so the
    uninitialized tail of the skb is not read or authenticated.

  - Ignore the concern about tracking packets containing only
    non-ACK-eliciting frames in quic_packet_pack_frames(). packet->frames
    counts ACK-eliciting frames, so sent is allocated only when at least
    one such frame exists. Therefore, sent->frames cannot be zero in this
    path.

  - Ignore the concern about mapping 0-RTT packets to the Initial PN space
    in quic_packet_pack_frames(). QUIC_CRYPTO_APP is defined as 0 and
    QUIC_CRYPTO_INITIAL as 1; the modulo operation maps the 0-RTT and 1-RTT
    levels to the shared Application Data PN space, not Initial PN space.

  - Ignore the concern about high-order allocation failures in
    quic_packet_sent_alloc(). frames counts ACK-eliciting frames in
    outgoing packets built by the kernel, not frames supplied by the peer.
    The transmit path controls frame generation and typically includes only
    a small number of frames per packet. A user cannot inject thousands of
    tiny frames to trigger the large allocation.
---
 net/quic/crypto.h |  10 +
 net/quic/packet.c | 765 +++++++++++++++++++++++++++++++++++++++++++++-
 2 files changed, 768 insertions(+), 7 deletions(-)

diff --git a/net/quic/crypto.h b/net/quic/crypto.h
index 5bd82b826217..6f7b9b1fb820 100644
--- a/net/quic/crypto.h
+++ b/net/quic/crypto.h
@@ -75,6 +75,16 @@ static inline void quic_crypto_discard(struct quic_crypto *crypto)
 	crypto->send_ready = 0;
 }
 
+/* Check if the TX count is within a 1/4 margin of the cipher's confidentiality
+ * limit, to trigger a key update.
+ */
+static inline bool quic_crypto_near_txlimit(struct quic_crypto *crypto)
+{
+	u64 limit = crypto->cipher->txlimit;
+
+	return crypto->tx_count[crypto->key_phase] >= limit - limit / 4;
+}
+
 int quic_crypto_set_secret(struct quic_crypto *crypto,
 			   struct quic_crypto_secret *srt, u32 version);
 int quic_crypto_set_cipher(struct quic_crypto *crypto, u32 type);
diff --git a/net/quic/packet.c b/net/quic/packet.c
index 5f82b899c781..b9a553fa0af7 100644
--- a/net/quic/packet.c
+++ b/net/quic/packet.c
@@ -59,6 +59,26 @@ static u8 quic_packet_version_get_type(u32 version, u8 type)
 	}
 }
 
+/* Convert internal standard packet type to version-specific type. */
+static u8 quic_packet_version_put_type(u32 version, u8 type)
+{
+	if (version == QUIC_VERSION_V1)
+		return type;
+
+	switch (type) {
+	case QUIC_PACKET_INITIAL:
+		return QUIC_PACKET_INITIAL_V2;
+	case QUIC_PACKET_0RTT:
+		return QUIC_PACKET_0RTT_V2;
+	case QUIC_PACKET_HANDSHAKE:
+		return QUIC_PACKET_HANDSHAKE_V2;
+	case QUIC_PACKET_RETRY:
+		return QUIC_PACKET_RETRY_V2;
+	default:
+		return QUIC_PACKET_INVALID;
+	}
+}
+
 /* Extracts a QUIC Connection ID from a buffer in the long header packet. */
 static int quic_packet_get_connid(struct quic_conn_id *connid, u8 **pp,
 				  u32 *plen)
@@ -503,26 +523,288 @@ int quic_packet_rcv(struct sock *sk, struct sk_buff *skb, bool icmp)
 	return err;
 }
 
+/* rfc9000#section-17.2.5:
+ *
+ * Retry Packet {
+ *   Header Form (1) = 1,
+ *   Fixed Bit (1) = 1,
+ *   Long Packet Type (2) = 3,
+ *   Unused (4),
+ *   Version (32),
+ *   Destination Connection ID Length (8),
+ *   Destination Connection ID (0..160),
+ *   Source Connection ID Length (8),
+ *   Source Connection ID (0..160),
+ *   Retry Token (..),
+ *   Retry Integrity Tag (128),
+ * }
+ *
+ * A Retry packet uses a long packet header with a type value of 0x03. It
+ * carries an address validation token created by the server. It is used by a
+ * server that wishes to perform a retry.
+ */
 static int quic_packet_retry_create_and_xmit(struct sock *sk)
 {
-	return -EOPNOTSUPP;
+	struct quic_crypto *crypto = quic_crypto(sk, QUIC_CRYPTO_INITIAL);
+	u8 *p, buf[QUIC_FRAME_BUF_LARGE], tag[QUIC_TAG_LEN];
+	struct quic_packet *packet = quic_packet(sk);
+	union quic_addr *da = &packet->saddr;
+	struct quic_conn_id conn_id = {};
+	struct quichshdr *hdr;
+	struct sk_buff *skb;
+	u32 len, tlen, hlen;
+	struct flowi fl;
+	int err;
+
+	/* Clear routing cache and compute flow route. */
+	__sk_dst_reset(sk);
+	err = quic_flow_route(sk, da, &packet->daddr, &fl);
+	if (err < 0)
+		return err;
+
+	/* Write token flags into buffer: QUIC_TOKEN_FLAG_RETRY means retry
+	 * token.
+	 */
+	buf[0] = QUIC_TOKEN_FLAG_RETRY;
+	/* Generate retry token using client's address and DCID from client
+	 * initial packet.
+	 */
+	err = quic_crypto_generate_token(crypto, da, sizeof(*da), &packet->dcid,
+					 buf, &tlen);
+	if (err)
+		return err;
+
+	/* Generate new SCID for the Retry packet. */
+	quic_conn_id_generate(&conn_id);
+	/* Compute total packet length: header + token + integrity tag. */
+	len = QUIC_LONG_HLEN(&packet->scid, &conn_id) + tlen + QUIC_TAG_LEN;
+	hlen = quic_encap_len(da) + MAX_HEADER;
+	skb = alloc_skb(hlen + len, GFP_KERNEL);
+	if (!skb)
+		return -ENOMEM;
+	skb_reserve(skb, (int)(hlen + len));
+
+	/* Build Long Packet header. */
+	hdr = skb_push(skb, len);
+	hdr->form = QUIC_PACKET_FORM_LONG;
+	hdr->fixed = 1;
+	hdr->type = quic_packet_version_put_type(packet->version,
+						 QUIC_PACKET_RETRY);
+	hdr->reserved = 0;
+	hdr->pnl = 0;
+
+	/* Write the QUIC version. */
+	p = (u8 *)hdr + QUIC_HLEN;
+	p = quic_put_int(p, packet->version, QUIC_VERSION_LEN);
+	/* Write Destination Connection ID. */
+	p = quic_put_int(p, packet->scid.len, 1);
+	p = quic_put_data(p, packet->scid.data, packet->scid.len);
+	/* Write Source Connection ID. */
+	p = quic_put_int(p, conn_id.len, 1);
+	p = quic_put_data(p, conn_id.data, conn_id.len);
+	/* Write Retry Token. */
+	p = quic_put_data(p, buf, tlen);
+	/* Generate and write Retry Integrity Tag.*/
+	err = quic_crypto_get_retry_tag(crypto, skb, &packet->dcid,
+					packet->version, tag);
+	if (err) {
+		kfree_skb(skb);
+		return err;
+	}
+	quic_put_data(p, tag, QUIC_TAG_LEN);
+
+	/* Transmit the Retry packet. */
+	quic_lower_xmit(sk, skb, da, &fl);
+	return 0;
 }
 
+/* rfc9000#section-17.2.1:
+ *
+ * Version Negotiation Packet {
+ *   Header Form (1) = 1,
+ *   Unused (7),
+ *   Version (32) = 0,
+ *   Destination Connection ID Length (8),
+ *   Destination Connection ID (0..2040),
+ *   Source Connection ID Length (8),
+ *   Source Connection ID (0..2040),
+ *   Supported Version (32) ...,
+ * }
+ *
+ * A Version Negotiation packet is inherently not version specific. Upon
+ * receipt by a client, it will be identified as a Version Negotiation packet
+ * based on the Version field having a value of 0.
+ *
+ * The Version Negotiation packet is a response to a client packet that
+ * contains a version that is not supported by the server. It is only sent by
+ * servers.
+ */
 static int quic_packet_version_create_and_xmit(struct sock *sk, gfp_t gfp)
 {
-	return -EOPNOTSUPP;
+	struct quic_packet *packet = quic_packet(sk);
+	union quic_addr *da = &packet->saddr;
+	struct quichshdr *hdr;
+	struct sk_buff *skb;
+	u32 len, hlen, i;
+	struct flowi fl;
+	int err;
+	u8 *p;
+
+	/* Clear routing cache and compute flow route. */
+	__sk_dst_reset(sk);
+	err = quic_flow_route(sk, da, &packet->daddr, &fl);
+	if (err < 0)
+		return err;
+
+	/* Compute packet length: header + supported version list. */
+	len = QUIC_LONG_HLEN(&packet->dcid, &packet->scid) +
+	      QUIC_VERSION_LEN * QUIC_VERSION_NUM;
+	hlen = quic_encap_len(da) + MAX_HEADER;
+	skb = alloc_skb(hlen + len, gfp);
+	if (!skb)
+		return -ENOMEM;
+	skb_reserve(skb, (int)(hlen + len));
+
+	/* Build Long Packet header. */
+	hdr = skb_push(skb, len);
+	hdr->form = QUIC_PACKET_FORM_LONG;
+	hdr->fixed = 1;
+	hdr->type = 0;
+	hdr->reserved = 0;
+	hdr->pnl = 0;
+
+	/* Write zero version. */
+	p = (u8 *)hdr + QUIC_HLEN;
+	p = quic_put_int(p, 0, QUIC_VERSION_LEN);
+	/* Write Destination Connection ID. */
+	p = quic_put_int(p, packet->scid.len, 1);
+	p = quic_put_data(p, packet->scid.data, packet->scid.len);
+	/* Write Source Connection ID. */
+	p = quic_put_int(p, packet->dcid.len, 1);
+	p = quic_put_data(p, packet->dcid.data, packet->dcid.len);
+
+	/* Write Supported Versions. */
+	for (i = 0; i < QUIC_VERSION_NUM; i++)
+		p = quic_put_int(p, quic_versions[i][0], QUIC_VERSION_LEN);
+
+	/* Transmit the Version Negotiation packet. */
+	quic_lower_xmit(sk, skb, da, &fl);
+	return 0;
 }
 
+#define QUIC_STATELESS_RESET_DEF_LEN	64
+#define QUIC_STATELESS_RESET_MIN_LEN	(QUIC_HLEN + 5 + QUIC_CONN_ID_TOKEN_LEN)
+
+/* rfc9000#section-10.3:
+ *
+ * Stateless Reset {
+ *   Fixed Bits (2) = 1,
+ *   Unpredictable Bits (38..),
+ *   Stateless Reset Token (128),
+ * }
+ *
+ * A stateless reset is provided as an option of last resort for an endpoint
+ * that does not have access to the state of a connection. A crash or outage
+ * might result in peers continuing to send data to an endpoint that is unable
+ * to properly continue the connection. An endpoint MAY send a Stateless Reset
+ * in response to receiving a packet that it cannot associate with an active
+ * connection.
+ */
 static int quic_packet_stateless_reset_create_and_xmit(struct sock *sk, u32 len,
 						       gfp_t gfp)
 {
-	return -EOPNOTSUPP;
+	struct quic_crypto *crypto = quic_crypto(sk, QUIC_CRYPTO_INITIAL);
+	struct quic_packet *packet = quic_packet(sk);
+	u32 hlen, tlen = QUIC_CONN_ID_TOKEN_LEN;
+	union quic_addr *da = &packet->saddr;
+	u8 *p, token[QUIC_CONN_ID_TOKEN_LEN];
+	struct sk_buff *skb;
+	struct flowi fl;
+	int err;
+
+	/* rfc9000#section-10.3.3:
+	 *
+	 * An endpoint MUST ensure that every Stateless Reset that it sends is
+	 * smaller than the packet that triggered it, unless it maintains state
+	 * sufficient to prevent looping. In the event of a loop, this results
+	 * in packets eventually being too small to trigger a response.
+	 */
+	if (len <= QUIC_STATELESS_RESET_MIN_LEN)
+		return -EINVAL;
+	len = min_t(u32, QUIC_STATELESS_RESET_DEF_LEN, len - 1);
+
+	/* Clear routing cache and compute flow route. */
+	__sk_dst_reset(sk);
+	err = quic_flow_route(sk, da, &packet->daddr, &fl);
+	if (err < 0)
+		return err;
+
+	/* Generate stateless reset token from DCID in the packet received. */
+	err = quic_crypto_derive_secret(crypto, packet->dcid.data,
+					packet->dcid.len, "stateless_reset",
+					token, tlen);
+	if (err)
+		return err;
+
+	hlen = quic_encap_len(da) + MAX_HEADER;
+	skb = alloc_skb(hlen + len, gfp);
+	if (!skb)
+		return -ENOMEM;
+	skb_reserve(skb, (int)(hlen + len));
+
+	p = skb_push(skb, len);
+	/* Write Unpredictable Bits. */
+	get_random_bytes(p, len);
+
+	/* Build Short Packet header. */
+	quic_hdr(skb)->form = QUIC_PACKET_FORM_SHORT;
+	quic_hdr(skb)->fixed = 1;
+
+	/* Write end of packet with stateless reset token. */
+	p += (len - QUIC_CONN_ID_TOKEN_LEN);
+	quic_put_data(p, token, QUIC_CONN_ID_TOKEN_LEN);
+
+	/* Transmit the Stateless Reset packet. */
+	quic_lower_xmit(sk, skb, da, &fl);
+	return 0;
 }
 
+/* Generate and send a CONNECTION_CLOSE frame on a listening socket in response
+ * to invalid client Initial packets. No accept socket exists yet to handle it.
+ */
 static int quic_packet_refuse_close_create_and_xmit(struct sock *sk,
 						    u32 errcode)
 {
-	return -EOPNOTSUPP;
+	struct quic_crypto *crypto = quic_crypto(sk, QUIC_CRYPTO_INITIAL);
+	struct quic_path_group *paths = quic_paths(sk);
+	struct quic_packet *packet = quic_packet(sk);
+	u8 level = QUIC_CRYPTO_INITIAL;
+	struct quic_conn_id *active;
+	int err;
+
+	/* Set our DCID = client's SCID, and our SCID = client's DCID. */
+	active = quic_conn_id_active(quic_dest(sk));
+	quic_conn_id_update(active, packet->scid.data, packet->scid.len);
+	active = quic_conn_id_active(quic_source(sk));
+	quic_conn_id_update(active, packet->dcid.data, packet->dcid.len);
+	/* Use path[1] for sending; path[0] remains for listening only. */
+	quic_path_set_saddr(paths, 1, &packet->daddr);
+	quic_path_set_daddr(paths, 1, &packet->saddr);
+	/* Clear routing cache: path[1] is reused for every refusal, so
+	 * quic_packet_config() will not do it.
+	 */
+	__sk_dst_reset(sk);
+
+	/* Install Initial keys for encryption with the client's version. */
+	err = quic_crypto_initial_keys_install(crypto, active, packet->version,
+					       true);
+	if (err)
+		return err;
+	/* Set errcode used in CLOSE frame and Transmit it at Initial level. */
+	quic_outq(sk)->close_errcode = errcode;
+	quic_outq_transmit_frame(sk, QUIC_FRAME_CONNECTION_CLOSE, &level, 1,
+				 false, GFP_KERNEL);
+	return 0;
 }
 
 /* Process an incoming packet on a listening QUIC socket.
@@ -769,6 +1051,22 @@ static int quic_packet_listen_process(struct sock *sk, struct sk_buff *skb,
 	return 0;
 }
 
+static void quic_packet_local_close(struct sock *sk, u32 errcode, gfp_t gfp)
+{
+	struct quic_outqueue *outq = quic_outq(sk);
+	struct quic_connection_close c = {};
+
+	c.errcode = errcode;
+	outq->close_errcode = errcode;
+	outq->close_frame = 0;
+	kfree(outq->close_phrase);
+	outq->close_phrase = NULL;
+
+	quic_inq_event_recv(sk, QUIC_EVENT_CONNECTION_CLOSE, &c, sizeof(c),
+			    gfp);
+	quic_set_state(sk, QUIC_SS_CLOSED);
+}
+
 static int quic_packet_handshake_process(struct sock *sk, struct sk_buff *skb,
 					 gfp_t gfp)
 {
@@ -799,6 +1097,35 @@ int quic_packet_process(struct sock *sk, struct sk_buff *skb, gfp_t gfp)
 	return quic_packet_app_process(sk, skb, gfp);
 }
 
+/* Update the keys before the confidentiality limit. Runs in process context
+ * from the workqueue because setkey may sleep.
+ */
+static void quic_packet_key_update(struct sock *sk)
+{
+	struct quic_crypto *crypto = quic_crypto(sk, QUIC_CRYPTO_APP);
+	u8 phase = crypto->key_phase;
+
+	/* rfc9001#section-6.1: no key update before handshake confirmation. */
+	if (!quic_is_confirmed(sk))
+		return;
+	if (likely(!quic_crypto_near_txlimit(crypto)))
+		return;
+	/* Cannot re-install key while async crypto is in progress. */
+	if (atomic_read(&crypto->async_pending[!phase]))
+		return;
+	if (quic_crypto_key_update(crypto))
+		return;
+
+	phase = !phase;
+	crypto->key_pending = 1;
+	crypto->key_derived = 0;
+	crypto->key_phase = phase;
+
+	/* Notify application of the stack-initiated key phase change. */
+	quic_inq_event_recv(sk, QUIC_EVENT_KEY_UPDATE, &phase, sizeof(phase),
+			    GFP_KERNEL);
+}
+
 /* Work function to process packets in the deferred list. */
 static void quic_packet_deferred_work(struct work_struct *work)
 {
@@ -811,6 +1138,8 @@ static void quic_packet_deferred_work(struct work_struct *work)
 	head = &quic_packet(sk)->deferred_list;
 	while ((skb = __skb_dequeue(head)) != NULL)
 		quic_packet_process(sk, skb, GFP_KERNEL);
+
+	quic_packet_key_update(sk);
 	release_sock(sk);
 	sock_put(sk);
 }
@@ -819,19 +1148,419 @@ static void quic_packet_deferred_work(struct work_struct *work)
 #define QUIC_PACKET_NUMBER_LEN	QUIC_PN_MAX_LEN
 #define QUIC_PACKET_LENGTH_LEN	4
 
+#define QUIC_MAX_ECN_PROBES	3
+
+static void quic_packet_pack_frames(struct sock *sk, struct sk_buff *skb,
+				    struct quic_packet_sent *sent, u16 off)
+{
+	struct quic_path_group *paths = quic_paths(sk);
+	struct quic_packet *packet = quic_packet(sk);
+	struct quic_outqueue *outq = quic_outq(sk);
+	struct quic_skb_cb *cb = QUIC_SKB_CB(skb);
+	struct quic_frame *frame, *next;
+	u64 now = quic_ktime_get_us();
+	struct quic_frame_frag *frag;
+	struct quic_pnspace *space;
+	u8 *p = skb->data + off;
+	s64 number;
+
+	space = quic_pnspace(sk, packet->level);
+	number = space->next_pn++;
+
+	/* Store packet metadata in skb CB for later use (e.g., encryption). */
+	cb->number_len = QUIC_PACKET_NUMBER_LEN;
+	cb->number_offset = off;
+	cb->number = number;
+	cb->level = packet->level;
+	cb->path = packet->path;
+
+	p = quic_put_int(p, number, cb->number_len); /* Write packet number. */
+
+	list_for_each_entry_safe(frame, next, &packet->frame_list, list) {
+		list_del(&frame->list);
+		/* Write main frame data and appended fragments. */
+		p = quic_put_data(p, frame->data, frame->dlen);
+		for (frag = frame->flist; frag; frag = frag->next)
+			p = quic_put_data(p, frag->data, frag->dlen);
+		pr_debug("%s: num=%llu type=%u len=%u frame_len=%u level=%u\n",
+			 __func__, number, frame->type, skb->len, frame->len,
+			 packet->level);
+		if (!quic_frame_ack_eliciting(frame->type)) {
+			/* CONNECTION_CLOSE must be encrypted synchronously. */
+			if (quic_frame_close(frame->type))
+				cb->sync = 1;
+			/* Skip non-ACK-eliciting frames for tracking. */
+			quic_frame_put(frame);
+			continue;
+		}
+		if (frame->number < 0) {
+			/* First time sending: record packet number and adjust
+			 * unsent byte count.
+			 */
+			frame->number = number;
+			outq->unsent_bytes -= frame->bytes;
+		}
+		/* Move frame to transmitted queue. */
+		quic_outq_transmitted_tail(sk, frame);
+		/* Hold frame in sent packet record. */
+		sent->frame_array[sent->frames++] = quic_frame_get(frame);
+	}
+
+	if (packet->padding) /* Pack the padding frame if any. */
+		memset(p, 0, packet->padding);
+
+	/* Track bytes sent before address validation to respect amplification
+	 * limits for server.
+	 */
+	if (quic_is_serv(sk) && !paths->validated)
+		paths->ampl_sndlen += packet->len;
+
+	if (!sent) /* Packet doesn't need ACK/loss tracking. */
+		return;
+
+	/* Update the last sent timestamp if this packet is ACK-eliciting.
+	 * This is important for loss detection and PTO (Probe Timeout) logic.
+	 */
+	space->last_sent_time = now;
+
+	/* rfc9000#section-13.4.2:
+	 *
+	 * To perform ECN validation for a new path:
+	 *
+	 * The endpoint sets an ECT(0) codepoint in the IP header of early
+	 * outgoing packets sent on a new path to the peer.
+	 */
+	if (packet->level == QUIC_CRYPTO_APP &&
+	    paths->ecn_probes < QUIC_MAX_ECN_PROBES &&
+	    quic_path_alt_state(paths, QUIC_PATH_ALT_NONE)) {
+		paths->ecn_probes++;
+		cb->ecn = INET_ECN_ECT_0;
+		sent->ecn = INET_ECN_ECT_0;
+	}
+	/* Fill metadata for this sent packet.  Convert CRYPTO level to PN
+	 * space level since 0-RTT and 1-RTT share PN space.
+	 */
+	sent->number = number;
+	sent->sent_time = now;
+	sent->len = packet->len;
+	sent->level = (packet->level % QUIC_CRYPTO_EARLY);
+
+	space->inflight += sent->len;
+	outq->inflight += sent->len;
+	/* Append packet to sent list for loss and ACK tracking. */
+	quic_outq_packet_sent_tail(sk, sent);
+
+	/* Call cong.on_packet_sent() where it does pacing time update. */
+	quic_cong_on_packet_sent(quic_cong(sk), sent->sent_time, sent->len,
+				 number);
+	/* Refresh loss detection timer after sending data. */
+	quic_outq_update_loss_timer(sk);
+}
+
+static struct quic_packet_sent *quic_packet_sent_alloc(u16 frames, gfp_t gfp)
+{
+	u32 len = frames * sizeof(struct quic_frame *);
+	struct quic_packet_sent *sent;
+
+	sent = kmalloc(sizeof(*sent) + len, gfp | __GFP_ACCOUNT);
+	if (sent) {
+		sent->frames = 0;
+		sent->gap = 0;
+		sent->ecn = 0;
+	}
+
+	return sent;
+}
+
+/* rfc9000#section-17.2.2:
+ *
+ * Initial Packet {
+ *   Header Form (1) = 1,
+ *   Fixed Bit (1) = 1,
+ *   Long Packet Type (2) = 0,
+ *   Reserved Bits (2),
+ *   Packet Number Length (2),
+ *   Version (32),
+ *   Destination Connection ID Length (8),
+ *   Destination Connection ID (0..160),
+ *   Source Connection ID Length (8),
+ *   Source Connection ID (0..160),
+ *   Token Length (i),
+ *   Token (..),
+ *   Length (i),
+ *   Packet Number (8..32),
+ *   Packet Payload (8..),
+ * }
+ *
+ * An Initial packet uses long headers with a type value of 0x00. It carries
+ * the first CRYPTO frames sent by the client and server to perform key
+ * exchange, and it carries ACK frames in either direction.
+ *
+ * rfc9000#section-17.2.4:
+ *
+ * Handshake Packet {
+ *   Header Form (1) = 1,
+ *   Fixed Bit (1) = 1,
+ *   Long Packet Type (2) = 2,
+ *   Reserved Bits (2),
+ *   Packet Number Length (2),
+ *   Version (32),
+ *   Destination Connection ID Length (8),
+ *   Destination Connection ID (0..160),
+ *   Source Connection ID Length (8),
+ *   Source Connection ID (0..160),
+ *   Length (i),
+ *   Packet Number (8..32),
+ *   Packet Payload (8..),
+ * }
+ *
+ * A Handshake packet uses long headers with a type value of 0x02, followed by
+ * the Length and Packet Number fields. The first byte contains the Reserved
+ * and Packet Number Length bits. It is used to carry cryptographic handshake
+ * messages and acknowledgments from the server and client.
+ *
+ * rfc9000#section-17.2.3:
+ *
+ * 0-RTT Packet {
+ *   Header Form (1) = 1,
+ *   Fixed Bit (1) = 1,
+ *   Long Packet Type (2) = 1,
+ *   Reserved Bits (2),
+ *   Packet Number Length (2),
+ *   Version (32),
+ *   Destination Connection ID Length (8),
+ *   Destination Connection ID (0..160),
+ *   Source Connection ID Length (8),
+ *   Source Connection ID (0..160),
+ *   Length (i),
+ *   Packet Number (8..32),
+ *   Packet Payload (8..),
+ * }
+ *
+ * A 0-RTT packet uses long headers with a type value of 0x01, followed by the
+ * Length and Packet Number fields. The first byte contains the Reserved and
+ * Packet Number Length bits. A 0-RTT packet is used to carry "early" data from
+ * the client to the server as part of the first flight, prior to handshake
+ * completion.
+ */
 static struct sk_buff *quic_packet_handshake_create(struct sock *sk, gfp_t gfp)
 {
-	return NULL;
+	struct quic_conn_id_set *source = quic_source(sk);
+	struct quic_conn_id_set *dest = quic_dest(sk);
+	struct quic_packet *packet = quic_packet(sk);
+	u8 type, fixed = 1, level = packet->level;
+	struct quic_packet_sent *sent = NULL;
+	struct quic_conn_id *active;
+	struct quichshdr *hdr;
+	struct sk_buff *skb;
+	u32 len, hlen;
+	u16 off;
+	u8 *p;
+
+	/* Determine packet type based on encryption level. */
+	type = QUIC_PACKET_INITIAL;
+	if (level == QUIC_CRYPTO_HANDSHAKE) {
+		type = QUIC_PACKET_HANDSHAKE;
+		fixed = !quic_outq(sk)->grease_quic_bit;
+	} else if (level == QUIC_CRYPTO_EARLY) {
+		type = QUIC_PACKET_0RTT;
+	}
+
+	if (packet->frames || !quic_is_serv(sk)) {
+		/* rfc9000#section-14.1:
+		 *
+		 * A client MUST expand the payload of all UDP datagrams
+		 * carrying Initial packets to at least the smallest allowed
+		 * maximum datagram size of 1200 bytes by adding PADDING frames
+		 * to the Initial packet or by coalescing the Initial packet.
+		 * Similarly, a server MUST expand the payload of all UDP
+		 * datagrams carrying ack-eliciting Initial packets to at least
+		 * the smallest allowed maximum datagram size of 1200 bytes.
+		 */
+		if (level == QUIC_CRYPTO_INITIAL) {
+			len = QUIC_MIN_UDP_PAYLOAD;
+			if (packet->len < len) {
+				packet->padding += (len - packet->len);
+				packet->len = len;
+			}
+		}
+	}
+	len = packet->len - quic_packet_taglen(packet);
+	if (packet->frames) {
+		/* If there are ack-eliciting frames, create packet_sent for
+		 * acknowledge and loss detection.
+		 */
+		sent = quic_packet_sent_alloc(packet->frames, gfp);
+		if (!sent) { /* Move pending frames back to the outqueue. */
+			pr_debug("%s: failed, frames: %d\n", __func__,
+				 packet->frames);
+			quic_outq_retransmit_list(sk, &packet->frame_list);
+			return NULL;
+		}
+	}
+
+	/* Allocate skb with space for header + payload + AEAD taglen of Long
+	 * Packet.
+	 */
+	hlen = packet->hlen + MAX_HEADER;
+	skb = alloc_skb(hlen + packet->len, gfp);
+	if (!skb) {
+		kfree(sent);
+		quic_outq_retransmit_list(sk, &packet->frame_list);
+		return NULL;
+	}
+	skb->ignore_df = packet->ipfragok;
+	skb_reserve(skb, (int)(hlen + len));
+
+	/* Build Long Packet header. */
+	hdr = skb_push(skb, len);
+	hdr->form = QUIC_PACKET_FORM_LONG;
+	hdr->fixed = fixed;
+	hdr->type = quic_packet_version_put_type(packet->version, type);
+	hdr->reserved = 0;
+	hdr->pnl = QUIC_PACKET_NUMBER_LEN - 1;
+
+	/* Write the QUIC version. */
+	p = (u8 *)hdr + QUIC_HLEN;
+	p = quic_put_int(p, packet->version, QUIC_VERSION_LEN);
+
+	/* Write Destination Connection ID. */
+	active = quic_conn_id_active(dest);
+	p = quic_put_int(p, active->len, 1);
+	p = quic_put_data(p, active->data, active->len);
+
+	/* Write Source Connection ID. */
+	active = quic_conn_id_active(source);
+	p = quic_put_int(p, active->len, 1);
+	p = quic_put_data(p, active->data, active->len);
+
+	/* Write Token if needed. */
+	if (level == QUIC_CRYPTO_INITIAL) { /* Only Initial carries tokens. */
+		hlen = quic_token(sk)->len;
+		p = quic_put_var(p, hlen);
+		p = quic_put_data(p, quic_token(sk)->data, hlen);
+	}
+
+	/* Write Length. */
+	off = (u16)(p + QUIC_PACKET_LENGTH_LEN - skb->data);
+	p = quic_put_varint(p, packet->len - off, QUIC_PACKET_LENGTH_LEN);
+
+	/* Pack Packet Number and actual frames starting at offset 'off'. */
+	quic_packet_pack_frames(sk, skb, sent, off);
+	return skb;
 }
 
+/* Ensures the packet number is within the valid range. */
 static int quic_packet_number_check(struct sock *sk, gfp_t gfp)
 {
-	return 0;
+	struct quic_packet *packet = quic_packet(sk);
+	struct quic_pnspace *space;
+
+	/* Check if the next packet number is within the allowed range. */
+	space = quic_pnspace(sk, packet->level);
+	if (space->next_pn + 1 <= QUIC_PN_MAX)
+		return 0;
+
+	/* Move pending frames back to the outqueue. */
+	quic_outq_retransmit_list(sk, &packet->frame_list);
+
+	/* rfc9000#section-12.3:
+	 *
+	 * If the packet number for sending reaches 2^62-1, the sender MUST
+	 * close the connection without sending a CONNECTION_CLOSE frame or any
+	 * further packets.
+	 */
+	if (!quic_is_closed(sk))
+		quic_packet_local_close(sk, QUIC_TRANSPORT_ERROR_INTERNAL, gfp);
+	return -EPIPE;
 }
 
+/* rfc9000#section-17.3.1:
+ *
+ * 1-RTT Packet {
+ *   Header Form (1) = 0,
+ *   Fixed Bit (1) = 1,
+ *   Spin Bit (1),
+ *   Reserved Bits (2),
+ *   Key Phase (1),
+ *   Packet Number Length (2),
+ *   Destination Connection ID (0..160),
+ *   Packet Number (8..32),
+ *   Packet Payload (8..),
+ * }
+ *
+ * A 1-RTT packet uses a short packet header. It is used after the version and
+ * 1-RTT keys are negotiated.
+ */
 static struct sk_buff *quic_packet_app_create(struct sock *sk, gfp_t gfp)
 {
-	return NULL;
+	struct quic_conn_id_set *id_set = quic_dest(sk);
+	struct quic_packet *packet = quic_packet(sk);
+	struct quic_packet_sent *sent = NULL;
+	struct quic_conn_id *active;
+	struct sk_buff *skb;
+	struct quichdr *hdr;
+	u32 len, hlen;
+	u16 off;
+
+	if (packet->frames) {
+		if (packet->path_validating) {
+			/* rfc9000#section-8.2:
+			 *
+			 * An endpoint MUST expand datagrams that contain a
+			 * PATH_CHALLENGE/PATH_RESPONSE frame to at least the
+			 * smallest allowed maximum datagram size of 1200
+			 * bytes.
+			 */
+			len = QUIC_MIN_UDP_PAYLOAD;
+			if (packet->len < len) {
+				packet->padding += (len - packet->len);
+				packet->len = len;
+			}
+		}
+		/* If there are ack-eliciting frames, create packet_sent for
+		 * acknowledge and loss detection.
+		 */
+		sent = quic_packet_sent_alloc(packet->frames, gfp);
+		if (!sent) { /* Move pending frames back to the outqueue. */
+			pr_debug("%s: failed, frames: %d\n", __func__,
+				 packet->frames);
+			quic_outq_retransmit_list(sk, &packet->frame_list);
+			return NULL;
+		}
+	}
+
+	/* Allocate skb with space for header + payload + AEAD taglen of Short
+	 * Packet.
+	 */
+	len = packet->len - quic_packet_taglen(packet);
+	hlen = packet->hlen + MAX_HEADER;
+	skb = alloc_skb(hlen + packet->len, gfp);
+	if (!skb) { /* Move pending frames back to the outqueue. */
+		kfree(sent);
+		quic_outq_retransmit_list(sk, &packet->frame_list);
+		return NULL;
+	}
+	skb->ignore_df = packet->ipfragok;
+	skb_reserve(skb, (int)(hlen + len));
+
+	/* Build Short Packet header. */
+	hdr = skb_push(skb, len);
+	hdr->form = QUIC_PACKET_FORM_SHORT;
+	hdr->fixed = !quic_outq(sk)->grease_quic_bit;
+	hdr->spin = 0;
+	hdr->reserved = 0;
+	hdr->key = 0;
+	hdr->pnl = QUIC_PACKET_NUMBER_LEN - 1;
+
+	/* Choose the active destination connection ID based on path. */
+	active = quic_conn_id_choose(id_set, packet->path);
+	quic_put_data((u8 *)hdr + QUIC_HLEN, active->data, active->len);
+	off = (u16)(active->len + sizeof(struct quichdr));
+
+	/* Pack Packet Number and actual frames starting at offset 'off'. */
+	quic_packet_pack_frames(sk, skb, sent, off);
+	return skb;
 }
 
 /* Update the MSS and inform congestion control. */
@@ -1032,6 +1761,20 @@ static int quic_packet_bundle(struct sock *sk, struct sk_buff *skb)
 	goto out;
 }
 
+/* rfc9001#section-6.6: near the confidentiality limit, so defer the key update
+ * to the workqueue, as the TX path may be atomic but setkey can sleep.
+ */
+static void quic_packet_key_update_schedule(struct sock *sk)
+{
+	struct quic_crypto *crypto = quic_crypto(sk, QUIC_CRYPTO_APP);
+
+	if (likely(!quic_crypto_near_txlimit(crypto)))
+		return;
+	sock_hold(sk);
+	if (!queue_work(quic_wq, quic_work(sk)))
+		sock_put(sk);
+}
+
 /* Transmit a QUIC packet, possibly encrypting and bundling it. */
 static int quic_packet_xmit(struct sock *sk, struct sk_buff *skb, gfp_t gfp)
 {
@@ -1049,9 +1792,17 @@ static int quic_packet_xmit(struct sock *sk, struct sk_buff *skb, gfp_t gfp)
 	if (!quic_packet_taglen(packet))
 		goto xmit;
 
+	if (packet->level == QUIC_CRYPTO_APP && !cb->resume)
+		quic_packet_key_update_schedule(sk);
+
 	cb->crypto_done = quic_packet_encrypt_done;
 	err = quic_crypto_encrypt(quic_crypto(sk, packet->level), skb, gfp);
 	if (err) {
+		if (err == -EKEYEXPIRED && !quic_is_closed(sk)) {
+			u32 errcode = QUIC_TRANSPORT_ERROR_AEAD_LIMIT_REACHED;
+
+			quic_packet_local_close(sk, errcode, gfp);
+		}
 		if (err != -EINPROGRESS) {
 			QUIC_INC_STATS(net, QUIC_MIB_PKT_ENCDROP);
 			kfree_skb(skb);
-- 
2.47.1

