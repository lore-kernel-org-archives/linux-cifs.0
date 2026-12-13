Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797120365;
	b=Bm1ydiAItLP1AJ9yzTSmNu125Pn8vVWoRCxdD0iEa7pbHH6Wl2w6oDLJSajwd9MIf91A
	 PF7viYx69URvNgRULVBVVe0tJcrcqfjVb1gLQtbFSsxWemhbUkzglXu2nN7k+rL07GmN4
	 AHRRSwl+wsE7Rksbk0iIVkfjKNaw2nU+UNDj4myiHlrJW5Xw81ZE5EyT79792nliqhnwE
	 lw3TyUOSxjetVL8yVuDz1d7uqF4N/nOj2BIbW/PWErtYeYCtKshyh/TwoW2pAsSAzQ/5t
	 BCA0uSfdTGehBTcSfA2gtY3tM8baxdcScI0o/s6WKlm/rFDtXZ547w75DRle9TNvRzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797120365;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=hike4xKsNtK21D8S64ZXXLZ3AuCR1NsUX/g5We9reAg=;
	b=QJiGo7K98Q6bSJGTBvYoaBo8okE/a6UaffJ9/aROD9wyj8BqjtYOfHp02locRheQPE80
	 YqekWr/UxO+EIwiLHqNmN4qWQMK/BI+kuR6uJk/vO1Z/T50XD99ecDO4pFNo6km1k5Rkk
	 AaE8eiyoNeR9/6IoWyUCtKhTx4npJaTYbFIJmZ0d1J89OC7wNxfDDCO+jJEz8SheezBXY
	 ziuAO5cmUKIR+Lzk9qEOcgmurldLeRD96URtCayZF21I+dktrkvQwwNsn0PRpEgF7U7ki
	 IEe4NB6MiqCVeTMTrNm+OWZrAPiIr1NuOQXsHwbwdYN+gz334Johf1ElFybaeuv75bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="vd/byv9F";
	arc=none smtp.remote-ip=209.85.222.174
