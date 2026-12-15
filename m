Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797350941;
	b=GqxvRJWvszoCqjMppDk2aeTxOG9FN957qdOFlS5ml7jM/mlSNcU5Womf7RK6E2NfJjfk
	 JEkWCSPSDAPjLUy30qYvayjLYJ6mTYhGyHyb2unmpgnSqOqyad8JfW40BZeYuevj15wtp
	 bWWeK6GAPiAd4ekAhx/L49niKWZZ6Mie0bJTxslo/n/ymx6zVoQRRS5gwQWizEitNqi4h
	 YmE4bzEBsU8E1yA/NmVR8tOGnBTqsHHlS3DJUWsYXcRVL6smoa5pPmm2bbUavdD4l7+Pm
	 hs4djENWyH7v1cZxzi1cIumnNsYnpPW6tz9Bvh7bkHe6iSrGQdYHQ/sOXYgCk+BJcWQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797350941;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=nzeR135bfpb+elk1nfxWlSot6wTnp4bV6ccS8OORjYw=;
	b=dW+IjMU31plwwW7A1Wl7c2eTPWt/s2stgoT4qHdD+5SFC73HfW53PUvwGb46fEuxKXaq
	 dQ80D00m3Zs7TDsmTS4LteoV1Oit7dJxchhV+L2MExY5KlAf7o2qkuM3wBwh55He3bp5u
	 LagxfiBWmk+fHhaeDBc9Hbiw5uulYzX2oiSYDyY7zXB9dXsYZxIVts/n/cSabnp8wa0eR
	 Yl9VDWk/X3yW5b4STShI1X3bRvQ/bZBRe/xFQ0ObyrMzQ5MpQMb8lsmGh4Nx3c8ofBpRZ
	 nRH8FwamYFD8LFHjTPhqZoPzCOeBWOgGhTLXlD0PZ9WEsznp23vbC7Vo8UVcoufNyFA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wA2+9fs6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D837606A31D
	for <linux-cifs@vger.kernel.org>; Tue, 15 Dec 2026 16:09:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D837606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wA2+9fs6
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3b5e1644e2fso475693a91.2
        for <linux-cifs@vger.kernel.org>; Tue, 15 Dec 2026 08:09:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797350941; cv=none;
        d=google.com; s=arc-20260327;
        b=fiSmYfUJXnKkRfptogqJ7RmuWyRwH8GNV9qaMCi0N9USNqltCXjMcAFekDNwwl+PzB
         4vOxXsBaWPLI1YFshjv5ISHT1XMao/kmJuwhWCTnQxWaP5hHLDqVoKGrG/il3TW+ilTG
         01uTz3m+kU0CJ9UxNXq71IwG2kPPclAKPvqB+6Hz++0mntB9iPCUg8KJk/4oaAbvpbq1
         61LgnVM/txQM++9H4Dj+tWWi5v+rMh9am5Kf+qFHRDJ9DAjrHxiWYfK8Hy1/xMbwp8R8
         t5BjaFZ9/np/hbTLWDmDc5CSPug6n2fppSTBX3lQtpvOfZNIHOd5VEZlo3z+A+/FUZkj
         SIcw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=nzeR135bfpb+elk1nfxWlSot6wTnp4bV6ccS8OORjYw=;
        fh=uYNZsuPLC6siQj66sYtQXHLkBSiojxN1CTcFBWhR7to=;
        b=BTwFwHkuNvOFkU5X/yGvEIEsn8GfDYGY9Xe9bIJ3uGkxQEiy4BgBIeXJOWOgMO6E5D
         Y55Zw7uiLYWwsLjdD+ag2D0mhLynSTOZ5+YJ0L/LvERg4wNfHM1G6VrKtsFnaBvHZ4OV
         M0IAhHWfp5wWueaVNJDYAYBPfem2pdp/lKsBqf/04ey6V0T1ry4wWV59qLRUHM9O7AQf
         4VZvBSEoWSuxUgQQpSRvTGBWLDy34hWYAq845BlhPMHSeTFbqISqLMSlzfnGfPAqQC7T
         Dr6iV3gX2JuiO6+gYJNg6+2aVGaXmA32DTuNExnCjzJjpz8EWdDfnKDhmAHPyEJEhEPt
         jGHQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797350941; x=1797955741; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nzeR135bfpb+elk1nfxWlSot6wTnp4bV6ccS8OORjYw=;
        b=wA2+9fs6Z89f5MLY0Il+7q6MP2fNaqsqZyA6IO9UHwNK+FQ6NGCdU6XN6ip+I7AZ5R
         ESMF7uCwbw/bEixg+WC1s9M72YG4khBymV1bBbKctCq7i8dxUK9FdrYEfpi7ohYMWqXW
         4RNQglr971Xxg6/Poa4ay/g6pUosfrUidnKuLMnDJzuZAwIDssLEFKC40OeFn6oPfqxn
         +4EJWZuij45ZdCzPyXzp6un7PweHhuklcxEHOBpMdDYnRdrlG1g8CEMwkolUt9GVI1fc
         928K8YEONsJ3JAgnGynhMUM3E39J+welOHhPvmymLqqvcp2MQy62xrg4+bSTEFdi5PXB
         1CFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797350941; x=1797955741;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nzeR135bfpb+elk1nfxWlSot6wTnp4bV6ccS8OORjYw=;
        b=nTzNYwVl6Zp1W4eRPEiX9ZcESh5NiYpwPsEIW7dbYX1VX6sCZhlL7Dab9vM5g1wgI9
         n8DjmDPca2FfMKww5XsRejiXuS3jy6TsZpLbFjk9CRQszUfs3xjDefhjPl4EQXuy9Q74
         aC+YN70P7QK7skuPzMvSEYxKUrKpwsHT2JwoaG5R4JO0FhVwlsP05nuPz9ATHxIJl8h1
         2Xo+2j2cHlzCp4IcYPQ5Um2DxJu+2hHtgLBHDhlukJ5hLiLao/NH+8vkAVeZQt2u0AmX
         BjrwhbKfzP+2/IbmUVzltMCa/3taQuEdL2gkBH4j+uXiyfCb/6olb41assPPyUHQIugU
         6AjA==
