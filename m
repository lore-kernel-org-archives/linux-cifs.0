Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797120360;
	b=Gz1KAsIcJPwsFLIHzW9s41R/FyUvXit13ijooDMvkE89qhOK2HEQb+43Z5ns1KHeM8Cq
	 EAZxeMwgZOnXzTT0xqBv7C9o1Xxd8raND8WNTFoABu9OfAzuywJpegQxBZWxP38xqGwho
	 8oaRbTsX9C6DigLL4Jp+2QNyO3dq8+31WxzYiVztncfnYCBAjgJrRShk3TBfUjCXljZe3
	 EcdFvAO0f14lP7rSUjFzR3OOIt9cl2zbB9sYYVmCvteCGnBI4pl+UtBs5Y5H9IDNPiZfK
	 2rMqNMD4g+2eTr8UjSQCkcErfJyiGuwskBIrNN6P0UtOgxOUeR3xZaPXDLzbB71OZeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797120360;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=SnAkX1MbMcRCYT/U0azkkWWz+G426qbsS7mf7H1C3iM=;
	b=kVPv0Y6JKcl+giGtPpHpmFuCSrwmgKJobitVodVdwxVufBT4MUBgP/iYOXvqmk7amVjD
	 AbRM++qdy461p6grqaXiPAnzuMoEAeoBsji/2mGlaMDX2HIYo8TXlL2VW28QjGINXZBiZ
	 AWJLHiNSUUuWnCPSCRU6UPjew+ksoxHwRVje6ZlQ/xOT4u7sOabLex1zTD0yhMsWExEnG
	 N9K9Kklv2uMXMV9T4k//ZVSvjICIz6C6ctXYmPnKejXAaSTmGM1NLvrwRhQPAjdp2a22k
	 NLeyRCnPeT67u2MKkxjpk76w8B/M5yBUQwRAbYi3u5YCu3xfskzHeFJK8IXkDFDWcng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="wGp/05aQ";
	arc=none smtp.remote-ip=209.85.222.181
