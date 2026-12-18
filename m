Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797613577;
	b=urz/fmR2ZMm4B9aD+Og1qpCWvG57T/80IJfXiCwlxN7RqnT7jd55ChpFggbhQLdq6v7f
	 P6PdhrgPmEoztZG2hAZYNTa/WJXc6DTtcKXnuaRxasAk0FWk2HdUUEmbVW0Gzym2bKM73
	 tJTLWMfCSuRU21fmAnBFtcUVsekc+vSwYpWVYRaU3v/TYLefel7/tw8l2RdXm72PG2T3B
	 CfXj+/7G+Uz1Mx3KO3PpvmuNrooqtsEB+uS+d034CXb04SLm6rSpLMtHxqi/KnGMh3bKC
	 xSDEl8zsGJ2r9LABonA+uy54d64+gZDzeHlI467bR8H6hbSDqZJN1oEm3349MJgFo0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797613577;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=NRiGY/B3QSSr4BBGYTeBU1vbzMPrhhfy3fPnoxzluTQ=;
	b=RTxWFnOriCWk3O3ntcgZ1sSuA4NxzG+QzTLYo6JkUQIVee1S7xEi/4MX56DqQWZlraA8
	 Ns6ELXccUXVzNAG44p8moIUsK+egudlCnAdw59xPFkWn6dAFRHwkxpPXzH8ZtKAASdYmq
	 q8V9sLwjiBPLo7fEC2Ko9GA2KSIKBgLzSlMSySp3YmkKCO2GO+kx6a4wReS4anzQHulNd
	 mgZcAby3lqPr3YxYy6RAHri3at9j5P3FOzNQuAvprCipThD777OQ8Xtb8vcL+Ryt3asee
	 Z0rNOcUcd/rIK9qvahb3wkJk4ANscFZWTq6220X/zYe99iY6ahAGtBeRIYBebjgiLcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="FgvA/J8Y";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72D50606A32D
	for <linux-cifs@vger.kernel.org>; Fri, 18 Dec 2026 17:06:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FgvA/J8Y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2DB3F1F000DB;
	Fri, 18 Dec 2026 17:06:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797613577;
	bh=NRiGY/B3QSSr4BBGYTeBU1vbzMPrhhfy3fPnoxzluTQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FgvA/J8YhyJo7NkWVPuLiOWB/jz2vYCNzU7+AnGs4kB0RcPASerw+1jvhCOtuGMa+
	 nqL1grOgf2fT0esng6cYz8PWbStlQSDk1XKVt+gttIcak6xruYUsXmHO5qZiTLdoyR
	 ngs7fDBeuv7cxnhJKWXLthNKJOBiztJBI0b20N7Qt7oHh9SoSxMUHv9OTLeatHfbJN
	 X3VipdU+429GMrICfiAy94+7I2Swgtl3vuJnKT0SRO8Xdn8DrjOXuF293PgBFUl2cj
	 TKW8SzazbaTFNLbhDTdvhb5Tv1eUsEnlHal21v/FL37km+nNydWTHuMdREkkiRCzYY
	 pa4P5YuHYXnIA==
Message-ID: <sashiko-outbox-278262@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 1/3] ksmbd: destroy the request workqueues after the
 transports are stopped
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sasha Levin" <sashal@kernel.org>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261218164720.3543720-1-sashal@kernel.org>
References: <20261218164720.3543720-1-sashal@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 17:06:16 +0000

Sashiko has finished reviewing this 3-patch series:

- Patches 2 and 3: no issues found.
- Patch 1 ("ksmbd: destroy the request workqueues after the tran..."): 1
  potential issue (1 Medium)

A detailed review has been sent as a separate reply to patch 1.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218164720.3543=
720-1-sashal@kernel.org
