Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798076132;
	b=DYMFE0pO+DQ/yw01fObWUPq9B0xGl95QTKamdot0oiFiWGMTbD9BSvCni9jZ74kQc7vg
	 XV1SllDipLTigp0tc8r4/9D8w1HDbSP7lyqyp8bysDefqjpWUhP89wvqMOqioGzha5gl7
	 JGA7q5y0EG5GU4hg6iek2jHPhcgtziL31OTxCitwuitZ52Fap7nc0H8CLQelvow7i748v
	 F5rHLQMrQLaLfWh9ZQxiBokkGpJoyN1NZ0QRJ4B6/UdifG3v80H1/5aNl6Vch/9AUsUaB
	 N9FHWYnzeGSUx4D8WSXLq8GdXvHUkgOANvZB9ywonPo7UYAmjQr2skO4lU4xJpYD9Rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798076132;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=yhzOsOAbuuNf/DtkvgMUwXSDTx/jWb3gTbwcffHFZMY=;
	b=vCH2bZ8pcLo9Rqo6AXmgmMP9tpzlR/zdCVPxVCcCmKhn2E1usUH1bnYMzL4T7CvJ78AA
	 cdSSZTz2w6Ls3NviX0d43/XNcnXnhSiTR6sHD2CuLk8N88F82QbhNStyWvnGLNssHtIbE
	 jI/lF9uIIivEEia3OGwNb3AFjw6Mg9euK0bfm709t45WIonF7XKNufjTrcd7cAMvyU28i
	 d1qDl4sqx9TqMBcWRNqPBhgctBYQBcQ28/alnbwMiBWE/HqcTQDMbwGMhEgAISaKaGiPI
	 /c/pH2h8/4cIPWWhworu7nUsR3x9hksbvDHMTwirTwY3ZEbfRDYRyIhZ2/5Fr+mxxAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KarYQcoZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EEFD606A686
	for <linux-cifs@vger.kernel.org>; Thu, 24 Dec 2026 01:35:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KarYQcoZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7E89A1F000D9;
	Thu, 24 Dec 2026 01:35:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798076131;
	bh=yhzOsOAbuuNf/DtkvgMUwXSDTx/jWb3gTbwcffHFZMY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KarYQcoZBiF9H/pnQXFyWKDJh55ADftitYmt45r8vOYK/ZRFtW2fXr2nxbxwvwmAL
	 qVQZqfzYTqtKx8ulNvZsBdjnIiYwm4RwzlbVWuPUj5rD1VqZqvye7lKeapdRnyADDX
	 DbJpdSh/JDx4JYJIBSDvAAsX9C64iBCK0rnBETQvQmGuRcFwcCSwvPMj8yyRP8GVTP
	 vEIR1dViqDE8x961chVDdEnXuZvyoPurgRiI4ceNrIjxFae+glRw4nHIuMlis6x9Yo
	 dhxZwPuAdbMOPjswUOa5c+DQsTNNWLCdXwqo2dcKPJBsqi35MPzMbDLWqQhru7i8qR
	 N5kS4SHL0yD6g==
Message-ID: <sashiko-outbox-286717@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] ksmbd: reject durable handle reconnects through
 another share
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yonghun Shin" <choam2426@78researchlab.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261224011847.694-1-choam2426@78researchlab.com>
References: <20261224011847.694-1-choam2426@78researchlab.com>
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
Date: Thu, 24 Dec 2026 01:35:31 +0000

> A durable open that was preserved after a disconnect can be reclaimed
> through a tree connect to any share that the same user can access.
> smb2_check_durable_oplock() compares the reconnect name with the open
> only for lease-backed handles. Batch oplock handles skip that check, as
> MS-SMB2 3.3.5.9.7 specifies. ksmbd_reopen_durable_fd() then binds the
> open to the new tree connect and its share.
>=20
> Share policy such as "read only" is checked against the tree connect of
> each request, but the access of the open was granted on the original
> share. ksmbd grants an open with write access on a read-only share and
> refuses the writes later. If that open is reconnected through a
> writable share of the same user, writes to the file on the read-only
> share succeed.
>=20
> Dairui Zhang reported that a durable open is not bound to its original
> [ ... ]
> Link: https://lore.kernel.org/linux-cifs/20261007074444.84875-1-tjdqudcks=
0424@naver.com/
> Fixes: c8efcc786146 ("ksmbd: add support for durable handles v1/v2")
> Cc: stable@vger.kernel.org # 7.3+
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Yonghun Shin <choam2426@78researchlab.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224011847.694-=
1-choam2426@78researchlab.com?part=3D1