Received: from mail-qk1-f181.google.com (mail-qk1-f181.google.com [209.85.222.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE629606A32E
	for <linux-cifs@vger.kernel.org>; Sun, 13 Dec 2026 00:05:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE629606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wGp/05aQ
Received: by mail-qk1-f181.google.com with SMTP id af79cd13be357-94b0803169eso38344485a.3
        for <linux-cifs@vger.kernel.org>; Sat, 12 Dec 2026 16:05:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797120358; x=1797725158; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SnAkX1MbMcRCYT/U0azkkWWz+G426qbsS7mf7H1C3iM=;
        b=wGp/05aQYE22/ZIymanIE5GDJaIFcDEmmR/It/CS/XMt1j0ImeB6t8VCsqEfP7iEY/
         TpUUHNiLJuAESBDy8E34JQe4m+hKfE9UXRB366bSrB7jHVd/z3CTa2dtAAtUhTKdqO03
         64CICM/Rzm2dxwcjbL6dRLsKZ+FIhGEen9mUaiwgJQkUcdxqH7TUOrR1zruS3areyCe7
         m307FvQfmmgLjgqQCgFUn2+0j4QojGkbtyEH6uOtDVMzR32i9f2hHgw7L9qsRtsn9tB9
         XL4L1YEnODxHH4aWpa7e+i9zqHY2cIcbEho48TlH764JR0JoZnf3ux9IKWZbRayVf8B3
         Hmmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797120358; x=1797725158;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SnAkX1MbMcRCYT/U0azkkWWz+G426qbsS7mf7H1C3iM=;
        b=iHLzLq5hLVPROSJAc7Tv89sBCGZQcVOtj5AORT9EOQzhUBg/lhPH7S1UIDK47svx3R
         DxoPQUMyEcy/jAhHop3QNqof9qsufxG9cOe0uMr77tL/KWWjYCGHT/s/PUT6B+S/Aeaq
         QVDVWL9uj8ncWSQ7MnuVDEmGnDZvk402Swe4NAhSuLOiQ9EH+d9sm989UXQP5d+84pr1
         2G7U6JP8A/dE/Nx679iXXI7Vk3PM6W2D2LY4I5LhjgdhM6vvuTZk80p0zrA1ABuGWG4T
         PcqqqYeelhqvRX8oqVKlCKQyLLkJCjVHnK6vBYuHQiYaC6nqZAya20TAeRdev8v0A89H
         XiDQ==
X-Forwarded-Encrypted: i=1; AL+hErEq5wFI5gbX/iwzKP0Q92zTcnNPCNyf7nbJroCGW0Vw4odqXtt7dQwjDBPIOXuei9HzG1qDS3652rXa@vger.kernel.org
X-Gm-Message-State: APuU4Z9vNvtyg38u5srg7dcLk69TS38arvlMry5mw+nHbBFFf4y+ZE0G
	lmZucLYsFUTHu05v4Pm3aETC864fVl2OlZpBb+HqQKhCjVj0Q91y50rq
X-Gm-Gg: AZFdTZctGaPJUunlCOyA8DZXt3hiyFl+AuW2ejYm4DlvG3KZtClEEQC9IsU4MOM+RQ/
	dQJmgzGZIiZ1HeNq+l09UUrof+hs+bt+AFaVsLiwOl8kVAciA0wbkrLwpm6e/Y/KvcAqQFKJ6W5
	GcrNc4SK/tqrmIT/nvIpmi/vwML4/CvhVZl8qrZ1hqRveT2CR3udtAhVFVs1ICw6Z+K3NPqzx3Z
	yMqMkUfAWxnqY16qVYNKdGTewNFN58LmAluAWatE17znQy3K066fCps27oojZtBXlFU6L9Ya+oL
	/lTfN+ERD0wSA3NFvg65DbOb10J8qxC3FnWK16jkhdjnoFebc7Z7tzeCs+EUYa9HVLv4eUfp4V/
	pMtlNhbw9iPDN1l79DbNo/Y63wkdGGPQ9RZhAieU8qVs4gVfZV9No+qjFVX4BjwHn7Eq0guquE5
	hI4tFUkerUxWXsMDdvwi1KsWo8TicPTSSxwq1gAH6De2CI4hqnVQ7OclonDLLRaZzVpDPKrdGWu
	JLdpDjCL9dKo5JrLoK3UfiVq5erv/9VK77IUuAx5xGEPtaBdYJew9C2n4b3SKnq/8TBRd17HSlo
	X66iU8Gct3ThjqgvELm7Yd4adMCOPRNMG1C9MmfH73gVhA9olBlWhbwdOQ1ZMF7K3sMTwUdfCpI
	vVLJiBjjQ4fBzt8kaFijuznl7CcWy0BlwVsSo1/Yso9yl8EAxvQ7ZEojWgMjlepbXcUfquC57
X-Received: by 2002:a05:620a:44c2:b0:949:3302:1d9f with SMTP id af79cd13be357-94b003c0686mr412214385a.78.1797120357264;
        Sat, 12 Dec 2026 16:05:57 -0800 (PST)
Received: from wsfd-netdev58.anl.eng.rdu2.dc.redhat.com ([66.187.232.140])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94c27323300sm19211685a.23.2026.12.12.16.05.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 16:05:56 -0800 (PST)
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
Subject: [PATCH net-next 09/15] quic: support bind/listen/connect/accept/close()
Date: Sat, 12 Dec 2026 19:03:54 -0500
Message-ID: <2669ef6a72ee8334b3066519943062c8f3ab1e15.1797120240.git.lucien.xin@gmail.com>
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

This patch adds support for bind(), listen(), connect(), accept(), poll(),
close(), and shutdown() on QUIC sockets.

1. bind()

This patch implements quic_bind() to allow applications to bind a QUIC
endpoint to a local address and port and associate it with a lower-layer
UDP (tunnel) socket.

Applications use bind() to specify with which local address and port the
QUIC endpoint should associate itself.

The function prototype of bind() is

  int bind(int sd,
           struct sockaddr *addr,
           socklen_t addrlen);

and the arguments are

  sd: The socket descriptor returned by socket().
  addr: The address structure (struct sockaddr_in for an IPv4 address or
    struct sockaddr_in6 for an IPv6 address).
  addrlen: The size of the address structure.

bind() returns 0 on success and -1 in case of an error.

Applications cannot call bind() multiple times to associate multiple
addresses with an endpoint. After the first bind() call, all subsequent
calls will return an error. However, multiple applications may bind() to
the same address and port, sharing the same lower UDP socket in the kernel.

The IP address part of addr can be specified as a wildcard (e.g.,
INADDR_ANY for IPv4 or IN6ADDR_ANY_INIT or in6addr_any for IPv6).
If the IPv4 sin_port or IPv6 sin6_port is set to 0, the operating
system will choose an ephemeral port for the endpoint.

If bind() is not explicitly called before connect() on the client, the
system will automatically determine a valid source address based on the
routing table and assign an ephemeral port to bind the socket during
connect().

Completing the bind() process does not permit the QUIC endpoint to accept
inbound QUIC connection requests on the server. This capability is only
enabled after a listen() system call, is performed on the socket.

2. listen()

This patch implements quic_inet_listen() to auto-bind if necessary,
generate and install connection IDs, install initial keys for Retry and
Stateless Reset tokens, and register the socket in the listen hash table.

An application uses listen() to mark a socket as being able to accept new
connections.

The function prototype is

  int listen(int sd,
             int backlog);

and the arguments are

  sd: The socket descriptor of the endpoint.
  backlog: If backlog is non-zero, enable listening, else disable
    listening.

listen() returns 0 on success and -1 in case of an error.

Since ALPNs are considered when inserting a listen socket into the
hash table in quic_hash(), this allows the kernel to parse ALPN from
a Client Initial packet and direct the incoming request accordingly to
different listening sockets bound to the same address and port. These
sockets may belong to different user processes or kernel threads.

The ALPNs for sockets are configured via a socket option (added later)
prior to calling listen(). If no ALPNs are set before listen(), the
listening socket will only be able to accept client connections that
do not specify any ALPN.

3. connect()

This patch implements quic_connect() to perform destination routing,
select a source address and port (auto-binding if bind() was not
called), set socket addresses, generate connection IDs, and install
initial keys required for encrypting handshake packets.

Application use connect() to get the socket ready for handshake.

The function prototype is

  int connect(int sd,
              const struct sockaddr *addr,
              socklen_t addrlen);

and the arguments are

  sd: The socket descriptor of the endpoint.
  addr: The address structure (struct sockaddr_in for an IPv4 address
    or struct sockaddr_in6 for an IPv6 address).
  addrlen: The size of the address structure.

connect() returns 0 on success and -1 on error.

connect() must be called before sending any handshake message.

While implementing quic_connect(), also add a !quic_v6_is_any_addr(sa)
check in quic_flow_route() to allow an IPv6 socket bound to :: to
connect to an IPv4 address or an IPv4-mapped IPv6 address.

4. accept()

This patch implements quic_accept() to allow applications to accept
incoming QUIC connection requests. The function blocks until a connection
request is available in the accept queue. It then removes the request,
allocates a new socket, and transfers transport parameters and
configuration from the listening socket.

The new socket is initialized via sk_prot->init() and shares the
listener's UDP tunnel socket, followed by connection ID generation and
installation of initial keys needed to decrypt Client Initial packets.

Applications use the accept() call to remove a QUIC connection request
from the accept queue of the endpoint. A new socket descriptor will be
returned from accept() to represent the newly formed connection request.

The function prototype is

  int accept(int sd,
             struct sockaddr *addr,
             socklen_t *addrlen);

and the arguments are

  sd: The socket descriptor of the endpoint.
  addr: The address structure (struct sockaddr_in for an IPv4 address or
    struct sockaddr_in6 for an IPv6 address).
  addrlen: The size of the address structure.

The function returns the socket descriptor for the newly formed connection
request on success and -1 in case of an error.

Note that the incoming Client Initial packet triggers the accept() call,
and the TLS message carried by the Client Initial packet will be queued
in the receive queue of the socket returned by accept(). This TLS message
will then be received and processed by userspace through the returned
socket, ensuring that the TLS handshake is completed in userspace.

5. poll()

Applications use poll() (as well as epoll or select) to monitor socket
readiness for reading, writing, error conditions, or connection closure.

Polling behavior is as follows:

  EPOLLIN / EPOLLRDNORM is returned when there is incoming application
  data or, in the case of a listening socket, pending connection requests.

  EPOLLOUT / EPOLLWRNORM is returned when the socket has sufficient
  buffer space for writing.

  EPOLLERR or EPOLLPRI is returned if the socket has encountered an
  error.

  On connection closure, most poll flags are typically returned to
  notify the application.

6. close()

Applications use close() to gracefully close down a connection.

The function prototype is

  int close(int sd);

and the arguments are

  sd: The socket descriptor of the connection to be closed.
  close() returns 0 on success and -1 in case of an error.

After an application calls close() on a socket descriptor, no further
socket operations will succeed on that descriptor.

close() will send a CLOSE frame to the peer. The close information can
be set via the CONNECTION_CLOSE socket option (added later) before
calling close().

7. shutdown()

QUIC differs from TCP in that it does not have half close semantics.

The function prototype is

  int shutdown(int sd,
               int how);

and the arguments are

  sd: The socket descriptor of the connection to be closed.

  how: Specifies the type of shutdown

    SHUT_RD: Closes the connection locally without sending a CLOSE frame;
      both send and receive operations then fail, and incoming data is
      discarded quietly. The peer is not notified.
    SHUT_WR: Closes the connection and sends a CLOSE frame. Send operations
      then fail.
    SHUT_RDWR: Same as SHUT_WR.

shutdown() returns 0 on success and -1 in case of an error.

The implementation is capable of unblocking sendmsg() and recvmsg() with
SHUT_RDWR. It is not supported on listening sockets, and accept() continues
to work normally.

This patch also updates quic_conn_id_add() to accept a NULL data argument,
allowing listen sockets to skip inserting the source connection ID into
the hash table, and adds quic_path_share_usock() in path.c to inherit
the listen socket's UDP binding for accepted sockets.

quic_hash() now calls reuseport_alloc() and reuseport_add_sock(), while
quic_listen_sock_lookup() calls reuseport_select_sock() to support
SO_REUSEPORT.

Signed-off-by: Xin Long <lucien.xin@gmail.com>
Signed-off-by: Pengtao He <hepengtao@xiaomi.com>
Signed-off-by: Moritz Buhl <mbuhl@openbsd.org>
Signed-off-by: Stefan Metzmacher <metze@samba.org>
Signed-off-by: Tyler Fanelli <tfanelli@redhat.com>
Signed-off-by: Ömer Mete Kaya <omermetekaya0@gmail.com>
Signed-off-by: Shardul Bankar <shardul.b@mpiricsoftware.com>
---
Sashiko:
  - Ignore the concern about the early return for listening sockets
    bypassing the error checks in quic_inet_poll(). QUIC listening sockets
    currently do not report network errors, consistent with TCP listening
    socket behavior, so there is no error state that needs to be exposed
    through poll() or epoll() for listening sockets.

  - Ignore the concern about a lost wakeup in quic_wait_for_accept(). The
    accept queue is checked and modified under the socket lock, so a new
    item cannot be enqueued concurrently between the list_empty() check and
    prepare_to_wait_exclusive(). Therefore, there is no TOCTOU race or lost
    wakeup here.

  - Ignore the concern about SHUT_RD closing the connection without sending
    a CLOSE frame in quic_shutdown(). In QUIC, SHUT_RD is intentionally
    defined to close the local connection without sending an
    application-level CONNECTION_CLOSE frame.

  - Ignore the concern about leaking nsk on the error path in
    quic_accept(). sk_common_release() calls sock_put() internally, so the
    final reference to the cloned socket is released there. No additional
    sock_put(nsk) is required in this path.

  - Ignore the concern about the zeroed list_head structures causing a NULL
    pointer dereference in the error path in quic_accept().
    quic_accept_sock_init() calls quic_init_sock() first, which initializes
    the internal QUIC structures and their list_heads before any subsequent
    initialization can fail. Therefore, even if quic_accept_sock_init()
    returns an error, the lists used by quic_destroy_sock() are properly
    initialized before sk_common_release() is called.

  - Ignore the concern about a use-after-free in the quic_inet_listen()
    error path. The socket state is set to QUIC_SS_CLOSED before
    release_sock(sk) is called. If release_sock() processes any queued
    packets through quic_packet_process(), it will detect the closed state
    and return without accessing the freed QUIC crypto or connection-ID
    state. Therefore, processing the backlog after the cleanup does not
    result in a use-after-free.

  - Ignore the concern about retrying listen() or connect() after the error
    path. When listen() is retried, the QUIC implementation re-allocates
    and initializes the crypto contexts and connection ID sets before using
    them again. Therefore, the previously freed state is not reused, and
    there is no use-after-free or memory corruption from retrying. The same
    applies to connect(): the required QUIC state is re-allocated and
    initialized on a subsequent attempt.

  - Ignore the concern about double-decrementing sockets_allocated in
    quic_accept(). sk_clone() increments it once, and the corresponding
    sk_sockets_allocated_dec() immediately accounts for that reference.
    quic_accept_sock_init() subsequently calls quic_init_sock(), which
    increments it again even if initialization fails. Therefore, the
    cleanup path does not result in a double decrement.

  - Ignore the concern about quic_inet_poll() reporting EPOLLERR for newly
    created sockets. Calling poll() or epoll() on a newly created QUIC
    socket before connect() or listen() is not a supported usage pattern.
    The QUIC_SS_CLOSED state is therefore sufficient to report the
    closed-state events here, without distinguishing newly allocated
    sockets from closed connections.

  - Ignore the concern about freeing the connection IDs and paths in
    quic_destroy_sock() while RCU readers are active. quic_path_unbind()
    does not free the path/address storage; it only clears the address
    state. quic_conn_id_set_free() also does not immediately free source
    Connection IDs: their destruction is deferred through call_rcu().
    Therefore, concurrent RCU readers cannot access freed Connection ID
    memory, and there is no UAF regression requiring these structures to
    be moved to quic_sock_destruct().

  - Ignore the concern about shutdown() changing a listening socket to
    QUIC_SS_CLOSED. In inet_shutdown(), a listening socket does not invoke
    the protocol's shutdown() callback; it uses sk->sk_prot->disconnect()
    instead. Therefore, this quic_shutdown() path is not reached for
    listening sockets, and it cannot cause the described hash-table
    corruption.

  - Ignore the concern about leaking the request socket when
    quic_accept_sock_init() fails. These failures can only be caused by
    -ENOMEM, so the request should remain on the accept queue and be
    retried by a subsequent accept() call. We intentionally do not dequeue
    or free the request in this error path.

  - Ignore the concern about pktoptions and rxpmtu not being cleared in
    quic_accept_sock_init(). These fields are never set for QUIC sockets.
    rxpmtu is populated through IPv6 output path used by ip6_append_data(),
    which QUIC does not use; QUIC transmits through udp_tunnel6_xmit_skb().
    Similarly, QUIC has its own receive path and does not use the TCP IPv6
    receive logic that populates pktoptions. Therefore, the shallow copy
    from the listening socket cannot leave either field referencing shared
    state, and there is no double-free risk.

  - Ignore the concern about quic_wait_for_accept() potentially hanging
    after shutdown() on a listening socket. quic_disconnect() intentionally
    returns -EOPNOTSUPP, so shutdown is not supported for listening QUIC
    sockets. The socket therefore remains in the listening state, and
    quic_accept() is expected to continue working normally.

  - Ignore the concern about treating listen(fd, 0) as an instruction to
    exit the listening state. This behavior is intentional and consistent
    with sctp_inet_listen(), where a zero backlog is used to stop listening
    and release the associated protocol state.

  - Ignore the concern about dual-stack address handling in
    quic_inet_getname(). IPv6 QUIC sockets allow IPv4 addresses and store
    them internally as IPv4-mapped IPv6 addresses in sk->sk_v6_daddr /
    sk->sk_v6_rcv_saddr. Therefore, quic_v6_get_sk_addr() intentionally
    converts IPv4-mapped addresses back to AF_INET before returning them
    to userspace.

  - Ignore the concern about memcmp() allowing a specific-address socket to
    conflict with a wildcard listener in quic_hash(). QUIC intentionally
    allows a wildcard listener and other sockets bound to specific
    addresses on the same port; incoming connections first match the
    specific address and fall back to the wildcard address. This address
    comparison is primarily for sk_reuseport, which requires sockets to use
    exactly the same address.

  - Ignore the concern about a use-after-free when dropping the socket lock
    in quic_listen_sock_switch(). This function is always called through
    quic_packet_deferred_work(), which holds a reference to sk before
    scheduling the work. Therefore, the socket remains alive while the lock
    is temporarily released and reacquired.

  - Ignore the concern about the missing len < length check after
    quic_get_int() for alpns in quic_listen_sock_lookup(). alpns is built
    by quic_packet_get_alpn(), which validates each ALPN entry and
    guarantees that the remaining length is at least the decoded entry
    length before quic_listen_sock_lookup() processes it.

  - Ignore the concern about misrouting connections without an ALPN
    extension. When the ClientHello is parsed successfully and contains no
    ALPN extension, quic_packet_get_alpn() sets alpn->len to 0 and
    alpn->data to a non-NULL pointer. Therefore, quic_listen_sock_lookup()
    still performs the ALPN matching logic rather than treating every
    listening socket as a match.

  - Ignore the concern about quic_pnspace() returning NULL in
    quic_accept(). The listening socket is fully initialized by
    quic_init_sock(), which allocates all packet number spaces before
    the socket can enter the listening state.  The NULL checks in
    quic_destroy_sock() handle partial initialization failures.

  - Ignore the concern about a torn 64-bit read of the time field in
    quic_accept(). Both the write in quic_accept() and the read in
    quic_accept_sock_exists() are serialized by the listening socket lock.
    Backlog processing reads the field while the socket is still owned
    during release_sock()'s backlog drain, so there is no concurrent
    access, including on 32-bit architectures.

  - Ignore the concern about sk_unhashed() always returning true for
    sockets inserted with __sk_nulls_add_node_rcu(). sk_node and
    sk_nulls_node are members of a union in struct sock_common and share
    the same pprev field. Hash insertion sets this field to a non-NULL
    value, so sk_unhashed() correctly returns false and quic_unhash()
    proceeds to remove the socket from the hash table. This is also the
    standard kernel pattern used by TCP.

  - Ignore the concern about missing wakeups after quic_set_state(sk,
    QUIC_SS_CLOSED). quic_set_state() already calls
    sk->sk_state_change(sk), which wakes waiters on sk_sleep(sk).
    Therefore, both the listen-exit and close paths notify threads blocked
    in quic_wait_for_accept().
---
 net/quic/connid.c   |  64 +++---
 net/quic/family.c   | 136 +++++++++++-
 net/quic/family.h   |   4 +
 net/quic/path.c     |  13 ++
 net/quic/path.h     |   3 +
 net/quic/protocol.c | 136 +++++++++++-
 net/quic/socket.c   | 528 +++++++++++++++++++++++++++++++++++++++++++-
 7 files changed, 844 insertions(+), 40 deletions(-)

diff --git a/net/quic/connid.c b/net/quic/connid.c
index 1ddf8bc9b791..cfad9968c779 100644
--- a/net/quic/connid.c
+++ b/net/quic/connid.c
@@ -113,7 +113,8 @@ static void quic_conn_id_del(struct quic_common_conn_id *common)
 }
 
 /* Add a connection ID with sequence number and associated private data to the
- * connection ID set.
+ * connection ID set.  A source connection ID added with NULL data is not
+ * inserted into the hashtable.
  */
 int quic_conn_id_add(struct quic_conn_id_set *id_set,
 		     struct quic_conn_id *conn_id, u32 number, void *data,
@@ -154,42 +155,43 @@ int quic_conn_id_add(struct quic_conn_id_set *id_set,
 		return -ENOMEM;
 	common->id = *conn_id;
 	common->number = number;
+	if (!data)
+		goto out;
 	if (!id_set->source) {
 		/* For destination connection IDs, copy the stateless reset
-		 * token if available.
+		 * token.
 		 */
-		if (data) {
-			d_conn_id = (struct quic_dest_conn_id *)common;
-			memcpy(d_conn_id->token, data, QUIC_CONN_ID_TOKEN_LEN);
-		}
-	} else {
-		/* For source connection IDs, mark as hashed and insert into
-		 * the global source connection ID hashtable.
-		 */
-		common->hashed = true;
-		s_conn_id = (struct quic_source_conn_id *)common;
-		s_conn_id->sk = data;
-		net = sock_net(s_conn_id->sk);
-
-		head = quic_source_conn_id_head(net, common->id.data,
-						common->id.len);
-		spin_lock_bh(&head->lock);
-
-		/* Check for collision before inserting */
-		hlist_nulls_for_each_entry(pos, node, &head->head, node) {
-			if (net != sock_net(pos->sk))
-				continue;
-			if (quic_conn_id_cmp(&pos->common.id, &common->id))
-				continue;
-			spin_unlock_bh(&head->lock);
-			kfree(common);
-			WARN_ON_ONCE(1);
-			return -EEXIST;
-		}
+		d_conn_id = (struct quic_dest_conn_id *)common;
+		memcpy(d_conn_id->token, data, QUIC_CONN_ID_TOKEN_LEN);
+		goto out;
+	}
 
-		hlist_nulls_add_head_rcu(&s_conn_id->node, &head->head);
+	/* For source connection IDs, mark as hashed and insert into the global
+	 * source connection ID hashtable.
+	 */
+	common->hashed = true;
+	s_conn_id = (struct quic_source_conn_id *)common;
+	s_conn_id->sk = data;
+	net = sock_net(s_conn_id->sk);
+
+	head = quic_source_conn_id_head(net, common->id.data, common->id.len);
+	spin_lock_bh(&head->lock);
+
+	/* Check for collision before inserting */
+	hlist_nulls_for_each_entry(pos, node, &head->head, node) {
+		if (net != sock_net(pos->sk))
+			continue;
+		if (quic_conn_id_cmp(&pos->common.id, &common->id))
+			continue;
 		spin_unlock_bh(&head->lock);
+		kfree(common);
+		WARN_ON_ONCE(1);
+		return -EEXIST;
 	}
+
+	hlist_nulls_add_head_rcu(&s_conn_id->node, &head->head);
+	spin_unlock_bh(&head->lock);
+out:
 	list_add_tail(&common->list, list);
 
 	if (number == quic_conn_id_last_number(id_set) + 1) {
diff --git a/net/quic/family.c b/net/quic/family.c
index 61fc730d2a41..9e118da14df5 100644
--- a/net/quic/family.c
+++ b/net/quic/family.c
@@ -266,6 +266,125 @@ static u8 quic_v6_get_msg_ecn(struct sk_buff *skb)
 	return (ipv6_get_dsfield(ipv6_hdr(skb)) & INET_ECN_MASK);
 }
 
+static int quic_v4_get_user_addr(struct sock *sk, union quic_addr *a,
+				 struct sockaddr *addr, int addr_len, bool bind,
+				 bool any)
+{
+	struct net *net = sock_net(sk);
+	__be32 s_addr;
+	bool is_any;
+	int tb_id;
+
+	if (addr_len < sizeof(struct sockaddr_in) || addr->sa_family != AF_INET)
+		return -EINVAL;
+	s_addr = quic_addr(addr)->v4.sin_addr.s_addr;
+	if (ipv4_is_multicast(s_addr))
+		return -EINVAL;
+	is_any = (s_addr == htonl(INADDR_ANY));
+	if (is_any && !any)
+		return -EINVAL;
+
+	if (bind && !is_any && !inet_can_nonlocal_bind(net, inet_sk(sk))) {
+		tb_id = l3mdev_fib_table_by_index(net, sk->sk_bound_dev_if);
+		if (!tb_id)
+			tb_id = RT_TABLE_LOCAL;
+		if (inet_addr_type_table(net, s_addr, tb_id) != RTN_LOCAL)
+			return -EADDRNOTAVAIL;
+	}
+
+	memcpy(a, addr, offsetof(struct sockaddr_in, __pad));
+	return 0;
+}
+
+static int quic_v6_get_user_addr(struct sock *sk, union quic_addr *a,
+				 struct sockaddr *addr, int addr_len, bool bind,
+				 bool any)
+{
+	u32 len = sizeof(struct sockaddr_in);
+	struct net *net = sock_net(sk);
+	struct net_device *dev = NULL;
+	struct sockaddr_in sin = {};
+	union quic_addr *ua;
+	bool is_any, local;
+	int type;
+
+	if (addr_len < len)
+		return -EINVAL;
+
+	if (addr->sa_family != AF_INET6) {
+		if (ipv6_only_sock(sk))
+			return -EINVAL;
+		return quic_v4_get_user_addr(sk, a, addr, addr_len, bind, any);
+	}
+
+	len = sizeof(struct sockaddr_in6);
+	if (addr_len < len)
+		return -EINVAL;
+	ua = quic_addr(addr);
+	type = ipv6_addr_type(&ua->v6.sin6_addr);
+	if (type == IPV6_ADDR_MAPPED) {
+		if (ipv6_only_sock(sk))
+			return -EINVAL;
+
+		sin.sin_family = AF_INET;
+		sin.sin_port = ua->v6.sin6_port;
+		sin.sin_addr.s_addr = ua->v6.sin6_addr.s6_addr32[3];
+
+		addr_len = sizeof(sin);
+		addr = (struct sockaddr *)&sin;
+		return quic_v4_get_user_addr(sk, a, addr, addr_len, bind, any);
+	}
+	is_any = (type == IPV6_ADDR_ANY);
+	if (!is_any && !(type & IPV6_ADDR_UNICAST))
+		return -EINVAL;
+	if (is_any && !any)
+		return -EINVAL;
+
+	local = (bind && !is_any && !ipv6_can_nonlocal_bind(net, inet_sk(sk)));
+	if (type & IPV6_ADDR_LINKLOCAL) {
+		if (!ua->v6.sin6_scope_id)
+			return -EINVAL;
+
+		rcu_read_lock();
+		dev = dev_get_by_index_rcu(net, ua->v6.sin6_scope_id);
+		if (!dev) {
+			rcu_read_unlock();
+			return -EINVAL;
+		}
+		/* Validate addr ownership if binding without nonlocal_bind. */
+		if (local && !ipv6_chk_addr(net, &ua->v6.sin6_addr, dev, 0)) {
+			rcu_read_unlock();
+			return -EADDRNOTAVAIL;
+		}
+		rcu_read_unlock();
+	} else if (local) {
+		rcu_read_lock();
+		if (sk->sk_bound_dev_if) {
+			dev = dev_get_by_index_rcu(net, sk->sk_bound_dev_if);
+			if (!dev) {
+				rcu_read_unlock();
+				return -EINVAL;
+			}
+		}
+		if (!ipv6_chk_addr(net, &ua->v6.sin6_addr, dev, 0)) {
+			rcu_read_unlock();
+			return -EADDRNOTAVAIL;
+		}
+		rcu_read_unlock();
+	}
+
+	memcpy(a, addr, len);
+
+	/* Clear sin6_flowinfo and sin6_scope_id so listen socket address
+	 * comparison can rely on memcmp() for hashing and lookup.
+	 */
+	if (any)
+		a->v6.sin6_flowinfo = 0;
+	if (!(type & IPV6_ADDR_LINKLOCAL))
+		a->v6.sin6_scope_id = 0;
+	return 0;
+}
+
 static bool quic_v4_cmp_sk_addr(struct sock *sk, union quic_addr *a,
 				union quic_addr *addr)
 {
@@ -397,7 +516,12 @@ void quic_udp_conf_init(struct sock *sk, struct udp_port_cfg *conf,
 int quic_flow_route(struct sock *sk, union quic_addr *da, union quic_addr *sa,
 		    struct flowi *fl)
 {
-	if (sa->sa.sa_family && da->sa.sa_family != sa->sa.sa_family)
+	/* Exempt only an IPv6 wildcard source: its dual-stack tunnel socket
+	 * can reach either family. An IPv4 wildcard stays tied to its AF_INET
+	 * socket and must not serve an IPv6 destination.
+	 */
+	if (sa->sa.sa_family && da->sa.sa_family != sa->sa.sa_family &&
+	    !(sa->sa.sa_family == AF_INET6 && quic_v6_is_any_addr(sa)))
 		return -EINVAL;
 
 	return quic_af_ipv4(da) ? quic_v4_flow_route(sk, da, sa, fl) :
@@ -434,6 +558,16 @@ u8 quic_get_msg_ecn(struct sk_buff *skb)
 				    quic_v6_get_msg_ecn(skb);
 }
 
+int quic_get_user_addr(struct sock *sk, union quic_addr *a,
+		       struct sockaddr *addr, int addr_len, bool bind,
+		       bool any)
+{
+	memset(a, 0, sizeof(*a));
+	return quic_pf_ipv4(sk) ?
+	       quic_v4_get_user_addr(sk, a, addr, addr_len, bind, any) :
+	       quic_v6_get_user_addr(sk, a, addr, addr_len, bind, any);
+}
+
 bool quic_cmp_sk_addr(struct sock *sk, union quic_addr *a,
 		      union quic_addr *addr)
 {
diff --git a/net/quic/family.h b/net/quic/family.h
index 218edf226a64..05bbcd9ee2f1 100644
--- a/net/quic/family.h
+++ b/net/quic/family.h
@@ -34,6 +34,10 @@ void quic_get_msg_addrs(struct sk_buff *skb, union quic_addr *da,
 int quic_get_mtu_info(struct sk_buff *skb, u32 *info);
 u8 quic_get_msg_ecn(struct sk_buff *skb);
 
+int quic_get_user_addr(struct sock *sk, union quic_addr *a,
+		       struct sockaddr *addr, int addr_len, bool bind,
+		       bool any);
+
 bool quic_cmp_sk_addr(struct sock *sk, union quic_addr *a,
 		      union quic_addr *addr);
 int quic_get_sk_addr(struct socket *sock, struct sockaddr *a, int peer);
diff --git a/net/quic/path.c b/net/quic/path.c
index 7f56afc6d5cb..57e444adedf4 100644
--- a/net/quic/path.c
+++ b/net/quic/path.c
@@ -246,6 +246,19 @@ int quic_path_bind(struct sock *sk, struct quic_path_group *paths, u8 path)
 	return -EADDRINUSE;
 }
 
+/* Share paths' path[0] UDP tunnel socket with npaths, taking a reference
+ * released by quic_path_unbind(). The caller must keep the source alive.
+ */
+void quic_path_share_usock(struct quic_path_group *npaths,
+			   struct quic_path_group *paths)
+{
+	struct quic_udp_sock *us = paths->path[0].udp_sk;
+
+	if (WARN_ON_ONCE(!us || !quic_udp_sock_get(us)))
+		return;
+	quic_path_set_udp_sk(&npaths->path[0], us);
+}
+
 /* Swaps the active and alternate QUIC paths.
  *
  * Promotes the alternate path (path[1]) to become the new active path
diff --git a/net/quic/path.h b/net/quic/path.h
index 4a07db9450f2..3e6f79ab8324 100644
--- a/net/quic/path.h
+++ b/net/quic/path.h
@@ -174,6 +174,9 @@ void quic_path_init(struct quic_path_group *paths);
 
 bool quic_path_detect_alt(struct quic_path_group *paths, union quic_addr *sa,
 			  union quic_addr *da, struct sock *sk);
+void quic_path_share_usock(struct quic_path_group *npaths,
+			   struct quic_path_group *paths);
+
 int quic_path_bind(struct sock *sk, struct quic_path_group *paths, u8 path);
 void quic_path_unbind(struct sock *sk, struct quic_path_group *paths, u8 path);
 void quic_path_swap(struct quic_path_group *paths);
diff --git a/net/quic/protocol.c b/net/quic/protocol.c
index a510f2ad2663..1643dcb12d2b 100644
--- a/net/quic/protocol.c
+++ b/net/quic/protocol.c
@@ -44,7 +44,91 @@ static int quic_inet_connect(struct socket *sock, struct sockaddr_unsized *addr,
 
 static int quic_inet_listen(struct socket *sock, int backlog)
 {
-	return -EOPNOTSUPP;
+	struct quic_conn_id_set *source, *dest;
+	struct quic_conn_id conn_id = {};
+	struct quic_path_group *paths;
+	struct quic_crypto *crypto;
+	struct sock *sk = sock->sk;
+	gfp_t gfp = GFP_KERNEL;
+	union quic_addr *a;
+	int err = -EINVAL;
+
+	lock_sock(sk);
+
+	crypto = quic_crypto(sk, QUIC_CRYPTO_INITIAL);
+	source = quic_source(sk);
+	dest = quic_dest(sk);
+	paths = quic_paths(sk);
+
+	if (!backlog) {
+		if (quic_is_listen(sk)) {
+			/* Exit listen state if backlog is zero. */
+			err = 0;
+			goto free;
+		}
+		goto out;
+	}
+
+	if (!sk_unhashed(sk)) { /* Already hashed/listening. */
+		if (quic_is_listen(sk)) {
+			sk->sk_max_ack_backlog = backlog;
+			err = 0;
+		}
+		goto out;
+	}
+
+	a = quic_path_saddr(paths, 0);
+	if (!a->v4.sin_port) { /* Auto-bind if not already bound. */
+		if (!a->sa.sa_family)
+			a->sa.sa_family = sk->sk_family;
+		err = quic_path_bind(sk, paths, 0);
+		if (err)
+			goto free;
+		quic_set_sk_addr(sk, a, true);
+	}
+	/* Generate and add destination and source connection IDs for sending
+	 * Initial-level CLOSE frames to refuse connection attempts in case of
+	 * verification failure.
+	 */
+	quic_conn_id_generate(&conn_id);
+	err = quic_conn_id_add(dest, &conn_id, 0, NULL, gfp);
+	if (err)
+		goto free;
+	quic_conn_id_generate(&conn_id);
+	/* Pass NULL sk so this source conn_id is not hashed, as
+	 * quic_packet_refuse_close_create_and_xmit() rewrites it before use.
+	 */
+	err = quic_conn_id_add(source, &conn_id, 0, NULL, gfp);
+	if (err)
+		goto free;
+	/* Install initial keys to generate Retry/Stateless Reset tokens. */
+	err = quic_crypto_set_cipher(crypto, TLS_CIPHER_AES_GCM_128);
+	if (err)
+		goto free;
+	err = quic_crypto_set_token_secret(crypto);
+	if (err)
+		goto free;
+
+	/* Set socket state to LISTENING and add to sock hash table. */
+	quic_set_state(sk, QUIC_SS_LISTENING);
+	sk->sk_max_ack_backlog = backlog;
+	paths->validated = 1;
+	err = sk->sk_prot->hash(sk);
+	if (err)
+		goto free;
+out:
+	release_sock(sk);
+	return err;
+free:
+	sk->sk_prot->unhash(sk);
+	quic_set_state(sk, QUIC_SS_CLOSED);
+	sk->sk_max_ack_backlog = 0;
+	paths->validated = 0;
+
+	quic_conn_id_set_free(source);
+	quic_conn_id_set_free(dest);
+	quic_crypto_free(crypto);
+	goto out;
 }
 
 static int quic_inet_getname(struct socket *sock, struct sockaddr *uaddr,
@@ -56,7 +140,55 @@ static int quic_inet_getname(struct socket *sock, struct sockaddr *uaddr,
 static __poll_t quic_inet_poll(struct file *file, struct socket *sock,
 			       poll_table *wait)
 {
-	return 0;
+	struct sock *sk = sock->sk;
+	struct list_head *head;
+	__poll_t mask;
+
+	sock_poll_wait(file, sock, wait);
+
+	sock_rps_record_flow(sk); /* Record flow's CPU association for RFS. */
+
+	/* A listening socket becomes readable when the accept queue is not
+	 * empty.
+	 */
+	if (quic_is_listen(sk))
+		return !list_empty(quic_reqs(sk)) ? (EPOLLIN | EPOLLRDNORM) : 0;
+
+	mask = 0;
+	/* Error check. */
+	if (sk->sk_err || !skb_queue_empty_lockless(&sk->sk_error_queue))
+		mask |= EPOLLERR |
+			(sock_flag(sk, SOCK_SELECT_ERR_QUEUE) ? EPOLLPRI : 0);
+
+	head = &quic_inq(sk)->recv_list;
+	if (!list_empty(head)) /* Readable check. */
+		mask |= EPOLLIN | EPOLLRDNORM;
+
+	if (quic_is_closed(sk)) {
+		/* A broken connection should report almost everything in order
+		 * to let applications to detect it reliably.
+		 */
+		mask |= EPOLLHUP;
+		mask |= EPOLLERR;
+		mask |= EPOLLIN | EPOLLRDNORM | EPOLLRDHUP;
+		mask |= EPOLLOUT | EPOLLWRNORM;
+		return mask;
+	}
+
+	/* Writable check. */
+	if (quic_outq_wspace(sk, NULL) > 0) {
+		mask |= EPOLLOUT | EPOLLWRNORM;
+	} else {
+		sk_set_bit(SOCKWQ_ASYNC_NOSPACE, sk);
+		/* Race breaker the same way as tcp_poll(). */
+		smp_mb__after_atomic();
+		/* Do writeable check again after the bit is set to avoid a
+		 * lost I/O signal, similar to sctp_poll().
+		 */
+		if (quic_outq_wspace(sk, NULL) > 0)
+			mask |= EPOLLOUT | EPOLLWRNORM;
+	}
+	return mask;
 }
 
 struct quic_net *quic_net(struct net *net)
diff --git a/net/quic/socket.c b/net/quic/socket.c
index a19157204070..439608b0eed4 100644
--- a/net/quic/socket.c
+++ b/net/quic/socket.c
@@ -102,6 +102,15 @@ int quic_request_sock_backlog_tail(struct sock *sk,
 	return 0;
 }
 
+static void quic_request_sock_free(struct sock *sk,
+				   struct quic_request_sock *req)
+{
+	__skb_queue_purge(&req->backlog_list);
+	list_del_init(&req->list);
+	sk_acceptq_removed(sk);
+	kfree(req);
+}
+
 /* Check if a matching accept socket exists. This is needed because an accept
  * socket might have been created after this packet was enqueued in the listen
  * socket's backlog.
@@ -225,7 +234,9 @@ struct sock *quic_sock_lookup(struct sk_buff *skb, union quic_addr *sa,
  *
  * This function searches the QUIC socket table for a listening socket that
  * matches the dest address and port, and the ALPN(s) if presented in the
- * ClientHello.
+ * ClientHello.  If multiple listening sockets are bound to the same address,
+ * port, and ALPN(s) (e.g., via SO_REUSEPORT), this function selects a socket
+ * from the reuseport group.
  *
  * Return: A pointer to the matching listening socket, or NULL if no match is
  * found.
@@ -292,6 +303,13 @@ struct sock *quic_listen_sock_lookup(struct sk_buff *skb, union quic_addr *sa,
 	 * hashtable size is fixed and a listen sk can not rehashed.
 	 */
 out:
+	if (sk && sk->sk_reuseport) {
+		tmp = reuseport_select_sock(sk, quic_addr_hash(net, da),
+					    skb, 0);
+		if (tmp)
+			sk = tmp;
+	}
+
 	if (sk && unlikely(!refcount_inc_not_zero(&sk->sk_refcnt)))
 		sk = NULL;
 	rcu_read_unlock();
@@ -358,6 +376,7 @@ static void quic_write_space(struct sock *sk)
 	rcu_read_unlock();
 }
 
+/* Apply QUIC transport parameters to subcomponents of the socket. */
 static void quic_sock_apply_transport_param(struct sock *sk,
 					    struct quic_transport_param *p)
 {
@@ -371,6 +390,20 @@ static void quic_sock_apply_transport_param(struct sock *sk,
 	quic_stream_set_param(quic_streams(sk), p, quic_is_serv(sk));
 }
 
+/* Fetch QUIC transport parameters from subcomponents of the socket. */
+static void quic_sock_fetch_transport_param(struct sock *sk,
+					    struct quic_transport_param *p)
+{
+	struct quic_conn_id_set *id_set =
+		p->remote ? quic_source(sk) : quic_dest(sk);
+
+	quic_inq_get_param(sk, p);
+	quic_outq_get_param(sk, p);
+	quic_conn_id_get_param(id_set, p);
+	quic_path_get_param(quic_paths(sk), p);
+	quic_stream_get_param(quic_streams(sk), p);
+}
+
 static void quic_crypto_free_work(struct work_struct *w)
 {
 	struct quic_crypto *crypto = container_of(w, struct quic_crypto, work);
@@ -490,22 +523,236 @@ static void quic_destroy_sock(struct sock *sk)
 static int quic_bind(struct sock *sk, struct sockaddr_unsized *addr,
 		     int addr_len)
 {
-	return -EOPNOTSUPP;
+	struct quic_path_group *paths = quic_paths(sk);
+	union quic_addr *sa, a;
+	int err = -EINVAL;
+
+	lock_sock(sk);
+
+	if (quic_path_saddr(paths, 0)->v4.sin_port)
+		goto out;
+	err = quic_get_user_addr(sk, &a, (struct sockaddr *)addr, addr_len,
+				 true, true);
+	if (err)
+		goto out;
+
+	sa = quic_path_saddr(paths, 0);
+
+	quic_path_set_saddr(paths, 0, &a);
+	err = quic_path_bind(sk, paths, 0);
+	if (err) {
+		memset(sa, 0, sizeof(*sa));
+		goto out;
+	}
+	quic_set_sk_addr(sk, sa, true);
+
+out:
+	release_sock(sk);
+	return err;
 }
 
 static int quic_connect(struct sock *sk, struct sockaddr_unsized *addr,
 			int addr_len)
 {
-	return -EOPNOTSUPP;
+	struct quic_crypto *crypto = quic_crypto(sk, QUIC_CRYPTO_INITIAL);
+	struct quic_conn_id_set *source = quic_source(sk);
+	struct quic_path_group *paths = quic_paths(sk);
+	struct quic_conn_id_set *dest = quic_dest(sk);
+	struct quic_packet *packet = quic_packet(sk);
+	struct quic_outqueue *outq = quic_outq(sk);
+	struct quic_conn_id conn_id = {}, *active;
+	struct quic_inqueue *inq = quic_inq(sk);
+	gfp_t gfp = GFP_KERNEL;
+	union quic_addr *sa, a;
+	int err = -EINVAL;
+
+	lock_sock(sk);
+	if (!sk_unhashed(sk))
+		goto out;
+	err = quic_get_user_addr(sk, &a, (struct sockaddr *)addr, addr_len,
+				 false, false);
+	if (err)
+		goto out;
+
+	/* Set destination address and resolve route (may also auto-set source
+	 * address).
+	 */
+	quic_path_set_daddr(paths, 0, &a);
+	__sk_dst_reset(sk);
+	err = quic_packet_route(sk);
+	if (err)
+		goto out;
+	quic_set_sk_addr(sk, &a, false);
+
+	sa = quic_path_saddr(paths, 0);
+	if (!sa->v4.sin_port) { /* Auto-bind if not already bound. */
+		err = quic_path_bind(sk, paths, 0);
+		if (err)
+			goto out;
+	}
+	quic_set_sk_addr(sk, sa, true);
+
+	/* Generate and add destination and source connection IDs. */
+	quic_conn_id_generate(&conn_id);
+	err = quic_conn_id_add(dest, &conn_id, 0, NULL, gfp);
+	if (err)
+		goto out;
+	/* Save original DCID for validating server's transport parameters. */
+	paths->orig_dcid = conn_id;
+	quic_conn_id_generate(&conn_id);
+	err = quic_conn_id_add(source, &conn_id, 0, sk, gfp);
+	if (err)
+		goto free;
+	active = quic_conn_id_active(dest);
+
+	/* Install initial encryption keys for handshake. */
+	err = quic_crypto_set_cipher(crypto, TLS_CIPHER_AES_GCM_128);
+	if (err)
+		goto free;
+	if (outq->version)
+		packet->version = outq->version;
+	inq->version = packet->version;
+	err = quic_crypto_initial_keys_install(crypto, active, packet->version,
+					       false);
+	if (err)
+		goto free;
+	err = quic_crypto_set_token_secret(crypto);
+	if (err)
+		goto free;
+
+	/* Add socket to hash table, change state to ESTABLISHING, and start
+	 * idle timer.
+	 */
+	quic_set_state(sk, QUIC_SS_ESTABLISHING);
+	err = sk->sk_prot->hash(sk);
+	if (err)
+		goto free;
+	quic_timer_start(sk, QUIC_TIMER_IDLE, inq->timeout);
+	quic_timer_start(sk, QUIC_TIMER_PATH, paths->keepalive_interval);
+out:
+	release_sock(sk);
+	return err;
+free:
+	quic_set_state(sk, QUIC_SS_CLOSED);
+	quic_conn_id_set_free(source);
+	quic_conn_id_set_free(dest);
+	quic_crypto_free(crypto);
+	goto out;
 }
 
 static int quic_hash(struct sock *sk)
 {
-	return 0;
+	struct quic_path_group *npaths, *paths = quic_paths(sk);
+	struct quic_data *alpns = quic_alpn(sk);
+	struct net *net = sock_net(sk);
+	struct hlist_nulls_node *node;
+	struct quic_shash_head *head;
+	union quic_addr *sa, *da;
+	struct sock *nsk;
+	int err = 0, any;
+	u32 hash;
+
+	sa = quic_path_saddr(paths, 0);
+	da = quic_path_daddr(paths, 0);
+	if (!quic_is_listen(sk)) {
+		/* Hash a regular socket with source and dest addrs/ports. */
+		head = quic_sock_head(quic_sock_hash(net, sa, da));
+		spin_lock_bh(&head->lock);
+		__sk_nulls_add_node_rcu(sk, &head->head);
+		spin_unlock_bh(&head->lock);
+		return 0;
+	}
+
+	if (quic_alpn(sk)->data)
+		static_branch_inc(&quic_alpn_demux_key);
+
+	/* Hash a listen socket with source port only. */
+	hash = quic_listen_sock_hash(net, ntohs(sa->v4.sin_port));
+	head = quic_listen_sock_head(hash);
+	spin_lock_bh(&head->lock);
+
+	any = quic_is_any_addr(sa);
+	sk_nulls_for_each(nsk, node, &head->head) {
+		if (net != sock_net(nsk))
+			continue;
+		npaths = quic_paths(nsk);
+		if (memcmp(quic_path_saddr(npaths, 0), sa, sizeof(*sa)))
+			continue;
+		if (quic_path_usock(paths, 0) != quic_path_usock(npaths, 0))
+			continue;
+
+		/* Take the ALPNs into account, which allows directing the
+		 * request to different listening sockets based on the ALPNs.
+		 */
+		if (!quic_data_cmp(alpns, quic_alpn(nsk))) {
+			err = -EADDRINUSE;
+			if (!sk->sk_reuseport || !nsk->sk_reuseport)
+				goto out;
+
+			/* Support SO_REUSEPORT: allow multiple sockets with
+			 * same addr/port/ALPNs.
+			 */
+			err = reuseport_add_sock(sk, nsk, any);
+			if (err)
+				goto out;
+			__sk_nulls_add_node_rcu(sk, &head->head);
+			goto out;
+		}
+		/* If ALPNs partially match, also consider address in use. */
+		if (quic_data_match(alpns, quic_alpn(nsk))) {
+			err = -EADDRINUSE;
+			goto out;
+		}
+	}
+
+	if (sk->sk_reuseport) { /* Allocate reuseport group if enabled. */
+		err = reuseport_alloc(sk, any);
+		if (err)
+			goto out;
+	}
+	__sk_nulls_add_node_rcu(sk, &head->head);
+
+out:
+	spin_unlock_bh(&head->lock);
+
+	if (err && quic_alpn(sk)->data)
+		static_branch_dec(&quic_alpn_demux_key);
+	return err;
 }
 
 static void quic_unhash(struct sock *sk)
 {
+	struct quic_path_group *paths = quic_paths(sk);
+	struct quic_request_sock *req, *tmp;
+	struct net *net = sock_net(sk);
+	struct quic_shash_head *head;
+	union quic_addr *sa, *da;
+	u32 hash;
+
+	if (sk_unhashed(sk))
+		return;
+
+	sa = quic_path_saddr(paths, 0);
+	da = quic_path_daddr(paths, 0);
+	if (quic_is_listen(sk)) {
+		/* Unhash listening socket; drop pending requests. */
+		list_for_each_entry_safe(req, tmp, quic_reqs(sk), list)
+			quic_request_sock_free(sk, req);
+		if (quic_alpn(sk)->data)
+			static_branch_dec(&quic_alpn_demux_key);
+		hash = quic_listen_sock_hash(net, ntohs(sa->v4.sin_port));
+		head = quic_listen_sock_head(hash);
+		goto out;
+	}
+	head = quic_sock_head(quic_sock_hash(net, sa, da));
+
+out:
+	spin_lock_bh(&head->lock);
+	/* If socket was part of a reuseport group, detach it. */
+	if (rcu_access_pointer(sk->sk_reuseport_cb))
+		reuseport_detach_sock(sk);
+	__sk_nulls_del_node_init_rcu(sk);
+	spin_unlock_bh(&head->lock);
 }
 
 static int quic_sendmsg(struct sock *sk, struct msghdr *msg, size_t msg_len)
@@ -519,16 +766,280 @@ static int quic_recvmsg(struct sock *sk, struct msghdr *msg, size_t len,
 	return -EOPNOTSUPP;
 }
 
+/* Wait until a new connection request is available on the listen socket. */
+static int quic_wait_for_accept(struct sock *sk, u32 flags)
+{
+	long timeo = sock_rcvtimeo(sk, flags & O_NONBLOCK);
+	struct list_head *head = quic_reqs(sk);
+	DEFINE_WAIT(wait);
+	int err = 0;
+
+	for (;;) {
+		if (!list_empty(head))
+			break;
+		prepare_to_wait_exclusive(sk_sleep(sk), &wait,
+					  TASK_INTERRUPTIBLE);
+		if (!quic_is_listen(sk)) {
+			err = -EINVAL;
+			pr_debug("%s: sk not listening\n", __func__);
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
+}
+
+static void quic_sock_fetch_config(struct sock *sk, struct quic_config *config)
+{
+	struct quic_path_group *paths = quic_paths(sk);
+	struct quic_outqueue *outq = quic_outq(sk);
+	struct quic_cong *cong = quic_cong(sk);
+
+	config->receive_session_ticket = outq->receive_session_ticket;
+	config->validate_peer_address = outq->validate_peer_address;
+	config->certificate_request = outq->certificate_request;
+	config->stream_data_nodelay = outq->stream_data_nodelay;
+	config->payload_cipher_type = outq->payload_cipher_type;
+	config->version = outq->version;
+
+	config->initial_smoothed_rtt = cong->initial_srtt;
+	config->congestion_control_algo = cong->algo;
+
+	config->plpmtud_probe_interval = paths->plpmtud_interval;
+	config->keepalive_probe_interval = paths->keepalive_interval;
+}
+
+/* Apply QUIC configuration settings to a socket. */
+static void quic_sock_apply_config(struct sock *sk, struct quic_config *config)
+{
+	struct quic_path_group *paths = quic_paths(sk);
+	struct quic_outqueue *outq = quic_outq(sk);
+	struct quic_cong *cong = quic_cong(sk);
+
+	outq->receive_session_ticket = config->receive_session_ticket;
+	outq->validate_peer_address = !!config->validate_peer_address;
+	outq->certificate_request = config->certificate_request;
+	outq->stream_data_nodelay = !!config->stream_data_nodelay;
+	outq->payload_cipher_type = config->payload_cipher_type;
+	outq->version = config->version;
+
+	quic_cong_set_srtt(cong, config->initial_smoothed_rtt);
+	quic_cong_set_algo(cong, config->congestion_control_algo);
+
+	paths->plpmtud_interval = config->plpmtud_probe_interval;
+	paths->keepalive_interval = config->keepalive_probe_interval;
+}
+
+/* Initialize an accept QUIC socket from a listen socket. */
+static int quic_accept_sock_init(struct sock *nsk, struct sock *sk)
+{
+	struct quic_data *alpn = quic_alpn(sk);
+	struct quic_transport_param param = {};
+	struct inet_sock *ninet = inet_sk(nsk);
+	struct quic_config config = {};
+	struct ipv6_pinfo *nnp;
+	int err;
+
+	ninet->inet_opt = NULL;
+	ninet->mc_list = NULL;
+	if (!quic_pf_ipv4(sk)) { /* Set IPv6 state if applicable. */
+		ninet->pinet6 = &((struct quic6_sock *)nsk)->inet6;
+		ninet->ipv6_fl_list = NULL;
+
+		nnp = inet6_sk(nsk);
+		nnp->ipv6_mc_list = NULL;
+		nnp->ipv6_ac_list = NULL;
+		nnp->opt = NULL;
+	}
+
+	err = quic_init_sock(nsk);
+	if (err)
+		return err;
+
+	/* Duplicate ALPN from listen to accept socket for handshake. */
+	if (quic_data_dup(quic_alpn(nsk), alpn->data, alpn->len, GFP_KERNEL))
+		return -ENOMEM;
+
+	memcpy(quic_crypto(nsk, QUIC_CRYPTO_INITIAL)->tx_secret[1],
+	       quic_crypto(sk, QUIC_CRYPTO_INITIAL)->tx_secret[1],
+	       QUIC_SECRET_LEN);
+
+	quic_inq(nsk)->events = quic_inq(sk)->events;
+
+	/* Copy the QUIC settings and transport parameters to accept socket. */
+	quic_sock_fetch_config(sk, &config);
+	quic_sock_apply_config(nsk, &config);
+	quic_sock_fetch_transport_param(sk, &param);
+	quic_sock_apply_transport_param(nsk, &param);
+
+	/* Inherit the listen socket's UDP binding, avoiding a rebind that
+	 * would re-check the privileged port and UID at accept().
+	 */
+	quic_path_share_usock(quic_paths(nsk), quic_paths(sk));
+	return 0;
+}
+
+/* Finalize setup for an accept QUIC socket. */
+static int quic_accept_sock_setup(struct sock *sk,
+				  struct quic_request_sock *req)
+{
+	struct quic_crypto *crypto = quic_crypto(sk, QUIC_CRYPTO_INITIAL);
+	struct quic_path_group *paths = quic_paths(sk);
+	struct quic_packet *packet = quic_packet(sk);
+	struct quic_inqueue *inq = quic_inq(sk);
+	struct quic_conn_id conn_id = {};
+	gfp_t gfp = GFP_KERNEL;
+	struct sk_buff *skb;
+	int err;
+
+	quic_path_set_saddr(paths, 0, &req->daddr);
+	quic_set_sk_addr(sk, &req->daddr, true);
+
+	lock_sock_nested(sk, SINGLE_DEPTH_NESTING);
+	/* Set destination address and resolve route (may also auto-set source
+	 * address).
+	 */
+	quic_path_set_daddr(paths, 0, &req->saddr);
+	err = quic_packet_route(sk);
+	if (err)
+		goto out;
+	quic_set_sk_addr(sk, &req->saddr, false);
+
+	/* Generate and add destination and source connection IDs. */
+	quic_conn_id_generate(&conn_id);
+	err = quic_conn_id_add(quic_source(sk), &conn_id, 0, sk, gfp);
+	if (err)
+		goto out;
+	err = quic_conn_id_add(quic_dest(sk), &req->scid, 0, NULL, gfp);
+	if (err)
+		goto out;
+
+	/* Install initial encryption keys for handshake. */
+	err = quic_crypto_set_cipher(crypto, TLS_CIPHER_AES_GCM_128);
+	if (err)
+		goto out;
+	err = quic_crypto_initial_keys_install(crypto, &req->dcid, req->version,
+					       true);
+	if (err)
+		goto out;
+	err = quic_crypto_set_token_secret(crypto);
+	if (err)
+		goto out;
+	/* Record the QUIC version offered by the peer. May later change if
+	 * Compatible Version Negotiation is triggered.
+	 */
+	packet->version = req->version;
+	inq->version = packet->version;
+
+	/* Save original DCID and retry DCID for building transport parameters,
+	 * and identifying the connection in quic_sock_lookup().
+	 */
+	paths->orig_dcid = req->orig_dcid;
+	if (req->retry) {
+		paths->retry = 1;
+		paths->retry_dcid = req->dcid;
+	}
+
+	/* Add socket to hash table, change state to ESTABLISHING, and start
+	 * idle timer.
+	 */
+	quic_set_state(sk, QUIC_SS_ESTABLISHING);
+	err = sk->sk_prot->hash(sk);
+	if (err)
+		goto out;
+	quic_timer_start(sk, QUIC_TIMER_IDLE, inq->timeout);
+	quic_timer_start(sk, QUIC_TIMER_PATH, paths->keepalive_interval);
+
+	/* Process all packets in backlog list of this socket. */
+	while ((skb = __skb_dequeue(&req->backlog_list)) != NULL)
+		quic_packet_process(sk, skb, gfp);
+
+out:
+	release_sock(sk);
+	return err;
+}
+
 static struct sock *quic_accept(struct sock *sk, struct proto_accept_arg *arg)
 {
-	arg->err = -EOPNOTSUPP;
-	return NULL;
+	struct quic_request_sock *req;
+	struct sock *nsk = NULL;
+	int err = -EINVAL;
+
+	lock_sock(sk);
+
+	if (!quic_is_listen(sk))
+		goto out;
+
+	err = quic_wait_for_accept(sk, arg->flags);
+	if (err)
+		goto out;
+
+	nsk = sk_clone(sk, GFP_KERNEL, false);
+	if (!nsk) {
+		err = -ENOMEM;
+		goto out;
+	}
+
+	/* Clear QUIC-specific fields only (between inet_sock and ipv6_pinfo).
+	 * For IPv6 sockets, ipv6_pinfo was copied by sk_clone() and must be
+	 * preserved, though some pointers need special handling.
+	 */
+	memset((void *)nsk + sizeof(struct inet_sock), 0,
+	       sizeof(struct quic_sock) - sizeof(struct inet_sock));
+
+	/* sk_clone() increments sockets_allocated. quic_init_sock() will
+	 * account it again, so undo the extra increment.
+	 */
+	sk_sockets_allocated_dec(nsk);
+	sock_put(nsk); /* sk_clone() increments refcnt to 2; drop the extra. */
+
+	req = list_first_entry(quic_reqs(sk), struct quic_request_sock, list);
+
+	err = quic_accept_sock_init(nsk, sk);
+	if (err)
+		goto free;
+
+	err = quic_accept_sock_setup(nsk, req);
+	if (err) {
+		quic_request_sock_free(sk, req);
+		goto free;
+	}
+
+	/* Record the creation time of this accept socket in microseconds.
+	 * Used by quic_accept_sock_exists() to determine if a packet from
+	 * sk_backlog of listen socket predates this socket.
+	 */
+	quic_pnspace(sk, QUIC_CRYPTO_INITIAL)->time = quic_ktime_get_us();
+	quic_request_sock_free(sk, req);
+out:
+	release_sock(sk);
+	arg->err = err;
+	return nsk;
+free:
+	quic_set_state(nsk, QUIC_SS_CLOSED);
+	sk_common_release(nsk);
+	nsk = NULL;
+	goto out;
 }
 
 static void quic_close(struct sock *sk, long timeout)
 {
 	lock_sock(sk);
 
+	quic_outq_transmit_app_close(sk);
+	sk->sk_prot->unhash(sk);
 	quic_set_state(sk, QUIC_SS_CLOSED);
 
 	release_sock(sk);
@@ -649,6 +1160,11 @@ static int quic_disconnect(struct sock *sk, int flags)
 
 static void quic_shutdown(struct sock *sk, int how)
 {
+	if (!(how & SEND_SHUTDOWN))
+		goto out;
+
+	quic_outq_transmit_app_close(sk);
+out:
 	quic_set_state(sk, QUIC_SS_CLOSED);
 }
 
-- 
2.47.1