X-Forwarded-Encrypted: i=1; AL+hErEfCn+1c3GdJGhArU2uUVXldAPbHAiirnmyLr371gXtn36iLiRlQIJmVUF69DHhVOeWlSmd3darjdYY@vger.kernel.org
X-Gm-Message-State: AB4q+uF8rWEuXe8a7Me/zEckzvWxa77Xn7czo1r2aqnOR36Inzm2QegI
	op+Qb+M0fngipbrJblrrc/bN7hL8jNdohzESzJPRg+bxdER7v2cbHoPW5etbxQn7gnwTykADnMa
	9zfiQI91zRObywrRmiaDgKujCfYVgVOs=
X-Gm-Gg: AZFdTZccaw+yejwHCl47TNkffqRpB4BBdpFYXa4CjjSjtKKCyCy8w8LATDoaKirXk3d
	WsbLUZ7PEzoLgaXrdlg06G4gd9VKXqFMSAc+6igEbpMOtpkP8Xd/CdahVeuO/pT/NZSTEQib1mY
	U1eHgFpF97dr6ovfGuIEqCXzvCYS38MVeKxSBaTUliLbGXo+zWKkshecRBSxvfevfW9KuGMW37y
	OObzHJgHKdL/a/kww8ZI71MdrahlCdqkfFEudjDdU0QFUS31n2eXxW9Wgcb+rIy/WtKYFdBtW0J
	gFjuKwacpDEd630mQapEtMXhZaTspjVbD5QXy1UeKfGh8elFdGmWquWVtRI1IP2XiUJgKQ98Aj2
	8gqtDqwfM5vc2K5Xj6Ns5N85EqCe8WvygOD3u/47qaMqJmH0m9xm+BhuiIjKhyw2A78HTvaqpev
	J+1YkeHPOtzyGI0Z4UJKM6es9bXloGNnfddI9Zg0xVVdK8NkDhV81m4MExCeJWLcnqoCj9V5GX6
	z4w8MwBnMmflMFHJ1k=
