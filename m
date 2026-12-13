Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797120362;
	b=sT4t7QCHiC7u9p7LILbEjE2C4tQq4MgOgUjnDSVCFlkNvcIl4cAU3fmstO3Pq7//qpHV
	 +In7MZtzTfYdmgPtjLnNBg17VO3aPVJruillvc/vLER+OOF3pPmLv+RSPoG8WZx6XXDs9
	 jOOn2w+2lGkB1dw9V1vjxMOIfORpbqIV3mwE3wptE8gHNum3/y6hbxMx77WaFvzBQoOii
	 6jyb7YtjOO72VB0K1Zr15aKiIdDiVchWv26zWJNjfmVuV+W+EJfRoPNRxyAtPasKJqKzJ
	 RxVPq+Id8IRU8JwTTV5xpqIQ/03zoIJYqj337nofV2GBqUn3OVnm+inuN60toifW05A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797120362;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=r/dpGCIb0sarP/Gya/VXT/pvQ29TEXEgeUy3V+EHrqo=;
	b=N+rhWvoNAnNimo8JG2VzPb5AZFgzPTfrZ/d3gh4C544eLMHRyQd3quEZCe/PtZOATz5y
	 9/7Qi9/0q9p/9sx6bR9F0LDfN1I/Bav60ar0NpsgygQX+n/hUpp2eDIduzPt81FB8ZJS+
	 Bviz24r8SY13rFDYlMHZeqQFOiCvHZ7C7HT88YJuOHofsJk1jdMBTGeSAM8pMMBbumAOt
	 4fPF8eRAtDmRXan4hfw93Ml2Q7cRUp4Dy9W9XAPvo2Oh5/wKLxXzS5wTPbfr0ra9TG110
	 Qky071uoMjAc57EjCIgp6rW8FaZ+Y6ZHDqlGMY+JL3222TZow0s3AGXOmlU3FTCwQMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MVaC76hR;
	arc=none smtp.remote-ip=209.85.222.174