Received: from mail-qk1-f174.google.com (mail-qk1-f174.google.com [209.85.222.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFCC6606A331
	for <linux-cifs@vger.kernel.org>; Sun, 13 Dec 2026 00:06:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFCC6606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vd/byv9F
Received: by mail-qk1-f174.google.com with SMTP id af79cd13be357-94a08e4f95eso208451985a.1
        for <linux-cifs@vger.kernel.org>; Sat, 12 Dec 2026 16:06:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797120363; x=1797725163; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hike4xKsNtK21D8S64ZXXLZ3AuCR1NsUX/g5We9reAg=;
        b=vd/byv9FxojR/CI1/tTpizFG6R+fSS1oP0IJnSzLy8s/iLY++tioz6QEuUMIOH+hU+
         E7FKwKsFNeffY505es2aeGEFVC3liMnz4EE+tz/w6vmdeY9Y2oQgnz+PLtCLn49BENxE
         rtPtOAOG/A3Rb5gf2OvaJ6jx++4KMlul2qikvzfxFLdGqdugAdpUIFC5JRI/QK1+FuLp
         s1W9vvRruQMcZKIS0pE4BsF+SRuUXNyDykEV7qsJ8L+cyil4kpMK6eaYnQHG+iTuaYnu
         cNc2FaXcCU2vjrVI0aKk2ClaLvJFDkCjwrgkvkcs5HUZDxLx30oh/8ttGq0wNB8dQFlE
         vl+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797120363; x=1797725163;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hike4xKsNtK21D8S64ZXXLZ3AuCR1NsUX/g5We9reAg=;
        b=gdkEJFJYwWKebb6DZFQMJ/JoDx829EUUESkS3ePbDmWJQQIGcJxGve+ZUWNTm0KOI9
         AEJ59TFq3PcZpYRMoBjGeaBOC/P7C/zhf5SB/11wjOXKAjoqKbweEI1RGBuh/Ej43lUK
         Q2HhLd0dNl3xqNIyNwU44iQkNC40JiQIRTDZ1MP6bXUNXidvqCVcQvnwyO2lVU93xHgb
         1SqTAy3oux3jDD3Rn83aLTIRfegJCqWyDlH1ObzGJCxYOHi6nNl6lJwIUf56Ik6RJA6f
         JF/ES433zEO8fl1AhSuJvj7RonBtpYUTRxrR2FzwbIkVYwzCiI1gSvunDqSdeVt6KzMR
         Jh/w==
X-Forwarded-Encrypted: i=1; AL+hErFwvktN5vvMZm4sqVumoXTku1bXGoryUy1uZYsRG1RSk+wUCKV/FgPy0gPwyg9FjZXed2kTC9hEiZmZ@vger.kernel.org
X-Gm-Message-State: APuU4Z+aor+70SKFbhFcNoY0J0LIm/O43u/34FszZHTSD3NqgJ2Wk8dd
	Y1y+uv7e2pDLBCMaXwtNWZrI93t4rxqqR4+qeuloGlwqeq4iQo4J2Iom
X-Gm-Gg: AZFdTZeZLMKTunPK2UqzU2pbZyMCKHjnJVnX7W/+JIM+Cggww6iPULF2OzZibRg2ewT
	Xne5nHGoTLuGpFn+4n6ljBJp2QTOajaqSURu7yUvybnxulgH0MHotcj+tQVprtAu2qrlrHcyf95
	ljpfzLqBh42FTtZ+/1n6aPhk0HrTd1Hi/56Lng/Un7LV4W5EmG99Lhml0u9et8ajughNZ8ckxyM
	zEXqv3ifEOupcw2oOthIkN44csA+KuVjokeB5UqJLJC21T0bPbNTfjDMHSC+0woO367uKPLIOIj
	kGAnjUj0580Y1GOkLyLH8+sTdB0MdVO8AEXJkCfw7KBdr3/WS4/cnIo/bes0rnIiQzRRXpJBX6f
	QlvwLSIeGP2iMzxK2nY82nUG2LNSg4vVev/F3JT7/JCmlMw6rtMisI0hbpmxviPjWBN4ujZT8dS
	dzGuzoi3jrgo0GTVUoneos4AI6Y5FVI9BUvp9ue7ddxRJgU78NZQP3uGxjJMXzoBbUZ6K7IL6b4
	HoBnFGlmGuriEb2eSgaHiu2Gd/Ihbi0KXlBqa5FBHqCk87bsAwPYy8cfhhi4Crk6KmG0Zxlnjtl
	rB64xbpaxOcgF2IEK+LTT8D9bOCqQFfV6PTy7+e4lXxXiqSeWkHZTrYYfCYKz+9ILDp2zMqm7y+
	5jlBMj35nQBVHNMLeMtq9Vkydcf6z0PpsFwTg8r0gD9n5Hv0On4xGeMgd13AcTeNC9d6OQDCE7l
	41B+89+SDZmEYNP8eB
X-Received: by 2002:a05:620a:4502:b0:949:6f9a:c049 with SMTP id af79cd13be357-94b003a2e22mr409837485a.32.1797120362563;
        Sat, 12 Dec 2026 16:06:02 -0800 (PST)
Received: from wsfd-netdev58.anl.eng.rdu2.dc.redhat.com ([66.187.232.140])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94c27323300sm19211685a.23.2026.12.12.16.06.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 16:06:01 -0800 (PST)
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
Subject: [PATCH net-next 11/15] quic: support socket options related to interaction after handshake
Date: Sat, 12 Dec 2026 19:03:56 -0500
Message-ID: <9b12157442befc6d0aa1c21b225b0c9e901f6f2b.1797120240.git.lucien.xin@gmail.com>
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

This patch implements socket options that allow applications to interact
with streams and connection state after the handshake has completed,
including EVENT, STREAM_OPEN, STREAM_STOP_SENDING, STREAM_RESET and
CONNECTION_ID, CONNECTION_CLOSE, CONNECTION_MIGRATION, KEY_UPDATE.

1. QUIC_SOCKOPT_EVENT

This option is used to enable or disable a specific type of event or
notification.

The optval type is

  struct quic_event_option {
    uint8_t type;
    uint8_t on;
  };

  type: Specifies the event type, as defined in uapi quic.h:

  on: Indicates whether the event is enabled or disabled:

    0: disable.
    !0: enable.By default, all events are disabled.

When enabled, notifications are returned via recvmsg() in msg_iov, with
MSG_NOTIFICATION set in msg_flags. The first byte indicates the event
type, matching a quic_event_type value defined in uapi quic.h.

- QUIC_EVENT_STREAM_UPDATE

  Notifies state changes for QUIC streams. An event is delivered only
  when the stream enters one of the following states:

    - QUIC_STREAM_SEND_STATE_RECVD:
        All data sent on the stream has been acknowledged by the peer.

    - QUIC_STREAM_SEND_STATE_RESET_SENT:
        STOP_SENDING received and RESET_STREAM is triggered.

    - QUIC_STREAM_SEND_STATE_RESET_RECVD:
        RESET_STREAM frame acknowledged by peer.

    - QUIC_STREAM_RECV_STATE_RECV:
        Final fragment has not yet arrived; stream has pending data.

    - QUIC_STREAM_RECV_STATE_SIZE_KNOWN:
        Final size of stream known, but data arrived out-of-order.

    - QUIC_STREAM_RECV_STATE_RECVD:
        All data has been received by the application.

    - QUIC_STREAM_RECV_STATE_RESET_RECVD:
        Peer has reset the stream; further data should not be expected.

  Data format:

    struct quic_stream_update {
      int64_t  id;
      uint8_t  state;
      uint8_t  reserved[3];
      uint32_t errcode;
      uint64_t finalsz;
    };

    id:      Stream ID
    state:   New stream state
    errcode: Error code for reset events
    finalsz: Final stream size if available

- QUIC_EVENT_STREAM_MAX_STREAM

  Delivered when a MAX_STREAMS frame is received.  Useful when
  using MSG_STREAM_DONTWAIT to open a stream whose ID exceeds the current
  maximum stream count. After receiving this notification, the application
  SHOULD attempt to open the stream again.

  Data format:

    uint64_t max_stream;

    Indicates the maximum stream limit for a specific stream byte. The
    stream type is encoded in the first 2 bits, and the maximum stream
    limit is calculated by shifting max_stream right by 2 bits.

- QUIC_EVENT_STREAM_MAX_DATA

  Delivered when a Stream Max Data frame is received. If a stream is
  blocked, a non-blocking sendmsg() call will return ENOSPC. This event
  notifies the application when additional send space becomes available
  for a stream, allowing applications to adjust stream scheduling
  accordingly.

  Data format:

    struct quic_stream_max_data {
      int64_t  id;
      uint64_t max_data;
    };

    id:       Stream ID
    max_data: The updated maximum amount of data that can be sent on
      the stream.

- QUIC_EVENT_CONNECTION_ID

   Delivered when source or destination Connection IDs are retired,
   such as during migration.

   Data format:

     struct quic_connection_id_info {
       uint8_t  dest;
       uint8_t  reserved[3];
       uint32_t active;
       uint32_t prior_to;
     };

     dest:     1 = destination, 0 = source
     active:   Currently active CID index
     prior_to: Lowest retired CID number

- QUIC_EVENT_CONNECTION_CLOSE

  Delivered when a CONNECTION_CLOSE frame is received.

  Data format:

    struct quic_connection_close {
      uint32_t errcode;
      uint8_t  frame;
      uint8_t  reserved[3];
    #define QUIC_CLOSE_PHRASE_BUFFER_SIZE 64
      uint8_t  phrase[QUIC_CLOSE_PHRASE_BUFFER_SIZE];
    };

    errcode: Application-defined error code
    frame:   Triggering frame type
    phrase:  Optional reason phrase

- QUIC_EVENT_CONNECTION_MIGRATION

  Delivered when the local or peer address changes due to migration.

  Data format:

    uint8_t local_migration;

    - 1 if migration was initiated locally
    - 0 if by the peer

- QUIC_EVENT_KEY_UPDATE

  Delivered when both endpoints switch to the new key phase.

  Data format:

    uint8_t key_update_phase;

- QUIC_EVENT_NEW_TOKEN

  Delivered when a NEW_TOKEN frame is received. Tokens may be saved
  for future 0-RTT or resumption.

  Data format:

    uint8_t token[];

- QUIC_EVENT_NEW_SESSION_TICKET

  Delivered when a NEW_SESSION_TICKET message is received in a crypto
  frame, useful for TLS session resumption.

  Data format:

    uint8_t ticket[];

2. QUIC_SOCKOPT_STREAM_OPEN

This socket option is used to open a new QUIC stream. It allows
applications to initiate streams for data transmission within a
QUIC connection.

The optval type is

  struct quic_stream_info {
    int64_t  stream_id;
    uint32_t stream_flags;
    uint32_t reserved;
  };

  stream_id: Specifies the stream ID for the new stream. It can be set to:

    >= 0: Open a stream with the specific stream_id provided.
    -1: Open the next available stream. The assigned stream ID will be
      returned to the user via the stream_id field after the operation.

  stream_flags: Specifies flags for stream creation. It can be set to:

    MSG_QUIC_STREAM_UNI: Open the next unidirectional stream.
    MSG_QUIC_STREAM_DONTWAIT: Open the stream without blocking; this
      allows the request to be processed asynchronously.

3. QUIC_SOCKOPT_STREAM_RESET

This socket option is used to reset a specific QUIC stream. Resetting a
stream indicates that the endpoint will no longer guarantee the delivery
of data associated with that stream.

The optval type is

  struct quic_errinfo {
    int64_t  stream_id;
    uint32_t errcode;
    uint32_t reserved;
  };

  stream_id: Specifies the ID of the stream to be reset.
  errcode: An application protocol error code indicating the reason for
    the stream reset.

4. QUIC_SOCKOPT_STREAM_STOP_SENDING

This socket option is used to request that the peer stop sending data on
a specified QUIC stream. This is typically used to signal that the local
endpoint is no longer interested in receiving further data on that stream.

The optval type is

  struct quic_errinfo {
    int64_t  stream_id;
    uint32_t errcode;
    uint32_t reserved;
  };

  stream_id: Specifies the ID of the stream to be reset.
  errcode: An application protocol error code indicating the reason for
    the stream stop_sending.

5. QUIC_SOCKOPT_CONNECTION_ID

This option is used to get or set the source and destination connection
IDs, including dest, active and prior_to. Along with the
active_connection_id_limit in the transport parameters,
it helps determine the range of available connection IDs.

The optval type is

  struct quic_connection_id_info {
    uint8_t  dest;
    uint8_t  reserved[3];
    uint32_t active;
    uint32_t prior_to;
  };

  dest: Indicates whether to operate on destination connection IDs.
  active: The number of the connection ID in use.
  prior_to: The lowest connection ID number.

The active field is used to switch the connection ID in use. The prior_to
field, for source connection IDs, specifies prior to which ID will be
retired by sending NEW_CONNECTION_ID frames; for destination connection
IDs, it indicates prior to which ID issued by the peer will no longer be
used and should be retired by sending RETIRE_CONNECTION_ID frames.

6. QUIC_SOCKOPT_CONNECTION_CLOSE

This option is used to get or set the close context, which includes
errcode, phrase, and frame. On the closing side, set it before calling
close() to tell the peer the closing information. On the side being
closed, get it to receive the peer's closing information.

On the closing side: Set this option before calling close() to
communicate the closing information to the peer.

On the receiving side: Get this option to retrieve the closing
information from the peer.

The optval type is

  struct quic_connection_close {
    uint32_t errcode;
    uint8_t  frame;
    uint8_t  reserved[3];
  #define QUIC_CLOSE_PHRASE_BUFFER_SIZE 64
    uint8_t  phrase[QUIC_CLOSE_PHRASE_BUFFER_SIZE];
  };

  errcode: Error code for the application protocol. Defaults to 0.
  phrase: Optional string for additional details. Defaults to '\0'.
  frame: Frame type that caused the closure. Defaults to 0.

7. QUIC_SOCKOPT_CONNECTION_MIGRATION

This socket option is used to initiate a connection migration, which allows
the QUIC connection to switch to a new address. It can also be used on the
server side to set the preferred address transport parameter before the
handshake.

The optval type is

  struct sockaddr_in(6);

8. QUIC_SOCKOPT_KEY_UPDATE

This socket option is used to initiate a key update or rekeying process
for the QUIC connection.

The optval type is null.

Signed-off-by: Xin Long <lucien.xin@gmail.com>
Signed-off-by: Ömer Mete Kaya <omermetekaya0@gmail.com>
---
Sashiko:
  - Ignore the concern about leaking a stream reference in
    quic_sock_stream_reset() and quic_sock_stream_stop_sending().
    quic_stream_get() does not acquire or hold a reference to the returned
    stream, so there is no corresponding quic_stream_put() required on
    either the success or error paths.

  - Ignore the concern about stream->recv.stop_sent not being updated
    explicitly in quic_sock_stream_stop_sending().
    quic_outq_transmit_frame() sets stream->recv.stop_sent when creating
    the STOP_SENDING frame, so subsequent calls are correctly prevented
    from queuing duplicate frames.

  - Ignore the concern about unbounded RETIRE_CONNECTION_ID frame queuing
    in quic_sock_set_connection_id(). The first index in the ID set is
    updated when the RETIRE_CONNECTION_ID frame is created by
    quic_outq_transmit_retire_conn_id(), so subsequent calls correctly
    account for the already queued retirement.

  - Ignore the concern about stale migration addresses on the error path in
    quic_sock_connection_migrate(). quic_path_unbind() clears both
    paths->saddr[1] and paths->daddr[1], so the path state is properly
    cleaned up when migration setup fails.

  - Ignore the concern about a race between consecutive key updates in
    quic_sock_key_update(). quic_crypto_key_update() checks
    crypto->key_pending and returns -EINVAL when a key update is already
    pending, so the key state cannot be updated again until the previous
    update is completed.

  - Ignore the concern about truncating the output in quic_sock_get_event()
    and quic_sock_get_connection_id(). The caller-provided len is
    intentionally honored so that the UAPI can be extended in the future
    without breaking compatibility with applications using older, smaller
    structures.

  - Ignore the concern about an orphaned stream when copy_to_sockptr()
    fails in quic_sock_stream_open(). The stream remains valid and can be
    retrieved again by opening the same stream with getsockopt(), so the
    failed copy does not leak or make the stream inaccessible.

  - Also ignore the concern about a missing quic_stream_put() in
    quic_sock_stream_open(). quic_sock_send_stream() does not acquire a
    stream reference that needs to be released here.

  - Ignore the concern about discarding the user-provided c.frame value in
    quic_sock_set_connection_close(). Userspace should not set close_frame,
    as the frame field in a QUIC CONNECTION_CLOSE frame is set by the
    kernel only when it fails to process an incoming frame. The function
    reuses struct quic_connection_close for convenience, but intentionally
    sets outq->close_frame to 0.

  - Ignore the concern about truncating the 64th byte of the reason phrase.
    The socket API requires close_phrase to be a null-terminated string, so
    the final byte must remain '\0' for safe string handling.

  - Ignore the concern about retiring the currently active connection ID in
    quic_sock_set_connection_id(). When creating a RETIRE_CONNECTION_ID
    frame, the connection ID being retired has already been removed as the
    active ID, and a new connection ID is selected for sending packets.
    Therefore, the active connection ID is not retired while in use.

  - Ignore the concern about returning local rather than peer closing
    information in quic_sock_get_connection_close(). When the peer's
    CONNECTION_CLOSE frame is received first, its information is stored in
    outq. If the local endpoint sends its own CONNECTION_CLOSE first, outq
    contains the local closing information, which is the expected result.

  - Ignore the concern about sending RESET_STREAM on a receive-only stream.
    quic_sock_stream_reset() calls quic_stream_get() with send = true, and
    quic_stream_id_valid() validates stream directionality. Peer-initiated
    unidirectional streams are rejected with -EINVAL before the stream
    object is returned, so the send-state check is never reached for these
    streams.

  - Ignore the concern about sending STOP_SENDING on a send-only stream.
    quic_sock_stream_stop_sending() calls quic_stream_get() with send =
    false, and quic_stream_id_valid() validates stream directionality.
    Locally initiated unidirectional streams are rejected with -EINVAL
    before the stream object is returned, so the receive-state check is
    never reached for these streams.

  - Ignore the concern about using 32-bit integers for the connection ID
    sequence numbers in this UAPI. In practice, sequence numbers start at
    zero, and the implementation does not expect anything close to 4
    billion connection ID updates during a connection's lifetime. The
    32-bit range is sufficient for the intended use without unnecessarily
    expanding the UAPI fields.

  - Ignore the concern about missing minimum-length validation.
    quic_copy_common() intentionally supports extensible sockopt structures
    by zero-padding fields not supplied by userspace. It is the caller's
    responsibility to provide a valid structure size; passing a truncated
    buffer is invalid usage.

  - Ignore the concern about missing reserved-field validation. This UAPI
    follows an append-only extension policy using quic_copy_common()
    min-copy, with zero-initialized kernel-side structures and silent
    degradation on older kernels. Reserved fields are ignored rather than
    required to be zero; future extensions will append new fields instead
    of repurposing reserved bytes.
---
 net/quic/socket.c | 450 +++++++++++++++++++++++++++++++++++++++++++++-
 1 file changed, 448 insertions(+), 2 deletions(-)

diff --git a/net/quic/socket.c b/net/quic/socket.c
index 98ad8b9e942d..04cb60617a0c 100644
--- a/net/quic/socket.c
+++ b/net/quic/socket.c
@@ -1797,6 +1797,277 @@ static void quic_close(struct sock *sk, long timeout)
 	sk_common_release(sk);
 }
 
+static int quic_sock_set_event(struct sock *sk, void *kopt, u32 len)
+{
+	struct quic_inqueue *inq = quic_inq(sk);
+	struct quic_event_option e = {};
+
+	quic_copy_common(&e, sizeof(e), kopt, len);
+
+	if (!e.type || e.type >= QUIC_EVENT_MAX)
+		return -EINVAL;
+
+	if (e.on) { /* Enable event by setting its bit. */
+		inq->events |= BIT(e.type);
+		return 0;
+	}
+	inq->events &= ~BIT(e.type); /* Disable by clearing its bit. */
+	return 0;
+}
+
+static int quic_sock_stream_reset(struct sock *sk, void *kopt, u32 len)
+{
+	struct quic_stream_table *streams = quic_streams(sk);
+	struct quic_errinfo info = {};
+	struct quic_stream *stream;
+	gfp_t gfp = GFP_KERNEL;
+	int err;
+
+	if (!quic_is_established(sk))
+		return -EINVAL;
+
+	quic_copy_common(&info, sizeof(info), kopt, len);
+
+	stream = quic_stream_get(streams, info.stream_id, 0, quic_is_serv(sk),
+				 true, true, sock_net(sk), gfp);
+	if (IS_ERR(stream))
+		return PTR_ERR(stream);
+
+	/* rfc9000#section-3.1:
+	 *
+	 * From any state that is one of "Ready", "Send", or "Data Sent", an
+	 * application can signal that it wishes to abandon transmission of
+	 * stream data.  The endpoint sends a RESET_STREAM frame, which causes
+	 * the stream to enter the "Reset Sent" state.
+	 */
+	if (stream->send.state >= QUIC_STREAM_SEND_STATE_RECVD)
+		return -EINVAL;
+
+	err = quic_outq_transmit_reset_stream(sk, stream, &info, false, gfp);
+	if (err)
+		return err;
+
+	sk->sk_write_space(sk);
+	return 0;
+}
+
+static int quic_sock_stream_stop_sending(struct sock *sk, void *kopt, u32 len)
+{
+	struct quic_stream_table *streams = quic_streams(sk);
+	struct quic_errinfo info = {};
+	struct quic_stream *stream;
+	gfp_t gfp = GFP_KERNEL;
+
+	if (!quic_is_established(sk))
+		return -EINVAL;
+
+	quic_copy_common(&info, sizeof(info), kopt, len);
+
+	stream = quic_stream_get(streams, info.stream_id, 0, quic_is_serv(sk),
+				 false, false, sock_net(sk), gfp);
+	if (IS_ERR(stream))
+		return PTR_ERR(stream);
+
+	/* rfc9000#section-3.3:
+	 *
+	 * A receiver MAY send a STOP_SENDING frame in any state where it has
+	 * not received a RESET_STREAM frame -- that is, states other than
+	 * "Reset Recvd" or "Reset Read".  However, there is little value in
+	 * sending a STOP_SENDING frame in the "Data Recvd" state, as all
+	 * stream data has been received.
+	 */
+	if (stream->recv.state >= QUIC_STREAM_RECV_STATE_RECVD)
+		return -EINVAL;
+
+	/* A STOP_SENDING frame is already in flight; the kernel handles
+	 * retransmission, so tell userspace the operation is in progress.
+	 */
+	if (stream->recv.stop_sent)
+		return -EALREADY;
+
+	return quic_outq_transmit_frame(sk, QUIC_FRAME_STOP_SENDING, &info, 0,
+					false, gfp);
+}
+
+static int quic_sock_set_connection_id(struct sock *sk, void *kopt, u32 len)
+{
+	struct quic_conn_id_set *id_set = quic_source(sk);
+	struct quic_connection_id_info info = {};
+	struct quic_conn_id *active;
+	u64 number, first, last;
+	gfp_t gfp = GFP_KERNEL;
+
+	if (!quic_is_established(sk))
+		return -EINVAL;
+
+	quic_copy_common(&info, sizeof(info), kopt, len);
+
+	if (info.dest) {
+		id_set = quic_dest(sk);
+		/* The alternative connection ID is reserved for the migration
+		 * path.  Until the migration completes and this path becomes
+		 * active, no modifications should be made to the destination
+		 * connection ID set until then.
+		 */
+		if (id_set->alt)
+			return -EAGAIN;
+	}
+
+	if (info.prior_to) {
+		/* Retire connection IDs up to (but not including) prior_to. */
+		number = info.prior_to;
+		last = quic_conn_id_last_number(id_set);
+		first = quic_conn_id_first_number(id_set);
+		if (number > last || number <= first ||
+		    number - first > id_set->max_count ||
+		    number + id_set->max_count > U32_MAX)
+			return -EINVAL;
+	}
+
+	active = quic_conn_id_active(id_set);
+	if (info.active) { /* Change active connection ID. */
+		/* Ensure the new active ID is not below the current one.
+		 * Allowing equal permits idempotent retry after a
+		 * partial transmit failure below.
+		 */
+		if (info.active < quic_conn_id_number(active))
+			return -EINVAL;
+		/* The active ID must not fall in the retirement range;
+		 * otherwise the transmit loop would free it.
+		 */
+		if (info.prior_to && info.active < info.prior_to)
+			return -EINVAL;
+		active = quic_conn_id_find(id_set, info.active);
+		if (!active || quic_conn_id_dead(active))
+			return -EINVAL;
+		quic_conn_id_set_active(id_set, active);
+	}
+
+	if (!info.prior_to)
+		return 0;
+
+	/* Retire source conn IDs via NEW_CONNECTION_ID frames. */
+	if (!info.dest)
+		return quic_outq_transmit_new_conn_id(sk, number, 0, false,
+						      gfp);
+
+	/* Retire destination conn IDs via RETIRE_CONNECTION_ID frames. */
+	return quic_outq_transmit_retire_conn_id(sk, number, 0, false, gfp);
+}
+
+static int quic_sock_set_connection_close(struct sock *sk, void *kopt, u32 len)
+{
+	struct quic_outqueue *outq = quic_outq(sk);
+	struct quic_connection_close c = {};
+	u8 *data = NULL;
+
+	if (quic_is_closed(sk) || quic_is_listen(sk))
+		return -EINVAL;
+
+	quic_copy_common(&c, sizeof(c) - 1, kopt, len);
+
+	if (strlen(c.phrase)) {
+		data = kmemdup(c.phrase, strlen(c.phrase) + 1, GFP_KERNEL);
+		if (!data)
+			return -ENOMEM;
+	}
+
+	kfree(outq->close_phrase);
+	outq->close_phrase = data;
+	outq->close_errcode = c.errcode;
+	outq->close_frame = 0;
+	return 0;
+}
+
+static int quic_sock_connection_migrate(struct sock *sk, struct sockaddr *addr,
+					u32 addr_len)
+{
+	struct quic_path_group *paths = quic_paths(sk);
+	union quic_addr a;
+	int err;
+
+	err = quic_get_user_addr(sk, &a, addr, addr_len, true, false);
+	if (err)
+		return err;
+	if (!a.v4.sin_port)
+		return -EINVAL;
+	/* Reject if connection is closed or address matches the current path's
+	 * source.
+	 */
+	if (quic_is_closed(sk) || quic_is_listen(sk))
+		return -EPIPE;
+	if (quic_cmp_sk_addr(sk, quic_path_saddr(paths, 0), &a))
+		return -EINVAL;
+	if (paths->disable_saddr_alt)
+		return -EINVAL;
+
+	if (quic_is_establishing(sk)) {
+		/* Allows setting a preferred address before the handshake
+		 * completes. The address may use a different address family
+		 * (e.g., IPv4 vs IPv6).
+		 */
+		if (!quic_is_serv(sk))
+			return -EINVAL;
+		paths->pref_addr = 1;
+		quic_path_set_saddr(paths, 1, &a);
+		return 0;
+	}
+
+	/* Migration requires matching address family. */
+	if (a.sa.sa_family != quic_path_saddr(paths, 0)->sa.sa_family)
+		return -EINVAL;
+	/* Reject if migration in progress or preferred address active. */
+	if (!quic_path_alt_state(paths, QUIC_PATH_ALT_NONE) || paths->pref_addr)
+		return -EAGAIN;
+
+	/* Setup the source address on path 1 and bind to it. */
+	quic_path_set_saddr(paths, 1, &a);
+	err = quic_path_bind(sk, paths, 1);
+	if (err) {
+		memset(quic_path_saddr(paths, 1), 0, sizeof(a));
+		return err;
+	}
+	/* Set path 1 destination addr same as path 0 and configure routing. */
+	quic_path_set_daddr(paths, 1, quic_path_daddr(paths, 0));
+	if (quic_packet_config(sk, QUIC_CRYPTO_APP, 1)) {
+		err = -EINVAL;
+		goto err;
+	}
+	/* Start connection migration using new path. */
+	err = quic_outq_probe_path_alt(sk, false, GFP_KERNEL);
+	if (err)
+		goto err;
+	return 0;
+err:
+	quic_path_unbind(sk, paths, 1); /* Cleanup path 1 on failure. */
+	return err;
+}
+
+static int quic_sock_key_update(struct sock *sk, void *kopt, u32 optlen)
+{
+	struct quic_crypto *crypto = quic_crypto(sk, QUIC_CRYPTO_APP);
+	int err;
+
+	if (!quic_is_established(sk))
+		return -EPIPE;
+	/* rfc9001#section-6.1: no key update before handshake confirmation. */
+	if (!quic_is_confirmed(sk))
+		return -EAGAIN;
+
+	/* Cannot re-install key while async crypto is in progress. */
+	if (unlikely(atomic_read(&crypto->async_pending[!crypto->key_phase])))
+		return -EBUSY;
+
+	err = quic_crypto_key_update(crypto);
+	if (err)
+		return err;
+
+	crypto->key_pending = 1;
+	crypto->key_derived = 0;
+	crypto->key_phase = !crypto->key_phase;
+	return 0;
+}
+
 /**
  * quic_do_setsockopt - set a QUIC socket option
  * @sk: socket to configure
@@ -1813,7 +2084,47 @@ static void quic_close(struct sock *sk, long timeout)
 int quic_do_setsockopt(struct sock *sk, int optname, sockptr_t optval,
 		       unsigned int optlen)
 {
-	return -EOPNOTSUPP;
+	void *kopt = NULL;
+	int retval = 0;
+
+	if (optlen > 0) {
+		if (optlen > QUIC_TICKET_MAX_LEN)
+			return -EINVAL;
+		kopt = memdup_sockptr(optval, optlen);
+		if (IS_ERR(kopt))
+			return PTR_ERR(kopt);
+	}
+
+	lock_sock(sk);
+	switch (optname) {
+	case QUIC_SOCKOPT_EVENT:
+		retval = quic_sock_set_event(sk, kopt, optlen);
+		break;
+	case QUIC_SOCKOPT_STREAM_RESET:
+		retval = quic_sock_stream_reset(sk, kopt, optlen);
+		break;
+	case QUIC_SOCKOPT_STREAM_STOP_SENDING:
+		retval = quic_sock_stream_stop_sending(sk, kopt, optlen);
+		break;
+	case QUIC_SOCKOPT_CONNECTION_ID:
+		retval = quic_sock_set_connection_id(sk, kopt, optlen);
+		break;
+	case QUIC_SOCKOPT_CONNECTION_CLOSE:
+		retval = quic_sock_set_connection_close(sk, kopt, optlen);
+		break;
+	case QUIC_SOCKOPT_CONNECTION_MIGRATION:
+		retval = quic_sock_connection_migrate(sk, kopt, optlen);
+		break;
+	case QUIC_SOCKOPT_KEY_UPDATE:
+		retval = quic_sock_key_update(sk, kopt, optlen);
+		break;
+	default:
+		retval = -ENOPROTOOPT;
+		break;
+	}
+	release_sock(sk);
+	kfree(kopt);
+	return retval;
 }
 EXPORT_SYMBOL_GPL(quic_do_setsockopt);
 
@@ -1827,6 +2138,115 @@ static int quic_setsockopt(struct sock *sk, int level, int optname,
 	return quic_do_setsockopt(sk, optname, optval, optlen);
 }
 
+static int quic_sock_get_event(struct sock *sk, u32 len, sockptr_t optval,
+			       sockptr_t optlen)
+{
+	struct quic_inqueue *inq = quic_inq(sk);
+	struct quic_event_option e = {};
+
+	if (len > sizeof(e))
+		len = sizeof(e);
+
+	if (copy_from_sockptr(&e, optval, len))
+		return -EFAULT;
+
+	if (!e.type || e.type >= QUIC_EVENT_MAX)
+		return -EINVAL;
+	/* Set on if the corresponding event bit is set. */
+	e.on = !!(inq->events & BIT(e.type));
+
+	if (copy_to_sockptr(optlen, &len, sizeof(len)) ||
+	    copy_to_sockptr(optval, &e, len))
+		return -EFAULT;
+	return 0;
+}
+
+static int quic_sock_stream_open(struct sock *sk, u32 len, sockptr_t optval,
+				 sockptr_t optlen)
+{
+	struct quic_stream_info sinfo = {};
+	struct quic_stream *stream;
+
+	if (quic_is_closed(sk) || quic_is_listen(sk))
+		return -EPIPE;
+
+	if (len > sizeof(sinfo))
+		len = sizeof(sinfo);
+
+	if (copy_from_sockptr(&sinfo, optval, len))
+		return -EFAULT;
+
+	/* Reject unsupported flags. */
+	if (sinfo.stream_flags & ~QUIC_MSG_STREAM_FLAGS)
+		return -EINVAL;
+
+	/* Mark stream as to be created. */
+	sinfo.stream_flags |= MSG_QUIC_STREAM_NEW;
+
+	/* Create or retrieve stream. */
+	stream = quic_sock_send_stream(sk, &sinfo);
+	if (IS_ERR(stream))
+		return PTR_ERR(stream);
+
+	if (copy_to_sockptr(optlen, &len, sizeof(len)) ||
+	    copy_to_sockptr(optval, &sinfo, len))
+		return -EFAULT;
+	return 0;
+}
+
+static int quic_sock_get_connection_id(struct sock *sk, u32 len,
+				       sockptr_t optval, sockptr_t optlen)
+{
+	struct quic_connection_id_info info = {};
+	struct quic_conn_id_set *id_set;
+	struct quic_conn_id *active;
+
+	if (!quic_is_established(sk))
+		return -EINVAL;
+
+	if (len > sizeof(info))
+		len = sizeof(info);
+
+	if (copy_from_sockptr(&info, optval, len))
+		return -EFAULT;
+
+	id_set = info.dest ? quic_dest(sk) : quic_source(sk);
+	active = quic_conn_id_active(id_set);
+	info.active = quic_conn_id_number(active);
+	/* Use prior_to to indicate the smallest issued connection ID number.
+	 * Combined with the active_connection_id_limit (from the peer’s
+	 * transport parameters), this allows userspace to infer the full set
+	 * of valid connection IDs.
+	 */
+	info.prior_to = quic_conn_id_first_number(id_set);
+
+	if (copy_to_sockptr(optlen, &len, sizeof(len)) ||
+	    copy_to_sockptr(optval, &info, len))
+		return -EFAULT;
+	return 0;
+}
+
+static int quic_sock_get_connection_close(struct sock *sk, u32 len,
+					  sockptr_t optval, sockptr_t optlen)
+{
+	struct quic_outqueue *outq = quic_outq(sk);
+	struct quic_connection_close c = {};
+
+	if (len > sizeof(c))
+		len = sizeof(c);
+
+	c.errcode = outq->close_errcode;
+	c.frame = outq->close_frame;
+
+	if (outq->close_phrase)
+		strscpy(c.phrase, outq->close_phrase, sizeof(c.phrase));
+
+	if (copy_to_sockptr(optlen, &len, sizeof(len)) ||
+	    copy_to_sockptr(optval, &c, len))
+		return -EFAULT;
+	return 0;
+}
+
 /**
  * quic_do_getsockopt - get a QUIC socket option
  * @sk: socket to query
@@ -1843,7 +2263,33 @@ static int quic_setsockopt(struct sock *sk, int level, int optname,
 int quic_do_getsockopt(struct sock *sk, int optname, sockptr_t optval,
 		       sockptr_t optlen)
 {
-	return -EOPNOTSUPP;
+	int retval = 0;
+	u32 len;
+
+	if (copy_from_sockptr(&len, optlen, sizeof(len)))
+		return -EFAULT;
+
+	lock_sock(sk);
+	switch (optname) {
+	case QUIC_SOCKOPT_EVENT:
+		retval = quic_sock_get_event(sk, len, optval, optlen);
+		break;
+	case QUIC_SOCKOPT_STREAM_OPEN:
+		retval = quic_sock_stream_open(sk, len, optval, optlen);
+		break;
+	case QUIC_SOCKOPT_CONNECTION_ID:
+		retval = quic_sock_get_connection_id(sk, len, optval, optlen);
+		break;
+	case QUIC_SOCKOPT_CONNECTION_CLOSE:
+		retval = quic_sock_get_connection_close(sk, len, optval,
+							optlen);
+		break;
+	default:
+		retval = -ENOPROTOOPT;
+		break;
+	}
+	release_sock(sk);
+	return retval;
 }
 EXPORT_SYMBOL_GPL(quic_do_getsockopt);
 
-- 
2.47.1

