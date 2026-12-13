Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797120373;
	b=ENrAwupWz8wgUMCH0OTzvhXQ160HI5mcZ4BeymANKrU7Z0zIRJ0u2+YKbkpmA0bHr6Rs
	 p+TFxnJjIJStqqwVOUDy7+gv7APPGEMY+XpAv0KSWXb44TDS7MmK8KaSEzP9/p1wNFU7c
	 jt3tZuWHQ+1tI04ja3HJfy35zFAPWDFcP1KG7B2r/kzHrZZf1KorUQZOQ6j6WPef8iJIH
	 vXvxYchA1kmOee2z/CjP+6iTCaZHlvkJqfo0evl4N1GtcGTL/V7mHd3d2ISc+mhjOYfiG
	 IwDMdi4YO5NA5bPnBd/yk7ylfPkG/Ieh0uXHhfRsWCRqYzO4nvQeE3oC0qxfATwNT+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797120373;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=2eKbUjbPF3spRzkO7N1czkN9vmfBZnQ1kEdjN0TeBjY=;
	b=2eXv8GpSkNsK/0ZF87FPsem9m8LJE7n6YSCUdRTlBbQCzJtPsexLV5Y+W0tCrUXk/2xU
	 1WqoejXDzKtF8GlB5iwHTYkm6fuXaF+52xujbxqI97KqNbtRqrfN83iomYIpvL5ox4DrO
	 cLO1+s4O+W0RGCborFAG03MVXoJqwwYyCyWFLME3hhogiWtwj8nJ6as+IqiRbeEKHiER5
	 3C7YNz04AmdU8JDZmYlIABnSJAdUkWG+qZsmyK5Nkcl/h7hhThITWbBEM8fRXP+1ezIbz
	 Dhn21rb8eqtJ026udYRGvL5/0Kveo8XExFIMGnF8Q7SEGZZCGVsL9ReyqAZbFtQLUyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e8hn4jsU;
	arc=none smtp.remote-ip=209.85.222.174
