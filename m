Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797120357;
	b=nuwuPOLLmhHpgGU95Yo6W/a3+E9DIROLtAATJ8dN4n8kDZGQr1b7DFvEDGBnwGUTMthw
	 elfR/DdF+WGPoAu0E0FQiNfcQkGhmg8hFFvIQpyyJUOvkcdjBMiLvetZRgbRoBNVhgP0A
	 cSJZnxY1j5CXH/ZjdRu0PF07gmXuoOAKfVYhbJIJNo/jNwioU3pMNRSxVoU7jZq+7Prkz
	 vjqTC4E+pFGRcLKkx4IY8p6M8Sa9c0QFC1boAQlgaaau3D+mpeFlGHf+Zw9NEmBewVd5M
	 BHZkJh8kRURAn70iKGyv4p9XR6HVNlzof981pHoMXMa27mu4XWNoFI8PCtPZcbjWdQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797120357;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=bNLkcT2vlRKInwfMS3oMvrKI7r4RJPj2h+WSo/hcdVw=;
	b=hnvcaxThADuRKcJ1Abbhjfu7lqwc6ywR/sH/t2pZBd5amioQMSB7JfC/SRG9zg/Qvvse
	 N+Cf5J/Zt0DMANxNqfc4D3Za2e53w3mEVN8RsQPJ6o/+aMUhC4F8Sg8yZIU971RsVndG8
	 4q09bWQtzW3CHf2FgiNpieukdt+VSKqdA5sLs3MSDA77VPaPldAK1XopSPio5gxUKvN/p
	 zs+NsE+lLsqsavWCMY/xfVGaGvU8UCd8OEoEDSZ76keNgdJfoo4rG2P+sR5yB0simaKQm
	 gx1IaCSbXQDqHiMkddUiNe++N2lQ57/0y3bssjU3PY1WdviBdm570plzXMgtfxwJpzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OIAsiLLM;
	arc=none smtp.remote-ip=209.85.222.174
