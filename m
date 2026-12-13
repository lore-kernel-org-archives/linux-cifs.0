Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797120366;
	b=NJiIBuM3ont8y8fjdkBdSVrOWuQ4uW4Sobq7PsVNDm2yGPreAeHlFXs1Lxi4h7b3Jc1G
	 fGgd8CwpwoKkI/3KrhNw8RUNBojdczsQy8gCiYyk10ktyqAPFzTh+n1jMxrZtdiQJ7//a
	 imcX2XGJDoiS5zgS49WT3HSsSMPIxjEoX3TBBGxG0OU6DBqjebptnA6QTKfLryCWOE8DQ
	 pU6HhQzc+x68ANnncoSnTaXtKkzhm3L38269G6v+cQZvqjj3ZtFYKgrtdeQ7xtaA8CI8H
	 jZ+yDP9jISNKsaEUgb3dNd8g2WaSlSqWgVMsk3sKhEBPh7jvTQRRMUv1fj4ZX/PumOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797120366;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QjFQzm72ig2RIxHCiMLZED1HBRg3pTORfmNJGFQ79SM=;
	b=CXLq2h+VDXtkIU9qc9SYwdfTVyOJ7V8mp+lg/VCrR003nQauMCwmZsF9G06RG0npD34r
	 Ppje4NdmM4Ksm1QUATedeil5RlNnXqja3XhxS6OezCl/zYPO0xdfUmzps5AO7FDjO1Lxr
	 k16+lk2Ltbw+FztZbqElFDV3buUfPYJkmfhzqajYhwQ9CFfYmT3cOgRThiPcC2C68GRVj
	 i/Lvz4zrE1jsOq4KyttMFwvAPBP5d4ichrA6s3Gj8v2OQcvIHu5vCaOYhYmAk0E0l5Wxt
	 /a2PWiNj3Jtn9Sd1jExtrZKT6J9ahz7pTu5YtVIbLhqI4sUtKEhPbWjjFbMP3mdrScw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="zpIi/dz9";
	arc=none smtp.remote-ip=209.85.222.180
