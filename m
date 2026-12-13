Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797120368;
	b=KTxYxtIB0hp7JMJv/amW7GtL4uC74g2+euxG018iZlklojfxUAZcuu3ZQP9YeGSt5vke
	 M/+63gW1VvLPNYCmwoQVhrDT2JNIK3kp0czQ634xwJsaKO6oywFtkEtzohuDTQxgrMEPm
	 ecTuuYCFKzaW064F5Mo7g61bMPc7gCKStVB3Dlz7/OLgFfValZO8veZsYMFbnB2s3w+r7
	 +YAoOUm28hJuRzJzwOvPYksAkxkJPce50Q5vjF10rvHbMN/aM0ydTxGetalElsVX8+vvN
	 aSk6Pe86rlbLCNjSMZUdRm+7hMUVp4BZy5N6XrSRO9F78qPP6SLAlKTNfdValbmi0kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797120368;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=TYXDZpwmF+7wnmHVTcTLlk3yeuVdVXfdbD8q0Sllu8w=;
	b=NBE1+VchC+0hPXbjs8I4e0Eu6qjXlmo/nshRyaU6AxwXwTGs0cBnYjRgoBR08Hul3Vyr
	 WMOLCcXTGQe3tjVXwd+Y2UcBpy74rx0+nBxkXu5VoSxr+s0rj0t98ZVmXT49VH0Z1vVUT
	 QKAqTUQqqZCfCgV/33yoW89mp0vfN94gmdzKxPQuY8Qk0bU8y/jTVyViEJ8k2kcyl0t3x
	 Rezm6nwK+meAsr49c/KGIfeaf2yZ86jKTTYNcaSgB9/I/4ihFbSzkEEFSwnwHLNrCEKkK
	 ALG9N1E890vUGFcAfM7mX/a0yrOuuQuqcuQ2u7qAXroLGyyfe48Vv0nonnjHmJy0jbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hUZ3o0kw;
	arc=none smtp.remote-ip=209.85.222.177