Received: from mail-qk1-f174.google.com (mail-qk1-f174.google.com [209.85.222.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B52E606A33C
	for <linux-cifs@vger.kernel.org>; Sun, 13 Dec 2026 00:06:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B52E606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e8hn4jsU
Received: by mail-qk1-f174.google.com with SMTP id af79cd13be357-94962d80d34so139364785a.2
        for <linux-cifs@vger.kernel.org>; Sat, 12 Dec 2026 16:06:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797120372; x=1797725172; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2eKbUjbPF3spRzkO7N1czkN9vmfBZnQ1kEdjN0TeBjY=;
        b=e8hn4jsUCMUvIkYipBA/RxoWupN8OsWzK4RgHM+8Gea6ImFoYRclYJDJYt772vmkjf
         uPl/PunawAOi8e5FJ8msIUU+2PgSUwFbmyYsY9AkwGXCuStL253WOz97jCSx23MW5ICK
         lnRsQzuQWnyl1Qf8A2S4DsZbCFcAHDozaKAyAqTpb4e7QyMSMbN9tOSA4AtXNIjBmCMc
         z2ibYNPHM/KffIvofOXlTdqIsDkf7V5Iml49iWHKIl5/SAiCvas8xzYWOMFbQdxoADFb
         4K3mdCbUek5XOmyO2iW4zq1S4Db2ChdkCEs5egyYXnfMNusXJOagQAZDp01J11cAd4aY
         Thwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797120372; x=1797725172;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2eKbUjbPF3spRzkO7N1czkN9vmfBZnQ1kEdjN0TeBjY=;
        b=oh5XKLqhtOCn5hHVNWzXEvLu44KpX5qmAIQspOkvOyEvEb+yz+WQJIkFdxtJfW/OK+
         gdvY10zeStrQDoylztV7ycy+sYNLjYRxMyo1u40x5oS7jB8Og2iSa1xckc5vbZ0l20qO
         OaDhXMNLhd5bcBsinH729p9CP3p4p0CzZqjhA4M1n+CNmLtUBlgMF7X//lmbBKzT0xL5
         H3MwPw3ptWeFG3t1nfPqIiOf4zvFpUCqVuC5ao8povRk9y+jtzyubqZutOCD7H+VST8K
         dlZH6P5HDkrUBkGXa1GOvVFlIvUiz7ivfclFA/Dux4aloh5nyTgiGBIfCwKdVDEFGyHw
         MzAw==
X-Forwarded-Encrypted: i=1; AL+hErHJDWUCTz9LeY4cV5oMxJYff01IKLOzvBQk9fbB3wV8VeNJhYKjWAmFfENxWlw/8Fsmypr+r18MdNuE@vger.kernel.org
X-Gm-Message-State: APuU4Z+lzJqtdTibzA9MdrEu7Gd0cgCwFMXTvk0Pz4+2Hiv/euRF1CZe
	F8fIHGUChzgmrwFEly4AZEfto3preEojDohHXh5wUi4M8kMw8l7E+osT
X-Gm-Gg: AZFdTZc71joZOwOxoldCuWJDlQsvymKU5NwLMuXAdTtHW/KrWmTqeDRsEIPCdcxhM0g
	Yo8ZnEoAKjwO6hHI9kslfP/rOeDKKEl5XllsOTGlDr3I1xAvQJaBWTU0YgZB1GUOUJJvRGnkSLq
	Q26KPMNjttjet5qOyvJYntVozj/B0BXLSX0BcOnOQG8Wo+EdrDhOyGbZeyaFHqcRANfAdahJ1pI
	ewln7XMex+gTJF5bv4CqQzVY52jVIsfSMX1t7Lq5nDrvQjmBxp5zdoYlxFrMe6xbxpbTRNQgInh
	lZ7Bdv0KFb2Ie7RoC0QkcLIHMqfKl2AY7kf6CmiPD4qjUl8eWH50uAtPBXKjMWx5gyc+z44OcQP
	MrymQcHLqqca8lKcWZA3CHuxVByROBeEzU0XdNiXnO5tUoWDO7RaahQcv2WuHXBROFNtkIjKI9P
	WKpvqzA1nEhvBJfc4n/FbJe6I2PYMpMpI11o0XVBJFQZkrQdUCvd1rGE/xZ639Y2amJmTRyFPRX
	S/IpCjEZm7V+WrQ6G0sgpwTXOb7KiJq+/nfgiBOCi8wb0icnLDAgBhQCDPET2eifaV44FuNgr6o
	41MqIV+vzsFmJX89ZyFkCmvnyDkROlcfEkrDowlmWJqfXitN1NsJHpjxra2jCUznh3QptlKg143
	a3eQh0hnhQDMTUbqqGQVsLI5UrQOd81DUpHzEYo2KdXiCCUMTeeWeX290nS2OQPBv6tkLGIqi
X-Received: by 2002:a05:620a:171f:b0:93f:2cf4:e6dd with SMTP id af79cd13be357-94b0027e5f5mr387169685a.51.1797120372282;
        Sat, 12 Dec 2026 16:06:12 -0800 (PST)
Received: from wsfd-netdev58.anl.eng.rdu2.dc.redhat.com ([66.187.232.140])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94c27323300sm19211685a.23.2026.12.12.16.06.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 16:06:10 -0800 (PST)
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
Subject: [PATCH net-next 15/15] Documentation: describe QUIC protocol interface in quic.rst
Date: Sat, 12 Dec 2026 19:04:00 -0500
Message-ID: <312ad17a31ab5c9fdf19d160106993e821c4ae95.1797120240.git.lucien.xin@gmail.com>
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

This commit adds quic.rst to the documentation directory, providing
comprehensive information about the QUIC protocol. This new file
serves as a reference for users and developers seeking details on
QUIC implementation and usage.

Signed-off-by: Xin Long <lucien.xin@gmail.com>
---
Sashiko:
  - Ignore the concern about the example's call sequence. The diagram
    illustrates the high-level API call order, not the asynchronous
    handshake completion or callback handling details. It is not
    intended to be a complete implementation example.

  - Ignore the concern about the STREAM_STOP label. The diagram uses it
    as a high-level description of stream operations, not as the exact
    socket option name. The actual UAPI option is
    QUIC_SOCKOPT_STREAM_STOP_SENDING.
---
 Documentation/networking/index.rst |   1 +
 Documentation/networking/quic.rst  | 194 +++++++++++++++++++++++++++++
 MAINTAINERS                        |   1 +
 3 files changed, 196 insertions(+)
 create mode 100644 Documentation/networking/quic.rst

diff --git a/Documentation/networking/index.rst b/Documentation/networking/index.rst
index 44a422ad3b05..59cdfccc1f27 100644
--- a/Documentation/networking/index.rst
+++ b/Documentation/networking/index.rst
@@ -100,6 +100,7 @@ Contents:
    proc_net_tcp
    pse-pd/index
    psp
+   quic
    radiotap-headers
    rds
    regulatory
diff --git a/Documentation/networking/quic.rst b/Documentation/networking/quic.rst
new file mode 100644
index 000000000000..eff827698874
--- /dev/null
+++ b/Documentation/networking/quic.rst
@@ -0,0 +1,194 @@
+.. SPDX-License-Identifier: GPL-2.0
+
+=================
+Linux Kernel QUIC
+=================
+
+Introduction
+============
+
+The QUIC protocol, defined in RFC 9000, is a secure, multiplexed transport
+built on top of UDP. It enables low-latency connection establishment,
+stream-based communication with flow control, and supports connection
+migration across network paths, while ensuring confidentiality, integrity,
+and availability.
+
+This implementation introduces QUIC support in Linux Kernel, offering
+several key advantages:
+
+- **In-Kernel QUIC Support for Subsystems**: Enables kernel subsystems
+  such as SMB and NFS to operate over QUIC with minimal changes. Once the
+  handshake is complete via the net/handshake APIs, data exchange proceeds
+  over standard in-kernel transport interfaces.
+
+- **Standard Socket API Semantics**: Implements core socket operations
+  (listen(), accept(), connect(), sendmsg(), recvmsg(), close(),
+  getsockopt(), setsockopt(), getsockname(), and getpeername()),
+  allowing user space to interact with QUIC sockets in a familiar,
+  POSIX-compliant way.
+
+- **ALPN-Based Connection Dispatching**: Supports in-kernel ALPN
+  (Application-Layer Protocol Negotiation) routing, allowing demultiplexing
+  of QUIC connections across different user-space processes based
+  on the ALPN identifiers.
+
+- **Performance Enhancements**: Handles all control messages in-kernel
+  to reduce syscall overhead, supports sendfile() to avoid the extra
+  user-space copy of file data, and is structured to support future
+  enhancements such as a fully zero-copy data path and crypto hardware
+  offloads.
+
+This implementation offers fundamental support for the following RFCs:
+
+- RFC9000 - QUIC: A UDP-Based Multiplexed and Secure Transport
+- RFC9001 - Using TLS to Secure QUIC
+- RFC9002 - QUIC Loss Detection and Congestion Control
+- RFC9221 - An Unreliable Datagram Extension to QUIC
+- RFC9287 - Greasing the QUIC Bit
+- RFC9368 - Compatible Version Negotiation for QUIC
+- RFC9369 - QUIC Version 2
+
+The socket APIs for QUIC follow the RFC draft [1]_:
+
+- The Sockets API Extensions for In-kernel QUIC Implementations
+
+Implementation
+==============
+
+The central design is to implement QUIC within the kernel while delegating
+the handshake to userspace.
+
+Only the processing and creation of raw TLS Handshake Messages are handled
+in userspace, facilitated by a TLS library like GnuTLS. These messages are
+exchanged between kernel and userspace via sendmsg() and recvmsg(), with
+cryptographic details conveyed through control messages (cmsg).
+
+The entire QUIC protocol, aside from the TLS Handshake Messages processing
+and creation, is managed in the kernel. Rather than using an Upper Layer
+Protocol (ULP) layer, this implementation establishes a socket of type
+IPPROTO_QUIC (similar to IPPROTO_MPTCP), operating over UDP tunnels.
+
+For kernel consumers, they can initiate a handshake request from the kernel
+to userspace using the existing net/handshake netlink. The userspace
+component, such as tlshd service [2]_, then manages the processing
+of the QUIC handshake request.
+
+Handshake Architecture
+----------------------
+
+::
+
+  ┌──────┐  ┌──────┐
+  │ APP1 │  │ APP2 │ ...
+  └──────┘  └──────┘
+  ┌──────────────────────────────────────────┐
+  │     {quic_client/server_handshake()}     │<─────────────┐
+  └──────────────────────────────────────────┘       ┌─────────────┐
+   {send/recvmsg()}      {set/getsockopt()}          │    tlshd    │
+   [CMSG handshake_info] [SOCKOPT_CRYPTO_SECRET]     └─────────────┘
+                         [SOCKOPT_TRANSPORT_PARAM_EXT]    │   ^
+                │ ^                  │ ^                  │   │
+  Userspace     │ │                  │ │                  │   │
+  ──────────────│─│──────────────────│─│──────────────────│───│───────
+  Kernel        │ │                  │ │                  │   │
+                v │                  v │                  v   │
+  ┌──────────────────┬───────────────────────┐       ┌─────────────┐
+  │ protocol, timer, │ socket (IPPROTO_QUIC) │<──┐   │ handshake   │
+  │                  ├───────────────────────┤   │   │netlink APIs │
+  │ common, family,  │ outqueue  |  inqueue  │   │   └─────────────┘
+  │                  ├───────────────────────┤   │      │       │
+  │ stream, connid,  │         frame         │   │   ┌─────┐ ┌─────┐
+  │                  ├───────────────────────┤   │   │     │ │     │
+  │ path, pnspace,   │         packet        │   │───│ SMB │ │ NFS │...
+  │                  ├───────────────────────┤   │   │     │ │     │
+  │ cong, crypto     │       UDP tunnels     │   │   └─────┘ └─────┘
+  └──────────────────┴───────────────────────┘   └──────┴───────┘
+
+User Data Architecture
+----------------------
+
+::
+
+  ┌──────┐  ┌──────┐
+  │ APP1 │  │ APP2 │ ...
+  └──────┘  └──────┘
+   {send/recvmsg()}   {set/getsockopt()}              {recvmsg()}
+   [CMSG stream_info] [SOCKOPT_KEY_UPDATE]            [EVENT conn update]
+                      [SOCKOPT_CONNECTION_MIGRATION]  [EVENT stream update]
+                      [SOCKOPT_STREAM_OPEN/RESET/STOP]
+                │ ^               │ ^                     ^
+  Userspace     │ │               │ │                     │
+  ──────────────│─│───────────────│─│─────────────────────│───────────
+  Kernel        │ │               │ │                     │
+                v │               v │  ┌──────────────────┘
+  ┌──────────────────┬───────────────────────┐
+  │ protocol, timer, │ socket (IPPROTO_QUIC) │<──┐{kernel_send/recvmsg()}
+  │                  ├───────────────────────┤   │{kernel_set/getsockopt()}
+  │ common, family,  │ outqueue  |  inqueue  │   │{kernel_recvmsg()}
+  │                  ├───────────────────────┤   │
+  │ stream, connid,  │         frame         │   │   ┌─────┐ ┌─────┐
+  │                  ├───────────────────────┤   │   │     │ │     │
+  │ path, pnspace,   │         packet        │   │───│ SMB │ │ NFS │...
+  │                  ├───────────────────────┤   │   │     │ │     │
+  │ cong, crypto     │       UDP tunnels     │   │   └─────┘ └─────┘
+  └──────────────────┴───────────────────────┘   └──────┴───────┘
+
+Interface
+=========
+
+This implementation supports a mapping of QUIC into sockets APIs. Similar
+to TCP and SCTP, a typical Server and Client use the following system call
+sequence to communicate:
+
+::
+
+    Client                             Server
+  ──────────────────────────────────────────────────────────────────────
+  sockfd = socket(IPPROTO_QUIC)      listenfd = socket(IPPROTO_QUIC)
+  bind(sockfd)                       bind(listenfd)
+                                     listen(listenfd)
+  connect(sockfd)
+  quic_client_handshake(sockfd)
+                                     sockfd = accept(listenfd)
+                                     quic_server_handshake(sockfd, cert)
+
+  sendmsg(sockfd)                    recvmsg(sockfd)
+  close(sockfd)                      close(sockfd)
+                                     close(listenfd)
+
+Please note that quic_client_handshake() and quic_server_handshake()
+functions are currently sourced from libquic [3]_. These functions are
+responsible for receiving and processing the raw TLS handshake messages
+until the completion of the handshake process.
+
+For utilization by kernel consumers, it is essential to have tlshd
+service [2]_ installed and running in userspace. This service receives
+and manages kernel handshake requests for kernel sockets. In the kernel,
+the APIs closely resemble those used in userspace:
+
+::
+
+    Client                             Server
+  ────────────────────────────────────────────────────────────────────────
+  __sock_create(IPPROTO_QUIC, &sock)  __sock_create(IPPROTO_QUIC, &sock)
+  kernel_bind(sock)                   kernel_bind(sock)
+                                      kernel_listen(sock)
+  kernel_connect(sock)
+  tls_client_hello_x509(args:{sock})
+                                      kernel_accept(sock, &newsock)
+                                      tls_server_hello_x509(args:{newsock})
+
+  kernel_sendmsg(sock)                kernel_recvmsg(newsock)
+  sock_release(sock)                  sock_release(newsock)
+                                      sock_release(sock)
+
+Please be aware that tls_client_hello_x509() and tls_server_hello_x509()
+are APIs from net/handshake/. They are used to dispatch the handshake
+request to the userspace tlshd service and subsequently block until the
+handshake process is completed.
+
+The QUIC module is currently labeled as "EXPERIMENTAL".
+
+.. [1] https://datatracker.ietf.org/doc/html/draft-lxin-quic-socket-apis
+.. [2] https://github.com/oracle/ktls-utils
+.. [3] https://github.com/lxin/quic
diff --git a/MAINTAINERS b/MAINTAINERS
index 0675dbf094ac..c1ca132ff055 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -23347,6 +23347,7 @@ M:	Xin Long <lucien.xin@gmail.com>
 L:	quic@lists.linux.dev
 S:	Maintained
 W:	https://github.com/lxin/quic
+F:	Documentation/networking/quic.rst
 F:	include/linux/quic.h
 F:	include/uapi/linux/quic.h
 F:	net/quic/
-- 
2.47.1

