Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797759446;
	b=a8bwOJ4HTj+S4WnCKy7c7e+6ozuekLlLk9eJ5mjuAtzDmIZ1FxvJyY6rWEmrxae+AjrT
	 pn1pJy6aX0e0vXEgipZHk8sd7dLx/7U134F7BWhrXcoSnjFNK0LGTovs9YkYR+CASKJQy
	 nmKR1bYnB/HsAMe04qjZbCJI8XUFiUrKX1EyTF0/vnbgEZLBQyQkpbCKtkfDwVvVh+f35
	 1SS2kpBvRHgtIhdK+ddEq8oibVOh64hfCZEI0JHTKSNNE6iVOK9z6QqlMmxgET8iCENt+
	 2V0qbKBnAWtUN9bweOiHJ61i4Sr8L+sJzUv3pW5e6ECoE0HxpvSHTU99CT10+Gffp8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797759446;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=jPZBXE2dmUJnhKr04ishiiQWeBnOkOo86Lweyst/ACw=;
	b=qiuxttByIjdpjmmTefW8WAOab2QJmPazAJdZGTJSBFy1vFdSyY4jJCPenXeJYyRh1nxT
	 FSaQIWULM3/oIaFB+brXqBy4L8WIy2wqM+bJoQmM3vcQcM3SCPlQvV+05weZPjmOqE+Io
	 QecqFx/MiXhXZwIsuo0IMEJmnejU5psgTB6v2vnzAJEtNO++zi0wzOhNkLd3iU3/KmgHV
	 zlIlEjMbDHpdcZqEeCvNqEI56QJy0pkW0In/jnK/QS407mySiSezGUoxSm9d1ky9Rwivg
	 8iWhYubsPo+exoK55HR3xhWezKIo1zCa/XFKiS6l3DxXce5180CiChBtOTEdRnPDnXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OUBF9Beu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69DE5606A31A
	for <linux-cifs@vger.kernel.org>; Sun, 20 Dec 2026 09:37:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OUBF9Beu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E41A51F000D9;
	Sun, 20 Dec 2026 09:37:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797759446;
	bh=jPZBXE2dmUJnhKr04ishiiQWeBnOkOo86Lweyst/ACw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OUBF9BeuqX96DrAwE9X5MvtG0My+fvUIoVm8FQQiDZ2+xWH64OTq4JUcp4ys47/NH
	 G/u03O/hTzGBVG0zILw/QMZWw3RcgwrsC/K5nAOwzCI+UXEJ0pgCWYdF1YTqXaxtPH
	 wOhKJ0LpbY2PHM5EZj5uBIwX3lKp6vGDQv2GzHkUxKActmKCXE5PvNFa2A+ZDX2AW3
	 ztkIbZX6g3hsObu+3du5CXM+HHUdAR+RPTXZMg6McHRP44518IHWQSq3CKVPw91KLC
	 bPbaGnfROyF6qbBM3e+uX5lFFqbs2bVNLsa5GHEhaJR+AAkr4xoyztv12NNmMjh8A9
	 yexr9uzAUrgEw==
Message-ID: <sashiko-outbox-280226@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ksmbd: do not overwrite a delivered ipc response
Reply-To: sashiko-reviews@lists.linux.dev
To: "Andrey Misiurov" <andrey.misyrov@gmail.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261220092856.917494-1-andrey.misyrov@gmail.com>
References: <20261220092856.917494-1-andrey.misyrov@gmail.com>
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
Date: Sun, 20 Dec 2026 09:37:25 +0000

> handle_response() sets entry->response to NULL before it checks the
> response type, and it allocates the new buffer without freeing the old
> one.
>=20
> The messages of one netlink sendmsg() are handled back to back. If the
> waiter in ipc_msg_send_request() has not taken ipc_msg_table_lock yet,
> a second message with the same handle still finds the entry:
>=20
> - a reply of the expected type replaces the first reply, which leaks;
> - a reply of another type sets the response to NULL and is ignored.
>   The first reply leaks, and the request fails: the waiter gets NULL,
>   and may sleep until IPC_WAIT_TIMEOUT first.
>=20
> ksmbd.mountd sends one reply per request, so this needs a buggy or
> misbehaving daemon with CAP_NET_ADMIN. kmemleak reports the lost reply
> [ ... ]
> one.
>=20
> Fixes: 0626e6641f6b ("cifsd: add server handler for central processing an=
d tranport layers")
> Cc: stable@vger.kernel.org
> Signed-off-by: Andrey Misiurov <andrey.misyrov@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220092856.9174=
94-1-andrey.misyrov@gmail.com?part=3D1
