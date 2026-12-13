Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797120346;
	b=eF4K49mZDLFBjWQldau1BfA1FGR+CHEklI/c4r1XDRcMoq+Sj5LCzikI3EEJmHmFuq0+
	 NwH5MEppzZAdZCX8Euh2XyGW0USypzOj8+ojoQJNKu43FsuhV3jMuadh8vlio+5a2AMUC
	 wYJR2Etfz0Kf7h5RGv9TcnpABavc+3JjI0iUPSoLkTHUUkoVvBFfSUl4VtNj/nAcONCy3
	 xwQHAkufpspnyPaYKWnpOJuuqk7l6fyuixXi40vLyKH6IjizIb0HkslNKfFhboUv9mFuy
	 OP4AJOCEx1jnkn/4qsNZIc5prM+6hrGh7oRg8csojZkRUNY3X0dNx+eRVrFywvkmMZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797120346;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=gIeTBagiDLpBxKcDtBGVOXthRUGiX0b7pZnHGh9ENLI=;
	b=MdtygKr8wD4ETpWSwRxg7VJ2vKQ2LPfJFSuMx74sLszvtyYx588J6gJgw/rvzrw59vKi
	 ggjslNcJXIhLdfKfAgMQW63uyNzfw3xlkBVzzia+6ojzwq2NoBjzSs7ccOQ3dxQ5WhNSC
	 tOPEKn/5J5VUIC7E7RcsV7zjSRMHs88pGg9GgZOBQ/X1GpgR4eanPbth4cPLQbwPMbcC0
	 sa38L4q/gLwUGqXOydvDq6iWd7OLlMZk6EnAhwkMgsfB2QgLcyQ+NcV1jlYPqWSIAyQrZ
	 eInkFKg2fa5A9flbYqrSE6d7rQz7cBwg8bER+HbfGD2Ae07RQIog152xPG3UwrZ1x5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x9vWaLko;
	arc=none smtp.remote-ip=209.85.222.174
