Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796800355;
	b=WiUwg8FwoeNHIocPpUCdqwaQu9bp25Ued6kJ146LLGBdud8zsAhofASMvoiLREj9PdIk
	 4HK4F8M1FyeZn9FkShXyGzYPot2VNyR62o0eh7hv82xrQ9WxiC0CjyfyL3OGiRbiueorQ
	 r8TebL+Xf9mXT+nLmvF3vnIlr7Ucb9R9Fxq5O9YD0NuzUjgXoVdf+CXB6O+ZSFwA1IMTT
	 O28sYI1mxNCEitNnb6Mg5AENqzzW4KB5hGqEVcQ5GGSFTcsBS2CRKbfjc0xp5nkQfcJLH
	 WkpNIscEKpgrtv25rJI0WvPPX8w+u7ngVz2/99/ztx9efJzQOi3vy/82jVInUU8IF+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796800355;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=lakeV9wJ7Nc0EB756IeX6JGnY8LQk2Mss07fci09L6o=;
	b=ahWP5kbAcRoanIalMRAkIgEVkq0lepanqW0bOszeFrW797ib55Zy2INd1IS0QGifXzX9
	 Ombww3naWXZhND4xJjWQahZZEjYGtNAHXzk6Tk6xwlw4QURjHaBQsxj/Sg5Csav8899Lp
	 M6QsHFeE+YYWrpk0mrA8ldZvVJxKwp8aj0J1SSQrVqy6+8VQtTB3wopm7lBL7QilvIsiB
	 Qvyg+5pMP0zrjMp2T+tWf/17qvK6z4PIGISCpMlW/py5S6ty9Z9p7S7lqE/2I06kdB5To
	 QCjxA4gCvmkH74rg/PGoQlpCCSkFUS2TR1ny8kZ003iTWDBhR+JBipUREsqRgQaR0Iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nlJRb3tM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03BC0606A31D
	for <linux-cifs@vger.kernel.org>; Wed,  9 Dec 2026 07:12:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nlJRb3tM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C2CD91F0092B;
	Wed,  9 Dec 2026 07:12:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796800354;
	bh=lakeV9wJ7Nc0EB756IeX6JGnY8LQk2Mss07fci09L6o=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nlJRb3tM2Z9xcgFSmCNALFIuOUBOcPsjOdTR4ZqXn33BwhWzJWjZuxB2tIVLK+8uH
	 I21p/g81mtPvGZVbvWb5S8oL0ZDfqxPg2k8vzRT6UcH5IKSqdo1QdFDXQcmZrs+Z6h
	 Cce1xnATrJJOgNpej9fTQ93hS7YGBM0rM7HRUODKFLw3QXP0Ktl5YCcbgoGZEj/4Df
	 w55n/GlJ9GNjbfsT0dNYWtq2Uh/OTsAJVDdKFG/iqcf5yG2lnQszR4BYpCzijxhKZ3
	 3S479cNhM4lNElmJyzDONsWrOI+Kg02XF9SHUrih7s85YMOHCqfRPTWotgCXF3GtlC
	 RSOEqBbAIqipA==
Message-ID: <sashiko-outbox-258206@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/3] ksmbd: use smaller reply buffers for metadata
 operations
Reply-To: sashiko-reviews@lists.linux.dev
To: "Huiwen He" <huiwen.he@linux.dev>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261209070135.4131681-1-huiwen.he@linux.dev>
References: <20261209070135.4131681-1-huiwen.he@linux.dev>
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
Date: Wed, 09 Dec 2026 07:12:34 +0000

Sashiko has reviewed this 3-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209070135.4131=
681-1-huiwen.he@linux.dev