X-Received: by 2002:a17:90a:ec84:b0:3b3:b71e:b2f3 with SMTP id
 98e67ed59e1d1-3b8ea02f383mr8742358a91.45.1797350940618; Tue, 15 Dec 2026
 08:09:00 -0800 (PST)
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1797120240.git.lucien.xin@gmail.com>
In-Reply-To: <cover.1797120240.git.lucien.xin@gmail.com>
From: Xin Long <lucien.xin@gmail.com>
Date: Tue, 15 Dec 2026 11:08:49 -0500
X-Gm-Features: Aa3M54qdG09Z7mnaZzbgv5M3rpo1elGCssWnAWgMmZb5mvXdCQC2ns94oOL4cQU
Message-ID: <CADvbK_fENGtQXvaxxWcEj=FXm=ajOLK1RE6eDtLaFNJyb=7R1g@mail.gmail.com>
Subject: Re: [PATCH net-next 00/15] net: implement QUIC data path, socket
 APIs, and documentation
To: network dev <netdev@vger.kernel.org>, quic@lists.linux.dev
Cc: davem@davemloft.net, kuba@kernel.org, Eric Dumazet <edumazet@kernel.org>, 
	Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>, 
	Stefan Metzmacher <metze@samba.org>, Moritz Buhl <mbuhl@openbsd.org>, Tyler Fanelli <tfanelli@redhat.com>, 
	Pengtao He <hepengtao@xiaomi.com>, Thomas Dreibholz <dreibh@simula.no>, 
	Jamie Bainbridge <jamie.bainbridge@gmail.com>, =?UTF-8?Q?=C3=96mer_Mete_Kaya?= <omermetekaya0@gmail.com>, 
	Yaroslav Syrytsia <me@ys.lc>, Shardul Bankar <shardul.b@mpiricsoftware.com>, 
	Hiroshi Ioka <hirochachacha@gmail.com>, Cristian Calin <cristian.calin@simplekube.ro>, 
	Marc Blanchet <marc.blanchet@viagenie.ca>, Geliang Tang <geliang@kernel.org>, 
	linux-cifs@vger.kernel.org, Paulo Alcantara <pc@manguebit.org>, 
	Namjae Jeon <linkinjeon@kernel.org>, Tom Talpey <tom@talpey.com>, 
	Henrique Carvalho <henrique.carvalho@suse.com>, kernel-tls-handshake@lists.linux.dev, 
	Chuck Lever <cel@kernel.org>, Jeff Layton <jlayton@kernel.org>, Steve Dickson <steved@redhat.com>, 
	Hannes Reinecke <hare@suse.de>, Alexander Aring <aahringo@redhat.com>, David Howells <dhowells@redhat.com>, 
	Matthieu Baerts <matttbe@kernel.org>, John Ericson <mail@johnericson.me>, 
	Cong Wang <xiyou.wangcong@gmail.com>, "D . Wythe" <alibuda@linux.alibaba.com>, 
	Jason Baron <jbaron@akamai.com>, illiliti <illiliti@protonmail.com>, 
	Sabrina Dubroca <sd@queasysnail.net>, Marcelo Ricardo Leitner <marcelo.leitner@gmail.com>, 
	Daniel Stenberg <daniel@haxx.se>, Andy Gospodarek <andrew.gospodarek@broadcom.com>, 
	mef@scarletmail.rutgers.edu, paul@jakma.org, 
	Kuniyuki Iwashima <kuniyu@google.com>, Hangbin Liu <hangbin.liu@linux.dev>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 12, 2026 at 7:05=E2=80=AFPM Xin Long <lucien.xin@gmail.com> wro=
te:
>
> For a detailed introduction, architecture, interface, use cases, and test
> coverage information, please refer to the cover letter of patchset [1].
>
> Patches
> =3D=3D=3D=3D=3D=3D=3D
>
> Note: This implementation is organized into five parts and submitted acro=
ss
> two patchsets for review. This patchset includes Parts 3=E2=80=935, while=
 Parts 1=E2=80=932
