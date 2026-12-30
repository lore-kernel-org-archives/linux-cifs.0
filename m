Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798647122;
	b=XZFMmNVZ4h5Fj597tfpJXQhjGBvyifOYzSL5xYr0kVif1iLavTdTnpFjClRs8708dnEG
	 CEAHGvno/kTMyz/E/ZeZhuj3/3Nzcb6ImoNxc2S9yevo5EVq9+6T+YJummtIrWahASja4
	 rh68v/3B2SqSUCzZwi5iUsLkzABs2cFJButKbOZRjf5dWyTP6NMcpRy4fOM/c1PCcWvvt
	 tChSqRh/sGJPu77k9hGRzlOoY3oAPsldFSTHanv89FpM2GwuyThSmAKu5tn0ja9gKKygi
	 7gLssB65HZc9tgqIKyYv6icEzh8RE2BaqALFNP8grsD4PMNcFVoxpAx166J0Q1lvzTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798647122;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=mmYhCg63m9uO1nmCPUnOlljC86j1ZUgRKYc/At1K2dc=;
	b=fbEaSAIy3mvrwmdRqGhrTCdKBsosTKJhc8PJxXOEZL+EqVM08Qy61BjEAgDmaLRGBQ2v
	 gWUcEni2JwjoF3OSvgx0WiM75U46sV9+gHm+8p789JA+Ql3jUQpKt0MGBejMMKL8b650a
	 lUh4xAh18FZqDsuTO1t20hWYc6q9Xc/9QlksD1EM+mNxrKcnOX2a870laIEcvfKpc00qd
	 s0YOxPIt4FgYdPhkO4U2zWeROwAxMgY2Dy8aMHjDqMs7vpDzXXJJ3nZzZGar+ZfbDCeOb
	 VwUrFotkA7FyUzCKcaek8OeoQJyUEjgb6VLzIpGtmli2x5at1FUrPffumb39DVejlOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nVnjX5GC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FA47606A68A
	for <linux-cifs@vger.kernel.org>; Wed, 30 Dec 2026 16:12:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nVnjX5GC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A281A1F000D9;
	Wed, 30 Dec 2026 16:12:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798647121;
	bh=mmYhCg63m9uO1nmCPUnOlljC86j1ZUgRKYc/At1K2dc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nVnjX5GCgBhZBumqEjw2MsPBW6Vv2Wqtd7cron7ttFXHrw6m3HydrknmM6yBAriBp
	 QQvky+Kak1yDP9mLZ7kj3PuEjjDAaLyecH37avF1r9G44uPkNAF03QvRFCsXxWSxSG
	 cqx2WrJcPfaQ/28BPwnSkv7XKy6cKuTgizIlaqlIoxecUsydQHdbrTwFVxNUPYL5g8
	 aC2aid+/FDAtL4JwmwvSWvE2Kdgr6Z9yg/PRypPhd7bR+700as25OEUo9A0Z5ss5jH
	 zWl1Jx3Fa3RKz1VhoR+IEM3uYtjbMPGORBucVXImDIuMyQzOt8X8q5XpPmtcSjIjWD
	 V56apPScCiZwQ==
Message-ID: <sashiko-outbox-293046@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ksmbd: do not use the length of an xattr that was not
 read
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Bridges" <icb@fastmail.org>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261230160306.733316-1-icb@fastmail.org>
References: <20261230160306.733316-1-icb@fastmail.org>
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
Date: Wed, 30 Dec 2026 16:12:01 +0000

> ksmbd_vfs_getxattr() gets the length of an xattr, allocates a buffer, and
> reads the xattr with that length as the size of the buffer. If the xattr
> is empty, the size is 0. For some file systems, such as btrfs and XFS, th=
is
> asks for the length only. If the xattr has changed between the two calls,
> the function returns the new length together with a buffer of one byte th=
at
> was never written to.
>=20
> The callers trust the length and access memory past the end of the buffer:
>=20
>   BUG: KASAN: slab-out-of-bounds in ksmbd_vfs_write+0x6a1/0xb30
>   Write of size 14 at addr ffff888001a74e80 by task kworker/0:2/68
>   Call Trace:
>    __asan_memcpy+0x3c/0x60
>    ksmbd_vfs_write+0x6a1/0xb30
>    smb2_write+0xc94/0x1b50
>=20
> Return early if the xattr is empty, as nfsd_getxattr() does. There is
> nothing to read then, and the size of the second call is never 0.
>=20
> Fixes: f44158485826 ("cifsd: add file operations")
> Cc: stable@vger.kernel.org
> Signed-off-by: Ian Bridges <icb@fastmail.org>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230160306.7333=
16-1-icb@fastmail.org?part=3D1
