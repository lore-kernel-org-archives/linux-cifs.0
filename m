Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796038210;
	b=Dwocevhz8D9Soq4axZFnjbdkHtHXnva0xE+nD8O3cJe7W416JM25Wr+zlt9URlH08NaZ
	 eovo62SvMq6VpLj19OKpuBI1ymxLbJpBfqKuuZ4RXjtMmNfur6XyMEOaCgUVkz+x0g8vT
	 S/SC9UH2BQK3qnoU2goXmkcmzNkcJNeiKWx9+7hz1BRTdlOMcNvg5CN4cxJn0Uc0TshEM
	 6NBeesknvYk2GLdgjwPjoWuuDOSjlXSDbAztWt71h8oKRrBSS6ckdJwwxXNrYG19wB1jT
	 AicxM+mk0jMnN65k/NN8zYTIxTewxebfia/x+g9pxfxf162o//gcWGLtlyVnW8gR/SA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796038210;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=C9xqSfdsz7wuGYXfd8l3q5NGccC+ybKDDLXJn+ZQIm0=;
	b=dNh5bCWrE09/KM15MRg3zeGpCTYfTE6o7OksrvPIBFwSr4g+9Gnv38BKkO1aDtl+oJCG
	 jnqX41Yb4cbaRgybMxru+cQPFlB9vPYj1BHPM5eNjbX2+Kmxa2t+ARQIAvkMi+AYZQZUC
	 Js1phGfm5sUMd8vWUIhpqHl+eRSZ0qu6DuaxH1nc0oC4oF2m6iToFYXBIY+OTC2unS4SX
	 2t0SUq2t7xfXi/zJ6Kl0USS1LS+yh+MiEPrCOWnpvJN5Y9O9AV3hk3YogSymiYsxYoFrb
	 bgU0Ww5W76bNhps5ltPNyqjPr+PVFC6mSSG7hxFq87BPAVRiZlbhHbk6ZVKX2XnORmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="CvEnH9/E";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04010606A330;
	Mon, 30 Nov 2026 11:30:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CvEnH9/E
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3F6331F000C1;
	Mon, 30 Nov 2026 11:30:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796038209;
	bh=C9xqSfdsz7wuGYXfd8l3q5NGccC+ybKDDLXJn+ZQIm0=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=CvEnH9/E6deaHKMsHt/ZLPy1KX/S7aPsJKI6UjajINffhQxx2+LBIJPEvEw2qazbI
	 v5jhaUU/KaMrFHeGOAEQx+EAKqdOlw/VC1EBJUyG7IRb2B55VGLlAjizEbwv2tomUn
	 0Fdst77mBkfmkqi4xukFLDDZM8bBGERWzBZr50hzS4gAikaV5Q3yDfzptlxVArHz9U
	 w4OahvkxQEZrJZjXwJczVud5iJi42P/A//pJ+Q59vlNOXJPZTHakMIxle/OMCmSIUg
	 Ixe21zRRBWAuvodskocg0oYU8fWfVWLfqN0jr/oD4iuj8N/UzoWLgccTDazDxTnpuF
	 3n/GcWM1aAUew==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 346DD39D608D;
	Mon, 30 Nov 2026 11:30:09 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH net-next v19 00/15] net: introduce QUIC infrastructure and
 core subcomponents
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179603820801.3238314.13469060326902187642.git-patchwork-notify@kernel.org>
Date: Mon, 30 Nov 2026 11:30:08 +0000
References: <cover.1795393690.git.lucien.xin@gmail.com>
In-Reply-To: <cover.1795393690.git.lucien.xin@gmail.com>
To: Xin Long <lucien.xin@gmail.com>
Cc: netdev@vger.kernel.org, quic@lists.linux.dev, davem@davemloft.net,
 kuba@kernel.org, edumazet@kernel.org, pabeni@redhat.com, horms@kernel.org,
 metze@samba.org, mbuhl@openbsd.org, tfanelli@redhat.com,
 hepengtao@xiaomi.com, dreibh@simula.no, jamie.bainbridge@gmail.com,
 linux-cifs@vger.kernel.org, pc@manguebit.org, linkinjeon@kernel.org,
 tom@talpey.com, kernel-tls-handshake@lists.linux.dev, cel@kernel.org,
 jlayton@kernel.org, steved@redhat.com, hare@suse.de, aahringo@redhat.com,
 dhowells@redhat.com, matttbe@kernel.org, mail@johnericson.me,
 xiyou.wangcong@gmail.com, alibuda@linux.alibaba.com, jbaron@akamai.com,
 illiliti@protonmail.com, sd@queasysnail.net, marcelo.leitner@gmail.com,
 daniel@haxx.se, andrew.gospodarek@broadcom.com, mef@scarletmail.rutgers.edu,
 paul@jakma.org, kuniyu@google.com

Hello:

This series was applied to netdev/net-next.git (main)
by Paolo Abeni <pabeni@redhat.com>:

On Sun, 22 Nov 2026 19:27:56 -0500 you wrote:
> Introduction
> ============
> 
> The QUIC protocol, defined in RFC 9000, is a secure, multiplexed transport
> built on top of UDP. It enables low-latency connection establishment,
> stream-based communication with flow control, and supports connection
> migration across network paths, while ensuring confidentiality, integrity,
> and availability.
> 
> [...]

Here is the summary with links:
  - [net-next,v19,01/15] net: define IPPROTO_QUIC and SOL_QUIC constants
    https://git.kernel.org/netdev/net-next/c/9c70f91796fe
  - [net-next,v19,02/15] net: build socket infrastructure for QUIC protocol
    https://git.kernel.org/netdev/net-next/c/53f14d30a2a3
  - [net-next,v19,03/15] quic: provide common utilities and data structures
    https://git.kernel.org/netdev/net-next/c/9e136ddaa015
  - [net-next,v19,04/15] quic: provide family ops for address and protocol
    https://git.kernel.org/netdev/net-next/c/1dd25f936dce
  - [net-next,v19,05/15] quic: provide quic.h header files for kernel and userspace
    https://git.kernel.org/netdev/net-next/c/b4cf4c9e892e
  - [net-next,v19,06/15] quic: add stream management
    https://git.kernel.org/netdev/net-next/c/23328e89cb1a
  - [net-next,v19,07/15] quic: add connection id management
    https://git.kernel.org/netdev/net-next/c/0e55ff28470b
  - [net-next,v19,08/15] quic: add path management
    https://git.kernel.org/netdev/net-next/c/6c0e736edf15
  - [net-next,v19,09/15] quic: add congestion control
    https://git.kernel.org/netdev/net-next/c/b17d11002c41
  - [net-next,v19,10/15] quic: add packet number space
    https://git.kernel.org/netdev/net-next/c/453863641589
  - [net-next,v19,11/15] quic: add crypto key derivation and installation
    https://git.kernel.org/netdev/net-next/c/8c3c6c4acb45
  - [net-next,v19,12/15] quic: add crypto packet encryption and decryption
    https://git.kernel.org/netdev/net-next/c/eb65701f0fba
  - [net-next,v19,13/15] quic: add timer management
    https://git.kernel.org/netdev/net-next/c/0514d5b99ba4
  - [net-next,v19,14/15] quic: add packet builder base
    https://git.kernel.org/netdev/net-next/c/2f00d3000c5c
  - [net-next,v19,15/15] quic: add packet parser base
    https://git.kernel.org/netdev/net-next/c/c889cc690a1a

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