Received: from mail-qk1-f174.google.com (mail-qk1-f174.google.com [209.85.222.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45C41606A336
	for <linux-cifs@vger.kernel.org>; Sun, 13 Dec 2026 00:06:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45C41606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MVaC76hR
Received: by mail-qk1-f174.google.com with SMTP id af79cd13be357-94c649bfeb0so1053485a.3
        for <linux-cifs@vger.kernel.org>; Sat, 12 Dec 2026 16:06:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797120360; x=1797725160; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=r/dpGCIb0sarP/Gya/VXT/pvQ29TEXEgeUy3V+EHrqo=;
        b=MVaC76hRIxTlzKmTAAsnXWp/t0bH+pnVuXYZ32fhBD8d+RAacNa40dV86+u0f1YCF6
         Gqnu5H2NujIem1q//FT6sSddTb9Iz35Uvo934as4IcbE2e2chpWHB9lt6rx2zA2RXE7W
         9C+f4TEOyeMeWs47Kk8CLnctuI2dsYHN1LUVchqalFeRpVKCsvPuWkTuXG6XrJeH3Jh8
         5Rpxew9C4tuTq6/EBZJIqEZwIjnn7b7/d+pjMEmvOSWhdUG7SbFxnX1/gCe4t87+ODLZ
         r0FSlbvgVdJtERpWXHC7tgQetCcYbSE7nJdfG9F4UAS4GR8PxYWMj4n6NA7pC04b4mkb
         YdJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797120360; x=1797725160;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=r/dpGCIb0sarP/Gya/VXT/pvQ29TEXEgeUy3V+EHrqo=;
        b=JkMKowVAdKJZJg1/QK32oiA+En1/A0PqSbm0FNMhoYuX+GaByB3PAXelK2sf4Qfuyw
         RaAihyPr7GNRbtEVkfEgZtF2Ahg5hmI5izq39pRzsBlTCpmOPPfiAGppX3vmrkprQtGZ
         03thIRklTDAYJZg7qFv5/CqfQpuKgX3QPdq/t8lo9SPHkvX2KIRmm97reHBaok8MR1yR
         BuhBdLCp32ibVcnNjKLQra5953DGzJEgMDcdKggM2tOZWA0U3JeHne3/4KIS3epEKSHa
         bccUor9jL6GdHwd0jOBukotd5AMjyqge6T16ysPa+XPS79s58u5imYb0SaQwP5IDHlzo
         tsTQ==
X-Forwarded-Encrypted: i=1; AL+hErE/Jqs6klshBGL5fod2/AUDlcgfmYjieoOnW95UKvhDq8eqR4uR8xYO/c2ICHuPxZpQJFUkWHOaY5mA@vger.kernel.org
X-Gm-Message-State: APuU4Z8LoCKihq/juZlbRTrCaD7cB8+AgreIs/2I9csDgLmtcGYxIU/n
	4yXUEk3LARJhASvUxtg6mH1Thm+pXpyrR0brf4UpDpk2PHpNW25BTZ5P
X-Gm-Gg: AZFdTZdcuP9GpR9DbS/gPWU9XZVTQVPyPOGoi4/r3nVK8WpmETaCVbInIdo6MRJs/DW
	lVx2O8+FDgON8W1Jie6lPcrO+U/j1IHaA7p1T7vkL/GlJy241X7S6LuGPIc3/XDL22ZUEENmIdc
	Pn/MwuI7oJEE+j/bsJM9Q3QU7UhwaGgIt9WXLtKnknOuk5DE+ypyiYoLpXTKJOxMS01XKliqKWi
	UtJOWRmVPTzkWex79Yzt3LXG+WUSK70uK65aD1UJKjVJ13UWZiZ/+nZ3qN8ys4LXr8w5kXt39mB
	xSSJSkUhdULpPLxshlxjZRVTxMbLAw4gqKWlguinLvMjty/NVg8JWObF8w4UQsplPumH8mND4DC
	6uFqpS8r3tkBLF3s5WUW97H2x/gpTOLo8PVPpzu6TOaXAy2PFTg6x6iarW0fkiIo3Qe15FfUdsk
	2YdZH7GDxvsGnXnQ0AaGlY76yPqMA0tn4OiZCMvI2PozDyqk6Ti1S+IOkufdLFAoQ2CKNH/CZpx
	Zn7OwVJZu2Vdebyjr2jVswOTp8Hun+cGX3ORS+0yiGlK6WysH9x/xzEsYvCSdqkwEvrKGjwVzm6
	1SvpuuvRV42f6Emok8ZXYiCoLLNdDvo++8VnDkpFMH/SC9Dp7cy49yzRyQ8o2qv4k6sqcTxfMi4
	U0AsgqjhHaR/tFlf62v+pt4ZzWOKSccTIOffDIkjP4yVylFBfz4HxXUwKqrAPDuFPHW13RzQ=
X-Received: by 2002:a05:620a:4096:b0:939:6dea:4f1a with SMTP id af79cd13be357-94b002abe04mr451448385a.48.1797120359899;
        Sat, 12 Dec 2026 16:05:59 -0800 (PST)
Received: from wsfd-netdev58.anl.eng.rdu2.dc.redhat.com ([66.187.232.140])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94c27323300sm19211685a.23.2026.12.12.16.05.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 16:05:58 -0800 (PST)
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
Subject: [PATCH net-next 10/15] quic: support sendmsg() and recvmsg()
Date: Sat, 12 Dec 2026 19:03:55 -0500
Message-ID: <5001703e3cd0f5fbea7970b1aa83e23a89d3e1c3.1797120240.git.lucien.xin@gmail.com>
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

This patch adds support for sendmsg() and recvmsg() on QUIC sockets.

1. sendmsg()

This patch implements quic_sendmsg() support for sending Handshake,
Datagram, and Stream messages over QUIC sockets. After parsing control
messages via quic_msghdr_parse():

- Handshake messages:
  The call blocks in quic_wait_for_send() until both write space and
  memory are available. It then creates CRYPTO frames and enqueues them
  one by one using quic_outq_ctrl_tail().

- Datagram messages:
  The call blocks in quic_wait_for_send() similarly, then creates
  DATAGRAM_LEN frames and enqueues them using quic_outq_dgram_tail().

- Stream messages:
  The stream is resolved via quic_sock_send_stream(). The call blocks
  in quic_wait_for_stream_send() until quic_sock_stream_writable()
  returns 1. That check also handles output flow control by possibly
  sending a (STREAM_)DATA_BLOCKED frame via quic_outq_flow_control().
  If possible, the data is appended to the last frame in the stream’s
  outqueue using quic_outq_stream_append(). If that fails, a new
  STREAM frame is created and enqueued via quic_outq_stream_tail().

An application uses the sendmsg() call to transmit data to its peer.
The function prototypes are

  ssize_t sendmsg(int sd,
                  const struct msghdr *message,
                  int flags);

and the arguments are

  sd:

    The socket descriptor of the endpoint.

  message:

    Pointer to the msghdr structure that contains a single user message
    and possibly some ancillary data. msg_flags of msghdr passed to the
    kernel is ignored. See QUIC msg_control Structures in struct cmsghdr
    for some ancillary data.

  flags:

    MSG_MORE: Indicates that data will be held until the next data is sent
      without this flag.
    MSG_DONTWAIT: Prevents blocking if there is no send buffer.
    MSG_QUIC_DATAGRAM: Sends data as an unreliable datagram.

    Additionally, the flags can also be set to the values in stream_flags
    of struct quic_stream_info below if Stream msg_control is not being
    used.

sendmsg() returns the number of bytes accepted by kernel or -1 in case of
an error.

Different types of ancillary data MAY be sent along with user data.

During Handshake, users SHOULD use sendmsg() with Handshake msg_control
to send raw TLS messages to the kernel and to exchange TLS messages in
userspace with the help of a third-party TLS library, such as GnuTLS.

Post Handshake, users SHOULD use sendmsg() with Stream msg_control to
send data msgs to the kernel with stream_id and stream_flags.

QUIC msg_control Structures in struct cmsghdr

  struct cmsghdr {
    socklen_t cmsg_len; /* # bytes, including this header */
    int cmsg_level;     /* originating protocol */
    int cmsg_type;      /* protocol-specific type */
                        /* followed by unsigned char cmsg_data[]; */
  };

- Stream Information (cmsg_type: QUIC_STREAM_INFO)

  This control message (cmsg) specifies QUIC stream options for sendmsg().
  It uses struct quic_stream_info

    struct quic_stream_info {
      int64_t  stream_id;
      uint32_t stream_flags;
      uint32_t reserved;
    };

    stream_id:

    -1:

      If a stream is already active: Use it for sending data;
        MSG_QUIC_STREAM_NEW and MSG_QUIC_STREAM_UNI are ignored, but
        MSG_QUIC_STREAM_NEW fails once that stream has started sending
        data.
      If both MSG_QUIC_STREAM_NEW and MSG_QUIC_STREAM_UNI are set: Open
        the next unidirectional stream and uses it for sending data.
      If MSG_QUIC_STREAM_NEW is set: Open the next bidirectional stream
        and uses it for sending data.

    !-1: The specified stream ID is used with the first 2 bits:

      QUIC_STREAM_TYPE_SERVER_MASK(0x1): Indicates if it is a server-side
        stream.
      QUIC_STREAM_TYPE_UNI_MASK(0x2): Indicates if it is a unidirectional
        stream.

    stream_flags:

      MSG_QUIC_STREAM_NEW: Open a stream and send the first data.
      MSG_QUIC_STREAM_FIN: Send the last data and close the stream.
      MSG_QUIC_STREAM_UNI: Open the next unidirectional stream.
      MSG_QUIC_STREAM_DONTWAIT: Open the stream without blocking.
      MSG_QUIC_STREAM_SNDBLOCK: Send streams blocked when no capacity.

  This cmsg is specifically used for sending user stream data, including
  early or 0-RTT data. When sending user unreliable datagrams, this cmsg
  SHOULD NOT be set.

- Handshake Information (cmsg_type: QUIC_HANDSHAKE_INFO)

  This control message (cmsg) provides information for sending
  handshake/TLS messages via sendmsg(). It uses struct quic_handshake_info

    struct quic_handshake_info {
      uint8_t crypto_level;
    };

    crypto_level: Specifies the level of data:

      QUIC_CRYPTO_INITIAL: Initial level data.
      QUIC_CRYPTO_HANDSHAKE: Handshake level data.
      QUIC_CRYPTO_APP: Session ticket data

  This cmsg is used only during the handshake process.

2. recvmsg()

This patch implements quic_recvmsg() support for handling Handshake,
Datagram, Stream, and Event messages from the receive queue delivers
data and metadata to userspace via the msghdr structure.

The call blocks in quic_wait_for_packet() until a frame appears on the
receive queue. It then dequeues messages one by one in a loop:

- For an Event message:
  sets msg_flags with MSG_QUIC_NOTIFICATION, then breaks the loop.

- For a Handshake message:
  passes QUIC_HANDSHAKE_INFO via a control message, then breaks the loop.

- For a Datagram message:
  sets msg_flags with MSG_QUIC_DATAGRAM, then breaks the loop.

- For a Stream message:
  passes QUIC_STREAM_INFO via a control message, and continues the loop
  if the stream_id matches the last one.

An application uses the recvmsg() call to receive data from its peer.

The function prototype is

  ssize_t recvmsg(int sd,
                  struct msghdr *message,
                  int flags);

and the arguments are

  sd:

    The socket descriptor of the endpoint.

  message:

    Pointer to the msghdr structure that contains a single user message
    and possibly some ancillary data. See QUIC msg_control Structures in
    struct cmsghdr for some ancillary data.

    msg_flags of msghdr returned from the kernel might be set to:

      MSG_EOR: Indicates that a non-stream message has been received
        completely. Stream data does not set this flag; the end of a
        stream is signalled by MSG_QUIC_STREAM_FIN instead.
      MSG_QUIC_DATAGRAM: Indicates that the received data is a datagram.
      MSG_QUIC_NOTIFICATION: Indicates that the received data is a
        notification message.

      Additionally, these flags might also be set to the values in
      stream_flags of struct quic_stream_info below if Stream msg_control
      is not being used.

  flags:

    MSG_DONTWAIT: Prevents blocking if there is no data in recv buffer.

recvmsg() returns the number of bytes received or -1 in case of an error.

If the application does not provide enough buffer space to completely
receive a data message in recvmsg(), MSG_EOR will not be set in msg_flags.
Successive reads will consume more of the same message until the entire
message has been delivered, and MSG_EOR will be set. This is particularly
useful for reading datagram and event messages.

Different types of ancillary data MAY be received along with user data.

During Handshake, users SHOULD use recvmsg() with Handshake msg_control
to receive from the kernel and to exchange TLS messages in userspace
with the help of a third-party TLS library, such as GnuTLS.

Post Handshake, users SHOULD use recvmsg() with Stream msg_control to
receive from the kernel with stream_id and stream_flags.

QUIC msg_control Structures in struct cmsghdr

  struct cmsghdr {
    socklen_t cmsg_len; /* # bytes, including this header */
    int cmsg_level;     /* originating protocol */
    int cmsg_type;      /* protocol-specific type */
                        /* followed by unsigned char cmsg_data[]; */
  };

- Stream Information (cmsg_type: QUIC_STREAM_INFO)

  This control message (cmsg) describes QUIC stream information about a
  received message via recvmsg(). It uses struct quic_stream_info

    struct quic_stream_info {
      int64_t  stream_id;
      uint32_t stream_flags;
      uint32_t reserved;
    };

    stream_id:

      Identifies the stream to which the received data belongs.

    stream_flags:

      MSG_QUIC_STREAM_FIN: Indicates that the data received is the last one
        for this stream.

- Handshake Information (cmsg_type: QUIC_HANDSHAKE_INFO)

  This control message (cmsg) provides information for receiving
  handshake/TLS messages via recvmsg(). It uses struct quic_handshake_info

    struct quic_handshake_info {
      uint8_t crypto_level;
    };

    crypto_level: Indicates the level of data:

      QUIC_CRYPTO_INITIAL: Initial level data.
      QUIC_CRYPTO_HANDSHAKE: Handshake level data.

  This cmsg is used only during the handshake process.

Signed-off-by: Xin Long <lucien.xin@gmail.com>
Signed-off-by: Pengtao He <hepengtao@xiaomi.com>
Signed-off-by: Stefan Metzmacher <metze@samba.org>
Signed-off-by: Tyler Fanelli <tfanelli@redhat.com>
---
Sashiko:
  - Ignore the implicit trailing padding in these UAPI structures causing
    a size mismatch between 32-bit and 64-bit systems for struct
    quic_stream_info. The kernel does not require an exact minimum size;
    it copies as much data as is available.

  - Ignore the concern about not checking MSG_QUIC_STREAM_NEW in
    quic_msghdr_parse(). sendmsg() cannot return the newly assigned stream
    ID when it implicitly creates a stream, so we intentionally do not
    allow MSG_QUIC_STREAM_NEW to open another stream with sendmsg() while
    an active stream already exists.

  - Ignore the concern about a use-after-free of stream in quic_recvmsg().
    A quic_frame does not hold a reference to the stream, so
    quic_frame_put(frame) does not release the stream reference. Normally,
    the stream is freed in quic_inq_stream_tail(), which sets the stream
    pointer to NULL in all frames on the receive lists before freeing it.

  - Ignore the concern about reverting the iterator by too many bytes.
    frame->bytes accounts only for the payload data consumed from
    userspace, whereas frame->len includes the protocol headers added by
    quic_frame_create(). Therefore, reverting by frame->bytes correctly
    restores the iterator position.

  - Ignore the concern about silently discarding a FIN-only stream message.
    For a FIN-only frame, frame->bytes is always 0, and
    sk_wmem_schedule(sk, 0) always returns true. Therefore, the memory
    scheduling check does not skip the frame, and the FIN is processed as
    expected.

  - Ignore the concern about skipping QUIC_HANDSHAKE_INFO for Initial-level
    frames in quic_recvmsg(). QUIC_CRYPTO_INITIAL is not 0; QUIC_CRYPTO_APP
    is 0, so the condition correctly handles Initial-level frames.

  - Ignore the concern about validating msg_len against
    outq->max_datagram_frame_size in quic_sendmsg(). The size is
    validated when creating the DATAGRAM frame in
    quic_frame_datagram_create(), so an earlier check is unnecessary.

  - Ignore the concern about MSG_QUIC_STREAM_DONTWAIT being ignored by this
    wait loop in quic_wait_for_stream_send(). This flag controls whether
    stream opening waits for peer-provided stream quota; it does not
    control whether sending data on an existing stream blocks. The global
    MSG_DONTWAIT flag governs the send wait behavior here.

  - Ignore the concern about partially overwriting sinfo->stream_id in
    quic_msghdr_parse(). Partial copies are intentional to preserve API
    extensibility when new members are added to struct quic_stream_info.
    Userspace is responsible for providing a correctly sized control
    message.

  - Ignore the concern about MSG_WAITALL not waiting for the requested
    length. MSG_WAITALL is allowed for compatibility with applications that
    pass it unconditionally, such as Samba, but QUIC intentionally ignores
    it rather than implementing its blocking semantics.

  - Ignore the concern about a use-after-free of crypto while the socket
    lock is temporarily released in quic_wait_for_send(). The crypto
    object is freed in quic_sock_destruct(), which can only run after
    quic_close(). Since quic_close() cannot be called while quic_sendmsg()
    is in progress, the crypto object remains alive throughout this path.

  - Ignore the concern about quic_is_closed() masking network errors stored
    in sk->sk_err. The QUIC module never sets sk->sk_err; connection errors
    are reported through QUIC_EVENT_CONNECTION_CLOSE and QUIC_SS_CLOSED.
    The sk->sk_err check handles errors propagated from the underlying
    UDP/IP layer, so the two checks handle independent error sources and do
    not mask each other.

  - Ignore the concern about missing QUIC_HANDSHAKE_INFO for post-handshake
    TLS messages. Handshake data, including NewSessionTicket messages, is
    queued on inq->handshake_list and delivered through a separate receive
    path. quic_recvmsg() reads from inq->recv_list, where QUIC_CRYPTO_APP
    (0) identifies normal stream data and does not require the handshake
    info cmsg. Therefore, the zero-valued crypto level does not cause
    handshake information to be lost.

  - Ignore the concern about waiting indefinitely for send-buffer space.
    Both quic_frame_stream_create() and quic_frame_crypto_create() limit
    payload size by available socket write space, so frame->bytes cannot
    exceed the send-buffer space. Therefore, sk_wmem_schedule() can only
    fail due to transient memory pressure, which the retry loop handles.

  - Ignore the concern about the combined timeout exceeding SO_SNDTIMEO
    in quic_sendmsg(). Opening a stream and sending data are distinct
    operations with separate wait conditions: the former waits for peer
    MAX_STREAMS credit, while the latter waits for send-buffer and
    flow-control availability. Each operation therefore has its own
    timeout budget by design.
---
 net/quic/packet.c |   9 +
 net/quic/packet.h |   2 +
 net/quic/socket.c | 756 +++++++++++++++++++++++++++++++++++++++++++++-
 3 files changed, 764 insertions(+), 3 deletions(-)

diff --git a/net/quic/packet.c b/net/quic/packet.c
index 6102dddbaeca..476cdb1e7d70 100644
--- a/net/quic/packet.c
+++ b/net/quic/packet.c
@@ -2752,6 +2752,15 @@ int quic_packet_config(struct sock *sk, u8 level, u8 path)
 	return quic_packet_route(sk);
 }
 
+int quic_packet_update(struct sock *sk, u8 level, bool force)
+{
+	struct quic_packet *packet = quic_packet(sk);
+
+	if (!force && packet->level == level && !packet->path)
+		return 0;
+	return quic_packet_config(sk, level, 0);
+}
+
 static int quic_packet_xmit(struct sock *sk, struct sk_buff *skb, gfp_t gfp);
 
 void quic_packet_flush_txq(struct sock *sk)
diff --git a/net/quic/packet.h b/net/quic/packet.h
index 6e257dab0ff2..f0f02b5b5576 100644
--- a/net/quic/packet.h
+++ b/net/quic/packet.h
@@ -108,6 +108,8 @@ static inline void quic_packet_reset(struct quic_packet *packet)
 int quic_packet_process(struct sock *sk, struct sk_buff *skb, gfp_t gfp);
 int quic_packet_tail(struct sock *sk, struct quic_frame *frame);
 u16 quic_packet_overhead(struct sock *sk, u8 level, u8 path);
+
+int quic_packet_update(struct sock *sk, u8 level, bool force);
 int quic_packet_config(struct sock *sk, u8 level, u8 path);
 
 int quic_packet_create_and_xmit(struct sock *sk, gfp_t gfp);
diff --git a/net/quic/socket.c b/net/quic/socket.c
index 439608b0eed4..98ad8b9e942d 100644
--- a/net/quic/socket.c
+++ b/net/quic/socket.c
@@ -755,15 +755,765 @@ static void quic_unhash(struct sock *sk)
 	spin_unlock_bh(&head->lock);
 }
 
