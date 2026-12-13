Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797120351;
	b=am4wdQl/7ck3OV5QN8Ey2u+0tVT6tLYKPetE8VMdGQiCtcm2TaRtv3L6xnQgtzspiAqy
	 RRfCqPwNrhES48vs2SiNIxqNo+xqLmX804ZjESk7uzVOs+XIVb0WdabGBiYNUGybIYUSg
	 X9f9nHUySe0oJm6BDeR76kxqG4u1qV9IZI/knKqZXFtLTK7J6Bb+adDAo68UTtjImxb9D
	 zK07M73vqwfm+nTJJf5+RLhIAPz1iQyrcBYF/DZXmRHDkYRJMPtF6hv2bSUHK5N0XPDji
	 sNaWlC8wsEx+RD5eSjDMo8d7H+nJlDBJ90GaaaBNWa3fN14mP4V6tawis8AwPdL/Npg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797120351;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=9il6it84iacOaDtx+QIROhMQYIoWn7fTLuQwXaTJ7ZQ=;
	b=GW5EXhgF4+njD7TWcOwDlAavKYBu4zR2Ok+vVqpv8QKc6JPJKtzZwfkH6/YldQqyeSda
	 +Px/E00OuCLqlhayojOotxvYorj0Z3oW4MDbGnzupqNrufE9/Ixfh8cwO0tQ6oGU/Fxv4
	 iAuvDKzMn+q66N3FYOBu7ZQ+Kv/IrTlvYg6T11TsHIY3s0zKQWQnrTX8mphRwNUisMdWs
	 FvUFRTp4pouDoo4RaODLw2ACBQLDG7J/C2A4nLU9M0mFq5/9zb04YaPGqWeLCdkiAF4xg
	 kt5N+M/gWvJWIGQgC/FfmwiBk6oYEYp5uXNs4DR5JGEiNNJwdnZp5WmWBOPAqSk5ukw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sfBjZW6d;
	arc=none smtp.remote-ip=209.85.222.182
