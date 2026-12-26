Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798324599;
	b=0sPzQyhm9C5XJRRTapuC471jYSXKhejyLC77V3cz2HCoP35SjkENmfwzVXNQWvppOZHI
	 p/rwtyh0ZrZasaidXkx2lFPkLZmdRUFuQ7g7a9iPda7NJsnEa1Gu3a4WcAsi5E1xEkHpY
	 qVI09hhgXCk/V+4nn54bB+xZfVW1HZDd2vGlVW6lFZ0Yw9OOBE7drs0id6sOw+m1MpT1i
	 5R81QwVCIL9gCdkE6THxe4RIT6FNaOBeYNLBjlB7yZho+ypDnsxDrEtGCsKVNcF3MlQkt
	 QwQT9Hu0JEdNZh7/h9hOipz3Y0KyfTSjVkPU7tyrflqBJHYOp4r7dRCY7tMjd6hpveA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798324599;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=aTrPMxYOzmFUlPp1lank3OGGnd1uW5Y4eaXmCh7QpP0=;
	b=HGfdcNaSgFMNqOkZUk+/Rb0ETzlh3Rly3sB89qXHQu2z2D796mgJU4/89KPJdO8G0WxI
	 BLLzkvwDTLjM3JXV44nICTbgucPuASLvgOAU4Bih4RGH5oyma4q0R24nmvnIGYQzc7c1+
	 1yKUWX4VK+W27/5hPHV03N3bpUKm4448ScB6m9+J50sO9FWwyJG3Xh+vAJkUvpfX6f4do
	 G6ZHVgyY1KIo5VOT2QZGs0kuZ8xcSksZ96uO2KC6rxCd2TkGIxhVlBFZesp+E9GjAmf65
	 6SQqqmzLczSKedWIIMdoON5Ws950Wgi83/Cm4EMKV7AVnuRv5sbmK4vt4fdN20/w78w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JgDrOAeE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B66F606A31A
	for <linux-cifs@vger.kernel.org>; Sat, 26 Dec 2026 22:36:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JgDrOAeE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D6AB51F000D9;
	Sat, 26 Dec 2026 22:36:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798324599;
	bh=aTrPMxYOzmFUlPp1lank3OGGnd1uW5Y4eaXmCh7QpP0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JgDrOAeEr6Kd/q6H5rWJwdvzwH2D9Xq/JmUpPBTMpFVi+rQRb4y38GHvC8eIX1yY+
	 +8vjXt+eneE4WBMrqZYGsRaQPpP5U+RWuBFKi1N6oAWTEhTXR8KiWFN97A4Bcg4sdd
	 Pf4AskHl98iVucrkECGzyUTxSs0r8GljgGcZuAnQcVj3kqpJ7ai2hA7XPG/Z74aW6r
	 ie+r+ByxhkaC6V1mmqpCtoGLG8DXep0co42qWPlgnPIzjZZhy6SJOAnfu7WGfrK+Vo
	 prJTrxItV2ntL/CJBoUJ8i0K+DuM+pNSypnsF9KHRRDD1/LmPGlnvwriDmGAJOQsCJ
	 s0jGFXdLl+4Dg==
Message-ID: <sashiko-outbox-289285@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] cifs: fix out-of-bounds read in
 parse_reparse_native_symlink()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kaho Jiang" <kj2864@nyu.edu>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261226222743.150682-1-kj2864@nyu.edu>
References: <20261226222743.150682-1-kj2864@nyu.edu>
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
Date: Sat, 26 Dec 2026 22:36:38 +0000

> A malicious or compromised SMB2/3 server can reply to
> FSCTL_GET_REPARSE_POINT with ReparseTag =3D IO_REPARSE_TAG_SYMLINK,
> ReparseDataLength =3D 0 and OutputCount =3D 8. reparse_buf_ptr() only
> guarantees sizeof(struct reparse_data_buffer) (=3D 8) bytes and
> rdlen + 8 bytes, so such a reply passes every check while leaving
> exactly 8 readable bytes, and parse_reparse_native_symlink() then reads
> sym->SubstituteNameOffset and sym->SubstituteNameLength (bytes 8..11)
> before checking that the buffer is long enough, reading 4 bytes past the
> validated region.
>=20
> BUG: KASAN: slab-out-of-bounds in parse_reparse_point (fs/smb/client/repa=
rse.c:1024 fs/smb/client/reparse.c:1112)
> Call Trace:
>  <TASK>
>  print_report (mm/kasan/report.c:378 mm/kasan/report.c:482)
>  __pfx__raw_spin_lock_irqsave (kernel/locking/spinlock.c:304)
> [ ... ]
> Fixes: 5de254dca87ab ("cifs: fix crash querying symlinks stored as repars=
e-points")
> Cc: stable@vger.kernel.org
> Reported-by: co+4157b6e126521082@bugs.sh
> Assisted-by: LLM
> Signed-off-by: Kaho Jiang <kj2864@nyu.edu>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226222743.1506=
82-1-kj2864@nyu.edu?part=3D1
