Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798149134;
	b=DVWQ0I2zuoGauNbqbktIxylA27rZIfUaEfjdKpg21T0oAuR2G9ST3b0S/2BL6PwHqKTS
	 nkvYRkNENggIXWwt7JdBSWOHWsTFA24XenHuu/eqib8Qf7U/YZ0OC6YpzySgv6fKoXKNk
	 mqA340Qj9+s35+DmUpNpT7AMhzpA2VetesvWUiTC08zixgT4caLlxAdIDyUJUAbg7rUPB
	 lmuZLb31KM20yWSYDosNoSHKUIxKOLEvX6oe6Jii/xBhfotykGzyhG+XSt1JiCXQPDt5v
	 f5lDC19GXLRKWdQCSTvleXv8y8eM5E33XYmqG24s16lZIScDGk36zpjBl1VJ/5mYTTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798149134;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=8ZRmyz7I+LYH+DLhUcjcHnOOEzddP8ChEtMcUqMZeko=;
	b=x6uVBW0QrJ7kwhj2dRSIcEBReb5m1bLqykrE3y6q85BNO1oqj1JlhqpvCNincqmGUDKO
	 zVI8vkDiQHGvqcHv3FzVt7nDL1Ogmz07Im+IxFgk+yyH9SQJ5V7LjmZdzECk4Chkr0gtZ
	 Hw/Q+79f1f6Zk/a0TZHuUv5Vw7M6R0mp43kwhNIKs8IZcgfM/mr3rglr50w56unJPpNbY
	 AkpFLG5ThxpAQMiiOsOBF3oIrP2vPx2pxGr7Dw3MXHdaJwCCtvitauf6zUOsCtlLDJ+R7
	 tEEOEMLx1LAkJ1xtHtUZ678sIm5aYM8FUDVAC8QAhd31ur9X1ZcXR7oWQdACp5TZMYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MZA4WR9Z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E032606A31A
	for <linux-cifs@vger.kernel.org>; Thu, 24 Dec 2026 21:52:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MZA4WR9Z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E75351F000DA;
	Thu, 24 Dec 2026 21:52:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798149134;
	bh=8ZRmyz7I+LYH+DLhUcjcHnOOEzddP8ChEtMcUqMZeko=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MZA4WR9Z6JwZZQvnfOHyZQWMfHU8E2FHT5RaqNpZb9oYtGgYrKhXv2el3u2N7XX8t
	 KqJTHOM4hdHrddTcF+01v0TJmRRMkaZQIVA1PnNCLys5Y6hqvMEaYjqBZYyBk2DJTW
	 pETd7TNRGConDVfXoIAJXnJkw8YY3k89OanrEpnJymL2P0ygUThLn1RxJsAASJ5BUH
	 ut22v2p4cIDPuCXvgysi0GocUAb7yHrA36NnTUN+oLp4HM72P9Ty6QDK//BS75yh4i
	 Igz2Dm1u6Y068kTXsR5jeNdkNc8nO5bsY3Q7YLhpy40mp2BhFXk6leV/zagm8OLcNJ
	 JqUMi2tau8Kkw==
Message-ID: <sashiko-outbox-287705@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ksmbd: clear the cancel callback under request_lock
Reply-To: sashiko-reviews@lists.linux.dev
To: "Michail Andreas Michalopoulos" <mike.michalo@gmail.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261224212337.66978-1-mike.michalo@gmail.com>
References: <20261224212337.66978-1-mike.michalo@gmail.com>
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
Date: Thu, 24 Dec 2026 21:52:13 +0000

> release_async_work() unlinks the work from conn->async_requests under
> request_lock, but then clears cancel_fn and frees cancel_argv after
> dropping the lock. A blocked lock is still on conn->requests at that poin=
t,
> and stays there until the request is finished.
>=20
> An SMB2_CANCEL without SMB2_FLAGS_ASYNC_COMMAND looks the request up by
> MessageId on conn->requests. smb2_cancel() holds request_lock while it
> runs the callback, but nothing stops release_async_work() from freeing
> cancel_argv, and smb2_lock() from freeing the file_lock it points to,
> in the meantime. When a blocked lock is granted while the client
> cancels it, the callback uses freed memory:
>=20
>   BUG: KASAN: slab-use-after-free in smb2_remove_blocked_lock+0xaf/0xc0 [=
ksmbd]
>   Read of size 8 by task kworker/u17:0/41
>   Workqueue: ksmbd-io handle_ksmbd_work [ksmbd]
> [ ... ]
> overlap.
>=20
> Fixes: 3a9b557f44ea ("ksmbd: delete asynchronous work from list")
> Cc: stable@vger.kernel.org
> Signed-off-by: Michail Andreas Michalopoulos <mike.michalo@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224212337.6697=
8-1-mike.michalo@gmail.com?part=3D1
