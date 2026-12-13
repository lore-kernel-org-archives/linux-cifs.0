Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797120334;
	b=svD0qBfdPBEYJCWf5XX6ihuRRHomrHEOByUSZtvZ3iV61dYLgSW66U5INPoBsR8E/0rt
	 361aW70rox1kR0GlGPG8KUNd9E/w/02FRKdOIixbEMPZfHPrHEwMY9mDeIQT1KJNP1fFG
	 PjkGslcPct1yNTD8dcBrOgHLlK4NXjeOM3VCcIbq3tAsWaTb6Rhbgk7gfeLTWmSUrs2jl
	 tCqYgaSOWHUaMRBDmkYE2we5b4TUN9dv1UTwyOI0tZMbBdVsgzS6Ax8US57twfJ5lY3my
	 QhKIYwTU6iySsn8ie4fTzw3p4/6pXiviSDjp7vyQwvHVuWuayNYvCp8Pmtk1feYQEFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797120334;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=GFKt1kxVALXFpBIxTcmT57ZdmEkMh7g7SI96USyRe5E=;
	b=dN0Ou3StrdIPIyDzbh4Rpb5qe5tyspc+vLipNnVjsUDVVog57nYo5KMlxcpzVmiwWSU4
	 yCfs0/FKB/mLbEUouELRRp5pn2iUfeUHOupAXG3HBABlKO4PVOaYUwYJVFitl2tU44NOu
	 Pxkvp5wcX9tLnqtEDVBkeulugKiDr3c1zosgsuHmFmVWlDJkJfXKf5kWWrJsebfVKaRnQ
	 gPToNd/eExXfZt/RBgGyYkW3X0UtfoNjNKK54yQPTF8fZLJBaztvyjGunjOoNnxn1rfta
	 e21FanzGfSiNjlKFVw0cNCG58gKG37tA8G33ukYvS2iLCBj5eN4V6T+JLJ8Dy74HeRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="oZ/aebhq";
	arc=none smtp.remote-ip=209.85.222.177
