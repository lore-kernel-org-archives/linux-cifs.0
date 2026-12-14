Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797249968;
	b=4ZDIhJTxj2NCb/A3kZvYB4QXvGXlJcv0TaZXsJTSefwNWIYxyoZ8Y01sIDqi0TRW/DTP
	 UkD7dA0CeRdusWi+SCpXcCiFpZBHerIjKxqCr4oLXKj/32dK0aN6sPlmWMxDc5mABvKgW
	 HBzUK1NjnjmQksNHUzq2413P7ceo5abCOwSfNzmGi8Ry2+3s0aCe2eS5VHCs+2lrHHNHH
	 KHPoJYWkOR+wDoMHMv7sTetqnb/AXANwa07vB1gwirpsPkp1BFPOabVVTYrpxOoX4DlZr
	 Brd2eD450h2Mm/l9f4oBK847i+tN50NVqMJ5CSVCa7B1k1jW9W0MiqQTvuHW89cHsDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797249968;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=XAXNaDMBsZCbvyjEefgpuxtoQ6kEQenERCUbOH7057Q=;
	b=BXB4hgQNoRONUiTbKLdHa6xrQ/NjWG9jwMFLG3hd7pjbocawSQiSOnGOx3P6lVHlxyrd
	 eW5qEyjb3+jjKGdoKE/dVeQ24slXpN+95dLBQt3OPJ5e+yc7Qd7jttaeVewfu7T7oW83d
	 HAPJ47XtskCUAVXzvNrSO7+wU7NzN4xK7UTuTtlBUspVA9Y4bhy/X4c9mf/00TttwXYRv
	 o6FgSfL/wt4U2ltkFZgQUcRjky4tZYoYREr7XpgnRhuljKBDigC64ObTCzLQhxlbAp0sq
	 ouQAcJWkoh+qc+2GBT7T4+5EMyJrEl91gGnOGkRmLoEIuV3pyxLKwRnbsv9X7RCki/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hKTlfzA4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F813606A31D
	for <linux-cifs@vger.kernel.org>; Mon, 14 Dec 2026 12:06:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hKTlfzA4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 08E091F00936;
	Mon, 14 Dec 2026 12:06:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797249968;
	bh=XAXNaDMBsZCbvyjEefgpuxtoQ6kEQenERCUbOH7057Q=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hKTlfzA4rQDTSWtzkX/6PlJxvBL1PmcCJsRLis9ZUkNebW9HGkVNwue9bzfV9K3vL
	 Ld0Kwvmudz8ZK0gGrXuFikqvpnaiDaYfAPXsNrGzms43rS2S8ay2XYn6aBauXOuzJm
	 51+o3cTd4qQVTPiKdWduWTO7QFxKBjQP2nMG/tuxjf2XVitEloev/4xY3i6NpWcMjj
	 w0QmLPBXXZN2vXYe4IwuNlCKjYuMM/Xh3rxeVvuFV23vwiRk/B1Ah5hpq4htMdIIru
	 3xe+omKyJMJTlYXjXtyo/ngYGvMkSE8fsYo3DrxRahISeJAQawI9tNfiffYAT4Gdsw
	 Pkwl6JcXLJFSQ==
Message-ID: <sashiko-outbox-268507@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] smb: smbdirect: reject impossible RDMA credit requests
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shawn Shao" <shawnq1@163.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261214115528.1001427-1-shawnq1@163.com>
References: <20261214115528.1001427-1-shawnq1@163.com>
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
Date: Mon, 14 Dec 2026 12:06:07 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] smb: smbdirect: missing Fixes trailer for commit ee1b05589659
--

commit 20cdb1bf132f49404e70ccb7c22e9c738d0891ad
Author: Shawn Shao <shawnq1@163.com>

> smb: smbdirect: reject impossible RDMA credit requests
>
> smbdirect_connection_rdma_xmit() sums the credits required by the supplied
> RDMA descriptors and waits until that many credits are available. If the
> request exceeds rw_io.credits.max, the wait condition cannot be satisfied
> while the connection remains connected.
>
> Reject a request that exceeds the connection's entire credit pool before
> entering the wait. This leaves waits for temporarily unavailable credits
> unchanged.
>
> Signed-off-by: Shawn Shao <shawnq1@163.com>

[Severity: Low]
This fixes an indefinite wait introduced when multi-descriptor RDMA
credit summation was added (before the server code was moved to
smbdirect_rw.c).  Should this include a Fixes tag for stable backport
tracking?

  Fixes: ee1b05589659 ("ksmbd: smbd: handle multiple Buffer descriptors")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214115528.1001=
427-1-shawnq1@163.com?part=3D1