Received: from mail-qk1-f174.google.com (mail-qk1-f174.google.com [209.85.222.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01449606A31D
	for <linux-cifs@vger.kernel.org>; Sun, 13 Dec 2026 00:05:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01449606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OIAsiLLM
Received: by mail-qk1-f174.google.com with SMTP id af79cd13be357-94b067cc4bdso53675585a.0
        for <linux-cifs@vger.kernel.org>; Sat, 12 Dec 2026 16:05:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797120355; x=1797725155; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=bNLkcT2vlRKInwfMS3oMvrKI7r4RJPj2h+WSo/hcdVw=;
        b=OIAsiLLMzgJrMoVl9oP4emQDN9KHIAoZHwLN1E72vktA3/K1s1NR6k2P+yb+oLkl2x
         uNKy85V24AajGisWCGAW6mFakG8yFW5Qi0sPEuqoFZwnakLD+dIT2F1oCtrWyHdapkLC
         rgvRDs6M5MOKjnlj9SUYip/zbynQQyDz0lZ8LgZNdWvkUFIaQosxaLKVwIYi4G0Lw0CT
         eyhvg665TzUFuPuic5PKxGvfDN3En566uHdU5gPXBp05zCeFLUgZ8sQ4Dw7o7vsKHkwh
         DDmizf6GqHzG8W4DPQ4ZUiHmJTdataJMin7XKZgzn7iFSkgnfibDuyvbfBEtx5ow+d0W
         dx/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797120355; x=1797725155;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bNLkcT2vlRKInwfMS3oMvrKI7r4RJPj2h+WSo/hcdVw=;
        b=o3Iur04uUC1/+NY3hou+7Y/u8eAT4P+lO0MZ2D40x+1XeQMgIMbzSEcMCn32bzfYvh
         sUvza7sLtAoHqxNp+Gn4EfIWLNQ9EXhb66vd9fbysLz4sgsYnnL6BlQn4UQELn1eVdF9
         x5vjUsOvo2dxTeG71Zh+roqN8PqVCxp0uVYlcOjyf232x9OUkIJuQ3MUl0nCxDJW4rAd
         WJZXS9gKhmJ3r2V87FEGx+t0I3o1XRMPY+vlo8fXjyBwMdJOg4Bii2IWTgeT5fpejNqr
         Ckq4ajpZvhR1o0TDUyBKctxaBmR3FoXNeXmmlHl3YBMMJ45+PqABkzWHRgEAwi4+rQ8m
         S3oQ==
X-Forwarded-Encrypted: i=1; AL+hErHcPGrsmGtdVm0Sl22Xu/Hq9Mjnj3vZobtAtirG0W/KA0yMyuvkvrZfHjBS6vgZ8/+3EMjoihHkwpnG@vger.kernel.org
X-Gm-Message-State: APuU4Z/J98K426PK+NyRw+dJIrMB6rgApVhWGGQ7Z3Bfo+pmTakc4mQJ
	YEFi7UYeyRdS6yYo4uYm+NiF4CkyehpT/pWjOeAw+SQVVXKuL13lPR92
X-Gm-Gg: AZFdTZeh4Q2yTSA//My97kYlqTiK9hysH62VhxWBHwffbzYKgjYYpA2/yYs+r3wJlOb
	2BRTpwdK/zW/xizQpSgx3yODKslSGlt8EFbQRTmeDSqv4Mbvx5VIcUmOX+OuOIeA4yu5zn1KqWv
	+iNCieLOqacOBgJkd7NFCZJSDpU9bI81U5I5P9LkTqjLeStOXbG1+OlhRrcSDwjrNakCZm6g2Kp
	8EeVd3nkEUx3C7/RhSYEd/urixYyaESSk9KQQFPTcLAw0SbJsuPtvrIXOue/ZJSjgGkHxx4RZbQ
	AqKbHykQOqbHI28fru9z8Ltkr9dYrGTisCGE39Cpw+UDP2S1Z+xBiV3RJPBzYA4tXQYJQ0Hff8h
	AsotV4Vjo8zRVUbKdxUX5ffSJgsJmkFE61Zav5/yRCcwz3PdcI9kljbSjiXWdurzlMF67D4VMN+
	4z1Afy/4VC9YIb9mFAWAkLeROaJrSpxTMKuTuo/6fvfB8rtvgxgq3PjOFaoKKtjdIy7V/4x5+2Y
	daCJ/BDFHiBNc2EkqetAaMsY4cxF/R6h81ylcoLGHBoCKCjH0OsomsDRb/s4qWbmmbCh7RlQeM2
	1EfS+2FTv7bm0z3a1FmHfp8DngVzFGl9TrLPNLN4hXTOmk6ePVNSLaTp4RpJ+UXTLHQijANoa8r
	AcGRwDQLWQD6wksBotNy1StNJ9Ur+wV3wzm/3ghfb/jFco7BvKCSnC6JmKiB98pP9K3Vvr0c=
X-Received: by 2002:a05:620a:46a3:b0:93c:664e:e212 with SMTP id af79cd13be357-94afdec8c35mr505159285a.32.1797120354498;
        Sat, 12 Dec 2026 16:05:54 -0800 (PST)
Received: from wsfd-netdev58.anl.eng.rdu2.dc.redhat.com ([66.187.232.140])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94c27323300sm19211685a.23.2026.12.12.16.05.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 16:05:53 -0800 (PST)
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
Subject: [PATCH net-next 08/15] quic: implement packet processing functions
Date: Sat, 12 Dec 2026 19:03:53 -0500
Message-ID: <2f69afb5c539cbc27c04bbe76a11cb09af674901.1797120240.git.lucien.xin@gmail.com>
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

This patch implements key packet processing functions that handle
different stages of a QUIC connection.

During the handshake phase, long header packets are processed by a
dedicated function that performs packet decryption, handles version
negotiation and Retry packets, and buffers early or application data
that arrives before cryptographic context is ready. This function also
processes frames contained in the packets, updates acknowledgment
tracking, and manages timers related to selective acknowledgments.

After the handshake, short header packets are processed by another
function that decrypts the packets, deals with stateless resets, and
processes frames. It also tracks packet acknowledgments, detects
connection migrations, manages stream limits, and controls
acknowledgment timers or triggers immediate acknowledgments when
required.

Data extracted during these processing steps is forwarded to the inqueue
subsystem via Frame APIs, enabling reassembly and delivery to the socket
layer.

Data path: UDP tunnel -> [packet] -> frame -> inqueue -> socket

It adds quic_outq_transmit_reset_stream() in outqueue.c to send
RESET_STREAM frames and clean up lists when processing STOP_SENDING
frames. It also adds a serv_scid field to struct quic_path_group to
indicate whether the DCID was adopted from the server's SCID.

It also adds an 'srtt' parameter to quic_crypto_verify_token() to
calculate the Retry token timeout using the listen socket's
initial_srtt, which is passed from quic_packet_listen_process().

Signed-off-by: Xin Long <lucien.xin@gmail.com>
Signed-off-by: Pengtao He <hepengtao@xiaomi.com>
Signed-off-by: Tyler Fanelli <tfanelli@redhat.com>
Signed-off-by: Ömer Mete Kaya <omermetekaya0@gmail.com>
Signed-off-by: Shardul Bankar <shardul.b@mpiricsoftware.com>
Signed-off-by: Marc Blanchet <marc.blanchet@viagenie.ca>
---
Sashiko:
  - Ignore the concern about integer underflow in
    quic_packet_version_process() and quic_packet_retry_process(). skb->len
    >= hlen is already validated by quic_packet_get_long_header() before
    quic_packet_version_process() or quic_packet_retry_process() is called
    from quic_packet_handshake_header_process(), so skb->len - hlen cannot
    underflow.

  - Ignore the concern about cb->errcode containing uninitialized data in
    quic_packet_handshake_process(). The skb->cb control block is
    explicitly zeroed in quic_udp_rcv() before the skb enters the QUIC
    stack, so cb->errcode is initialized and cannot falsely trigger the
    error path.

  - Ignore the concern about skb_set_owner_sk_safe() returning false when
    the packet is re-entered after asynchronous decryption.
    skb_set_owner_sk_safe() does not fail when skb->sk is already set or
    skb->sk differs from the passed sk, so the second pass will not trigger
    a spurious WARN_ON_ONCE().

  - Ignore the concern about modifying a shared skb in
    quic_crypto_decrypt(). quic_crypto_header_protect() calls
    skb_cow_data() before modifying the skb, which ensures the skb data is
    writable and safely handles cloned or shared skb data.

  - Ignore the concern about skb_pull() potentially triggering BUG_ON()
    when processing fragmented or paged UDP payloads. The skb is always
    linearized in quic_packet_rcv() before entering the QUIC stack, so
    skb_pull() operates on a fully linear skb and cannot encounter this
    condition.

  - Ignore the concern about cb->length underflow in
    quic_packet_app_process(). The check skb->len < QUIC_HLEN +
    QUIC_CONN_ID_DEF_LEN is already performed in quic_packet_get_sock()
    and quic_packet_handshake_process() before quic_packet_app_process()
    is called, ensuring skb->len is large enough for cb->number_offset.

  - Ignore the concern about a deferred QUIC timer incorrectly closing a
    healthy connection when inq->sack_flag is QUIC_SACK_FLAG_NONE.
    inq->sack_flag can only be cleared to QUIC_SACK_FLAG_NONE by the timer
    handler itself, not after bundling or transmitting an ACK or backlog
    processing, so releasing the socket lock cannot create this state as a
    result of normal data transmission.

  - Ignore the concern about cb->length - cb->number_len underflow in
    quic_packet_app_process(). On the normal encrypted RX path (enc ==
    false), quic_crypto_header_protect() is called beforehand and checks
    that cb->length >= QUIC_PN_MAX_LEN + QUIC_SAMPLE_LEN, which guarantees
    sufficient length for the packet number and header-protection sample.
    When disable_1rtt_encryption is negotiated (taglen == 0), the packet
    number is parsed by quic_get_int() in quic_crypto_get_number(),
    which checks that the remaining length is at least cb->number_len +
    taglen. Therefore, in both cases, cb->length >= cb->number_len + taglen
    is guaranteed before the subtraction, so it cannot underflow.

  - Ignore the concern about cb->number being overwritten when the packet
    is re-injected after asynchronous decryption. cb->number is
    intentionally set to space->max_pn_seen before calling
    quic_crypto_decrypt(), and quic_crypto_decrypt() calls
    quic_crypto_get_number() to reconstruct the packet number using this
    value. Therefore, the packet number is correctly recovered again during
    re-entry.

  - Ignore the concern about the minimum Initial packet size check
    happening too late in quic_packet_handshake_process(). The cb->errcode
    is set to QUIC_TRANSPORT_ERROR_PROTOCOL_VIOLATION, which causes the
    connection to be closed. Also, this check is only performed for packets
    containing an ACK-eliciting frame, so we must process the frames first
    before performing the check.

  - Ignore the concern about the anti-amplification check being bypassed
    during connection migration. For connection migration, we do not send
    data on a new unvalidated path until it has been validated through the
    PATH_CHALLENGE/PATH_RESPONSE exchange. Therefore, an unvalidated
    alternate path cannot be used for unconstrained data transmission.

  - Ignore the concern about suppressing the immediate ACK for client
    Initial packets in quic_packet_handshake_process(). The client sends
    the complete ClientHello, including all fragments, before waiting for a
    response, so the server does not need to immediately ACK each Initial
    packet. Instead, the server can bundle the ACK with the next handshake
    message, avoiding an extra packet. If an Initial packet is lost, the
    client's PTO and retransmission handle the loss.

  - Ignore the concern about handling connection migration when no
    alternative connection ID is available. If the first connection ID is
    active, there must be an alternative connection ID available. If no
    alternative connection ID is available, we must add one before
    processing packets arriving on the new path; until then, packets from
    the new path are intentionally discarded. Therefore, returning -EAGAIN
    in this case is expected and does not break connection migration.

  - Ignore the concern about processing deferred packets directly in
    quic_release_cb(). There's no issue with doing frame parsing and state
    machine updates in softirq context. The standard socket backlog is
    already used when socket lock is taken during normal packet arrival;
    the deferred RX queue is specifically for packets pending asynchronous
    crypto processing and is handled separately. Therefore, processing
    these packets synchronously in quic_release_cb() is intentional and
    does not introduce a soft lockup issue.

  - Ignore the concern about quic_packet_decrypt_done() running in hardirq
    context and deadlocking on bh_lock_sock(). The asynchronous crypto
    completion is handled in softirq/process context rather than hardware
    interrupt context, so bh_lock_sock() is safe here.

  - Ignore the concern about packets queued in backlog_list never being
    processed in quic_packet_backlog_tail(). The backlog is intentionally
    processed when the corresponding cryptographic key is installed via
    setsockopt() in a later patch. Therefore, these packets are not
    orphaned; they are held until the key becomes available and then
    processed.

  - Ignore the concern about non-ack-eliciting packets not resetting
    QUIC_TIMER_SACK during the handshake. QUIC_TIMER_SACK is intentionally
    reset only when an ACK-eliciting packet is received, while
    non-ack-eliciting packets such as ACK or PADDING do not keep the
    connection alive. Therefore, allowing the existing timer to expire in
    this case does not cause a spurious timeout.

  - Ignore the concern about asynchronous decrypt completions causing
    unbounded receive queueing in quic_packet_decrypt_done(). If the socket
    is locked by the user, QUIC_RXQ_DEFERRED is set in sk->sk_tsq_flags,
    and quic_packet_flush_rxq() is called when the socket is unlocked to
    process the deferred packets.

  - Ignore the concern about leaking the skb when
    quic_packet_deferred_schedule() returns a negative error code. The
    function frees the skb on that path, so no additional cleanup is needed
    in quic_packet_process_error() or its callers.

  - Ignore the concern about leaking the skb when
    quic_packet_deferred_schedule() returns a value less than or equal to
    zero. When err == -EKEYREVOKED, cb->backlog must be 0, so
    quic_packet_deferred_schedule() either enqueues the skb or frees it.
    Therefore, the skb is handled regardless of the return value.

  - Ignore the concern about an off-path attacker permanently corrupting
    the connection state in quic_packet_handshake_header_process(). Even if
    a spoofed Initial packet causes the crypto keys to be updated for a
    different compatible version, a subsequent packet using the correct
    version triggers another key update, restoring the correct keys so that
    legitimate packets can be decrypted normally.  Asynchronous crypto
    operations are also handled by the existing pending-operation checks.

  - Ignore the concern about the missing QUIC Fixed Bit check for long
    header packets. The check is intentionally relaxed because it is
    difficult to determine whether the peer has processed the transport
    parameter and supports grease_quic_bit, so long-header packets are not
    rejected based on the Fixed Bit.

  - Ignore the concern about cb->level and frame.level defaulting to the
    Initial encryption level in quic_packet_app_process(). QUIC_CRYPTO_APP
    is defined as 0, while QUIC_CRYPTO_INITIAL is 1, so the
    zero-initialized fields correctly select the 1-RTT encryption level.

  - Ignore the concern about bypassing the minimum UDP payload size check
    before processing the frames in quic_packet_handshake_process(). The
    implementation determines whether a packet is ACK-eliciting while
    processing its frames, rather than pre-traversing them. Therefore, the
    1200-byte check is performed afterward, and a violation results in the
    connection being closed.

  - Ignore the concern about using GFP_KERNEL in these functions. Both
    quic_packet_retry_process() and quic_packet_version_process() are
    called after quic_packet_deferred_schedule() queues the packet for
    deferred work, so they execute in process context where GFP_KERNEL is
    safe.

  - Ignore the concern about the RETIRE_CONNECTION_ID frame remaining
    unsent when quic_packet_path_alt_detect() returns -EAGAIN. In
    quic_packet_path_alt_detect(), quic_outq_transmit_frame() is called
    with cork == false, so the frame is transmitted immediately before the
    function returns -EAGAIN. Therefore, the error path does not leave the
    retirement frame queued for a later timer-based flush.

  - Ignore the concern about incrementing ECN counts multiple times for a
    coalesced UDP datagram. Each coalesced packet is processed in its own
    packet number space, so each space's ECN count is incremented only
    once. The 1-RTT packet is handled separately by
    quic_packet_app_process(), which updates the application packet number
    space. Therefore, the standard coalescing case does not inflate ECN
    counts or cause ECN validation failures.

  - Ignore the concern about packet number reconstruction changing during
    asynchronous decryption. The PN decode window is wide, requiring
    space->max_pn_seen to advance by thousands of packets during a single
    async operation to risk incorrect reconstruction. Even then, the wrong
    PN produces an incorrect AEAD nonce, causing decryption to fail and the
    packet to be dropped rather than incorrectly acknowledged. The peer can
    simply retransmit.

  - Ignore the concern about unauthenticated trailing bytes inflating
    anti-amplification credit. The loop advances past each processed
    packet, so only the remaining bytes are credited, without
    double-counting.  These bytes were also genuinely received from the
    peer, meaning the server's total response remains bounded by the 3x
    amplification limit. The attacker gains no amplification advantage over
    sending the same amount of data in separate datagrams.

  - Ignore the concern about restarting the idle timer for
    non-ACK-eliciting packets. RFC 9000 Section 10.1 does not prohibit
    restarting the timer for such packets, so the implementation is
    compliant.
---
 net/quic/crypto.c   |   18 +-
 net/quic/crypto.h   |    3 +-
 net/quic/family.c   |   16 +
 net/quic/family.h   |    1 +
 net/quic/frame.c    |    8 +-
 net/quic/outqueue.c |   22 +
 net/quic/outqueue.h |    3 +
 net/quic/packet.c   | 1093 ++++++++++++++++++++++++++++++++++++++++++-
 net/quic/packet.h   |    1 +
 net/quic/path.h     |    1 +
 net/quic/socket.c   |    4 +
 net/quic/socket.h   |    5 +-
 net/quic/timer.c    |   28 ++
 13 files changed, 1184 insertions(+), 19 deletions(-)

diff --git a/net/quic/crypto.c b/net/quic/crypto.c
index ccb1050921c3..b78e26978e16 100644
--- a/net/quic/crypto.c
+++ b/net/quic/crypto.c
@@ -1232,7 +1232,9 @@ int quic_crypto_generate_token(struct quic_crypto *crypto, void *addr,
 /* Validate a Retry or address validation token.
  *
  * Decrypts and authenticates the token, checks the client address and validates
- * the timestamp against the timeout selected by the token flag. For a Retry
+ * the timestamp against the timeout selected by the token flag. A Retry token's
+ * timeout scales with @srtt, the initial RTT of the listening socket, but never
+ * drops below a floor of QUIC_TOKEN_TIMEOUT_RETRY (3 seconds). For a Retry
  * token, extracts the original destination connection ID.
  *
  * Token: [flag(1) | counter(8) | encrypted(ts | addr | conn_id) | tag(16)]
@@ -1241,10 +1243,9 @@ int quic_crypto_generate_token(struct quic_crypto *crypto, void *addr,
  */
 int quic_crypto_verify_token(struct quic_crypto *crypto, void *addr,
 			     u32 addrlen, struct quic_conn_id *conn_id,
-			     u8 *token, u32 len)
+			     u8 *token, u32 len, u32 srtt)
 {
-	s64 timeout = QUIC_TOKEN_TIMEOUT_RETRY;
-	u64 t, ts = quic_ktime_get_us();
+	u64 t, ts = quic_ktime_get_us(), timeout;
 	u8 *token_buf, *p, flag;
 	u32 tslen = sizeof(ts);
 	int err;
@@ -1269,6 +1270,15 @@ int quic_crypto_verify_token(struct quic_crypto *crypto, void *addr,
 	p += sizeof(u64);
 	len -= sizeof(u64);
 
+	/* The client returns a Retry token one RTT after it was sent, and
+	 * again each time it retransmits its Initial packet. Scale the
+	 * lifetime of the token with the initial RTT, which is set to match
+	 * the RTT of the path: the timeout is QUIC_TOKEN_RETRY_RTTS times
+	 * @srtt, floored at QUIC_TOKEN_TIMEOUT_RETRY (3 seconds, roughly
+	 * QUIC_TOKEN_RETRY_RTTS times the default initial RTT of 333 ms).
+	 */
+	timeout = max_t(u64, (u64)srtt * QUIC_TOKEN_RETRY_RTTS,
+			QUIC_TOKEN_TIMEOUT_RETRY);
 	if (flag == QUIC_TOKEN_FLAG_REGULAR)
 		timeout = QUIC_TOKEN_TIMEOUT_REGULAR;
 
diff --git a/net/quic/crypto.h b/net/quic/crypto.h
index 6f7b9b1fb820..2609446fe049 100644
--- a/net/quic/crypto.h
+++ b/net/quic/crypto.h
@@ -16,6 +16,7 @@
 #define QUIC_TOKEN_FLAG_REGULAR		0
 #define QUIC_TOKEN_FLAG_RETRY		1
 #define QUIC_TOKEN_TIMEOUT_RETRY	3000000
+#define QUIC_TOKEN_RETRY_RTTS		9 /* Retry timeout in initial RTTs */
 #define QUIC_TOKEN_TIMEOUT_REGULAR	600000000
 
 struct quic_cipher {
@@ -109,6 +110,6 @@ int quic_crypto_get_retry_tag(struct quic_crypto *crypto, struct sk_buff *skb,
 			      struct quic_conn_id *odcid, u32 version, u8 *tag);
 int quic_crypto_verify_token(struct quic_crypto *crypto, void *addr,
 			     u32 addrlen, struct quic_conn_id *conn_id,
-			     u8 *token, u32 len);
+			     u8 *token, u32 len, u32 srtt);
 
 void quic_crypto_free(struct quic_crypto *crypto);
diff --git a/net/quic/family.c b/net/quic/family.c
index ddd4e4e18dc4..61fc730d2a41 100644
--- a/net/quic/family.c
+++ b/net/quic/family.c
@@ -256,6 +256,16 @@ static int quic_v6_get_mtu_info(struct sk_buff *skb, u32 *info)
 	return -EINVAL;
 }
 
+static u8 quic_v4_get_msg_ecn(struct sk_buff *skb)
+{
+	return (ip_hdr(skb)->tos & INET_ECN_MASK);
+}
+
+static u8 quic_v6_get_msg_ecn(struct sk_buff *skb)
+{
+	return (ipv6_get_dsfield(ipv6_hdr(skb)) & INET_ECN_MASK);
+}
+
 static bool quic_v4_cmp_sk_addr(struct sock *sk, union quic_addr *a,
 				union quic_addr *addr)
 {
@@ -418,6 +428,12 @@ int quic_get_mtu_info(struct sk_buff *skb, u32 *info)
 				    quic_v6_get_mtu_info(skb, info);
 }
 
+u8 quic_get_msg_ecn(struct sk_buff *skb)
+{
+	return quic_skb_ipv4(skb) ? quic_v4_get_msg_ecn(skb) :
+				    quic_v6_get_msg_ecn(skb);
+}
+
 bool quic_cmp_sk_addr(struct sock *sk, union quic_addr *a,
 		      union quic_addr *addr)
 {
diff --git a/net/quic/family.h b/net/quic/family.h
index e337899bb6e5..218edf226a64 100644
--- a/net/quic/family.h
+++ b/net/quic/family.h
@@ -32,6 +32,7 @@ void quic_udp_conf_init(struct sock *sk, struct udp_port_cfg *conf,
 void quic_get_msg_addrs(struct sk_buff *skb, union quic_addr *da,
 			union quic_addr *sa);
 int quic_get_mtu_info(struct sk_buff *skb, u32 *info);
+u8 quic_get_msg_ecn(struct sk_buff *skb);
 
 bool quic_cmp_sk_addr(struct sock *sk, union quic_addr *a,
 		      union quic_addr *addr);
diff --git a/net/quic/frame.c b/net/quic/frame.c
index 5fcd497daaad..aa10c860a39f 100644
--- a/net/quic/frame.c
+++ b/net/quic/frame.c
@@ -1786,8 +1786,7 @@ static int quic_frame_stop_sending_process(struct sock *sk,
 	 */
 	info.stream_id = (s64)stream_id;
 	info.errcode = errcode;
-	err = quic_outq_transmit_frame(sk, QUIC_FRAME_RESET_STREAM, &info, 0,
-				       true, gfp);
+	err = quic_outq_transmit_reset_stream(sk, stream, &info, true, gfp);
 	if (err)
 		return err;
 
@@ -1799,7 +1798,6 @@ static int quic_frame_stop_sending_process(struct sock *sk,
 	quic_inq_event_recv(sk, QUIC_EVENT_STREAM_UPDATE, &update,
 			    sizeof(update), gfp);
 
-	stream->send.state = update.state;
 	sk->sk_write_space(sk);
 out:
 	return (int)(frame->len - len);
@@ -2414,7 +2412,6 @@ static void quic_frame_reset_stream_ack(struct sock *sk,
 {
 	struct quic_stream_table *streams = quic_streams(sk);
 	struct quic_stream *stream = frame->stream;
-	struct quic_outqueue *outq = quic_outq(sk);
 	struct quic_stream_update update = {};
 
 	/* Notify that stream has been reset. */
@@ -2433,9 +2430,6 @@ static void quic_frame_reset_stream_ack(struct sock *sk,
 	 */
 	stream->send.state = update.state;
 	/* Release the send stream. */
-	quic_outq_list_purge(sk, &outq->transmitted_list, stream);
-	quic_outq_list_purge(sk, &outq->control_list, stream);
-	quic_outq_list_purge(sk, &outq->stream_list, stream);
 	quic_stream_put(streams, stream, quic_is_serv(sk), true);
 	/* Wake up processes blocked while attempting to open a stream. */
 	sk->sk_write_space(sk);
diff --git a/net/quic/outqueue.c b/net/quic/outqueue.c
index 176c8b86ecc2..9030d49a1331 100644
--- a/net/quic/outqueue.c
+++ b/net/quic/outqueue.c
@@ -1448,6 +1448,28 @@ int quic_outq_transmit_frame(struct sock *sk, u8 type, void *data, u8 path,
 	return 0;
 }
 
+/* Send RESET_STREAM and purge the stream's frames: rfc9000#section-3.3 forbids
+ * sending STREAM or STREAM_DATA_BLOCKED frames in the "Reset Sent" state.
+ */
+int quic_outq_transmit_reset_stream(struct sock *sk, struct quic_stream *stream,
+				    struct quic_errinfo *info, bool cork,
+				    gfp_t gfp)
+{
+	struct quic_outqueue *outq = quic_outq(sk);
+	struct quic_frame *frame;
+
+	frame = quic_frame_create(sk, QUIC_FRAME_RESET_STREAM, info, gfp);
+	if (IS_ERR(frame))
+		return PTR_ERR(frame);
+
+	stream->send.state = QUIC_STREAM_SEND_STATE_RESET_SENT;
+	quic_outq_list_purge(sk, &outq->transmitted_list, stream);
+	quic_outq_list_purge(sk, &outq->control_list, stream);
+	quic_outq_list_purge(sk, &outq->stream_list, stream);
+	quic_outq_ctrl_tail(sk, frame, cork, gfp);
+	return 0;
+}
+
 /* Send NEW_CONNECTION_ID frames.
  *
  * This function sends multiple NEW_CONNECTION_ID frames for any connection IDs
diff --git a/net/quic/outqueue.h b/net/quic/outqueue.h
index a0c646dc61aa..920d137abd29 100644
--- a/net/quic/outqueue.h
+++ b/net/quic/outqueue.h
@@ -85,6 +85,9 @@ void quic_outq_update_path(struct sock *sk);
 
 int quic_outq_transmit_frame(struct sock *sk, u8 type, void *data, u8 path,
 			     bool cork, gfp_t gfp);
+int quic_outq_transmit_reset_stream(struct sock *sk, struct quic_stream *stream,
+				    struct quic_errinfo *info, bool cork,
+				    gfp_t gfp);
 int quic_outq_transmit_retire_conn_id(struct sock *sk, u64 prior, u8 path,
 				      bool cork, gfp_t gfp);
 int quic_outq_transmit_new_conn_id(struct sock *sk, u64 prior, u8 path,
diff --git a/net/quic/packet.c b/net/quic/packet.c
index b9a553fa0af7..6102dddbaeca 100644
--- a/net/quic/packet.c
+++ b/net/quic/packet.c
@@ -10,6 +10,8 @@
  *    Xin Long <lucien.xin@gmail.com>
  */
 
+#include <crypto/utils.h>
+
 #include "socket.h"
 
 #define QUIC_HLEN		1
@@ -121,6 +123,33 @@ static int quic_packet_get_long_header(struct quic_conn_id *dcid,
 	return quic_packet_get_connid(scid, pp, plen);
 }
 
+/* Change the QUIC version for the connection.
+ *
+ * Frees existing initial crypto keys and installs new initial keys compatible
+ * with the new version.
+ */
+static int quic_packet_version_change(struct sock *sk,
+				      struct quic_conn_id *dcid, u32 version)
+{
+	struct quic_crypto *crypto = quic_crypto(sk, QUIC_CRYPTO_INITIAL);
+	int err;
+
+	/* Cannot re-install key while async crypto is in progress. */
+	if (unlikely(atomic_read(&crypto->async_pending[0])))
+		return -EBUSY;
+
+	if (!crypto->recv_ready)
+		return -EINVAL;
+
+	err = quic_crypto_initial_keys_install(crypto, dcid, version,
+					       quic_is_serv(sk));
+	if (err)
+		return err;
+
+	quic_packet(sk)->version = version;
+	return 0;
+}
+
 /* Extracts a QUIC token from a buffer in the Client Initial packet. */
 static int quic_packet_get_token(struct quic_data *token, u8 **pp, u32 *plen)
 {
@@ -404,6 +433,30 @@ static int quic_packet_get_alpn(struct sk_buff *skb, struct quic_data *alpn)
 	return 0;
 }
 
+static bool quic_packet_addrs_valid(struct sock *sk, struct sk_buff *skb,
+				    bool strict)
+{
+	struct quic_packet *packet = quic_packet(sk);
+	struct quic_path_group *paths;
+	union quic_addr *sa, *da;
+
+	quic_get_msg_addrs(skb, &packet->daddr, &packet->saddr);
+
+	if (QUIC_SKB_CB(skb)->seqno == -1) /* Found by addrs; skip checks. */
+		return true;
+
+	if (!strict)
+		return quic_skb_ipv4(skb) ? !ipv6_only_sock(sk) :
+					    !quic_pf_ipv4(sk);
+
+	paths = quic_paths(sk);
+	sa = &packet->saddr;
+	da = &packet->daddr;
+
+	return quic_cmp_sk_addr(sk, quic_path_saddr(paths, 0), da) &&
+	       quic_cmp_sk_addr(sk, quic_path_daddr(paths, 0), sa);
+}
+
 /* Determine the QUIC socket associated with an incoming packet. */
 static struct sock *quic_packet_get_sock(struct sk_buff *skb, struct sock *usk)
 {
@@ -1002,8 +1055,9 @@ static int quic_packet_listen_process(struct sock *sk, struct sk_buff *skb,
 		/* Verify Token. */
 		crypto = quic_crypto(sk, QUIC_CRYPTO_INITIAL);
 		err = quic_crypto_verify_token(crypto, &packet->saddr,
-					       sizeof(packet->saddr),
-					       &odcid, token.data, token.len);
+					       sizeof(packet->saddr), &odcid,
+					       token.data, token.len,
+					       quic_cong(sk)->initial_srtt);
 		if (err) {
 			if (!retry) {
 				err = quic_packet_retry_create_and_xmit(sk);
@@ -1067,18 +1121,1045 @@ static void quic_packet_local_close(struct sock *sk, u32 errcode, gfp_t gfp)
 	quic_set_state(sk, QUIC_SS_CLOSED);
 }
 
+static int quic_packet_stateless_reset_process(struct sock *sk,
+					       struct sk_buff *skb, gfp_t gfp)
+{
+	struct quic_conn_id_set *id_set = quic_dest(sk);
+	u8 *token;
+
+	if (skb->len < QUIC_STATELESS_RESET_MIN_LEN)
+		return -EINVAL;
+
+	/* rfc9000#section-10.3.1:
+	 *
+	 * An endpoint detects a potential Stateless Reset using the trailing
+	 * 16 bytes of the UDP datagram. An endpoint remembers all stateless
+	 * reset tokens associated with the connection IDs and remote addresses
+	 * for datagrams it has recently sent. This includes Stateless Reset
+	 * Token field values from NEW_CONNECTION_ID frames and the server's
+	 * transport parameters but excludes stateless reset tokens associated
+	 * with connection IDs that are either unused or retired. The endpoint
+	 * identifies a received datagram as a Stateless Reset by comparing the
+	 * last 16 bytes of the datagram with all stateless reset tokens
+	 * associated with the remote address on which the datagram was
+	 * received.
+	 */
+	token = skb->data + skb->len - QUIC_CONN_ID_TOKEN_LEN;
+	if (!quic_conn_id_token_exists(id_set, token))
+		return -EINVAL;
+
+	/* rfc9000#section-10.3:
+	 *
+	 * To support this process, an endpoint issues a stateless reset token,
+	 * which is a 16-byte value that is hard to guess. If the peer
+	 * subsequently receives a Stateless Reset, which is a UDP datagram
+	 * that ends in that stateless reset token, the peer will immediately
+	 * end the connection.
+	 */
+	quic_packet_local_close(sk, QUIC_TRANSPORT_ERROR_CRYPTO, gfp);
+	consume_skb(skb);
+	pr_debug("%s: peer reset\n", __func__);
+	return 0;
+}
+
+static int quic_packet_retry_process(struct sock *sk, struct sk_buff *skb)
+{
+	struct quic_crypto *crypto = quic_crypto(sk, QUIC_CRYPTO_INITIAL);
+	struct quic_path_group *paths = quic_paths(sk);
+	struct quic_packet *packet = quic_packet(sk);
+	struct quic_conn_id *active;
+	u8 *p, tag[QUIC_TAG_LEN];
+	u32 hlen, len, version;
+	gfp_t gfp = GFP_KERNEL;
+	int err;
+
+	/* rfc9000#section-17.2.5.1:
+	 *
+	 * A client MUST discard a Retry packet that contains a Source
+	 * Connection ID field that is identical to the Destination Connection
+	 * ID field of its Initial packet.
+	 */
+	active = quic_conn_id_active(quic_dest(sk));
+	if (active->len == packet->scid.len &&
+	    !memcmp(active->data, packet->scid.data, active->len)) {
+		err = -EINVAL;
+		goto err;
+	}
+	/* rfc9000#section-17.2.5.2:
+	 *
+	 * A client MUST accept and process at most one Retry packet for each
+	 * connection attempt. After the client has received and processed an
+	 * Initial or Retry packet from the server, it MUST discard any
+	 * subsequent Retry packets that it receives.
+	 */
+	if (paths->ampl_rcvlen || paths->retry) {
+		err = -EINVAL;
+		goto err;
+	}
+
+	hlen = QUIC_LONG_HLEN(&packet->dcid, &packet->scid);
+	len = skb->len - hlen;
+	if (len < QUIC_TAG_LEN ||
+	    len - QUIC_TAG_LEN > QUIC_TOKEN_MAX_LEN) {
+		err = -EINVAL;
+		goto err;
+	}
+	p = skb->data + hlen;
+	version = packet->version;
+	/* rfc9000#section-17.2.5.2:
+	 *
+	 * Clients MUST discard Retry packets that have a Retry Integrity Tag
+	 * that cannot be validated.
+	 */
+	err = quic_crypto_get_retry_tag(crypto, skb, &paths->orig_dcid, version,
+					tag);
+	if (err)
+		goto err;
+	if (crypto_memneq(tag, p + len - QUIC_TAG_LEN, QUIC_TAG_LEN)) {
+		err = -EINVAL;
+		goto err;
+	}
+	/* Save the Retry token into quic_token(). */
+	err = quic_data_dup(quic_token(sk), p, len - QUIC_TAG_LEN, gfp);
+	if (err)
+		goto err;
+	/* Update crypto keys with new DCID (like version negotiation). */
+	err = quic_packet_version_change(sk, &packet->scid, version);
+	if (err)
+		goto err;
+	/* rfc9000#section-17.2.5.2:
+	 *
+	 * A client sets the Destination Connection ID field of this Initial
+	 * packet to the value from the Source Connection ID field in the Retry
+	 * packet.
+	 */
+	quic_conn_id_update(active, packet->scid.data, packet->scid.len);
+	/* rfc9000#section-7.3:
+	 *
+	 * If it sends a Retry packet, a server also includes the Source
+	 * Connection ID field from the Retry packet in the
+	 * retry_source_connection_id transport parameter.
+	 *
+	 * (Save conn ID for authenticating this transport parameter later).
+	 */
+	paths->retry = 1;
+	paths->retry_dcid = *active;
+	/* rfc9000#section-17.2.5.2:
+	 *
+	 * The client responds to a Retry packet with an Initial packet that
+	 * includes the provided Retry token to continue connection
+	 * establishment.
+	 *
+	 * (Retransmit CRYPTO in Initial packet, save token in quic_token()).
+	 */
+	quic_outq_retransmit_all(sk, QUIC_CRYPTO_INITIAL);
+	quic_outq_update_loss_timer(sk);
+	quic_outq_transmit(sk, gfp);
+
+	consume_skb(skb);
+	return 0;
+err:
+	kfree_skb(skb);
+	return err;
+}
+
+static int quic_packet_version_process(struct sock *sk, struct sk_buff *skb)
+{
+	struct quic_path_group *paths = quic_paths(sk);
+	struct quic_packet *packet = quic_packet(sk);
+	u64 version, best = 0;
+	u32 hlen, len;
+	int err;
+	u8 *p;
+
+	/* rfc9000#section-6.2:
+	 *
+	 * A client MUST discard any Version Negotiation packet if it has
+	 * received and successfully processed any other packet, including an
+	 * earlier Version Negotiation packet.
+	 */
+	if (paths->ampl_rcvlen || paths->retry || paths->version) {
+		err = -EINVAL;
+		goto err;
+	}
+	/* rfc9000#section-17.2.1:
+	 *
+	 * The value for Source Connection ID MUST be copied from the
+	 * Destination Connection ID of the received packet, which is initially
+	 * randomly selected by a client.
+	 */
+	if (quic_conn_id_cmp(&paths->orig_dcid, &packet->scid)) {
+		err = -EINVAL;
+		goto err;
+	}
+	hlen = QUIC_LONG_HLEN(&packet->dcid, &packet->scid);
+	len = skb->len - hlen;
+	if (len < QUIC_VERSION_LEN) {
+		err = -EINVAL;
+		goto err;
+	}
+
+	/* rfc9368#section-2.1:
+	 *
+	 * Upon receiving the Version Negotiation packet, the client SHALL
+	 * search for a version it supports in the list provided by the server.
+	 */
+	p = skb->data + hlen;
+	while (len >= QUIC_VERSION_LEN) {
+		/* Parse all versions and choose the highest one. */
+		quic_get_int(&p, &len, &version, QUIC_VERSION_LEN);
+		if (quic_packet_compatible_versions(version) && best < version)
+			best = version;
+		/* A client MUST discard a Version Negotiation packet that lists
+		 * the QUIC version selected by the client.
+		 */
+		if (packet->version == version) {
+			err = -EINVAL;
+			goto err;
+		}
+	}
+	if (best) {
+		/* Found one and update crypto keys using the new version. */
+		err = quic_packet_version_change(sk, &packet->scid, best);
+		if (err)
+			goto err;
+		/* Retransmit CRYPTO in Initial packet with new version. */
+		quic_outq_retransmit_all(sk, QUIC_CRYPTO_INITIAL);
+		quic_outq_update_loss_timer(sk);
+		quic_outq_transmit(sk, GFP_KERNEL);
+		paths->version = 1;
+	} else {
+		/* rfc9368#section-2.1: no supported version, abort. */
+		u32 errcode = QUIC_TRANSPORT_ERROR_VERSION_NEGOTIATION;
+
+		quic_packet_local_close(sk, errcode, GFP_KERNEL);
+	}
+
+	consume_skb(skb);
+	return 0;
+err:
+	kfree_skb(skb);
+	return err;
+}
+
+void quic_packet_flush_rxq(struct sock *sk)
+{
+	struct sk_buff_head *head;
+	struct sk_buff *skb;
+
+	head = &sk->sk_receive_queue;
+	if (quic_is_closed(sk)) { /* Drop pending SKBs if socket closed. */
+		__skb_queue_purge(head);
+		return;
+	}
+
+	while ((skb = __skb_dequeue(head)) != NULL) {
+		/* Mark SKB decrypted before processing. */
+		QUIC_SKB_CB(skb)->resume = 1;
+		QUIC_SKB_CB(skb)->backlog = 0;
+		quic_packet_process(sk, skb, GFP_ATOMIC);
+	}
+}
+
+static void quic_packet_decrypt_done(struct sk_buff *skb)
+{
+	struct sock *sk = skb->sk;
+
+	sock_hold(sk);
+	local_bh_disable();
+	bh_lock_sock(sk);
+	__skb_queue_tail(&sk->sk_receive_queue, skb);
+	if (sock_owned_by_user(sk)) {
+		if (!test_and_set_bit(QUIC_RXQ_DEFERRED, &sk->sk_tsq_flags))
+			sock_hold(sk);
+		goto out;
+	}
+
+	quic_packet_flush_rxq(sk);
+out:
+	bh_unlock_sock(sk);
+	local_bh_enable();
+	sock_put(sk);
+}
+
+static int quic_packet_process_error(struct sock *sk, struct sk_buff *skb,
+				     int err)
+{
+	struct quic_outqueue *outq = quic_outq(sk);
+	struct quic_skb_cb *cb = QUIC_SKB_CB(skb);
+	int ret;
+
+	if (!err) /* Invoked from backlog scheduling path. */
+		goto send;
+
+	if (err == -EINPROGRESS) /* Async decryption or already consumed. */
+		return err;
+
+	pr_debug("%s: failed, num: %llu, level: %d, err: %d\n",
+		 __func__, cb->number, cb->level, err);
+
+	/* Do not generate a CONNECTION_CLOSE if the error is non-fatal (no
+	 * transport errcode set), or a close is already pending.
+	 */
+	if (!cb->errcode || outq->close_pending) {
+		kfree_skb(skb);
+		return err;
+	}
+
+	/* Schedule packet processing in backlog context so the CONNECTION_CLOSE
+	 * can be sent from a safe/process context.
+	 */
+	ret = quic_packet_deferred_schedule(skb);
+	if (ret) {
+		if (ret > 0) /* Mark it only if scheduling succeeded. */
+			outq->close_pending = 1;
+		return err;
+	}
+
+send:
+	quic_outq_transmit_close(sk, cb->errframe, cb->errcode, cb->level);
+	kfree_skb(skb);
+	return err;
+}
+
+static int quic_packet_backlog_tail(struct sock *sk, struct sk_buff *skb)
+{
+	int len = skb->truesize;
+
+	if (sk_rmem_alloc_get(sk) + len > sk->sk_rcvbuf ||
+	    !__sk_rmem_schedule(sk, len, false)) {
+		QUIC_INC_STATS(sock_net(sk), QUIC_MIB_PKT_RCVDROP);
+		kfree_skb(skb);
+		return -ENOBUFS;
+	}
+	QUIC_SKB_CB(skb)->backlog = 1;
+	skb_set_owner_r(skb, sk);
+	__skb_queue_tail(&quic_packet(sk)->backlog_list, skb);
+	return 0;
+}
+
+/* Process the header of an incoming long-header QUIC handshake packet. Parses
+ * the packet type and handles Version Negotiation and Retry if present. Returns
+ * -EINPROGRESS if the packet has been consumed or queued for later processing.
+ */
+static int quic_packet_handshake_header_process(struct sock *sk,
+						struct sk_buff *skb, gfp_t gfp)
+{
+	u8 *p = (u8 *)quic_hshdr(skb), type = quic_hshdr(skb)->type;
+	struct quic_path_group *paths = quic_paths(sk);
+	struct quic_packet *packet = quic_packet(sk);
+	struct quic_skb_cb *cb = QUIC_SKB_CB(skb);
+	bool is_serv = quic_is_serv(sk);
+	u32 len = skb->len, version;
+	struct quic_data token;
+	u64 length;
+	int err;
+
+	quic_packet_reset(packet); /* Reset packet for new parsing. */
+	/* Read VERSION, Destination Connection ID and Source Connection ID. */
+	err = quic_packet_get_long_header(&packet->dcid, &packet->scid,
+					  &version, &p, &len);
+	if (err)
+		return err;
+	if (!version) { /* Version == 0 means a Version Negotiation packet. */
+		if (is_serv)
+			return -EINVAL;
+		if (!quic_packet_deferred_schedule(skb))
+			quic_packet_version_process(sk, skb);
+		return -EINPROGRESS;
+	}
+	/* Read Packet Type. */
+	type = quic_packet_version_get_type(version, type);
+	if (version != packet->version) {
+		/* Version negotiation is already complete on this non-listen
+		 * socket; skip the packet if the negotiated version is
+		 * unsupported.
+		 */
+		if (type != QUIC_PACKET_INITIAL ||
+		    !quic_packet_compatible_versions(version))
+			return -EINVAL;
+		if (quic_packet_deferred_schedule(skb))
+			return -EINPROGRESS;
+		/* Update crypto keys for the new negotiated version. */
+		err = quic_packet_version_change(sk, quic_path_orig_dcid(paths),
+						 version);
+		if (err)
+			return err;
+	}
+	switch (type) {
+	case QUIC_PACKET_INITIAL:
+		if (!quic_crypto(sk, QUIC_CRYPTO_INITIAL)->recv_ready)
+			return -EINVAL;
+		err = quic_packet_get_token(&token, &p, &len); /* Read Token. */
+		if (err)
+			return err;
+		packet->level = QUIC_CRYPTO_INITIAL;
+		if (!is_serv && token.len) {
+			/* rfc9000#section-17.2.2:
+			 *
+			 * Initial packets sent by the server MUST set the
+			 * Token Length field to 0; clients that receive an
+			 * Initial packet with a non-zero Token Length field
+			 * MUST either discard the packet or generate a
+			 * connection error of type PROTOCOL_VIOLATION.
+			 */
+			cb->errcode = QUIC_TRANSPORT_ERROR_PROTOCOL_VIOLATION;
+			return -EINVAL;
+		}
+		break;
+	case QUIC_PACKET_HANDSHAKE:
+		if (!quic_crypto(sk, QUIC_CRYPTO_HANDSHAKE)->recv_ready) {
+			if (quic_is_established(sk))
+				return -EINVAL;
+			/* Queue to backlog until Handshake keys are ready. */
+			quic_packet_backlog_tail(sk, skb);
+			return -EINPROGRESS;
+		}
+		packet->level = QUIC_CRYPTO_HANDSHAKE;
+		break;
+	case QUIC_PACKET_0RTT:
+		if (!is_serv)
+			return -EINVAL;
+		if (!quic_crypto(sk, QUIC_CRYPTO_EARLY)->recv_ready) {
+			if (quic_is_established(sk))
+				return -EINVAL;
+			/* Queue to backlog until 0-RTT keys are ready. */
+			quic_packet_backlog_tail(sk, skb);
+			return -EINPROGRESS;
+		}
+		packet->level = QUIC_CRYPTO_EARLY;
+		break;
+	case QUIC_PACKET_RETRY:
+		if (is_serv)
+			return -EINVAL;
+		if (!quic_packet_deferred_schedule(skb))
+			quic_packet_retry_process(sk, skb); /* Handle Retry. */
+		return -EINPROGRESS;
+	default:
+		return -EINVAL;
+	}
+
+	/* Read Payload Length. */
+	if (!quic_get_var(&p, &len, &length) || length > (u64)len)
+		return -EINVAL;
+	cb->length = (u16)length;
+	cb->number_offset = (u16)(p - skb->data);
+	return 0;
+}
+
+/* Process an incoming long-header QUIC packet during the handshake phase. This
+ * packet may be a coalesced packet, including multiple long headers and a
+ * trailing short header.
+ */
 static int quic_packet_handshake_process(struct sock *sk, struct sk_buff *skb,
 					 gfp_t gfp)
 {
-	kfree_skb(skb);
-	return -EOPNOTSUPP;
+	bool ack_eliciting = false, ack_immediate = false;
+	struct quic_path_group *paths = quic_paths(sk);
+	struct quic_packet *packet = quic_packet(sk);
+	struct quic_skb_cb *cb = QUIC_SKB_CB(skb);
+	struct quic_inqueue *inq = quic_inq(sk);
+	struct quic_cong *cong = quic_cong(sk);
+	bool is_serv = quic_is_serv(sk);
+	struct net *net = sock_net(sk);
+	struct quic_conn_id *conn_id;
+	struct quic_frame frame = {};
+	struct quic_crypto *crypto;
+	struct quic_pnspace *space;
+	struct udphdr *uh;
+	int err = 0;
+
+	if (cb->errcode) /* Re-entered after backlog scheduling. */
+		return quic_packet_process_error(sk, skb, err);
+
+	if (!quic_packet_addrs_valid(sk, skb, true)) {
+		kfree_skb(skb);
+		return -EINVAL;
+	}
+
+	/* Associate skb with sk to ensure sk is valid during async decryption
+	 * completion.
+	 */
+	WARN_ON_ONCE(!skb_set_owner_sk_safe(skb, sk));
+	sock_rps_save_rxhash(sk, skb);
+
+	/* Loop to handle each QUIC packet in this coalesced packet. */
+	while (skb->len > 0) {
+		if (quic_hshdr(skb)->form == QUIC_PACKET_FORM_SHORT) {
+			/* If DCID doesn't match treat as padding, and increase
+			 * anti-amplification credit if path isn't validated.
+			 */
+			conn_id = &packet->dcid;
+			if (skb->len < QUIC_HLEN + QUIC_CONN_ID_DEF_LEN ||
+			    conn_id->len != QUIC_CONN_ID_DEF_LEN ||
+			    memcmp(conn_id->data, skb->data + QUIC_HLEN,
+				   conn_id->len)) {
+				if (!paths->validated)
+					paths->ampl_rcvlen += skb->len;
+				break;
+			}
+			/* Handle short-header packet via
+			 * quic_packet_app_process().
+			 */
+			cb->number_offset = 0;
+			cb->level = QUIC_CRYPTO_APP;
+			quic_packet_process(sk, skb, gfp);
+			skb = NULL;
+			break;
+		}
+		/* Parse long-header and handle Retry or Version Negotiation if
+		 * present.
+		 */
+		err = quic_packet_handshake_header_process(sk, skb, gfp);
+		if (err) {
+			if (err != -EINPROGRESS) {
+				QUIC_INC_STATS(net, QUIC_MIB_PKT_INVHDRDROP);
+				cb->level = packet->level;
+			}
+			break;
+		}
+
+		cb->level = packet->level;
+		crypto = quic_crypto(sk, cb->level);
+		space = quic_pnspace(sk, cb->level);
+
+		/* Set highest received PN for PN decode during decryption. */
+		cb->number = space->max_pn_seen;
+		cb->crypto_done = quic_packet_decrypt_done;
+		err = quic_crypto_decrypt(crypto, skb, gfp);
+		if (err) {
+			if (err == -EKEYEXPIRED) {
+				cb->errcode =
+					QUIC_TRANSPORT_ERROR_AEAD_LIMIT_REACHED;
+				break;
+			}
+			if (err == -EINPROGRESS) {
+				QUIC_INC_STATS(net, QUIC_MIB_PKT_DECBACKLOGS);
+				break;
+			}
+			QUIC_INC_STATS(net, QUIC_MIB_PKT_DECDROP);
+			/* rfc9000#section-12.2: skip only this packet and keep
+			 * processing the remaining coalesced packets.
+			 */
+			goto next;
+		}
+		if (!cb->resume) /* Synchronous decrypt (fast path). */
+			QUIC_INC_STATS(net, QUIC_MIB_PKT_DECFASTPATHS);
+		if (quic_hshdr(skb)->reserved) {
+			/* rfc9000#section-17.2:
+			 *
+			 * An endpoint MUST treat receipt of a packet that has
+			 * a non-zero value for these bits after removing both
+			 * packet and header protection as a connection error
+			 * of type PROTOCOL_VIOLATION.
+			 */
+			QUIC_INC_STATS(net, QUIC_MIB_PKT_INVHDRDROP);
+			cb->errcode = QUIC_TRANSPORT_ERROR_PROTOCOL_VIOLATION;
+			err = -EINVAL;
+			break;
+		}
+
+		pr_debug("%s: recvd, num: %llu, level: %d, len: %d\n",
+			 __func__, cb->number, cb->level, skb->len);
+
+		/* Use packet arrival time as current (may be from backlog). */
+		space->time = cb->time;
+		cong->time = cb->time;
+		err = quic_pnspace_check(space, cb->number);
+		if (err) {
+			if (err > 0) { /* ACK if PN already marked. */
+				packet->ack_eliciting = 1;
+				goto skip;
+			}
+			QUIC_INC_STATS(net, QUIC_MIB_PKT_INVNUMDROP);
+			goto next;
+		}
+
+		/* Prepare a 'coalesced' frame for parsing and processing. */
+		frame.data = skb->data + cb->number_offset + cb->number_len;
+		frame.len = cb->length - cb->number_len -
+			    quic_packet_taglen(packet);
+		frame.level = cb->level;
+		frame.skb = skb;
+		/* Process this 'coalesced' frame. */
+		err = quic_frame_process(sk, &frame, gfp);
+		if (err) {
+			QUIC_INC_STATS(net, QUIC_MIB_PKT_INVFRMDROP);
+			break;
+		}
+		/* Mark packet number as received for ACK generation. */
+		err = quic_pnspace_mark(space, cb->number, gfp);
+		if (err)
+			break;
+
+		/* rfc9000#section-13.4.1:
+		 *
+		 * On receiving an IP packet with an ECT(0), ECT(1), or ECN-CE
+		 * codepoint, an ECN-enabled endpoint accesses the ECN field
+		 * and increases the corresponding ECT(0), ECT(1), or ECN-CE
+		 * count. These ECN counts are included in subsequent ACK
+		 * frames.
+		 */
+		quic_pnspace_inc_ecn_local(space, quic_get_msg_ecn(skb));
+
+		if (paths->validated)
+			goto skip;
+
+		/* Increase anti-amplification credit if not validated. */
+		paths->ampl_rcvlen += cb->number_offset + cb->length;
+		if (cb->level == QUIC_CRYPTO_HANDSHAKE) {
+			/* rfc9000#section-8.1:
+			 *
+			 * Once an endpoint has successfully processed a
+			 * Handshake packet from the peer, it can consider the
+			 * peer address to have been validated.
+			 *
+			 * On the server this is PeerCompletedAddressValidation
+			 * (rfc9002#appendix-A.8), so set validated here.  On
+			 * the client, PeerCompletedAddressValidation requires a
+			 * Handshake ACK or handshake confirmation, so validated
+			 * is set when has_sack or on HANDSHAKE_DONE.
+			 *
+			 * Clean up transmitted initial packets on both sides.
+			 */
+			if (quic_is_serv(sk) || packet->has_sack)
+				paths->validated = 1;
+			if (quic_crypto(sk, QUIC_CRYPTO_INITIAL)->recv_ready)
+				quic_outq_space_discard(sk, QUIC_CRYPTO_INITIAL,
+							gfp);
+		}
+
+skip:
+		if (packet->has_sack) {
+			/* rfc9002#section-6:
+			 *
+			 * QUIC senders use acknowledgments to detect lost
+			 * packets and a PTO to ensure acknowledgments are
+			 * received.
+			 */
+			quic_outq_retransmit_mark(sk, cb->level);
+			quic_outq_update_loss_timer(sk);
+		}
+
+		/* rfc9000#section-7.2: Upon first receiving an Initial or Retry
+		 * packet from the server, the client uses the Source Connection
+		 * ID supplied by the server as the Destination Connection ID
+		 * for subsequent packets, including any 0-RTT packets.
+		 */
+		if (!is_serv && !paths->serv_scid) {
+			conn_id = quic_conn_id_active(quic_dest(sk));
+			quic_conn_id_update(conn_id, packet->scid.data,
+					    packet->scid.len);
+			paths->serv_scid = 1;
+		}
+
+		if (!packet->ack_eliciting)
+			goto next; /* No ACK-eliciting frame: skip ACK. */
+
+		if (packet->ack_immediate || cb->number < space->max_pn_seen)
+			ack_immediate = true;
+
+		/* On server, don't arm ACK timer for Initial; next handshake
+		 * msg can bundle the ACK.
+		 */
+		space->need_sack = 1; /* ACK needed for this packet space. */
+		if (cb->level != QUIC_CRYPTO_INITIAL || !is_serv) {
+			ack_eliciting = true;
+			goto next;
+		}
+
+		/* rfc9000#section-14.1:
+		 *
+		 * A server MUST discard an Initial packet that is carried in a
+		 * UDP datagram with a payload that is smaller than the
+		 * smallest allowed maximum datagram size of 1200 bytes. A
+		 * server MAY also immediately close the connection by sending
+		 * a CONNECTION_CLOSE frame with an error code of
+		 * PROTOCOL_VIOLATION.
+		 */
+		uh = udp_hdr(skb);
+		if (ntohs(uh->len) < sizeof(*uh) + QUIC_MIN_UDP_PAYLOAD) {
+			cb->errcode = QUIC_TRANSPORT_ERROR_PROTOCOL_VIOLATION;
+			err = -EINVAL;
+			break;
+		}
+next:
+		err = 0;
+		cb->resume = 0; /* Clear resume for next decryption */
+		/* Reset to mark header decryption incomplete. */
+		cb->number_len = 0;
+		/* Advance skb pointer to next QUIC packet. */
+		skb_pull(skb, cb->number_offset + cb->length);
+	}
+	if (paths->blocked) {
+		/* The path was previously blocked due to the
+		 * anti-amplification limit. Now that additional credit may be
+		 * available, unblock the path and update the loss timer to
+		 * allow transmission of pending frames.
+		 */
+		paths->blocked = 0;
+		quic_outq_update_loss_timer(sk);
+	}
+	if (ack_immediate) {
+		quic_outq_transmit(sk, gfp);
+		goto out;
+	}
+	if (inq->sack_flag == QUIC_SACK_FLAG_NONE && ack_eliciting) {
+		/* ACKs are not sent immediately, as they are typically bundled
+		 * with other TLS messages from userspace. If userspace doesn't
+		 * send anything, start the ack_delay timer to ensure ACKs are
+		 * eventually transmitted.
+		 */
+		quic_timer_reset(sk, QUIC_TIMER_SACK, inq->max_ack_delay);
+		inq->sack_flag = QUIC_SACK_FLAG_XMIT;
+	}
+out:
+	quic_timer_reset(sk, QUIC_TIMER_PATH, paths->keepalive_interval);
+
+	if (err)
+		return quic_packet_process_error(sk, skb, err);
+	consume_skb(skb);
+	return 0;
+}
+
+/* Check if the packet arrived on an alternate path. If so and no alternate
+ * connection ID is available, sends a RETIRE_CONNECTION_ID frame to request a
+ * new one.
+ */
+static int quic_packet_path_alt_detect(struct sock *sk, struct sk_buff *skb,
+				       gfp_t gfp)
+{
+	struct quic_conn_id_set *source = quic_source(sk);
+	struct quic_conn_id_set *dest = quic_dest(sk);
+	struct quic_packet *packet = quic_packet(sk);
+	struct quic_skb_cb *cb = QUIC_SKB_CB(skb);
+	u64 seqno;
+
+	/* Detect alternate path if migration occurred. */
+	cb->path = quic_path_detect_alt(quic_paths(sk), &packet->daddr,
+					&packet->saddr, sk);
+	if (!cb->path ||
+	    quic_conn_id_select_alt(dest, cb->seqno == source->active->number))
+		return 0;
+
+	/* Send RETIRE_CONNECTION_ID frame to request a new dest connection ID
+	 * if no alternative one.
+	 */
+	seqno = quic_conn_id_first_number(dest);
+	quic_outq_transmit_frame(sk, QUIC_FRAME_RETIRE_CONNECTION_ID, &seqno, 0,
+				 false, gfp);
+	return -EAGAIN;
+}
+
+/* Process detected connection migration. Either initiate probing on a newly
+ * discovered alternate path or finalize migration if new path is now active.
+ */
+static void quic_packet_path_alt_process(struct sock *sk, struct sk_buff *skb,
+					 gfp_t gfp)
+{
+	struct quic_path_group *paths = quic_paths(sk);
+	struct quic_skb_cb *cb = QUIC_SKB_CB(skb);
+
+	if (cb->path) {
+		/* Start path probe for connection migration if an alternate
+		 * path is detected and connection migration has not yet been
+		 * initiated.
+		 */
+		if (quic_path_alt_state(paths, QUIC_PATH_ALT_NONE))
+			quic_outq_probe_path_alt(sk, true, gfp);
+		return;
+	}
+
+	if (!quic_packet(sk)->non_probing ||
+	    !quic_path_alt_state(paths, QUIC_PATH_ALT_SWAPPED))
+		return;
+
+	/* Connection migration is complete: free old path resources if this is
+	 * a non-probing, highest-numbered received packet after the new path
+	 * was successfully swapped in as active.
+	 */
+	quic_path_unbind(sk, paths, 1);
+	/* A frame created after the swap is still tagged with the old path,
+	 * which this unbind has just zeroed.
+	 */
+	quic_outq_update_path(sk);
+	quic_conn_id_set_alt(quic_dest(sk), NULL);
+	/* Update the active source connection ID after connection migration.
+	 * This ID is not used in 1-RTT packets but is tracked to detect
+	 * changes in the destination connection ID of incoming packets. If the
+	 * ID remains the same, it likely indicates a NAT rebinding rather than
+	 * a true migration, and there's no need to use a new connection ID for
+	 * the new path.
+	 */
+	quic_conn_id_update_active(quic_source(sk), cb->seqno);
 }
 
+/* Final processing steps for a 1-RTT QUIC packet. */
+static int quic_packet_app_process_done(struct sock *sk, struct sk_buff *skb,
+					gfp_t gfp)
+{
+	struct quic_pnspace *space = quic_pnspace(sk, QUIC_CRYPTO_APP);
+	struct quic_stream_table *streams = quic_streams(sk);
+	struct quic_path_group *paths = quic_paths(sk);
+	struct quic_packet *packet = quic_packet(sk);
+	struct quic_skb_cb *cb = QUIC_SKB_CB(skb);
+	struct quic_inqueue *inq = quic_inq(sk);
+	s64 max_bidi, max_uni;
+	u8 frame;
+
+	/* Only process migration on the latest PN seen. */
+	if (cb->number == space->max_pn_seen)
+		quic_packet_path_alt_process(sk, skb, gfp);
+
+	if (packet->has_sack) {
+		/* rfc9002#section-6:
+		 *
+		 * QUIC senders use acknowledgments to detect lost packets and
+		 * a PTO to ensure acknowledgments are received.
+		 */
+		quic_outq_retransmit_mark(sk, QUIC_CRYPTO_APP);
+		quic_outq_update_loss_timer(sk);
+	}
+
+	if (quic_stream_max_streams_update(streams, &max_uni, &max_bidi)) {
+		/* Stream limits changed: advertise updated credits. Restore the
+		 * pending flag on send failure so a later packet retries.
+		 */
+		if (max_uni) {
+			frame = QUIC_FRAME_MAX_STREAMS_UNI;
+			if (quic_outq_transmit_frame(sk, frame, &max_uni, 0,
+						     true, gfp))
+				streams->recv.uni_pending = 1;
+		}
+		if (max_bidi) {
+			frame = QUIC_FRAME_MAX_STREAMS_BIDI;
+			if (quic_outq_transmit_frame(sk, frame, &max_bidi, 0,
+						     true, gfp))
+				streams->recv.bidi_pending = 1;
+		}
+	}
+
+	if (!packet->ack_eliciting)
+		goto out; /* No ACK-eliciting frame: skip ACK. */
+
+	if (packet->ack_immediate || cb->number < space->max_pn_seen ||
+	    cb->path) {
+		space->need_sack = 1; /* ACK needed for this packet space. */
+		space->sack_path = cb->path; /* ACK on same path as packet. */
+		space->sack_pending = 0;
+		goto out;
+	}
+
+	/* Start ack delay timer to generate ACK frames on 1-RTT level then
+	 * transmit all pending ACKs.
+	 */
+	if (inq->sack_flag == QUIC_SACK_FLAG_NONE)
+		quic_timer_reset(sk, QUIC_TIMER_SACK, inq->max_ack_delay);
+	inq->sack_flag = QUIC_SACK_FLAG_APP;
+	space->sack_pending = 1;
+
+out:
+	if (quic_is_established(sk)) {
+		/* If connection is established, send ACKs immediately.  Reuse
+		 * ack_delay as an idle timer.
+		 */
+		if (inq->sack_flag == QUIC_SACK_FLAG_NONE)
+			quic_timer_reset(sk, QUIC_TIMER_IDLE, inq->timeout);
+		quic_outq_transmit(sk, gfp);
+	} else if (inq->sack_flag == QUIC_SACK_FLAG_NONE) {
+		/* If not yet established, ACKs are not sent immediately, as
+		 * they are typically bundled with other TLS messages from
+		 * userspace. If userspace doesn't send anything, start the
+		 * ack_delay timer to ensure ACKs are eventually transmitted.
+		 */
+		inq->sack_flag = QUIC_SACK_FLAG_XMIT;
+		quic_timer_reset(sk, QUIC_TIMER_SACK, inq->max_ack_delay);
+	}
+	/* Shared path timer: keepalive when not ALT probing. */
+	if (!quic_path_alt_state(paths, QUIC_PATH_ALT_PROBING))
+		quic_timer_reset(sk, QUIC_TIMER_PATH,
+				 paths->keepalive_interval);
+	consume_skb(skb);
+	return 0;
+}
+
+/* Process an incoming 1-RTT packet. */
 static int quic_packet_app_process(struct sock *sk, struct sk_buff *skb,
 				   gfp_t gfp)
 {
-	kfree_skb(skb);
-	return -EOPNOTSUPP;
+	struct quic_pnspace *space = quic_pnspace(sk, QUIC_CRYPTO_APP);
+	struct quic_crypto *crypto = quic_crypto(sk, QUIC_CRYPTO_APP);
+	struct quic_packet *packet = quic_packet(sk);
+	struct quic_skb_cb *cb = QUIC_SKB_CB(skb);
+	struct net *net = sock_net(sk);
+	struct quic_frame frame = {};
+	u8 taglen, key_phase;
+	int err = 0;
+
+	if (cb->errcode) /* Re-entered after backlog scheduling. */
+		goto err;
+
+	if (!quic_packet_addrs_valid(sk, skb, false)) {
+		kfree_skb(skb);
+		return -EINVAL;
+	}
+
+	sock_rps_save_rxhash(sk, skb);
+
+	quic_packet_reset(packet); /* Reset packet for new parsing. */
+	if (!quic_hdr(skb)->fixed && !quic_inq(sk)->grease_quic_bit) {
+		/* rfc9000#section-17.3.1:
+		 *
+		 * Packets containing a zero value for this bit are not valid
+		 * packets in this version and MUST be discarded.
+		 *
+		 * rfc9287#section-3:
+		 *
+		 * An endpoint that advertises the grease_quic_bit transport
+		 * parameter MUST accept packets with the QUIC Bit set to a
+		 * value of 0.
+		 */
+		QUIC_INC_STATS(net, QUIC_MIB_PKT_INVHDRDROP);
+		err = -EINVAL;
+		goto err;
+	}
+
+	if (cb->seqno == -1) {
+		/* No valid matched connection ID was found, so treat this as a
+		 * potential stateless reset packet.
+		 */
+		err = quic_packet_stateless_reset_process(sk, skb, gfp);
+		if (err)
+			goto err;
+		return 0;
+	}
+
+	if (!crypto->recv_ready) {
+		/* Queue to backlog until 1-RTT keys are ready. */
+		quic_packet_backlog_tail(sk, skb);
+		return 0;
+	}
+	/* Calculate Payload Length. */
+	cb->number_offset = QUIC_CONN_ID_DEF_LEN + QUIC_HLEN;
+	cb->length = (u16)(skb->len - cb->number_offset);
+
+	/* draft-banks-quic-disable-encryption#section-2.1:
+	 *
+	 * Advertising the disable_1rtt_encryption transport parameter
+	 * indicates that the endpoint wishes to disable encryption for 1-RTT
+	 * packets.  If successfully negotiated, all packets that would
+	 * normally be encrypted with the 1-RTT key are instead sent as
+	 * cleartext; both header and packet protections are disabled.
+	 */
+	taglen = quic_packet_taglen(packet);
+	if (!taglen) { /* Indicates disable_1rtt_encryption was negotiated. */
+		cb->number_len = quic_hdr(skb)->pnl + 1;
+		cb->resume = 1;
+	}
+	/* Associate skb with sk to ensure sk is valid during async decryption
+	 * completion.
+	 */
+	WARN_ON_ONCE(!skb_set_owner_sk_safe(skb, sk));
+
+	/* Set highest received PN for PN decode during decryption if packet
+	 * number will be reconstructed in quic_crypto_decrypt().
+	 */
+	if (cb->resume || !cb->number_len)
+		cb->number = space->max_pn_seen;
+	cb->crypto_done = quic_packet_decrypt_done;
+	err = quic_crypto_decrypt(crypto, skb, gfp);
+	if (err) {
+		if (err == -EKEYEXPIRED) {
+			cb->errcode = QUIC_TRANSPORT_ERROR_AEAD_LIMIT_REACHED;
+			goto err;
+		}
+		if (err == -EINPROGRESS) {
+			QUIC_INC_STATS(net, QUIC_MIB_PKT_DECBACKLOGS);
+			return err;
+		}
+		if (err == -EKEYREVOKED) {
+			quic_packet_deferred_schedule(skb);
+			return err;
+		}
+		QUIC_INC_STATS(net, QUIC_MIB_PKT_DECDROP);
+		goto err;
+	}
+	if (cb->key_update) {
+		/* Notify application of the key update with new key phase. */
+		key_phase = cb->key_phase;
+		quic_inq_event_recv(sk, QUIC_EVENT_KEY_UPDATE, &key_phase,
+				    sizeof(key_phase), gfp);
+	}
+	if (!cb->resume) /* Synchronous decrypt (fast path). */
+		QUIC_INC_STATS(net, QUIC_MIB_PKT_DECFASTPATHS);
+	if (quic_hdr(skb)->reserved) {
+		/* rfc9000#section-17.2:
+		 *
+		 * An endpoint MUST treat receipt of a packet that has a
+		 * non-zero value for these bits after removing both packet and
+		 * header protection as a connection error of type
+		 * PROTOCOL_VIOLATION.
+		 */
+		QUIC_INC_STATS(net, QUIC_MIB_PKT_INVHDRDROP);
+		cb->errcode = QUIC_TRANSPORT_ERROR_PROTOCOL_VIOLATION;
+		err = -EINVAL;
+		goto err;
+	}
+
+	pr_debug("%s: recvd, num: %llu, len: %d\n", __func__, cb->number,
+		 skb->len);
+
+	/* Use packet arrival time as current (may be from backlog). */
+	space->time = cb->time;
+	quic_cong(sk)->time = cb->time;
+	err = quic_pnspace_check(space, cb->number);
+	if (err) {
+		if (err > 0) { /* ACK if PN already marked. */
+			packet->ack_eliciting = 1;
+			goto out;
+		}
+		/* Drop if packet number is outside ACK tracking range. */
+		QUIC_INC_STATS(net, QUIC_MIB_PKT_INVNUMDROP);
+		goto err;
+	}
+
+	if (cb->number >= space->max_pn_seen) {
+		/* Only detect migration on the latest PN seen. */
+		err = quic_packet_path_alt_detect(sk, skb, gfp);
+		if (err)
+			goto err;
+	}
+
+	/* Prepare a 'coalesced' frame for parsing and processing. */
+	frame.data = skb->data + cb->number_offset + cb->number_len;
+	frame.len = cb->length - cb->number_len - taglen;
+	frame.path = cb->path;
+	frame.skb = skb;
+	/* Process this 'coalesced' frame. */
+	err = quic_frame_process(sk, &frame, gfp);
+	if (err) {
+		QUIC_INC_STATS(net, QUIC_MIB_PKT_INVFRMDROP);
+		goto err;
+	}
+	/* Mark packet number as received for ACK generation. */
+	err = quic_pnspace_mark(space, cb->number, gfp);
+	if (err)
+		goto err;
+
+	/* rfc9000#section-13.4.1:
+	 *
+	 * On receiving an IP packet with an ECT(0), ECT(1), or ECN-CE
+	 * codepoint, an ECN-enabled endpoint accesses the ECN field and
+	 * increases the corresponding ECT(0), ECT(1), or ECN-CE count. These
+	 * ECN counts are included in subsequent ACK frames.
+	 */
+	quic_pnspace_inc_ecn_local(space, quic_get_msg_ecn(skb));
+
+out:
+	return quic_packet_app_process_done(sk, skb, gfp);
+
+err:
+	return quic_packet_process_error(sk, skb, err);
 }
 
 int quic_packet_process(struct sock *sk, struct sk_buff *skb, gfp_t gfp)
diff --git a/net/quic/packet.h b/net/quic/packet.h
index 76117964cdf2..6e257dab0ff2 100644
--- a/net/quic/packet.h
+++ b/net/quic/packet.h
@@ -112,6 +112,7 @@ int quic_packet_config(struct sock *sk, u8 level, u8 path);
 
 int quic_packet_create_and_xmit(struct sock *sk, gfp_t gfp);
 void quic_packet_flush_txq(struct sock *sk);
+void quic_packet_flush_rxq(struct sock *sk);
 int quic_packet_route(struct sock *sk);
 
 void quic_packet_mss_update(struct sock *sk, u32 mss);
diff --git a/net/quic/path.h b/net/quic/path.h
index 1b20419a3975..4a07db9450f2 100644
--- a/net/quic/path.h
+++ b/net/quic/path.h
@@ -98,6 +98,7 @@ struct quic_path_group {
 	u32 keepalive_interval; /* Time interval to maintain path liveness */
 
 	u8 ecn_probes;  /* ECN probe counter */
+	u8 serv_scid:1; /* Server SCID adopted as DCID from first Initial */
 	u8 validated:1; /* Path validated with PATH_RESPONSE */
 	u8 blocked:1;   /* Blocked by anti-amplification limit */
 	u8 version:1;   /* Version negotiation performed */
diff --git a/net/quic/socket.c b/net/quic/socket.c
index 6a99e6ed4d79..a19157204070 100644
--- a/net/quic/socket.c
+++ b/net/quic/socket.c
@@ -636,6 +636,10 @@ static void quic_release_cb(struct sock *sk)
 		quic_packet_flush_txq(sk);
 		__sock_put(sk);
 	}
+	if (flags & QUIC_F_RXQ_DEFERRED) {
+		quic_packet_flush_rxq(sk);
+		__sock_put(sk);
+	}
 }
 
 static int quic_disconnect(struct sock *sk, int flags)
diff --git a/net/quic/socket.h b/net/quic/socket.h
index 57cd974ce0ca..6e2a57b45f82 100644
--- a/net/quic/socket.h
+++ b/net/quic/socket.h
@@ -46,6 +46,7 @@ enum quic_tsq_enum {
 	QUIC_PMTU_DEFERRED,
 	QUIC_PACE_DEFERRED,
 	QUIC_TXQ_DEFERRED,
+	QUIC_RXQ_DEFERRED,
 };
 
 enum quic_tsq_flags {
@@ -56,6 +57,7 @@ enum quic_tsq_flags {
 	QUIC_F_PMTU_DEFERRED		= BIT(QUIC_PMTU_DEFERRED),
 	QUIC_F_PACE_DEFERRED		= BIT(QUIC_PACE_DEFERRED),
 	QUIC_F_TXQ_DEFERRED		= BIT(QUIC_TXQ_DEFERRED),
+	QUIC_F_RXQ_DEFERRED		= BIT(QUIC_RXQ_DEFERRED),
 };
 
 #define QUIC_DEFERRED_ALL (QUIC_F_MTU_REDUCED_DEFERRED |	\
@@ -64,7 +66,8 @@ enum quic_tsq_flags {
 			   QUIC_F_PATH_DEFERRED |		\
 			   QUIC_F_PMTU_DEFERRED |		\
 			   QUIC_F_PACE_DEFERRED |		\
-			   QUIC_F_TXQ_DEFERRED)
+			   QUIC_F_TXQ_DEFERRED |		\
+			   QUIC_F_RXQ_DEFERRED)
 
 struct quic_request_sock {
 	struct list_head	list;
diff --git a/net/quic/timer.c b/net/quic/timer.c
index be47664622b2..24aed1590cf7 100644
--- a/net/quic/timer.c
+++ b/net/quic/timer.c
@@ -33,6 +33,34 @@ static void quic_timer_timeout(struct quic_timer *t, int type, int defer_bit,
 
 void quic_timer_sack_handler(struct sock *sk)
 {
+	struct quic_pnspace *space = quic_pnspace(sk, QUIC_CRYPTO_APP);
+	struct quic_inqueue *inq = quic_inq(sk);
+	struct quic_connection_close c = {};
+	gfp_t gfp = GFP_ATOMIC;
+
+	if (quic_is_closed(sk))
+		return;
+
+	if (inq->sack_flag == QUIC_SACK_FLAG_NONE) {
+		/* Idle timer expired, close the connection. */
+		quic_inq_event_recv(sk, QUIC_EVENT_CONNECTION_CLOSE, &c,
+				    sizeof(c), gfp);
+		quic_set_state(sk, QUIC_SS_CLOSED);
+
+		pr_debug("%s: idle timeout\n", __func__);
+		return;
+	}
+
+	if (inq->sack_flag == QUIC_SACK_FLAG_APP && space->sack_pending) {
+		space->need_sack = 1; /* Request APP-level ACK. */
+		space->sack_path = 0; /* Send ACK on active path. */
+		space->sack_pending = 0;
+	}
+
+	/* Transmit queued frames, including ACKs. */
+	quic_outq_transmit(sk, gfp);
+	inq->sack_flag = QUIC_SACK_FLAG_NONE; /* Start as idle timer. */
+	quic_timer_start(sk, QUIC_TIMER_IDLE, inq->timeout);
 }
 
 static void quic_timer_sack_timeout(struct timer_list *t)
-- 
2.47.1