Received: from mail-qk1-f180.google.com (mail-qk1-f180.google.com [209.85.222.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 754B1606A334
	for <linux-cifs@vger.kernel.org>; Sun, 13 Dec 2026 00:06:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 754B1606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zpIi/dz9
Received: by mail-qk1-f180.google.com with SMTP id af79cd13be357-94a7cf5badbso276457785a.1
        for <linux-cifs@vger.kernel.org>; Sat, 12 Dec 2026 16:06:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797120364; x=1797725164; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QjFQzm72ig2RIxHCiMLZED1HBRg3pTORfmNJGFQ79SM=;
        b=zpIi/dz9E1Qp/eWTneHZ8H0EmDyJqQJqC4kp5CP2aSgR7cIpP49vU+QINfVJWQWET9
         3xAEkN5q+D6SvhclL9Q5mumndenN15U5Wg+gUfFCz0Ts/Hj6MVV66n7eAAAAU/gS2q6S
         IAbdodILHMHWE1Bx8LwVwXPxa+OnoXpwHkzwBPGXSR+r29iURkrvgWGEiOBMxfZdOluA
         qmg+MAc6lExLOsWWYIoyA/YBwpXK2d55XyuIvEY8VFxnisOjye9h493Q1d8g23GFnElj
         +f7nFBkIEYOfLyote7G5mbr0xXo2BOW3JD+bGjjWx/jIK62euOHoevhpt9ZNPSkpMVNQ
         wFww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797120364; x=1797725164;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QjFQzm72ig2RIxHCiMLZED1HBRg3pTORfmNJGFQ79SM=;
        b=Pv2nK0LYQKcehv39lahjZRMNS68TBVeXBPGsRBR6yPphIMug+IJl0HTMrND/MyONaA
         8BYXqzAuLGF8tAoJB/Jbvw7nmRfP9CX1BPvI+hlY6qSbddmq6pMwEu6Ai3WNbknRMDFn
         dd2GnyADobYzkfK8H74xYykriEk1Em8BKDPWWvIZYp40rx5J8pkZa8GTJutm8CZSiMXP
         MnEwSC41AjkwNuOcR+/eov7X7EyfX6q2/IvjBEAOvi9RExXRBrrdrDTSvv0UP/95wdPc
         INjeRR2s8KW0qWz5XwGTVjrXrt09htXLu+cjR8DmYl9jEGVfF97IkKct4pxtAxbKToRR
         7RBw==
X-Forwarded-Encrypted: i=1; AL+hErHSSAVAd3MbgxKdi29rEm6549PQ4TJ9xN4r8gMCX3gY57yIMo/N/7jcXjgy9BUdZVJfvQpZo16l9ME+@vger.kernel.org
X-Gm-Message-State: APuU4Z/N7KmSiSa4O6+AQ+UXCzIvOAXgIc42TjuQ1RlY/I/5jgaXhjWw
	Gk/8v+ob4KoVJYptxLu0ATjeZlaZC4VpyZKnoNYA2eC3PyFWruzDdDHE
X-Gm-Gg: AZFdTZfVDld5RzOcRu829NVr4TG3pVPfNgyEuCiOy5wi5edQOKMZVUVRtD6irqn2idv
	Aa4j2TmtLsnK5tbcXrsbGkweZBlR/cKU5jTkxH4An5ttnIIJmeTIvESYfb/vFbJKEdMNs+gzXl5
	tzBfxy/xmSW+yV2zKqicfZeUoSdFDyse9I2c/al6aL8Hm472PL2TloqwVQ47SmI5OEGihEpHr8t
	+xKS1tsN07ZR2ic0d6q1gGI1YrL6nurKAs68a/Q+CFWB81EFnSbDNXidnFm+zp0Zk26E7DdQbF0
	9NgvmMtqYTome14su1bi1EFJb0PjLlyL6xV1iYUP/pWF3sfDMIW/f+E3Rczug47abCr0BsQ9rG8
	mvRp6xTuhpubWta50WfsPGc/C7Mkv58qeioHFR0WlY3BkbYexf2Qc5lJwg3YFsTz/gh2K8RZk4G
	IvSWbbz1bVtOoZ/5fCtsV/3Htj+f2zBYGOgfTg18a9a2hkpvRIG7guqGqC5i8o1ertEe4j3bR2c
	B/Nac/6XZ8WSdFbprYGCcS1Qnw6rfmwYlkeffQk4NrREzetxUCP5I3KNmnCRS9QFP9Y/eEPPT96
	b60ky6tcAsQk6IG+B6jNswRkMiKr0uRGQeJlXmqhfhzw3/rUq78yPb707I2SwUYDsXI2TusSZUO
	9zqOkk3lSUldjwdlNbcFdkSxTR+DMfIGGR2meubKi7kUYv28Grr8DiHt2NSkp74e9kptxM0JP
X-Received: by 2002:a05:620a:1a18:b0:93e:618f:8127 with SMTP id af79cd13be357-94af85aff05mr601589685a.8.1797120364333;
        Sat, 12 Dec 2026 16:06:04 -0800 (PST)
Received: from wsfd-netdev58.anl.eng.rdu2.dc.redhat.com ([66.187.232.140])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94c27323300sm19211685a.23.2026.12.12.16.06.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 16:06:03 -0800 (PST)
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
Subject: [PATCH net-next 12/15] quic: support socket options related to settings prior to handshake
Date: Sat, 12 Dec 2026 19:03:57 -0500
Message-ID: <aa01e235a4b3af32d6c34cf9492e277dc5b878e6.1797120240.git.lucien.xin@gmail.com>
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
Content-Transfer-Encoding: 8bit

This patch implements socket options used to configure QUIC before the
handshake begins, including TRANSPORT_PARAM, CONFIG and ALPN, TOKEN,
SESSION_TICKET.

1. QUIC_SOCKOPT_TRANSPORT_PARAM

This option is used to configure QUIC transport parameters.

The optval type is

  struct quic_transport_param {
    uint8_t  remote;
    uint8_t  disable_active_migration;         /* 0 by default */
    uint8_t  grease_quic_bit;                  /* 0 */
    uint8_t  stateless_reset;                  /* 0 */
    uint8_t  disable_1rtt_encryption;          /* 0 */
    uint8_t  disable_compatible_version;       /* 0 */
    uint8_t  active_connection_id_limit;       /* 7 */
    uint8_t  ack_delay_exponent;               /* 3 */
    uint16_t max_datagram_frame_size;          /* 0 */
    uint16_t max_udp_payload_size;             /* 65527 */
    uint32_t max_idle_timeout;                 /* 30000000 us */
    uint32_t max_ack_delay;                    /* 25000 */
    uint16_t max_streams_bidi;                 /* 100 */
    uint16_t max_streams_uni;                  /* 100 */
    uint64_t max_data;                         /* 65535 * 32 */
    uint64_t max_stream_data_bidi_local;       /* 65535 * 16 */
    uint64_t max_stream_data_bidi_remote;      /* 65535 * 16 */
    uint64_t max_stream_data_uni;              /* 65535 * 16 */
  };

These parameters and described in [RFC9000] and their default values are
specified in the struct code.

The remote member allows users to set remote transport parameters. When
used in conjunction with session resumption ticket, it enables the
configuration of remote transport parameters from the previous connection.
This configuration is crucial for sending 0-RTT data efficiently.

2. QUIC_SOCKOPT_CONFIG

This option is used to configure various settings for QUIC connection,
and also includes some handshake-specific options for kernel consumers.

The optval type is

  struct quic_config {
    uint32_t    version;
    uint32_t    plpmtud_probe_interval;
    uint32_t    initial_smoothed_rtt;
    uint32_t    payload_cipher_type;
    uint8_t     congestion_control_algo;
    uint8_t     validate_peer_address;
    uint8_t     stream_data_nodelay;
    uint8_t     receive_session_ticket;
    uint8_t     certificate_request;
    uint8_t     reserved[3];
    uint32_t    keepalive_probe_interval;
  };

  version:

    QUIC version, options include:

      QUIC_VERSION_V1 (by default)
      QUIC_VERSION_V2

  plpmtud_probe_interval (in usec):

    The probe interval of Packetization Layer Path MTU Discovery,
    options include:

      0: disabled (by default)
      !0: at least QUIC_MIN_PROBE_TIMEOUT (5000000)

  initial_smoothed_rtt (in usec):

    The initial smoothed rtt, options include:

      333000 (by default)
      at least QUIC_RTT_MIN (1000)
      less than QUIC_RTT_MAX (6000000)

  congestion_control_algo:

    Congestion control algorithm, options MAY include:

      NEW_RENO (by default)
      CUBIC (not yet supported)
      BBR (not yet supported)

  validate_peer_address:

    This option is Server-side only, and if it is enabled, server will
    send a retry packet to client upon receiving the first handshake
    request. This serves to validate client's IP address, ensuring it
    is legitimate and reachable before proceeding with the rest of the
    handshake.

      0: disabled (by default)
      !0: enabled

  payload_cipher_type:

    This option is for kernel consumers only, allowing them to inform
    userspace handshake of the preferred cipher type, options include:

      0: any type (by default)
      AES_GCM_128
      AES_GCM_256
      AES_CCM_128
      CHACHA20_POLY1305

  receive_session_ticket (in sec):

    This option is for Client-side kernel consumers only, enabling
    userspace handshake to receive session ticket, either via event
    NEW_SESSION_TICKET Section 5.1.8 or the socket option SESSION_TICKET
    Section 6.1.8 and then set back to kernel via the socket option
    SESSION_TICKET.

      0: disabled (by default)
      !0: maximum time (in sec) to wait

  certificate_request:

    This option is Server-side kernel consumers only, instructing
    userspace handshake whether to request a certificate from client,
    options include:

      0: IGNORE (by default)
      1: REQUEST
      2: REQUIRE

  stream_data_nodelay:

    This option is to disable the Nagle algorithm, options include:

      0: Enable the Nagle algorithm (by default)
      !0: disable the Nagle algorithm

  keepalive_probe_interval (in usec):

    The probe interval of keepalive, options include:

      0: disabled (by default)
      !0: at least QUIC_MIN_PATH_TIMEOUT (1500000)

3. QUIC_SOCKOPT_ALPN

This option is used to manage alpns for matching during QUIC connection
setup.

On listening sockets:

  It enables ALPN-based routing, this feature directs incoming requests
  to the appropriate application based on ALPNs. The ALPNs MUST be set
  on the socket before calling listen() to enable this functionality.

On regular sockets:

  It sets the desired ALPNs before the kernel consumers send handshake
  requests to userspace. Multiple ALPNs can be specified separated by
  commas (e.g., "smbd,h3,ksmbd"). The userspace handshake SHOULD return
  the selected ALPN to the kernel via this socket option.

The optval type is

  char *alpn;

The default value in the socket is null.

4. QUIC_SOCKOPT_TOKEN

This option is used to manage tokens for address verification in QUIC
connections. It behaves differently depending on whether it's being
used on the client side or the server side.

Client-Side Usage:

  The client uses this option to set a token provided by the peer server.
  This token is typically issued by the server during the last connection
  and is used for address verification in subsequent connections.

  The token can be obtained from the server during the previous connection,
  either via getsockopt() with this option or from event NEW_TOKEN.

  The optval type is

    uint8_t *opt;

Server-Side Usage:

  The server uses this option to issue a new token to the client. This
  token will be used by the client for address verification in the next
  connection.

  The optval type is null.

The default value in the socket is null.

5. QUIC_SOCKOPT_SESSION_TICKET

This option is used to manages session tickets for enabling and resuming
QUIC connections.

For the userspace handshake:

  On the server side, a userspace handshake requires a key on accepted
  sockets to enable the session ticket option, this key can be retrieved
  via this socket option.

  On the client side, a userspace handshake can receive NEW_SESSION_TICKET
  messages via this socket option from the kernel to generate session data
  while processing this message.

For kernel consumers:

  After userspace handshake handles NEW_SESSION_TICKET messages, it must
  return session data to kernel via this socket option, and kernel
  consumers can get it via this socket option for session resumption
  in future connections.

  During session resumption, kernel consumers will use this socket option
  to inform userspace handshake about session data.

The optval type is

  uint8_t *opt;

The default value in the socket is null.

Signed-off-by: Xin Long <lucien.xin@gmail.com>
Signed-off-by: Pengtao He <hepengtao@xiaomi.com>
---
Sashiko:
  - Ignore the concern about a zero-length session ticket causing undefined
    behavior. When tlen is 0, copy_to_sockptr() is called with a zero
    length, so no bytes are accessed from ticket; a NULL ticket pointer
    is therefore harmless in this case. The same applies to
    quic_sock_get_token().

  - Ignore the concern about resetting these fields or explicitly setting
    parameters to zero. The quic_config socket option is intended to
    configure the connection before the handshake starts, so there is no
    need to change these settings afterward. The non-zero checks in
    quic_config_check_and_copy() and quic_param_check_and_copy() are
    intentional: zero means the parameter is not being overridden, and its
    existing or default value is retained.

  - Ignore the concern about missing validation for certificate_request and
    version. certificate_request is intended for kernel consumers to pass
    through to userspace, where its value is interpreted, so the kernel
    does not need to validate it. version is intentionally allowed to
    accept values that are not currently supported, as this is needed for
    Version Negotiation testing.

  - Ignore the concern about modifying local transport parameters during
    the handshake. Since accept() returns the socket in the ESTABLISHING
    state, and the TLS handshake message exchange is handled by userspace,
    the kernel must allow userspace to update local transport parameters
    while the handshake is in progress. Therefore, permitting these changes
    during ESTABLISHING is intentional.

  - Ignore the concern about deriving the session ticket master key using
    the QUIC Initial context derived from the client's DCID.
    quic_crypto_derive_secret() uses crypto->tx_secret[1], which is derived
    from a local random value generated per listening socket, not from the
    client's DCID. Therefore, the derived key is not exposed through the
    DCID and remains stable across connections handled by the same
    listening socket, so a new DCID during session resumption does not
    result in a different session ticket key.

  - Ignore the concern about an RCU use-after-free when updating the ALPN
    buffer in quic_sock_set_alpn(). Listening sockets go through
    quic_disconnect(), not quic_shutdown(), in inet_shutdown(), and
    quic_disconnect() does not change the socket state to QUIC_SS_CLOSED.
    Therefore, the quic_is_listen(sk) check remains effective.

  - Ignore the concern about writing beyond the userspace buffer in
    quic_sock_get_alpn(). The original buffer size is checked against
    alpns->len - 1 before being overwritten, ensuring sufficient space for
    the ALPN string. Therefore, quic_data_to_string() cannot produce a
    length exceeding the originally allocated buffer.

  - Ignore the concern about hashing uninitialized padding bytes for IPv4
    addresses in quic_sock_get_session_ticket(). The padding bytes in union
    quic_addr are always zero, so passing sizeof(a) to
    quic_crypto_derive_secret() does not introduce uninitialized data into
    the derived key.

  - Ignore the concern about copying uninitialized userspace data in
    quic_sock_get_transport_param() during getsockopt(). This option
    requires userspace to initialize the remote field to select local or
    remote transport parameters, following the same API pattern used in the
    SCTP stack.

  - Ignore the concern about breaking session resumption across IP changes.
    Deriving the session ticket master key from the peer address is only a
    default mechanism for generating a key. Applications can provide their
    own master key, independent of the peer's IP address, to support
    session resumption across address changes.

  - Ignore the concern about rejecting valid remote transport parameters
    during session resumption. The remote parameters are restored from a
    previously established connection, which could only have been created
    if those parameters passed the same validation checks. Therefore, the
    limits on max_udp_payload_size and active_connection_id_limit cannot
    newly reject these saved parameters during resumption.
---
 net/quic/socket.c | 406 ++++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 406 insertions(+)

diff --git a/net/quic/socket.c b/net/quic/socket.c
index 04cb60617a0c..4eeb94256576 100644
--- a/net/quic/socket.c
+++ b/net/quic/socket.c
@@ -2068,6 +2068,248 @@ static int quic_sock_key_update(struct sock *sk, void *kopt, u32 optlen)
 	return 0;
 }
 
+/* Validate and copy QUIC transport parameters. */
+static int quic_param_check_and_copy(struct quic_transport_param *p,
+				     struct quic_transport_param *param)
+{
+	if (p->max_udp_payload_size) {
+		if (p->max_udp_payload_size < QUIC_MIN_UDP_PAYLOAD ||
+		    p->max_udp_payload_size > QUIC_MAX_UDP_PAYLOAD)
+			return -EINVAL;
+		param->max_udp_payload_size = p->max_udp_payload_size;
+	}
+	if (p->ack_delay_exponent) {
+		if (p->ack_delay_exponent > QUIC_MAX_ACK_DELAY_EXPONENT)
+			return -EINVAL;
+		param->ack_delay_exponent = p->ack_delay_exponent;
+	}
+	if (p->max_ack_delay) {
+		/* Reject values that round up to 2^14 ms when advertised. */
+		if (p->max_ack_delay > QUIC_MAX_ACK_DELAY - USEC_PER_MSEC)
+			return -EINVAL;
+		param->max_ack_delay = p->max_ack_delay;
+	}
+	if (p->active_connection_id_limit) {
+		if (p->active_connection_id_limit < QUIC_CONN_ID_LEAST ||
+		    p->active_connection_id_limit > QUIC_CONN_ID_LIMIT)
+			return -EINVAL;
+		param->active_connection_id_limit =
+			p->active_connection_id_limit;
+	}
+	if (p->max_idle_timeout) {
+		if (p->max_idle_timeout < QUIC_MIN_IDLE_TIMEOUT)
+			return -EINVAL;
+		param->max_idle_timeout = p->max_idle_timeout;
+	}
+	if (p->max_datagram_frame_size)
+		param->max_datagram_frame_size = p->max_datagram_frame_size;
+	if (p->max_data) {
+		if (!p->remote && p->max_data > (S32_MAX / 4))
+			return -EINVAL;
+		param->max_data = p->max_data;
+	}
+	if (p->max_stream_data_bidi_local) {
+		if (!p->remote && p->max_stream_data_bidi_local > (S32_MAX / 8))
+			return -EINVAL;
+		param->max_stream_data_bidi_local =
+			p->max_stream_data_bidi_local;
+	}
+	if (p->max_stream_data_bidi_remote) {
+		if (!p->remote &&
+		    p->max_stream_data_bidi_remote > (S32_MAX / 8))
+			return -EINVAL;
+		param->max_stream_data_bidi_remote =
+			p->max_stream_data_bidi_remote;
+	}
+	if (p->max_stream_data_uni) {
+		if (!p->remote && p->max_stream_data_uni > (S32_MAX / 8))
+			return -EINVAL;
+		param->max_stream_data_uni = p->max_stream_data_uni;
+	}
+	if (p->max_streams_bidi) {
+		if (!p->remote && p->max_streams_bidi > QUIC_MAX_STREAMS)
+			return -EINVAL;
+		param->max_streams_bidi = p->max_streams_bidi;
+	}
+	if (p->max_streams_uni) {
+		if (!p->remote && p->max_streams_uni > QUIC_MAX_STREAMS)
+			return -EINVAL;
+		param->max_streams_uni = p->max_streams_uni;
+	}
+	if (p->disable_active_migration)
+		param->disable_active_migration = p->disable_active_migration;
+	if (p->disable_1rtt_encryption)
+		param->disable_1rtt_encryption = p->disable_1rtt_encryption;
+	if (p->disable_compatible_version)
+		param->disable_compatible_version =
+			p->disable_compatible_version;
+	if (p->grease_quic_bit)
+		param->grease_quic_bit = p->grease_quic_bit;
+	if (p->stateless_reset)
+		param->stateless_reset = p->stateless_reset;
+
+	return 0;
+}
+
+static int quic_sock_set_transport_param(struct sock *sk, void *kopt, u32 len)
+{
+	struct quic_transport_param param = {}, p = {};
+	int err;
+
+	if (quic_is_established(sk))
+		return -EINVAL;
+
+	quic_copy_common(&p, sizeof(p), kopt, len);
+
+	/* Manually setting remote transport parameters is required only to
+	 * enable 0-RTT data transmission during handshake initiation.
+	 */
+	if (p.remote && !quic_is_establishing(sk))
+		return -EINVAL;
+
+	param.remote = !!p.remote;
+	quic_sock_fetch_transport_param(sk, &param);
+
+	err = quic_param_check_and_copy(&p, &param);
+	if (err)
+		return err;
+
+	quic_sock_apply_transport_param(sk, &param);
+	return 0;
+}
+
+/* Validate and copy configs. */
+static int quic_config_check_and_copy(struct quic_config *c,
+				      struct quic_config *config)
+{
+	if (c->receive_session_ticket)
+		config->receive_session_ticket = c->receive_session_ticket;
+	if (c->validate_peer_address)
+		config->validate_peer_address = c->validate_peer_address;
+	if (c->certificate_request)
+		config->certificate_request = c->certificate_request;
+	if (c->stream_data_nodelay)
+		config->stream_data_nodelay = c->stream_data_nodelay;
+	if (c->payload_cipher_type) {
+		if (c->payload_cipher_type != TLS_CIPHER_AES_GCM_128 &&
+		    c->payload_cipher_type != TLS_CIPHER_AES_GCM_256 &&
+		    c->payload_cipher_type != TLS_CIPHER_AES_CCM_128 &&
+		    c->payload_cipher_type != TLS_CIPHER_CHACHA20_POLY1305)
+			return -EINVAL;
+		config->payload_cipher_type = c->payload_cipher_type;
+	}
+	if (c->version)
+		config->version = c->version;
+
+	if (c->initial_smoothed_rtt) {
+		if (c->initial_smoothed_rtt < QUIC_RTT_MIN ||
+		    c->initial_smoothed_rtt > QUIC_RTT_MAX)
+			return -EINVAL;
+		config->initial_smoothed_rtt = c->initial_smoothed_rtt;
+	}
+	if (c->congestion_control_algo) {
+		if (c->congestion_control_algo >= QUIC_CONG_ALG_MAX)
+			return -EINVAL;
+		config->congestion_control_algo = c->congestion_control_algo;
+	}
+
+	if (c->plpmtud_probe_interval) {
+		if (c->plpmtud_probe_interval < QUIC_MIN_PROBE_TIMEOUT ||
+		    c->plpmtud_probe_interval >
+		    U32_MAX / QUIC_PMTUD_RAISE_TIMER_FACTOR)
+			return -EINVAL;
+		config->plpmtud_probe_interval = c->plpmtud_probe_interval;
+	}
+	if (c->keepalive_probe_interval) {
+		if (c->keepalive_probe_interval < QUIC_MIN_PATH_TIMEOUT)
+			return -EINVAL;
+		config->keepalive_probe_interval = c->keepalive_probe_interval;
+	}
+
+	return 0;
+}
+
+static int quic_sock_set_config(struct sock *sk, void *kopt, u32 len)
+{
+	struct quic_config config = {}, c = {};
+	int err;
+
+	if (quic_is_established(sk))
+		return -EINVAL;
+
+	quic_copy_common(&c, sizeof(c), kopt, len);
+
+	quic_sock_fetch_config(sk, &config);
+
+	err = quic_config_check_and_copy(&c, &config);
+	if (err)
+		return err;
+
+	quic_sock_apply_config(sk, &config);
+	return 0;
+}
+
+static int quic_sock_set_alpn(struct sock *sk, u8 *data, u32 len)
+{
+	struct quic_data tmp, *alpns = quic_alpn(sk);
+	int err;
+
+	if (quic_is_listen(sk))
+		return -EINVAL;
+	/* +1 for each name's length byte, +2 for the ProtocolNameList length,
+	 * matching the extension body the ClientHello parser bounds.
+	 */
+	if (!len || len + 1 + sizeof(__be16) > QUIC_ALPN_MAX_LEN)
+		return -EINVAL;
+
+	tmp.len  = len + 1;
+	tmp.data = kzalloc(tmp.len, GFP_KERNEL);
+	if (!tmp.data)
+		return -ENOMEM;
+
+	err = quic_data_from_string(&tmp, data, len);
+	if (err) {
+		quic_data_free(&tmp);
+		return err;
+	}
+
+	kfree(alpns->data);
+	*alpns = tmp;
+	return 0;
+}
+
+static int quic_sock_set_token(struct sock *sk, void *data, u32 len)
+{
+	gfp_t gfp = GFP_KERNEL;
+
+	if (quic_is_serv(sk)) {
+		/* For servers, send a regular token to client via NEW_TOKEN
+		 * frames after handshake.
+		 */
+		if (!quic_is_established(sk))
+			return -EINVAL;
+		/* Defer sending; a NEW_TOKEN frame is already in flight. */
+		if (quic_outq(sk)->token_pending)
+			return -EAGAIN;
+		return quic_outq_transmit_frame(sk, QUIC_FRAME_NEW_TOKEN, NULL,
+						0, false, gfp);
+	}
+
+	/* For clients, use the regular token next time before handshake. */
+	if (!len || len > QUIC_TOKEN_MAX_LEN)
+		return -EINVAL;
+
+	return quic_data_dup(quic_token(sk), data, len, gfp);
+}
+
+static int quic_sock_set_session_ticket(struct sock *sk, u8 *data, u32 len)
+{
+	if (len < QUIC_TICKET_MIN_LEN || len > QUIC_TICKET_MAX_LEN)
+		return -EINVAL;
+
+	return quic_data_dup(quic_ticket(sk), data, len, GFP_KERNEL);
+}
+
 /**
  * quic_do_setsockopt - set a QUIC socket option
  * @sk: socket to configure
@@ -2118,6 +2360,21 @@ int quic_do_setsockopt(struct sock *sk, int optname, sockptr_t optval,
 	case QUIC_SOCKOPT_KEY_UPDATE:
 		retval = quic_sock_key_update(sk, kopt, optlen);
 		break;
+	case QUIC_SOCKOPT_TRANSPORT_PARAM:
+		retval = quic_sock_set_transport_param(sk, kopt, optlen);
+		break;
+	case QUIC_SOCKOPT_CONFIG:
+		retval = quic_sock_set_config(sk, kopt, optlen);
+		break;
+	case QUIC_SOCKOPT_ALPN:
+		retval = quic_sock_set_alpn(sk, kopt, optlen);
+		break;
+	case QUIC_SOCKOPT_TOKEN:
+		retval = quic_sock_set_token(sk, kopt, optlen);
+		break;
+	case QUIC_SOCKOPT_SESSION_TICKET:
+		retval = quic_sock_set_session_ticket(sk, kopt, optlen);
+		break;
 	default:
 		retval = -ENOPROTOOPT;
 		break;
@@ -2247,6 +2504,140 @@ static int quic_sock_get_connection_close(struct sock *sk, u32 len,
 	return 0;
 }
 
+static int quic_sock_get_transport_param(struct sock *sk, u32 len,
+					 sockptr_t optval, sockptr_t optlen)
+{
+	struct quic_transport_param param = {};
+
+	if (len > sizeof(param))
+		len = sizeof(param);
+
+	if (copy_from_sockptr(&param, optval, len))
+		return -EFAULT;
+
+	quic_sock_fetch_transport_param(sk, &param);
+
+	if (copy_to_sockptr(optlen, &len, sizeof(len)) ||
+	    copy_to_sockptr(optval, &param, len))
+		return -EFAULT;
+	return 0;
+}
+
+static int quic_sock_get_config(struct sock *sk, u32 len, sockptr_t optval,
+				sockptr_t optlen)
+{
+	struct quic_config config = {};
+
+	if (len > sizeof(config))
+		len = sizeof(config);
+
+	quic_sock_fetch_config(sk, &config);
+	if (copy_to_sockptr(optlen, &len, sizeof(len)) ||
+	    copy_to_sockptr(optval, &config, len))
+		return -EFAULT;
+	return 0;
+}
+
+static int quic_sock_get_alpn(struct sock *sk, u32 len, sockptr_t optval,
+			      sockptr_t optlen)
+{
+	struct quic_data *alpns = quic_alpn(sk);
+	u8 data[QUIC_ALPN_MAX_LEN];
+	int err;
+
+	if (!alpns->len) {
+		len = 0;
+		goto out;
+	}
+	if (len < alpns->len - 1)
+		return -EINVAL;
+
+	len = QUIC_ALPN_MAX_LEN;
+	err = quic_data_to_string(data, &len, alpns);
+	if (err)
+		return err;
+
+out:
+	if (copy_to_sockptr(optlen, &len, sizeof(len)) ||
+	    copy_to_sockptr(optval, data, len))
+		return -EFAULT;
+	return 0;
+}
+
+static int quic_sock_get_token(struct sock *sk, u32 len, sockptr_t optval,
+			       sockptr_t optlen)
+{
+	struct quic_data *token = quic_token(sk);
+
+	if (quic_is_serv(sk) || len < token->len)
+		return -EINVAL;
+	len = token->len;
+
+	if (copy_to_sockptr(optlen, &len, sizeof(len)) ||
+	    copy_to_sockptr(optval, token->data, len))
+		return -EFAULT;
+	return 0;
+}
+
+#define QUIC_TICKET_MASTER_KEY_LEN		64
+
+static int quic_sock_get_session_ticket(struct sock *sk, u32 len,
+					sockptr_t optval, sockptr_t optlen)
+{
+	u8 *ticket = quic_ticket(sk)->data, key[QUIC_TICKET_MASTER_KEY_LEN];
+	u32 tlen = quic_ticket(sk)->len;
+	struct quic_crypto *crypto;
+	union quic_addr a;
+	int err;
+
+	if (quic_is_listen(sk))
+		return -EPIPE;
+
+	if (!quic_is_serv(sk)) {
+		/* For clients, retrieve the received TLS NewSessionTicket
+		 * message after the handshake completes, or the session data
+		 * while the handshake is in progress.
+		 */
+		crypto = quic_crypto(sk, QUIC_CRYPTO_APP);
+		if (!quic_is_establishing(sk) && !crypto->ticket_ready)
+			tlen = 0;
+		goto copy;
+	}
+
+	if (quic_is_closed(sk))
+		return -EPIPE;
+
+	/* For servers, return the master key used for session resumption. If
+	 * already set, use it. Otherwise, derive key using the peer address.
+	 */
+	if (!tlen) {
+		crypto = quic_crypto(sk, QUIC_CRYPTO_INITIAL);
+		memcpy(&a, quic_path_daddr(quic_paths(sk), 0), sizeof(a));
+		a.v4.sin_port = 0;
+		ticket = key;
+		tlen = QUIC_TICKET_MASTER_KEY_LEN;
+		err = quic_crypto_derive_secret(crypto, &a, sizeof(a),
+						"session_ticket", ticket, tlen);
+		if (err)
+			goto out;
+	}
+
+copy:
+	if (len < tlen) {
+		err = -EINVAL;
+		goto out;
+	}
+	len = tlen;
+
+	err = 0;
+	if (copy_to_sockptr(optlen, &len, sizeof(len)) ||
+	    copy_to_sockptr(optval, ticket, len))
+		err = -EFAULT;
+out:
+	memzero_explicit(key, sizeof(key));
+	return err;
+}
+
 /**
  * quic_do_getsockopt - get a QUIC socket option
  * @sk: socket to query
@@ -2284,6 +2675,21 @@ int quic_do_getsockopt(struct sock *sk, int optname, sockptr_t optval,
 		retval = quic_sock_get_connection_close(sk, len, optval,
 							optlen);
 		break;
+	case QUIC_SOCKOPT_TRANSPORT_PARAM:
+		retval = quic_sock_get_transport_param(sk, len, optval, optlen);
+		break;
+	case QUIC_SOCKOPT_CONFIG:
+		retval = quic_sock_get_config(sk, len, optval, optlen);
+		break;
+	case QUIC_SOCKOPT_ALPN:
+		retval = quic_sock_get_alpn(sk, len, optval, optlen);
+		break;
+	case QUIC_SOCKOPT_TOKEN:
+		retval = quic_sock_get_token(sk, len, optval, optlen);
+		break;
+	case QUIC_SOCKOPT_SESSION_TICKET:
+		retval = quic_sock_get_session_ticket(sk, len, optval, optlen);
+		break;
 	default:
 		retval = -ENOPROTOOPT;
 		break;
-- 
2.47.1

