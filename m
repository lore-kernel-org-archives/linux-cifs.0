Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796807840;
	b=RqQkezMk2LB3+e0nqckIn+Aw6GJTLHoLu/BG8Ffwm/DwN+EmN5Dbm8n8gtHz3zyXOl82
	 T2dnHb/GL7O3oJKEYpUNx/2tZyXkm9+E8n1Ifx34Anc2VOr4WF0kI2S5LoDLPxoknl4nx
	 pP5+jiqFr09fJqcexrMykD7UHWKe/a5xXAgc75yoraq/0K5EvT6ZFeTclXyi7ssqH2TfP
	 rJizgg+P4c/2c01+cXdf9FdYqBvIsiE6yVKeOsM+GEF0uX6W+7mFRr59HvH0LHHk/h6rC
	 6vhJA/xJTAMXXZkHg6dRJp6sTFq/pjeG3xxPfGJQIzuFA68AwqNh7xcWOo5ZfrjBmxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796807840;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=FC7hhg36KHe7BUoC1DHwSBokRPL5jM8tEoFqkUy2qzw=;
	b=tEFOU53mLmYPOGq5aq9kRlir2WEl7gmiTOWSzdHbrrwA9ViLnG+FTat20pgXog3GoJ7/
	 DRwZBAsbcl1SZKDnVFRMU+J3VS4ZKZnFQK81h6KXH4gT5IdMkUZXf2XtcvLHCjTyrpX6o
	 iWEDX510YhlYV0FijW2/tvr6nPN0dNTeOLf8PCRdUHcSk+mf8IvQRqNC04+alCAE02k4N
	 wT4aPl1+cnLM/9wMXu9EAn5Jga35hVnrXm1lwG93Ih7wpBemlcXCFx3388H2zNExA5UN5
	 Eq4hYzcgF1uIW7T+Ki0jc3aaJvFF/QVEJMP2ijHSARRiHJu2wSPQyuMsL+2gzN9xutw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nFgsQJgD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75348606A31D
	for <linux-cifs@vger.kernel.org>; Wed,  9 Dec 2026 09:17:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nFgsQJgD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 403631F0092B;
	Wed,  9 Dec 2026 09:17:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796807840;
	bh=FC7hhg36KHe7BUoC1DHwSBokRPL5jM8tEoFqkUy2qzw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nFgsQJgDFfvK1WLxV8FKenkJixMU8I+bZWUoASF6N/ntR+OPU+zv3KjGIb7Q1uzDr
	 YnqWFMU1+PUm7+T/mLlCUXKdpEZ10ZPnKxaZoKtkqFcrgxl9duFURyi1in6SWRrFzj
	 TCKjqUyf9tVlSJltxUIrXjlf//Ga/ywl1CGw0SBgKJdPdnWK9+/Qo73toRL/TghIkL
	 G87y7g0syZ/TyaIZHQtMQJ1CulwYCQRuRCGQUxfmFmpqvfryVbgPFa6YlNyFICWuIp
	 c2ZLwOtH2/xnXlSS4DJE9jHh4jBBYLPm/zWrV0nJ8LrY439S+d+DinqpdXN4Wmvo0Z
	 pwG8sUmfdE5vg==
Message-ID: <sashiko-outbox-258369@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] ksmbd: fix deadlock between startup_lock and
 ipc_timer_work
Reply-To: sashiko-reviews@lists.linux.dev
To: "Bin Luo" <luob87709@gmail.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261209084812.364-1-luob87709@gmail.com>
References: <20261209084812.364-1-luob87709@gmail.com>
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
Date: Wed, 09 Dec 2026 09:17:19 +0000

> From: Bin Luo <luob87709@gmail.com>
>=20
> ksmbd_ipc_soft_reset() acquires startup_lock and then calls
> cancel_delayed_work_sync(&ipc_timer_work) while holding it. However,
> ipc_timer_heartbeat() calls __ipc_heartbeat(), which acquires
> startup_lock when a heartbeat request fails. This creates an AB-BA
> deadlock between startup_lock and ipc_timer_work:
>=20
>   CPU0                                CPU1
>   ----                                ----
>   ksmbd_ipc_soft_reset()              ipc_timer_heartbeat()
>     mutex_lock(&startup_lock)           __ipc_heartbeat()
>                                           mutex_lock(&startup_lock)
>     cancel_delayed_work_sync(&ipc_timer_work)
>=20
> [ ... ]
> a spurious timeout error or queue a stale SERVER_CTRL_TYPE_RESET work
> item.
>=20
> Fixes: 0626e6641f6b ("cifsd: add server handler for central processing an=
d tranport layers")
> Signed-off-by: Bin Luo <luob87709@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209084812.364-=
1-luob87709@gmail.com?part=3D1