+static inline void quic_copy_common(void *dst, size_t dlen, const void *src,
+				    size_t slen)
+{
+	size_t len = min_t(size_t, dlen, slen);
+
+	if (!len)
+		return;
+	memcpy(dst, src, len);
+}
+
+#define QUIC_MSG_STREAM_FLAGS \
+	(MSG_QUIC_STREAM_NEW | MSG_QUIC_STREAM_FIN | MSG_QUIC_STREAM_UNI | \
+	 MSG_QUIC_STREAM_DONTWAIT | MSG_QUIC_STREAM_SNDBLOCK)
+
+#define QUIC_MSG_FLAGS \
+	(QUIC_MSG_STREAM_FLAGS | MSG_BATCH | MSG_MORE | MSG_DONTWAIT | \
+	 MSG_NOSIGNAL | MSG_WAITALL | MSG_QUIC_DATAGRAM | MSG_CMSG_COMPAT | \
+	 MSG_SPLICE_PAGES)
+
+/* Parse control messages for stream or handshake metadata from msghdr. */
+static int quic_msghdr_parse(struct sock *sk, struct msghdr *msg,
+			     struct quic_handshake_info *hinfo,
+			     struct quic_stream_info *sinfo,
+			     bool *has_hinfo, bool *has_sinfo)
+{
+	struct quic_stream_table *streams;
+	struct cmsghdr *cmsg;
+	s64 active;
+
+	if (msg->msg_flags & ~QUIC_MSG_FLAGS) /* Reject unsupported flags. */
+		return -EINVAL;
+
+	if (quic_is_closed(sk) || quic_is_listen(sk))
+		return -EPIPE;
+
+	sinfo->stream_id = -1;
+	/* Iterate over control messages and parse QUIC-level metadata. */
+	for_each_cmsghdr(cmsg, msg) {
+		if (!CMSG_OK(msg, cmsg))
+			return -EINVAL;
+
+		if (cmsg->cmsg_level != SOL_QUIC)
+			continue;
+
+		switch (cmsg->cmsg_type) {
+		case QUIC_HANDSHAKE_INFO:
+			quic_copy_common(hinfo, sizeof(*hinfo), CMSG_DATA(cmsg),
+					 cmsg->cmsg_len - CMSG_LEN(0));
+			*has_hinfo = true;
+			break;
+		case QUIC_STREAM_INFO:
+			quic_copy_common(sinfo, sizeof(*sinfo), CMSG_DATA(cmsg),
+					 cmsg->cmsg_len - CMSG_LEN(0));
+			if (sinfo->stream_flags & ~QUIC_MSG_STREAM_FLAGS)
+				return -EINVAL;
+			*has_sinfo = true;
+			break;
+		default:
+			return -EINVAL;
+		}
+	}
+
+	if (*has_hinfo) /* Handshake metadata present; skip stream handling. */
+		return 0;
+
+	if (!*has_sinfo) /* No stream info; inherit flags from msg_flags. */
+		sinfo->stream_flags |= (msg->msg_flags & QUIC_MSG_STREAM_FLAGS);
+
+	if (msg->msg_flags & MSG_DONTWAIT)
+		sinfo->stream_flags |= MSG_QUIC_STREAM_DONTWAIT;
+
+	if (sinfo->stream_id != -1)
+		return 0;
+
+	/* No explicit stream; use the most recently opened stream. */
+	streams = quic_streams(sk);
+	active = streams->active_stream_id;
+	if (active != -1) {
+		sinfo->stream_id = active;
+		return 0;
+	}
+	/* No active stream; leave stream_id as -1 so quic_sock_send_stream()
+	 * resolves it to the next available ID under the lock.
+	 */
+	return 0;
+}
+
+/* Returns true if stream_id is within allowed limits or false otherwise.
+ * If MSG_QUIC_STREAM_SNDBLOCK is set, may send a STREAMS_BLOCKED frame.
+ */
+static bool quic_sock_stream_available(struct sock *sk, s64 stream_id,
+				       u32 flags, gfp_t gfp)
+{
+	struct quic_stream_table *streams = quic_streams(sk);
+	u8 type, blocked;
+
+	if (!quic_stream_id_exceeds(streams, stream_id, true))
+		return true;
+
+	if (!(flags & MSG_QUIC_STREAM_SNDBLOCK))
+		return false;
+
+	blocked = streams->send.bidi_blocked;
+	type = QUIC_FRAME_STREAMS_BLOCKED_BIDI;
+	if (stream_id & QUIC_STREAM_TYPE_UNI_MASK) {
+		blocked = streams->send.uni_blocked;
+		type = QUIC_FRAME_STREAMS_BLOCKED_UNI;
+	}
+
+	if (!blocked)
+		quic_outq_transmit_frame(sk, type, NULL, 0, false, gfp);
+	return false;
+}
+
+/* Wait until the requested send stream becomes available. */
+static int quic_wait_for_stream(struct sock *sk, struct quic_stream_info *sinfo,
+				bool auto_id, long *timeo)
+{
+	struct quic_stream_table *streams = quic_streams(sk);
+	DEFINE_WAIT(wait);
+	int err = 0;
+
+	for (;;) {
+		prepare_to_wait(sk_sleep(sk), &wait, TASK_INTERRUPTIBLE);
+		if (quic_is_closed(sk)) {
+			err = -EPIPE;
+			pr_debug("%s: sk closed\n", __func__);
+			break;
+		}
+		if (sk->sk_err) {
+			err = sock_error(sk);
+			pr_debug("%s: sk_err: %d\n", __func__, err);
+			break;
+		}
+		if (signal_pending(current)) {
+			err = sock_intr_errno(*timeo);
+			break;
+		}
+		if (!*timeo) {
+			err = -EAGAIN;
+			break;
+		}
+		/* Re-resolve an automatic ID each pass: another thread may
+		 * advance next_*_stream_id while we sleep, leaving it stale.
+		 */
+		if (auto_id) {
+			sinfo->stream_id = streams->send.next_bidi_stream_id;
+			if (sinfo->stream_flags & MSG_QUIC_STREAM_UNI)
+				sinfo->stream_id =
+					streams->send.next_uni_stream_id;
+		}
+		if (quic_sock_stream_available(sk, sinfo->stream_id,
+					       sinfo->stream_flags, GFP_ATOMIC))
+			break;
+
+		release_sock(sk);
+		*timeo = schedule_timeout(*timeo);
+		lock_sock(sk);
+	}
+	finish_wait(sk_sleep(sk), &wait);
+	return err;
+}
+
+/* Get the send stream object for the given stream ID.  May wait if the stream
+ * isn't immediately available.
+ */
+static struct quic_stream *quic_sock_send_stream(struct sock *sk,
+						 struct quic_stream_info *sinfo)
+{
+	bool nonblock = sinfo->stream_flags & MSG_QUIC_STREAM_DONTWAIT;
+	struct quic_crypto *crypto = quic_crypto(sk, QUIC_CRYPTO_APP);
+	struct quic_stream_table *streams = quic_streams(sk);
+	long timeo = sock_sndtimeo(sk, nonblock);
+	bool auto_id = (sinfo->stream_id == -1);
+	bool is_serv = quic_is_serv(sk);
+	struct quic_stream *stream;
+	gfp_t gfp = GFP_KERNEL;
+	int err;
+
+retry:
+	if (auto_id) {
+		sinfo->stream_id = streams->send.next_bidi_stream_id;
+		if (sinfo->stream_flags & MSG_QUIC_STREAM_UNI)
+			sinfo->stream_id = streams->send.next_uni_stream_id;
+	}
+
+	stream = quic_stream_get(streams, sinfo->stream_id, sinfo->stream_flags,
+				 is_serv, true, true, sock_net(sk), gfp);
+	if (!IS_ERR(stream))
+		goto out;
+	if (PTR_ERR(stream) != -EAGAIN)
+		return stream;
+
+	/* App send keys are not ready yet, likely sending 0-RTT data.  Do not
+	 * wait for stream availability if it's beyond the current limit;
+	 * return an error immediately instead.
+	 */
+	if (!crypto->send_ready)
+		return ERR_PTR(-EINVAL);
+
+	if (!quic_sock_stream_available(sk, sinfo->stream_id,
+					sinfo->stream_flags, GFP_KERNEL)) {
+		err = quic_wait_for_stream(sk, sinfo, auto_id, &timeo);
+		if (err)
+			return ERR_PTR(err);
+	}
+
+	/* After sleeping, another thread may have consumed the ID we waited on.
+	 * Re-resolve and retry so the new ID also goes through the availability
+	 * check.
+	 */
+	goto retry;
+out:
+	if ((sinfo->stream_flags & MSG_QUIC_STREAM_NEW) &&
+	    stream->send.state != QUIC_STREAM_SEND_STATE_READY)
+		return ERR_PTR(-EINVAL);
+	if (stream->send.state >= QUIC_STREAM_SEND_STATE_SENT)
+		return ERR_PTR(-EINVAL); /* Closed/finished stream. */
+	return stream;
+}
+
+/* Wait until send buffer has enough space for sending. */
+static int quic_wait_for_send(struct sock *sk, long *timeo, int len)
+{
+	DEFINE_WAIT(wait);
+	long vm_wait;
+	bool wspace;
+	int err = 0;
+
+	for (;;) {
+		prepare_to_wait(sk_sleep(sk), &wait, TASK_INTERRUPTIBLE);
+		if (quic_is_closed(sk)) {
+			err = -EPIPE;
+			pr_debug("%s: sk closed\n", __func__);
+			break;
+		}
+		if (sk->sk_err) {
+			err = sock_error(sk);
+			pr_debug("%s: sk_err: %d\n", __func__, err);
+			break;
+		}
+		if (signal_pending(current)) {
+			err = sock_intr_errno(*timeo);
+			break;
+		}
+		if (!*timeo) {
+			err = -EAGAIN;
+			break;
+		}
+		wspace = (len <= sk_stream_wspace(sk));
+		if (wspace && sk_wmem_schedule(sk, len))
+			break;
+
+		release_sock(sk);
+		if (wspace) {
+			/* Memory pressure, not lack of buffer space: no wakeup
+			 * is coming, so poll with a bounded timeout.
+			 */
+			vm_wait = get_random_u32_below(HZ / 5) + 2;
+			if (vm_wait > *timeo)
+				vm_wait = *timeo;
+			vm_wait -= schedule_timeout(vm_wait);
+			if (*timeo != MAX_SCHEDULE_TIMEOUT)
+				*timeo -= vm_wait;
+		} else {
+			*timeo = schedule_timeout(*timeo);
+		}
+		lock_sock(sk);
+	}
+	finish_wait(sk_sleep(sk), &wait);
+	return err;
+}
+
+/* Check if a QUIC stream is writable. */
+static bool quic_sock_stream_writable(struct sock *sk,
+				      struct quic_stream *stream,
+				      u32 flags, int len, gfp_t gfp)
+{
+	/* Check if flow control limits allow sending 'len' bytes. */
+	if (quic_outq_flow_control(sk, stream, len,
+				   flags & MSG_QUIC_STREAM_SNDBLOCK, gfp))
+		return false;
+	/* Check socket send buffer space and memory scheduling capacity. */
+	if (sk_stream_wspace(sk) < len || !sk_wmem_schedule(sk, len))
+		return false;
+	return true;
+}
+
+/* Wait until a QUIC stream is writable for sending data. */
+static int quic_wait_for_stream_send(struct sock *sk,
+				     struct quic_stream *stream,
+				     u32 flags, long *timeo, int len)
+{
+	struct quic_stream_table *streams = quic_streams(sk);
+	s64 stream_id = stream->id;
+	DEFINE_WAIT(wait);
+	long vm_wait;
+	bool wspace;
+	int err = 0;
+
+	for (;;) {
+		prepare_to_wait(sk_sleep(sk), &wait, TASK_INTERRUPTIBLE);
+		if (quic_is_closed(sk)) {
+			err = -EPIPE;
+			pr_debug("%s: sk closed\n", __func__);
+			break;
+		}
+		if (sk->sk_err) {
+			err = sock_error(sk);
+			pr_debug("%s: sk_err: %d\n", __func__, err);
+			break;
+		}
+		if (signal_pending(current)) {
+			err = sock_intr_errno(*timeo);
+			break;
+		}
+		if (!*timeo) {
+			err = -EAGAIN;
+			/* Return ENOSPC when the stream's own flow-control
+			 * quota is exhausted, so apps know switching streams
+			 * may help.
+			 */
+			if (stream->send.bytes + len > stream->send.max_bytes)
+				err = -ENOSPC;
+			break;
+		}
+		wspace = (len <= quic_outq_wspace(sk, stream));
+		if (wspace && sk_wmem_schedule(sk, len))
+			break;
+
+		release_sock(sk);
+		if (wspace) {
+			/* Buffer space and flow control allow the send, so the
+			 * block is memory pressure: no wakeup is coming, poll
+			 * with a bounded timeout.
+			 */
+			vm_wait = get_random_u32_below(HZ / 5) + 2;
+			if (vm_wait > *timeo)
+				vm_wait = *timeo;
+			vm_wait -= schedule_timeout(vm_wait);
+			if (*timeo != MAX_SCHEDULE_TIMEOUT)
+				*timeo -= vm_wait;
+		} else {
+			*timeo = schedule_timeout(*timeo);
+		}
+		lock_sock(sk);
+
+		/* Re-fetch the stream after sleeping. It may have been closed,
+		 * reset, or freed while the socket lock was released.
+		 */
+		stream = quic_stream_find(streams, stream_id, sock_net(sk));
+		if (!stream ||
+		    stream->send.state >= QUIC_STREAM_SEND_STATE_SENT) {
+			err = -EINVAL;
+			break;
+		}
+	}
+	finish_wait(sk_sleep(sk), &wait);
+	return err;
+}
+
 static int quic_sendmsg(struct sock *sk, struct msghdr *msg, size_t msg_len)
 {
-	return -EOPNOTSUPP;
+	bool delay, has_hinfo = false, has_sinfo = false;
+	struct quic_outqueue *outq = quic_outq(sk);
+	struct quic_handshake_info hinfo = {};
+	struct quic_stream_info sinfo = {};
+	struct quic_msginfo msginfo = {};
+	int err = 0, bytes = 0, len = 1;
+	struct quic_crypto *crypto;
+	struct quic_stream *stream;
+	u32 flags = msg->msg_flags;
+	struct quic_frame *frame;
+	gfp_t gfp = GFP_KERNEL;
+	long timeo;
+	u8 level;
+
+	lock_sock(sk);
+	err = quic_msghdr_parse(sk, msg, &hinfo, &sinfo, &has_hinfo,
+				&has_sinfo);
+	if (err)
+		goto err;
+
+	timeo = sock_sndtimeo(sk, msg->msg_flags & MSG_DONTWAIT);
+
+	delay = !!(flags & MSG_MORE); /* Determine if this is a delayed send. */
+	if (has_hinfo) { /* Handshake Messages Send Path. */
+		level = hinfo.crypto_level;
+		/* Initial, Handshake and App (TLS NewSessionTicket) only. */
+		if (level >= QUIC_CRYPTO_EARLY) {
+			err = -EINVAL;
+			goto err;
+		}
+		crypto = quic_crypto(sk, level);
+		if (!crypto->send_ready) {
+			/* Cannot send until crypto keys are ready. */
+			err = -EINVAL;
+			goto err;
+		}
+		if (!msg_len) {
+			err = -EMSGSIZE;
+			goto err;
+		}
+
+		/* Prepare the message info used by the frame creator. */
+		msginfo.level = level;
+		msginfo.msg = &msg->msg_iter;
+		/* Send until all data from the message iterator is consumed. */
+		while (iov_iter_count(&msg->msg_iter) > 0) {
+			if (sk_stream_wspace(sk) < len ||
+			    !sk_wmem_schedule(sk, len)) {
+				if (outq->force_delay) {
+					/* Push buffered data if MSG_MORE was
+					 * used.
+					 */
+					outq->force_delay = 0;
+					quic_outq_transmit(sk, gfp);
+				}
+				err = quic_wait_for_send(sk, &timeo, len);
+				if (err) {
+					/* Return error only if nothing sent. */
+					if (!bytes)
+						goto err;
+					goto out;
+				}
+			}
+			/* Set packet context (overhead, MSS, etc.) before
+			 * fragmentation.
+			 */
+			if (quic_packet_update(sk, level, !bytes)) {
+				if (!bytes) {
+					err = -ENETUNREACH;
+					goto err;
+				}
+				goto out;
+			}
+			frame = quic_frame_create(sk, QUIC_FRAME_CRYPTO,
+						  &msginfo, gfp);
+			if (IS_ERR(frame)) {
+				if (!bytes) {
+					/* Return error only if nothing sent. */
+					err = PTR_ERR(frame);
+					goto err;
+				}
+				goto out;
+			}
+			len = frame->bytes;
+			if (!sk_wmem_schedule(sk, len)) {
+				/* Memory pressure: roll back the iterator and
+				 * discard the frame.
+				 */
+				iov_iter_revert(msginfo.msg, len);
+				quic_frame_put(frame);
+				/* Retry next frame with len = frame->bytes. */
+				continue;
+			}
+			bytes += frame->bytes;
+			/* Pass the delay flag to outqueue. */
+			outq->force_delay = delay;
+			/* Advance crypto offset. */
+			crypto->send_offset += frame->bytes;
+			quic_outq_ctrl_tail(sk, frame, delay, gfp);
+			len = 1; /* Reset minimal len guess for next frame. */
+		}
+		goto out;
+	}
+
+	level = quic_is_established(sk) ? QUIC_CRYPTO_APP : QUIC_CRYPTO_EARLY;
+	if (flags & MSG_QUIC_DATAGRAM) { /* Datagram Messages Send Path. */
+		if (!outq->max_datagram_frame_size) {
+			/* Peer doesn't allow datagrams. */
+			err = -EINVAL;
+			goto err;
+		}
+		if (msg_len > sk->sk_sndbuf) {
+			err = -EMSGSIZE;
+			goto err;
+		}
+		len = msg_len;
+		if (sk_stream_wspace(sk) < len || !sk_wmem_schedule(sk, len)) {
+			if (outq->force_delay) {
+				outq->force_delay = 0;
+				quic_outq_transmit(sk, gfp);
+			}
+			err = quic_wait_for_send(sk, &timeo, len);
+			if (err)
+				goto err;
+		}
+		if (quic_packet_update(sk, level, true)) {
+			err = -ENETUNREACH;
+			goto err;
+		}
+		frame = quic_frame_create(sk, QUIC_FRAME_DATAGRAM,
+					  &msg->msg_iter, gfp);
+		if (IS_ERR(frame)) {
+			err = PTR_ERR(frame);
+			goto err;
+		}
+		bytes += frame->bytes;
+		outq->force_delay = delay;
+		quic_outq_dgram_tail(sk, frame, delay);
+		goto out;
+	}
+
+	/* Stream Messages Send Path. */
+	stream = quic_sock_send_stream(sk, &sinfo);
+	if (IS_ERR(stream)) {
+		err = PTR_ERR(stream);
+		goto err;
+	}
+
+	/* Logic is similar to handshake messages send path. */
+	msginfo.stream = stream;
+	msginfo.msg = &msg->msg_iter;
+	msginfo.flags = sinfo.stream_flags;
+	flags |= sinfo.stream_flags;
+
+	if (!msg_len) { /* Allow stream FIN without data. */
+		if (!(sinfo.stream_flags & MSG_QUIC_STREAM_FIN)) {
+			err = -EMSGSIZE;
+			goto err;
+		}
+		len = 0;
+	}
+
+	do {
+		if (!quic_sock_stream_writable(sk, stream, flags, len, gfp)) {
+			if (outq->force_delay) {
+				outq->force_delay = 0;
+				quic_outq_transmit(sk, gfp);
+			}
+			err = quic_wait_for_stream_send(sk, stream, flags,
+							&timeo, len);
+			if (err) {
+				/* Return -ENOSPC (flow control limit hit) only
+				 * if stream info cmsg was set; otherwise treat
+				 * it as -EAGAIN.
+				 */
+				if (err == -ENOSPC && !has_sinfo)
+					err = -EAGAIN;
+				if (!bytes)
+					goto err;
+				goto out;
+			}
+		}
+
+		if (quic_packet_update(sk, level, !bytes)) {
+			if (!bytes) {
+				err = -ENETUNREACH;
+				goto err;
+			}
+			goto out;
+		}
+
+		/* Reuse the last queued frame before committing any data. */
+		if (!bytes) {
+			/* Probe appendable size. */
+			len = quic_outq_stream_append(sk, &msginfo, false);
+			if (len >= 0) {
+				if (!sk_wmem_schedule(sk, len))
+					continue;
+				len = quic_outq_stream_append(sk, &msginfo,
+							      true);
+				if (len >= 0) { /* Appended. */
+					bytes += len;
+					outq->force_delay = delay;
+					if (!delay)
+						quic_outq_transmit(sk, gfp);
+					len = 1;
+					continue;
+				}
+			}
+		}
+
+		frame = quic_frame_create(sk, QUIC_FRAME_STREAM, &msginfo, gfp);
+		if (IS_ERR(frame)) {
+			if (!bytes) {
+				err = PTR_ERR(frame);
+				goto err;
+			}
+			goto out;
+		}
+		len = frame->bytes;
+		if (!sk_wmem_schedule(sk, len)) {
+			iov_iter_revert(msginfo.msg, len);
+			quic_frame_put(frame);
+			continue;
+		}
+		bytes += frame->bytes;
+		outq->force_delay = delay;
+		quic_outq_stream_tail(sk, frame, delay);
+		len = 1;
+		/* Allow FIN-only frame by checking iov_iter_count() after send
+		 * with do-while.
+		 */
+	} while (iov_iter_count(msginfo.msg) > 0);
+out:
+	err = bytes; /* Return total bytes sent. */
+err:
+	/* Handle error and possibly send SIGPIPE. */
+	if (err < 0 && !has_hinfo && !(flags & MSG_QUIC_DATAGRAM))
+		err = sk_stream_error(sk, flags, err);
+	release_sock(sk);
+	return err;
+}
+
+/* Wait for an incoming QUIC packet. */
+static int quic_wait_for_packet(struct sock *sk, struct list_head *head,
+				u32 flags)
+{
+	long timeo = sock_rcvtimeo(sk, flags & MSG_DONTWAIT);
+	DEFINE_WAIT(wait);
+	int err = 0;
+
+	if (quic_is_listen(sk))
+		return -ENOTCONN;
+
+	for (;;) {
+		if (!list_empty(head))
+			break;
+		prepare_to_wait(sk_sleep(sk), &wait, TASK_INTERRUPTIBLE);
+		if (quic_is_closed(sk)) {
+			err = -ENOTCONN;
+			pr_debug("%s: sk closed\n", __func__);
+			break;
+		}
+		if (sk->sk_err) {
+			err = sock_error(sk);
+			pr_debug("%s: sk_err: %d\n", __func__, err);
+			break;
+		}
+		if (signal_pending(current)) {
+			err = sock_intr_errno(timeo);
+			break;
+		}
+		if (!timeo) {
+			err = -EAGAIN;
+			break;
+		}
+
+		release_sock(sk);
+		timeo = schedule_timeout(timeo);
+		lock_sock(sk);
+	}
+	finish_wait(sk_sleep(sk), &wait);
+	return err;
 }
 
