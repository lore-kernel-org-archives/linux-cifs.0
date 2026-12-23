Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797991764;
	b=fd21WwYTX/YhOz6UjLEF0pQXgYOVESdpluM1ryKhv/PRVJkAxQHfv5yoBFDvTBC1xGO+
	 Hz2KnuTf2ChMcl5JlXhz0968ZIxCUchihRUEBiLTjdnCWjud7HQJgjAuIQS5/TWHvgOOD
	 FBSiDoVQpi7m90G9dT2FlU0bK605w2EtvA0+JZQ24gcxVIVZBqyGnmnRGj7hs2j08x+Rt
	 ViOP7abVVzFECfoaZnRbJUXQeJzxcvNDoxC1DRSqwhck9Fu5OgTPD7VWaNawuy2D6qFPl
	 Eja6Ep2HYuVUBr/xZMRR/UHQW5y5QVtEN63vh0L4OK5AwG8bqpGwLcnemS6mrLm2l6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797991764;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=SNJFGcV3xYl0p37zk2SNw/ZeAwNbLCyi9p9T+0Wb868=;
	b=1wk6xHZy68alw9LO0q1xP954926ONUc8s3hM8+0KCVXLcFtLLeFLeB0LJFfOMv0Ih9cB
	 SCo6RxbvafR7jNhFZGhlRkdzq8vPG+yRRHFK5AhErzbY/+WTFcTndT/wel9sBy3+ImwkS
	 7ZAOuF31KM6SsfyFeidkq3Q2c8CDi7doqGt6ZoA4wxB5jl5oBr53NlMMxPclV8cVSNtw7
	 v0IydPDX6YeYR+LgsHZFgu6kilBKA+N1a4fTovHFYtOWBWa6HJ5cLIvhun17fH8A7T0Di
	 5ZHGUk6BKUvg7STdotTogyjNf0C6NVsXfTu+3yHJfMhbta2bdZKUBQ7GKAQYmPjggaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i3sGzrxs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3C1D606A333
	for <linux-cifs@vger.kernel.org>; Wed, 23 Dec 2026 02:09:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i3sGzrxs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 548361F000D9;
	Wed, 23 Dec 2026 02:09:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797991764;
	bh=SNJFGcV3xYl0p37zk2SNw/ZeAwNbLCyi9p9T+0Wb868=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=i3sGzrxskyGGOISq8KQIANLM8A6Hx4e5F6N9NWx+RAPlQZr86uFg3CPiz62sA9NOe
	 pVGdfFFVpRO+wOBvtiVYwyIEc2jDEEVQA8dMuWkXgSwDdI/P+IZY3vV9s/DcFxzCA5
	 S8s/PRQwKmIq8DIKRdeXcjjdzEEnxlpkCB7cqyVPfs/6hgJVqO8Ncjsq153P56gf9l
	 3zr+vkEvaFDSwSG+tMYpFdf8/YA1hmc6mE24L4IsH7qQMJ/QWCgUJb8fH3FRwhTTxw
	 bt86dQ/wxhcUvZyVYfypt87vn4E53kh0LXFBknqht9P3ppLBtuHXpXqo2l7byh5wNB
	 BqK9CbTq8QxZw==
Message-ID: <sashiko-outbox-285251@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/2] ksmbd: match SIDs exactly in the DACL access check
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yonghun Shin" <choam2426@78researchlab.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261223015804.18298-1-choam2426@78researchlab.com>
References: <20261223015804.18298-1-choam2426@78researchlab.com>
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
Date: Wed, 23 Dec 2026 02:09:23 +0000

Sashiko has finished reviewing this 2-patch series:

- Patch 2: no issues found.
- Patch 1 ("ksmbd: match SIDs exactly in the DACL access check"): 1
  potential issue (1 Low)

A detailed review has been sent as a separate reply to patch 1.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223015804.1829=
8-1-choam2426@78researchlab.com