Received: from mail-qk1-f182.google.com (mail-qk1-f182.google.com [209.85.222.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73FBB606A334
	for <linux-cifs@vger.kernel.org>; Sun, 13 Dec 2026 00:05:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73FBB606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sfBjZW6d
Received: by mail-qk1-f182.google.com with SMTP id af79cd13be357-93f22a8515eso181687985a.2
        for <linux-cifs@vger.kernel.org>; Sat, 12 Dec 2026 16:05:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797120349; x=1797725149; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9il6it84iacOaDtx+QIROhMQYIoWn7fTLuQwXaTJ7ZQ=;
        b=sfBjZW6dNkOJaTYt/ikSgF7zaOdvT23HT0tZL81oBltp5JrzKRws49sC9iPaggbK28
         vif7wiayZTAkhyL8HHFodvGesSNfKThqRYG/D9dmyUsu891f/6jHXqYU+uuW7mg5jpG5
         NoJxivp303DVdCTDGfrG7o7F8wZxSQmxRAny8vRDE/33SIHtXNeSBxVBTgmCrnHYt3Xq
         IzBHFDin7WFwXBHuLUv0fj2JZEa8t/2exw/Iq18gw9T88AD4W7iCb6Mz2Ehv/pDYnXjD
         il2R1kiL7HnsJJEU+I9QpoyWwRGJdJeCQAmLLmLwLgujH3uMs3t7jQ989dh//XzYQ2sm
         5COw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797120349; x=1797725149;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9il6it84iacOaDtx+QIROhMQYIoWn7fTLuQwXaTJ7ZQ=;
        b=piUlu+NPEUmkxxA4T/b9c34LgOG05kcKK+u4RKxd5QjRY8aJRRvfHr756Ldit81hE1
         6X+dpGtBG8iC0TF2M7So6S6vXNYAQT3xiN2aRASKAyVei8Z4VWDwP++hHijbWBC/LsIu
         CivYU70ebJ5TLkRXbKly0kGvBOQlH88d79PQAw+c/yHGBg/+Gv9Lx2Tf2NxjfYmbNqkG
         s87kukBh4iwu3bfDPm1sNy9ZKU2Yk9qMhIkrr3nu/prMdfiKA616NTsrh9x0v9Eb8Wyj
         wcbmv+gE80kBI58jwnstsViBObQVNixQB7VEVoC3NJOKqWqE12SNSoeB8fwpPvUNNF8v
         mNaA==
X-Forwarded-Encrypted: i=1; AL+hErHwtXhAllFOErk5YNaZhw/zRfV8vLAyKIvu4V5pkAJAnTw2JMz5wwP2q/CDCPzjCgGYV/2Z5wqwl0zK@vger.kernel.org
X-Gm-Message-State: APuU4Z+p2QfEo5o4n9EmexzHKt0Ug3tg6bxRbgRR+79nzDzhvxPp5oSm
	67FX3z448atIYS4/jTLkEg3uCnKJeNITODb80ePVZmkWhRN5WSKyZbI/
X-Gm-Gg: AZFdTZcqPvpq1h2kSAMG6aQXK7Y6TmmC5VoetstiizvQzhOkLVYhRXDtaydYvccG6oQ
	AS3JkQ+KtDAYizLtRIxJGMMJ+sLYsxwlXVkqqgwaI/HBP+7aFZjn3Huirog3TInHDTTefxafY1f
	WOs2pZ/amh3igLACO1bMJnmDwXPlX2HWkIPPCtsjLkpr0vcRvTOQ33gjCVweM19XhpeukY44qCC
	JU8qBF1VKdOPDT9BpQdt1AMAUyW8+dCk5STY8LJb52/gdCRZjio3ABzeYkJ+LGHzG3gbxGItEp7
	XXmGVWgY45ORhXZxqTjBWldupxGKxayaoc/67RMVn9uA1tJgFzLUXgjwImvIl2QJll+IdqOfgnr
	/HYTHCvZH2gEOHCIPcU572Yq/HTqZM4TYZBd1L8Ij+N6G+8pS4+p73PxsbXW3RX7ha6qWV7FbLg
	b89CLxWYnbZV7KZLsSlREsxILbvUA11TQnIfZUoT/vTKkSBsLJvggSw7o+1tFX9Rp1puoItwlRn
	08ma1F8n34eyTJ2nDmSTkxo7AWByHPBqCitBiccZoT+N1Y48IfvRvwGnJEbYHHEhmldSj3mSA5W
	r6OTV0BfeNHIHAMhCV9TL3CnizqGUA41Vh+I+LMwXX8yG5mZchbPnncefqDM28vSS3M4X2DHY12
	OZ/MiCLFCMr3nNypS9cUHurgfncDmrUyzgRfs9F9hUZQGrvirfSJ724yKeGWnGb3r+XS5hEHwsk
	jUu+qXZ2j2nOVG+Y8L
X-Received: by 2002:a05:620a:410b:b0:93c:8544:6ad8 with SMTP id af79cd13be357-94afde2d16bmr509277285a.28.1797120348848;
        Sat, 12 Dec 2026 16:05:48 -0800 (PST)
Received: from wsfd-netdev58.anl.eng.rdu2.dc.redhat.com ([66.187.232.140])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94c27323300sm19211685a.23.2026.12.12.16.05.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 16:05:47 -0800 (PST)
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
Subject: [PATCH net-next 06/15] quic: implement frame processing functions
Date: Sat, 12 Dec 2026 19:03:51 -0500
Message-ID: <c3524f077f9c5bf9950f7f85ba3bae776ef5df79.1797120240.git.lucien.xin@gmail.com>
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

This patch implements the frame processing and ACK callback functions
in struct quic_frame_ops.

These functions are used for handling frames on the receiving path.

For frame processing, when a packet is handled in quic_packet_process()
(to be added in next patch), each individual frame is dispatched to its
corresponding .process() handler. For example, handshake, stream, and
datagram frames will invoke quic_inq_xxxx_recv() to enqueue them; ctrl
frames may update the connection state or generate response frames.

For frame ACK callback, when an ACK frame is received, the corresponding
sent frames, typically on transmitted or stream_list, are acknowledged.
Their .ack() callback is then invoked, which typically updates connection
state or marks an operation as complete.

Data path: UDP tunnel -> packet -> [frame] -> inqueue -> socket

Frame decoding relies on the quic_get_xxx() APIs previously introduced in
the common utilities patch.

It also passes a 'local' parameter to quic_stream_get() to specify whether
a newly created stream must be locally initiated, and derives the 'local'
value from stream_id in quic_stream_put() and quic_stream_create(). It
adds quic_pnspace_has_ecn_acked() in pnspace.h to check whether any
ECN-marked packets have been ACKed, and adds quic_outq_control_find() in
outqueue.c to find a queued control frame of the given type and path.

Signed-off-by: Xin Long <lucien.xin@gmail.com>
Signed-off-by: Tyler Fanelli <tfanelli@redhat.com>
Signed-off-by: Ömer Mete Kaya <omermetekaya0@gmail.com>
---
Sashiko:
  - Ignore the concern about inet_sport not being synchronized with
    sk->sk_num or inet_num. sk->sk_num is not used by the QUIC hash tables,
    so updating inet_sport directly here does not violate any QUIC hash
    table invariants.

  - Ignore the concern about setting frame->errcode to
    QUIC_TRANSPORT_ERROR_FRAME_ENCODING for every variable integer parsing
    failure. RFC 9000 Section 12.4 specifically requires
    FRAME_ENCODING_ERROR for receipt of an unknown frame type; it does not
    require every frame parsing failure to set frame->errcode at this
    point, so we currently just discard the packet in its callers withtout
    closing the connection.

  - Ignore the concern about a use-after-free when processing
    quic_frame_stream_data_blocked_ack(). The purge in
    quic_frame_stream_ack() and quic_frame_reset_stream_ack() removes
    unprocessed frames referencing the same stream from all queues and
    uses list_del_init() on them. The ACK processing loop then skips those
    purged frames, so their callbacks cannot dereference a stream that has
    already been freed.

  - Ignore the concern about the socket being placed in the wrong hash
    bucket after quic_set_sk_addr() in quic_frame_path_response_process().
    quic_hash() does not use inet_num to calculate the hash, so changing
    the port through quic_set_sk_addr() without updating inet_num does not
    affect the QUIC hash bucket. Rehashing the socket therefore places it
    in the correct bucket.

  - Ignore the concern about seqno == last being incorrectly treated as a
    PROTOCOL_VIOLATION under the current implementation. We currently
    support connection ID retirement only in sequence-number order, so a
    peer is expected to retire older connection IDs before retiring the
    most recently issued one. Out-of-order retirement is not supported yet.
    This is an implementation limitation, not a requirement imposed by RFC.

  - Ignore the concern about quic_v6_copy_sk_addr() causing a race with
    inet6_getname(). The quic_v4_set_sk_addr() and quic_v6_set_sk_addr()
    helpers, as well as the corresponding quic_v4_get_sk_addr() and
    quic_v6_get_sk_addr() paths through inet/inet6_getname(), are all
    called under the socket lock. Therefore, the IPv6 address update
    cannot race with getsockname() or getpeername().

  - Ignore the concern about ecn_count containing uninitialized elements.
    All QUIC_ECN_MAX (3) elements—ECT0, ECT1, and CE—are populated by the
    quic_get_var() calls above. There are no other elements in the array
    that are passed to quic_pnspace_validate_ecn(), so no uninitialized
    memory is read.

  - Ignore the concerns about inet_rcv_saddr and inet6_sk(sk)->saddr not
    being updated. inet_rcv_saddr and inet6_sk(sk)->saddr are not used by
    the QUIC stack, so updating them is unnecessary. The QUIC routing,
    transmission, and receive paths use the QUIC-specific address state
    instead, and these assignments only update the fields required by QUIC

  - Ignore the concern about corrupting the list iterator in
    quic_frame_stream_ack(). The ACK processing iteration does not traverse
    outq->transmitted_list; it iterates over outq->packet_sent_list.
    Therefore, purging frames from outq->transmitted_list cannot modify the
    iterator's cached next pointer or cause an infinite loop.

  - Ignore the concern about requiring a connection error when the
    STREAMS_BLOCKED value exceeds the current stream limit in
    quic_frame_streams_blocked_uni/bidi_process(). RFC9000 section 4.6
    requires STREAM_LIMIT_ERROR when a peer actually opens a stream beyond
    the advertised limit. A STREAMS_BLOCKED frame is advisory and does not
    open a stream, so this case can be ignored.

  - Ignore the concern about validating the blocked limits against the
    locally advertised limits. RFC9000 section 19.12 and 19.13 do not
    require such validation; FLOW_CONTROL_ERROR applies when the peer
    actually sends data beyond the advertised limit, not to these BLOCKED
    frames.

  - Ignore the concern about retiring the wrong sequence numbers in
    quic_frame_new_conn_id_process(). quic_outq_transmit_retire_conn_id()
    starts at the first connection ID and retires each sequence number up
    to, but not including, prior. Therefore, all connection IDs with
    sequence numbers less than prior are retired as required by RFC9000.

  - Ignore the concern about a use-after-free on the stream in
    quic_frame_stream_ack(). The packet's frame_list is always cleared once
    the packet is sent in a later patch, so in-flight STREAM frames cannot
    remain there after transmission. Therefore, quic_frame_stream_ack()
    cannot later dereference a freed stream through a stale frame
    reference.

  - Ignore the concern about zero-length DATAGRAM frames being silently
    dropped in quic_frame_datagram_process(). Although RFC 9221 permits
    empty datagrams, there is no payload data to deliver to userspace, so
    the kernel intentionally does not allocate or queue an empty frame.
    goto out treats the packet as successfully processed and allows to
    send ACK to this packet.

  - Ignore the concern about hash() failing and leaving the socket unhashed
    in quic_frame_path_response_process(). This path can only be reached by
    a regular socket, not a listening socket. For a regular QUIC socket,
    hash(sk) cannot fail in the later patch, so ignoring its return value
    is safe.

  - Ignore the concern about truncating stream->recv.window to u32 in
    quic_frame_stream_data_blocked_process(). stream->recv.window is
    initialized from max_stream_data_uni/max_stream_data_bidi, which are
    limited to S32_MAX / 8. Therefore, the value is within the range of
    u32, and assigning it to window is safe.

  - Ignore the concern about internal events being lost when
    quic_inq_event_recv() fails. These events are best-effort notifications
    to userspace and are not required for maintaining the internal QUIC
    protocol state. If event allocation fails due to memory pressure or
    socket buffer limits, the event is intentionally dropped; userspace
    does not currently have a separate fallback notification mechanism for
    these failures.

  - Ignore the concern about truncating the QUIC error code to 32 bits.
    Although the wire format allows a larger value, the QUIC implementation
    currently defines no error codes outside the 32-bit range. Therefore,
    the 32-bit errcode field is sufficient for all currently supported QUIC
    error codes.

  - Ignore the concern about truncating the flow-control byte count to u32
    in quic_frame_reset_stream_process().  stream->recv.window is bounded
    by S32_MAX / 8, and stream->recv.max_bytes is derived from
    stream->recv.bytes + window. Since finalsz is validated to be no
    greater than stream->recv.max_bytes, the difference finalsz -
    stream->recv.bytes is bounded by S32_MAX / 8, which safely fits in u32.
    Therefore, no truncation or flow-control window leak can occur here.

  - Ignore the concern about quic_outq_list_purge() removing frames
    belonging to the still-active half of a bidirectional stream in
    quic_frame_reset_stream_ack() and quic_frame_reset_stream_process().
    It checks the frame type and only purges receive control frames when
    stream->recv.state is closed, while other frames are purged only when
    stream->send.state is closed.

  - Ignore the concern about the unhash()/hash() sequence creating a
    receive-path race in quic_frame_path_response_process(). Normal QUIC
    packets look up the socket by connection ID on the RX path, while
    quic_sock_lookup() is only used for stateless-reset fallback.
    Therefore, the temporary unhash doesn't affect normal packet reception.

  - Ignore the concern about pending STREAM frames being transmitted after
    receiving STOP_SENDING in quic_frame_stop_sending_process(). The
    queued STREAM frames are intentionally retained until the RESET_STREAM
    is acknowledged, at which point quic_frame_reset_stream_ack() calls
    quic_outq_list_purge() to remove them. This allows the reset to be
    retransmitted reliably while ensuring STREAM frames are purged once the
    reset is confirmed.

  - Ignore the concern about inconsistent state if
    quic_outq_transmit_retire_conn_id() fails in
    quic_frame_new_conn_id_process(). In this case, the error causes the
    packet to be discarded, and the peer will retransmit the
    NEW_CONNECTION_ID frame. The new connection ID can then be processed
    again and the pending retirement completed.

  - Ignore the concern about ECN counts from reordered ACK frames being
    incorrectly processed in quic_frame_ack_process(). RFC 9000 does not
    require ECN counts from older ACK frames to be ignored; it only
    requires that processing such an ACK must not cause ECN validation to
    fail. The validation is therefore intentionally skipped when
    max_pn_acked_seen does not increase, while the ECN counts are still
    processed by quic_pnspace_set_ecn_peer().

  - Ignore the concern about rejecting a valid out-of-order
    NEW_CONNECTION_ID frame in quic_frame_new_conn_id_process(). The
    implementation intentionally does not process NEW_CONNECTION_ID frames
    too far ahead of the last known connection ID, to avoid caching
    excessive out-of-order frames. A rejected frame is retransmitted by
    the peer and can be processed once the preceding connection IDs have
    been received.

  - Ignore the concern about pinning the entire SKB causing excessive
    receive memory usage in quic_frame_crypto/stream/datagram_process().
    Holding a reference to the existing SKB is an intentional compromise to
    avoid allocating and copying the payload for each frame. The SKB is
    shared by the frames from the same packet and is released when those
    frame references are released, avoiding the additional per-frame
    payload allocation.

  - Ignore the concern about STOP_SENDING and MAX_STREAM_DATA implicitly
    opening streams. Per RFC 9000 Section 3.2, receiving either frame
    for an unopened peer-initiated bidirectional stream implicitly opens
    that stream. Therefore, quic_stream_get() is expected to allow these
    frames to create such streams, subject to the stream ID ordering and
    stream limit checks.

  - Ignore the concern about uninitialized stack memory in struct
    quic_stream_max_data in quic_frame_max_stream_data_process(). The
    structure has no padding or other uninitialized fields; all of its
    fields are explicitly assigned before it is passed to
    quic_inq_event_recv(). Therefore, there is no uninitialized kernel
    stack data to expose.

  - Ignore the concern about accepting empty CRYPTO frames. RFC 9000
    Section 19.6 does not prohibit zero-length CRYPTO frames or require a
    FRAME_ENCODING_ERROR for them. Therefore, accepting them is valid.
---
 net/quic/family.c   |   40 ++
 net/quic/family.h   |    1 +
 net/quic/frame.c    | 1284 ++++++++++++++++++++++++++++++++++++++++++-
 net/quic/outqueue.c |   11 +
 net/quic/outqueue.h |    1 +
 net/quic/pnspace.h  |    6 +
 net/quic/stream.c   |   40 +-
 net/quic/stream.h   |    5 +-
 8 files changed, 1344 insertions(+), 44 deletions(-)

diff --git a/net/quic/family.c b/net/quic/family.c
index 73f3b955e13c..ddd4e4e18dc4 100644
--- a/net/quic/family.c
+++ b/net/quic/family.c
@@ -330,6 +330,40 @@ static int quic_v6_get_sk_addr(struct socket *sock, struct sockaddr *uaddr,
 	return sizeof(struct sockaddr_in6);
 }
 
+static void quic_v4_set_sk_addr(struct sock *sk, union quic_addr *a, bool src)
+{
+	if (src) {
+		inet_sk(sk)->inet_sport = a->v4.sin_port;
+		inet_sk(sk)->inet_saddr = a->v4.sin_addr.s_addr;
+	} else {
+		inet_sk(sk)->inet_dport = a->v4.sin_port;
+		inet_sk(sk)->inet_daddr = a->v4.sin_addr.s_addr;
+	}
+}
+
+static void quic_v6_copy_sk_addr(struct in6_addr *skaddr, union quic_addr *a)
+{
+	if (a->sa.sa_family == AF_INET) {
+		skaddr->s6_addr32[0] = 0;
+		skaddr->s6_addr32[1] = 0;
+		skaddr->s6_addr32[2] = htonl(0x0000ffff);
+		skaddr->s6_addr32[3] = a->v4.sin_addr.s_addr;
+	} else {
+		*skaddr = a->v6.sin6_addr;
+	}
+}
+
+static void quic_v6_set_sk_addr(struct sock *sk, union quic_addr *a, bool src)
+{
+	if (src) {
+		inet_sk(sk)->inet_sport = a->v4.sin_port;
+		quic_v6_copy_sk_addr(&sk->sk_v6_rcv_saddr, a);
+	} else {
+		inet_sk(sk)->inet_dport = a->v4.sin_port;
+		quic_v6_copy_sk_addr(&sk->sk_v6_daddr, a);
+	}
+}
+
 u32 quic_encap_len(union quic_addr *a)
 {
 	return (quic_af_ipv4(a) ? sizeof(struct iphdr) :
@@ -397,6 +431,12 @@ int quic_get_sk_addr(struct socket *sock, struct sockaddr *a, int peer)
 					quic_v6_get_sk_addr(sock, a, peer);
 }
 
+void quic_set_sk_addr(struct sock *sk, union quic_addr *a, bool src)
+{
+	quic_pf_ipv4(sk) ? quic_v4_set_sk_addr(sk, a, src) :
+			   quic_v6_set_sk_addr(sk, a, src);
+}
+
 int quic_get_dev_if(struct sock *sk, union quic_addr *a)
 {
 	if (!quic_af_ipv4(a) &&
diff --git a/net/quic/family.h b/net/quic/family.h
index a1130edb6fbf..e337899bb6e5 100644
--- a/net/quic/family.h
+++ b/net/quic/family.h
@@ -36,6 +36,7 @@ int quic_get_mtu_info(struct sk_buff *skb, u32 *info);
 bool quic_cmp_sk_addr(struct sock *sk, union quic_addr *a,
 		      union quic_addr *addr);
 int quic_get_sk_addr(struct socket *sock, struct sockaddr *a, int peer);
+void quic_set_sk_addr(struct sock *sk, union quic_addr *a, bool src);
 
 int quic_get_dev_if(struct sock *sk, union quic_addr *a);
 void quic_set_skb_iif(struct sk_buff *skb);
diff --git a/net/quic/frame.c b/net/quic/frame.c
index 2ffcd5f2b5ca..5fcd497daaad 100644
--- a/net/quic/frame.c
+++ b/net/quic/frame.c
@@ -11,6 +11,7 @@
  */
 
 #include <net/proto_memory.h>
+#include <crypto/utils.h>
 
 #include "socket.h"
 
@@ -1003,153 +1004,1254 @@ quic_frame_streams_blocked_bidi_create(struct sock *sk, void *data, u8 type,
 	return frame;
 }
 
+/* Small payloads are copied: only the payload is charged to the socket, not
+ * the skb truesize that a reference would pin.
+ */
+#define QUIC_FRAME_RX_COPY_MAX	1024
+
+static struct quic_frame *quic_frame_rx_alloc(struct quic_frame *frame, u8 *p,
+					      u16 len, gfp_t gfp)
+{
+	struct quic_frame *nframe;
+
+	if (len <= QUIC_FRAME_RX_COPY_MAX &&
+	    (u32)len * 4 < frame->skb->truesize) {
+		nframe = quic_frame_alloc(len, NULL, gfp);
+		if (nframe)
+			memcpy(nframe->data, p, len);
+		return nframe;
+	}
+
+	nframe = quic_frame_alloc(len, p, gfp);
+	if (nframe)
+		nframe->skb = skb_get(frame->skb);
+	return nframe;
+}
+
 static int quic_frame_crypto_process(struct sock *sk, struct quic_frame *frame,
 				     u8 type, gfp_t gfp)
 {
-	return -EOPNOTSUPP;
+	struct quic_frame *nframe;
+	u32 len = frame->len;
+	u8 *p = frame->data;
+	u64 offset, length;
+	int err;
+
+	if (!quic_get_var(&p, &len, &offset))
+		return -EINVAL;
+	if (!quic_get_var(&p, &len, &length) || length > len)
+		return -EINVAL;
+	if (!length)
+		goto out;
+	/* rfc9000#section-19.6:
+	 *
+	 * The largest offset delivered on a stream -- the sum of the offset
+	 * and data length -- cannot exceed 2^62-1. Receipt of a frame that
+	 * exceeds this limit MUST be treated as a connection error of type
+	 * FRAME_ENCODING_ERROR or CRYPTO_BUFFER_EXCEEDED.
+	 */
+	if (offset + length > QUIC_VARINT_8BYTE_MAX) {
+		frame->errcode = QUIC_TRANSPORT_ERROR_FRAME_ENCODING;
+		return -EINVAL;
+	}
+
+	/* Allocate a new frame for the crypto payload. */
+	nframe = quic_frame_rx_alloc(frame, p, length, gfp);
+	if (!nframe)
+		return -ENOMEM;
+
+	nframe->offset = offset;
+	nframe->level = frame->level;
+	nframe->bytes = nframe->len;
+
+	/* Submit the CRYPTO frame to inqueue for reassembly and processing. */
+	err = quic_inq_handshake_recv(sk, nframe, gfp);
+	if (err) {
+		frame->errcode = nframe->errcode; /* Propagate error reason. */
+		quic_frame_put(nframe);
+		return err;
+	}
+out:
+	len -= length;
+	/* Return number of bytes consumed from the original frame. */
+	return (int)(frame->len - len);
+}
+
+static int quic_frame_stream_error(struct quic_stream *stream,
+				   struct quic_frame *frame)
+{
+	int err = PTR_ERR(stream);
+
+	if (err == -ENOSTR) /* Stream already released. */
+		return 0;
+	if (err == -ENOMEM)
+		return err;
+	if (err == -EAGAIN)
+		frame->errcode = QUIC_TRANSPORT_ERROR_STREAM_LIMIT;
+	else
+		frame->errcode = QUIC_TRANSPORT_ERROR_STREAM_STATE;
+	return err;
 }
 
 static int quic_frame_stream_process(struct sock *sk, struct quic_frame *frame,
 				     u8 type, gfp_t gfp)
 {
-	return -EOPNOTSUPP;
+	struct quic_stream_table *streams = quic_streams(sk);
+	u64 stream_id, payload_len, offset = 0;
+	struct quic_stream *stream;
+	struct quic_frame *nframe;
+	u32 len = frame->len;
+	u8 *p = frame->data;
+	int err;
+
+	if (!quic_get_var(&p, &len, &stream_id))
+		return -EINVAL;
+	if (type & QUIC_STREAM_BIT_OFF) {
+		if (!quic_get_var(&p, &len, &offset))
+			return -EINVAL;
+	}
+
+	payload_len = len;
+	if (type & QUIC_STREAM_BIT_LEN) {
+		if (!quic_get_var(&p, &len, &payload_len) || payload_len > len)
+			return -EINVAL;
+	}
+	/* rfc9000#section-19.8:
+	 *
+	 * The largest offset delivered on a stream -- the sum of the offset
+	 * and data length -- cannot exceed 2^62-1, as it is not possible to
+	 * provide flow control credit for that data. Receipt of a frame that
+	 * exceeds this limit MUST be treated as a connection error of type
+	 * FRAME_ENCODING_ERROR or FLOW_CONTROL_ERROR.
+	 */
+	if (offset + payload_len > QUIC_VARINT_8BYTE_MAX) {
+		frame->errcode = QUIC_TRANSPORT_ERROR_FRAME_ENCODING;
+		return -EINVAL;
+	}
+
+	/* Look up the stream for receiving data (may create it if valid). */
+	stream = quic_stream_get(streams, (s64)stream_id, MSG_QUIC_STREAM_NEW,
+				 quic_is_serv(sk), false, false, sock_net(sk),
+				 gfp);
+	if (IS_ERR(stream)) {
+		/* rfc9000#section-4.6:
+		 *
+		 * An endpoint that receives a frame with a stream ID exceeding
+		 * the limit it has sent MUST treat this as a connection error
+		 * of type STREAM_LIMIT_ERROR.
+		 *
+		 * rfc9000#section-19.8:
+		 *
+		 * An endpoint MUST terminate the connection with error
+		 * STREAM_STATE_ERROR if it receives a STREAM frame for a
+		 * locally initiated stream that has not yet been created, or
+		 * for a send-only stream.
+		 */
+		err = quic_frame_stream_error(stream, frame);
+		if (err)
+			return err;
+		goto out;
+	}
+
+	/* Follows the same processing logic as quic_frame_crypto_process(). */
+	nframe = quic_frame_rx_alloc(frame, p, payload_len, gfp);
+	if (!nframe)
+		return -ENOMEM;
+
+	nframe->offset = offset;
+	nframe->stream = stream;
+	nframe->stream_fin = !!(type & QUIC_STREAM_BIT_FIN);
+	nframe->level = frame->level;
+	nframe->bytes = nframe->len;
+
+	err = quic_inq_stream_recv(sk, nframe, gfp);
+	if (err) {
+		frame->errcode = nframe->errcode;
+		quic_frame_put(nframe);
+		return err;
+	}
+
+out:
+	len -= payload_len;
+	return (int)(frame->len - len);
 }
 
 static int quic_frame_ack_process(struct sock *sk, struct quic_frame *frame,
 				  u8 type, gfp_t gfp)
 {
-	return -EOPNOTSUPP;
+	u64 largest, smallest, first_range, range, delay, count, gap, i;
+	u8 *gap_p, *p = frame->data, level = frame->level;
+	struct quic_outqueue *outq = quic_outq(sk);
+	struct quic_cong *cong = quic_cong(sk);
+	u32 gap_len, len = frame->len;
+	u64 ecn_count[QUIC_ECN_MAX];
+	struct quic_pnspace *space;
+	s64 max_pn_acked, time = 0;
+
+	if (!quic_get_var(&p, &len, &largest) ||
+	    !quic_get_var(&p, &len, &delay) ||
+	    !quic_get_var(&p, &len, &count) ||
+	    !quic_get_var(&p, &len, &first_range))
+		return -EINVAL;
+
+	space = quic_pnspace(sk, level);
+	if ((s64)largest >= space->next_pn) {
+		/* rfc9000#section-13.1:
+		 *
+		 * An endpoint SHOULD treat receipt of an acknowledgment for a
+		 * packet it did not send as a connection error of type
+		 * PROTOCOL_VIOLATION, if it is able to detect the condition.
+		 */
+		frame->errcode = QUIC_TRANSPORT_ERROR_PROTOCOL_VIOLATION;
+		return -EINVAL;
+	}
+
+	/* rfc9000#section-19.3.1:
+	 *
+	 * smallest = largest - ack_range.
+	 *
+	 * If any computed packet number is negative, an endpoint MUST generate
+	 * a connection error of type FRAME_ENCODING_ERROR.
+	 */
+	if (first_range > largest) {
+		frame->errcode = QUIC_TRANSPORT_ERROR_FRAME_ENCODING;
+		return -EINVAL;
+	}
+
+	gap_p = p;
+	gap_len = len;
+	smallest = largest - first_range;
+	for (i = 0; i < count; i++) {
+		if (!quic_get_var(&p, &len, &gap) ||
+		    !quic_get_var(&p, &len, &range))
+			return -EINVAL;
+		/* rfc9000#section-19.3.1:
+		 *
+		 * smallest = largest - ack_range;
+		 * largest = previous_smallest - gap - 2.
+		 *
+		 * If any computed packet number is negative, an endpoint MUST
+		 * generate a connection error of type FRAME_ENCODING_ERROR.
+		 */
+		if (gap + 2 > smallest || range > smallest - gap - 2) {
+			frame->errcode = QUIC_TRANSPORT_ERROR_FRAME_ENCODING;
+			return -EINVAL;
+		}
+		smallest = smallest - gap - 2 - range;
+	}
+
+	if (type == QUIC_FRAME_ACK_ECN &&
+	    (!quic_get_var(&p, &len, &ecn_count[QUIC_ECN_ECT0]) ||
+	     !quic_get_var(&p, &len, &ecn_count[QUIC_ECN_ECT1]) ||
+	     !quic_get_var(&p, &len, &ecn_count[QUIC_ECN_CE])))
+		return -EINVAL;
+
+	max_pn_acked = space->max_pn_acked_seen;
+	quic_pnspace_reset_ecn_acked(space);
+
+	smallest = largest - first_range;
+	/* Adjust by the ACK delay exponent, capping to avoid shift/u32
+	 * overflow; an overlarge delay is dropped by the RTT update.
+	 */
+	delay = min_t(u64, delay, U32_MAX >> outq->ack_delay_exponent);
+	delay <<= outq->ack_delay_exponent;
+	if (quic_is_established(sk) && delay > cong->max_ack_delay)
+		delay = cong->max_ack_delay;
+
+	/* rfc9002#section-7.8:
+	 *
+	 * Snapshot whether the sender was cwnd-limited before processing this
+	 * ACK batch. One MSS of slack matches the send-path blocking check.
+	 */
+	cong->window_limited = outq->inflight + cong->mss > outq->window;
+
+	/* ACK transmitted packets within [smallest, largest] range. */
+	quic_outq_transmitted_sack(sk, level, (s64)largest, (s64)smallest,
+				   (s64)largest, delay, &time, gfp);
+	quic_pnspace_set_max_pn_acked_seen(space, (s64)largest);
+
+	for (i = 0; i < count; i++) {
+		if (!quic_get_var(&gap_p, &gap_len, &gap) ||
+		    !quic_get_var(&gap_p, &gap_len, &range))
+			return -EINVAL;
+		if (gap + 2 > smallest || range > smallest - gap - 2) {
+			frame->errcode = QUIC_TRANSPORT_ERROR_FRAME_ENCODING;
+			return -EINVAL;
+		}
+		largest = smallest - gap - 2;
+		smallest = largest - range;
+		/* Only process first QUIC_PN_MAP_MAX_GABS to limit resources */
+		if (i >= QUIC_PN_MAP_MAX_GABS)
+			break;
+		quic_outq_transmitted_sack(sk, level, (s64)largest,
+					   (s64)smallest, -1, 0, NULL, gfp);
+	}
+
+	if (type != QUIC_FRAME_ACK_ECN) {
+		/* ECN-marked packets acknowledged without ECN counts; skip
+		 * reordered ACKs as below.
+		 */
+		if (space->max_pn_acked_seen > max_pn_acked &&
+		    quic_pnspace_has_ecn_acked(space))
+			quic_outq_reset_ecn(sk, true);
+		goto out;
+	}
+
+	/* rfc9000#section-13.4.2.1:
+	 *
+	 * Validating ECN counts from reordered ACK frames can result in
+	 * failure. An endpoint MUST NOT fail ECN validation as a result of
+	 * processing an ACK frame that does not increase the largest
+	 * acknowledged packet number.
+	 */
+	if (space->max_pn_acked_seen > max_pn_acked &&
+	    !quic_pnspace_validate_ecn(space, ecn_count)) {
+		quic_outq_reset_ecn(sk, true);
+		goto out;
+	}
+	if (quic_pnspace_set_ecn_peer(space, ecn_count)) {
+		quic_cong_on_process_ecn(cong, time);
+		quic_outq_sync_window(sk, cong->window);
+	}
+out:
+	return (int)(frame->len - len);
 }
 
 static int quic_frame_new_conn_id_process(struct sock *sk,
 					  struct quic_frame *frame, u8 type,
 					  gfp_t gfp)
 {
-	return -EOPNOTSUPP;
+	struct quic_conn_id_set *id_set = quic_dest(sk);
+	u64 seqno, prior, length, first, last;
+	struct quic_conn_id dcid = {};
+	u8 *p = frame->data, *token;
+	u32 len = frame->len;
+	int err;
+
+	if (!quic_conn_id_active(id_set)->len) {
+		/* rfc9000#section-19.15:
+		 *
+		 * An endpoint that is sending packets with a zero-length
+		 * Destination Connection ID MUST treat receipt of a
+		 * NEW_CONNECTION_ID frame as a connection error of type
+		 * PROTOCOL_VIOLATION.
+		 */
+		frame->errcode = QUIC_TRANSPORT_ERROR_PROTOCOL_VIOLATION;
+		return -EINVAL;
+	}
+	if (!quic_get_var(&p, &len, &seqno) || seqno > U32_MAX ||
+	    !quic_get_var(&p, &len, &prior) ||
+	    !quic_get_int(&p, &len, &length, 1))
+		return -EINVAL;
+	/* rfc9000#section-19.15: a Length outside 1..20 or a Retire Prior To
+	 * greater than the Sequence Number is a FRAME_ENCODING_ERROR.
+	 */
+	if (!length || length > QUIC_CONN_ID_MAX_LEN || prior > seqno) {
+		frame->errcode = QUIC_TRANSPORT_ERROR_FRAME_ENCODING;
+		return -EINVAL;
+	}
+	if (length + QUIC_CONN_ID_TOKEN_LEN > len)
+		return -EINVAL;
+
+	memcpy(dcid.data, p, length);
+	dcid.len = (u8)length;
+	token = p + length;
+
+	/* Reject prior beyond the last CID to limit out-of-order
+	 * NEW_CONNECTION_ID frames cached in the list, unless the frame adds
+	 * the next CID and retires all earlier ones.
+	 */
+	last = quic_conn_id_last_number(id_set);
+	if (prior > last && seqno != last + 1)
+		return -EINVAL;
+
+	first = quic_conn_id_first_number(id_set);
+	if (seqno < first) /* This seqno was already used, skip processing. */
+		goto out;
+	if (prior < first)
+		prior = first;
+	if (seqno - prior + 1 > id_set->max_count) {
+		/* rfc9000#section-5.1.1:
+		 *
+		 * After processing a NEW_CONNECTION_ID frame and adding and
+		 * retiring active connection IDs, if the number of active
+		 * connection IDs exceeds the value advertised in its
+		 * active_connection_id_limit transport parameter, an endpoint
+		 * MUST close the connection with an error of type
+		 * CONNECTION_ID_LIMIT_ERROR.
+		 */
+		frame->errcode = QUIC_TRANSPORT_ERROR_CONNECTION_ID_LIMIT;
+		return -EINVAL;
+	}
+
+	err = quic_conn_id_add(id_set, &dcid, seqno, token, gfp);
+	if (err)
+		return err;
+
+	/* If path migration is pending due to missing connection IDs, trigger
+	 * probing on the alternate path to continue the migration.
+	 */
+	if (quic_path_alt_state(quic_paths(sk), QUIC_PATH_ALT_PENDING))
+		quic_outq_probe_path_alt(sk, true, gfp);
+
+out:
+	/* rfc9000#section-5.1.2:
+	 *
+	 * Upon receipt of an increased Retire Prior To field, the peer MUST
+	 * stop using the corresponding connection IDs and retire them with
+	 * RETIRE_CONNECTION_ID frames before adding the newly provided
+	 * connection ID to the set of active connection IDs.
+	 */
+	if (prior > first && prior <= quic_conn_id_last_number(id_set)) {
+		err = quic_outq_transmit_retire_conn_id(sk, prior, frame->path,
+							true, gfp);
+		if (err)
+			return err;
+	}
+
+	len -= (length + QUIC_CONN_ID_TOKEN_LEN);
+	return (int)(frame->len - len);
 }
 
 static int quic_frame_retire_conn_id_process(struct sock *sk,
 					     struct quic_frame *frame, u8 type,
 					     gfp_t gfp)
 {
-	return -EOPNOTSUPP;
+	struct quic_conn_id_set *id_set = quic_source(sk);
+	struct quic_connection_id_info info = {};
+	struct quic_conn_id *conn_id;
+	u64 seqno, last, first;
+	u32 len = frame->len;
+	u8 *p = frame->data;
+	int err;
+
+	if (!quic_conn_id_active(id_set)->len) {
+		/* rfc9000#section-19.16:
+		 *
+		 * An endpoint that provides a zero-length connection ID MUST
+		 * treat receipt of a RETIRE_CONNECTION_ID frame as a
+		 * connection error of type PROTOCOL_VIOLATION.
+		 */
+		frame->errcode = QUIC_TRANSPORT_ERROR_PROTOCOL_VIOLATION;
+		return -EINVAL;
+	}
+	if (!quic_get_var(&p, &len, &seqno))
+		return -EINVAL;
+
+	if (QUIC_SKB_CB(frame->skb)->seqno == seqno) {
+		/* The sequence number specified in a RETIRE_CONNECTION_ID
+		 * frame MUST NOT refer to the Destination Connection ID field
+		 * of the packet in which the frame is contained. The peer MAY
+		 * treat this as a connection error of type PROTOCOL_VIOLATION.
+		 */
+		frame->errcode = QUIC_TRANSPORT_ERROR_PROTOCOL_VIOLATION;
+		return -EINVAL;
+	}
+	first = quic_conn_id_first_number(id_set);
+	last  = quic_conn_id_last_number(id_set);
+	if (seqno > last) {
+		/* rfc9000#section-19.16:
+		 *
+		 * Receipt of a RETIRE_CONNECTION_ID frame containing a sequence
+		 * number greater than any previously sent to the peer MUST be
+		 * treated as a connection error of type PROTOCOL_VIOLATION.
+		 */
+		frame->errcode = QUIC_TRANSPORT_ERROR_PROTOCOL_VIOLATION;
+		return -EINVAL;
+	}
+	if (seqno + 1 + id_set->max_count > U32_MAX)
+		return -EINVAL;
+	conn_id = quic_conn_id_find(id_set, seqno);
+	if (seqno >= first && conn_id && !quic_conn_id_dead(conn_id)) {
+		if (id_set->use_count == 1) {
+			/* Retiring the last active Connection ID is a
+			 * PROTOCOL_VIOLATION.
+			 */
+			frame->errcode =
+				QUIC_TRANSPORT_ERROR_PROTOCOL_VIOLATION;
+			return -EINVAL;
+		}
+
+		/* Notify application of connection IDs change. */
+		quic_conn_id_retire(id_set, seqno);
+		first = quic_conn_id_first_number(id_set);
+		info.prior_to = first;
+		conn_id = quic_conn_id_active(id_set);
+		info.active = quic_conn_id_number(conn_id);
+		quic_inq_event_recv(sk, QUIC_EVENT_CONNECTION_ID, &info,
+				    sizeof(info), gfp);
+	}
+
+	/* rfc9000#section-5.1.2:
+	 *
+	 * Sending a RETIRE_CONNECTION_ID frame indicates that the connection
+	 * ID will not be used again and requests that the peer replace it with
+	 * a new connection ID using a NEW_CONNECTION_ID frame.
+	 */
+	err = quic_outq_transmit_new_conn_id(sk, first, frame->path, true,
+					     gfp);
+	if (err)
+		return err;
+	return (int)(frame->len - len);
 }
 
 static int quic_frame_new_token_process(struct sock *sk,
 					struct quic_frame *frame, u8 type,
 					gfp_t gfp)
 {
-	return -EOPNOTSUPP;
+	struct quic_data *token = quic_token(sk);
+	u32 len = frame->len;
+	u8 *p = frame->data;
+	u64 length;
+
+	if (quic_is_serv(sk)) {
+		/* rfc9000#section-19.7:
+		 *
+		 * A server MUST treat receipt of a NEW_TOKEN frame as a
+		 * connection error of type PROTOCOL_VIOLATION.
+		 */
+		frame->errcode = QUIC_TRANSPORT_ERROR_PROTOCOL_VIOLATION;
+		return -EINVAL;
+	}
+
+	if (!quic_get_var(&p, &len, &length) || length > len ||
+	    length > QUIC_TOKEN_MAX_LEN)
+		return -EINVAL;
+	if (!length) {
+		/* rfc9000#section-19.7:
+		 *
+		 * The token MUST NOT be empty. A client MUST treat receipt of
+		 * a NEW_TOKEN frame with an empty Token field as a connection
+		 * error of type FRAME_ENCODING_ERROR.
+		 */
+		frame->errcode = QUIC_TRANSPORT_ERROR_FRAME_ENCODING;
+		return -EINVAL;
+	}
+
+	/* Store the token internally so user space can retrieve it via
+	 * getsockopt().
+	 */
+	if (quic_data_dup(token, p, length, gfp))
+		return -ENOMEM;
+	/* Notify upper layers that a valid NEW_TOKEN was received. */
+	quic_inq_event_recv(sk, QUIC_EVENT_NEW_TOKEN, token->data, token->len,
+			    gfp);
+
+	len -= length;
+	return (int)(frame->len - len);
 }
 
 static int quic_frame_handshake_done_process(struct sock *sk,
 					     struct quic_frame *frame, u8 type,
 					     gfp_t gfp)
 {
-	return -EOPNOTSUPP;
+	struct quic_path_group *paths = quic_paths(sk);
+
+	if (quic_is_serv(sk)) {
+		/* rfc9000#section-19.20:
+		 *
+		 * A server MUST treat receipt of a HANDSHAKE_DONE frame as a
+		 * connection error of type PROTOCOL_VIOLATION.
+		 */
+		frame->errcode = QUIC_TRANSPORT_ERROR_PROTOCOL_VIOLATION;
+		return -EINVAL;
+	}
+
+	/* Handshake is complete and clean up transmitted handshake packets. */
+	paths->validated = 1;
+	quic_outq_space_discard(sk, QUIC_CRYPTO_HANDSHAKE, gfp);
+
+	if (paths->pref_addr) {
+		/* Initiate probing on the new path to validate it (e.g., send
+		 * PATH_CHALLENGE).  This starts the connection migration
+		 * procedure.
+		 */
+		quic_outq_probe_path_alt(sk, true, gfp);
+		paths->pref_addr = 0;
+	}
+	return 0;
 }
 
 static int quic_frame_padding_process(struct sock *sk, struct quic_frame *frame,
 				      u8 type, gfp_t gfp)
 {
-	return -EOPNOTSUPP;
+	u8 *p = frame->data;
+
+	/* Some implementations put the PADDING frame ahead of other frames.
+	 * We need to skip over zero bytes and find the first non-zero byte,
+	 * which marks the start of the next frame.
+	 */
+	for (; p != frame->data + frame->len && !(*p); p++)
+		;
+	return (int)(p - frame->data);
 }
 
 static int quic_frame_ping_process(struct sock *sk, struct quic_frame *frame,
 				   u8 type, gfp_t gfp)
 {
-	return -EOPNOTSUPP;
+	return 0; /* No content. */
 }
 
 static int quic_frame_path_challenge_process(struct sock *sk,
 					     struct quic_frame *frame, u8 type,
 					     gfp_t gfp)
 {
-	return -EOPNOTSUPP;
+	u8 entropy[QUIC_PATH_ENTROPY_LEN];
+	struct quic_frame *pos;
+	u32 len = frame->len;
+	int err;
+
+	if (len < QUIC_PATH_ENTROPY_LEN)
+		return -EINVAL;
+	/* rfc9000#section-19.17:
+	 *
+	 * The recipient of this frame MUST generate a PATH_RESPONSE frame
+	 * containing the same Data value.
+	 */
+	memcpy(entropy, frame->data, QUIC_PATH_ENTROPY_LEN);
+
+	/* Keep at most one unsent PATH_RESPONSE per path. */
+	pos = quic_outq_control_find(sk, QUIC_FRAME_PATH_RESPONSE, frame->path);
+	if (pos) {
+		memcpy(pos->data + 1, entropy, QUIC_PATH_ENTROPY_LEN);
+		goto out;
+	}
+
+	err = quic_outq_transmit_frame(sk, QUIC_FRAME_PATH_RESPONSE, entropy,
+				       frame->path, true, gfp);
+	if (err)
+		return err;
+
+out:
+	len -= QUIC_PATH_ENTROPY_LEN;
+	return (int)(frame->len - len);
 }
 
 static int quic_frame_reset_stream_process(struct sock *sk,
 					   struct quic_frame *frame, u8 type,
 					   gfp_t gfp)
 {
-	return -EOPNOTSUPP;
+	struct quic_stream_table *streams = quic_streams(sk);
+	struct quic_outqueue *outq = quic_outq(sk);
+	struct quic_inqueue *inq = quic_inq(sk);
+	struct quic_stream_update update = {};
+	u64 stream_id, errcode, finalsz;
+	struct quic_stream *stream;
+	u32 len = frame->len;
+	u8 *p = frame->data;
+	int err;
+
+	if (!quic_get_var(&p, &len, &stream_id) ||
+	    !quic_get_var(&p, &len, &errcode) ||
+	    !quic_get_var(&p, &len, &finalsz))
+		return -EINVAL;
+
+	stream = quic_stream_get(streams, (s64)stream_id, MSG_QUIC_STREAM_NEW,
+				 quic_is_serv(sk), false, false, sock_net(sk),
+				 gfp);
+	if (IS_ERR(stream)) {
+		/* rfc9000#section-19.4:
+		 *
+		 * An endpoint that receives a RESET_STREAM frame for a
+		 * send-only stream MUST terminate the connection with error
+		 * STREAM_STATE_ERROR.
+		 */
+		err = quic_frame_stream_error(stream, frame);
+		if (err)
+			return err;
+		goto out;
+	}
+
+	if (finalsz < stream->recv.highest ||
+	    (stream->recv.state == QUIC_STREAM_RECV_STATE_SIZE_KNOWN &&
+	     stream->recv.finalsz != finalsz)) {
+		/* rfc9000#section-4.5:
+		 *
+		 * Once a final size for a stream is known, it cannot change.
+		 * If a RESET_STREAM or STREAM frame is received indicating a
+		 * change in the final size for the stream, an endpoint SHOULD
+		 * respond with an error of type FINAL_SIZE_ERROR.
+		 */
+		frame->errcode = QUIC_TRANSPORT_ERROR_FINAL_SIZE;
+		return -EINVAL;
+	}
+
+	if (stream->recv.state >= QUIC_STREAM_RECV_STATE_RECVD) {
+		if (finalsz != stream->recv.offset) {
+			frame->errcode = QUIC_TRANSPORT_ERROR_FINAL_SIZE;
+			return -EINVAL;
+		}
+		goto out; /* Skip if stream has received all data or a reset. */
+	}
+
+	if (finalsz > stream->recv.max_bytes ||
+	    inq->highest + (finalsz - stream->recv.highest) > inq->max_bytes) {
+		frame->errcode = QUIC_TRANSPORT_ERROR_FLOW_CONTROL;
+		return -EINVAL;
+	}
+
+	/* Notify that stream has received a reset. */
+	update.id = (s64)stream_id;
+	update.state = QUIC_STREAM_RECV_STATE_RESET_RECVD;
+	update.errcode = errcode;
+	update.finalsz = finalsz;
+	quic_inq_event_recv(sk, QUIC_EVENT_STREAM_UPDATE, &update,
+			    sizeof(update), gfp);
+
+	/* rfc9000#section-3.2:
+	 *
+	 * Receiving a RESET_STREAM frame in the "Recv" or "Size Known" state
+	 * causes the stream to enter the "Reset Recvd" state.
+	 */
+	stream->recv.state = update.state;
+	stream->recv.finalsz = update.finalsz;
+	stream->recv.offset = update.finalsz;
+
+	/* rfc9000#section-19.4:
+	 *
+	 * A receiver of RESET_STREAM can discard any data that it already
+	 * received on that stream.
+	 */
+	quic_inq_list_purge(sk, &inq->stream_list, stream);
+	quic_inq_list_purge(sk, &inq->early_list, stream);
+	quic_inq_list_purge(sk, &inq->recv_list, stream);
+
+	/* Purge stream receive control frames, e.g. MAX_STREAM_DATA and
+	 * STOP_SENDING.
+	 */
+	quic_outq_list_purge(sk, &outq->transmitted_list, stream);
+	quic_outq_list_purge(sk, &outq->control_list, stream);
+
+	/* Account remaining stream data as consumed for connection-level flow
+	 * control. Otherwise inq->bytes diverges from peer outq->bytes after
+	 * RESET_STREAM.
+	 */
+	inq->highest += (finalsz - stream->recv.highest);
+	quic_inq_flow_control(sk, NULL, finalsz - stream->recv.bytes, gfp);
+
+	/* Advance recv.highest too, so bytes accounted here are not re-checked
+	 * against the flow-control budget by a reordered STREAM frame.
+	 */
+	stream->recv.highest = finalsz;
+
+	/* Release the receive stream. */
+	quic_stream_put(streams, stream, quic_is_serv(sk), false);
+out:
+	return (int)(frame->len - len);
 }
 
 static int quic_frame_stop_sending_process(struct sock *sk,
 					   struct quic_frame *frame, u8 type,
 					   gfp_t gfp)
 {
-	return -EOPNOTSUPP;
+	struct quic_stream_table *streams = quic_streams(sk);
+	struct quic_stream_update update = {};
+	struct quic_stream *stream;
+	struct quic_errinfo info;
+	u64 stream_id, errcode;
+	u32 len = frame->len;
+	u8 *p = frame->data;
+	int err;
+
+	if (!quic_get_var(&p, &len, &stream_id) ||
+	    !quic_get_var(&p, &len, &errcode))
+		return -EINVAL;
+
+	stream = quic_stream_get(streams, (s64)stream_id, MSG_QUIC_STREAM_NEW,
+				 quic_is_serv(sk), true, false, sock_net(sk),
+				 gfp);
+	if (IS_ERR(stream)) {
+		/* rfc9000#section-19.5:
+		 *
+		 * Receiving a STOP_SENDING frame for a locally initiated
+		 * stream that has not yet been created MUST be treated as a
+		 * connection error of type STREAM_STATE_ERROR.  An endpoint
+		 * that receives a STOP_SENDING frame for a receive-only stream
+		 * MUST terminate the connection with error STREAM_STATE_ERROR.
+		 */
+		err = quic_frame_stream_error(stream, frame);
+		if (err)
+			return err;
+		goto out;
+	}
+
+	if (stream->send.state >= QUIC_STREAM_SEND_STATE_RECVD)
+		goto out;
+
+	/* rfc9000#section-3.1:
+	 *
+	 * Alternatively, an endpoint might receive a STOP_SENDING frame from
+	 * its peer. In either case, the endpoint sends a RESET_STREAM frame,
+	 * which causes the stream to enter the "Reset Sent" state.
+	 */
+	info.stream_id = (s64)stream_id;
+	info.errcode = errcode;
+	err = quic_outq_transmit_frame(sk, QUIC_FRAME_RESET_STREAM, &info, 0,
+				       true, gfp);
+	if (err)
+		return err;
+
+	/* Notify that stream has received a stop_sending and sent a reset. */
+	update.id = (s64)stream_id;
+	update.state = QUIC_STREAM_SEND_STATE_RESET_SENT;
+	update.errcode = errcode;
+	update.finalsz = stream->send.bytes;
+	quic_inq_event_recv(sk, QUIC_EVENT_STREAM_UPDATE, &update,
+			    sizeof(update), gfp);
+
+	stream->send.state = update.state;
+	sk->sk_write_space(sk);
+out:
+	return (int)(frame->len - len);
 }
 
 static int quic_frame_max_data_process(struct sock *sk,
 				       struct quic_frame *frame, u8 type,
 				       gfp_t gfp)
 {
-	return -EOPNOTSUPP;
+	struct quic_outqueue *outq = quic_outq(sk);
+	u32 len = frame->len;
+	u8 *p = frame->data;
+	u64 max_bytes;
+
+	if (!quic_get_var(&p, &len, &max_bytes))
+		return -EINVAL;
+
+	if (max_bytes > outq->max_bytes) {
+		/* Update only if the peer increases the allowed send data.
+		 * Wake up processes blocked while attempting to send more
+		 * data.
+		 */
+		outq->max_bytes = max_bytes;
+		sk->sk_write_space(sk);
+	}
+
+	return (int)(frame->len - len);
 }
 
 static int quic_frame_max_stream_data_process(struct sock *sk,
 					      struct quic_frame *frame, u8 type,
 					      gfp_t gfp)
 {
-	return -EOPNOTSUPP;
+	struct quic_stream_table *streams = quic_streams(sk);
+	struct quic_stream_max_data data;
+	struct quic_stream *stream;
+	u64 max_bytes, stream_id;
+	u32 len = frame->len;
+	u8 *p = frame->data;
+	int err;
+
+	if (!quic_get_var(&p, &len, &stream_id) ||
+	    !quic_get_var(&p, &len, &max_bytes))
+		return -EINVAL;
+
+	stream = quic_stream_get(streams, (s64)stream_id, MSG_QUIC_STREAM_NEW,
+				 quic_is_serv(sk), true, false, sock_net(sk),
+				 gfp);
+	if (IS_ERR(stream)) {
+		/* rfc9000#section-19.10:
+		 *
+		 * Receiving a MAX_STREAM_DATA frame for a locally initiated
+		 * stream that has not yet been created MUST be treated as a
+		 * connection error of type STREAM_STATE_ERROR. An endpoint
+		 * that receives a MAX_STREAM_DATA frame for a receive-only
+		 * stream MUST terminate the connection with error
+		 * STREAM_STATE_ERROR.
+		 */
+		err = quic_frame_stream_error(stream, frame);
+		if (err)
+			return err;
+		goto out;
+	}
+
+	if (max_bytes > stream->send.max_bytes) {
+		/* Update only if the peer increases the allowed send data.
+		 * Wake up processes blocked while attempting to send more
+		 * data.
+		 */
+		stream->send.max_bytes = max_bytes;
+		sk->sk_write_space(sk);
+		/* Notify the application of updated per-stream flow control.
+		 * This is useful for userspace to prioritize or schedule data
+		 * transmission across multiple streams.
+		 */
+		data.id = stream->id;
+		data.max_data = max_bytes;
+		quic_inq_event_recv(sk, QUIC_EVENT_STREAM_MAX_DATA, &data,
+				    sizeof(data), gfp);
+	}
+out:
+	return (int)(frame->len - len);
 }
 
+#define QUIC_MAX_STREAMS_LIMIT	BIT_ULL(60)
+
 static int quic_frame_max_streams_uni_process(struct sock *sk,
 					      struct quic_frame *frame,
 					      u8 type, gfp_t gfp)
 {
-	return -EOPNOTSUPP;
+	struct quic_stream_table *streams = quic_streams(sk);
+	s64 stream_id = streams->send.max_uni_stream_id;
+	u32 len = frame->len;
+	u8 *p = frame->data;
+	u64 max;
+
+	if (!quic_get_var(&p, &len, &max))
+		return -EINVAL;
+
+	if (max > QUIC_MAX_STREAMS_LIMIT) {
+		/* rfc9000#section-19.11:
+		 *
+		 * This value cannot exceed 2^60, as it is not possible to
+		 * encode stream IDs larger than 2^62-1. Receipt of a frame
+		 * that permits opening of a stream larger than this limit MUST
+		 * be treated as a connection error of type
+		 * FRAME_ENCODING_ERROR.
+		 */
+		frame->errcode = QUIC_TRANSPORT_ERROR_FRAME_ENCODING;
+		return -EINVAL;
+	}
+
+	/* rfc9000#section-19.11:
+	 *
+	 * Loss or reordering can cause an endpoint to receive a MAX_STREAMS
+	 * frame with a lower stream limit than was previously received.
+	 * MAX_STREAMS frames that do not increase the stream limit MUST be
+	 * ignored.
+	 */
+	if (max <= quic_stream_id_to_streams(stream_id))
+		goto out;
+
+	type = QUIC_STREAM_TYPE_CLIENT_UNI;
+	if (quic_is_serv(sk))
+		type = QUIC_STREAM_TYPE_SERVER_UNI;
+	/* Notify the application of updated maximum uni-directional stream ID
+	 * allowed to open.
+	 */
+	stream_id = quic_stream_streams_to_id(max, type);
+	quic_inq_event_recv(sk, QUIC_EVENT_STREAM_MAX_STREAM, &stream_id,
+			    sizeof(stream_id), gfp);
+
+	streams->send.max_uni_stream_id = stream_id;
+	/* Wake up processes blocked while attempting to open a stream. */
+	sk->sk_write_space(sk);
+out:
+	return (int)(frame->len - len);
 }
 
 static int quic_frame_max_streams_bidi_process(struct sock *sk,
 					       struct quic_frame *frame,
 					       u8 type, gfp_t gfp)
 {
-	return -EOPNOTSUPP;
+	struct quic_stream_table *streams = quic_streams(sk);
+	u32 len = frame->len;
+	u8 *p = frame->data;
+	s64 stream_id;
+	u64 max;
+
+	if (!quic_get_var(&p, &len, &max))
+		return -EINVAL;
+
+	/* Similar to quic_frame_max_streams_uni_process(), but applies to
+	 * bidirectional streams.
+	 */
+	if (max > QUIC_MAX_STREAMS_LIMIT) {
+		frame->errcode = QUIC_TRANSPORT_ERROR_FRAME_ENCODING;
+		return -EINVAL;
+	}
+
+	stream_id = streams->send.max_bidi_stream_id;
+	if (max <= quic_stream_id_to_streams(stream_id))
+		goto out;
+
+	type = QUIC_STREAM_TYPE_CLIENT_BIDI;
+	if (quic_is_serv(sk))
+		type = QUIC_STREAM_TYPE_SERVER_BIDI;
+	stream_id = quic_stream_streams_to_id(max, type);
+	quic_inq_event_recv(sk, QUIC_EVENT_STREAM_MAX_STREAM, &stream_id,
+			    sizeof(stream_id), gfp);
+
+	streams->send.max_bidi_stream_id = stream_id;
+	sk->sk_write_space(sk);
+out:
+	return (int)(frame->len - len);
 }
 
 static int quic_frame_connection_close_process(struct sock *sk,
 					       struct quic_frame *frame,
 					       u8 type, gfp_t gfp)
 {
-	return -EOPNOTSUPP;
+	struct quic_outqueue *outq = quic_outq(sk);
+	struct quic_connection_close c = {};
+	u64 err_code, phrase_len, ftype = 0;
+	u8 *p = frame->data, *data = NULL;
+	u32 len = frame->len;
+
+	if (!quic_get_var(&p, &len, &err_code))
+		return -EINVAL;
+	if (type == QUIC_FRAME_CONNECTION_CLOSE &&
+	    !quic_get_var(&p, &len, &ftype))
+		return -EINVAL;
+
+	if (!quic_get_var(&p, &len, &phrase_len) || phrase_len > len)
+		return -EINVAL;
+
+	/* Notify that the peer closed connection with error info. */
+	if (phrase_len) {
+		if (phrase_len > QUIC_CLOSE_PHRASE_BUFFER_SIZE - 1)
+			phrase_len = QUIC_CLOSE_PHRASE_BUFFER_SIZE - 1;
+		memcpy(c.phrase, p, phrase_len);
+		data = kmemdup(c.phrase, phrase_len + 1, gfp);
+	}
+	if (type == QUIC_FRAME_CONNECTION_CLOSE)
+		QUIC_INC_STATS(sock_net(sk), QUIC_MIB_FRM_INCLOSES);
+	c.errcode = err_code;
+	c.frame = ftype;
+	quic_inq_event_recv(sk, QUIC_EVENT_CONNECTION_CLOSE, &c, sizeof(c),
+			    gfp);
+
+	/* Save close frame info so that user space can retrieve it via
+	 * getsockopt().
+	 */
+	outq->close_errcode = err_code;
+	outq->close_frame = ftype;
+	kfree(outq->close_phrase);
+	outq->close_phrase = data;
+
+	quic_set_state(sk, QUIC_SS_CLOSED);
+	pr_debug("%s: level: %d, errcode: %u, frame: %u\n", __func__,
+		 frame->level, c.errcode, c.frame);
+
+	/* Stop processing further frames after a CLOSE frame. */
+	return (int)frame->len;
 }
 
 static int quic_frame_data_blocked_process(struct sock *sk,
 					   struct quic_frame *frame, u8 type,
 					   gfp_t gfp)
 {
-	return -EOPNOTSUPP;
+	struct quic_inqueue *inq = quic_inq(sk);
+	u64 window, max_bytes, recv_max_bytes;
+	u32 len = frame->len;
+	u8 *p = frame->data;
+	int err;
+
+	if (!quic_get_var(&p, &len, &max_bytes))
+		return -EINVAL;
+
+	/* rfc9000#section-19.12:
+	 *
+	 * DATA_BLOCKED frames can be used as input to tuning of flow control
+	 * algorithms.
+	 *
+	 * Like quic_inq_flow_control() but without the window-growth threshold.
+	 */
+	window = inq->max_data;
+	if (sk_under_memory_pressure(sk))
+		window >>= 1;
+	recv_max_bytes = inq->max_bytes;
+	if (recv_max_bytes >= inq->bytes + window)
+		goto out;
+
+	inq->max_bytes = inq->bytes + window;
+	err = quic_outq_transmit_frame(sk, QUIC_FRAME_MAX_DATA, inq, 0, true,
+				       gfp);
+	if (err) {
+		/* If sending fails, restore previous max_bytes value. */
+		inq->max_bytes = recv_max_bytes;
+		return err;
+	}
+out:
+	return (int)(frame->len - len);
 }
 
 static int quic_frame_stream_data_blocked_process(struct sock *sk,
 						  struct quic_frame *frame,
 						  u8 type, gfp_t gfp)
 {
-	return -EOPNOTSUPP;
+	struct quic_stream_table *streams = quic_streams(sk);
+	u64 stream_id, max_bytes, recv_max_bytes;
+	u32 window, len = frame->len;
+	struct quic_stream *stream;
+	u8 *p = frame->data;
+	int err;
+
+	if (!quic_get_var(&p, &len, &stream_id) ||
+	    !quic_get_var(&p, &len, &max_bytes))
+		return -EINVAL;
+
+	stream = quic_stream_get(streams, (s64)stream_id, MSG_QUIC_STREAM_NEW,
+				 quic_is_serv(sk), false, false, sock_net(sk),
+				 gfp);
+	if (IS_ERR(stream)) {
+		/* rfc9000#section-19.13:
+		 *
+		 * An endpoint that receives a STREAM_DATA_BLOCKED frame for a
+		 * send-only stream MUST terminate the connection with error
+		 * STREAM_STATE_ERROR.
+		 */
+		err = quic_frame_stream_error(stream, frame);
+		if (err)
+			return err;
+		goto out;
+	}
+
+	if (stream->recv.state >= QUIC_STREAM_RECV_STATE_RECVD)
+		goto out; /* Skip if stream has received all data or a reset. */
+
+	/* Follows the same processing logic as
+	 * quic_frame_data_blocked_process().
+	 */
+	window = stream->recv.window;
+	if (sk_under_memory_pressure(sk))
+		window >>= 1;
+	recv_max_bytes = stream->recv.max_bytes;
+	if (recv_max_bytes >= stream->recv.bytes + window)
+		goto out;
+
+	stream->recv.max_bytes = stream->recv.bytes + window;
+	err = quic_outq_transmit_frame(sk, QUIC_FRAME_MAX_STREAM_DATA, stream,
+				       0, true, gfp);
+	if (err) {
+		stream->recv.max_bytes = recv_max_bytes;
+		return err;
+	}
+out:
+	return (int)(frame->len - len);
 }
 
 static int quic_frame_streams_blocked_uni_process(struct sock *sk,
 						  struct quic_frame *frame,
 						  u8 type, gfp_t gfp)
 {
-	return -EOPNOTSUPP;
+	struct quic_stream_table *streams = quic_streams(sk);
+	s64 stream_id = streams->recv.max_uni_stream_id;
+	u32 len = frame->len;
+	u8 *p = frame->data;
+	u64 max;
+	int err;
+
+	if (!quic_get_var(&p, &len, &max))
+		return -EINVAL;
+	if (max > QUIC_MAX_STREAMS_LIMIT) {
+		/* rfc9000#section-19.14:
+		 *
+		 * This value cannot exceed 2^60, as it is not possible to
+		 * encode stream IDs larger than 2^62-1. Receipt of a frame
+		 * that encodes a larger stream ID MUST be treated as a
+		 * connection error of type STREAM_LIMIT_ERROR or
+		 * FRAME_ENCODING_ERROR.
+		 */
+		frame->errcode = QUIC_TRANSPORT_ERROR_FRAME_ENCODING;
+		return -EINVAL;
+	}
+	if (max >= quic_stream_id_to_streams(stream_id))
+		goto out; /* Peer already knows the current limit. */
+	/* Prevent resource exhaustion: Only send MAX_STREAMS response if we
+	 * haven't already sent one that's awaiting acknowledgment.
+	 */
+	if (streams->recv.uni_blocked)
+		goto out;
+	max = quic_stream_id_to_streams(stream_id);
+	err = quic_outq_transmit_frame(sk, QUIC_FRAME_MAX_STREAMS_UNI, &max, 0,
+				       true, gfp);
+	if (err)
+		return err;
+	streams->recv.uni_blocked = 1;
+out:
+	return (int)(frame->len - len);
 }
 
 static int quic_frame_streams_blocked_bidi_process(struct sock *sk,
 						   struct quic_frame *frame,
 						   u8 type, gfp_t gfp)
 {
-	return -EOPNOTSUPP;
+	struct quic_stream_table *streams = quic_streams(sk);
+	u32 len = frame->len;
+	u8 *p = frame->data;
+	s64 stream_id;
+	u64 max;
+	int err;
+
+	if (!quic_get_var(&p, &len, &max))
+		return -EINVAL;
+	/* Follows the same processing logic as
+	 * quic_frame_streams_blocked_uni_process().
+	 */
+	if (max > QUIC_MAX_STREAMS_LIMIT) {
+		frame->errcode = QUIC_TRANSPORT_ERROR_FRAME_ENCODING;
+		return -EINVAL;
+	}
+	stream_id = streams->recv.max_bidi_stream_id;
+	if (max >= quic_stream_id_to_streams(stream_id))
+		goto out;
+	if (streams->recv.bidi_blocked)
+		goto out;
+	max = quic_stream_id_to_streams(stream_id);
+	err = quic_outq_transmit_frame(sk, QUIC_FRAME_MAX_STREAMS_BIDI, &max, 0,
+				       true, gfp);
+	if (err)
+		return err;
+	streams->recv.bidi_blocked = 1;
+out:
+	return (int)(frame->len - len);
 }
 
 static int quic_frame_path_response_process(struct sock *sk,
 					    struct quic_frame *frame, u8 type,
 					    gfp_t gfp)
 {
-	return -EOPNOTSUPP;
+	struct quic_path_group *paths = quic_paths(sk);
+	u8 local, entropy[QUIC_PATH_ENTROPY_LEN];
+	union quic_addr *sa, *da;
+	u32 len = frame->len;
+
+	if (len < QUIC_PATH_ENTROPY_LEN)
+		return -EINVAL;
+
+	/* Verify path challenge entropy. */
+	memcpy(entropy, frame->data, QUIC_PATH_ENTROPY_LEN);
+	if (crypto_memneq(paths->entropy, entropy, QUIC_PATH_ENTROPY_LEN))
+		goto out;
+
+	if (!quic_path_alt_state(paths, QUIC_PATH_ALT_PROBING))
+		goto out;
+
+	/* If this was a probe for connection migration, Promotes the alternate
+	 * path (path[1]) to become the new active path.
+	 */
+	sk->sk_prot->unhash(sk);
+	quic_path_swap(paths);
+	sa = quic_path_saddr(paths, 0);
+	da = quic_path_daddr(paths, 0);
+	quic_set_sk_addr(sk, sa, true);
+	quic_set_sk_addr(sk, da, false);
+	sk->sk_prot->hash(sk);
+	/* Notify application of updated path; indicate whether it is a local
+	 * address change.
+	 */
+	if (!quic_cmp_sk_addr(sk, quic_path_saddr(paths, 1), sa)) {
+		local = 1;
+		quic_inq_event_recv(sk, QUIC_EVENT_CONNECTION_MIGRATION,
+				    &local, sizeof(local), gfp);
+	}
+	if (!quic_cmp_sk_addr(sk, quic_path_daddr(paths, 1), da)) {
+		local = 0;
+		quic_inq_event_recv(sk, QUIC_EVENT_CONNECTION_MIGRATION,
+				    &local, sizeof(local), gfp);
+	}
+
+	/* Update path ID for all control and transmitted frames, reset route,
+	 * and use the active connection ID for the new path.
+	 */
+	frame->path = 0;
+	__sk_dst_reset(sk);
+	quic_outq_update_path(sk);
+	quic_conn_id_swap_active(quic_dest(sk));
+
+out:
+	len -= 8;
+	return (int)(frame->len - len);
 }
 
 static struct quic_frame *
@@ -1233,14 +2335,63 @@ static int quic_frame_invalid_process(struct sock *sk,
 				      struct quic_frame *frame, u8 type,
 				      gfp_t gfp)
 {
-	return -EOPNOTSUPP;
+	/* rfc9000#section-12.4:
+	 *
+	 * An endpoint MUST treat the receipt of a frame of unknown type as a
+	 * connection error of type FRAME_ENCODING_ERROR.
+	 */
+	frame->errcode = QUIC_TRANSPORT_ERROR_FRAME_ENCODING;
+	return -EPROTONOSUPPORT;
 }
 
 static int quic_frame_datagram_process(struct sock *sk,
 				       struct quic_frame *frame, u8 type,
 				       gfp_t gfp)
 {
-	return -EOPNOTSUPP;
+	struct quic_inqueue *inq = quic_inq(sk);
+	struct quic_frame *nframe;
+	u32 len = frame->len;
+	u8 *p = frame->data;
+	u64 payload_len;
+	int err;
+
+	payload_len = frame->len;
+	if (type == QUIC_FRAME_DATAGRAM_LEN) {
+		if (!quic_get_var(&p, &len, &payload_len) || payload_len > len)
+			return -EINVAL;
+	}
+
+	/* rfc9221#section-3:
+	 *
+	 * An endpoint that receives a DATAGRAM frame that is larger than the
+	 * value it sent in its max_datagram_frame_size transport parameter
+	 * MUST terminate the connection with an error of type
+	 * PROTOCOL_VIOLATION.
+	 */
+	if (payload_len + (p - frame->data) + 1 >
+	    inq->max_datagram_frame_size) {
+		frame->errcode = QUIC_TRANSPORT_ERROR_PROTOCOL_VIOLATION;
+		return -EINVAL;
+	}
+
+	if (!payload_len)
+		goto out;
+
+	/* Follows the same processing logic as quic_frame_crypto_process(). */
+	nframe = quic_frame_rx_alloc(frame, p, payload_len, gfp);
+	if (!nframe)
+		return -ENOMEM;
+	nframe->level = frame->level;
+	nframe->bytes = nframe->len;
+
+	err = quic_inq_dgram_recv(sk, nframe);
+	if (err) {
+		quic_frame_put(nframe);
+		return err;
+	}
+out:
+	len -= payload_len;
+	return (int)(frame->len - len);
 }
 
 static void quic_frame_padding_ack(struct sock *sk, struct quic_frame *frame,
@@ -1261,11 +2412,41 @@ static void quic_frame_ack_ack(struct sock *sk, struct quic_frame *frame,
 static void quic_frame_reset_stream_ack(struct sock *sk,
 					struct quic_frame *frame, gfp_t gfp)
 {
+	struct quic_stream_table *streams = quic_streams(sk);
+	struct quic_stream *stream = frame->stream;
+	struct quic_outqueue *outq = quic_outq(sk);
+	struct quic_stream_update update = {};
+
+	/* Notify that stream has been reset. */
+	update.id = stream->id;
+	update.state = QUIC_STREAM_SEND_STATE_RESET_RECVD;
+	update.errcode = stream->send.errcode;
+	update.finalsz = stream->send.bytes;
+	quic_inq_event_recv(sk, QUIC_EVENT_STREAM_UPDATE, &update,
+			    sizeof(update), gfp);
+
+	/* rfc9000#section-3.1:
+	 *
+	 * Once a packet containing a RESET_STREAM has been acknowledged, the
+	 * sending part of the stream enters the "Reset Recvd" state, which is
+	 * a terminal state.
+	 */
+	stream->send.state = update.state;
+	/* Release the send stream. */
+	quic_outq_list_purge(sk, &outq->transmitted_list, stream);
+	quic_outq_list_purge(sk, &outq->control_list, stream);
+	quic_outq_list_purge(sk, &outq->stream_list, stream);
+	quic_stream_put(streams, stream, quic_is_serv(sk), true);
+	/* Wake up processes blocked while attempting to open a stream. */
+	sk->sk_write_space(sk);
 }
 
 static void quic_frame_stop_sending_ack(struct sock *sk,
 					struct quic_frame *frame, gfp_t gfp)
 {
+	struct quic_stream *stream = frame->stream;
+
+	stream->recv.stop_sent = 0;
 }
 
 static void quic_frame_crypto_ack(struct sock *sk, struct quic_frame *frame,
@@ -1276,11 +2457,45 @@ static void quic_frame_crypto_ack(struct sock *sk, struct quic_frame *frame,
 static void quic_frame_new_token_ack(struct sock *sk, struct quic_frame *frame,
 				     gfp_t gfp)
 {
+	struct quic_outqueue *outq = quic_outq(sk);
+
+	outq->token_pending = 0; /* Clear to allow new NEW_TOKEN frame. */
 }
 
 static void quic_frame_stream_ack(struct sock *sk, struct quic_frame *frame,
 				  gfp_t gfp)
 {
+	struct quic_stream_table *streams = quic_streams(sk);
+	struct quic_stream *stream = frame->stream;
+	struct quic_outqueue *outq = quic_outq(sk);
+	struct quic_stream_update update = {};
+
+	stream->send.frags--;
+	if (stream->send.frags ||
+	    stream->send.state != QUIC_STREAM_SEND_STATE_SENT)
+		return; /* Skip if data in flight or stream not "Sent". */
+
+	/* Notify that stream received all data by peer. */
+	update.id = stream->id;
+	update.state = QUIC_STREAM_SEND_STATE_RECVD;
+	update.finalsz = stream->send.bytes;
+	quic_inq_event_recv(sk, QUIC_EVENT_STREAM_UPDATE, &update,
+			    sizeof(update), gfp);
+
+	/* rfc9000#section-3.1:
+	 *
+	 * Once all stream data has been successfully acknowledged, the sending
+	 * part of the stream enters the "Data Recvd" state, which is a
+	 * terminal state.
+	 */
+	stream->send.state = update.state;
+	/* Release the send stream. */
+	quic_outq_list_purge(sk, &outq->transmitted_list, stream);
+	quic_outq_list_purge(sk, &outq->control_list, stream);
+	quic_outq_list_purge(sk, &outq->stream_list, stream);
+	quic_stream_put(streams, stream, quic_is_serv(sk), true);
+	/* Wake up processes blocked while attempting to open a stream. */
+	sk->sk_write_space(sk);
 }
 
 static void quic_frame_max_data_ack(struct sock *sk, struct quic_frame *frame,
@@ -1296,34 +2511,55 @@ static void quic_frame_max_stream_data_ack(struct sock *sk,
 static void quic_frame_max_streams_bidi_ack(struct sock *sk,
 					    struct quic_frame *frame, gfp_t gfp)
 {
+	struct quic_stream_table *streams = quic_streams(sk);
+
+	streams->recv.bidi_blocked = 0;
 }
 
 static void quic_frame_max_streams_uni_ack(struct sock *sk,
 					   struct quic_frame *frame, gfp_t gfp)
 {
+	struct quic_stream_table *streams = quic_streams(sk);
+
+	streams->recv.uni_blocked = 0;
 }
 
 static void quic_frame_data_blocked_ack(struct sock *sk,
 					struct quic_frame *frame, gfp_t gfp)
 {
+	struct quic_outqueue *outq = quic_outq(sk);
+
+	outq->data_blocked = 0; /* Clear to allow new DATA_BLOCKED frame. */
 }
 
 static void quic_frame_stream_data_blocked_ack(struct sock *sk,
 					       struct quic_frame *frame,
 					       gfp_t gfp)
 {
+	struct quic_stream *stream = frame->stream;
+
+	/* Clear to allow new STREAM_DATA_BLOCKED frame. */
+	stream->send.data_blocked = 0;
 }
 
 static void quic_frame_streams_blocked_bidi_ack(struct sock *sk,
 						struct quic_frame *frame,
 						gfp_t gfp)
 {
+	struct quic_stream_table *streams = quic_streams(sk);
+
+	/* Clear to allow new STREAMS_BLOCKED_BIDI frame. */
+	streams->send.bidi_blocked = 0;
 }
 
 static void quic_frame_streams_blocked_uni_ack(struct sock *sk,
 					       struct quic_frame *frame,
 					       gfp_t gfp)
 {
+	struct quic_stream_table *streams = quic_streams(sk);
+
+	/* Clear to allow new STREAMS_BLOCKED_UNI frame. */
+	streams->send.uni_blocked = 0;
 }
 
 static void quic_frame_new_conn_id_ack(struct sock *sk,
diff --git a/net/quic/outqueue.c b/net/quic/outqueue.c
index fae46c444050..176c8b86ecc2 100644
--- a/net/quic/outqueue.c
+++ b/net/quic/outqueue.c
@@ -1418,6 +1418,17 @@ void quic_outq_update_path(struct sock *sk)
 		pos->path = 0;
 }
 
+/* Find a queued control frame of the given type and path, or NULL. */
+struct quic_frame *quic_outq_control_find(struct sock *sk, u8 type, u8 path)
+{
+	struct quic_frame *pos;
+
+	list_for_each_entry(pos, &quic_outq(sk)->control_list, list)
+		if (pos->type == type && pos->path == path)
+			return pos;
+	return NULL;
+}
+
 /* Create and queue a QUIC control frame for transmission.
  *
  * This function creates a new quic_frame with the given type and data, sets
diff --git a/net/quic/outqueue.h b/net/quic/outqueue.h
index 364b1741ba38..a0c646dc61aa 100644
--- a/net/quic/outqueue.h
+++ b/net/quic/outqueue.h
@@ -105,6 +105,7 @@ void quic_outq_retransmit_mark(struct sock *sk, u8 level);
 void quic_outq_retransmit_all(struct sock *sk, u8 level);
 void quic_outq_update_loss_timer(struct sock *sk);
 
+struct quic_frame *quic_outq_control_find(struct sock *sk, u8 type, u8 path);
 void quic_outq_space_discard(struct sock *sk, u8 level, gfp_t gfp);
 void quic_outq_reset_ecn(struct sock *sk, bool fail);
 
diff --git a/net/quic/pnspace.h b/net/quic/pnspace.h
index 562bbc139c3c..ba44f7259ebc 100644
--- a/net/quic/pnspace.h
+++ b/net/quic/pnspace.h
@@ -120,6 +120,12 @@ static inline void quic_pnspace_inc_ecn_acked(struct quic_pnspace *space,
 	space->ecn_count[QUIC_ECN_ACKED][ecn - 1]++;
 }
 
+static inline bool quic_pnspace_has_ecn_acked(struct quic_pnspace *space)
+{
+	return space->ecn_count[QUIC_ECN_ACKED][QUIC_ECN_ECT0] ||
+	       space->ecn_count[QUIC_ECN_ACKED][QUIC_ECN_ECT1];
+}
+
 static inline void quic_pnspace_reset_ecn_acked(struct quic_pnspace *space)
 {
 	space->ecn_count[QUIC_ECN_ACKED][QUIC_ECN_ECT0] = 0;
diff --git a/net/quic/stream.c b/net/quic/stream.c
index cb1128abca10..5a0643c6868d 100644
--- a/net/quic/stream.c
+++ b/net/quic/stream.c
@@ -87,10 +87,10 @@ static void quic_stream_delete(struct quic_stream *stream)
 
 /* Create and register new streams for sending or receiving. */
 static struct quic_stream *quic_stream_create(struct quic_stream_table *streams,
-					      s64 max_stream_id, bool send,
-					      bool is_serv, struct net *net,
-					      gfp_t gfp)
+					      s64 max_stream_id, bool is_serv,
+					      struct net *net, gfp_t gfp)
 {
+	bool local = quic_stream_id_local(max_stream_id, is_serv);
 	struct quic_stream *pos, *stream = NULL;
 	struct quic_stream_limits *limits;
 	struct hlist_node *tmp;
@@ -99,7 +99,7 @@ static struct quic_stream *quic_stream_create(struct quic_stream_table *streams,
 	u32 count = 0;
 
 	gfp |= __GFP_ACCOUNT;
-	limits = send ? &streams->send : &streams->recv;
+	limits = local ? &streams->send : &streams->recv;
 	stream_id = limits->next_bidi_stream_id;
 	if (quic_stream_id_uni(max_stream_id))
 		stream_id = limits->next_uni_stream_id;
@@ -115,7 +115,7 @@ static struct quic_stream *quic_stream_create(struct quic_stream_table *streams,
 
 		stream->id = stream_id;
 		if (quic_stream_id_uni(stream_id)) {
-			if (send) {
+			if (local) {
 				stream->send.max_bytes =
 					limits->max_stream_data_uni;
 			} else {
@@ -130,7 +130,7 @@ static struct quic_stream *quic_stream_create(struct quic_stream_table *streams,
 			continue;
 		}
 
-		if (quic_stream_id_local(stream_id, is_serv)) {
+		if (local) {
 			stream->send.max_bytes =
 				streams->send.max_stream_data_bidi_remote;
 			stream->recv.max_bytes =
@@ -188,13 +188,15 @@ static bool quic_stream_id_closed(struct quic_stream_table *streams,
 	return stream_id < limits->next_bidi_stream_id;
 }
 
-/* Check if a stream ID would exceed local (recv) or peer (send) limits. */
+/* Check if a stream ID would exceed the peer-granted send limit (locally
+ * initiated stream) or the advertised recv limit.
+ */
 bool quic_stream_id_exceeds(struct quic_stream_table *streams, s64 stream_id,
-			    bool send)
+			    bool local)
 {
 	u64 nstreams;
 
-	if (!send) {
+	if (!local) {
 		/* recv.max_uni/bidi_stream_id is updated in
 		 * quic_stream_max_streams_update() already based on
 		 * next_uni/bidi_stream_id, max_streams_uni/bidi, and
@@ -229,7 +231,8 @@ bool quic_stream_id_exceeds(struct quic_stream_table *streams, s64 stream_id,
 /* Get or create a send or recv stream by ID. Requires sock lock held. */
 struct quic_stream *quic_stream_get(struct quic_stream_table *streams,
 				    s64 stream_id, u32 flags, bool is_serv,
-				    bool send, struct net *net, gfp_t gfp)
+				    bool send, bool local, struct net *net,
+				    gfp_t gfp)
 {
 	struct quic_stream *stream;
 
@@ -243,18 +246,17 @@ struct quic_stream *quic_stream_get(struct quic_stream_table *streams,
 	if (quic_stream_id_closed(streams, stream_id, is_serv))
 		return ERR_PTR(-ENOSTR);
 
-	/* Cannot create if the other side must initiate this stream. */
-	if (send != quic_stream_id_local(stream_id, is_serv))
+	if (!(flags & MSG_QUIC_STREAM_NEW))
 		return ERR_PTR(-EINVAL);
 
-	if (!(flags & MSG_QUIC_STREAM_NEW))
+	/* Cannot create if the other side must initiate this stream. */
+	if (local != quic_stream_id_local(stream_id, is_serv))
 		return ERR_PTR(-EINVAL);
 
-	if (quic_stream_id_exceeds(streams, stream_id, send))
+	if (quic_stream_id_exceeds(streams, stream_id, local))
 		return ERR_PTR(-EAGAIN);
 
-	stream = quic_stream_create(streams, stream_id, send, is_serv, net,
-				    gfp);
+	stream = quic_stream_create(streams, stream_id, is_serv, net, gfp);
 	if (!stream)
 		return ERR_PTR(-ENOMEM);
 
@@ -272,9 +274,11 @@ struct quic_stream *quic_stream_get(struct quic_stream_table *streams,
 void quic_stream_put(struct quic_stream_table *streams,
 		     struct quic_stream *stream, bool is_serv, bool send)
 {
+	bool local = quic_stream_id_local(stream->id, is_serv);
+
 	if (quic_stream_id_uni(stream->id)) {
 		/* For uni streams, decrement uni count and delete stream. */
-		if (send) {
+		if (local) {
 			streams->send.streams_uni--;
 			quic_stream_delete(stream);
 			return;
@@ -296,7 +300,7 @@ void quic_stream_put(struct quic_stream_table *streams,
 		    stream->send.state != QUIC_STREAM_SEND_STATE_RESET_RECVD)
 			return;
 	}
-	if (quic_stream_id_local(stream->id, is_serv)) {
+	if (local) {
 		/* Local-initiated stream: decrement send.bidi count. */
 		streams->send.streams_bidi--;
 	} else {
diff --git a/net/quic/stream.h b/net/quic/stream.h
index 791da0cf2223..ca30eec0c231 100644
--- a/net/quic/stream.h
+++ b/net/quic/stream.h
@@ -114,14 +114,15 @@ static inline s64 quic_stream_streams_to_id(u64 streams, u8 type)
 
 struct quic_stream *quic_stream_get(struct quic_stream_table *streams,
 				    s64 stream_id, u32 flags, bool is_serv,
-				    bool send, struct net *net, gfp_t gfp);
+				    bool send, bool local, struct net *net,
+				    gfp_t gfp);
 void quic_stream_put(struct quic_stream_table *streams,
 		     struct quic_stream *stream, bool is_serv, bool send);
 
 bool quic_stream_max_streams_update(struct quic_stream_table *streams,
 				    s64 *max_uni, s64 *max_bidi);
 bool quic_stream_id_exceeds(struct quic_stream_table *streams,
-			    s64 stream_id, bool send);
+			    s64 stream_id, bool local);
 struct quic_stream *quic_stream_find(struct quic_stream_table *streams,
 				     s64 stream_id, struct net *net);
 
-- 
2.47.1

