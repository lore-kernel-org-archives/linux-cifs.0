Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797120337;
	b=ZyNzHpAh+MGPsFcofwwnhSy+RM/gnBhoCzkw2A0nb/sv6gk8U7dtGuKq3+3pzWFMHjG8
	 bDkrSJvCDahbYP5Io0KbUyVfanCX1QtW4fi65uWP/PBQrfYQrELCLBrOy9V6/Z7fga4U2
	 ZVMmWWZj5b93PbdUOkWAoGfGCAUr1q7dHikeXiJDacYm3ZKJUxZm8l6NwQgC8ltqHQ7Jr
	 zTzbin5n5vPFsH8qNX68jZ8pCz8VsJu7xeVMeZRTIvzbkmmx44V/H80r2ohnCakExc9W1
	 6kZ+QlI66wmU00jhwgcwdLwLGoPV/EJKLsJJ8I7p7eiFLDyvtWjwsZiylbJ+RNrr5Vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797120337;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=ltOoey1CucmAE3Gx8lLTUnSOV8OkMsENtySES6yl5cA=;
	b=n/3x9XL4POG3KQrFxDXf6Vhea8Vzk9TCoLsc4aCZazRU42ANLXiZ0EfcDwc7zDFS2Gru
	 tqq+nOiH5rkw/yXorh7a5VauACOpcXs0xgoBCO6158XROko5Mgm6mb4bYMhPexwYoZtoV
	 o3mFnwgUK3i+r6YoR+w6eBrc1lsHmnRCTRxEthvc6ednkL3bqz+k5eeBySs0w5pJbhCCK
	 4xTdnNsvuyR9c/aq0Q63n8PxhcJFvAMHyNqN6jEVuEVb51v+ZBS+PuWV3xnqyftrUp1jj
	 AMxehXuHZHfZneUowPhVdkaO4zRLAYzfdaF6pTdZMCqfCF5dC0rdvkv5OguociYEu5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KzMeEGI+;
	arc=none smtp.remote-ip=209.85.222.172
