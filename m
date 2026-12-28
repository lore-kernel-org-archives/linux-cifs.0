Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798456533;
	b=TzuGnJbm14Q43KHV/r+KzJiICvc+cwrUg6Fy1rKm8iQ+IbfVd692UFt/xZ0xBL70tBSp
	 xwEzrw72ZPzxSGk918eDb+Rne4wnT1rZHxDhS7LyuH8fw10s9lKl5WSCsKLGYAZCUyWXC
	 7zPHnCAY5he2EWK+Zq42fvTn87FfImjl2kMKno+DJifobYoSRww1dXj0+8Dq0+KGGj1Ia
	 xJVlTZBO5m+pSLpdEPjST1FrMQnwP1HXjjzpWzyhqNQXGjDoLkNCTdaeUHwNKXGlbPtxM
	 x6EhA9Qi094ZU5moQlGDxc7fm9WZ8foPlHN4PB8NLyKhSSvIFmESQk8F4K7Rf2pll4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798456533;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=LjFJp83icKc5xxKPlYoQw+lJOKcWKfWAmdSrYDwGUlE=;
	b=F8np/q+EkEyv9ZzVjDpIbGQpPhsTfHhcTu1lexlD2qMCmoNT4K/yKqmRKng1lReEoIOf
	 MQeuAbX3k6qqoYRiuH4jL+ZLZYWUq8s0jbhovgB+x/xR87TSsSwNeSX4WTn7gz8sZdSvU
	 48ykAGqn8RXT/wimvgriFC50oxL+1vwXzfLVcjTKOk4wpl0yoasFpvRI3XwgHLD2/TQZI
	 aaPW/KOvzW52y1i31kBuy1FH/R1NVEQNfO5RL3CFDofsWszeR3OGkrlpP60PrDwVLytKy
	 3AJ4RgNvW9p43NmChxxt8EMng1+sRex26SfxzB6XUEhrHXnmb0//Fp74nGEUDEoROmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ePpWmdDH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86602606A684
	for <linux-cifs@vger.kernel.org>; Mon, 28 Dec 2026 11:15:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ePpWmdDH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E5EAD1F000DB;
	Mon, 28 Dec 2026 11:15:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798456533;
	bh=LjFJp83icKc5xxKPlYoQw+lJOKcWKfWAmdSrYDwGUlE=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=ePpWmdDHCKWr8dc0G21GGp3z83ebevSmnS9faBDkz2QHhrj/TzfRvqywkHIDxW/fQ
	 eXxhGoyRpdaifUPAY2vKtiUh5CHBn7NcOYBWCPv6oD1eK/VjTwo8FOm5mXMez3OXlt
	 uA0cCKtnueBIwQct1EP5t3L0XMALyYDr9k6OSdoelT6o3O1I4tzpKIalmAT3qTQA19
	 8Q0FMximVSEdnxX8N3OUJciATbYHR+PGIYfTEI1iuRCVTKj05X5DveVvGbhRu/5bXW
	 AtN2x7tDn9etfsuEjOCR0M0VcP8CdHxBJ4DIm5h3uwZCBsLkHOHV2USzZsu3h9msO7
	 fGLGmcFfsGtlQ==
Message-ID: <sashiko-outbox-290289@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] smb: smbdirect: size send queues for RDMA I/O
 without MRs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Namjae Jeon" <linkinjeon@kernel.org>, linux-cifs@vger.kernel.org
In-Reply-To: <20261228110503.266156-1-linkinjeon@kernel.org>
References: <20261228110503.266156-1-linkinjeon@kernel.org>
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
Date: Mon, 28 Dec 2026 11:15:32 +0000

> From: Stefan Metzmacher <metze@samba.org>
>=20
> The send queue can fill up even when enough RDMA credits are
> available. Without MRs, one credit can cover more pages than fit
> in one WR.
>=20
> Size the send queue and CQ for the larger of the RDMA core's
> reservation and the number of WRs needed for direct mappings.
> Round up per credit since descriptors cannot share WRs. Check
> that the QP has enough send WRs after rdma_create_qp().
>=20
> Allow max_send_wr to reach the device limit since it already
> includes one WR for ib_drain_qp().
>=20
> Reported-by: OpenSec Intelligence <security@opensec.in>
> Link: https://patch.msgid.link/20261224223857.3216903-1-metze@samba.org
> Fixes: 0bd73ae09ba1 ("smb: server: allocate enough space for RW WRs and i=
b_drain_qp()")
> Cc: stable@vger.kernel.org
> Cc: Namjae Jeon <linkinjeon@kernel.org>
> Cc: Namjae Jeon <linkinjeon@samba.org>
> Cc: Paulo Alcantara <pc@manguebit.org>
> Cc: Tom Talpey <tom@talpey.com>
> Cc: Hyunchul Lee <hyc.lee@gmail.com>
> Cc: Ian Bridges <icb@fastmail.org>
> Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
> Cc: linux-cifs@vger.kernel.org
> Cc: samba-technical@lists.samba.org
> Signed-off-by: Stefan Metzmacher <metze@samba.org>
> Co-developed-by: Namjae Jeon <linkinjeon@kernel.org>
> Signed-off-by: Namjae Jeon <linkinjeon@kernel.org>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228110503.2661=
56-1-linkinjeon@kernel.org?part=3D1