Received: from mail-qk1-f177.google.com (mail-qk1-f177.google.com [209.85.222.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECECE606A327
	for <linux-cifs@vger.kernel.org>; Sun, 13 Dec 2026 00:05:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ECECE606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oZ/aebhq
Received: by mail-qk1-f177.google.com with SMTP id af79cd13be357-9496317b730so274295385a.1
        for <linux-cifs@vger.kernel.org>; Sat, 12 Dec 2026 16:05:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797120333; x=1797725133; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GFKt1kxVALXFpBIxTcmT57ZdmEkMh7g7SI96USyRe5E=;
        b=oZ/aebhqQ4hLOrQj13n5612zTqpV2EWV4fJJLojb+JbeYz8ykXWKaJF32ehYTHsjnf
         /n/oxAx+yUQikWLPznG+0ESpzprq5XTY4T6RLnr5ADE5NNioKw4mCn2fEU9AcbNj8AXh
         ZFoogadruQY+6cpggnb+gqXku7bADImzbSZQ2UR1WSQR7JGt2HVhTJyfGvxh4mupXjHK
         Y+/Lqe5SaHIyGbjf0VOhrxL09x9ZbPF3nfn1tjD6cWhhP149ARatoQSGnTEDaApygx3I
         IOSFdDI+QV3MKAAsuEJ0BEO1CwxDyGJx3NObOqhO7bO0z7YOQvpppmuPHnYXpkW6O2bK
         RyHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797120333; x=1797725133;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=GFKt1kxVALXFpBIxTcmT57ZdmEkMh7g7SI96USyRe5E=;
        b=YpGIXdtsQif+jJTw/EQraCDHD/PnXZYtdbidiY0sM1CMdqkHkd80P3pIEgDw9C7H+x
         5enzUI+bkjFjz7FpgCMAMur3qQGXwlatfYA273VVmxbl7MDk1xMP7CFEq58Qzv8QtNCJ
         GekZFIXCgz0c+/+H5im1aCsYQ7SKRsUgMrsMH1BigzkPg94nfXC3dVgKDzMOkznIspOJ
         3bPvi1meLeUc9MlB3qHShWLbA1r0xe0UbP4xGFYV5kaNbsor+F6RIY/H8nDSwyt7fvT6
         Wc0ldD4KNl9rtkR0qzOArHJtC1VYx9VYb9nnRhYgx9jVEvJM9+nUvPcZN8N9wPLVbhY0
         C0WA==
X-Forwarded-Encrypted: i=1; AL+hErGzvcqoozQNBMYyIhxJ4fgIvFRBlXLLRqENTs+JhS7ST4fiCcPiQzRF9xspOJSwVlzAEkXUAO12fZ/G@vger.kernel.org
X-Gm-Message-State: APuU4Z/OqLFtB7pe1UlQgNlUK6iJxA8D5NqFJsWmUqlE9bjn/1LF4kZo
	wHADdHXttDrRP+02+1O1GSJXvpbAtgZmYj9sQnAfslu2We6Kuhr8nvbm
X-Gm-Gg: AZFdTZffOo9Ll3TceHkIS1IgNmH5w3ICyONx/1G9k/IKlBhY3dAcQvw+lbABoKav4tg
	dkoAq6jpRl27eqXVKZP068+kLXAiwHadQzL1QIOot3lXRfZMZqbr2X0wyEk/svRx/ShWjtuzWbx
	p1AHmhV4y64wdFRW4ngF91l5trpbeFhRhreaDjE526O6lPnUZxntZxJ4zQyOJqf9B8bZn+FIvIH
	FiwCDXkPtFYVt0MC2zaC8ZrpYDUrw/wpSXj7IG/P0A0zbBKFmxzV7zJW9TztO8XOLxGQTR9KsgJ
	WNLArpx3vFtRhKEjaEKHpZWS0bwdRm7QiCv79dC9ip5YKeNK16G3nPc4LLrcCY37t+Y+JOALhPp
	CJcFKbeEV2mhE8of24uQCfaExkoJzKg1sdWhyauh5ECI/g6j7HL2Yj6CNyltbpbuz5LtwRcmR70
	/mTKT+lffWNERRwK+0lHS9G0+UN6FnAwpLfGq4cG4SUio8GeraYJ7AkWgKp232VFYeIuDxKBzYn
	/IfHRw4do5nA9FQ30F7G0h8cv0QfmPjqn7SC4LFhyqZslZc20XvbM7bFmwmkq6NUweHpCT700TM
	CwEABptP/HHLrsRU22zBD6EiC7yriNzH/RKmy1kRG7ipk3+ZSkcwQQk/rs7L1dW4HLugZLHd4el
	RfcexZMxbkPkhyTobduBs93eKwyH6hauSVDbsPsibojB0kCbw9QfUD4Y+LAcycjsTwHa4iZg=
X-Received: by 2002:a05:620a:44d4:b0:947:1d0a:c8b5 with SMTP id af79cd13be357-94b0037edc8mr414627885a.54.1797120332491;
        Sat, 12 Dec 2026 16:05:32 -0800 (PST)
Received: from wsfd-netdev58.anl.eng.rdu2.dc.redhat.com ([66.187.232.140])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94c27323300sm19211685a.23.2026.12.12.16.05.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 16:05:31 -0800 (PST)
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
Subject: [PATCH net-next 00/15] net: implement QUIC data path, socket APIs, and documentation
Date: Sat, 12 Dec 2026 19:03:45 -0500
Message-ID: <cover.1797120240.git.lucien.xin@gmail.com>
X-Mailer: git-send-email 2.47.1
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

For a detailed introduction, architecture, interface, use cases, and test
coverage information, please refer to the cover letter of patchset [1].

Patches
=======

Note: This implementation is organized into five parts and submitted across
two patchsets for review. This patchset includes Parts 3–5, while Parts 1–2
were submitted in the patchset [1].

Due to the large size of patchset, selftests in Part 5 will be submitted
separately in a dedicated patchset.

1. Infrastructure (2):

  net: define IPPROTO_QUIC and SOL_QUIC constants
  net: build socket infrastructure for QUIC protocol

2. Subcomponents (13):

  quic: provide common utilities and data structures
  quic: provide family ops for address and protocol
  quic: provide quic.h header files for kernel and userspace
  quic: add stream management
  quic: add connection id management
  quic: add path management
  quic: add congestion control
  quic: add packet number space
  quic: add crypto key derivation and installation
  quic: add crypto packet encryption and decryption
  quic: add timer management
  quic: add packet builder base
  quic: add packet parser base

3. Data Processing (8):

  quic: add frame encoder and decoder base
  quic: implement outqueue transmission and flow control
  quic: implement outqueue sack and retransmission
  quic: implement inqueue receiving and flow control
  quic: implement frame creation functions
  quic: implement frame processing functions
  quic: implement packet creation functions
  quic: implement packet processing functions

4. Socket APIs (6):

  quic: support bind/listen/connect/accept/close()
  quic: support sendmsg() and recvmsg()
  quic: support socket options related to interaction after handshake
  quic: support socket options related to settings prior to handshake
  quic: support socket options related to setup during handshake
  quic: support socket ioctls and socket dump via procfs

5. Documentation and Selftests (3):

  Documentation: describe QUIC protocol interface in quic.rst
  quic: create sample test using handshake APIs for kernel consumers
  selftests: net: add tests for QUIC protocol

References
==========

[1] https://lore.kernel.org/netdev/cover.1795393690.git.lucien.xin@gmail.com/

Xin Long (15):
  quic: add frame encoder and decoder base
  quic: implement outqueue transmission and flow control
  quic: implement outqueue sack and retransmission
  quic: implement inqueue receiving and flow control
  quic: implement frame creation functions
  quic: implement frame processing functions
  quic: implement packet creation functions
  quic: implement packet processing functions
  quic: support bind/listen/connect/accept/close()
  quic: support sendmsg() and recvmsg()
  quic: support socket options related to interaction after handshake
  quic: support socket options related to settings prior to handshake
  quic: support socket options related to setup during handshake
  quic: support socket ioctls and socket dump via procfs
  Documentation: describe QUIC protocol interface in quic.rst

 Documentation/networking/index.rst |    1 +
 Documentation/networking/quic.rst  |  194 ++
 MAINTAINERS                        |    1 +
 net/quic/Makefile                  |    3 +-
 net/quic/connid.c                  |   64 +-
 net/quic/crypto.c                  |   18 +-
 net/quic/crypto.h                  |   13 +-
 net/quic/family.c                  |  316 ++-
 net/quic/family.h                  |   10 +
 net/quic/frame.c                   | 3578 ++++++++++++++++++++++++++++
 net/quic/frame.h                   |  231 ++
 net/quic/inqueue.c                 |  744 ++++++
 net/quic/inqueue.h                 |   66 +
 net/quic/outqueue.c                | 1640 +++++++++++++
 net/quic/outqueue.h                |  129 +
 net/quic/packet.c                  | 2149 ++++++++++++++++-
 net/quic/packet.h                  |   21 +-
 net/quic/path.c                    |   13 +
 net/quic/path.h                    |    4 +
 net/quic/pnspace.h                 |    6 +
 net/quic/protocol.c                |  377 ++-
 net/quic/protocol.h                |    2 +
 net/quic/socket.c                  | 2641 +++++++++++++++++++-
 net/quic/socket.h                  |   30 +-
 net/quic/stream.c                  |   46 +-
 net/quic/stream.h                  |    7 +-
 net/quic/timer.c                   |   74 +
 27 files changed, 12143 insertions(+), 235 deletions(-)
 create mode 100644 Documentation/networking/quic.rst
 create mode 100644 net/quic/frame.c
 create mode 100644 net/quic/frame.h
 create mode 100644 net/quic/inqueue.c
 create mode 100644 net/quic/inqueue.h
 create mode 100644 net/quic/outqueue.c
 create mode 100644 net/quic/outqueue.h

-- 
2.47.1

