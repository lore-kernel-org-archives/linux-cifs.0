Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797120341;
	b=Dn9XKEPWaToes2hPHfNqmWwWF3n+fFFOqXQQkVVa63EiRSJlD0hNQOn6twPfyxZ/UbAD
	 r/Od1R2wrb/RbOoneqy1LinK9DiC+BD3rykKQfucXvRzb1wzE0VF1Hom3UxR4GCGXQmJt
	 caQTa+4lQFJiYsDfAWeRDo3EtlO1NJFv5AxmVYzfGA5w/oEkwK1+Af0ZWi0F7I6eouLGR
	 Kn92cucD6/aJUEP9OyRmjNbAVHlcXQD3gmUWRhr9Qt8Y0AvfFnVS85XlDyxL7r3QcFJsR
	 OWdhfeP53RmhX9dKziwNvEyoLrtfvklCBSE6Ji/9iRQUSCquEIAJOCsdSKR3kruvSOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797120341;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=yIzE74yrY0aUyebLrHMcgMERLMj0KU0K1dDAKejf50o=;
	b=MQD/TUwnyApJ/cTHpJee9mZlYufG5ac5SmCh70Gg+O6yUna3lRrq/sh/QjpJq1iRMi3s
	 Mgk56YVIhI3og17PmVKYezUY2KCgV2jU7n52XI08Rf0BjK3dC96V1l1gddANKomVuVW2r
	 Lb2pjPo5oWiHILZK/FcWkxwFleD8xx6RujRzYv6w24Xq6zmh47Pibfh989nbUlmAnwDU4
	 C3z+pPC784t/i/eNzZtJPFzRu0K63K0yjXlgCeVxcxL0Pjck2Ml8CbtqGMltUdlbS4p9B
	 8pLMUoAr5CY9F+k4KrtcfAd1feKkmXhSnjtUXaittai96OTEBDo42rSL/VtgSWORlHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B3Zk6Y3b;
	arc=none smtp.remote-ip=209.85.222.170