> were submitted in the patchset [1].
>
> Due to the large size of patchset, selftests in Part 5 will be submitted
> separately in a dedicated patchset.
>
> 1. Infrastructure (2):
>
>   net: define IPPROTO_QUIC and SOL_QUIC constants
>   net: build socket infrastructure for QUIC protocol
>
> 2. Subcomponents (13):
>
>   quic: provide common utilities and data structures
>   quic: provide family ops for address and protocol
>   quic: provide quic.h header files for kernel and userspace
>   quic: add stream management
>   quic: add connection id management
>   quic: add path management
>   quic: add congestion control
>   quic: add packet number space
>   quic: add crypto key derivation and installation
>   quic: add crypto packet encryption and decryption
>   quic: add timer management
>   quic: add packet builder base
>   quic: add packet parser base
>
> 3. Data Processing (8):
>
>   quic: add frame encoder and decoder base
>   quic: implement outqueue transmission and flow control
>   quic: implement outqueue sack and retransmission
>   quic: implement inqueue receiving and flow control
>   quic: implement frame creation functions
>   quic: implement frame processing functions
>   quic: implement packet creation functions
>   quic: implement packet processing functions
>
> 4. Socket APIs (6):
>
>   quic: support bind/listen/connect/accept/close()
>   quic: support sendmsg() and recvmsg()
>   quic: support socket options related to interaction after handshake
>   quic: support socket options related to settings prior to handshake
>   quic: support socket options related to setup during handshake
>   quic: support socket ioctls and socket dump via procfs
>
> 5. Documentation and Selftests (3):
>
>   Documentation: describe QUIC protocol interface in quic.rst
>   quic: create sample test using handshake APIs for kernel consumers
>   selftests: net: add tests for QUIC protocol
>
> References
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
>
> [1] https://lore.kernel.org/netdev/cover.1795393690.git.lucien.xin@gmail.=
com/
>
> Xin Long (15):
>   quic: add frame encoder and decoder base
>   quic: implement outqueue transmission and flow control
>   quic: implement outqueue sack and retransmission
>   quic: implement inqueue receiving and flow control
>   quic: implement frame creation functions
>   quic: implement frame processing functions
>   quic: implement packet creation functions
>   quic: implement packet processing functions
>   quic: support bind/listen/connect/accept/close()
>   quic: support sendmsg() and recvmsg()
>   quic: support socket options related to interaction after handshake
>   quic: support socket options related to settings prior to handshake
>   quic: support socket options related to setup during handshake
>   quic: support socket ioctls and socket dump via procfs
>   Documentation: describe QUIC protocol interface in quic.rst
>
>  Documentation/networking/index.rst |    1 +
>  Documentation/networking/quic.rst  |  194 ++
>  MAINTAINERS                        |    1 +
>  net/quic/Makefile                  |    3 +-
>  net/quic/connid.c                  |   64 +-
>  net/quic/crypto.c                  |   18 +-
>  net/quic/crypto.h                  |   13 +-
>  net/quic/family.c                  |  316 ++-
>  net/quic/family.h                  |   10 +
>  net/quic/frame.c                   | 3578 ++++++++++++++++++++++++++++
>  net/quic/frame.h                   |  231 ++
>  net/quic/inqueue.c                 |  744 ++++++
>  net/quic/inqueue.h                 |   66 +
>  net/quic/outqueue.c                | 1640 +++++++++++++
>  net/quic/outqueue.h                |  129 +
>  net/quic/packet.c                  | 2149 ++++++++++++++++-
>  net/quic/packet.h                  |   21 +-
>  net/quic/path.c                    |   13 +
>  net/quic/path.h                    |    4 +
>  net/quic/pnspace.h                 |    6 +
>  net/quic/protocol.c                |  377 ++-
>  net/quic/protocol.h                |    2 +
>  net/quic/socket.c                  | 2641 +++++++++++++++++++-
>  net/quic/socket.h                  |   30 +-
>  net/quic/stream.c                  |   46 +-
>  net/quic/stream.h                  |    7 +-
>  net/quic/timer.c                   |   74 +
>  27 files changed, 12143 insertions(+), 235 deletions(-)
>  create mode 100644 Documentation/networking/quic.rst
>  create mode 100644 net/quic/frame.c
>  create mode 100644 net/quic/frame.h
>  create mode 100644 net/quic/inqueue.c
>  create mode 100644 net/quic/inqueue.h
>  create mode 100644 net/quic/outqueue.c
>  create mode 100644 net/quic/outqueue.h
>
> --
> 2.47.1
>

The Critical one finding in patch 08/15 from [1] looks valid. I'll post v2
to address it, along with any other valid findings, after completing the
review.

[1] https://netdev-ai.bots.linux.dev/sashiko/#/patchset/cover.1797120240.gi=
t.lucien.xin%40gmail.com

Thanks.

pw-bot: cr