Received: from mail-qk1-f172.google.com (mail-qk1-f172.google.com [209.85.222.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BC76606A335
	for <linux-cifs@vger.kernel.org>; Sun, 13 Dec 2026 00:05:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0BC76606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KzMeEGI+
Received: by mail-qk1-f172.google.com with SMTP id af79cd13be357-9496317b730so274297085a.1
        for <linux-cifs@vger.kernel.org>; Sat, 12 Dec 2026 16:05:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797120335; x=1797725135; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ltOoey1CucmAE3Gx8lLTUnSOV8OkMsENtySES6yl5cA=;
        b=KzMeEGI+u0YL4u4KfFO2U6RL1Xc6NN5wfWhrZtYy3JOhI6S30hf4CVMTQNb6p0LIfp
         oOJY6FoPVuQfT0iw5c3GXz8rp7MhXEOgFLFUFDKvfh+wXz9O0rgcRSnnFG9OHWt4cDuH
         xPuz9MQrW8ApcXpBWjGfYmyFp+iQsaN8g1bI1gh6CRP4qGK7ZS8h58zxszd1tcWIAVPZ
         uyHN6/nYvPl2vL2Icx91waek64EVr1pw0WTl7NMGk1oFnzC8cqaaffclt1z80lGBUwht
         7fDMzHls1noba0eREulnWCIZF5nnIN19X4iEzonNlHJ3OCf+yKJIjTC2QNHvgSOCmH9X
         56Ng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797120335; x=1797725135;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ltOoey1CucmAE3Gx8lLTUnSOV8OkMsENtySES6yl5cA=;
        b=cQ0XNp5TRoIe3p89WNRx2wjngXRBBBSOJCTqwLOaAUwtt4puF25XL9AESnbHWYojjb
         9s5Fi2Y8QMluJO5rRUnqvd9rBNq1IN2EBIyig7u6hnjm8SqoFL+8NRm8Uzb1eMVEzSoJ
         DtxP0ftIu7fR7gTkw/4+j3262QDiRPA79mAOXdWfA3h3PKW471y4aPwXUXWv4kDIVAIp
         voOBdaYT9RKQis5C1WbudrMR3DJ8lmpnEcs8BbVYd3h4sYQlUhFOI8hx0agxhPOVG2Yk
         oxk1BaGfqs4t45Hx0ZuHVyDGnop5QLDXp2b60elDkbcpTMCNtX35O1L5fHtDJYuznmEj
         caBw==
X-Forwarded-Encrypted: i=1; AL+hErH0kk3hQa2wPmQ9ck1Ox0T8eHH+ROPL5/r/BeMt5MrFKWrRgBgBYw2dioo1j3Autwi6SFiKL24baV5C@vger.kernel.org
X-Gm-Message-State: APuU4Z/q+clbv06jMuVL+MsMYPs19NtRPyHuqaP0MumNKjIXaZTy0QT6
	v5x8g526hc8jfBuJeywdcp/yV4AIkRGtgY1duu7D2i9NwsFNhNk7IrC9
X-Gm-Gg: AZFdTZe/p557aMkFRIU/hNWWzIM7E7MaYxgqwhtumTxAkRypb0MgPPNwQpKrrjKoufE
	NTPxmR94MHODBE6jSA3EZ4tzpFRL3ZX5mi+2yCtWHKPMy4hc56ghCILmh/Ntev5GYCKNw/zHCdQ
	o36hgXnT8nIEsdWv1pduybbHrF0GqFPzA35Qb2iB7drZ3JOt88l9YxhSlh/uAfvvjb/GBcTtAp2
	a/L0/dTA36LSbnqafSfG2hZw1EpB2n73jldCN3kc+Eq0JZkq3zK+MLem71njUQoZBwfOKQpgHPb
	pe28KeJjw7bCKjZkM82Zzfnn5iQW37/8A/fHMLCzL6q1b1ksyo3wSEizBaQRl6eURLs3hzZojGY
	tHHBcbwfhUMeFWCZh3VGpHtAXv7FFzM3+zR6SF4xx4iBAqjTRUlHqMA9DBiyKz5TypyHmKmd0Ac
	038/dUspb5IcFpyPMilC10L/zmp7DkrgP2w1XISN9pg8cgx568nEQcmKtza0a8OBJ2NhXcNWA9s
	zmoFxONR8cK98yvlxMyibyfyxXNu/tF0TOaEcvV24dQ9Y3H9XG9/cuZusr179QMgemb4AA6KLRg
	thTSS+7WmdfTgnE80Y6WpYW340fsFzRtFiiEKCB6zM9ROvtdcpszYuNahtc7IBDJFkV0VAHM0Q2
	UXbdM4skM0QyqXtSlrpSCF2XKlSaoDAsm/x3Y6W7koj75xINqzLgoxK+RUktS5YqgQ8pfjgk=
X-Received: by 2002:a05:620a:40c1:b0:949:6982:3f07 with SMTP id af79cd13be357-94b0032fe6cmr407266285a.32.1797120334883;
        Sat, 12 Dec 2026 16:05:34 -0800 (PST)
Received: from wsfd-netdev58.anl.eng.rdu2.dc.redhat.com ([66.187.232.140])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94c27323300sm19211685a.23.2026.12.12.16.05.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 16:05:33 -0800 (PST)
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
Subject: [PATCH net-next 01/15] quic: add frame encoder and decoder base
Date: Sat, 12 Dec 2026 19:03:46 -0500
Message-ID: <ef047a55f90e2ba56bed55a698747278db4a6587.1797120240.git.lucien.xin@gmail.com>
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

This patch introduces 'quic_frame' to represent QUIC frames and
'quic_frame_ops' to define the associated operations for encoding,
processing, and acknowledgment.

This abstraction sets the foundation for flexible and modular frame
handling. While core operations are defined, actual implementation
will follow in subsequent patches once packet handling and
inqueue/outqueue infrastructure are in place.

The patch introduces hooks for invoking frame-specific logic:

- quic_frame_create(): Invoke the .create operation of the frame.

- quic_frame_process(): Invoke the .process operation of the frame.

- quic_frame_ack(): Invoke the .ack operation of the frame.

To manage frame lifecycles, reference counting is used, supported by

- quic_frame_get(): Increment the reference count of a frame.

- quic_frame_put(): Decrement the reference count of a frame.

- quic_frame_alloc(): Allocate a frame and set its data.

Frames are allocated through quic_frame_alloc(), and a dedicated
kmem_cache (quic_frame_cachep) is added to optimize memory usage.

For STREAM frames, additional data can be appended using

- quic_frame_stream_append(): Append more data to a STREAM frame.

Signed-off-by: Xin Long <lucien.xin@gmail.com>
Signed-off-by: Tyler Fanelli <tfanelli@redhat.com>
Signed-off-by: Ömer Mete Kaya <omermetekaya0@gmail.com>
Signed-off-by: Shardul Bankar <shardul.b@mpiricsoftware.com>
Signed-off-by: Geliang Tang <geliang@kernel.org>
---
Sashiko:
  - Ignore the concern about socket memory exhaustion from
    quic_frame_size() returning 0 for control frames without user bytes.
    These control frames are managed entirely by the kernel, and userspace
    cannot directly queue them. Therefore, an endpoint cannot use control
    frames to create an unbounded amount of unaccounted queued memory.

  - Ignore the concern about out-of-bounds reads when parsing non-linear
    skbs. quic_packet_rcv() always linearizes the skb data before packet
    processing, so frame->data points to a contiguous linear region and
    the loop does not access non-linear fragments directly.

  - Ignore the concern about frame->errcode remaining
    QUIC_TRANSPORT_ERROR_NO_ERROR when frame_process() returns a generic
    error in quic_frame_process() . The error code will be set in a later
    patch if a CONNECTION_CLOSE frame needs to be sent to the peer.

  - Ignore the concern about frame->len underflow in quic_frame_process().
    Each frame parser returns the number of bytes it processed, which
    cannot exceed the remaining frame->len. Therefore, the subtraction
    cannot underflow.

  - Ignore the concern about corrupting outgoing packet state. Although
    quic_packet(sk) returns the packet structure, packet->ack_eliciting is
    only used by the RX path to determine ACK behavior; it does not affect
    outgoing packet construction or cause ACK frames to be treated as
    ack-eliciting.

  - Ignore the concern about missing QUIC_A_P attributes on PING and
    RETIRE_CONNECTION_ID frames. The attribute assignments follow RFC 9000
    Table 3: PADDING, PATH_CHALLENGE, PATH_RESPONSE, and NEW_CONNECTION_ID
    are probing frames, while PING and RETIRE_CONNECTION_ID are not. The
    confusion comes from mixing PMTU probing (e.g., PING + PADDING) with
    connection migration probing, which QUIC_A_P tracks.

  - Ignore the concern about union-field type confusion in
    quic_frame_free(). No TX PADDING frame object is ever created: padding
    is added directly to the packet buffer, and flist is only used by
    STREAM frames. RX frames are always assigned an skb immediately after
    allocation, so there is no reachable path where an RX frame with a NULL
    skb falls through to the TX cleanup path.
---
 net/quic/Makefile   |   2 +-
 net/quic/frame.c    | 758 ++++++++++++++++++++++++++++++++++++++++++++
 net/quic/frame.h    | 208 ++++++++++++
 net/quic/packet.c   |   2 -
 net/quic/protocol.c |  10 +
 net/quic/protocol.h |   1 +
 net/quic/socket.h   |   1 +
 7 files changed, 979 insertions(+), 3 deletions(-)
 create mode 100644 net/quic/frame.c
 create mode 100644 net/quic/frame.h

diff --git a/net/quic/Makefile b/net/quic/Makefile
index 0f903f4a7ff1..23d8b96d202a 100644
--- a/net/quic/Makefile
+++ b/net/quic/Makefile
@@ -6,4 +6,4 @@
 obj-$(CONFIG_IP_QUIC) += quic.o
 
 quic-y := common.o family.o protocol.o socket.o stream.o connid.o path.o \
-	  cong.o pnspace.o crypto.o timer.o packet.o
+	  cong.o pnspace.o crypto.o timer.o packet.o frame.o
diff --git a/net/quic/frame.c b/net/quic/frame.c
new file mode 100644
index 000000000000..b49b8f815361
--- /dev/null
+++ b/net/quic/frame.c
@@ -0,0 +1,758 @@
+// SPDX-License-Identifier: GPL-2.0-or-later
+/* QUIC kernel implementation
+ * (C) Copyright Red Hat Corp. 2023
+ *
+ * This file is part of the QUIC kernel implementation
+ *
+ * Frame creation, processing and acknowledging.
+ *
+ * Written or modified by:
+ *    Xin Long <lucien.xin@gmail.com>
+ */
+
+#include <net/proto_memory.h>
+
+#include "socket.h"
+
+/* ACK Frame {
+ *  Type (i) = 0x02..0x03,
+ *  Largest Acknowledged (i),
+ *  ACK Delay (i),
+ *  ACK Range Count (i),
+ *  First ACK Range (i),
+ *  ACK Range (..) ...,
+ *  [ECN Counts (..)],
+ * }
+ */
+
+static struct quic_frame *
+quic_frame_ack_create(struct sock *sk, void *data, u8 type, gfp_t gfp)
+{
+	return NULL;
+}
+
+static struct quic_frame *
+quic_frame_ping_create(struct sock *sk, void *data, u8 type, gfp_t gfp)
+{
+	return NULL;
+}
+
+static struct quic_frame *
+quic_frame_padding_create(struct sock *sk, void *data, u8 type, gfp_t gfp)
+{
+	return NULL;
+}
+
+static struct quic_frame *
+quic_frame_new_token_create(struct sock *sk, void *data, u8 type, gfp_t gfp)
+{
+	return NULL;
+}
+
+/* STREAM Frame {
+ *  Type (i) = 0x08..0x0f,
+ *  Stream ID (i),
+ *  [Offset (i)],
+ *  [Length (i)],
+ *  Stream Data (..),
+ * }
+ */
+
+static struct quic_frame *
+quic_frame_stream_create(struct sock *sk, void *data, u8 type, gfp_t gfp)
+{
+	return NULL;
+}
+
+static struct quic_frame *
+quic_frame_handshake_done_create(struct sock *sk, void *data, u8 type,
+				 gfp_t gfp)
+{
+	return NULL;
+}
+
+static struct quic_frame *
+quic_frame_crypto_create(struct sock *sk, void *data, u8 type, gfp_t gfp)
+{
+	return NULL;
+}
+
+static struct quic_frame *
+quic_frame_retire_conn_id_create(struct sock *sk, void *data, u8 type,
+				 gfp_t gfp)
+{
+	return NULL;
+}
+
+static struct quic_frame *
+quic_frame_new_conn_id_create(struct sock *sk, void *data, u8 type, gfp_t gfp)
+{
+	return NULL;
+}
+
+static struct quic_frame *
+quic_frame_path_response_create(struct sock *sk, void *data, u8 type, gfp_t gfp)
+{
+	return NULL;
+}
+
+static struct quic_frame *
+quic_frame_path_challenge_create(struct sock *sk, void *data, u8 type,
+				 gfp_t gfp)
+{
+	return NULL;
+}
+
+static struct quic_frame *
+quic_frame_reset_stream_create(struct sock *sk, void *data, u8 type, gfp_t gfp)
+{
+	return NULL;
+}
+
+static struct quic_frame *
+quic_frame_stop_sending_create(struct sock *sk, void *data, u8 type, gfp_t gfp)
+{
+	return NULL;
+}
+
+static struct quic_frame *
+quic_frame_max_data_create(struct sock *sk, void *data, u8 type, gfp_t gfp)
+{
+	return NULL;
+}
+
+static struct quic_frame *
+quic_frame_max_stream_data_create(struct sock *sk, void *data, u8 type,
+				  gfp_t gfp)
+{
+	return NULL;
+}
+
+static struct quic_frame *
+quic_frame_max_streams_uni_create(struct sock *sk, void *data, u8 type,
+				  gfp_t gfp)
+{
+	return NULL;
+}
+
+static struct quic_frame *
+quic_frame_max_streams_bidi_create(struct sock *sk, void *data, u8 type,
+				   gfp_t gfp)
+{
+	return NULL;
+}
+
+static struct quic_frame *
+quic_frame_connection_close_create(struct sock *sk, void *data, u8 type,
+				   gfp_t gfp)
+{
+	return NULL;
+}
+
+static struct quic_frame *
+quic_frame_data_blocked_create(struct sock *sk, void *data, u8 type, gfp_t gfp)
+{
+	return NULL;
+}
+
+static struct quic_frame *
+quic_frame_stream_data_blocked_create(struct sock *sk, void *data, u8 type,
+				      gfp_t gfp)
+{
+	return NULL;
+}
+
+static struct quic_frame *
+quic_frame_streams_blocked_uni_create(struct sock *sk, void *data, u8 type,
+				      gfp_t gfp)
+{
+	return NULL;
+}
+
+static struct quic_frame *
+quic_frame_streams_blocked_bidi_create(struct sock *sk, void *data, u8 type,
+				       gfp_t gfp)
+{
+	return NULL;
+}
+
+static int quic_frame_crypto_process(struct sock *sk, struct quic_frame *frame,
+				     u8 type, gfp_t gfp)
+{
+	return -EOPNOTSUPP;
+}
+
+static int quic_frame_stream_process(struct sock *sk, struct quic_frame *frame,
+				     u8 type, gfp_t gfp)
+{
+	return -EOPNOTSUPP;
+}
+
+static int quic_frame_ack_process(struct sock *sk, struct quic_frame *frame,
+				  u8 type, gfp_t gfp)
+{
+	return -EOPNOTSUPP;
+}
+
+static int quic_frame_new_conn_id_process(struct sock *sk,
+					  struct quic_frame *frame, u8 type,
+					  gfp_t gfp)
+{
+	return -EOPNOTSUPP;
+}
+
+static int quic_frame_retire_conn_id_process(struct sock *sk,
+					     struct quic_frame *frame, u8 type,
+					     gfp_t gfp)
+{
+	return -EOPNOTSUPP;
+}
+
+static int quic_frame_new_token_process(struct sock *sk,
+					struct quic_frame *frame, u8 type,
+					gfp_t gfp)
+{
+	return -EOPNOTSUPP;
+}
+
+static int quic_frame_handshake_done_process(struct sock *sk,
+					     struct quic_frame *frame, u8 type,
+					     gfp_t gfp)
+{
+	return -EOPNOTSUPP;
+}
+
+static int quic_frame_padding_process(struct sock *sk, struct quic_frame *frame,
+				      u8 type, gfp_t gfp)
+{
+	return -EOPNOTSUPP;
+}
+
+static int quic_frame_ping_process(struct sock *sk, struct quic_frame *frame,
+				   u8 type, gfp_t gfp)
+{
+	return -EOPNOTSUPP;
+}
+
+static int quic_frame_path_challenge_process(struct sock *sk,
+					     struct quic_frame *frame, u8 type,
+					     gfp_t gfp)
+{
+	return -EOPNOTSUPP;
+}
+
+static int quic_frame_reset_stream_process(struct sock *sk,
+					   struct quic_frame *frame, u8 type,
+					   gfp_t gfp)
+{
+	return -EOPNOTSUPP;
+}
+
+static int quic_frame_stop_sending_process(struct sock *sk,
+					   struct quic_frame *frame, u8 type,
+					   gfp_t gfp)
+{
+	return -EOPNOTSUPP;
+}
+
+static int quic_frame_max_data_process(struct sock *sk,
+				       struct quic_frame *frame, u8 type,
+				       gfp_t gfp)
+{
+	return -EOPNOTSUPP;
+}
+
+static int quic_frame_max_stream_data_process(struct sock *sk,
+					      struct quic_frame *frame, u8 type,
+					      gfp_t gfp)
+{
+	return -EOPNOTSUPP;
+}
+
+static int quic_frame_max_streams_uni_process(struct sock *sk,
+					      struct quic_frame *frame,
+					      u8 type, gfp_t gfp)
+{
+	return -EOPNOTSUPP;
+}
+
+static int quic_frame_max_streams_bidi_process(struct sock *sk,
+					       struct quic_frame *frame,
+					       u8 type, gfp_t gfp)
+{
+	return -EOPNOTSUPP;
+}
+
+static int quic_frame_connection_close_process(struct sock *sk,
+					       struct quic_frame *frame,
+					       u8 type, gfp_t gfp)
+{
+	return -EOPNOTSUPP;
+}
+
+static int quic_frame_data_blocked_process(struct sock *sk,
+					   struct quic_frame *frame, u8 type,
+					   gfp_t gfp)
+{
+	return -EOPNOTSUPP;
+}
+
+static int quic_frame_stream_data_blocked_process(struct sock *sk,
+						  struct quic_frame *frame,
+						  u8 type, gfp_t gfp)
+{
+	return -EOPNOTSUPP;
+}
+
+static int quic_frame_streams_blocked_uni_process(struct sock *sk,
+						  struct quic_frame *frame,
+						  u8 type, gfp_t gfp)
+{
+	return -EOPNOTSUPP;
+}
+
+static int quic_frame_streams_blocked_bidi_process(struct sock *sk,
+						   struct quic_frame *frame,
+						   u8 type, gfp_t gfp)
+{
+	return -EOPNOTSUPP;
+}
+
+static int quic_frame_path_response_process(struct sock *sk,
+					    struct quic_frame *frame, u8 type,
+					    gfp_t gfp)
+{
+	return -EOPNOTSUPP;
+}
+
+static struct quic_frame *
+quic_frame_invalid_create(struct sock *sk, void *data, u8 type, gfp_t gfp)
+{
+	return NULL;
+}
+
+static struct quic_frame *
+quic_frame_datagram_create(struct sock *sk, void *data, u8 type, gfp_t gfp)
+{
+	return NULL;
+}
+
+static int quic_frame_invalid_process(struct sock *sk,
+				      struct quic_frame *frame, u8 type,
+				      gfp_t gfp)
+{
+	return -EOPNOTSUPP;
+}
+
+static int quic_frame_datagram_process(struct sock *sk,
+				       struct quic_frame *frame, u8 type,
+				       gfp_t gfp)
+{
+	return -EOPNOTSUPP;
+}
+
+static void quic_frame_padding_ack(struct sock *sk, struct quic_frame *frame,
+				   gfp_t gfp)
+{
+}
+
+static void quic_frame_ping_ack(struct sock *sk, struct quic_frame *frame,
+				gfp_t gfp)
+{
+}
+
+static void quic_frame_ack_ack(struct sock *sk, struct quic_frame *frame,
+			       gfp_t gfp)
+{
+}
+
+static void quic_frame_reset_stream_ack(struct sock *sk,
+					struct quic_frame *frame, gfp_t gfp)
+{
+}
+
+static void quic_frame_stop_sending_ack(struct sock *sk,
+					struct quic_frame *frame, gfp_t gfp)
+{
+}
+
+static void quic_frame_crypto_ack(struct sock *sk, struct quic_frame *frame,
+				  gfp_t gfp)
+{
+}
+
+static void quic_frame_new_token_ack(struct sock *sk, struct quic_frame *frame,
+				     gfp_t gfp)
+{
+}
+
+static void quic_frame_stream_ack(struct sock *sk, struct quic_frame *frame,
+				  gfp_t gfp)
+{
+}
+
+static void quic_frame_max_data_ack(struct sock *sk, struct quic_frame *frame,
+				    gfp_t gfp)
+{
+}
+
+static void quic_frame_max_stream_data_ack(struct sock *sk,
+					   struct quic_frame *frame, gfp_t gfp)
+{
+}
+
+static void quic_frame_max_streams_bidi_ack(struct sock *sk,
+					    struct quic_frame *frame, gfp_t gfp)
+{
+}
+
+static void quic_frame_max_streams_uni_ack(struct sock *sk,
+					   struct quic_frame *frame, gfp_t gfp)
+{
+}
+
+static void quic_frame_data_blocked_ack(struct sock *sk,
+					struct quic_frame *frame, gfp_t gfp)
+{
+}
+
+static void quic_frame_stream_data_blocked_ack(struct sock *sk,
+					       struct quic_frame *frame,
+					       gfp_t gfp)
+{
+}
+
+static void quic_frame_streams_blocked_bidi_ack(struct sock *sk,
+						struct quic_frame *frame,
+						gfp_t gfp)
+{
+}
+
+static void quic_frame_streams_blocked_uni_ack(struct sock *sk,
+					       struct quic_frame *frame,
+					       gfp_t gfp)
+{
+}
+
+static void quic_frame_new_conn_id_ack(struct sock *sk,
+				       struct quic_frame *frame, gfp_t gfp)
+{
+}
+
+static void quic_frame_retire_conn_id_ack(struct sock *sk,
+					  struct quic_frame *frame, gfp_t gfp)
+{
+}
+
+static void quic_frame_path_challenge_ack(struct sock *sk,
+					  struct quic_frame *frame, gfp_t gfp)
+{
+}
+
+static void quic_frame_path_response_ack(struct sock *sk,
+					 struct quic_frame *frame, gfp_t gfp)
+{
+}
+
+static void quic_frame_connection_close_ack(struct sock *sk,
+					    struct quic_frame *frame, gfp_t gfp)
+{
+}
+
+static void quic_frame_handshake_done_ack(struct sock *sk,
+					  struct quic_frame *frame, gfp_t gfp)
+{
+}
+
+static void quic_frame_invalid_ack(struct sock *sk, struct quic_frame *frame,
+				   gfp_t gfp)
+{
+}
+
+static void quic_frame_datagram_ack(struct sock *sk, struct quic_frame *frame,
+				    gfp_t gfp)
+{
+}
+
+#define quic_frame_create_and_process_and_ack(type, attr) \
+	{ \
+		.frame_create	= quic_frame_##type##_create, \
+		.frame_process	= quic_frame_##type##_process, \
+		.frame_ack	= quic_frame_##type##_ack, \
+		.frame_attr	= attr, \
+	}
+
+enum quic_frame_attr {
+	QUIC_A_1	= BIT(QUIC_CRYPTO_APP),       /* Valid at App */
+	QUIC_A_I	= BIT(QUIC_CRYPTO_INITIAL),   /* Valid at Initial */
+	QUIC_A_H	= BIT(QUIC_CRYPTO_HANDSHAKE), /* Valid at Handshake */
+	QUIC_A_0	= BIT(QUIC_CRYPTO_EARLY),     /* Valid at Early */
+	QUIC_A_R	= BIT(QUIC_CRYPTO_MAX),       /* Retransmittable */
+	QUIC_A_P	= BIT(QUIC_CRYPTO_MAX + 1),   /* Probing */
+	QUIC_A_N	= BIT(QUIC_CRYPTO_MAX + 2),   /* Non-ack-eliciting */
+};
+
+/* 12.4. Frames and Frame Types. */
+#define QUIC_A_NP_IH01 (QUIC_A_N | QUIC_A_P | QUIC_A_0 | QUIC_A_H | QUIC_A_I | \
+			QUIC_A_1)
+#define QUIC_A_N__IH01 (QUIC_A_N | QUIC_A_0 | QUIC_A_H | QUIC_A_I | QUIC_A_1)
+#define QUIC_A_N____01 (QUIC_A_N | QUIC_A_0 | QUIC_A_1)
+#define QUIC_A_N__IH_1 (QUIC_A_N | QUIC_A_H | QUIC_A_I | QUIC_A_1)
+#define QUIC_A__PR__01 (QUIC_A_P | QUIC_A_R | QUIC_A_0 | QUIC_A_1)
+#define QUIC_A__P___01 (QUIC_A_P | QUIC_A_0 | QUIC_A_1)
+#define QUIC_A__P____1 (QUIC_A_P | QUIC_A_1)
+#define QUIC_A___RIH_1 (QUIC_A_R | QUIC_A_I | QUIC_A_H | QUIC_A_1)
+#define QUIC_A___R__01 (QUIC_A_R | QUIC_A_0 | QUIC_A_1)
+#define QUIC_A___R___1 (QUIC_A_R | QUIC_A_1)
+#define QUIC_A____IH01 (QUIC_A_0 | QUIC_A_H | QUIC_A_I | QUIC_A_1)
+#define QUIC_A______01 (QUIC_A_0 | QUIC_A_1)
+
+static const struct quic_frame_ops quic_frame_ops[QUIC_FRAME_MAX + 1] = {
+	/* 0x00 */
+	quic_frame_create_and_process_and_ack(padding, QUIC_A_NP_IH01),
+	quic_frame_create_and_process_and_ack(ping, QUIC_A____IH01),
+	quic_frame_create_and_process_and_ack(ack, QUIC_A_N__IH_1),
+	quic_frame_create_and_process_and_ack(ack, QUIC_A_N__IH_1),
+	quic_frame_create_and_process_and_ack(reset_stream, QUIC_A___R__01),
+	quic_frame_create_and_process_and_ack(stop_sending, QUIC_A___R__01),
+	quic_frame_create_and_process_and_ack(crypto, QUIC_A___RIH_1),
+	quic_frame_create_and_process_and_ack(new_token, QUIC_A___R___1),
+	quic_frame_create_and_process_and_ack(stream, QUIC_A___R__01),
+	quic_frame_create_and_process_and_ack(stream, QUIC_A___R__01),
+	quic_frame_create_and_process_and_ack(stream, QUIC_A___R__01),
+	quic_frame_create_and_process_and_ack(stream, QUIC_A___R__01),
+	quic_frame_create_and_process_and_ack(stream, QUIC_A___R__01),
+	quic_frame_create_and_process_and_ack(stream, QUIC_A___R__01),
+	quic_frame_create_and_process_and_ack(stream, QUIC_A___R__01),
+	quic_frame_create_and_process_and_ack(stream, QUIC_A___R__01),
+	/* 0x10 */
+	quic_frame_create_and_process_and_ack(max_data, QUIC_A___R__01),
+	quic_frame_create_and_process_and_ack(max_stream_data, QUIC_A___R__01),
+	quic_frame_create_and_process_and_ack(max_streams_bidi, QUIC_A___R__01),
+	quic_frame_create_and_process_and_ack(max_streams_uni, QUIC_A___R__01),
+	quic_frame_create_and_process_and_ack(data_blocked, QUIC_A___R__01),
+	quic_frame_create_and_process_and_ack(stream_data_blocked,
+					      QUIC_A___R__01),
+	quic_frame_create_and_process_and_ack(streams_blocked_bidi,
+					      QUIC_A___R__01),
+	quic_frame_create_and_process_and_ack(streams_blocked_uni,
+					      QUIC_A___R__01),
+	quic_frame_create_and_process_and_ack(new_conn_id, QUIC_A__PR__01),
+	quic_frame_create_and_process_and_ack(retire_conn_id, QUIC_A___R___1),
+	quic_frame_create_and_process_and_ack(path_challenge, QUIC_A__P___01),
+	quic_frame_create_and_process_and_ack(path_response, QUIC_A__P____1),
+	quic_frame_create_and_process_and_ack(connection_close, QUIC_A_N__IH01),
+	quic_frame_create_and_process_and_ack(connection_close, QUIC_A_N____01),
+	quic_frame_create_and_process_and_ack(handshake_done, QUIC_A___R___1),
+	quic_frame_create_and_process_and_ack(invalid, 0),
+	/* 0x20 */
+	quic_frame_create_and_process_and_ack(invalid, 0),
+	quic_frame_create_and_process_and_ack(invalid, 0),
+	quic_frame_create_and_process_and_ack(invalid, 0),
+	quic_frame_create_and_process_and_ack(invalid, 0),
+	quic_frame_create_and_process_and_ack(invalid, 0),
+	quic_frame_create_and_process_and_ack(invalid, 0),
+	quic_frame_create_and_process_and_ack(invalid, 0),
+	quic_frame_create_and_process_and_ack(invalid, 0),
+	quic_frame_create_and_process_and_ack(invalid, 0),
+	quic_frame_create_and_process_and_ack(invalid, 0),
+	quic_frame_create_and_process_and_ack(invalid, 0),
+	quic_frame_create_and_process_and_ack(invalid, 0),
+	quic_frame_create_and_process_and_ack(invalid, 0),
+	quic_frame_create_and_process_and_ack(invalid, 0),
+	quic_frame_create_and_process_and_ack(invalid, 0),
+	quic_frame_create_and_process_and_ack(invalid, 0),
+	/* 0x30 */
+	quic_frame_create_and_process_and_ack(datagram, QUIC_A______01),
+	quic_frame_create_and_process_and_ack(datagram, QUIC_A______01),
+};
+
+static bool quic_frame_level_valid(u8 level, u8 type)
+{
+	return !!(quic_frame_ops[type].frame_attr & BIT(level));
+}
+
+static bool quic_frame_non_probe(u8 type)
+{
+	return !(quic_frame_ops[type].frame_attr & QUIC_A_P);
+}
+
+bool quic_frame_retransmittable(u8 type)
+{
+	return !!(quic_frame_ops[type].frame_attr & QUIC_A_R);
+}
+
+bool quic_frame_ack_eliciting(u8 type)
+{
+	return !(quic_frame_ops[type].frame_attr & QUIC_A_N);
+}
+
+void quic_frame_ack(struct sock *sk, struct quic_frame *frame, gfp_t gfp)
+{
+	quic_frame_ops[frame->type].frame_ack(sk, frame, gfp);
+	quic_frame_put(frame);
+}
+
+int quic_frame_process(struct sock *sk, struct quic_frame *frame, gfp_t gfp)
+{
+	struct quic_skb_cb *cb = QUIC_SKB_CB(frame->skb);
+	struct quic_packet *packet = quic_packet(sk);
+	u8 type, level = frame->level;
+	u64 value;
+	int ret;
+
+	if (!frame->len) {
+		/* rfc9000#section-12.4:
+		 *
+		 * An endpoint MUST treat receipt of a packet containing no
+		 * frames as a connection error of type PROTOCOL_VIOLATION.
+		 */
+		cb->errcode = QUIC_TRANSPORT_ERROR_PROTOCOL_VIOLATION;
+		return -EINVAL;
+	}
+
+	while (frame->len > 0) {
+		ret = frame->len;
+		if (!quic_get_var(&frame->data, &ret, &value)) {
+			cb->errcode = QUIC_TRANSPORT_ERROR_FRAME_ENCODING;
+			return -EINVAL;
+		}
+		frame->len = ret;
+
+		if (value > QUIC_FRAME_MAX ||
+		    !quic_frame_ops[value].frame_attr) {
+			pr_debug("%s: unknown frame, type: %llx, level: %d\n",
+				 __func__, value, level);
+			/* rfc9000#section-12.4:
+			 *
+			 * An endpoint MUST treat the receipt of a frame of
+			 * unknown type as a connection error of type
+			 * FRAME_ENCODING_ERROR.
+			 */
+			cb->errcode = QUIC_TRANSPORT_ERROR_FRAME_ENCODING;
+			return -EPROTONOSUPPORT;
+		}
+		type = (u8)value;
+		if (!quic_frame_level_valid(level, type)) {
+			pr_debug("%s: invalid frame, type: %x, level: %d\n",
+				 __func__, type, level);
+			/* An endpoint MUST treat receipt of a frame in a
+			 * packet type that is not permitted as a connection
+			 * error of type PROTOCOL_VIOLATION.
+			 */
+			cb->errframe = type;
+			cb->errcode = QUIC_TRANSPORT_ERROR_PROTOCOL_VIOLATION;
+			return -EINVAL;
+		}
+		ret = quic_frame_ops[type].frame_process(sk, frame, type, gfp);
+		if (ret < 0) {
+			pr_debug("%s: failed, type: %x, level: %d, err: %d\n",
+				 __func__, type, level, ret);
+			cb->errframe = type;
+			cb->errcode = frame->errcode;
+			return ret;
+		}
+		pr_debug("%s: done, type: %x, level: %d\n", __func__, type,
+			 level);
+		if (quic_frame_ack_eliciting(type)) {
+			packet->ack_eliciting = 1;
+			/* Require immediate ACKs for non-crypto, non-stream or
+			 * stream-FIN frames.
+			 */
+			if (!quic_frame_crypto(type) &&
+			    (!quic_frame_stream(type) ||
+			     (type & QUIC_STREAM_BIT_FIN)))
+				packet->ack_immediate = 1;
+		}
+		if (quic_frame_non_probe(type))
+			packet->non_probing = 1;
+		if (quic_frame_sack(type))
+			packet->has_sack = 1;
+
+		frame->data += ret;
+		frame->len -= ret;
+	}
+	return 0;
+}
+
+struct quic_frame *quic_frame_create(struct sock *sk, u8 type, void *data,
+				     gfp_t gfp)
+{
+	struct quic_frame *frame;
+
+	if (type > QUIC_FRAME_MAX)
+		return ERR_PTR(-EINVAL);
+	frame = quic_frame_ops[type].frame_create(sk, data, type, gfp);
+	if (!frame) {
+		pr_debug("%s: failed, type: %x\n", __func__, type);
+		return ERR_PTR(-ENOMEM);
+	}
+	INIT_LIST_HEAD(&frame->list);
+	if (!frame->type)
+		frame->type = type;
+	pr_debug("%s: done, type: %x, len: %u\n", __func__, type, frame->len);
+	return frame;
+}
+
+struct quic_frame *quic_frame_alloc(u16 size, u8 *data, gfp_t gfp)
+{
+	struct quic_frame *frame;
+
+	frame = kmem_cache_zalloc(quic_frame_cachep, gfp);
+	if (!frame)
+		return NULL;
+	if (data) {
+		frame->data = data;
+		goto out;
+	}
+	frame->data = kmalloc(size, gfp);
+	if (!frame->data) {
+		kmem_cache_free(quic_frame_cachep, frame);
+		return NULL;
+	}
+out:
+	refcount_set(&frame->refcnt, 1);
+	frame->offset = -1;
+	frame->len = size;
+	frame->dlen = frame->len;
+	return frame;
+}
+
+static void quic_frame_free(struct quic_frame *frame)
+{
+	struct quic_frame_frag *frag, *next;
+
+	/* Handle RX stream/crypto/dgram frames. Use !frame->type to detect RX,
+	 * since frame->skb shares a union with frame->flist, used only on TX.
+	 */
+	if (!frame->type && frame->skb) {
+		consume_skb(frame->skb);
+		goto out;
+	}
+
+	for (frag = frame->flist; frag; frag = next) {
+		next = frag->next;
+		kfree(frag);
+	}
+	kfree(frame->data);
+out:
+	kmem_cache_free(quic_frame_cachep, frame);
+}
+
+struct quic_frame *quic_frame_get(struct quic_frame *frame)
+{
+	refcount_inc(&frame->refcnt);
+	return frame;
+}
+
+void quic_frame_put(struct quic_frame *frame)
+{
+	if (refcount_dec_and_test(&frame->refcnt))
+		quic_frame_free(frame);
+}
+
+int quic_frame_stream_append(struct sock *sk, struct quic_frame *frame,
+			     struct quic_msginfo *info, bool pack)
+{
+	return -1;
+}
diff --git a/net/quic/frame.h b/net/quic/frame.h
new file mode 100644
index 000000000000..ed1ebe7ce77f
--- /dev/null
+++ b/net/quic/frame.h
@@ -0,0 +1,208 @@
+/* SPDX-License-Identifier: GPL-2.0-or-later */
+/* QUIC kernel implementation
+ * (C) Copyright Red Hat Corp. 2023
+ *
+ * This file is part of the QUIC kernel implementation
+ *
+ * Written or modified by:
+ *    Xin Long <lucien.xin@gmail.com>
+ */
+
+#define QUIC_TOKEN_MAX_LEN		254
+
+#define QUIC_TICKET_MIN_LEN		64
+#define QUIC_TICKET_MAX_LEN		4096
+
+#define QUIC_FRAME_BUF_SMALL		20
+#define QUIC_FRAME_BUF_LARGE		100
+
+enum {
+	QUIC_FRAME_PADDING = 0x00,
+	QUIC_FRAME_PING = 0x01,
+	QUIC_FRAME_ACK = 0x02,
+	QUIC_FRAME_ACK_ECN = 0x03,
+	QUIC_FRAME_RESET_STREAM = 0x04,
+	QUIC_FRAME_STOP_SENDING = 0x05,
+	QUIC_FRAME_CRYPTO = 0x06,
+	QUIC_FRAME_NEW_TOKEN = 0x07,
+	QUIC_FRAME_STREAM = 0x08,
+	QUIC_FRAME_MAX_DATA = 0x10,
+	QUIC_FRAME_MAX_STREAM_DATA = 0x11,
+	QUIC_FRAME_MAX_STREAMS_BIDI = 0x12,
+	QUIC_FRAME_MAX_STREAMS_UNI = 0x13,
+	QUIC_FRAME_DATA_BLOCKED = 0x14,
+	QUIC_FRAME_STREAM_DATA_BLOCKED = 0x15,
+	QUIC_FRAME_STREAMS_BLOCKED_BIDI = 0x16,
+	QUIC_FRAME_STREAMS_BLOCKED_UNI = 0x17,
+	QUIC_FRAME_NEW_CONNECTION_ID = 0x18,
+	QUIC_FRAME_RETIRE_CONNECTION_ID = 0x19,
+	QUIC_FRAME_PATH_CHALLENGE = 0x1a,
+	QUIC_FRAME_PATH_RESPONSE = 0x1b,
+	QUIC_FRAME_CONNECTION_CLOSE = 0x1c,
+	QUIC_FRAME_CONNECTION_CLOSE_APP = 0x1d,
+	QUIC_FRAME_HANDSHAKE_DONE = 0x1e,
+	QUIC_FRAME_DATAGRAM = 0x30, /* RFC 9221 */
+	QUIC_FRAME_DATAGRAM_LEN = 0x31,
+	QUIC_FRAME_MAX = QUIC_FRAME_DATAGRAM_LEN,
+};
+
+enum {
+	QUIC_TRANSPORT_PARAM_ORIGINAL_DESTINATION_CONNECTION_ID = 0x0000,
+	QUIC_TRANSPORT_PARAM_MAX_IDLE_TIMEOUT = 0x0001,
+	QUIC_TRANSPORT_PARAM_STATELESS_RESET_TOKEN = 0x0002,
+	QUIC_TRANSPORT_PARAM_MAX_UDP_PAYLOAD_SIZE = 0x0003,
+	QUIC_TRANSPORT_PARAM_INITIAL_MAX_DATA = 0x0004,
+	QUIC_TRANSPORT_PARAM_INITIAL_MAX_STREAM_DATA_BIDI_LOCAL = 0x0005,
+	QUIC_TRANSPORT_PARAM_INITIAL_MAX_STREAM_DATA_BIDI_REMOTE = 0x0006,
+	QUIC_TRANSPORT_PARAM_INITIAL_MAX_STREAM_DATA_UNI = 0x0007,
+	QUIC_TRANSPORT_PARAM_INITIAL_MAX_STREAMS_BIDI = 0x0008,
+	QUIC_TRANSPORT_PARAM_INITIAL_MAX_STREAMS_UNI = 0x0009,
+	QUIC_TRANSPORT_PARAM_ACK_DELAY_EXPONENT = 0x000a,
+	QUIC_TRANSPORT_PARAM_MAX_ACK_DELAY = 0x000b,
+	QUIC_TRANSPORT_PARAM_DISABLE_ACTIVE_MIGRATION = 0x000c,
+	QUIC_TRANSPORT_PARAM_PREFERRED_ADDRESS = 0x000d,
+	QUIC_TRANSPORT_PARAM_ACTIVE_CONNECTION_ID_LIMIT = 0x000e,
+	QUIC_TRANSPORT_PARAM_INITIAL_SOURCE_CONNECTION_ID = 0x000f,
+	QUIC_TRANSPORT_PARAM_RETRY_SOURCE_CONNECTION_ID = 0x0010,
+	QUIC_TRANSPORT_PARAM_VERSION_INFORMATION = 0x0011,
+	QUIC_TRANSPORT_PARAM_MAX = QUIC_TRANSPORT_PARAM_VERSION_INFORMATION,
+	QUIC_TRANSPORT_PARAM_MAX_DATAGRAM_FRAME_SIZE = 0x0020,
+	QUIC_TRANSPORT_PARAM_GREASE_QUIC_BIT = 0x2ab2,
+	QUIC_TRANSPORT_PARAM_DISABLE_1RTT_ENCRYPTION = 0xbaad,
+};
+
+/* Arguments passed to create a STREAM frame */
+struct quic_msginfo {
+	struct quic_stream *stream; /* The stream associated with this frame */
+	struct iov_iter *msg;       /* Iterator over message data to send */
+	u32 flags; /* Flags controlling stream frame creation */
+	u8 level;  /* Encryption level for this frame */
+};
+
+/* Arguments passed to create a PING frame */
+struct quic_probeinfo {
+	u16 size; /* Size of the PING packet */
+	u8 level; /* Encryption level for this frame */
+};
+
+/* Operations for creating, processing, and acknowledging QUIC frames */
+struct quic_frame_ops {
+	struct quic_frame *(*frame_create)(struct sock *sk, void *data,
+					   u8 type, gfp_t gfp);
+	int (*frame_process)(struct sock *sk, struct quic_frame *frame,
+			     u8 type, gfp_t gfp);
+	void (*frame_ack)(struct sock *sk, struct quic_frame *frame,
+			  gfp_t gfp);
+	u8 frame_attr;
+};
+
+/* Fragment of data appended to a STREAM frame */
+struct quic_frame_frag {
+	struct quic_frame_frag *next; /* Next fragment in the linked list */
+	u16 dlen;  /* Length of the data fragment */
+	u8 data[]; /* Flexible array member holding fragment data */
+};
+
+struct quic_frame {
+	union {
+		struct quic_frame_frag *flist; /* TX: list of data fragments */
+		struct sk_buff *skb;           /* RX: skb with raw frame data */
+	};
+	struct quic_stream *stream; /* Stream related to this frame */
+	struct list_head list;      /* List node for queuing frames */
+	union {
+		s64 stream_id; /* READ: cached stream ID; stream freed on FIN */
+		s64 offset;    /* RX: stream/crypto receive offset */
+		s64 number;    /* TX: first packet number used */
+	};
+	u8  *data; /* Pointer to the actual frame data buffer */
+
+	refcount_t refcnt;
+	union {
+		u16 read_offset; /* READ: offset already read in frame data */
+		u16 errcode;     /* RX: error code set in frame processing */
+		u16 padding;     /* TX: padding bytes to append after frame */
+	};
+	u8  level;   /* Packet number space: Initial, Handshake, or App */
+	u8  type;    /* Frame type identifier */
+	u16 bytes;   /* Number of user data bytes */
+	u16 dlen;    /* Length of the data buffer */
+	u16 len;     /* Total frame length including appended fragments */
+
+	u8  ack_eliciting:1; /* Frame requires acknowledgment */
+	u8  transmitted:1;   /* Frame is in the transmitted queue */
+	u8  stream_fin:1;    /* Frame includes FIN flag for stream */
+	u8  nodelay:1;       /* Frame bypasses Nagle's algorithm for sending */
+	u8  dgram:1;         /* Frame represents a datagram message (RX only) */
+	u8  event:1;         /* Frame represents an event (RX only) */
+	u8  path:1;          /* Path index used to send this frame */
+	u8  last:1;          /* No frame can be appended after this one */
+};
+
+static inline bool quic_frame_dgram(u8 type)
+{
+	return type == QUIC_FRAME_DATAGRAM || type == QUIC_FRAME_DATAGRAM_LEN;
+}
+
+static inline bool quic_frame_stream(u8 type)
+{
+	return type >= QUIC_FRAME_STREAM && type < QUIC_FRAME_MAX_DATA;
+}
+
+static inline bool quic_frame_sack(u8 type)
+{
+	return type == QUIC_FRAME_ACK || type == QUIC_FRAME_ACK_ECN;
+}
+
+static inline bool quic_frame_ping(u8 type)
+{
+	return type == QUIC_FRAME_PING;
+}
+
+static inline bool quic_frame_crypto(u8 type)
+{
+	return type == QUIC_FRAME_CRYPTO;
+}
+
+static inline bool quic_frame_close(u8 type)
+{
+	return type == QUIC_FRAME_CONNECTION_CLOSE ||
+	       type == QUIC_FRAME_CONNECTION_CLOSE_APP;
+}
+
+static inline bool quic_frame_path_validating(u8 type)
+{
+	return type == QUIC_FRAME_PATH_CHALLENGE ||
+	       type == QUIC_FRAME_PATH_RESPONSE;
+}
+
+static inline bool quic_frame_recv_ctrl(u8 type)
+{
+	return type == QUIC_FRAME_STOP_SENDING ||
+	       type == QUIC_FRAME_MAX_STREAM_DATA;
+}
+
+/* Return total memory used for socket accounting by a QUIC frame, including
+ * frame metadata and user bytes. STREAM_FIN frames may carry no user bytes.
+ */
+static inline int quic_frame_size(struct quic_frame *frame)
+{
+	if (!frame->bytes && !frame->stream_fin)
+		return 0;
+	return frame->bytes + sizeof(*frame);
+}
+
+int quic_frame_stream_append(struct sock *sk, struct quic_frame *frame,
+			     struct quic_msginfo *info, bool pack);
+
+struct quic_frame *quic_frame_alloc(u16 size, u8 *data, gfp_t gfp);
+struct quic_frame *quic_frame_get(struct quic_frame *frame);
+void quic_frame_put(struct quic_frame *frame);
+
+struct quic_frame *quic_frame_create(struct sock *sk, u8 type, void *data,
+				     gfp_t gfp);
+int quic_frame_process(struct sock *sk, struct quic_frame *frame, gfp_t gfp);
+void quic_frame_ack(struct sock *sk, struct quic_frame *frame, gfp_t gfp);
+
+bool quic_frame_retransmittable(u8 type);
+bool quic_frame_ack_eliciting(u8 type);
diff --git a/net/quic/packet.c b/net/quic/packet.c
index 919745d95440..c8663e3042a8 100644
--- a/net/quic/packet.c
+++ b/net/quic/packet.c
@@ -259,8 +259,6 @@ static int quic_packet_deferred_schedule(struct sk_buff *skb)
 #define TLS_CH_VERSION_LEN	2
 #define TLS_MAX_EXTENSIONS	128
 
-#define QUIC_FRAME_CRYPTO	0x06
-
 /* Decrypt Initial packet and extract ALPN from TLS ClientHello for ALPN-based
  * socket demultiplexing. Marks packet as decrypted (cb->resume = 1) to avoid
  * redundant decryption later.
diff --git a/net/quic/protocol.c b/net/quic/protocol.c
index 0d600e688f6c..3b4c30b43e36 100644
--- a/net/quic/protocol.c
+++ b/net/quic/protocol.c
@@ -20,6 +20,7 @@
 
 static unsigned int quic_net_id __read_mostly;
 
+struct kmem_cache *quic_frame_cachep __read_mostly;
 struct percpu_counter quic_sockets_allocated;
 struct workqueue_struct *quic_wq;
 
@@ -338,6 +339,12 @@ static __init int quic_init(void)
 	sysctl_quic_wmem[1] = 16 * 1024;
 	sysctl_quic_wmem[2] = max(64 * 1024, max_share);
 
+	quic_frame_cachep =
+		kmem_cache_create("quic_frame", sizeof(struct quic_frame),
+				  0, SLAB_HWCACHE_ALIGN | SLAB_ACCOUNT, NULL);
+	if (!quic_frame_cachep)
+		goto err;
+
 	err = percpu_counter_init(&quic_sockets_allocated, 0, GFP_KERNEL);
 	if (err)
 		goto err_percpu_counter;
@@ -378,6 +385,8 @@ static __init int quic_init(void)
 err_hash:
 	percpu_counter_destroy(&quic_sockets_allocated);
 err_percpu_counter:
+	kmem_cache_destroy(quic_frame_cachep);
+err:
 	return err;
 }
 
@@ -392,6 +401,7 @@ static __exit void quic_exit(void)
 	quic_hash_tables_destroy();
 	percpu_counter_destroy(&quic_sockets_allocated);
 	rcu_barrier();
+	kmem_cache_destroy(quic_frame_cachep);
 	pr_info("quic: exit\n");
 }
 
diff --git a/net/quic/protocol.h b/net/quic/protocol.h
index fbd0fe39eccc..f9c1553fc047 100644
--- a/net/quic/protocol.h
+++ b/net/quic/protocol.h
@@ -8,6 +8,7 @@
  *    Xin Long <lucien.xin@gmail.com>
  */
 
+extern struct kmem_cache *quic_frame_cachep __read_mostly;
 extern struct percpu_counter quic_sockets_allocated;
 
 DECLARE_STATIC_KEY_FALSE(quic_alpn_demux_key);
diff --git a/net/quic/socket.h b/net/quic/socket.h
index 1b95eb62b074..143d427818f5 100644
--- a/net/quic/socket.h
+++ b/net/quic/socket.h
@@ -20,6 +20,7 @@
 #include "path.h"
 #include "cong.h"
 
+#include "frame.h"
 #include "packet.h"
 
 #include "protocol.h"
-- 
2.47.1

