Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798075627;
	b=YOT5k46NLGj323G+hC+sbXycvVkmCLPT1FaK3mguTB+rnYcAmAkeJTqFUiJ91FxDjTmO
	 K9eoagbU07FtJWp1KqWvmvGRylOHV5/blkxMUElzbae1I2pFP7C+Nb1sVKpVfq5HfPsNr
	 0wkDWy43Ec0kqnWodSCXoMi4PcqIDwSarLrayeDhhvgSsp//glwa5vMsPO+2Da3+uxODH
	 8PNZ9epR1QsRyyeK2CnXdoNDSf6X4Z8ADw2+HfdqjkcSC+D1o4SHQnWAhzCWyz/lw0pPA
	 f3a8r2VVe4AiNYAlJRtJNHrQ6beKysMtAMyt6fikNNuklj3h3RLB7aWULUAxR92u1uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798075627;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=AQHGcrc0ItHLw1OIgxZHI79WOl92IqZyXpyN6s6r7f4=;
	b=HBPRd9VGxxrJJurEV4Oc77fDlwlEF2IsXcO+0tpRvMmKsgzGDxh/oaOA/xzGwVrIc/oh
	 lz/Hl2KvQMwxfS2PDPcwG2BOhLgX95PBWbzNeLr/nqes01gsSL5yR9treqmmuoW4QgjtI
	 1N42DDl9vOXcP3NdCg5r8IObkwzSxjMGVZUDvfbjBbIw2+eh/emVOaT7Xf7mafpjTgKxS
	 XDPbaBhSz37t+wdkVkPqGepfh6WTyoG4rsIM9CVRzsCG7+F5qeFdWPsRq4Hd/UjnW3utJ
	 DXaaI3OuM7/mT7T8xMUkShiX0osluF/JF3SzmEny8id8tPXefEa+Yo699V3i8iSBv8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=heWTN4m3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 469E0606A31A
	for <linux-cifs@vger.kernel.org>; Thu, 24 Dec 2026 01:27:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=heWTN4m3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C2BEA1F000D9;
	Thu, 24 Dec 2026 01:27:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798075626;
	bh=AQHGcrc0ItHLw1OIgxZHI79WOl92IqZyXpyN6s6r7f4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=heWTN4m3oZPaCIU5VNGYJLLdETeV7PRL4GYYGQepXLLdC4v7Vqj2l7FT1UbUTnlZp
	 KVFmY6G8pepYFLbvQbC2DL0xQloL/C9mIur6Hz8H29GytgyTyOebfnqiu7QXL3HkT3
	 GdlAfYYVnKOlg8Wzzq5VG0C371k7MpKnJ86WhCe1PWVa7Sd8HWFOExvR9KLjxaOFv3
	 TRcr82qEoHs0FmrHf8JOCoazh1vHfg7+tGaT/kKEygpZnjTTGiFoKIFcvmsHI+Gy30
	 DX/JWF1lcGCKjnFAYdGo2qjBs1tItkqAbVa0/ABRYh7vE2FzNT5qsM4XCtu5kgrKSr
	 BC61d6A1mt0IA==
Message-ID: <sashiko-outbox-286704@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] ksmbd: apply the remaining byte-range lock checks
 per open
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yonghun Shin" <choam2426@78researchlab.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261224011903.712-1-choam2426@78researchlab.com>
References: <20261224011903.712-1-choam2426@78researchlab.com>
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
Date: Thu, 24 Dec 2026 01:27:06 +0000

> Commit bfefe7354319 ("ksmbd: apply byte-range lock checks per open")
> made SMB2 READ and WRITE check byte-range locks unless the file itself
> was opened with an SMB3.1.1 POSIX create context. The other callers of
> check_lock_range() were left as they were: truncate (end-of-file and
> allocation information), FSCTL_SET_ZERO_DATA, FSCTL_FILE_LEVEL_TRIM and
> FSCTL_SRV_COPYCHUNK(_WRITE) still skip the check whenever the tree
> connection has POSIX extensions enabled.
>=20
> The tree flag only says that the client negotiated the POSIX extensions.
> On such a tree an ordinary open from one client can still truncate,
> zero, trim or copychunk-overwrite a range that another client holds an
> exclusive byte-range lock on, and a copychunk can read from a locked
> source range. A WRITE of the same range through the same handle is
> correctly refused with STATUS_FILE_LOCK_CONFLICT.
>=20
> [ ... ]
> Fixes: a72692c5bcab ("ksmbd: support file level trim")
> Cc: stable@vger.kernel.org # 6.18.x: bfefe7354319: ksmbd: apply byte-rang=
e lock checks per open
> Cc: stable@vger.kernel.org # 6.18.x
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Yonghun Shin <choam2426@78researchlab.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224011903.712-=
1-choam2426@78researchlab.com?part=3D1