-static int quic_recvmsg(struct sock *sk, struct msghdr *msg, size_t len,
+static int quic_recvmsg(struct sock *sk, struct msghdr *msg, size_t msg_len,
 			int flags)
 {
-	return -EOPNOTSUPP;
+	u32 copy, copied = 0, freed = 0, len = 0, bytes = 0;
+	struct quic_inqueue *inq = quic_inq(sk);
+	struct quic_handshake_info hinfo = {};
+	struct quic_stream_info sinfo = {};
+	struct quic_stream *stream = NULL;
+	struct quic_frame *frame, *next;
+	struct list_head *head;
+	s64 stream_id = -1;
+	int err, fin;
+
+	if (unlikely(flags & MSG_ERRQUEUE))
+		return inet_recv_error(sk, msg, msg_len);
+
+	lock_sock(sk);
+
+	head = &inq->recv_list;
+
+	err = quic_wait_for_packet(sk, head, flags);
+	if (err)
+		goto out;
+
+	/* Iterate over each received frame in the list. */
+	list_for_each_entry_safe(frame, next, head, list) {
+		/* Determine how much data to copy: the minimum of the
+		 * remaining data in the frame and the remaining user buffer
+		 * space.
+		 */
+		copy = min_t(u32, frame->bytes - frame->read_offset,
+			     msg_len - copied);
+		if (copy) { /* Copy data from frame to user message iterator. */
+			copy = copy_to_iter(frame->data + frame->read_offset,
+					    copy, &msg->msg_iter);
+			if (!copy) {
+				if (!copied) {
+					/* Return err only if nothing copied. */
+					err = -EFAULT;
+					goto out;
+				}
+				break;
+			}
+			copied += copy; /* Accumulate total copied bytes. */
+		}
+		fin = frame->stream_fin;
+		stream = frame->stream;
+		stream_id = frame->stream_id;
+		if (frame->event) { /* An Event received. */
+			msg->msg_flags |= MSG_QUIC_NOTIFICATION;
+		} else if (frame->level) {
+			/* Attach handshake info if crypto level present. */
+			hinfo.crypto_level = frame->level;
+			put_cmsg(msg, SOL_QUIC, QUIC_HANDSHAKE_INFO,
+				 sizeof(hinfo), &hinfo);
+		} else if (frame->dgram) { /* A Datagram Message received. */
+			msg->msg_flags |= MSG_QUIC_DATAGRAM;
+		}
+		if (copy != frame->bytes - frame->read_offset) {
+			/* Partial copy: update read_offset and exit loop. */
+			if (!(flags & MSG_PEEK)) {
+				frame->read_offset += copy;
+				inq->unread_bytes -= copy;
+			}
+			break;
+		}
+		if (!(flags & MSG_PEEK)) {
+			if (stream_id != -1) /* Stream frame. */
+				freed += frame->bytes;
+
+			len += quic_frame_size(frame);
+			bytes += frame->bytes - frame->read_offset;
+			list_del(&frame->list);
+			quic_frame_put(frame);
+		}
+		if (stream_id == -1) { /* Non-stream frame. */
+			msg->msg_flags |= MSG_EOR;
+			break;
+		}
+		if (fin) {
+			sinfo.stream_flags |= MSG_QUIC_STREAM_FIN;
+			break;
+		}
+
+		/* Stop if next frame is not part of this stream or no more
+		 * data to copy.
+		 */
+		if (list_entry_is_head(next, head, list) || copied >= msg_len)
+			break;
+		if (next->stream_id == -1 || next->stream_id != stream_id)
+			break;
+	}
+
+	if (stream_id != -1) {
+		/* Attach stream info if stream data was processed. */
+		sinfo.stream_id = stream_id;
+		put_cmsg(msg, SOL_QUIC, QUIC_STREAM_INFO, sizeof(sinfo),
+			 &sinfo);
+		if (msg->msg_flags & MSG_CTRUNC)
+			msg->msg_flags |= sinfo.stream_flags;
+
+		/* Update flow control accounting for freed bytes. */
+		quic_inq_flow_control(sk, stream, freed, GFP_KERNEL);
+	}
+
+	inq->unread_bytes -= bytes;
+	quic_inq_data_rfree(len, sk); /* Release receive memory accounting. */
+	err = (int)copied;
+out:
+	release_sock(sk);
+	return err;
 }
 
 /* Wait until a new connection request is available on the listen socket. */
-- 
2.47.1

