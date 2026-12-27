Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798370618;
	b=EiJZc7vZNfDVgWpWEJ0/K6EOOCMhry9KaXUtrtlx8nGdDjUkKkOOiXOuLN8rjMhq0N4X
	 N9d8yyP8Gqd+QcNViu7kuwJl2CfgYkbStPUb7fwApCFe6N1UOPYy0zRp7KcHuQyzBPMFI
	 9MmrA3kdOTUJLsD5XTNnP28YFS7R+bqH7HrSMyqw4LO6G2iz7Z41lR1sQXArskDsJqX/6
	 sgKr2R1ZA1i3ZOWDfskteX3FkkPE2SKV1palgdBv2Vv9nxLomgXln1bQa9fnzcZJptGkt
	 ohftEymsBKNw4/E4aRfp4bOXftypGjoT/98UbQbD5PwcgBN0lFJlWutvPaQwQZ20b1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798370618;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=oU1iOwZB2SkLe6v99f3vyOv7TqnsUrUvxkHMUy5BXos=;
	b=v4eRCZf8CqhtdN3bkW3LgC/EqQjcU1HHnvv0+hxr8Z+od7K/fRLHLN1fOCU/eC5BYj54
	 FQKJrF24Kn3UXctdvx9U37d5CXulFFLBL8PRmnk+MNVCgGAUqb+oC9/5+Q+6z9hgx5lzR
	 8oEnkbBklZCJoOvCRERRY7zDQUaGQq9EDelF3SRn5uWF5xIWqAEQqOOVcO0/hxJTH5y1j
	 5oDjZhCTjpk8OS3zX4RSuBSTvJ1sk3iUhpib5mdSUZt/YA4nIRSGwZ6T0rur5+QPJmc8Y
	 kJ7RRcca8qBiRmpfxpd/zVQY1biQNgIOncWxXe7HW7k2qTrTc/bwoZNaNcpvMO5hqDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IXX+9C9B;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1087606A31A
	for <linux-cifs@vger.kernel.org>; Sun, 27 Dec 2026 11:23:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IXX+9C9B
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 604B11F000DA;
	Sun, 27 Dec 2026 11:23:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798370617;
	bh=oU1iOwZB2SkLe6v99f3vyOv7TqnsUrUvxkHMUy5BXos=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=IXX+9C9Ba/gJV3+5buTgrtRKPe2v1XdtlujMn3feaSGMFX8Mz13nx9zvGcS32tTa9
	 HuscIxa7vsz/96xggso2rMPhkY6VD/XCjxWjKzxbhoQ/xa58aAbdo4j7wiwr4h8HbM
	 d2eqYIPNJYA8jQ6qlyiDWvuVq9cM8NIc08ZQmnQQ6jM2Uc2JE1IqVHhyD0SGjVa/Xs
	 SuAV7h2OTvhI0apPFk5T2DhpWBMH9kIbkzuOdrLvCv5t/CTgchaQ12sV1a4E89rIjc
	 oWAhufHV7J4cJARntuddAT1oYqOr2yv4js9IbLdFLBKrNyuPUqgKR6Pc32fHB5eHaq
	 GMdoi8C+zV9iA==
Message-ID: <sashiko-outbox-289548@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] ksmbd: clear the cancel callback under request_lock
Reply-To: sashiko-reviews@lists.linux.dev
To: "Michail Andreas Michalopoulos" <mike.michalo@gmail.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261227111009.78925-1-mike.michalo@gmail.com>
References: <20261227111009.78925-1-mike.michalo@gmail.com>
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
Date: Sun, 27 Dec 2026 11:23:36 +0000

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
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227111009.7892=
5-1-mike.michalo@gmail.com?part=3D1