Received: from mail-qk1-f177.google.com (mail-qk1-f177.google.com [209.85.222.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C317606A31D
	for <linux-cifs@vger.kernel.org>; Sun, 13 Dec 2026 00:06:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C317606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hUZ3o0kw
Received: by mail-qk1-f177.google.com with SMTP id af79cd13be357-93f2f2edb19so177319185a.0
        for <linux-cifs@vger.kernel.org>; Sat, 12 Dec 2026 16:06:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797120367; x=1797725167; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=TYXDZpwmF+7wnmHVTcTLlk3yeuVdVXfdbD8q0Sllu8w=;
        b=hUZ3o0kwmPlLtjqWw7E2nHiAFos4sQ3aPdhGZY8M664yfndhCiQc/uU121lV4+9fot
         PonUnC86/ijCtjd446M5iJ4hmXDc53wDxn9Wo2pzBRH+8z2xVdlzyO93x2MxmHA0AKu+
         16S9Z0NuYhFHazE2ATbGLZfkhfp08iNzfSloKAweXZUI36BQYo+Eef/n5sSp6yTii4Gd
         MLsz1r96sQ8gWXQBCbTcRYYTnQ898Bwdhs2nL0UkJY7gGsuisIamXgXrSOpnHiOILKpP
         9kVKsbWQJivfdZIaOdDSIiWKNfoBy0V4EN1Fxh+AGWO8rKt2j2Jjj1m0C1nWgwLSoRfW
         0W8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797120367; x=1797725167;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TYXDZpwmF+7wnmHVTcTLlk3yeuVdVXfdbD8q0Sllu8w=;
        b=oQPeuD/OPwvOEHasQge8Ge4UAg0yUtfacJ3y/cZaDA50zCX/VrZqPcXcjyRWNYrgPU
         dfLUsWc8xH46IH9k5/dsC0zj8mFOmhEPR6liFw1qMDEQDI/ZzLG+JM7KvdcYrpAatF+y
         f4WRXkuwrWpIJfhcJaqCx5zrZSCNIt0p/fZWUWkEBmQvKk/BqjwZfo+v40BHa9sFocLA
         E7KG/FsZMFSovmnpVSTSIOAe7V4jSb0IieQnkEKmEehdKtmGDIxyq5gpj2xrtocmdDhC
         zU20hOFuca2ZkXfXlvAE+sUcPlUaK7Iz72VbJYRm1TPqMDw88JRnkH8vmtrCzrfhOQQJ
         USsA==
X-Forwarded-Encrypted: i=1; AL+hErG0LnwsHMxBK8Fzdv9tmpYBl+F1dz5Zr6K28RNMRCTdIIdAeISNl3nALhyy7nuOKndZPQH9Txv7P/kk@vger.kernel.org
X-Gm-Message-State: APuU4Z+E6+GwzEP8HBz+LXezRQNMHG9QhdBb/vxh2LbjjFyEqO7JkZHE
	d6CT0GqcD+lyBFHmaf912yi6tqsRJ6aVnpR/tQwlPUgjwY4W6FNz8IV5
X-Gm-Gg: AZFdTZei4+jnugD6aFkWs8xIPM1RbsEHp+r+I0W7ObFf+gv/iiEOy6pz7fBrBM5ortb
	5wMrla16V38Y0X/SXBbcSnroBNhnytAhQMI7ewJxxFmFeA1xKbcL7IlEo8WB4Bk7BBV5e/WyT94
	vmiUGPBt4WkTx++/knp76v5tLe5Tsqad317MpHTTIvPEW/PtAk2bu7ylW6lwxlBvWUkft2j/GvL
	x/qK2QZqwY8lSnr3Wnj0RuwmbUcM4a6HPFt3u+jaEasLAINxYU4xSgIiWuuVm7v+ltOuJsRKQ05
	7HWDHnlLHMQ0VZWMAJTd5m1Azr8gJ26mV20q9/uxUoWrAi9o2qjQ6YzENH+wBxScrHWL5/aonES
	uoxoSoPR8srFo7q1+upua13AwjoQdZeJZjVEP/o2IMHlr5lo2OSBs6CaLWElEIhSAIu67RgysA7
	k4DxWUWpqaQuFWatdPR3Xx3s9LRL3p29hHmibOZ1Jxot+0nsV5+PcppNSJrevQU5vfTYst6sInN
	S56fbH4jwsHRSV/GlrN0nFQVxHiUSaGm/pGj2L5AG65vCDx+arlYSUxPCNdC4fD6LGBu7QESCXo
	8vRi6KwS1Q4jE6VA0pYIWwf1IiNSeJUG4WK271FVjFKG0rJxnYiQizwQrHj52ww2MtaqffTjNPL
	pg+SlQLOcm2x3yXvq/tmIl38UiraiR5lfUrnXk+d7rouCviJ+Q5ByhmR3zKbHoiq0cBiKaSBU
X-Received: by 2002:a05:620a:44ca:b0:949:94ff:9967 with SMTP id af79cd13be357-94afdfa3c46mr450343185a.82.1797120366284;
        Sat, 12 Dec 2026 16:06:06 -0800 (PST)
Received: from wsfd-netdev58.anl.eng.rdu2.dc.redhat.com ([66.187.232.140])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94c27323300sm19211685a.23.2026.12.12.16.06.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 16:06:05 -0800 (PST)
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
Subject: [PATCH net-next 13/15] quic: support socket options related to setup during handshake
Date: Sat, 12 Dec 2026 19:03:58 -0500
Message-ID: <a11d006f8c14954eb08c81f20f10fc821d8a3163.1797120240.git.lucien.xin@gmail.com>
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

This patch introduces two new socket options for setting up the QUIC
connection during the handshake.

1. QUIC_SOCKOPT_TRANSPORT_PARAM_EXT

This socket option is used to retrieve or set the QUIC Transport Parameters
Extension, which is essential for building TLS messages and handling
extended QUIC transport parameters during the handshake process.

Get Operation:

  When retrieving parameters via getsockopt, this option generates the QUIC
  Transport Parameters Extension based on the local transport parameters
  configured in the kernel. The retrieved extension helps userspace
  applications build the appropriate TLS messages.

Set Operation:

  When setting parameters via setsockopt, this option updates the kernel
  with the QUIC Transport Parameters Extension received from the peer's
  TLS message. This ensures that the remote transport parameters are
  correctly configured in the kernel.

The optval type is

  uint8_t *opt;

This option is used exclusively during the handshake phase.

2. QUIC_SOCKOPT_CRYPTO_SECRET

This socket option is used to set cryptographic secrets derived from
userspace to the socket in the kernel during the QUIC handshake process.

The optval type is

  struct quic_crypto_secret {
    uint8_t  send;
    uint8_t  level;
    uint16_t reserved;
    uint32_t type;
  #define QUIC_CRYPTO_SECRET_BUFFER_SIZE 48
    uint8_t secret[QUIC_CRYPTO_SECRET_BUFFER_SIZE];
  };

  level: Specifies the QUIC cryptographic level for which the secret is
    intended.

    QUIC_CRYPTO_APP: Application level
    QUIC_CRYPTO_HANDSHAKE: Handshake level
    QUIC_CRYPTO_EARLY: Early or 0-RTT level

  send: Indicates the direction of the secret.

    0: Set secret for receiving
    !0: Set secret for sending

  type: Specifies the encryption algorithm used.

    AES_GCM_128
    AES_GCM_256
    AES_CCM_128
    CHACHA20_POLY1305

  secret: The cryptographic key material to be used. The length of this
    array depends on the type and will be decided accordingly in kernel.

This option is only relevant during the handshake phase.

While using rcu_read_lock() protection for accessing
dst_dev_rcu(dst)->ifindex in quic_v6_get_pref_addr(), also fix the same
issue in quic_v6_flow_route().

It also replaces streams->send.streams_bidi/uni with QUIC_MAX_STREAMS in
quic_stream_id_exceeds() to cap live send streams, since these counters,
like outq->max_data, reflect peer-advertised limits negotiated during
the handshake and should not be used as local resource limits on the
send side.

Signed-off-by: Xin Long <lucien.xin@gmail.com>
Signed-off-by: Pengtao He <hepengtao@xiaomi.com>
Signed-off-by: Cristian Calin <cristian.calin@simplekube.ro>
Signed-off-by: Ömer Mete Kaya <omermetekaya0@gmail.com>
---
Sashiko:
  - Ignore the concern about asymmetrical parsing of
    DISABLE_1RTT_ENCRYPTION in quic_frame_parse_transport_params_ext(). The
    draft explicitly allows the client to send an optional variable-length
    value, while the server must send an empty value. A client receiving a
    non-empty value must raise a TRANSPORT_PARAMETER_ERROR, so the current
    check intentionally enforces the requirement based on the sender's
    role.

  - Ignore the concern about requiring len >= sizeof(s) in
    quic_sock_set_crypto_secret(). Partial copies are intentional to
    preserve API compatibility when struct quic_crypto_secret is extended
    in the future. Userspace is responsible for providing a correctly sized
    structure.

  - Ignore the concern about losing the ability to decrypt Original Version
    Initial packets after switching versions. RFC 9368 does not explicitly
    require retaining the original Initial keys after switching to the
    Negotiated Version, so overwriting them does not, by itself, establish
    an RFC violation.

  - Ignore the concern about rejecting compliant servers when count == 1.
    RFC 9368 Section 4 requires the Chosen Version to appear in the
    Available Versions list, so a valid version_information parameter must
    contain at least two version entries in total. A server that does not
    support compatible version negotiation can omit the parameter entirely,
    in which case quic_packet_select_version() is not called. Therefore,
    count == 1 represents a malformed parameter, and returning
    -EPROTONOSUPPORT is appropriate.

  - Ignore the concern about unconditionally including compatible versions
    in the Available Versions field. RFC 9368 Section 4 requires the Chosen
    Version to be included in the Available Versions list whenever the
    version_information parameter is sent. The caller in frame.c controls
    whether the parameter is emitted based on disable_compatible_version,
    so quic_frame_put_version_info() only needs to encode the versions when
    compatible version negotiation is enabled.

  - Ignore the concern about quic_packet_version_change() corrupting crypto
    state during EncryptedExtensions processing. Compatible Version
    Negotiation (RFC 9368 Section 2.3) intentionally allows the endpoints
    to select a mutually supported version after exchanging transport
    parameters. Reinstalling Initial keys is by design because they are
    version-dependent. The else if (pref_found) fallback is only reachable
    for a malformed server response, and the RFC does not require the
    client to reject it.

  - Ignore the concern about leaking kernel memory by passing sk to
    quic_conn_id_add(). The fourth argument, data, is intentionally
    dual-purpose: for a source connection ID set (id_set->source == true),
    it is stored as the socket pointer (s_conn_id->sk = data) without any
    memory copy. Only for a destination connection ID set is it interpreted
    as a stateless reset token and copied into the connection ID structure.
    Therefore, passing sk here is intentional and does not cause a memory
    leak.

  - Ignore the concern about clients accepting malformed Version
    Information. RFC 9368 Section 4 explicitly requires this validation
    only for servers. Clients instead validate that the server's Chosen
    Version matches the negotiated version and is included in the client's
    own Available Versions. If the server omits its Chosen Version from its
    Available Versions, the client simply won't select it through ch_found;
    it may select another supported version instead. Therefore, the is_serv
    check is intentional and does not violate the RFC.

  - Ignore the concern about deriving the stateless reset token from
    publicly known Initial keys. quic_crypto_derive_secret() uses
    tx_secret[1], not the DCID-derived Initial traffic secret in
    tx_secret[0].  The former is independently initialized with
    get_random_bytes() by quic_crypto_set_token_secret(), so a passive
    observer cannot derive the token from the DCID. QUIC_CRYPTO_INITIAL is
    simply being used to store this separate secret.

  - Ignore the concern about partially applied transport parameters when
    -EBUSY is returned. Retrying is safe: quic_conn_id_add() is idempotent
    for an existing CID, version selection checks async_pending before
    modifying state, and the remaining updates are simple overwrites.
    Therefore, reprocessing the parameters does not create duplicate CIDs
    or corrupt connection state.

  - Ignore the concern about skipping index 0 in
    quic_packet_version_compatible(). This is intentional: versions[0] is
    the lookup key, not a compatible-version entry. The compatible versions
    start at index 1 and include the original version itself.

  - Ignore the concern about comparing best with chosen in
    quic_packet_select_version(). This check applies only after version
    negotiation, where RFC 9368 Section 4 requires validating the server's
    choice against the highest mutually compatible version in its Available
    Versions list. preferred is only used during initial version selection
    and does not affect this check.

  - Ignore the concern about a backlogged HANDSHAKE_DONE racing with
    preferred-address setup. A compliant server can only send
    HANDSHAKE_DONE after receiving and verifying the client's Finished.
    By then, the client has already installed its App receive key, so
    HANDSHAKE_DONE cannot be queued in the backlog awaiting that key.
---
 net/quic/family.c | 106 +++++++-
 net/quic/family.h |   3 +
 net/quic/frame.c  | 621 ++++++++++++++++++++++++++++++++++++++++++++++
 net/quic/frame.h  |   6 +
 net/quic/packet.c |  94 +++++++
 net/quic/packet.h |   1 +
 net/quic/socket.c | 249 +++++++++++++++++++
 net/quic/stream.c |   6 +-
 8 files changed, 1080 insertions(+), 6 deletions(-)

diff --git a/net/quic/family.c b/net/quic/family.c
index 9e118da14df5..c4d06deabd4a 100644
--- a/net/quic/family.c
+++ b/net/quic/family.c
@@ -127,8 +127,11 @@ static int quic_v6_flow_route(struct sock *sk, union quic_addr *da,
 	if (quic_v6_is_any_addr(sa)) {
 		sa->v6.sin6_family = AF_INET6;
 		sa->v6.sin6_addr = fl6->saddr;
-		if ((ipv6_addr_type(&fl6->saddr) & IPV6_ADDR_LINKLOCAL))
-			sa->v6.sin6_scope_id = dst->dev->ifindex;
+		if ((ipv6_addr_type(&fl6->saddr) & IPV6_ADDR_LINKLOCAL)) {
+			rcu_read_lock();
+			sa->v6.sin6_scope_id = dst_dev_rcu(dst)->ifindex;
+			rcu_read_unlock();
+		}
 	}
 	ip6_dst_store(sk, dst, false, false);
 	return 0;
@@ -385,6 +388,91 @@ static int quic_v6_get_user_addr(struct sock *sk, union quic_addr *a,
 	return 0;
 }
 
+static void quic_v4_get_pref_addr(struct sock *sk, union quic_addr *addr,
+				  u8 **pp, u32 *plen)
+{
+	u8 *p = *pp;
+
+	memcpy(&addr->v4.sin_addr, p, QUIC_ADDR4_LEN);
+	p += QUIC_ADDR4_LEN;
+	memcpy(&addr->v4.sin_port, p, QUIC_PORT_LEN);
+	p += QUIC_PORT_LEN;
+	addr->v4.sin_family = AF_INET;
+	/* Skip over IPv6 address and port, not used for AF_INET sockets. */
+	p += QUIC_ADDR6_LEN;
+	p += QUIC_PORT_LEN;
+
+	if (!addr->v4.sin_port || quic_v4_is_any_addr(addr) ||
+	    ipv4_is_multicast(addr->v4.sin_addr.s_addr) ||
+	    ipv4_is_lbcast(addr->v4.sin_addr.s_addr))
+		memset(addr, 0, sizeof(*addr));
+	*plen -= (p - *pp);
+	*pp = p;
+}
+
+static void quic_v6_get_pref_addr(struct sock *sk, union quic_addr *addr,
+				  u8 **pp, u32 *plen)
+{
+	struct dst_entry *dst;
+	u8 *p = *pp;
+	int type;
+
+	/* Skip over IPv4 address and port. */
+	p += QUIC_ADDR4_LEN;
+	p += QUIC_PORT_LEN;
+	/* Try to use IPv6 address and port first. */
+	memcpy(&addr->v6.sin6_addr, p, QUIC_ADDR6_LEN);
+	p += QUIC_ADDR6_LEN;
+	memcpy(&addr->v6.sin6_port, p, QUIC_PORT_LEN);
+	p += QUIC_PORT_LEN;
+	addr->v6.sin6_family = AF_INET6;
+
+	type = ipv6_addr_type(&addr->v6.sin6_addr);
+	if (!addr->v6.sin6_port || !(type & IPV6_ADDR_UNICAST)) {
+		memset(addr, 0, sizeof(*addr));
+		if (ipv6_only_sock(sk))
+			goto out;
+		/* Fallback to IPv4 if IPv6 address is not usable. */
+		return quic_v4_get_pref_addr(sk, addr, pp, plen);
+	}
+	if (type & IPV6_ADDR_LINKLOCAL) {
+		dst = __sk_dst_get(sk);
+		if (dst) {
+			rcu_read_lock();
+			addr->v6.sin6_scope_id = dst_dev_rcu(dst)->ifindex;
+			rcu_read_unlock();
+		}
+	}
+out:
+	*plen -= (p - *pp);
+	*pp = p;
+}
+
+static void quic_v4_set_pref_addr(struct sock *sk, u8 *p, union quic_addr *addr)
+{
+	memcpy(p, &addr->v4.sin_addr, QUIC_ADDR4_LEN);
+	p += QUIC_ADDR4_LEN;
+	memcpy(p, &addr->v4.sin_port, QUIC_PORT_LEN);
+	p += QUIC_PORT_LEN;
+	memset(p, 0, QUIC_ADDR6_LEN);
+	p += QUIC_ADDR6_LEN;
+	memset(p, 0, QUIC_PORT_LEN);
+}
+
+static void quic_v6_set_pref_addr(struct sock *sk, u8 *p, union quic_addr *addr)
+{
+	if (addr->sa.sa_family == AF_INET)
+		return quic_v4_set_pref_addr(sk, p, addr);
+
+	memset(p, 0, QUIC_ADDR4_LEN);
+	p += QUIC_ADDR4_LEN;
+	memset(p, 0, QUIC_PORT_LEN);
+	p += QUIC_PORT_LEN;
+	memcpy(p, &addr->v6.sin6_addr, QUIC_ADDR6_LEN);
+	p += QUIC_ADDR6_LEN;
+	memcpy(p, &addr->v6.sin6_port, QUIC_PORT_LEN);
+}
+
 static bool quic_v4_cmp_sk_addr(struct sock *sk, union quic_addr *a,
 				union quic_addr *addr)
 {
@@ -568,6 +656,20 @@ int quic_get_user_addr(struct sock *sk, union quic_addr *a,
 	       quic_v6_get_user_addr(sk, a, addr, addr_len, bind, any);
 }
 
+void quic_get_pref_addr(struct sock *sk, union quic_addr *addr, u8 **pp,
+			u32 *plen)
+{
+	memset(addr, 0, sizeof(*addr));
+	quic_pf_ipv4(sk) ? quic_v4_get_pref_addr(sk, addr, pp, plen) :
+			   quic_v6_get_pref_addr(sk, addr, pp, plen);
+}
+
+void quic_set_pref_addr(struct sock *sk, u8 *p, union quic_addr *addr)
+{
+	quic_pf_ipv4(sk) ? quic_v4_set_pref_addr(sk, p, addr) :
+			   quic_v6_set_pref_addr(sk, p, addr);
+}
+
 bool quic_cmp_sk_addr(struct sock *sk, union quic_addr *a,
 		      union quic_addr *addr)
 {
diff --git a/net/quic/family.h b/net/quic/family.h
index 05bbcd9ee2f1..b018712dcec8 100644
--- a/net/quic/family.h
+++ b/net/quic/family.h
@@ -37,6 +37,9 @@ u8 quic_get_msg_ecn(struct sk_buff *skb);
 int quic_get_user_addr(struct sock *sk, union quic_addr *a,
 		       struct sockaddr *addr, int addr_len, bool bind,
 		       bool any);
+void quic_get_pref_addr(struct sock *sk, union quic_addr *addr, u8 **pp,
+			u32 *plen);
+void quic_set_pref_addr(struct sock *sk, u8 *p, union quic_addr *addr);
 
 bool quic_cmp_sk_addr(struct sock *sk, union quic_addr *a,
 		      union quic_addr *addr);
diff --git a/net/quic/frame.c b/net/quic/frame.c
index aa10c860a39f..8b8307b4c5be 100644
--- a/net/quic/frame.c
+++ b/net/quic/frame.c
@@ -2955,3 +2955,624 @@ int quic_frame_stream_append(struct sock *sk, struct quic_frame *frame,
 
 	return msg_len;
 }
+
+/* rfc9000#section-18:
+ *
+ * Transport Parameter {
+ *   Transport Parameter ID (i),
+ *   Transport Parameter Length (i),
+ *   Transport Parameter Value (..),
+ * }
+ */
+static u8 *quic_frame_put_conn_id(u8 *p, u16 id, struct quic_conn_id *conn_id)
+{
+	p = quic_put_var(p, id);
+	p = quic_put_var(p, conn_id->len);
+	p = quic_put_data(p, conn_id->data, conn_id->len);
+	return p;
+}
+
+/* rfc9368#section-3:
+ *
+ * Version Information {
+ *   Chosen Version (32),
+ *   Available Versions (32) ...,
+ * }
+ */
+static u8 *quic_frame_put_version_info(u8 *p, u16 id, u32 version)
+{
+	u32 *versions, i, len = 0;
+
+	versions = quic_packet_compatible_versions(version);
+	if (!versions)
+		return p;
+
+	for (i = 0; versions[i]; i++)
+		len += QUIC_VERSION_LEN;
+	p = quic_put_var(p, id);
+	p = quic_put_var(p, len);
+
+	for (i = 0; versions[i]; i++)
+		p = quic_put_int(p, versions[i], QUIC_VERSION_LEN);
+
+	return p;
+}
+
+/* rfc9000#section-18.2:
+ *
+ * Preferred Address {
+ *   IPv4 Address (32),
+ *   IPv4 Port (16),
+ *   IPv6 Address (128),
+ *   IPv6 Port (16),
+ *   Connection ID Length (8),
+ *   Connection ID (..),
+ *   Stateless Reset Token (128),
+ * }
+ */
+static u8 *quic_frame_put_address(u8 *p, u16 id, union quic_addr *addr,
+				  struct quic_conn_id *conn_id, u8 *token,
+				  struct sock *sk)
+{
+	p = quic_put_var(p, id);
+	p = quic_put_var(p, QUIC_PREF_ADDR_LEN + 1 + conn_id->len +
+			    QUIC_CONN_ID_TOKEN_LEN);
+	quic_set_pref_addr(sk, p, addr);
+	p += QUIC_PREF_ADDR_LEN;
+
+	p = quic_put_int(p, conn_id->len, 1);
+	p = quic_put_data(p, conn_id->data, conn_id->len);
+	p = quic_put_data(p, token, QUIC_CONN_ID_TOKEN_LEN);
+	return p;
+}
+
+static inline u64 quic_usec_to_msec(u32 usec)
+{
+	return DIV_ROUND_UP_ULL(usec, 1000);
+}
+
+static inline u64 quic_msec_to_usec(u64 msec)
+{
+	return msec > U32_MAX / 1000 ? U32_MAX : msec * 1000;
+}
+
+/* Construct full encoded transport parameters extension for QUIC connection. */
+int quic_frame_build_transport_params_ext(struct sock *sk,
+					  struct quic_transport_param *params,
+					  u8 *data, u32 *len)
+{
+	struct quic_conn_id_set *id_set = quic_source(sk);
+	struct quic_conn_id *active, *scid, conn_id = {};
+	struct quic_path_group *paths = quic_paths(sk);
+	u8 *p = data, token[QUIC_CONN_ID_TOKEN_LEN];
+	u32 tlen = QUIC_CONN_ID_TOKEN_LEN;
+	bool is_serv = quic_is_serv(sk);
+	struct quic_crypto *crypto;
+	u16 param_id;
+	int err;
+
+	active = quic_conn_id_active(id_set);
+	if (!is_serv)
+		goto out;
+
+	crypto = quic_crypto(sk, QUIC_CRYPTO_INITIAL);
+	/* rfc9000#section-10.3:
+	 *
+	 * A server includes the Destination Connection ID field from the first
+	 * Initial packet it received from the client in the
+	 * original_destination_connection_id transport parameter; if the
+	 * server sent a Retry packet, this refers to the first Initial packet
+	 * received before sending the Retry packet.
+	 */
+	param_id = QUIC_TRANSPORT_PARAM_ORIGINAL_DESTINATION_CONNECTION_ID;
+	p = quic_frame_put_conn_id(p, param_id, &paths->orig_dcid);
+	if (params->stateless_reset) {
+		/* rfc9000#section-10.3:
+		 *
+		 * Servers can also issue a stateless_reset_token transport
+		 * parameter during the handshake that applies to the
+		 * connection ID that it selected during the handshake.
+		 */
+		p = quic_put_var(p, QUIC_TRANSPORT_PARAM_STATELESS_RESET_TOKEN);
+		p = quic_put_var(p, tlen);
+		err = quic_crypto_derive_secret(crypto, active->data,
+						active->len, "stateless_reset",
+						token, tlen);
+		if (err)
+			return err;
+		p = quic_put_data(p, token, tlen);
+	}
+	if (paths->retry) {
+		/* rfc9000#section-10.3:
+		 *
+		 * If it sends a Retry packet, a server also includes the Source
+		 * Connection ID field from the Retry packet in the
+		 * retry_source_connection_id transport parameter.
+		 */
+		param_id = QUIC_TRANSPORT_PARAM_RETRY_SOURCE_CONNECTION_ID;
+		p = quic_frame_put_conn_id(p, param_id, &paths->retry_dcid);
+	}
+	if (paths->pref_addr) {
+		/* Write preferred address parameter with an associated conn ID
+		 * and stateless reset token.
+		 */
+		scid = quic_conn_id_find(id_set, 1);
+		if (!scid) {
+			quic_conn_id_generate(&conn_id);
+			err = quic_conn_id_add(id_set, &conn_id, 1, sk,
+					       GFP_KERNEL);
+			if (err)
+				return err;
+			scid = &conn_id;
+		}
+		err = quic_crypto_derive_secret(crypto, scid->data, scid->len,
+						"stateless_reset", token, tlen);
+		if (err)
+			return err;
+		param_id = QUIC_TRANSPORT_PARAM_PREFERRED_ADDRESS;
+		p = quic_frame_put_address(p, param_id,
+					   quic_path_saddr(paths, 1), scid,
+					   token, sk);
+	}
+
+out:
+	/* rfc9000#section-10.3:
+	 *
+	 * Each endpoint includes the value of the Source Connection ID field
+	 * from the first Initial packet it sent in the
+	 * initial_source_connection_id transport parameter.
+	 */
+	param_id = QUIC_TRANSPORT_PARAM_INITIAL_SOURCE_CONNECTION_ID;
+	p = quic_frame_put_conn_id(p, param_id, active);
+	param_id = QUIC_TRANSPORT_PARAM_INITIAL_MAX_STREAM_DATA_BIDI_LOCAL;
+	if (params->max_stream_data_bidi_local)
+		p = quic_put_param(p, param_id,
+				   params->max_stream_data_bidi_local);
+	param_id = QUIC_TRANSPORT_PARAM_INITIAL_MAX_STREAM_DATA_BIDI_REMOTE;
+	if (params->max_stream_data_bidi_remote)
+		p = quic_put_param(p, param_id,
+				   params->max_stream_data_bidi_remote);
+	param_id = QUIC_TRANSPORT_PARAM_INITIAL_MAX_STREAM_DATA_UNI;
+	if (params->max_stream_data_uni)
+		p = quic_put_param(p, param_id, params->max_stream_data_uni);
+	if (params->max_data)
+		p = quic_put_param(p, QUIC_TRANSPORT_PARAM_INITIAL_MAX_DATA,
+				   params->max_data);
+	param_id = QUIC_TRANSPORT_PARAM_INITIAL_MAX_STREAMS_BIDI;
+	if (params->max_streams_bidi)
+		p = quic_put_param(p, param_id, params->max_streams_bidi);
+	param_id = QUIC_TRANSPORT_PARAM_INITIAL_MAX_STREAMS_UNI;
+	if (params->max_streams_uni)
+		p = quic_put_param(p, param_id, params->max_streams_uni);
+	if (params->max_udp_payload_size != QUIC_MAX_UDP_PAYLOAD)
+		p = quic_put_param(p, QUIC_TRANSPORT_PARAM_MAX_UDP_PAYLOAD_SIZE,
+				   params->max_udp_payload_size);
+	if (params->ack_delay_exponent != QUIC_DEF_ACK_DELAY_EXPONENT)
+		p = quic_put_param(p, QUIC_TRANSPORT_PARAM_ACK_DELAY_EXPONENT,
+				   params->ack_delay_exponent);
+	param_id = QUIC_TRANSPORT_PARAM_DISABLE_ACTIVE_MIGRATION;
+	if (params->disable_active_migration) {
+		p = quic_put_var(p, param_id);
+		p = quic_put_var(p, 0);
+	}
+	param_id = QUIC_TRANSPORT_PARAM_DISABLE_1RTT_ENCRYPTION;
+	if (params->disable_1rtt_encryption) {
+		p = quic_put_var(p, param_id);
+		p = quic_put_var(p, 0);
+	}
+	param_id = QUIC_TRANSPORT_PARAM_VERSION_INFORMATION;
+	if (!params->disable_compatible_version &&
+	    (!is_serv || !quic_outq(sk)->disable_compatible_version))
+		p = quic_frame_put_version_info(p, param_id,
+						quic_packet(sk)->version);
+	if (params->grease_quic_bit) {
+		p = quic_put_var(p, QUIC_TRANSPORT_PARAM_GREASE_QUIC_BIT);
+		p = quic_put_var(p, 0);
+	}
+	if (params->max_ack_delay != QUIC_DEF_ACK_DELAY)
+		p = quic_put_param(p, QUIC_TRANSPORT_PARAM_MAX_ACK_DELAY,
+				   quic_usec_to_msec(params->max_ack_delay));
+	if (params->max_idle_timeout)
+		p = quic_put_param(p, QUIC_TRANSPORT_PARAM_MAX_IDLE_TIMEOUT,
+				   quic_usec_to_msec(params->max_idle_timeout));
+	param_id = QUIC_TRANSPORT_PARAM_ACTIVE_CONNECTION_ID_LIMIT;
+	if (params->active_connection_id_limit &&
+	    params->active_connection_id_limit != QUIC_CONN_ID_LEAST)
+		p = quic_put_param(p, param_id,
+				   params->active_connection_id_limit);
+	param_id = QUIC_TRANSPORT_PARAM_MAX_DATAGRAM_FRAME_SIZE;
+	if (params->max_datagram_frame_size)
+		p = quic_put_param(p, param_id,
+				   params->max_datagram_frame_size);
+	*len = p - data;
+	return 0;
+}
+
+/* Parse a QUIC Connection ID transport parameter. */
+static int quic_frame_get_conn_id(struct quic_conn_id *conn_id, u8 **pp,
+				  u32 *plen)
+{
+	u64 valuelen;
+
+	if (!quic_get_var(pp, plen, &valuelen))
+		return -EINVAL;
+
+	if ((u64)*plen < valuelen || valuelen > QUIC_CONN_ID_MAX_LEN)
+		return -EINVAL;
+
+	memcpy(conn_id->data, *pp, valuelen);
+	conn_id->len = (u8)valuelen;
+
+	*pp += valuelen;
+	*plen -= valuelen;
+	return 0;
+}
+
+#define QUIC_MAX_VERSIONS	16
+
+/* Parse QUIC version information transport parameter. */
+static int quic_frame_get_version_info(u32 *versions, u8 *count, u8 **pp,
+				       u32 *plen, bool is_serv)
+{
+	u64 valuelen, v = 0;
+	u8 n = 0, found = 0;
+	u32 i, total;
+
+	if (!quic_get_var(pp, plen, &valuelen) || !valuelen ||
+	    (u64)*plen < valuelen)
+		return -EINVAL;
+
+	if (valuelen % QUIC_VERSION_LEN)
+		return -EINVAL;
+
+	/* Keep the Chosen Version, the first Available Version (to detect an
+	 * empty list) and the supported ones.
+	 */
+	total = (u32)(valuelen / QUIC_VERSION_LEN);
+	for (i = 0; i < total; i++) {
+		quic_get_int(pp, plen, &v, QUIC_VERSION_LEN);
+		if (!v)
+			return -EINVAL;
+		if (i > 0 && versions[0] == v)
+			found = 1;
+		if (n < QUIC_MAX_VERSIONS &&
+		    (i < 2 || quic_packet_compatible_versions(v)))
+			versions[n++] = v;
+	}
+	*count = n;
+	/* rfc9368#section-4:
+	 *
+	 * If a server receives Version Information where the Chosen Version is
+	 * not included in Available Versions, it MUST treat it as a parsing
+	 * failure.
+	 */
+	if (is_serv && !found)
+		return -EINVAL;
+	return 0;
+}
+
+/* Parse Preferred Address transport parameter. */
+static int quic_frame_get_address(union quic_addr *addr,
+				  struct quic_conn_id *conn_id, u8 *token,
+				  u8 **pp, u32 *plen, struct sock *sk)
+{
+	u64 valuelen, len;
+
+	if (!quic_get_var(pp, plen, &valuelen))
+		return -EINVAL;
+
+	if ((u64)*plen < valuelen || valuelen < QUIC_PREF_ADDR_LEN + 1)
+		return -EINVAL;
+
+	quic_get_pref_addr(sk, addr, pp, plen);
+
+	if (!quic_get_int(pp, plen, &len, 1) ||
+	    !len || len > QUIC_CONN_ID_MAX_LEN)
+		return -EINVAL;
+	if (valuelen != QUIC_PREF_ADDR_LEN + 1 + len + QUIC_CONN_ID_TOKEN_LEN)
+		return -EINVAL;
+
+	conn_id->len = len;
+	if (!quic_get_data(pp, plen, conn_id->data, conn_id->len))
+		return -EINVAL;
+	if (!quic_get_data(pp, plen, token, QUIC_CONN_ID_TOKEN_LEN))
+		return -EINVAL;
+	return 0;
+}
+
+enum {
+	QUIC_TRANSPORT_PARAM_IDX_MAX_DATAGRAM_FRAME_SIZE =
+					QUIC_TRANSPORT_PARAM_MAX + 1,
+	QUIC_TRANSPORT_PARAM_IDX_GREASE_QUIC_BIT,
+	QUIC_TRANSPORT_PARAM_IDX_DISABLE_1RTT_ENCRYPTION,
+	QUIC_TRANSPORT_PARAM_IDX_MAX,
+};
+
+static u32 quic_frame_param_idx(u64 param)
+{
+	if (param <= QUIC_TRANSPORT_PARAM_MAX)
+		return param;
+
+	if (param == QUIC_TRANSPORT_PARAM_MAX_DATAGRAM_FRAME_SIZE)
+		return QUIC_TRANSPORT_PARAM_IDX_MAX_DATAGRAM_FRAME_SIZE;
+	if (param == QUIC_TRANSPORT_PARAM_GREASE_QUIC_BIT)
+		return QUIC_TRANSPORT_PARAM_IDX_GREASE_QUIC_BIT;
+	if (param == QUIC_TRANSPORT_PARAM_DISABLE_1RTT_ENCRYPTION)
+		return QUIC_TRANSPORT_PARAM_IDX_DISABLE_1RTT_ENCRYPTION;
+
+	return QUIC_TRANSPORT_PARAM_IDX_MAX;
+}
+
+/* Parse full encoded transport parameters extension for QUIC connection. */
+int quic_frame_parse_transport_params_ext(struct sock *sk,
+					  struct quic_transport_param *params,
+					  u8 *data, u32 len)
+{
+	u8 *p = data, count, token[QUIC_CONN_ID_TOKEN_LEN];
+	u8 param_seen[QUIC_TRANSPORT_PARAM_IDX_MAX] = {};
+	struct quic_conn_id_set *id_set = quic_dest(sk);
+	struct quic_path_group *paths = quic_paths(sk);
+	u32 idx, versions[QUIC_MAX_VERSIONS] = {};
+	struct quic_conn_id *active, conn_id = {};
+	bool is_serv = quic_is_serv(sk);
+	u64 type, value, valuelen;
+	union quic_addr addr;
+	int err;
+
+	/* Apply default values if the peer omits these transport parameters. */
+	params->max_udp_payload_size = QUIC_MAX_UDP_PAYLOAD;
+	params->ack_delay_exponent = QUIC_DEF_ACK_DELAY_EXPONENT;
+	params->max_ack_delay = QUIC_DEF_ACK_DELAY;
+	params->active_connection_id_limit = QUIC_CONN_ID_LEAST;
+	params->disable_compatible_version = 1;
+
+	active = quic_conn_id_active(id_set);
+	while (len > 0) {
+		if (!quic_get_var(&p, &len, &type))
+			return -EINVAL;
+
+		/* rfc9000#section-7.4:
+		 *
+		 * An endpoint MUST NOT send a parameter more than once in a
+		 * given transport parameters extension. An endpoint SHOULD
+		 * treat receipt of duplicate transport parameters as a
+		 * connection error of type TRANSPORT_PARAMETER_ERROR.
+		 */
+		idx = quic_frame_param_idx(type);
+		if (idx != QUIC_TRANSPORT_PARAM_IDX_MAX) {
+			if (param_seen[idx])
+				return -EINVAL;
+			param_seen[idx] = 1;
+		}
+
+		switch (type) {
+		case QUIC_TRANSPORT_PARAM_ORIGINAL_DESTINATION_CONNECTION_ID:
+			if (is_serv)
+				return -EINVAL;
+			err = quic_frame_get_conn_id(&conn_id, &p, &len);
+			if (err)
+				return err;
+			/* Validate original_destination_connection_id sent by
+			 * the server.
+			 */
+			if (quic_conn_id_cmp(&paths->orig_dcid, &conn_id))
+				return -EINVAL;
+			break;
+		case QUIC_TRANSPORT_PARAM_RETRY_SOURCE_CONNECTION_ID:
+			if (is_serv || !paths->retry)
+				return -EINVAL;
+			err = quic_frame_get_conn_id(&conn_id, &p, &len);
+			if (err)
+				return err;
+			/* Validate retry_source_connection_id sent by the
+			 * server.
+			 */
+			if (quic_conn_id_cmp(&paths->retry_dcid, &conn_id))
+				return -EINVAL;
+			break;
+		case QUIC_TRANSPORT_PARAM_INITIAL_SOURCE_CONNECTION_ID:
+			err = quic_frame_get_conn_id(&conn_id, &p, &len);
+			if (err)
+				return err;
+			/* Validate initial_source_connection_id sent by the
+			 * peer.
+			 */
+			if (quic_conn_id_cmp(active, &conn_id))
+				return -EINVAL;
+			break;
+		case QUIC_TRANSPORT_PARAM_INITIAL_MAX_STREAM_DATA_BIDI_LOCAL:
+			if (!quic_get_param(&params->max_stream_data_bidi_local,
+					    &p, &len))
+				return -EINVAL;
+			break;
+		case QUIC_TRANSPORT_PARAM_INITIAL_MAX_STREAM_DATA_BIDI_REMOTE:
+			if (!quic_get_param(&value, &p, &len))
+				return -EINVAL;
+			params->max_stream_data_bidi_remote = value;
+			break;
+		case QUIC_TRANSPORT_PARAM_INITIAL_MAX_STREAM_DATA_UNI:
+			if (!quic_get_param(&params->max_stream_data_uni, &p,
+					    &len))
+				return -EINVAL;
+			break;
+		case QUIC_TRANSPORT_PARAM_INITIAL_MAX_DATA:
+			if (!quic_get_param(&params->max_data, &p, &len))
+				return -EINVAL;
+			break;
+		case QUIC_TRANSPORT_PARAM_INITIAL_MAX_STREAMS_BIDI:
+			if (!quic_get_param(&value, &p, &len))
+				return -EINVAL;
+			if (value > QUIC_MAX_STREAMS_LIMIT)
+				return -EINVAL;
+			params->max_streams_bidi = min(value, QUIC_MAX_STREAMS);
+			break;
+		case QUIC_TRANSPORT_PARAM_INITIAL_MAX_STREAMS_UNI:
+			if (!quic_get_param(&value, &p, &len))
+				return -EINVAL;
+			if (value > QUIC_MAX_STREAMS_LIMIT)
+				return -EINVAL;
+			params->max_streams_uni = min(value, QUIC_MAX_STREAMS);
+			break;
+		case QUIC_TRANSPORT_PARAM_MAX_IDLE_TIMEOUT:
+			if (!quic_get_param(&value, &p, &len))
+				return -EINVAL;
+			value = quic_msec_to_usec(value);
+			if (value && value < QUIC_MIN_IDLE_TIMEOUT)
+				value = QUIC_MIN_IDLE_TIMEOUT;
+			params->max_idle_timeout = value;
+			break;
+		case QUIC_TRANSPORT_PARAM_MAX_UDP_PAYLOAD_SIZE:
+			if (!quic_get_param(&value, &p, &len))
+				return -EINVAL;
+			if (value < QUIC_MIN_UDP_PAYLOAD)
+				return -EINVAL;
+			if (value > QUIC_MAX_UDP_PAYLOAD)
+				value = QUIC_MAX_UDP_PAYLOAD;
+			params->max_udp_payload_size = value;
+			break;
+		case QUIC_TRANSPORT_PARAM_ACK_DELAY_EXPONENT:
+			if (!quic_get_param(&value, &p, &len))
+				return -EINVAL;
+			if (value > QUIC_MAX_ACK_DELAY_EXPONENT)
+				return -EINVAL;
+			params->ack_delay_exponent = value;
+			break;
+		case QUIC_TRANSPORT_PARAM_DISABLE_ACTIVE_MIGRATION:
+			if (!quic_get_var(&p, &len, &valuelen))
+				return -EINVAL;
+			if (valuelen)
+				return -EINVAL;
+			params->disable_active_migration = 1;
+			break;
+		case QUIC_TRANSPORT_PARAM_DISABLE_1RTT_ENCRYPTION:
+			if (!quic_get_var(&p, &len, &valuelen) ||
+			    (u64)len < valuelen)
+				return -EINVAL;
+			if (!is_serv && valuelen)
+				return -EINVAL;
+			params->disable_1rtt_encryption = 1;
+			len -= valuelen;
+			p += valuelen;
+			break;
+		case QUIC_TRANSPORT_PARAM_GREASE_QUIC_BIT:
+			if (!quic_get_var(&p, &len, &valuelen))
+				return -EINVAL;
+			if (valuelen)
+				return -EINVAL;
+			params->grease_quic_bit = 1;
+			break;
+		case QUIC_TRANSPORT_PARAM_MAX_ACK_DELAY:
+			if (!quic_get_param(&value, &p, &len))
+				return -EINVAL;
+			value = quic_msec_to_usec(value);
+			if (value >= QUIC_MAX_ACK_DELAY)
+				return -EINVAL;
+			params->max_ack_delay = value;
+			break;
+		case QUIC_TRANSPORT_PARAM_ACTIVE_CONNECTION_ID_LIMIT:
+			if (!quic_get_param(&value, &p, &len))
+				return -EINVAL;
+			if (value < QUIC_CONN_ID_LEAST)
+				return -EINVAL;
+			if (value > QUIC_CONN_ID_LIMIT)
+				value = QUIC_CONN_ID_LIMIT;
+			params->active_connection_id_limit = value;
+			break;
+		case QUIC_TRANSPORT_PARAM_MAX_DATAGRAM_FRAME_SIZE:
+			if (!quic_get_param(&value, &p, &len))
+				return -EINVAL;
+			if (value && value > QUIC_PATH_MAX_PMTU)
+				value = QUIC_PATH_MAX_PMTU;
+			params->max_datagram_frame_size = value;
+			break;
+		case QUIC_TRANSPORT_PARAM_STATELESS_RESET_TOKEN:
+			if (is_serv)
+				return -EINVAL;
+			if (!quic_get_var(&p, &len, &valuelen) ||
+			    (u64)len < valuelen ||
+			    valuelen != QUIC_CONN_ID_TOKEN_LEN)
+				return -EINVAL;
+			quic_conn_id_set_token(active, p);
+			params->stateless_reset = 1;
+			len -= valuelen;
+			p += valuelen;
+			break;
+		case QUIC_TRANSPORT_PARAM_VERSION_INFORMATION:
+			err = quic_frame_get_version_info(versions, &count, &p,
+							  &len, is_serv);
+			if (err)
+				return err;
+			err = quic_packet_select_version(sk, versions, count);
+			if (err)
+				return err;
+			params->disable_compatible_version = 0;
+			break;
+		case QUIC_TRANSPORT_PARAM_PREFERRED_ADDRESS:
+			if (is_serv)
+				return -EINVAL;
+			err = quic_frame_get_address(&addr, &conn_id, token, &p,
+						     &len, sk);
+			if (err)
+				return err;
+			err = quic_conn_id_add(id_set, &conn_id, 1, token,
+					       GFP_KERNEL);
+			if (err)
+				return err;
+			/* Mark and set preferred address if it's valid and
+			 * differs from the original.
+			 */
+			if (addr.v4.sin_port &&
+			    !quic_cmp_sk_addr(sk, quic_path_daddr(paths, 0),
+					      &addr)) {
+				paths->pref_addr = 1;
+				quic_path_set_daddr(paths, 1, &addr);
+			}
+			break;
+		default:
+			/* Ignore unknown parameter. */
+			if (!quic_get_var(&p, &len, &valuelen) ||
+			    (u64)len < valuelen)
+				return -EINVAL;
+			len -= valuelen;
+			p += valuelen;
+			break;
+		}
+	}
+
+	/* rfc9000#section-7.3:
+	 *
+	 * An endpoint MUST treat the absence of the
+	 * initial_source_connection_id transport parameter from either
+	 * endpoint or the absence of the original_destination_connection_id
+	 * transport parameter from the server as a connection error of type
+	 * TRANSPORT_PARAMETER_ERROR.
+	 *
+	 * An endpoint MUST treat absence of the retry_source_connection_id
+	 * transport parameter from the server after receiving a Retry packet,
+	 * as a connection error of type TRANSPORT_PARAMETER_ERROR or
+	 * PROTOCOL_VIOLATION.
+	 */
+	type = QUIC_TRANSPORT_PARAM_INITIAL_SOURCE_CONNECTION_ID;
+	if (!param_seen[quic_frame_param_idx(type)])
+		return -EINVAL;
+	if (!is_serv) {
+		if (paths->retry) {
+			type = QUIC_TRANSPORT_PARAM_RETRY_SOURCE_CONNECTION_ID;
+			if (!param_seen[quic_frame_param_idx(type)])
+				return -EINVAL;
+		}
+		type = QUIC_TRANSPORT_PARAM_ORIGINAL_DESTINATION_CONNECTION_ID;
+		if (!param_seen[quic_frame_param_idx(type)])
+			return -EINVAL;
+		/* rfc9368#section-4: a client reacting to a Version Negotiation
+		 * packet MUST NOT complete the handshake if version_information
+		 * is missing. rfc9368#section-8 exempts QUIC v1.
+		 */
+		type = QUIC_TRANSPORT_PARAM_VERSION_INFORMATION;
+		if (paths->version &&
+		    quic_packet(sk)->version != QUIC_VERSION_V1 &&
+		    !param_seen[quic_frame_param_idx(type)])
+			return -EPROTONOSUPPORT;
+	}
+	return 0;
+}
diff --git a/net/quic/frame.h b/net/quic/frame.h
index 1d255a29bd8a..04f5ab0de05b 100644
--- a/net/quic/frame.h
+++ b/net/quic/frame.h
@@ -209,6 +209,12 @@ static inline void quic_frame_rx_trim(struct quic_frame *frame, u16 overlap)
 	frame->offset += overlap;
 }
 
+int quic_frame_build_transport_params_ext(struct sock *sk,
+					  struct quic_transport_param *params,
+					  u8 *data, u32 *len);
+int quic_frame_parse_transport_params_ext(struct sock *sk,
+					  struct quic_transport_param *params,
+					  u8 *data, u32 len);
 int quic_frame_stream_append(struct sock *sk, struct quic_frame *frame,
 			     struct quic_msginfo *info, bool pack);
 
diff --git a/net/quic/packet.c b/net/quic/packet.c
index 476cdb1e7d70..42a7017ee680 100644
--- a/net/quic/packet.c
+++ b/net/quic/packet.c
@@ -150,6 +150,100 @@ static int quic_packet_version_change(struct sock *sk,
 	return 0;
 }
 
+static bool quic_packet_version_compatible(u32 version, u32 chosen)
+{
+	u32 *versions, i;
+
+	versions = quic_packet_compatible_versions(version);
+	if (!versions)
+		return false;
+
+	for (i = 1; versions[i]; i++)
+		if (versions[i] == chosen)
+			return true;
+	return false;
+}
+
+/* Select the best compatible QUIC version from offered list.
+ *
+ * Considers the local preferred version, currently chosen version, and
+ * versions offered by the peer. Selects the best compatible version based on
+ * client/server role and updates the connection version accordingly.
+ */
+int quic_packet_select_version(struct sock *sk, u32 *versions, u8 count)
+{
+	u32 version, preferred, original, chosen, best = 0;
+	struct quic_path_group *paths = quic_paths(sk);
+	u8 i, pref_found = 0, ch_found = 0;
+	int err = -EPROTONOSUPPORT;
+
+	preferred = quic_outq(sk)->version;
+	original = quic_inq(sk)->version;
+	version = quic_packet(sk)->version;
+	chosen = versions[0];
+
+	for (i = 1; i < count; i++) {
+		if (!quic_packet_compatible_versions(versions[i]))
+			continue;
+		if (preferred == versions[i])
+			pref_found = 1;
+		if (chosen == versions[i])
+			ch_found = 1;
+		if (best < versions[i]) /* Track highest offered version. */
+			best = versions[i];
+	}
+	if (!pref_found && !ch_found && !best)
+		return err;
+
+	/* rfc9368#section-4:
+	 *
+	 * When the server then processes the client's Version Information, the
+	 * server MUST validate that the client's Chosen Version matches the
+	 * version in use for the connection.
+	 *
+	 * In particular, since the client can be made aware of the Negotiated
+	 * Version by the QUIC long header version during compatible version
+	 * negotiation, clients MUST validate that the server's Chosen Version
+	 * is equal to the Negotiated Version
+	 */
+	if (chosen != version)
+		return err;
+
+	if (quic_is_serv(sk)) {
+		/* Server prefers preferred version over chosen. */
+		if (pref_found)
+			best = preferred;
+		else if (ch_found)
+			best = chosen;
+	} else {
+		/* If a client receives Version Information where the server's
+		 * Chosen Version was not sent by the client as part of its
+		 * Available Versions, the client MUST close the connection with
+		 * a version negotiation error.
+		 */
+		if (!quic_packet_version_compatible(original, chosen))
+			return err;
+		if (quic_paths(sk)->version) {
+			/* The set includes the Negotiated Version, which is
+			 * 'chosen' (checked above).
+			 */
+			if (best > chosen)
+				return err;
+		}
+		/* Client prefers chosen version over preferred. */
+		if (ch_found)
+			best = chosen;
+		else if (pref_found)
+			best = preferred;
+	}
+
+	if (version == best)
+		return 0;
+
+	/* Change to selected best version. */
+	return quic_packet_version_change(sk, quic_path_orig_dcid(paths), best);
+}
+
 /* Extracts a QUIC token from a buffer in the Client Initial packet. */
 static int quic_packet_get_token(struct quic_data *token, u8 **pp, u32 *plen)
 {
diff --git a/net/quic/packet.h b/net/quic/packet.h
index f0f02b5b5576..53b3306eec73 100644
--- a/net/quic/packet.h
+++ b/net/quic/packet.h
@@ -122,6 +122,7 @@ void quic_packet_flush(struct sock *sk);
 void quic_packet_init(struct sock *sk);
 void quic_packet_free(struct sock *sk);
 
+int quic_packet_select_version(struct sock *sk, u32 *versions, u8 count);
 u32 *quic_packet_compatible_versions(u32 version);
 
 void quic_packet_rcv_err_pmtu(struct sock *sk);
diff --git a/net/quic/socket.c b/net/quic/socket.c
index 4eeb94256576..8b94432d08e2 100644
--- a/net/quic/socket.c
+++ b/net/quic/socket.c
@@ -2310,6 +2310,214 @@ static int quic_sock_set_session_ticket(struct sock *sk, u8 *data, u32 len)
 	return quic_data_dup(quic_ticket(sk), data, len, GFP_KERNEL);
 }
 
+static int quic_sock_set_transport_params_ext(struct sock *sk, u8 *p, u32 len)
+{
+	struct quic_transport_param param = {};
+	u32 errcode;
+	int err;
+
+	if (!quic_is_establishing(sk))
+		return -EINVAL;
+
+	param.remote = 1;
+	err = quic_frame_parse_transport_params_ext(sk, &param, p, len);
+	if (err) {
+		if (err == -EBUSY)
+			return err;
+		errcode = QUIC_TRANSPORT_ERROR_TRANSPORT_PARAM;
+		if (err == -EPROTONOSUPPORT)
+			errcode = QUIC_TRANSPORT_ERROR_VERSION_NEGOTIATION;
+		quic_outq_transmit_close(sk, 0, errcode, QUIC_CRYPTO_INITIAL);
+		return err;
+	}
+
+	quic_sock_apply_transport_param(sk, &param);
+	return 0;
+}
+
+static int quic_sock_set_crypto_secret(struct sock *sk, void *kopt, u32 len)
+{
+	struct quic_path_group *paths = quic_paths(sk);
+	struct quic_packet *packet = quic_packet(sk);
+	struct quic_outqueue *outq = quic_outq(sk);
+	struct quic_inqueue *inq = quic_inq(sk);
+	struct quic_crypto_secret s = {};
+	struct quic_crypto *crypto;
+	struct sk_buff_head tmpq;
+	struct quic_frame *pos;
+	gfp_t gfp = GFP_KERNEL;
+	struct sk_buff *skb;
+	union quic_addr *a;
+	bool cork = false;
+	int err;
+
+	if (!quic_is_establishing(sk))
+		return -EINVAL;
+
+	quic_copy_common(&s, sizeof(s), kopt, len);
+
+	/* Accept only supported levels: Handshake, 0-RTT (Early), or 1-RTT
+	 * (App).  The initial secret was already derived in-kernel using the
+	 * original destination connection ID.
+	 */
+	if (s.level != QUIC_CRYPTO_APP &&
+	    s.level != QUIC_CRYPTO_EARLY &&
+	    s.level != QUIC_CRYPTO_HANDSHAKE) {
+		memzero_explicit(s.secret, sizeof(s.secret));
+		return -EINVAL;
+	}
+
+	crypto = quic_crypto(sk, s.level);
+	if ((s.send ? crypto->send_ready : crypto->recv_ready)) {
+		memzero_explicit(s.secret, sizeof(s.secret));
+		return -EINVAL;
+	}
+
+	/* Install keys into the crypto context. */
+	err = quic_crypto_set_secret(crypto, &s, packet->version);
+	memzero_explicit(s.secret, sizeof(s.secret));
+	if (err)
+		return err;
+
+	if (s.level != QUIC_CRYPTO_APP) {
+		if (s.send) { /* 0-RTT or Handshake send key is ready. */
+			/* If 0-RTT send key is ready, set data_level to EARLY.
+			 * This allows quic_outq_transmit_stream() to emit
+			 * stream frames in 0-RTT packets.
+			 */
+			if (s.level == QUIC_CRYPTO_EARLY) {
+				outq->data_level = QUIC_CRYPTO_EARLY;
+				quic_outq_transmit(sk, gfp);
+			}
+			return 0;
+		}
+		/* 0-RTT or Handshake receive key is ready; decrypt and process
+		 * all buffered 0-RTT or Handshake packets.
+		 */
+		__skb_queue_head_init(&tmpq);
+		skb_queue_splice_init(&packet->backlog_list, &tmpq);
+		while ((skb = __skb_dequeue(&tmpq)) != NULL)
+			quic_packet_process(sk, skb, gfp);
+		/* quic_packet_process() may close socket. */
+		if (quic_is_closed(sk))
+			return -EPIPE;
+		return 0;
+	}
+
+	if (s.send) {
+		/* App send key is ready, set data_level to APP. This allows
+		 * quic_outq_transmit_stream() to emit stream frames in 1-RTT
+		 * packets.
+		 */
+		outq->data_level = QUIC_CRYPTO_APP;
+		if (!crypto->recv_ready)
+			return 0;
+		/* Both send and receive keys are ready; handshake complete. */
+		goto done;
+	}
+
+	/* Free previously stored TLS session ticket and QUIC token data,
+	 * allowing reception of fresh NewSessionTicket message and regular
+	 * token in NEW_TOKEN frames from the peer during handshake completion.
+	 */
+	quic_data_free(quic_ticket(sk));
+	quic_data_free(quic_token(sk));
+	if (!list_empty(&inq->early_list)) {
+		/* If any 0-RTT data was buffered (early_list), move it to the
+		 * main receive list (recv_list) so it becomes available to the
+		 * application.
+		 */
+		list_for_each_entry(pos, &inq->early_list, list)
+			inq->unread_bytes += pos->bytes;
+		list_splice_init(&inq->early_list, &inq->recv_list);
+		sk->sk_data_ready(sk);
+	}
+	/* App receive key is ready; decrypt and process all buffered App/1-RTT
+	 * packets.
+	 */
+	__skb_queue_head_init(&tmpq);
+	skb_queue_splice_init(&packet->backlog_list, &tmpq);
+	while ((skb = __skb_dequeue(&tmpq)) != NULL)
+		quic_packet_process(sk, skb, gfp);
+	if (quic_is_closed(sk)) /* quic_packet_process() may close socket. */
+		return -EPIPE;
+
+	if (!crypto->send_ready)
+		return 0;
+done:
+	/* Both send and receive keys are ready; handshake complete. */
+	if (!quic_is_serv(sk)) {
+		/* Userspace may set app crypto secret before sending handshake
+		 * crypto data. Cork app-level frames if no handshake data has
+		 * been sent yet to avoid flushing them before handshake msgs.
+		 */
+		cork = !quic_crypto(sk, QUIC_CRYPTO_HANDSHAKE)->send_offset;
+		if (!paths->pref_addr)
+			goto out;
+		/* The peer offered a preferred address (stored in path 1).
+		 * Route the new path and set its local address, leaving
+		 * pref_addr set for handshake-done probing; the failure paths
+		 * below clear it to ignore the preferred address.
+		 */
+		if (quic_packet_config(sk, QUIC_CRYPTO_APP, 1)) {
+			paths->pref_addr = 0; /* Ignore preferred address. */
+			goto out;
+		}
+		/* If the local address for new path is different from the
+		 * current one, bind to the new address.
+		 */
+		a = quic_path_saddr(paths, 1);
+		a->v4.sin_port = quic_path_saddr(paths, 0)->v4.sin_port;
+		if (!quic_cmp_sk_addr(sk, quic_path_saddr(paths, 0), a)) {
+			a->v4.sin_port = 0;
+			if (quic_path_bind(sk, paths, 1)) {
+				/* Ignore preferred address. */
+				paths->pref_addr = 0;
+				goto out;
+			}
+		}
+		goto out;
+	}
+
+	/* Clean up transmitted handshake packets and disable handshake keys. */
+	quic_outq_space_discard(sk, QUIC_CRYPTO_HANDSHAKE, gfp);
+	if (paths->pref_addr) {
+		/* If a preferred address is set, bind to it to allow client
+		 * use at any time.
+		 */
+		err = quic_path_bind(sk, paths, 1);
+		if (err)
+			goto err;
+	}
+
+	/* Send NEW_TOKEN and HANDSHAKE_DONE frames (server only). */
+	err = quic_outq_transmit_frame(sk, QUIC_FRAME_NEW_TOKEN, NULL, 0, true,
+				       gfp);
+	if (err)
+		goto err;
+	err = quic_outq_transmit_frame(sk, QUIC_FRAME_HANDSHAKE_DONE, NULL, 0,
+				       true, gfp);
+	if (err)
+		goto err;
+out:
+	quic_crypto_discard(quic_crypto(sk, QUIC_CRYPTO_EARLY));
+	/* Send NEW_CONNECTION_ID frames to reach maximum connection IDs. */
+	err = quic_outq_transmit_new_conn_id(sk, 0, 0, cork, gfp);
+	if (err)
+		goto err;
+	/* Enter established state, and start PLPMTUD timer. */
+	quic_set_state(sk, QUIC_SS_ESTABLISHED);
+	quic_timer_start(sk, QUIC_TIMER_PMTU, paths->plpmtud_interval);
+	/* The server is confirmed now; arm the 1-RTT PTO. */
+	if (quic_is_serv(sk))
+		quic_outq_update_loss_timer(sk);
+	return 0;
+err:
+	quic_outq_transmit_close(sk, 0, QUIC_TRANSPORT_ERROR_INTERNAL,
+				 QUIC_CRYPTO_APP);
+	return err;
+}
+
 /**
  * quic_do_setsockopt - set a QUIC socket option
  * @sk: socket to configure
@@ -2375,6 +2583,14 @@ int quic_do_setsockopt(struct sock *sk, int optname, sockptr_t optval,
 	case QUIC_SOCKOPT_SESSION_TICKET:
 		retval = quic_sock_set_session_ticket(sk, kopt, optlen);
 		break;
+	case QUIC_SOCKOPT_TRANSPORT_PARAM_EXT:
+		retval = quic_sock_set_transport_params_ext(sk, kopt, optlen);
+		break;
+	case QUIC_SOCKOPT_CRYPTO_SECRET:
+		retval = quic_sock_set_crypto_secret(sk, kopt, optlen);
+		if (kopt)
+			memzero_explicit(kopt, optlen);
+		break;
 	default:
 		retval = -ENOPROTOOPT;
 		break;
@@ -2638,6 +2854,35 @@ static int quic_sock_get_session_ticket(struct sock *sk, u32 len,
 	return err;
 }
 
+#define QUIC_TP_EXT_MAX_LEN	512
+
+static int quic_sock_get_transport_params_ext(struct sock *sk, u32 len,
+					      sockptr_t optval,
+					      sockptr_t optlen)
+{
+	struct quic_transport_param param = {};
+	u8 data[QUIC_TP_EXT_MAX_LEN];
+	u32 datalen = 0;
+	int err;
+
+	if (!quic_is_establishing(sk))
+		return -EINVAL;
+
+	quic_sock_fetch_transport_param(sk, &param);
+
+	err = quic_frame_build_transport_params_ext(sk, &param, data, &datalen);
+	if (err)
+		return err;
+	if (len < datalen)
+		return -EINVAL;
+	len = datalen;
+
+	if (copy_to_sockptr(optlen, &len, sizeof(len)) ||
+	    copy_to_sockptr(optval, data, len))
+		return -EFAULT;
+	return 0;
+}
+
 /**
  * quic_do_getsockopt - get a QUIC socket option
  * @sk: socket to query
@@ -2690,6 +2935,10 @@ int quic_do_getsockopt(struct sock *sk, int optname, sockptr_t optval,
 	case QUIC_SOCKOPT_SESSION_TICKET:
 		retval = quic_sock_get_session_ticket(sk, len, optval, optlen);
 		break;
+	case QUIC_SOCKOPT_TRANSPORT_PARAM_EXT:
+		retval = quic_sock_get_transport_params_ext(sk, len, optval,
+							    optlen);
+		break;
 	default:
 		retval = -ENOPROTOOPT;
 		break;
diff --git a/net/quic/stream.c b/net/quic/stream.c
index 5a0643c6868d..23501959751c 100644
--- a/net/quic/stream.c
+++ b/net/quic/stream.c
@@ -215,8 +215,7 @@ bool quic_stream_id_exceeds(struct quic_stream_table *streams, s64 stream_id,
 		stream_id -= streams->send.next_uni_stream_id;
 		nstreams = quic_stream_id_to_streams(stream_id);
 
-		return nstreams + streams->send.streams_uni >
-		       streams->send.max_streams_uni;
+		return nstreams + streams->send.streams_uni > QUIC_MAX_STREAMS;
 	}
 
 	if (stream_id > streams->send.max_bidi_stream_id)
@@ -224,8 +223,7 @@ bool quic_stream_id_exceeds(struct quic_stream_table *streams, s64 stream_id,
 	stream_id -= streams->send.next_bidi_stream_id;
 	nstreams = quic_stream_id_to_streams(stream_id);
 
-	return nstreams + streams->send.streams_bidi >
-	       streams->send.max_streams_bidi;
+	return nstreams + streams->send.streams_bidi > QUIC_MAX_STREAMS;
 }
 
 /* Get or create a send or recv stream by ID. Requires sock lock held. */
-- 
2.47.1

