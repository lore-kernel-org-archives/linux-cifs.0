Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798079423;
	b=wYZFBN6GlDvJ4IjFj0mU3LFclhw9FlvlPi018ogSAAeyW/FCcBa7of4JQW9Rt7lXu2S4
	 41I/ZQE9oXQ+X+ITUIxjQ42mB345Z6o85+siJM4okD8RDP7V80XPhhCBS9Jnm6kNVLd4N
	 Sb9+fDm49WrCKzxDZnps5tAeXmFxeFNjuer+uqrzfNlEPDYDF8aP/i0DrXdAEHL2e9YZZ
	 OKZ3gNoNkLN+PhpLFjf5xWoiF48VHND6IttPNrjnefpnmHaGg4R99icINUGvJBEPEd7j+
	 6MBfNvx09V1O1+nKBEbU+ljp/1PJY6nJVp8HnPVIPtdRxUVjZ2ASZGlAs9UiK1/VKRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798079423;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=am/5hEaOTWkvQIDGi4NcpwYFcwaVtOX/yLvJwCnhfNE=;
	b=Wcs4SCJvRNkElqX+CA2Z+QAh9mKWYICNwahdVeBRVk1i2GH8kzqcK8qjO38bER6oOrAM
	 rPbyvLqiU1M4ON6rIAz6L263wW1LnxrmHaqV1w5VWAbQBMGrJCKLUWJ4dEsx/kQe1Zguy
	 bXFLOkT4X+EF+9yxNaNXwtYOQoG21//9CADY/hN6/xMlb9yo+VX0iQzNbrB5vVBMnykZt
	 StDpyj6fS6v5/jl3V7vHPb85Fth6LgNNyG2bDYK3yTezb+mw4GxDNGFwqrT0/o69y7vcm
	 7OCCU9bo1KkxThpFOw4WlRpu3B4LMX3l6eE/sBp1rCm5eAuB+cCQ2tr8OUsHuHP5boQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iH6cOGws;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 697C4606A333
	for <linux-cifs@vger.kernel.org>; Thu, 24 Dec 2026 02:30:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iH6cOGws
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EA5871F000D9;
	Thu, 24 Dec 2026 02:30:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798079423;
	bh=am/5hEaOTWkvQIDGi4NcpwYFcwaVtOX/yLvJwCnhfNE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=iH6cOGwsQ7ZGmd/6JkZ/zwqBW8QqMENppwWZ0TiWpxckWgeNaIbUKTMCN6am8T/WY
	 IRvcOyjn798vkhOTvX6BfZiJusLB+80OMmQmcs2PQ07VX0CpviPct2lDrsLDd77nqV
	 qnRE4xsblDJB+i6Ej40WaT2/dXxWaXk9ruV2NxXJU3h5e232rYwMjOdv/dnNLH/17c
	 fwukU7IBNG3x9vwUvBhkBXQwDi04EicHC4mEFWUCBVcLHGv7l17BhZyWnyu37Lfoxd
	 uxliJRnIuqZubPVULatMq11x61jEru15TXdaz7XjTWGjHO2N79lS4Q0jlxxN+msTX+
	 YWEPPYhNA9v+g==
Message-ID: <sashiko-outbox-286760@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/2] smb: client: fix the rights that chmod gives with
 cifsacl
Reply-To: sashiko-reviews@lists.linux.dev
To: "Showta Ishizaki" <zakinko@snowrabbit.org>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261224-cifs-chmod-v1-0-zakinko@snowrabbit.org>
References: <20261224-cifs-chmod-v1-0-zakinko@snowrabbit.org>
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
Date: Thu, 24 Dec 2026 02:30:22 +0000

Sashiko has finished reviewing this 2-patch series:

- Patch 2: no issues found.
- Patch 1 ("smb: client: use the rights that the mode means in c..."): 1
  potential issue (1 Medium)

A detailed review has been sent as a separate reply to patch 1.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224-cifs-chmod=
-v1-0-zakinko@snowrabbit.org