Received: from mail-qk1-f174.google.com (mail-qk1-f174.google.com [209.85.222.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DEC2606A329
	for <linux-cifs@vger.kernel.org>; Sun, 13 Dec 2026 00:05:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9DEC2606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x9vWaLko
Received: by mail-qk1-f174.google.com with SMTP id af79cd13be357-94b0361b7cfso43843285a.3
        for <linux-cifs@vger.kernel.org>; Sat, 12 Dec 2026 16:05:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797120343; x=1797725143; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=gIeTBagiDLpBxKcDtBGVOXthRUGiX0b7pZnHGh9ENLI=;
        b=x9vWaLkoFxGvbkjmZjePYgB/29E3Y4YoatJl6Zs20z7jOopmq3r9OYzHQ8r4Uu3BXZ
         o9keMqerIKIZ7X+8EFzVF3ZVxdhk/YJ2c62wENw0iqIXmIDS+x3STcOCs6pXsv4MmbTk
         vJdy7ks7CFlK9LOXu+jsawfi/EkTMFL/plNIJw48fMc2IlzKWWSRIzaGmIx7bWmVtGNc
         QhthmqghCTJo1yUQeRMiL2q3YabZVvecb9Kec3ew6K2tMXozY0IGw2G1yKuu0n/m1YHr
         2WJQIUQNpg5F/gxZCn8iEzIm93dTJkGOFhhK2W8astVYs4oZLcrP+m/WkyyZl3FG40oN
         LCBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797120343; x=1797725143;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gIeTBagiDLpBxKcDtBGVOXthRUGiX0b7pZnHGh9ENLI=;
        b=UK/bxcEflaraJDvjaTmfgLFGZOEEU41IGG0kNk0J0NNnSHNwLW9GRdFoR/dSXwrpGf
         1uAXEH+/5agTIF21dCvL2wukQyGFWurXvBEY4ZaOFZg28KGshHJDqHJQ28N4GZGBX77h
         p72QpkgvQ/r4xma75wW32pNJsqtxrbdARvKWy/G1JarJ9WOlXG6ZBNyTDTAjKuitGvwQ
         1G7aX4YpjQUfxhKencK6nEkp0FKOf4bHEKwIayQRcG6oiUrLzbUXpwOsfVmNrJLl3Yh5
         bGIGXyG9+IGtgFJUKpRtOGyy0dkIojgxqOzZBDQ5UOQU44OKaLyrkWFI76hVzyK+KroR
         g0yg==
X-Forwarded-Encrypted: i=1; AL+hErGIfq1ySqOkpATLbDh23/en0fijvSPw5mEn9qkb9P8D7GjmrQMphKC2dcZjoyTK2lYvlTzkHC7wBQvl@vger.kernel.org
X-Gm-Message-State: APuU4Z+h0EXPxMb9RcGap+j/5bP7gSzL02bdx+aVOxjwFi5BhXelMrlE
	nwQCE2PB0BGHVeuCC65WZcB/ZgDtdZqzvhJjblqOfHk2BPKZUEHEM87x
X-Gm-Gg: AZFdTZc3NXaYGnBe8lRJgM0TF+PQwRWxKn9Qwj60qo0HH2wiWrl4RCYveEqoFvj3fgI
	NQqKMzMF836dQjRt2Rc2E0Y2wb/NXQ2JWfFwcLb7dQbhPcg24dIRoLGqF7PFpRzC4FLk9BYnBIs
	RevlLi/rD6cUfvW5rHianKl2MkRW+Hogs7eugfP3OW3n45/og8wJ8TLCvMij/uwxzjDHkcx/laW
	OEn/aabSamDj7jOlv/VYm9BBzCiwbB6o/4HqVGhKAv0pj5+KTJLBFJUZeT2SJ40enygVmV/I5U5
	URyaGeeBFFIPJhNEw2xO2khLQQmsn/V++nMsyEy7FF4dqP7fVn1L7z7i56rZ6jMkYzjuvmyvXi9
	BEBOeKBmN5KKcdHPeqmLoTUOLcPws94o1MvhXO+ODW1ul7/Vp85eqOgqRrNI+uA1zUxVx8k3tgJ
	Zp3sfIMni0wyMiQmmO33uq36SELcc2O0WSKsn9mPE+WEOaZryGLNPoCQnKjbq3UUG+0AolvgcT9
	mRX1FNquoekIdf8VYsmAVjJl+th1clRFciCLyfi8tuufvKK1GHEMoNNCOUTruDEAyd+hVzyFJU8
	eDDWisk3aA3Rl4pIbUtbgF4MT3ozFmx4z1GbmOdE5hnq7k7bGz2R03ew0XvFypCRHJAsLIF2YBu
	q1DrPXHHxIyOQC7K5maUsbBxSn/TEBOjVn5Va5v17e9UApH6NnZ50Dv0WI2ix3CZxiFMBNNgHWX
	zjdUPFjVkAtNhdNLt6
X-Received: by 2002:a05:620a:12b1:b0:94b:989:bdf9 with SMTP id af79cd13be357-94b0989d021mr192251585a.21.1797120343284;
        Sat, 12 Dec 2026 16:05:43 -0800 (PST)
Received: from wsfd-netdev58.anl.eng.rdu2.dc.redhat.com ([66.187.232.140])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94c27323300sm19211685a.23.2026.12.12.16.05.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 16:05:42 -0800 (PST)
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
Subject: [PATCH net-next 04/15] quic: implement inqueue receiving and flow control
Date: Sat, 12 Dec 2026 19:03:49 -0500
Message-ID: <56ddce34c055da49c1836e3c474952840546a241.1797120240.git.lucien.xin@gmail.com>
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

This patch introduces 'quic_inqueue' to queue incoming QUIC frames for
reassembly and delivery to the socket layer.

The inqueue handles different frame types using separate internal
queues: one for handshake CRYPTO frames, another for application-level
STREAM frames, a dedicated queue for early data, and one for fully
reassembled messages ready for userspace delivery.

- handshake_list: for reassembling CRYPTO frames

- stream_list: for application-level STREAM frames

- early_list: for early data from STREAM frames

- recv_list: for fully reassembled messages ready for user read

When the kernel receives a QUIC packet via a UDP tunnel, it is parsed and
decrypted using previously introduced Packet APIs. The individual frames
are then processed via Frame APIs, where user data is extracted and queued
for reassembly in the appropriate list. Once a message is fully
reassembled, it is moved to the recv_list for the user to read.

Data path: UDP tunnel -> packet -> frame -> [inqueue] -> socket

Key APIs that manage the reassembly of QUIC frames from various internal
queues, facilitate their orderly delivery to the socket layer.

- quic_inq_handshake_recv(): Reassembles CRYPTO frames from
  handshake_list and enqueues complete data to recv_list.

- quic_inq_stream_recv(): Reassembles STREAM frames from stream_list
  and early_list, and enqueues complete data to recv_list.

- quic_inq_dgram_recv(): Directly enqueues DATAGRAM frames to recv_list.

- quic_inq_event_recv(): Builds event frames and enqueues them to
  recv_list.

The inqueue also supports flow control integration with the socket
layer. When userspace reads data via quic_recvmsg() in a later patch,
updated flow control frames (such as MAX_DATA or MAX_STREAM_DATA) are
generated and sent to inform the peer of newly available receive window
space.

- quic_inq_flow_control(): Sends MAX_DATA or MAX_STREAM_DATA frames to
  inform the peer of the updated receive window. Invoked when the user
  reads data in quic_recvmsg().

This patch also updates quic_outq_transmit_close() to queue a
QUIC_EVENT_CONNECTION_CLOSE event to userspace, and applies the new global
quic_default_param to the inq, outq, conn_id, path, and stream state during
quic_init_sock().

Signed-off-by: Xin Long <lucien.xin@gmail.com>
Signed-off-by: Pengtao He <hepengtao@xiaomi.com>
Signed-off-by: Yaroslav Syrytsia <me@ys.lc>
Signed-off-by: Ömer Mete Kaya <omermetekaya0@gmail.com>
Signed-off-by: Shardul Bankar <shardul.b@mpiricsoftware.com>
---
Sashiko:
  - Ignore the concern about using GFP_KERNEL in
    quic_outq_transmit_close(). This function is always called in process
    context, including when triggered from the TX path: the incoming packet
    is deferred to the socket backlog and scheduled to a workqueue before
    quic_outq_transmit_close() is invoked. Therefore, GFP_KERNEL is safe
    here.

  - Ignore the concern about integer overflow when setting sk->sk_rcvbuf in
    quic_inq_set_param(). p->max_data is validated to be <= S32_MAX / 4
    before it is used here, as enforced by a later patch. Therefore, the
    cast to int and multiplication by 4 cannot overflow.

  - Ignore the concern about window truncating the flow control window in
    quic_inq_flow_control().  inq->max_data is currently limited to
    S32_MAX / 4, and this limit is enforced when the value is set in a
    later patch.  Therefore, inq->max_data cannot exceed the range of u32
    here, so assigning it to window is safe.

  - Ignore the concern about dangling pointers in early_list when FIN
    arrives in quic_inq_stream_tail(). 1-RTT data can only be processed
    after the application RX key is set, at which point all frames are
    moved from early_list to recv_list in a later patch. Therefore,
    when the FIN arrives in 1-RTT data here, early_list is already empty.

  - Ignore the concern about non-stream frames being incorrectly modified
    in quic_inq_stream_tail(). All non-stream frames in recv_list have
    stream_id == -1, so they cannot match stream->id.  Therefore, this loop
    only clears frame->stream for frames belonging to the target stream and
    cannot corrupt non-stream frames.

  - Ignore the concern about a duplicate FIN being processed after the
    stream has already reached QUIC_STREAM_RECV_STATE_RECVD in
    quic_inq_stream_recv(). The caller doesn't call quic_inq_stream_recv()
    when the stream is already in the QUIC_STREAM_RECV_STATE_RECVD state,
    as enforced by a later patch. Therefore, a duplicate FIN cannot reach
    this code and cause an unbalanced quic_stream_put() or use-after-free.

  - Ignore the concern about the synchronous free of the ALPN buffer racing
    with RCU readers in quic_sock_destruct(). SOCK_RCU_FREE is always set
    in quic_init_sock() when creating the quic socket, ensuring that
    the socket and its associated data are not freed until after any RCU
    readers have completed.

  - Ignore the concerns about the QUIC encryption level values in
    quic_inq_handshake_tail() and quic_inq_event_recv(). In this
    implementation, QUIC_CRYPTO_APP is 0 and QUIC_CRYPTO_INITIAL is 1.
    Therefore, !frame->level correctly identifies QUIC_CRYPTO_APP frames,
    including New Session Ticket messages, and !pos->level correctly
    identifies application-level frames such as STREAM data. The checks do
    not incorrectly match Initial CRYPTO frames or exclude STREAM data.

  - Ignore the concern about the final size constraint being bypassed for
    in-order STREAM frames with FIN in quic_inq_stream_recv(). Before
    reaching quic_inq_stream_tail(), at start of quic_inq_stream_recv(),
    the code checks whether the frame is fully covered by the current
    receive offset. If the frame carries a FIN and the stream has already
    received data beyond its final offset, stream->recv.highest > off
    detects the violation and sets QUIC_TRANSPORT_ERROR_FINAL_SIZE.
    Therefore, a FIN cannot truncate the stream to a smaller final size
    or bypass the required final size validation.

  - Ignore the concern about stream_id being uninitialized in event frames.
    stream_id is unioned with offset in struct quic_frame, and
    quic_frame_alloc() initializes this field to -1. Therefore, non-stream
    event frames cannot accidentally match a valid stream->id, including
    stream ID 0.

  - Ignore the concern about truncated or subsequently dropped session
    tickets in quic_inq_handshake_tail(). We currently support accepting
    only one NewSessionTicket, so once a complete ticket is received,
    crypto->ticket_ready is intentionally set and subsequent ticket data
    is not processed. We may support accepting multiple ones in the future.

  - Ignore the concern about zero-length frames causing memory exhaustion
    or accounting mismatches. A zero-length STREAM frame without FIN, or
    a zero-length DATAGRAM frame, is not allowed and is rejected when
    processing the frame in a later patch. Therefore, these frames cannot
    be used to repeatedly queue frame metadata without accounting, and the
    described memory exhaustion does not apply.

  - Ignore the concern about sk_forward_alloc underflow in the receive
    memory accounting in quic_inq_stream_recv(). __sk_rmem_schedule()
    intentionally schedules the payload size, while quic_inq_rcharge()
    charges the full quic_frame_size(frame), including the struct
    quic_frame overhead. sk_forward_alloc is a signed credit/debit counter,
    so a small additional charge can temporarily make it negative and is
    covered by subsequent memory scheduling. This is valid socket memory
    accounting behavior and does not indicate an accounting invariant
    violation.

  - Ignore the concern about bytes overflowing in quic_inq_list_purge().
    The total bytes of frames queued on all inqueue lists cannot exceed
    sk->sk_rcvbuf, since each receive path checks the socket receive buffer
    limit before enqueuing a frame. Therefore, the accumulated bytes value
    remains within the valid signed integer range.

  - Ignore the concern about excessive CPU usage from the connection-wide
    stream_list traversal in quic_inq_stream_recv(). The current
    implementation intentionally uses a shared list for simplicity, and we
    have not observed this causing a performance or softirq lockup issue so
    far. If this becomes a scalability problem under high stream
    concurrency in the future, we can optimize the out-of-order queues to
    be managed per stream

  - Ignore the concern about internal events being lost when
    quic_inq_event_recv() fails. These events are best-effort notifications
    to userspace and are not required for maintaining the internal QUIC
    protocol state. If event allocation fails due to memory pressure or
    socket buffer limits, the event is intentionally dropped; userspace
    does not currently have a separate fallback notification mechanism for
    these failures.

  - Ignore the concern about purging unacknowledged outgoing STREAM frames
    and breaking retransmissions. quic_outq_list_purge() distinguishes
    between receive-side control frames and send-side frames, checking the
    corresponding stream state before purging. Receiving a FIN only updates
    stream->recv.state, so unacknowledged outgoing STREAM frames are
    retained for retransmission. The two halves of a bidirectional stream
    are handled independently.
---
 net/quic/Makefile   |   3 +-
 net/quic/frame.h    |  17 +
 net/quic/inqueue.c  | 744 ++++++++++++++++++++++++++++++++++++++++++++
 net/quic/inqueue.h  |  66 ++++
 net/quic/outqueue.c |   6 +
 net/quic/protocol.c |  20 ++
 net/quic/protocol.h |   1 +
 net/quic/socket.c   |  18 ++
 net/quic/socket.h   |   7 +
 9 files changed, 881 insertions(+), 1 deletion(-)
 create mode 100644 net/quic/inqueue.c
 create mode 100644 net/quic/inqueue.h

diff --git a/net/quic/Makefile b/net/quic/Makefile
index b399ddaa84e4..0f7efba6db5f 100644
--- a/net/quic/Makefile
+++ b/net/quic/Makefile
@@ -6,4 +6,5 @@
 obj-$(CONFIG_IP_QUIC) += quic.o
 
 quic-y := common.o family.o protocol.o socket.o stream.o connid.o path.o \
-	  cong.o pnspace.o crypto.o timer.o packet.o frame.o outqueue.o
+	  cong.o pnspace.o crypto.o timer.o packet.o frame.o outqueue.o \
+	  inqueue.o
diff --git a/net/quic/frame.h b/net/quic/frame.h
index ed1ebe7ce77f..1d255a29bd8a 100644
--- a/net/quic/frame.h
+++ b/net/quic/frame.h
@@ -192,6 +192,23 @@ static inline int quic_frame_size(struct quic_frame *frame)
 	return frame->bytes + sizeof(*frame);
 }
 
+/* Drop an already-received prefix from an RX frame: advance into shared skb
+ * data, or shift a copied kmalloc() buffer so data stays at the base for
+ * kfree(). Caller must guarantee overlap <= frame->len.
+ */
+static inline void quic_frame_rx_trim(struct quic_frame *frame, u16 overlap)
+{
+	if (frame->skb)
+		frame->data += overlap;
+	else
+		memmove(frame->data, frame->data + overlap,
+			frame->len - overlap);
+
+	frame->len -= overlap;
+	frame->bytes -= overlap;
+	frame->offset += overlap;
+}
+
 int quic_frame_stream_append(struct sock *sk, struct quic_frame *frame,
 			     struct quic_msginfo *info, bool pack);
 
diff --git a/net/quic/inqueue.c b/net/quic/inqueue.c
new file mode 100644
index 000000000000..d87fdc92c682
--- /dev/null
+++ b/net/quic/inqueue.c
@@ -0,0 +1,744 @@
+// SPDX-License-Identifier: GPL-2.0-or-later
+/* QUIC kernel implementation
+ * (C) Copyright Red Hat Corp. 2023
+ *
+ * This file is part of the QUIC kernel implementation
+ *
+ * Incoming frame queue management.
+ *
+ * Written or modified by:
+ *    Xin Long <lucien.xin@gmail.com>
+ */
+
+#include <net/proto_memory.h>
+
+#include "socket.h"
+
+/* Frees socket receive memory resources. */
+void quic_inq_data_rfree(int len, struct sock *sk)
+{
+	if (!len)
+		return;
+
+	atomic_sub(len, &sk->sk_rmem_alloc);
+	sk_mem_uncharge(sk, len);
+}
+
+/* Charges socket receive memory for new frame. */
+static void quic_inq_data_rcharge(int len, struct sock *sk)
+{
+	if (!len)
+		return;
+
+	atomic_add(len, &sk->sk_rmem_alloc);
+	sk_mem_charge(sk, len);
+}
+
+static void quic_inq_rfree(struct quic_frame *frame, struct sock *sk)
+{
+	quic_inq_data_rfree(quic_frame_size(frame), sk);
+}
+
+static void quic_inq_rcharge(struct quic_frame *frame, struct sock *sk)
+{
+	quic_inq_data_rcharge(quic_frame_size(frame), sk);
+}
+
+#define QUIC_INQ_RWND_SHIFT	4
+
+/* Update receive flow control windows and send MAX_DATA or MAX_STREAM_DATA
+ * frames if needed.
+ */
+void quic_inq_flow_control(struct sock *sk, struct quic_stream *stream,
+			   u32 bytes, gfp_t gfp)
+{
+	struct quic_pnspace *space = quic_pnspace(sk, QUIC_CRYPTO_APP);
+	struct quic_inqueue *inq = quic_inq(sk);
+	u8 frame, transmit = 0;
+	u64 max_bytes;
+	u32 window;
+
+	if (!bytes)
+		return;
+
+	inq->bytes += bytes; /* Account for bytes read at connection. */
+
+	 /* Check and update connection-level flow control. */
+	window = inq->max_data;
+	if (inq->bytes + window - inq->max_bytes <
+	    max_t(u32, 1, (window >> QUIC_INQ_RWND_SHIFT)))
+		goto stream_out;
+
+	/* Reduce window increment if memory pressure detected. */
+	if (sk_under_memory_pressure(sk))
+		window >>= 1;
+	if (inq->max_bytes >= inq->bytes + window)
+		goto stream_out;
+	frame = QUIC_FRAME_MAX_DATA;
+	max_bytes = inq->max_bytes;
+	inq->max_bytes = inq->bytes + window;
+	if (quic_outq_transmit_frame(sk, frame, inq, 0, true, gfp)) {
+		inq->max_bytes = max_bytes;
+		goto stream_out;
+	}
+	transmit = 1;
+
+stream_out:
+	if (!stream)
+		goto out;
+
+	stream->recv.bytes += bytes; /* Account for bytes read at stream. */
+
+	/* Check and update stream-level flow control. */
+	window = stream->recv.window;
+	if (stream->recv.state >= QUIC_STREAM_RECV_STATE_RECVD ||
+	    stream->recv.bytes + window - stream->recv.max_bytes <
+	    max_t(u32, 1, (window >> QUIC_INQ_RWND_SHIFT)))
+		goto out;
+
+	if (sk_under_memory_pressure(sk))
+		window >>= 1;
+	if (stream->recv.max_bytes >= stream->recv.bytes + window)
+		goto out;
+	frame = QUIC_FRAME_MAX_STREAM_DATA;
+	max_bytes = stream->recv.max_bytes;
+	stream->recv.max_bytes = stream->recv.bytes + window;
+	if (quic_outq_transmit_frame(sk, frame, stream, 0, true, gfp)) {
+		stream->recv.max_bytes = max_bytes;
+		goto out;
+	}
+	transmit = 1;
+
+out:
+	if (transmit) {
+		space->need_sack = 1; /* Bundle an ACK frame with it. */
+		quic_outq_transmit(sk, gfp);
+	}
+}
+
+/* Deliver stream frame in order. Returns true when all stream data has been
+ * delivered.
+ */
+static bool quic_inq_stream_tail(struct sock *sk, struct quic_stream *stream,
+				 struct quic_frame *frame, gfp_t gfp)
+{
+	struct quic_outqueue *outq = quic_outq(sk);
+	struct quic_inqueue *inq = quic_inq(sk);
+	struct quic_stream_update update = {};
+	bool fin = frame->stream_fin;
+	struct list_head *head;
+	u64 overlap;
+
+	/* Calculate overlap between stream's current recv offset and frame
+	 * offset.
+	 */
+	overlap = stream->recv.offset - frame->offset;
+	if (overlap) { /* Drop overlapping prefix and fix memory accounting. */
+		quic_frame_rx_trim(frame, overlap);
+		quic_inq_data_rfree(overlap, sk);
+	}
+	stream->recv.offset += frame->bytes; /* Advance receive offset. */
+
+	/* Queue frame for app delivery: early 0-RTT frames go to early_list,
+	 * moved to recv_list after handshake.
+	 */
+	head = &inq->recv_list;
+	if (frame->level && !quic_crypto(sk, QUIC_CRYPTO_APP)->recv_ready)
+		head = &inq->early_list;
+	else
+		inq->unread_bytes += frame->bytes;
+	frame->level = QUIC_CRYPTO_APP;
+	frame->stream_id = stream->id; /* Reuse frame->offset field. */
+	list_add_tail(&frame->list, head);
+	if (!fin)
+		goto out;
+
+	/* Notify that the stream has been fully received. */
+	update.id = stream->id;
+	update.state = QUIC_STREAM_RECV_STATE_RECVD;
+	update.finalsz = stream->recv.offset;
+	quic_inq_event_recv(sk, QUIC_EVENT_STREAM_UPDATE, &update,
+			    sizeof(update), gfp);
+	/* rfc9000#section-3.2:
+	 *
+	 * Once all data for the stream has been received, the receiving part
+	 * enters the "Data Recvd" state.
+	 */
+	stream->recv.state = update.state;
+	stream->recv.finalsz = update.finalsz;
+
+	/* Detach stream from recv_list frames and purge from stream_list. */
+	list_for_each_entry(frame, head, list) {
+		if (frame->stream_id == stream->id)
+			frame->stream = NULL;
+	}
+	quic_inq_list_purge(sk, &inq->stream_list, stream);
+	/* Purge outgoing recv control frames (e.g. MAX_STREAM_DATA) that
+	 * reference this stream, to prevent use-after-free on ACK.
+	 */
+	quic_outq_list_purge(sk, &outq->transmitted_list, stream);
+	quic_outq_list_purge(sk, &outq->control_list, stream);
+	/* Release stream and update limits for new streams. */
+	quic_stream_put(quic_streams(sk), stream, quic_is_serv(sk), false);
+
+out:
+	sk->sk_data_ready(sk); /* Notify socket that data is available. */
+	return fin;
+}
+
+#define QUIC_RCVBUF_OOO_LIMIT(sk)	((sk)->sk_rcvbuf / 4 * 3)
+/* Max distance of buffered CRYPTO data from the in-order point, per level. */
+#define QUIC_INQ_CRYPTO_OOO_MAX		(256 * 1024)
+
+/* Process an incoming QUIC stream frame.
+ *
+ * Validates memory limits, flow control limits, and deduplicates before
+ * queuing.  Inserts frame either in-order or out-of-order depending on stream
+ * state.
+ *
+ * Returns 0 on success, -ENOBUFS if memory/flow limits are hit, or -EINVAL on
+ * protocol violation.
+ */
+int quic_inq_stream_recv(struct sock *sk, struct quic_frame *frame,
+			 gfp_t gfp)
+{
+	u64 offset = frame->offset, off, highest = 0;
+	struct quic_stream *stream = frame->stream;
+	struct quic_inqueue *inq = quic_inq(sk);
+	struct quic_stream_update update = {};
+	struct net *net = sock_net(sk);
+	int rcvbuf = sk->sk_rcvbuf;
+	s64 stream_id = stream->id;
+	struct list_head *head;
+	struct quic_frame *pos;
+	bool size_known;
+
+	/* The final size is known in every state past RECV. */
+	size_known = (stream->recv.state >= QUIC_STREAM_RECV_STATE_SIZE_KNOWN);
+	off = offset + frame->bytes;
+
+	/* rfc9000#section-4.5:
+	 *
+	 * Once a final size for a stream is known, it cannot change.  If a
+	 * RESET_STREAM or STREAM frame is received indicating a change in the
+	 * final size for the stream, an endpoint SHOULD respond with an error
+	 * of type FINAL_SIZE_ERROR.
+	 */
+	if (frame->stream_fin) {
+		if (off < stream->recv.highest ||
+		    (size_known && stream->recv.finalsz != off)) {
+			frame->errcode = QUIC_TRANSPORT_ERROR_FINAL_SIZE;
+			return -EINVAL;
+		}
+	}
+
+	/* Discard duplicate frames that are fully covered by the current
+	 * receive offset.  However, do not discard if this frame carries a FIN
+	 * and the stream has not yet received any FIN, to ensure proper
+	 * handling of stream termination.
+	 */
+	if (stream->recv.offset >= off) {
+		if (size_known || !frame->stream_fin) {
+			quic_frame_put(frame);
+			return 0;
+		}
+	}
+
+	if (off > stream->recv.highest) { /* Beyond current highest seen. */
+		/* rfc9000#section-4.1:
+		 *
+		 * A receiver MUST close the connection with an error of type
+		 * FLOW_CONTROL_ERROR if the sender violates the advertised
+		 * connection or stream data limits.
+		 */
+		highest = off - stream->recv.highest;
+		/* Beyond previous highest offset. */
+		if (inq->highest + highest > inq->max_bytes ||
+		    stream->recv.highest + highest > stream->recv.max_bytes) {
+			frame->errcode = QUIC_TRANSPORT_ERROR_FLOW_CONTROL;
+			return -ENOBUFS;
+		}
+		/* Check for violation of known final size (protocol error). */
+		if (size_known && off > stream->recv.finalsz) {
+			frame->errcode = QUIC_TRANSPORT_ERROR_FINAL_SIZE;
+			return -EINVAL;
+		}
+	}
+
+	if (stream->recv.state >= QUIC_STREAM_RECV_STATE_RECVD ||
+	    (!frame->bytes && !frame->stream_fin)) {
+		quic_frame_put(frame);
+		return 0;
+	}
+
+	/* Restrict out-of-order buffering to a smaller one . */
+	if (stream->recv.offset < offset)
+		rcvbuf = QUIC_RCVBUF_OOO_LIMIT(sk);
+	if (sk_rmem_alloc_get(sk) + frame->bytes > rcvbuf ||
+	    !__sk_rmem_schedule(sk, frame->bytes, false)) {
+		QUIC_INC_STATS(net, QUIC_MIB_FRM_RCVBUFDROP);
+		return -ENOBUFS;
+	}
+
+	if (!stream->recv.highest) { /* Notify first data on stream. */
+		update.id = stream->id;
+		update.state = QUIC_STREAM_RECV_STATE_RECV;
+		quic_inq_event_recv(sk, QUIC_EVENT_STREAM_UPDATE, &update,
+				    sizeof(update), gfp);
+	}
+	head = &inq->stream_list;
+	if (stream->recv.offset < offset) { /* Out-of-order: insert in order. */
+		list_for_each_entry(pos, head, list) {
+			if (pos->stream->id < stream_id)
+				continue;
+			if (pos->stream->id > stream_id) {
+				head = &pos->list;
+				break;
+			}
+			if (pos->offset > offset) {
+				head = &pos->list;
+				break;
+			}
+			if (pos->offset + pos->bytes >= offset + frame->bytes &&
+			    (pos->stream_fin || !frame->stream_fin)) {
+				/* Duplicate or overlapping frame.  Keep if it
+				 * has FIN while the other does not.
+				 */
+				quic_frame_put(frame);
+				return 0;
+			}
+		}
+
+		if (!frame->stream_fin || size_known)
+			goto add;
+
+		/* Notify that the stream has known the final size. */
+		update.id = stream->id;
+		update.state = QUIC_STREAM_RECV_STATE_SIZE_KNOWN;
+		update.finalsz = off;
+		quic_inq_event_recv(sk, QUIC_EVENT_STREAM_UPDATE, &update,
+				    sizeof(update), gfp);
+
+		/* rfc9000#section-3.2:
+		 *
+		 * When a STREAM frame with a FIN bit is received, the final
+		 * size of the stream is known; The receiving part of the
+		 * stream then enters the "Size Known" state.
+		 */
+		stream->recv.state = update.state;
+		stream->recv.finalsz = update.finalsz;
+add:
+		quic_inq_rcharge(frame, sk);
+		list_add_tail(&frame->list, head);
+		stream->recv.frags++;
+		inq->highest += highest;
+		stream->recv.highest += highest;
+		return 0;
+	}
+
+	/* In-order: directly handled and queued. */
+	quic_inq_rcharge(frame, sk);
+	inq->highest += highest;
+	stream->recv.highest += highest;
+	if (quic_inq_stream_tail(sk, stream, frame, gfp) || !stream->recv.frags)
+		return 0;
+
+	/* Check the buffered frames list and merge any frames contiguous with
+	 * the current stream offset to maintain ordered data delivery.
+	 */
+	list_for_each_entry_safe(frame, pos, head, list) {
+		if (frame->stream->id < stream_id)
+			continue;
+		if (frame->stream->id > stream_id)
+			break;
+		if (frame->offset > stream->recv.offset)
+			break;
+		list_del(&frame->list);
+		stream->recv.frags--;
+		if (stream->recv.offset >= frame->offset + frame->bytes &&
+		    !frame->stream_fin) {
+			/* Duplicate frame. Do not discard if it has FIN. */
+			quic_inq_rfree(frame, sk);
+			quic_frame_put(frame);
+			continue;
+		}
+		if (quic_inq_stream_tail(sk, stream, frame, gfp))
+			break;
+	}
+	return 0;
+}
+
+/* Purge frames from an inq list: only those for a given stream, or all if
+ * stream is NULL.
+ */
+void quic_inq_list_purge(struct sock *sk, struct list_head *head,
+			 struct quic_stream *stream)
+{
+	struct quic_inqueue *inq = quic_inq(sk);
+	struct quic_frame *frame, *next;
+	int len = 0, bytes = 0;
+
+	list_for_each_entry_safe(frame, next, head, list) {
+		if (stream && frame->stream != stream)
+			continue;
+		list_del(&frame->list);
+		len += quic_frame_size(frame);
+		bytes += frame->bytes - frame->read_offset;
+		quic_frame_put(frame);
+	}
+	if (head == &inq->recv_list)
+		inq->unread_bytes -= bytes;
+	quic_inq_data_rfree(len, sk);
+}
+
+/* Handle in-order crypto (handshake) frame delivery.
+ *
+ * Similar to quic_inq_stream_tail(), but with special handling for New Session
+ * Ticket Message in crypto frame (level == 0). Tickets are saved in
+ * quic_ticket() and exposed to userspace via getsockopt().
+ */
+static void quic_inq_handshake_tail(struct sock *sk, struct quic_frame *frame,
+				    gfp_t gfp)
+{
+	struct quic_crypto *crypto = quic_crypto(sk, frame->level);
+	struct quic_data *ticket = quic_ticket(sk);
+	struct quic_inqueue *inq = quic_inq(sk);
+	u64 overlap, type, length;
+	struct list_head *head;
+	struct quic_frame *pos;
+	u32 len;
+	u8 *p;
+
+	overlap = crypto->recv_offset - frame->offset;
+	if (overlap) {
+		quic_frame_rx_trim(frame, overlap);
+		quic_inq_data_rfree(overlap, sk);
+	}
+	crypto->recv_offset += frame->bytes;
+
+	if (frame->level) {
+		/* For handshake messages, insert frame before any data/event
+		 * frames.
+		 */
+		head = &inq->recv_list;
+		list_for_each_entry(pos, head, list) {
+			if (!pos->level) {
+				head = &pos->list;
+				break;
+			}
+		}
+
+		inq->unread_bytes += frame->bytes;
+		frame->offset = -1; /* Reset for stream ID reuse. */
+		list_add_tail(&frame->list, head);
+		sk->sk_data_ready(sk);
+		return;
+	}
+
+	/* Special handling for New Session Ticket Message (level == 0). */
+	if (!crypto->ticket_ready &&
+	    crypto->recv_offset <= QUIC_TICKET_MAX_LEN &&
+	    crypto->recv_offset == ticket->len + frame->bytes) {
+		/* Append received frame data to ticket buffer. On failure,
+		 * abandon ticket assembly and suppress further processing to
+		 * avoid using a partial or corrupted ticket.
+		 */
+		if (quic_data_append(ticket, frame->data, frame->bytes, gfp)) {
+			pr_debug("%s: offset: %llu, len: %u\n", __func__,
+				 crypto->recv_offset, frame->bytes);
+			quic_data_free(ticket);
+			goto out;
+		}
+
+		if (ticket->len < 4)
+			goto out;
+		/* Parse TLS message if ≥4-byte header available */
+		p = ticket->data;
+		len = ticket->len;
+		quic_get_int(&p, &len, &type, 1);
+		quic_get_int(&p, &len, &length, 3);
+
+		if (ticket->len < length + 4)
+			goto out;
+		/* Full TLS message available; mark ticket ready. */
+		crypto->ticket_ready = 1;
+		/* Notify userspace with the full ticket message. Applications
+		 * can receive it via NEW_SESSION_TICKET event or getsockopt().
+		 */
+		quic_inq_event_recv(sk, QUIC_EVENT_NEW_SESSION_TICKET,
+				    ticket->data, ticket->len, gfp);
+	}
+out:
+	quic_inq_rfree(frame, sk);
+	quic_frame_put(frame); /* Copied to ticket buffer; release frame. */
+}
+
+#define TLS_MT_NEW_SESSION_TICKET	4
+#define TLS_MT_KEY_UPDATE		24
+#define TLS_ALERT_UNEXPECTED_MESSAGE	10
+
+/* Process an incoming QUIC crypto (handshake) frame.
+ *
+ * This function behaves similarly to quic_inq_stream_recv(), but operates on
+ * different crypto levels instead of streams.
+ *
+ * Returns: 0 on success, -ENOBUFS if buffer limits are exceeded, or -EINVAL on
+ * protocol violation.
+ */
+int quic_inq_handshake_recv(struct sock *sk, struct quic_frame *frame,
+			    gfp_t gfp)
+{
+	u64 offset = frame->offset, crypto_offset;
+	struct quic_inqueue *inq = quic_inq(sk);
+	int rcvbuf = sk->sk_rcvbuf;
+	struct quic_crypto *crypto;
+	u8 level = frame->level;
+	struct list_head *head;
+	struct quic_frame *pos;
+
+	crypto = quic_crypto(sk, level);
+	crypto_offset = crypto->recv_offset;
+	pr_debug("%s: recv_offset: %llu, offset: %llu, level: %u, len: %u\n",
+		 __func__, crypto_offset, offset, level, frame->bytes);
+
+	if (crypto_offset >= offset + frame->bytes) {
+		quic_frame_put(frame);
+		return 0;
+	}
+
+	/* rfc9001#section-4.1.3: no new data at a previous level. */
+	if ((level == QUIC_CRYPTO_INITIAL &&
+	     quic_crypto(sk, QUIC_CRYPTO_HANDSHAKE)->recv_ready) ||
+	    (level == QUIC_CRYPTO_HANDSHAKE &&
+	     quic_crypto(sk, QUIC_CRYPTO_APP)->recv_ready)) {
+		frame->errcode = QUIC_TRANSPORT_ERROR_PROTOCOL_VIOLATION;
+		return -EINVAL;
+	}
+
+	/* rfc9001#section-4.4, section-6: post-handshake, a server accepts no
+	 * 1-RTT CRYPTO; a client only NewSessionTicket.
+	 */
+	if (level == QUIC_CRYPTO_APP &&
+	    (quic_is_serv(sk) ||
+	     (!offset && frame->data[0] != TLS_MT_NEW_SESSION_TICKET))) {
+		frame->errcode = QUIC_TRANSPORT_ERROR_PROTOCOL_VIOLATION;
+		if (!offset && frame->data[0] == TLS_MT_KEY_UPDATE)
+			frame->errcode = QUIC_TRANSPORT_ERROR_CRYPTO +
+					 TLS_ALERT_UNEXPECTED_MESSAGE;
+		return -EINVAL;
+	}
+
+	if (crypto_offset < offset)
+		rcvbuf = QUIC_RCVBUF_OOO_LIMIT(sk);
+	if (sk_rmem_alloc_get(sk) + frame->bytes > rcvbuf ||
+	    !__sk_rmem_schedule(sk, frame->bytes, false)) {
+		/* rfc9000#section-7.5:
+		 *
+		 * If an endpoint's buffer is exceeded during the handshake, it
+		 * can expand its buffer temporarily to complete the handshake.
+		 * If an endpoint does not expand its buffer, it MUST close the
+		 * connection with a CRYPTO_BUFFER_EXCEEDED error code.
+		 */
+		QUIC_INC_STATS(sock_net(sk), QUIC_MIB_FRM_RCVBUFDROP);
+		frame->errcode = QUIC_TRANSPORT_ERROR_CRYPTO_BUF_EXCEEDED;
+		return -ENOBUFS;
+	}
+
+	head = &inq->handshake_list;
+	if (offset > crypto_offset) {
+		/* offset < 2^62 and bytes < 2^16: no overflow. */
+		if (offset + frame->bytes - crypto_offset >
+		    QUIC_INQ_CRYPTO_OOO_MAX) {
+			frame->errcode =
+				QUIC_TRANSPORT_ERROR_CRYPTO_BUF_EXCEEDED;
+			return -ENOBUFS;
+		}
+		list_for_each_entry(pos, head, list) {
+			if (pos->level < level)
+				continue;
+			if (pos->level > level) {
+				head = &pos->list;
+				break;
+			}
+			if (pos->offset > offset) {
+				head = &pos->list;
+				break;
+			}
+			if (pos->offset + pos->bytes >= offset + frame->bytes) {
+				quic_frame_put(frame);
+				return 0;
+			}
+		}
+		quic_inq_rcharge(frame, sk);
+		list_add_tail(&frame->list, head);
+		return 0;
+	}
+
+	quic_inq_rcharge(frame, sk);
+	quic_inq_handshake_tail(sk, frame, gfp);
+
+	list_for_each_entry_safe(frame, pos, head, list) {
+		if (frame->level < level)
+			continue;
+		if (frame->level > level)
+			break;
+		if (frame->offset > crypto->recv_offset)
+			break;
+		list_del(&frame->list);
+		if (crypto->recv_offset >= frame->offset + frame->bytes) {
+			quic_inq_rfree(frame, sk);
+			quic_frame_put(frame);
+			continue;
+		}
+		quic_inq_handshake_tail(sk, frame, gfp);
+	}
+	return 0;
+}
+
+/* Populate transport parameters from inqueue. */
+void quic_inq_get_param(struct sock *sk, struct quic_transport_param *p)
+{
+	struct quic_inqueue *inq = quic_inq(sk);
+
+	if (p->remote)
+		return;
+
+	p->disable_compatible_version = inq->disable_compatible_version;
+	p->disable_1rtt_encryption = inq->disable_1rtt_encryption;
+	p->max_datagram_frame_size = inq->max_datagram_frame_size;
+	p->max_udp_payload_size = inq->max_udp_payload_size;
+	p->ack_delay_exponent = inq->ack_delay_exponent;
+	p->max_idle_timeout = inq->max_idle_timeout;
+	p->grease_quic_bit = inq->grease_quic_bit;
+	p->stateless_reset = inq->stateless_reset;
+	p->max_ack_delay = inq->max_ack_delay;
+	p->max_data = inq->max_data;
+}
+
+/* Configure inqueue from transport parameters. */
+void quic_inq_set_param(struct sock *sk, struct quic_transport_param *p)
+{
+	struct quic_inqueue *inq = quic_inq(sk);
+
+	if (p->remote) {
+		if (p->max_idle_timeout &&
+		    (!inq->max_idle_timeout ||
+		     p->max_idle_timeout < inq->max_idle_timeout))
+			inq->timeout = p->max_idle_timeout;
+
+		if (inq->disable_1rtt_encryption && p->disable_1rtt_encryption)
+			quic_packet(sk)->taglen = 0;
+		return;
+	}
+
+	inq->disable_compatible_version = !!p->disable_compatible_version;
+	inq->disable_1rtt_encryption = !!p->disable_1rtt_encryption;
+	inq->max_datagram_frame_size = p->max_datagram_frame_size;
+	inq->max_udp_payload_size = p->max_udp_payload_size;
+	inq->ack_delay_exponent = p->ack_delay_exponent;
+	inq->max_idle_timeout = p->max_idle_timeout;
+	inq->grease_quic_bit = !!p->grease_quic_bit;
+	inq->stateless_reset = !!p->stateless_reset;
+	inq->max_ack_delay = p->max_ack_delay;
+	inq->max_data = p->max_data;
+
+	inq->timeout = inq->max_idle_timeout;
+	inq->max_bytes = inq->max_data;
+	if (!(sk->sk_userlocks & SOCK_RCVBUF_LOCK))
+		WRITE_ONCE(sk->sk_rcvbuf, (int)p->max_data * 4);
+}
+
+/* Process an incoming QUIC event and handle it for delivery. */
+int quic_inq_event_recv(struct sock *sk, u8 event, void *data, u32 len,
+			gfp_t gfp)
+{
+	struct quic_inqueue *inq = quic_inq(sk);
+	struct quic_frame *frame, *pos;
+	struct list_head *head;
+	u8 *p;
+
+	if (!event || event >= QUIC_EVENT_MAX)
+		return -EINVAL;
+
+	if (!(quic_inq(sk)->events & BIT(event)))
+		return 0;  /* Event type not subscribed by user. */
+
+	if (sk_rmem_alloc_get(sk) + 1 + len > sk->sk_rcvbuf ||
+	    !__sk_rmem_schedule(sk, 1 + len, false)) {
+		pr_debug("%s: nobuf: %u, len: %u\n", __func__, event, len);
+		return -ENOBUFS;
+	}
+
+	frame = quic_frame_alloc(1 + len, NULL, gfp);
+	if (!frame) {
+		pr_debug("%s: nomem: %u, len: %u\n", __func__, event, len);
+		return -ENOMEM;
+	}
+	p = quic_put_data(frame->data, &event, 1);
+	quic_put_data(p, data, len);
+	frame->event = 1; /* Mark this frame as an event. */
+	frame->bytes = frame->len;
+
+	/* Insert event frame ahead of stream or dgram data. */
+	head = &inq->recv_list;
+	list_for_each_entry(pos, head, list) {
+		if (!pos->level && !pos->event) {
+			head = &pos->list;
+			break;
+		}
+	}
+	quic_inq_rcharge(frame, sk);
+	inq->unread_bytes += frame->bytes;
+	list_add_tail(&frame->list, head);
+	sk->sk_data_ready(sk);
+	return 0;
+}
+
+/* Process an incoming QUIC datagram frame. */
+int quic_inq_dgram_recv(struct sock *sk, struct quic_frame *frame)
+{
+	struct quic_inqueue *inq = quic_inq(sk);
+	struct list_head *head;
+
+	if (sk_rmem_alloc_get(sk) + frame->bytes > sk->sk_rcvbuf ||
+	    !__sk_rmem_schedule(sk, frame->bytes, false)) {
+		QUIC_INC_STATS(sock_net(sk), QUIC_MIB_FRM_RCVBUFDROP);
+		return -ENOBUFS;
+	}
+
+	quic_inq_rcharge(frame, sk);
+	frame->dgram = 1; /* Mark frame as datagram for delivery. */
+
+	/* Queue frame for app delivery: early 0-RTT frames go to early_list,
+	 * moved to recv_list after handshake.
+	 */
+	head = &inq->recv_list;
+	if (frame->level && !quic_crypto(sk, QUIC_CRYPTO_APP)->recv_ready)
+		head = &inq->early_list;
+	else
+		inq->unread_bytes += frame->bytes;
+	frame->level = QUIC_CRYPTO_APP;
+	list_add_tail(&frame->list, head);
+	sk->sk_data_ready(sk);
+	return 0;
+}
+
+void quic_inq_init(struct sock *sk)
+{
+	struct quic_inqueue *inq = quic_inq(sk);
+
+	INIT_LIST_HEAD(&inq->handshake_list);
+	INIT_LIST_HEAD(&inq->stream_list);
+	INIT_LIST_HEAD(&inq->early_list);
+	INIT_LIST_HEAD(&inq->recv_list);
+}
+
+void quic_inq_free(struct sock *sk)
+{
+	struct quic_inqueue *inq = quic_inq(sk);
+
+	quic_inq_list_purge(sk, &inq->handshake_list, NULL);
+	quic_inq_list_purge(sk, &inq->stream_list, NULL);
+	quic_inq_list_purge(sk, &inq->early_list, NULL);
+	quic_inq_list_purge(sk, &inq->recv_list, NULL);
+}
diff --git a/net/quic/inqueue.h b/net/quic/inqueue.h
new file mode 100644
index 000000000000..8e36fdcf8ac4
--- /dev/null
+++ b/net/quic/inqueue.h
@@ -0,0 +1,66 @@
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
+enum {
+	QUIC_SACK_FLAG_NONE, /* No SACK pending (idle timeout) */
+	QUIC_SACK_FLAG_XMIT, /* Send previously queued SACK frames */
+	QUIC_SACK_FLAG_APP,  /* Generate and send new APP-level SACK frames */
+};
+
+struct quic_inqueue {
+	struct list_head handshake_list; /* CRYPTO frames awaiting reassembly */
+	struct list_head stream_list;    /* STREAM frames awaiting reassembly */
+	struct list_head early_list;     /* 0-RTT STREAM and DATAGRAM frames */
+	struct list_head recv_list;      /* Frames ready for user delivery */
+
+	/* Flow Control */
+	u64 max_bytes;  /* Maximum data allowed to be received */
+	u64 bytes;      /* Data already read by the application */
+
+	u8 sack_flag:2; /* SACK timer handling flag; See QUIC_SACK_FLAG_* */
+
+	/* Transport Parameters (local) */
+	u8 disable_compatible_version:1; /* rfc9368#section-3 */
+	/* draft-banks-quic-disable-encryption#section-2.1 */
+	u8 disable_1rtt_encryption:1;
+	u8 grease_quic_bit:1;  /* rfc9287.html#section-3 */
+	u8 stateless_reset:1;  /* rfc9000#section-18.2 */
+	u8 ack_delay_exponent; /* rfc9000#section-18.2 */
+	u16 max_datagram_frame_size; /* rfc9000#section-18.2 */
+	u16 max_udp_payload_size;    /* rfc9000#section-18.2 */
+	u32 max_idle_timeout;        /* rfc9000#section-18.2 */
+	u32 max_ack_delay;           /* rfc9000#section-18.2 */
+	u64 max_data;                /* rfc9000#section-18.2 */
+	u64 highest; /* Highest received offset across all streams */
+
+	u32 unread_bytes; /* Payload bytes ready for reading */
+	u32 timeout;      /* Idle timeout duration */
+	u32 version;      /* Original used QUIC version */
+	u32 events;       /* Event bitmask for notifications */
+};
+
+int quic_inq_event_recv(struct sock *sk, u8 event, void *data, u32 len,
+			gfp_t gfp);
+int quic_inq_handshake_recv(struct sock *sk, struct quic_frame *frame,
+			    gfp_t gfp);
+int quic_inq_stream_recv(struct sock *sk, struct quic_frame *frame,
+			 gfp_t gfp);
+int quic_inq_dgram_recv(struct sock *sk, struct quic_frame *frame);
+
+void quic_inq_list_purge(struct sock *sk, struct list_head *head,
+			 struct quic_stream *stream);
+void quic_inq_data_rfree(int len, struct sock *sk);
+
+void quic_inq_flow_control(struct sock *sk, struct quic_stream *stream,
+			   u32 bytes, gfp_t gfp);
+void quic_inq_get_param(struct sock *sk, struct quic_transport_param *p);
+void quic_inq_set_param(struct sock *sk, struct quic_transport_param *p);
+void quic_inq_init(struct sock *sk);
+void quic_inq_free(struct sock *sk);
diff --git a/net/quic/outqueue.c b/net/quic/outqueue.c
index 738840485f43..fae46c444050 100644
--- a/net/quic/outqueue.c
+++ b/net/quic/outqueue.c
@@ -647,8 +647,14 @@ void quic_outq_transmit_probe(struct sock *sk, gfp_t gfp)
 void quic_outq_transmit_close(struct sock *sk, u8 type, u32 errcode, u8 level)
 {
 	struct quic_outqueue *outq = quic_outq(sk);
+	struct quic_connection_close c = {};
 	gfp_t gfp = GFP_KERNEL;
 
+	c.errcode = errcode;
+	c.frame = type;
+	quic_inq_event_recv(sk, QUIC_EVENT_CONNECTION_CLOSE, &c, sizeof(c),
+			    gfp);
+
 	outq->close_errcode = errcode;
 	outq->close_frame = type;
 
diff --git a/net/quic/protocol.c b/net/quic/protocol.c
index 3b4c30b43e36..a510f2ad2663 100644
--- a/net/quic/protocol.c
+++ b/net/quic/protocol.c
@@ -20,6 +20,7 @@
 
 static unsigned int quic_net_id __read_mostly;
 
+struct quic_transport_param quic_default_param __read_mostly;
 struct kmem_cache *quic_frame_cachep __read_mostly;
 struct percpu_counter quic_sockets_allocated;
 struct workqueue_struct *quic_wq;
@@ -127,6 +128,23 @@ static void quic_net_proc_exit(struct net *net)
 }
 #endif
 
+static void quic_transport_param_init(void)
+{
+	struct quic_transport_param *p = &quic_default_param;
+
+	p->max_udp_payload_size = QUIC_MAX_UDP_PAYLOAD;
+	p->ack_delay_exponent = QUIC_DEF_ACK_DELAY_EXPONENT;
+	p->max_ack_delay = QUIC_DEF_ACK_DELAY;
+	p->active_connection_id_limit = QUIC_CONN_ID_DEF;
+	p->max_idle_timeout = QUIC_DEF_IDLE_TIMEOUT;
+	p->max_data = (u64)QUIC_PATH_MAX_PMTU * 32;
+	p->max_stream_data_bidi_local = (u64)QUIC_PATH_MAX_PMTU * 16;
+	p->max_stream_data_bidi_remote = (u64)QUIC_PATH_MAX_PMTU * 16;
+	p->max_stream_data_uni = (u64)QUIC_PATH_MAX_PMTU * 16;
+	p->max_streams_bidi = QUIC_DEF_STREAMS;
+	p->max_streams_uni = QUIC_DEF_STREAMS;
+}
+
 static const struct proto_ops quic_proto_ops = {
 	.family		   = PF_INET,
 	.owner		   = THIS_MODULE,
@@ -339,6 +357,8 @@ static __init int quic_init(void)
 	sysctl_quic_wmem[1] = 16 * 1024;
 	sysctl_quic_wmem[2] = max(64 * 1024, max_share);
 
+	quic_transport_param_init();
+
 	quic_frame_cachep =
 		kmem_cache_create("quic_frame", sizeof(struct quic_frame),
 				  0, SLAB_HWCACHE_ALIGN | SLAB_ACCOUNT, NULL);
diff --git a/net/quic/protocol.h b/net/quic/protocol.h
index f9c1553fc047..3049ffaacd06 100644
--- a/net/quic/protocol.h
+++ b/net/quic/protocol.h
@@ -8,6 +8,7 @@
  *    Xin Long <lucien.xin@gmail.com>
  */
 
+extern struct quic_transport_param quic_default_param __read_mostly;
 extern struct kmem_cache *quic_frame_cachep __read_mostly;
 extern struct percpu_counter quic_sockets_allocated;
 
diff --git a/net/quic/socket.c b/net/quic/socket.c
index 7174d83dbc96..6a99e6ed4d79 100644
--- a/net/quic/socket.c
+++ b/net/quic/socket.c
@@ -358,6 +358,19 @@ static void quic_write_space(struct sock *sk)
 	rcu_read_unlock();
 }
 
+static void quic_sock_apply_transport_param(struct sock *sk,
+					    struct quic_transport_param *p)
+{
+	struct quic_conn_id_set *id_set =
+		p->remote ? quic_source(sk) : quic_dest(sk);
+
+	quic_inq_set_param(sk, p);
+	quic_outq_set_param(sk, p);
+	quic_conn_id_set_param(id_set, p);
+	quic_path_set_param(quic_paths(sk), p);
+	quic_stream_set_param(quic_streams(sk), p, quic_is_serv(sk));
+}
+
 static void quic_crypto_free_work(struct work_struct *w)
 {
 	struct quic_crypto *crypto = container_of(w, struct quic_crypto, work);
@@ -388,6 +401,7 @@ static void quic_sock_destruct(struct sock *sk)
 
 static int quic_init_sock(struct sock *sk)
 {
+	struct quic_transport_param *p = &quic_default_param;
 	struct quic_pnspace *space;
 	struct quic_crypto *crypto;
 	u8 i;
@@ -406,7 +420,10 @@ static int quic_init_sock(struct sock *sk)
 	quic_path_init(quic_paths(sk));
 	quic_cong_init(quic_cong(sk));
 
+	quic_sock_apply_transport_param(sk, p);
+
 	quic_outq_init(sk);
+	quic_inq_init(sk);
 	quic_timer_init(sk);
 	quic_packet_init(sk);
 
@@ -443,6 +460,7 @@ static void quic_destroy_sock(struct sock *sk)
 	u8 i;
 
 	quic_outq_free(sk);
+	quic_inq_free(sk);
 	quic_timer_free(sk);
 	quic_packet_free(sk);
 
diff --git a/net/quic/socket.h b/net/quic/socket.h
index 4d82027aa1fd..57cd974ce0ca 100644
--- a/net/quic/socket.h
+++ b/net/quic/socket.h
@@ -25,6 +25,7 @@
 
 #include "protocol.h"
 #include "outqueue.h"
+#include "inqueue.h"
 #include "timer.h"
 
 extern struct proto quic_prot;
@@ -99,6 +100,7 @@ struct quic_sock {
 	struct quic_crypto		*crypto[QUIC_CRYPTO_MAX];
 
 	struct quic_outqueue		outq;
+	struct quic_inqueue		inq;
 	struct quic_packet		packet;
 	struct quic_timer		timers[QUIC_TIMER_MAX];
 };
@@ -183,6 +185,11 @@ static inline struct quic_outqueue *quic_outq(const struct sock *sk)
 	return &quic_sk(sk)->outq;
 }
 
+static inline struct quic_inqueue *quic_inq(const struct sock *sk)
+{
+	return &quic_sk(sk)->inq;
+}
+
 static inline struct quic_packet *quic_packet(const struct sock *sk)
 {
 	return &quic_sk(sk)->packet;
-- 
2.47.1

