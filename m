Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797492959;
	b=DpmGMbDjp1X19R01GaRuDpGcfnsUcZ7AyBZ8CpCX/7DYMqs7ApoVT9JZV2QEE3ujo94m
	 PQ6uKraLXHtlM0QYHkbHH1U2asGYpVODJvxoeTjUNhD6ocAqB1dYzeyEvXBto1kiRdaXq
	 suHBxsRxZh5BctP+DG1fRD8EOveAUSXqh8q9UlT/A6S+9jo5xThe3yfuHzXbtp8tVvL5D
	 eKpE91UZLuIuBLrTnhnG2iLhVWtdzEK/+XlHKCSBYDEYfr1TwGDEnq7WDVbFY9NyM061h
	 2rE8+0AWRsXTmK7EllSa9cMQQE4xm1n9LyTR/fabiNQaIUbkcvS6cMvD+bH0jBUvNSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797492959;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=dLrDBKpyYBjwiL8E1Myi/iLa66qzjgNghjMlnsWgAzE=;
	b=0pi5+OSchtqr5wh1CRc744CEMGJAB/tpAPjwcdgCKXJ19Esl8RfrmVtOlngapKUyapqU
	 f6WLpMqHIudEt2XgBrLp1J0OrC87mfnT7EENLTUppLfNblTHbvKmC9P91nhDpUzJkSJkN
	 sO5scI57bZyz0vP08tBL1ZID6M3ZuufkkXEo8SQFc7lSxTjQ2Q0NHyks+yx4i+fQfO12p
	 HrXWh61Y+W/WPq21HpUaatgQRXyLi4/5dTR/PXaZqZfnfRKOrTjR30C5FRlmR0XuXrTkV
	 AaoC6c3FiH3kr+el0a2+3sehtlkq5BTVrAjaMcu3OQzDviSPp3h17iEwSX6cue5Zjng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qx8OhLVE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53979606A32D
	for <linux-cifs@vger.kernel.org>; Thu, 17 Dec 2026 07:35:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qx8OhLVE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D17471F00936;
	Thu, 17 Dec 2026 07:35:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797492958;
	bh=dLrDBKpyYBjwiL8E1Myi/iLa66qzjgNghjMlnsWgAzE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Qx8OhLVEWD6Cfw6juYITLJhDblabUAhZRLM/DTOZX2kS1UypTCmvCnczHB6BgS9aT
	 OKrx6XvdU+7RaYHCDsHsAfS0stCJQbY+sg2UW75ry2iYqnNRt9SAgBubfQeK3/aKN1
	 XzoJEcYPn6B1zRgKcCKfsCoP7zWbSNiI7XaMMu2um4NEaH10Vu/M2r/VSf9YNWV4H5
	 Ge8hjkzUX3rwPmdTmoKCSx1s3dz/vFjPoYJETO4cdz6ZWJa/nJpyee2MfMLmFKwp05
	 OSdxkYwHeEcGPSzXg5P5+iLSveWdcO31nkeRwFeGrn6j5X+W8JxiGaZSalfR2hSbfQ
	 E0P3fJMyWN9ig==
Message-ID: <sashiko-outbox-274692@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 6.6.y] smb: client: pick channel before taking credits
 when resending direct writes
Reply-To: sashiko-reviews@lists.linux.dev
To: rajasimandalos@gmail.com
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261217072404.3874406-1-rajasimandalos@gmail.com>
References: <20261217072404.3874406-1-rajasimandalos@gmail.com>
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
Date: Thu, 17 Dec 2026 07:35:58 +0000

> From: Rajasi Mandal <rajasimandal@microsoft.com>
>=20
> [ Upstream commit de40579b903883274fe203865f29d66b168b7236 ]
>=20
> Since commit 4cdad8026186 ("cifs: set replay flag for retries of write
> command"), smb2_async_writev() picks a new channel when wdata->replay is
> set. cifs_resend_wdata() takes credits from the old channel before that
> happens, so the write goes out on a different channel than the one its
> credits came from. cifs_call_async() then fails with -EAGAIN and the
> resend loops forever. If the reconnect instances happen to match, the
> write is sent with the wrong channel's credits and the credit/in_flight
> accounting of both channels is corrupted.
>=20
> On a multichannel mount, O_DIRECT writes hang after a channel reconnect
> and the kernel logs:
>=20
>   WARNING: CPU: 0 PID: 31917 at fs/smb/client/smb2ops.c:97 smb2_add_credi=
ts
>=20
> Pick the channel in cifs_resend_wdata() before taking credits, and stop
> re-picking it in smb2_async_writev() on replay.
>=20
> Upstream fixed the same issue in the netfs write path, which 6.6.y does
> not have, so this is a stable-only adaptation of that fix.
>=20
> Fixes: 4cdad8026186 ("cifs: set replay flag for retries of write command")
> Signed-off-by: Rajasi Mandal <rajasimandal@microsoft.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217072404.3874=
406-1-rajasimandalos@gmail.com?part=3D1