Received: from mail-qk1-f170.google.com (mail-qk1-f170.google.com [209.85.222.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EEEF606A327
	for <linux-cifs@vger.kernel.org>; Sun, 13 Dec 2026 00:05:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5EEEF606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B3Zk6Y3b
Received: by mail-qk1-f170.google.com with SMTP id af79cd13be357-94c3441515fso5259685a.0
        for <linux-cifs@vger.kernel.org>; Sat, 12 Dec 2026 16:05:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797120338; x=1797725138; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=yIzE74yrY0aUyebLrHMcgMERLMj0KU0K1dDAKejf50o=;
        b=B3Zk6Y3bQAzbqR5+Rd8sCFg/kSbFFgp6soouC2ymXbIppQ/2jqRhfLMzMvti0IojwT
         8lHxzJbPR+DcW0tdpgjEd92JMiYPnNXH/eNpbYa17S/Mm9OCKOw1uBxiFVbIisoo9NLW
         lZYYrTzvhTH9iXZZoE2c96x+cyUWQRtSfND4dw3oJLfT0NZYKlAY2RuYvgpKboIyR4P0
         FaOjED6JI4dcbxUSNVkFJdqBV4zNAv/TpF2ktnR4hxpWKRaB7ZGr9s4bOBWO8Ws4AjRb
         1QINJo1FT/7zl/2ht0XEXjo3gw+xZhdAkL6baZHfapVK6JHOAH+0y37rHvrGLPXnj7uP
         CMug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797120338; x=1797725138;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yIzE74yrY0aUyebLrHMcgMERLMj0KU0K1dDAKejf50o=;
        b=lr1CGUjwkgZhJkqma22FCVrkBJk6x2VBhtrzTCBJptObrbvVE0KNEnDQia6vd4hVuy
         CoymDK53GPsPQ6J9V+CIsl+HfSaTIQKRl0XYbnVLsCD0ypU3iK58rn1SE2xeCtWSpfIq
         xXna/1RY1qsvqpW3KjlhX4Uxtxw4fDdvPopEBl/ee4AM5lfWpYyd6icPeMeCkXHNP26Z
         USSmWnIH3YgiWNnAKYrRiDcsDYKDrGRf5JmwfQH5ZvJN6JgvdtkXPvN11uXFLi1AlxbS
         UfmFNicHJRFb510wPBs0XZG32F/IyinvSh66pTP5r97yh8TVShcFEmSjlYcm3347YLGl
         8RJQ==
X-Forwarded-Encrypted: i=1; AL+hErG9s91q19ZZCCIo+L4toO6rNjCr1/jN2TjyRVFXwG24dYBcE8bdGeAZsMPJ6bmaX/acclP8XO5qPnvL@vger.kernel.org
X-Gm-Message-State: APuU4Z/epI0LSVww+nbYdEsX8Hg7pKvX7f3ZkviSohg/wjkLeUqsVyiA
	Or/x4dot2axjCZLerABh8f0CwI7GTMAyu6fxjwMhJGrUM7b4X29fJxgt
X-Gm-Gg: AZFdTZe1Dpwdaaix8qanAAmb03j12yXFhXEQ8ooG3vKt3LgJwr/V/Gi6xT6ciKQf+6W
	WrB/2wSY9AMP+C2q2x+z91frNGj44lhlNtMAT32hM4ylRKovVRblhk6CdX+/pN8O4Way18GhqNg
	UwfIcyvtVHf+Hfg1DM2cO8GWVXfsjjYCaFUQw+BwBoyiM85vzclUVPrL0GancGt+KiUGgWYapAn
	NS7jpBnH46b31glVa8GJ8Icioc4tDPRTaulovtg1wD66G9tRcbd8hvKaWDs5tUP82PBqHMcTcJB
	Ky85d4atLZtVxzFmNaZ4jYP7vUgKwLLpiEsJRdgQwrnrHKVr/s2EwHwVqGnTtB8pwzmnUJQscvk
	Zm+bb9mkuDCaUH78LQdqSKp7rIN95fKVUbiZoEAZVrX4m4++QdI4wwgF5Iov1PCmgHYki8HwV8G
	A+h5+1RVtuaPhmr+4hEezelqQqNrzQbf9PLpxd0VJbsjvxkRUaBaCGeN9x/gy6KU6Fqae0OrcoQ
	EsCb3SLuYTfr3qegTG559Utpdyr2OOWcH3mJPu8D7gPx8HOto8BzD3kf2lHsKxDQcc2B4B8Qw7p
	+EPzZeLvKdEhBoRcWXkezvIsx86zYhHjBI5lX9ibQYLkpQA5VUo+X5KIMOTs2rSmOenWq+3ZqjX
	NwnC3Qx5aGveEX5z/x8MQIoFD/rdHPTAyBcpFfK9YU5QAgpKChrIFwvTZDuayJxbTTuFPUiKw1C
	EmTz7QRm15Ibi6mFw4ug==
X-Received: by 2002:a05:620a:4451:b0:93f:2571:bb6d with SMTP id af79cd13be357-94af88099c4mr608927185a.39.1797120337770;
        Sat, 12 Dec 2026 16:05:37 -0800 (PST)
Received: from wsfd-netdev58.anl.eng.rdu2.dc.redhat.com ([66.187.232.140])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94c27323300sm19211685a.23.2026.12.12.16.05.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 16:05:36 -0800 (PST)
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
Subject: [PATCH net-next 02/15] quic: implement outqueue transmission and flow control
Date: Sat, 12 Dec 2026 19:03:47 -0500
Message-ID: <94ca1d64b2e7684116f132ec9172060c62d0e004.1797120240.git.lucien.xin@gmail.com>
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

This patch introduces struct quic_outqueue, which centralizes the
transmission logic for QUIC frames. It organizes pending frames across
multiple queues based on frame type and transmission stage covering
control, stream, and datagram frames, as well as tracking sent and
retransmittable frames for loss detection and recovery.

- control_list: for control frames (e.g., ACK, PING, CLOSE)

- stream_list: for stream data frames

- datagram_list: for DATAGRAM frames

Frames are created through socket APIs (e.g., sendmsg()) and enqueued
via the corresponding frame helpers. These frames are later packed into
QUIC packets and sent through UDP. As packets are transmitted, metadata
is tracked to support loss detection and retransmission, which will
be done in next patch.

The outqueue works in conjunction with the congestion control logic by
ensuring that frames are only transmitted when allowed by the congestion
window, and by updating transmission state based on acknowledgments and
loss recovery feedback. It interacts with the congestion control
algorithms to regulate pacing and packet scheduling, helping maintain
efficient and fair use of network capacity.

Data path: socket -> [outqueue] -> frame -> packet -> UDP tunnel

Key helpers enable the enqueuing of stream and datagram frames into the
appropriate transmission queues, managing their organization and
coalescing when possible.

- quic_outq_stream_append(): Append a stream message to the last
  frame in stream_list.

- quic_outq_stream_tail(): Add a stream frame to stream_list.

- quic_outq_dgram_tail(): Add a datagram frame to datagram_list.

- quic_outq_ctrl_tail(): Add a control frame to control_list.

- quic_outq_transmit(): Transmit frames from the above lists.

Additional helpers support transmission of key connection management
frames such as NEW_CONNECTION_ID, RETIRE_CONNECTION_ID, PING, and CLOSE,
as well as frames for path validation and PLPMTUD.

- quic_outq_transmit_retire_conn_id(): Create and add one or more
  retire_conn_id frames to the control_list to transmit.

- quic_outq_transmit_new_conn_id(): Create and add one or more
  new_conn_id frames to the control_list to transmit.

- quic_outq_transmit_frame(): Create a specific type of frame and add it
  to the control_list list or transmit it.

- quic_outq_transmit_app_close(): Create and transmit an APP CLOSE frame.

- quic_outq_transmit_probe(): Create and transmit a PING frame for
  PLPMTUD probing.

- quic_outq_transmit_close(): Create and transmit a CLOSE frame.

- quic_outq_probe_path_alt(): Create and transmit a PATH CHALLENGE frame
  for connection migration probing.

Flow control is enforced by the socket layer using helpers in this
patch. These helpers determine whether stream or connection-level limits
allow further transmission, and emit STREAM_DATA_BLOCKED frames if the
sender is flow-controlled.

- quic_outq_wspace(): Check for available connection-level or
  stream-level space for packet transmission. Used in sendmsg() before
  sending a stream message.

- quic_outq_flow_control(): Send a STREAM_DATA_BLOCKED frame if no
  blocked frame is in flight and there is no available space. Used in
  sendmsg() before sending a stream message.

These additions form the foundation for reliable QUIC frame transmission
and flow control. Frame acknowledgment and retransmission support will
follow in a subsequent patch.

While adding a comment for quic_outqueue.bytes, also update the comment
for quic_stream.bytes to keep them consistent.

Signed-off-by: Xin Long <lucien.xin@gmail.com>
Signed-off-by: Pengtao He <hepengtao@xiaomi.com>
Signed-off-by: Moritz Buhl <mbuhl@openbsd.org>
Signed-off-by: Ömer Mete Kaya <omermetekaya0@gmail.com>
Signed-off-by: Geliang Tang <geliang@kernel.org>
---
Sashiko:
  - Ignore the concern about frames remaining stranded in packet.frame_list
    in the socket destruction. Frames in packet.frame_list are always moved
    back to the appropriate output queues if transmission fails, as handled
    in a later patch. Therefore, frames cannot remain stranded there and
    leak along with their associated memory charges when the socket is
    destroyed.

  - Ignore the concern about seqno being unused or the wrong sequence
    number being passed to quic_outq_transmit_frame(). For
    QUIC_FRAME_NEW_CONNECTION_ID, quic_outq_transmit_frame() calls
    quic_frame_new_conn_id_create(), which obtains the sequence number as
    quic_conn_id_last_number(id_set) + 1 in a later patch. Therefore, the
    loop variable seqno is only used to control how many frames are
    generated, while the actual sequence number is assigned by the frame
    creation function, so passing &prior here is intentional.

  - Ignore the concern about paths->alt_probes not being reset when
    starting a new probe. alt_probes is already reset by quic_path_unbind()
    in quic_timer_path_handler() when the previous path probe fails.
    Therefore, when a new alternate path enters QUIC_PATH_ALT_PROBING,
    alt_probes has already been reset and cannot cause the new probe to
    be aborted immediately.

  - Ignore the concern about GFP_KERNEL in quic_outq_transmit_close().
    This function is always called in process context, including when
    triggered by packet RX processing, since the packet is first deferred
    to the socket backlog and processed from a workqueue in a later patch.
    Therefore, GFP_KERNEL is safe here.

  - Ignore the concern about memory accounting drift in
    quic_outq_stream_append(). The frame size is already charged when the
    frame is enqueued in quic_outq_stream_tail(), before
    quic_outq_stream_append() updates the payload accounting. Therefore,
    the later uncharge of the full frame size is balanced by the
    corresponding earlier charge.

  - Ignore the concern about packet_sent_list and transmitted_list not
    being initialized in quic_outq_init(). They are not used in this patch
    and will be properly initialized in the next patch when they are used.

  - Ignore the concern about these loops being unbounded in
    quic_outq_transmit_new_conn_id()/quic_outq_transmit_retire_conn_id()
    Their callers ensure that prior is not greater than the last
    connection ID number in the corresponding list in later patches, so the
    number of iterations is bounded by the number of connection IDs that
    are actually tracked. A peer cannot use an arbitrarily large prior
    value to force excessive loop iterations.

  - Ignore the concern about coalesced packets being misrouted when the
    path changes in quic_packet_config(). Coalesced packets can only occur
    for long-header packets, and frame->path cannot be 1 when long-header
    packets are involved because connection migration cannot occur during
    the handshake. Therefore, a path change cannot conflict with packets
    already coalesced in packet->head.

  - Ignore the concern about quic_packet_config() resetting packet->len
    while packet->frame_list is non-empty. When packet->frame_list already
    contains frames, quic_packet_config() returns 0 without modifying the
    packet state. Therefore, it cannot reset packet->len and cause a
    subsequent buffer overflow.

  - Ignore the concern about the CONNECTION_CLOSE frame being dropped if
    transmission is deferred. In a later patch, cb->sync is set to 1 when
    the packet contains a CONNECTION_CLOSE frame, ensuring that packet
    encryption is performed synchronously. Therefore, the close packet
    cannot be deferred to sk_write_queue and purged after the socket enters
    QUIC_SS_CLOSED.

  - Ignore the concern about packet->len overflowing in quic_packet_tail().
    When the packet is empty, packet->len + frame->len + frame->padding is
    checked against the MSS before the frame is added, and the frame size
    is guaranteed to fit within the packet length limits when the frame is
    created. Therefore, adding the first frame cannot overflow packet->len.
    For subsequent frames, the same check detects an MSS exceedance and
    returns 0 when the packet already contains frames, causing the current
    packet to be transmitted before adding the new frame.

  - Ignore the concern about packet->frames being reset by
    quic_packet_create_and_xmit(). packet->frames is not reset after
    quic_packet_create_and_xmit() in the late patch, so it remains nonzero
    when this check is evaluated. Therefore, outq->count is correctly
    incremented when the transmitted packet contains ACK-eliciting frames.

  - Ignore the concern about an infinite loop when a frame exceeds the path
    MTU. quic_packet_tail() only rejects the frame when packet->frame_list
    already contains frames. Once those frames are transmitted, the packet
    becomes empty and the oversized frame is accepted with packet->ipfragok
    set, allowing IP fragmentation. Therefore, the same frame is not
    repeatedly rejected and retransmitted in an empty packet.

  - Ignore the concern about the flow-control counters not being
    decremented when stream frames are purged. A stream reset reports the
    amount of data already accounted for through the Final Size field in
    the RESET_STREAM frame so the peer can correctly account for those
    bytes even though the frames are discarded locally. Therefore, purging
    the frames does not permanently leak the flow-control window.

  - Ignore the concern about queued frames being stranded when
    quic_outq_transmit_new_conn_id() or quic_outq_transmit_retire_conn_id()
    returns an error. The function returns the error so the caller can
    retry and complete transmission of the remaining connection IDs,
    including any frames already queued from previous iterations.
    Therefore, skipping the final flush on the error path is intentional.

  - Ignore the concern about space->next_pn being recorded for the wrong
    packet. quic_outq_transmit_probe() cannot be called in the middle of
    quic_outq_transmit(), so the current packet cannot already contain
    frames when the probe is transmitted. Therefore, the PING probe is
    always associated with the packet using the recorded space->next_pn.

  - Ignore the concern about sock_hold() potentially incrementing a zero
    socket refcount in quic_packet_encrypt_done(). skb_set_owner_sk_safe()
    is always called in quic_packet_xmit() before packet encryption, so the
    skb holds a socket reference while the asynchronous crypto request is
    in flight. Therefore, the socket cannot be freed before
    quic_packet_encrypt_done() runs, and sock_hold(sk) is safe here.

  - Ignore the concern about an infinite loop caused by packet->padding
    remaining set in quic_outq_transmit_ctrl(). packet->padding is cleared
    by quic_packet_config() when packet->frame_list is empty after
    quic_packet_create_and_xmit(). Therefore, the subsequent
    quic_packet_tail() call can proceed normally and cannot repeatedly
    retry the same frame.

  - Ignore the concerns about the nodelay comments in
    quic_outq_delay_check() and quic_outq_stream_append(). frame->nodelay
    is set when the frame is not the last part of a sendmsg in a later
    patch. Therefore, nodelay == true means more data from the same sendmsg
    follows: quic_outq_delay_check() intentionally returns false to avoid
    delaying it for coalescing, while quic_outq_stream_append() correctly
    rejects appending to it.

  - Ignore the concern about retiring the first connection ID breaking the
    connection. quic_conn_id_select_alt() returns true whenever
    quic_conn_id_first_number(id_set) is the active connection ID, so this
    code path cannot be reached with the first CID being active. When it
    returns false, the active CID is not the first CID, and retiring the
    first CID is therefore safe; the active CID remains available for
    transmission while a new CID is requested.

  - Ignore the concern about silently dropping fully encrypted packets.
    packet->frame_list is always flushed whenever quic_outq_transmit() is
    called, so it cannot remain non-empty when quic_packet_flush_txq()
    runs. Furthermore, quic_packet_config() does not return -EBUSY simply
    because the packet's level or path differs while the frame list is
    non-empty, so the proposed failure scenario does not apply.

  - Ignore the concern about a circular dependency on sk_wmem_alloc. The
    review conflates the protocol's .destroy callback with .destruct.
    quic_destroy_sock() is invoked through the protocol's .destroy
    callback, not directly by __sk_destruct(), so the proposed dependency
    on sk_wmem_alloc reaching zero before quic_outq_free() can run does not
    hold.

  - Ignore the concern about a hardirq-context deadlock in
    quic_packet_encrypt_done(). In practice, software crypto is typically
    synchronous, while in-tree hardware crypto drivers defer asynchronous
    completions to softirq or process context. The local_bh_disable() and
    bh_lock_sock() pattern is standard for networking callbacks in these
    contexts and is consistent with other kernel networking and crypto
    code. Although the crypto API does not formally guarantee the callback
    context, this is not a practical issue with known in-tree drivers.

  - Ignore the concern about retiring the active connection ID in
    quic_conn_id_select_alt(). It only fails when the active CID is the
    last one in the set but not the first, meaning at least two CIDs exist.
    The first CID is therefore an older, already-used CID, and retiring it
    leaves the active CID valid for the current path. Migration probing
    starts only after a new CID arrives, so the active CID is never reused
    for probing, satisfying RFC 9000 Section 9.5.

  - Ignore the concern about stale alt_probes. quic_path_unbind() resets
    the counter to zero when a migration ends, whether it succeeds or
    fails. Therefore, the next migration starts with a clean counter, and
    no additional reset is needed here.
---
 net/quic/Makefile   |   2 +-
 net/quic/outqueue.c | 802 ++++++++++++++++++++++++++++++++++++++++++++
 net/quic/outqueue.h | 108 ++++++
 net/quic/packet.c   |  93 ++++-
 net/quic/packet.h   |   3 +-
 net/quic/socket.c   |   6 +
 net/quic/socket.h   |  12 +-
 net/quic/stream.h   |   2 +-
 net/quic/timer.c    |  41 +++
 9 files changed, 1060 insertions(+), 9 deletions(-)
 create mode 100644 net/quic/outqueue.c
 create mode 100644 net/quic/outqueue.h

diff --git a/net/quic/Makefile b/net/quic/Makefile
index 23d8b96d202a..b399ddaa84e4 100644
--- a/net/quic/Makefile
+++ b/net/quic/Makefile
@@ -6,4 +6,4 @@
 obj-$(CONFIG_IP_QUIC) += quic.o
 
 quic-y := common.o family.o protocol.o socket.o stream.o connid.o path.o \
-	  cong.o pnspace.o crypto.o timer.o packet.o frame.o
+	  cong.o pnspace.o crypto.o timer.o packet.o frame.o outqueue.o
diff --git a/net/quic/outqueue.c b/net/quic/outqueue.c
new file mode 100644
index 000000000000..5a6b48acbb22
--- /dev/null
+++ b/net/quic/outqueue.c
@@ -0,0 +1,802 @@
+// SPDX-License-Identifier: GPL-2.0-or-later
+/* QUIC kernel implementation
+ * (C) Copyright Red Hat Corp. 2023
+ *
+ * This file is part of the QUIC kernel implementation
+ *
+ * Outgoing frame queue management.
+ *
+ * Written or modified by:
+ *    Xin Long <lucien.xin@gmail.com>
+ */
+
+#include "socket.h"
+
+/* Return true a frame can not be transmitted based on congestion control and
+ * Anti-Amplification.
+ */
+static bool quic_outq_limit_check(struct sock *sk, struct quic_frame *frame)
+{
+	struct quic_path_group *paths = quic_paths(sk);
+	struct quic_packet *packet = quic_packet(sk);
+	struct quic_outqueue *outq = quic_outq(sk);
+	u32 len;
+
+	/* If in single-packet mode, allow only one packet to transmit. */
+	if (outq->single && outq->count)
+		return true;
+
+	len = packet->len + frame->len + frame->padding;
+	/* Such packets are padded to 1200 bytes later. */
+	if ((frame->level == QUIC_CRYPTO_INITIAL &&
+	     quic_frame_ack_eliciting(frame->type)) ||
+	    quic_frame_path_validating(frame->type))
+		len = max_t(u32, len, QUIC_MIN_UDP_PAYLOAD);
+
+	/* Enforce congestion control for ack-eliciting frames except PING. */
+	if (!outq->single && quic_frame_ack_eliciting(frame->type) &&
+	    !quic_frame_ping(frame->type)) {
+		if (outq->inflight + len > outq->window)
+			return true;
+	}
+
+	/* rfc9000#section-21.1.1.1: Anti-amplification limit for server before
+	 * path validation.
+	 */
+	if (quic_is_serv(sk) && !paths->validated) {
+		if (paths->ampl_sndlen + len > paths->ampl_rcvlen * 3) {
+			paths->blocked = 1;
+			return true;
+		}
+	}
+
+	return false;
+}
+
+/* Flush any appended frames or coalesced/bundled packets. */
+static int quic_outq_transmit_flush(struct sock *sk, gfp_t gfp)
+{
+	struct quic_packet *packet = quic_packet(sk);
+	struct quic_outqueue *outq = quic_outq(sk);
+	int count = outq->count;
+
+	outq->count = 0;
+	if (!quic_packet_empty(packet) &&
+	    !quic_packet_create_and_xmit(sk, gfp) && packet->frames)
+		count++;
+	quic_packet_flush(sk);
+
+	return count;
+}
+
+/* Transmits control frames at a given encryption level (Initial, Handshake,
+ * 1-RTT)).
+ */
+static void quic_outq_transmit_ctrl(struct sock *sk, u8 level, gfp_t gfp)
+{
+	struct quic_pnspace *space = quic_pnspace(sk, level);
+	struct quic_packet *packet = quic_packet(sk);
+	struct quic_outqueue *outq = quic_outq(sk);
+	struct quic_frame *frame, *next;
+	struct list_head *head;
+
+	if (!quic_crypto(sk, level)->send_ready)
+		return;
+
+	if (space->need_sack) {
+		/* Transmit SACK (ACK for crypto space) first if needed. */
+		if (!quic_outq_transmit_frame(sk, QUIC_FRAME_ACK, &level,
+					      space->sack_path, true, gfp))
+			space->need_sack = 0;
+	}
+
+	head = &outq->control_list;
+	list_for_each_entry_safe(frame, next, head, list) {
+		if (!frame->level && level) /* Initial/Handshake before 1-RTT */
+			break;
+		if (frame->level != level)
+			continue;
+		quic_packet_config(sk, frame->level, frame->path);
+		if (quic_outq_limit_check(sk, frame))
+			break;
+		if (quic_packet_tail(sk, frame))
+			continue; /* Frame appended. */
+		/* Flush already appended frames before processing this one. */
+		if (quic_packet_create_and_xmit(sk, gfp))
+			break;
+		if (packet->frames)
+			outq->count++;
+		next = frame; /* Re-append this frame. */
+	}
+}
+
+/* Applies pacing and Nagle’s algorithm. Returns true if sending should be
+ * delayed, false if immediate send.
+ */
+static bool quic_outq_delay_check(struct sock *sk, u8 level, bool nodelay)
+{
+	struct quic_packet *packet = quic_packet(sk);
+	struct quic_outqueue *outq = quic_outq(sk);
+	u64 pacing_time;
+
+	if (level || outq->close_pending)
+		return false; /* No delay for early data/closing conn */
+
+	pacing_time = quic_cong(sk)->pacing_time;
+	if (pacing_time > ktime_get_ns()) { /* Delay data TX in PACE timer. */
+		quic_timer_start(sk, QUIC_TIMER_PACE, pacing_time);
+		return true;
+	}
+
+	if (nodelay) /* If the frame is not the last part of a msg. */
+		return false;
+	/* If there’s already data queued in the packet, send immediately. */
+	if (!quic_packet_empty(packet))
+		return false;
+	/* If Nagle is disabled via config or no data is in flight, and
+	 * MSG_MORE isn't set, allow immediate send.
+	 */
+	if ((outq->stream_data_nodelay || !outq->inflight) &&
+	    !outq->force_delay)
+		return false;
+	/* If enough stream data is available to build a full-sized packet,
+	 * send immediately.
+	 */
+	if (outq->stream_list_len >= quic_packet_max_payload(packet))
+		return false;
+	return true; /* Otherwise, delay sending to coalesce more data. */
+}
+
+/* Transmit application datagrams (QUIC DATAGRAM frames). */
+static void quic_outq_transmit_dgram(struct sock *sk, gfp_t gfp)
+{
+	struct quic_packet *packet = quic_packet(sk);
+	struct quic_outqueue *outq = quic_outq(sk);
+	struct quic_frame *frame, *next;
+	struct list_head *head;
+
+	if (!quic_crypto(sk, outq->data_level)->send_ready)
+		return;
+
+	head = &outq->datagram_list;
+	list_for_each_entry_safe(frame, next, head, list) {
+		quic_packet_config(sk, outq->data_level, frame->path);
+		if (quic_outq_limit_check(sk, frame))
+			break;
+		if (quic_outq_delay_check(sk, outq->data_level, true))
+			break;
+		if (quic_packet_tail(sk, frame))
+			continue;
+		if (quic_packet_create_and_xmit(sk, gfp))
+			break;
+		if (packet->frames)
+			outq->count++;
+		next = frame;
+	}
+}
+
+/* Applies stream and connection-level flow control. Returns 1 if blocked, 0
+ * otherwise.  Send a STREAM_DATA_BLOCKED or DATA_BLOCKED frame if blocked and
+ * sndblock is true.
+ */
+int quic_outq_flow_control(struct sock *sk, struct quic_stream *stream,
+			   u32 bytes, bool sndblock, gfp_t gfp)
+{
+	struct quic_outqueue *outq = quic_outq(sk);
+	u8 frame, blocked = 0, transmit = 0;
+
+	/* Check connection-level flow control. */
+	if (outq->bytes + bytes <= outq->max_bytes)
+		goto stream_out;
+
+	/* Send a DATA_BLOCKED frame only after the previous one is ACKed, and
+	 * max_bytes has been updated via a received MAX_DATA frame.
+	 */
+	if (!outq->max_bytes || outq->last_max_bytes < outq->max_bytes) {
+		frame = QUIC_FRAME_DATA_BLOCKED;
+		if (sndblock && !outq->data_blocked &&
+		    !quic_outq_transmit_frame(sk, frame, outq, 0, true, gfp)) {
+			outq->last_max_bytes = outq->max_bytes;
+			outq->data_blocked = 1;
+			transmit = 1;
+		}
+	}
+	blocked = 1;
+
+stream_out:
+	/* Check stream-level flow control. */
+	if (stream->send.bytes + bytes <= stream->send.max_bytes)
+		goto out;
+
+	/* Send a STREAM_DATA_BLOCKED frame only after the previous one is
+	 * ACKed, and stream->send.max_bytes has been updated via a received
+	 * MAX_STREAM_DATA frame.
+	 */
+	if (!stream->send.max_bytes ||
+	    stream->send.last_max_bytes < stream->send.max_bytes) {
+		frame = QUIC_FRAME_STREAM_DATA_BLOCKED;
+		if (sndblock && !stream->send.data_blocked &&
+		    !quic_outq_transmit_frame(sk, frame, stream, 0, true,
+					      gfp)) {
+			stream->send.last_max_bytes = stream->send.max_bytes;
+			stream->send.data_blocked = 1;
+			transmit = 1;
+		}
+	}
+	blocked = 1;
+
+out:
+	if (transmit)
+		quic_outq_transmit(sk, gfp);
+
+	return blocked;
+}
+
+/* Returns available writable space considering stream limits if stream is set,
+ * otherwise connection limits.
+ */
+u64 quic_outq_wspace(struct sock *sk, struct quic_stream *stream)
+{
+	struct quic_outqueue *outq = quic_outq(sk);
+	int wspace = sk_stream_wspace(sk);
+	u64 len;
+
+	if (wspace <= 0 || outq->max_bytes <= outq->bytes)
+		return 0;
+	len = min_t(u64, wspace, outq->max_bytes - outq->bytes);
+
+	if (!stream)
+		return len;
+
+	if (stream->send.max_bytes <= stream->send.bytes)
+		return 0;
+
+	return min_t(u64, len, stream->send.max_bytes - stream->send.bytes);
+}
+
+/* Sends stream data frames. */
+static void quic_outq_transmit_stream(struct sock *sk, gfp_t gfp)
+{
+	struct quic_pnspace *space = quic_pnspace(sk, QUIC_CRYPTO_APP);
+	struct quic_packet *packet = quic_packet(sk);
+	struct quic_outqueue *outq = quic_outq(sk);
+	struct quic_frame *frame, *next;
+	struct list_head *head;
+	bool sent = false;
+
+	/* Although frame->level is always App, stream data may need to be sent
+	 * at App or Early level depending on key availability. Use
+	 * outq->data_level to select the level.
+	 */
+	if (!quic_crypto(sk, outq->data_level)->send_ready)
+		return;
+
+	head = &outq->stream_list;
+	list_for_each_entry_safe(frame, next, head, list) {
+		quic_packet_config(sk, outq->data_level, frame->path);
+		if (quic_outq_limit_check(sk, frame))
+			break;
+		if (quic_outq_delay_check(sk, outq->data_level, frame->nodelay))
+			break;
+		if (quic_packet_tail(sk, frame)) {
+			sent = true;
+			outq->stream_list_len -= frame->len;
+			continue;
+		}
+		if (quic_packet_create_and_xmit(sk, gfp))
+			break;
+		if (packet->frames)
+			outq->count++;
+		next = frame;
+	}
+
+	/* Bundle an ACK frame if there is a pending delayed ACK. */
+	if (sent && space->sack_pending) {
+		space->need_sack = 1;
+		space->sack_path = 0;
+		space->sack_pending = 0;
+		quic_outq_transmit_ctrl(sk, QUIC_CRYPTO_APP, gfp);
+	}
+}
+
+/* Sends all pending frames from outqueue. Returns the number of ACK-eliciting
+ * packets sent.
+ */
+int quic_outq_transmit(struct sock *sk, gfp_t gfp)
+{
+	quic_outq_transmit_ctrl(sk, QUIC_CRYPTO_INITIAL, gfp);
+	quic_outq_transmit_ctrl(sk, QUIC_CRYPTO_HANDSHAKE, gfp);
+	quic_outq_transmit_ctrl(sk, QUIC_CRYPTO_APP, gfp);
+
+	quic_outq_transmit_dgram(sk, gfp);
+	quic_outq_transmit_stream(sk, gfp);
+
+	return quic_outq_transmit_flush(sk, gfp);
+}
+
+/* Frees socket send memory resources. */
+static void quic_outq_data_wfree(int len, struct sock *sk)
+{
+	if (!len)
+		return;
+
+	WARN_ON_ONCE(refcount_sub_and_test(len, &sk->sk_wmem_alloc));
+	sk_wmem_queued_add(sk, -len);
+	sk_mem_uncharge(sk, len);
+
+	if (sk_stream_wspace(sk) > 0)
+		sk->sk_write_space(sk);
+}
+
+/* Charges memory to socket for new frame. */
+static void quic_outq_data_wcharge(int len, struct sock *sk)
+{
+	if (!len)
+		return;
+
+	refcount_add(len, &sk->sk_wmem_alloc);
+	sk_wmem_queued_add(sk, len);
+	sk_mem_charge(sk, len);
+}
+
+static void quic_outq_wcharge(struct quic_frame *frame, struct sock *sk)
+{
+	struct quic_outqueue *outq = quic_outq(sk);
+
+	outq->unsent_bytes += frame->bytes;
+	outq->unacked_bytes += frame->bytes;
+	quic_outq_data_wcharge(quic_frame_size(frame), sk);
+}
+
+/* Appends data to an existing stream frame at the tail of the stream_list if
+ * possible.
+ */
+int quic_outq_stream_append(struct sock *sk, struct quic_msginfo *info,
+			    bool pack)
+{
+	struct quic_stream_table *streams = quic_streams(sk);
+	struct quic_outqueue *outq = quic_outq(sk);
+	struct quic_stream *stream = info->stream;
+	struct quic_frame *frame;
+	struct list_head *head;
+	int len, bytes;
+
+	head = &outq->stream_list;
+	if (list_empty(head))
+		return -ENOENT;
+	/* Append only if it's the same stream, the frame is last part of a msg
+	 * (i.e., !nodelay) and it hasn't been transmitted yet (number < 0).
+	 */
+	frame = list_last_entry(head, struct quic_frame, list);
+	if (frame->stream != stream || frame->nodelay || frame->number >= 0)
+		return -EINVAL;
+
+	len = frame->len;
+	bytes = quic_frame_stream_append(sk, frame, info, pack);
+	/* If append failed or this was a size probe, return immediately. */
+	if (bytes < 0 || !pack)
+		return bytes;
+
+	/* If FIN bit is now set and the stream was in SEND state, mark it SENT
+	 * and clear active_stream_id if it matches.
+	 */
+	if (frame->type & QUIC_STREAM_BIT_FIN &&
+	    stream->send.state == QUIC_STREAM_SEND_STATE_SEND) {
+		if (streams->active_stream_id == stream->id)
+			streams->active_stream_id = -1;
+		stream->send.state = QUIC_STREAM_SEND_STATE_SENT;
+	}
+
+	/* Update accounting. */
+	stream->send.bytes += bytes;
+
+	outq->bytes += bytes;
+	outq->stream_list_len += (frame->len - len);
+	outq->unsent_bytes += bytes;
+	outq->unacked_bytes += bytes;
+	quic_outq_data_wcharge(bytes, sk);
+
+	return bytes;
+}
+
+/* Queues a stream frame at the tail of the stream list and optionally triggers
+ * transmission.
+ */
+void quic_outq_stream_tail(struct sock *sk, struct quic_frame *frame, bool cork)
+{
+	struct quic_stream_table *streams = quic_streams(sk);
+	struct quic_stream *stream = frame->stream;
+	struct quic_outqueue *outq = quic_outq(sk);
+
+	/* rfc9000#section-3.1:
+	 *
+	 * Sending the first STREAM or STREAM_DATA_BLOCKED frame causes a
+	 * sending part of a stream to enter the "Send" state.
+	 *
+	 * After the application indicates that all stream data has been sent
+	 * and a STREAM frame containing the FIN bit is sent, the sending part
+	 * of the stream enters the "Data Sent" state.
+	 */
+	if (stream->send.state == QUIC_STREAM_SEND_STATE_READY)
+		stream->send.state = QUIC_STREAM_SEND_STATE_SEND;
+
+	if (frame->type & QUIC_STREAM_BIT_FIN &&
+	    stream->send.state == QUIC_STREAM_SEND_STATE_SEND) {
+		/* Clear active_stream_id if it matches the finished stream. */
+		if (streams->active_stream_id == stream->id)
+			streams->active_stream_id = -1;
+		stream->send.state = QUIC_STREAM_SEND_STATE_SENT;
+	}
+
+	/* Update accounting. */
+	stream->send.frags++;
+	stream->send.bytes += frame->bytes;
+
+	outq->bytes += frame->bytes;
+	outq->stream_list_len += frame->len;
+	quic_outq_wcharge(frame, sk);
+
+	list_add_tail(&frame->list, &outq->stream_list);
+	if (!cork) /* If not corked, trigger transmission immediately. */
+		quic_outq_transmit(sk, GFP_KERNEL);
+}
+
+/* Queues a datagram frame at the tail of the datagram list and optionally
+ * transmits.
+ */
+void quic_outq_dgram_tail(struct sock *sk, struct quic_frame *frame, bool cork)
+{
+	quic_outq_wcharge(frame, sk);
+	list_add_tail(&frame->list, &quic_outq(sk)->datagram_list);
+	if (!cork)
+		quic_outq_transmit(sk, GFP_KERNEL);
+}
+
+/* Map level 0 (QUIC_CRYPTO_APP) to lowest priority. */
+static u8 quic_level_prio(u8 level)
+{
+	return level ?: QUIC_CRYPTO_MAX;
+}
+
+static u8 quic_frame_prio(u8 type)
+{
+	return !quic_frame_ping(type) * (1 + quic_frame_ack_eliciting(type));
+}
+
+/* Queues a control frame in control_list in correct order and optionally
+ * transmits.
+ */
+void quic_outq_ctrl_tail(struct sock *sk, struct quic_frame *frame, bool cork,
+			 gfp_t gfp)
+{
+	struct list_head *head = &quic_outq(sk)->control_list;
+	u8 f_prio, p_prio, frame_prio;
+	struct quic_frame *pos;
+
+	/* Insert frame in priority order:
+	 *
+	 *   Initial (level == 1) > Handshake (level == 2) > Application
+	 *   (level == 0); At same level: Ping > Non-ack-eliciting >
+	 *   Ack-eliciting.
+	 */
+	f_prio = quic_level_prio(frame->level);
+	frame_prio = quic_frame_prio(frame->type);
+	list_for_each_entry(pos, head, list) {
+		p_prio = quic_level_prio(pos->level);
+
+		if (f_prio > p_prio)
+			continue;
+		if (f_prio < p_prio) {
+			head = &pos->list;
+			break;
+		}
+		if (frame_prio < quic_frame_prio(pos->type)) {
+			head = &pos->list;
+			break;
+		}
+	}
+
+	quic_outq_wcharge(frame, sk);
+	list_add_tail(&frame->list, head);
+	if (!cork)
+		quic_outq_transmit(sk, gfp);
+}
+
+/* Transmit a probe packet (PING frame with padding) to assist with PLPMTUD. */
+void quic_outq_transmit_probe(struct sock *sk, gfp_t gfp)
+{
+	struct quic_pnspace *space = quic_pnspace(sk, QUIC_CRYPTO_APP);
+	u32 taglen = quic_packet_taglen(quic_packet(sk));
+	struct quic_path_group *paths = quic_paths(sk);
+	struct quic_probeinfo info = {};
+	u32 pathmtu;
+
+	if (!quic_is_established(sk))
+		return;
+
+	/* Save the packet number used for confirming the probe via ACK. */
+	pathmtu = quic_path_pl_send(paths, space->next_pn);
+	if (pathmtu) /* Pathmtu may drop if probe failures exceeds. */
+		quic_packet_mss_update(sk, pathmtu + taglen);
+	/* Set probe packet size and encryption level. */
+	info.size = paths->pl.probe_size;
+	info.level = QUIC_CRYPTO_APP;
+	if (quic_outq_transmit_frame(sk, QUIC_FRAME_PING, &info, 0, false, gfp))
+		paths->pl.number = 0;
+
+	/* Restart the PLPMTUD timer for future probes if this one fails. */
+	quic_timer_reset(sk, QUIC_TIMER_PMTU, paths->plpmtud_interval);
+}
+
+/* Queue and send a CONNECTION_CLOSE frame to terminate the connection. */
+void quic_outq_transmit_close(struct sock *sk, u8 type, u32 errcode, u8 level)
+{
+	struct quic_outqueue *outq = quic_outq(sk);
+	gfp_t gfp = GFP_KERNEL;
+
+	outq->close_errcode = errcode;
+	outq->close_frame = type;
+
+	quic_outq_transmit_frame(sk, QUIC_FRAME_CONNECTION_CLOSE, &level, 0,
+				 false, gfp);
+	quic_set_state(sk, QUIC_SS_CLOSED);
+}
+
+/* Send an application-level CONNECTION_CLOSE frame, typically called by
+ * close() or shutdown().
+ */
+void quic_outq_transmit_app_close(struct sock *sk)
+{
+	struct quic_outqueue *outq = quic_outq(sk);
+	gfp_t gfp = GFP_KERNEL;
+	u8 type, level;
+
+	if (quic_is_closed(sk) || quic_is_listen(sk))
+		return;
+
+	if (quic_is_establishing(sk)) {
+		/* Handshake in progress: send in INITIAL/HANDSHAKE packets. */
+		level = quic_paths(sk)->validated ? QUIC_CRYPTO_HANDSHAKE :
+						    QUIC_CRYPTO_INITIAL;
+		type = QUIC_FRAME_CONNECTION_CLOSE;
+		/* Keep a TLS alert (rfc9001#section-4.8). */
+		if (outq->close_errcode < QUIC_TRANSPORT_ERROR_CRYPTO ||
+		    outq->close_errcode > QUIC_TRANSPORT_ERROR_CRYPTO + 0xff)
+			outq->close_errcode = QUIC_TRANSPORT_ERROR_APPLICATION;
+		goto out;
+	}
+
+	level = QUIC_CRYPTO_APP;
+	type = QUIC_FRAME_CONNECTION_CLOSE_APP;
+	outq->close_pending = 1;
+	quic_outq_transmit(sk, gfp); /* Flush before sending close frame. */
+
+out:
+	quic_outq_transmit_frame(sk, type, &level, 0, false, gfp);
+}
+
+/* Initiate probing of an alternative QUIC path to support path migration. */
+int quic_outq_probe_path_alt(struct sock *sk, bool cork, gfp_t gfp)
+{
+	struct quic_conn_id_set *id_set = quic_dest(sk);
+	struct quic_path_group *paths = quic_paths(sk);
+	u64 number, timeout;
+	int err;
+
+	/* Try to select an alternate connection ID for the new path. */
+	if (!quic_conn_id_select_alt(id_set, false)) {
+		/* If a probe is already pending, we cannot proceed. */
+		if (quic_path_alt_state(paths, QUIC_PATH_ALT_PENDING))
+			return -EINVAL;
+
+		/* No alternate ID available; retire the old connection ID and
+		 * request a new connection ID to prepare for migration.
+		 */
+		number = quic_conn_id_first_number(id_set);
+		err = quic_outq_transmit_frame(sk,
+					       QUIC_FRAME_RETIRE_CONNECTION_ID,
+					       &number, 0, cork, gfp);
+		if (err)
+			return err;
+
+		/* Mark path migration as pending. */
+		quic_path_set_alt_state(paths, QUIC_PATH_ALT_PENDING);
+		return 0;
+	}
+
+	/* Alternate connection ID selected; start active probing. */
+	quic_path_set_alt_state(paths, QUIC_PATH_ALT_PROBING);
+	paths->ecn_probes = 0;
+	INET_ECN_dontxmit(sk);
+	/* Send PATH_CHALLENGE frame on the new path and reset path timer. */
+	quic_outq_transmit_frame(sk, QUIC_FRAME_PATH_CHALLENGE, NULL, 1, cork,
+				 gfp);
+
+	timeout = max_t(u32, quic_cong(sk)->pto * 2, QUIC_MIN_PATH_TIMEOUT);
+	quic_timer_reset(sk, QUIC_TIMER_PATH, timeout);
+	return 0;
+}
+
+/* Create and queue a QUIC control frame for transmission.
+ *
+ * This function creates a new quic_frame with the given type and data, sets
+ * the path for the frame, and appends it to the control frame queue.
+ */
+int quic_outq_transmit_frame(struct sock *sk, u8 type, void *data, u8 path,
+			     bool cork, gfp_t gfp)
+{
+	struct quic_frame *frame;
+
+	frame = quic_frame_create(sk, type, data, gfp);
+	if (IS_ERR(frame))
+		return PTR_ERR(frame);
+
+	frame->path = path;
+	quic_outq_ctrl_tail(sk, frame, cork, gfp);
+	return 0;
+}
+
+/* Send NEW_CONNECTION_ID frames.
+ *
+ * This function sends multiple NEW_CONNECTION_ID frames for any connection IDs
+ * with sequence numbers between (last known + 1) and (max_count + prior - 1).
+ */
+int quic_outq_transmit_new_conn_id(struct sock *sk, u64 prior, u8 path,
+				   bool cork, gfp_t gfp)
+{
+	struct quic_conn_id_set *id_set = quic_source(sk);
+	u64 max, seqno;
+	int err;
+
+	/* Compute the maximum sequence number to send. */
+	max = id_set->max_count + prior;
+	for (seqno = quic_conn_id_last_number(id_set) + 1; seqno < max;
+	     seqno++) {
+		err = quic_outq_transmit_frame(sk, QUIC_FRAME_NEW_CONNECTION_ID,
+					       &prior, path, true, gfp);
+		if (err)
+			return err;
+	}
+	if (!cork)
+		quic_outq_transmit(sk, gfp);
+	return 0;
+}
+
+/* Send RETIRE_CONNECTION_ID frames.
+ *
+ * This function queues RETIRE_CONNECTION_ID frames for all sequence numbers
+ * from the first known ID up to the specified prior sequence number.
+ */
+int quic_outq_transmit_retire_conn_id(struct sock *sk, u64 prior, u8 path,
+				      bool cork, gfp_t gfp)
+{
+	struct quic_conn_id_set *id_set = quic_dest(sk);
+	u64 seqno;
+	int err;
+
+	for (seqno = quic_conn_id_first_number(id_set); seqno < prior;
+	     seqno++) {
+		err = quic_outq_transmit_frame(sk,
+					       QUIC_FRAME_RETIRE_CONNECTION_ID,
+					       &seqno, path, true, gfp);
+		if (err)
+			return err;
+	}
+	if (!cork)
+		quic_outq_transmit(sk, gfp);
+	return 0;
+}
+
+/* Configure outqueue from transport parameters. */
+void quic_outq_set_param(struct sock *sk, struct quic_transport_param *p)
+{
+	struct quic_outqueue *outq = quic_outq(sk);
+	struct quic_cong *cong = quic_cong(sk);
+
+	if (!p->remote)
+		return;
+
+	outq->disable_compatible_version = !!p->disable_compatible_version;
+	outq->disable_1rtt_encryption = !!p->disable_1rtt_encryption;
+	outq->max_datagram_frame_size = p->max_datagram_frame_size;
+	outq->max_udp_payload_size = p->max_udp_payload_size;
+	outq->ack_delay_exponent = p->ack_delay_exponent;
+	outq->max_idle_timeout = p->max_idle_timeout;
+	outq->grease_quic_bit = !!p->grease_quic_bit;
+	outq->stateless_reset = !!p->stateless_reset;
+	outq->max_ack_delay = p->max_ack_delay;
+	outq->max_data = p->max_data;
+
+	outq->max_bytes = outq->max_data;
+	cong->max_ack_delay = outq->max_ack_delay;
+
+	/* max_datagram_frame_size or max_udp_payload_size changed; reset
+	 * socket route so quic_packet_route() recalculates MSS.
+	 */
+	__sk_dst_reset(sk);
+	quic_packet_route(sk);
+}
+
+/* Populate transport parameters from outqueue. */
+void quic_outq_get_param(struct sock *sk, struct quic_transport_param *p)
+{
+	struct quic_outqueue *outq = quic_outq(sk);
+
+	if (!p->remote)
+		return;
+
+	p->disable_compatible_version = outq->disable_compatible_version;
+	p->disable_1rtt_encryption = outq->disable_1rtt_encryption;
+	p->max_datagram_frame_size = outq->max_datagram_frame_size;
+	p->max_udp_payload_size = outq->max_udp_payload_size;
+	p->ack_delay_exponent = outq->ack_delay_exponent;
+	p->max_idle_timeout = outq->max_idle_timeout;
+	p->grease_quic_bit = outq->grease_quic_bit;
+	p->stateless_reset = outq->stateless_reset;
+	p->max_ack_delay = outq->max_ack_delay;
+	p->max_data = outq->max_data;
+}
+
+void quic_outq_init(struct sock *sk)
+{
+	struct quic_outqueue *outq = quic_outq(sk);
+
+	outq->ack_delay_exponent = QUIC_DEF_ACK_DELAY_EXPONENT;
+
+	INIT_LIST_HEAD(&outq->stream_list);
+	INIT_LIST_HEAD(&outq->control_list);
+	INIT_LIST_HEAD(&outq->datagram_list);
+}
+
+/* Purge frames from an outq list: only those for a given stream, or all if
+ * stream is NULL.
+ */
+void quic_outq_list_purge(struct sock *sk, struct list_head *head,
+			  struct quic_stream *stream)
+{
+	struct quic_outqueue *outq = quic_outq(sk);
+	struct quic_frame *frame, *next;
+	int len = 0, bytes = 0;
+
+	list_for_each_entry_safe(frame, next, head, list) {
+		if (stream) {
+			if (frame->stream != stream)
+				continue;
+			/* Purge the frames only after the corresponding stream
+			 * side closes.
+			 */
+			if (quic_frame_recv_ctrl(frame->type)) {
+				if (stream->recv.state <
+				    QUIC_STREAM_RECV_STATE_RECVD)
+					continue;
+			} else {
+				if (stream->send.state <
+				    QUIC_STREAM_SEND_STATE_RECVD)
+					continue;
+			}
+		}
+
+		if (head == &outq->stream_list)
+			outq->stream_list_len -= frame->len;
+		if (frame->number < 0)
+			outq->unsent_bytes -= frame->bytes;
+
+		len += quic_frame_size(frame);
+		bytes += frame->bytes;
+		list_del_init(&frame->list);
+		quic_frame_put(frame);
+	}
+	outq->unacked_bytes -= bytes;
+	quic_outq_data_wfree(len, sk);
+}
+
+void quic_outq_free(struct sock *sk)
+{
+	struct quic_outqueue *outq = quic_outq(sk);
+
+	quic_outq_list_purge(sk, &outq->datagram_list, NULL);
+	quic_outq_list_purge(sk, &outq->control_list, NULL);
+	quic_outq_list_purge(sk, &outq->stream_list, NULL);
+	kfree(outq->close_phrase);
+	outq->close_phrase = NULL;
+}
diff --git a/net/quic/outqueue.h b/net/quic/outqueue.h
new file mode 100644
index 000000000000..deb394508551
--- /dev/null
+++ b/net/quic/outqueue.h
@@ -0,0 +1,108 @@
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
+#define QUIC_MAX_ACK_DELAY_EXPONENT	20
+#define QUIC_DEF_ACK_DELAY_EXPONENT	3
+
+struct quic_outqueue {
+	/* Sent packets, for ACK + loss detection */
+	struct list_head packet_sent_list;
+	/* Frames needing retransmission if lost */
+	struct list_head transmitted_list;
+	struct list_head datagram_list; /* DATAGRAM frames queued for sending */
+	struct list_head control_list;  /* ACK, PING, CONNECTION_CLOSE, etc. */
+	struct list_head stream_list;   /* STREAM frames queued for sending */
+
+	/* Flow Control */
+	u64 last_max_bytes; /* Maximum send bytes peer allowed at last update */
+	u64 max_bytes;      /* Current maximum bytes we can send */
+	u64 bytes;          /* Bytes queued (flow-control offset) */
+
+	/* Use for 0-RTT/1-RTT DATA (re)transmit, as QUIC_SKB_CB(skb)->level is
+	 * always QUIC_CRYPTO_APP. Set this level to QUIC_CRYPTO_EARLY or
+	 * QUIC_CRYPTO_APP when the corresponding crypto is ready for send.
+	 */
+	u8 data_level;
+	u8 pto_count; /* PTO (Probe Timeout) count since the last new ACK */
+
+	u8 token_pending:1; /* NEW_TOKEN sent, awaiting ACK */
+	u8 data_blocked:1;  /* Blocked by flow control (needs MAX_DATA) */
+	u8 force_delay:1;   /* Delay send due to MSG_MORE / Nagle logic */
+	u8 single:1;        /* Transmit only one packet this round */
+
+	/* Transport Parameters (from peer) */
+	u8 disable_compatible_version:1; /* rfc9368#section-3 */
+	/* draft-banks-quic-disable-encryption#section-2.1 */
+	u8 disable_1rtt_encryption:1;
+	u8 grease_quic_bit:1;        /* rfc9287#section-3 */
+	u8 stateless_reset:1;        /* rfc9000#section-18.2 */
+	u8 ack_delay_exponent;       /* rfc9000#section-18.2 */
+	u16 max_datagram_frame_size; /* rfc9221#section-3 */
+	u16 max_udp_payload_size;    /* rfc9000#section-18.2 */
+	u32 max_idle_timeout;        /* rfc9000#section-18.2 */
+	u32 max_ack_delay;           /* rfc9000#section-18.2 */
+	u64 max_data;                /* rfc9000#section-18.2 */
+
+	u32 stream_list_len; /* Combined payload length in stream_list */
+	u32 unacked_bytes;   /* Payload bytes queued or sent but not acked */
+	u32 unsent_bytes;    /* Payload bytes queued but never transmitted */
+	u32 inflight;        /* Bytes from ack-eliciting frames in flight */
+	u32 window;          /* Congestion-controlled send window size */
+	u16 count;           /* ACK-eliciting packets sent in current round */
+
+	/* Kernel consumers: nofity userspace handshake */
+	u8 receive_session_ticket; /* Expect session ticket from userspace */
+	u8 certificate_request;    /* Request certificate from userspace */
+	u32 payload_cipher_type;   /* Preferred cipher type for userspace */
+
+	u32 version; /* Preferred QUIC version */
+	/* Server: perform address validation (Retry) */
+	u8 validate_peer_address:1;
+	/* Disable Nagle-like coalescing for STREAM data */
+	u8 stream_data_nodelay:1;
+	u8 close_pending:1; /* CONNECTION_CLOSE frame pending transmission */
+
+	/* Close Information */
+	u32 close_frame;   /* Frame type in CONNECTION_CLOSE */
+	u32 close_errcode; /* Application or transport close error code */
+	u8  *close_phrase; /* Optional phrase in CONNECTION_CLOSE frame */
+};
+
+void quic_outq_stream_tail(struct sock *sk, struct quic_frame *frame,
+			   bool cork);
+void quic_outq_dgram_tail(struct sock *sk, struct quic_frame *frame, bool cork);
+void quic_outq_ctrl_tail(struct sock *sk, struct quic_frame *frame, bool cork,
+			 gfp_t gfp);
+
+int quic_outq_transmit_frame(struct sock *sk, u8 type, void *data, u8 path,
+			     bool cork, gfp_t gfp);
+int quic_outq_transmit_retire_conn_id(struct sock *sk, u64 prior, u8 path,
+				      bool cork, gfp_t gfp);
+int quic_outq_transmit_new_conn_id(struct sock *sk, u64 prior, u8 path,
+				   bool cork, gfp_t gfp);
+int quic_outq_stream_append(struct sock *sk, struct quic_msginfo *info,
+			    bool pack);
+int quic_outq_probe_path_alt(struct sock *sk, bool cork, gfp_t gfp);
+int quic_outq_transmit(struct sock *sk, gfp_t gfp);
+
+void quic_outq_list_purge(struct sock *sk, struct list_head *head,
+			  struct quic_stream *stream);
+void quic_outq_transmit_close(struct sock *sk, u8 frame, u32 errcode, u8 level);
+void quic_outq_transmit_probe(struct sock *sk, gfp_t gfp);
+void quic_outq_transmit_app_close(struct sock *sk);
+
+void quic_outq_get_param(struct sock *sk, struct quic_transport_param *p);
+void quic_outq_set_param(struct sock *sk, struct quic_transport_param *p);
+void quic_outq_init(struct sock *sk);
+void quic_outq_free(struct sock *sk);
+
+int quic_outq_flow_control(struct sock *sk, struct quic_stream *stream,
+			   u32 bytes, bool sndblock, gfp_t gfp);
+u64 quic_outq_wspace(struct sock *sk, struct quic_stream *stream);
diff --git a/net/quic/packet.c b/net/quic/packet.c
index c8663e3042a8..f7b1495da5c5 100644
--- a/net/quic/packet.c
+++ b/net/quic/packet.c
@@ -699,7 +699,7 @@ static int quic_packet_listen_process(struct sock *sk, struct sk_buff *skb,
 	/* Save original DCID for future token validation or Retry logic. */
 	quic_conn_id_update(&odcid, packet->dcid.data, packet->dcid.len);
 	/* If configured to validate client addresses, handle token logic. */
-	if (packet->validate_peer_address) {
+	if (quic_outq(sk)->validate_peer_address) {
 		if (quic_packet_deferred_schedule(skb))
 			return 0;
 		if (!token.len) {
@@ -935,12 +935,51 @@ int quic_packet_config(struct sock *sk, u8 level, u8 path)
 	return quic_packet_route(sk);
 }
 
+static int quic_packet_xmit(struct sock *sk, struct sk_buff *skb, gfp_t gfp);
+
+void quic_packet_flush_txq(struct sock *sk)
+{
+	struct sk_buff_head *head;
+	struct quic_skb_cb *cb;
+	struct sk_buff *skb;
+
+	head = &sk->sk_write_queue;
+	if (quic_is_closed(sk)) { /* Socket closed: drop all pending skbs. */
+		__skb_queue_purge(head);
+		return;
+	}
+
+	while ((skb = __skb_dequeue(head)) != NULL) {
+		cb = QUIC_SKB_CB(skb);
+		if (quic_packet_config(sk, cb->level, cb->path)) {
+			kfree_skb(skb);
+			continue;
+		}
+		cb->resume = 1; /* Mark this skb as encrypted before sending. */
+		quic_packet_xmit(sk, skb, GFP_ATOMIC);
+	}
+	quic_packet_flush(sk);
+}
+
 static void quic_packet_encrypt_done(struct sk_buff *skb)
 {
-	/* Free it for now, future patches will implement the actual deferred
-	 * transmission logic.
-	 */
-	kfree_skb(skb);
+	struct sock *sk = skb->sk;
+
+	sock_hold(sk);
+	local_bh_disable();
+	bh_lock_sock(sk);
+	__skb_queue_tail(&sk->sk_write_queue, skb);
+	if (sock_owned_by_user(sk)) {
+		if (!test_and_set_bit(QUIC_TXQ_DEFERRED, &sk->sk_tsq_flags))
+			sock_hold(sk);
+		goto out;
+	}
+
+	quic_packet_flush_txq(sk);
+out:
+	bh_unlock_sock(sk);
+	local_bh_enable();
+	sock_put(sk);
 }
 
 /* Coalescing Packets. */
@@ -1067,6 +1106,50 @@ void quic_packet_flush(struct sock *sk)
 	}
 }
 
+/* Append a frame to the tail of the current QUIC packet. */
+int quic_packet_tail(struct sock *sk, struct quic_frame *frame)
+{
+	struct quic_packet *packet = quic_packet(sk);
+
+	/* Reject frame if it doesn't match the packet's encryption level or
+	 * path, or if padding is already in place (no further frames should be
+	 * added).
+	 */
+	if (frame->level != (packet->level % QUIC_CRYPTO_EARLY) ||
+	    frame->path != packet->path || packet->padding || packet->last)
+		return 0;
+
+	/* Check if frame would exceed the current MSS. Both packet->len and
+	 * packet->mss already include the AEAD tag.
+	 */
+	if (packet->len + frame->len + frame->padding > packet->mss) {
+		/* If some data has already been added to packet, bail out. */
+		if (!quic_packet_empty(packet))
+			return 0;
+		/* Otherwise, allow IP fragmentation for this packet unless
+		 * it’s a PING probe.
+		 */
+		if (!quic_frame_ping(frame->type))
+			packet->ipfragok = 1;
+	}
+	if (frame->padding) {
+		packet->padding = frame->padding;
+		packet->len += frame->padding;
+	}
+
+	if (quic_frame_ack_eliciting(frame->type)) {
+		if (quic_frame_path_validating(frame->type))
+			packet->path_validating = 1;
+		packet->frames++;
+	}
+
+	list_move_tail(&frame->list, &packet->frame_list);
+	packet->len += frame->len;
+	if (frame->last)
+		packet->last = 1;
+	return frame->len;
+}
+
 void quic_packet_init(struct sock *sk)
 {
 	struct quic_packet *packet = quic_packet(sk);
diff --git a/net/quic/packet.h b/net/quic/packet.h
index ab323c019ee2..4177917fee50 100644
--- a/net/quic/packet.h
+++ b/net/quic/packet.h
@@ -26,7 +26,6 @@ struct quic_packet {
 	u16 len;       /* QUIC packet length including taglen for sending */
 	u16 mss;       /* MSS including taglen */
 
-	u8 validate_peer_address:1; /* Temporary; will move to quic_outqueue */
 	u8 path_validating:1; /* Packet contains path_validating frames */
 	u8 ack_eliciting:1;   /* Packet contains ack-eliciting frames */
 	u8 ack_immediate:1;   /* Send ACK immediately (skip ack_delay timer) */
@@ -93,10 +92,12 @@ static inline void quic_packet_reset(struct quic_packet *packet)
 }
 
 int quic_packet_process(struct sock *sk, struct sk_buff *skb, gfp_t gfp);
+int quic_packet_tail(struct sock *sk, struct quic_frame *frame);
 u16 quic_packet_overhead(struct sock *sk, u8 level, u8 path);
 int quic_packet_config(struct sock *sk, u8 level, u8 path);
 
 int quic_packet_create_and_xmit(struct sock *sk, gfp_t gfp);
+void quic_packet_flush_txq(struct sock *sk);
 int quic_packet_route(struct sock *sk);
 
 void quic_packet_mss_update(struct sock *sk, u32 mss);
diff --git a/net/quic/socket.c b/net/quic/socket.c
index cb3d00a8ee9a..7174d83dbc96 100644
--- a/net/quic/socket.c
+++ b/net/quic/socket.c
@@ -406,6 +406,7 @@ static int quic_init_sock(struct sock *sk)
 	quic_path_init(quic_paths(sk));
 	quic_cong_init(quic_cong(sk));
 
+	quic_outq_init(sk);
 	quic_timer_init(sk);
 	quic_packet_init(sk);
 
@@ -441,6 +442,7 @@ static void quic_destroy_sock(struct sock *sk)
 	struct quic_pnspace *space;
 	u8 i;
 
+	quic_outq_free(sk);
 	quic_timer_free(sk);
 	quic_packet_free(sk);
 
@@ -612,6 +614,10 @@ static void quic_release_cb(struct sock *sk)
 		quic_timer_pace_handler(sk);
 		__sock_put(sk);
 	}
+	if (flags & QUIC_F_TXQ_DEFERRED) {
+		quic_packet_flush_txq(sk);
+		__sock_put(sk);
+	}
 }
 
 static int quic_disconnect(struct sock *sk, int flags)
diff --git a/net/quic/socket.h b/net/quic/socket.h
index 143d427818f5..8adaffa7df08 100644
--- a/net/quic/socket.h
+++ b/net/quic/socket.h
@@ -24,6 +24,7 @@
 #include "packet.h"
 
 #include "protocol.h"
+#include "outqueue.h"
 #include "timer.h"
 
 extern struct proto quic_prot;
@@ -43,6 +44,7 @@ enum quic_tsq_enum {
 	QUIC_PATH_DEFERRED,
 	QUIC_PMTU_DEFERRED,
 	QUIC_PACE_DEFERRED,
+	QUIC_TXQ_DEFERRED,
 };
 
 enum quic_tsq_flags {
@@ -52,6 +54,7 @@ enum quic_tsq_flags {
 	QUIC_F_PATH_DEFERRED		= BIT(QUIC_PATH_DEFERRED),
 	QUIC_F_PMTU_DEFERRED		= BIT(QUIC_PMTU_DEFERRED),
 	QUIC_F_PACE_DEFERRED		= BIT(QUIC_PACE_DEFERRED),
+	QUIC_F_TXQ_DEFERRED		= BIT(QUIC_TXQ_DEFERRED),
 };
 
 #define QUIC_DEFERRED_ALL (QUIC_F_MTU_REDUCED_DEFERRED |	\
@@ -59,7 +62,8 @@ enum quic_tsq_flags {
 			   QUIC_F_SACK_DEFERRED |		\
 			   QUIC_F_PATH_DEFERRED |		\
 			   QUIC_F_PMTU_DEFERRED |		\
-			   QUIC_F_PACE_DEFERRED)
+			   QUIC_F_PACE_DEFERRED |		\
+			   QUIC_F_TXQ_DEFERRED)
 
 struct quic_request_sock {
 	struct list_head	list;
@@ -94,6 +98,7 @@ struct quic_sock {
 	struct quic_pnspace		*space[QUIC_PNSPACE_MAX];
 	struct quic_crypto		*crypto[QUIC_CRYPTO_MAX];
 
+	struct quic_outqueue		outq;
 	struct quic_packet		packet;
 	struct quic_timer		timers[QUIC_TIMER_MAX];
 };
@@ -173,6 +178,11 @@ static inline struct quic_crypto *quic_crypto(const struct sock *sk, u8 level)
 	return quic_sk(sk)->crypto[level];
 }
 
+static inline struct quic_outqueue *quic_outq(const struct sock *sk)
+{
+	return &quic_sk(sk)->outq;
+}
+
 static inline struct quic_packet *quic_packet(const struct sock *sk)
 {
 	return &quic_sk(sk)->packet;
diff --git a/net/quic/stream.h b/net/quic/stream.h
index 6e17b354e193..791da0cf2223 100644
--- a/net/quic/stream.h
+++ b/net/quic/stream.h
@@ -38,7 +38,7 @@ struct quic_stream {
 		/* Sending-side stream level flow control */
 		u64 last_max_bytes; /* Max send offset advertised by peer */
 		u64 max_bytes;      /* Max offset allowed to send */
-		u64 bytes;          /* Bytes already sent to peer */
+		u64 bytes;          /* Bytes queued (flow-control offset) */
 
 		u32 errcode; /* App error code for RESET_STREAM */
 		u32 frags;   /* STREAM frames sent but not yet acked */
diff --git a/net/quic/timer.c b/net/quic/timer.c
index e40157e790ee..3ac04c5aca2f 100644
--- a/net/quic/timer.c
+++ b/net/quic/timer.c
@@ -51,8 +51,41 @@ static void quic_timer_loss_timeout(struct timer_list *t)
 			   QUIC_LOSS_DEFERRED, quic_timer_loss_handler);
 }
 
+#define QUIC_MAX_ALT_PROBES	3
+
 void quic_timer_path_handler(struct sock *sk)
 {
+	struct quic_path_group *paths = quic_paths(sk);
+	struct quic_probeinfo info = {};
+	gfp_t gfp = GFP_ATOMIC;
+	u64 timeout;
+
+	if (quic_is_closed(sk))
+		return;
+
+	if (quic_path_alt_state(paths, QUIC_PATH_ALT_PROBING)) {
+		/* Increment probe attempts; give up if exceeded max allowed. */
+		if (paths->alt_probes++ < QUIC_MAX_ALT_PROBES) {
+			quic_outq_transmit_frame(sk, QUIC_FRAME_PATH_CHALLENGE,
+						 NULL, 1, false, gfp);
+			timeout = max_t(u32, quic_cong(sk)->pto * 2,
+					QUIC_MIN_PATH_TIMEOUT);
+			goto out;
+		}
+		/* Probing failed; drop the alternate path. */
+		quic_path_unbind(sk, paths, 1);
+	}
+
+	/* Send PING to keep the path alive and help detect NAT rebinding. */
+	if (quic_is_established(sk))
+		info.level = QUIC_CRYPTO_APP;
+	else
+		info.level = paths->validated ? QUIC_CRYPTO_HANDSHAKE :
+						QUIC_CRYPTO_INITIAL;
+	quic_outq_transmit_frame(sk, QUIC_FRAME_PING, &info, 0, false, gfp);
+	timeout = paths->keepalive_interval;
+out:
+	quic_timer_reset(sk, QUIC_TIMER_PATH, timeout);
 }
 
 static void quic_timer_path_timeout(struct timer_list *t)
@@ -63,6 +96,10 @@ static void quic_timer_path_timeout(struct timer_list *t)
 
 void quic_timer_pmtu_handler(struct sock *sk)
 {
+	if (quic_is_closed(sk))
+		return;
+
+	quic_outq_transmit_probe(sk, GFP_ATOMIC);
 }
 
 static void quic_timer_pmtu_timeout(struct timer_list *t)
@@ -73,6 +110,10 @@ static void quic_timer_pmtu_timeout(struct timer_list *t)
 
 void quic_timer_pace_handler(struct sock *sk)
 {
+	if (quic_is_closed(sk))
+		return;
+
+	quic_outq_transmit(sk, GFP_ATOMIC);
 }
 
 static enum hrtimer_restart quic_timer_pace_timeout(struct hrtimer *hr)
-- 
2.47.1

