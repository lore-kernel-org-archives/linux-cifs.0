Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798415166;
	b=I7yrd+jjUwWkZz5oCqObPKLTqkxsgySWAREaObc8JzGAvaLpcNIcz5UQvNq6FCWgIREe
	 M7ft8JCjckmhfxRC7FOxXpS/Dpe3UTIoYuCcRV3TcVRKE6P8QOJifW6j6BmHO1rlZHVda
	 CMfw7nAyU+Hhmo/QGqWkZ5KiAm5F7BVcQM1m0/dW3oI675lAMqEdMV+Fu8fotewGa+Flr
	 y415BnaqCnnETkT8SB3f/IzvbpkWoU07XyCnLOgIx1paHTkJQqieMvummRRy3nJEamnVq
	 b9BazllNra8XfGxFj0R4DfsjcQkaE+2wt0v5dMO1xjGyfZdV5GQcDzth/NSbrncPmwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798415166;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=EwEnhwIhgBCqkKe6O19gmOkABsThRYFSbLnITq+31bk=;
	b=DMAvJgzECuRPtAUqhORbunRXuPwbFdZKLNs+Ii57+2IeONWVEkUj7ZnBG5pHxWc1mJo6
	 JHfN9FUU6BYiEz8HBn8iFt56iktsqm5Sd4qrZTRqKOT6JabZpk4R4/YBBueqLCHnbDBiM
	 yJk0QHiAzDeQUAzx0bm2mNKepm1je5iVazzlct79wwV2bH0N6mlI1QGJyLmVrI39+oXPD
	 JwB2Z1yPe7Pu8W6+dJF1RYNApR6pbFIuMkgyKH/D+lyjkICSP0r5I4Zf0jUrM8uc71plQ
	 PtyyckQGjWEhIfPQ5ex+Tw2p8YJXCwk1fsGhlFU3fff4UeqSYnmXqkzX+be9cy/+lpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="C4p9KMQ/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBBFA606A31F
	for <linux-cifs@vger.kernel.org>; Sun, 27 Dec 2026 23:46:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C4p9KMQ/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B3F2C1F000D9;
	Sun, 27 Dec 2026 23:46:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798415165;
	bh=EwEnhwIhgBCqkKe6O19gmOkABsThRYFSbLnITq+31bk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=C4p9KMQ/i0Pf6wWmwcnxHUAhnbTKuRYhfI6uo0xOoyXIpoPnrg/ALxYVFmU7N/rAi
	 xT+w49JNSXgOS+SHTB5D5L04FzMt5TusubQw6Asfvp0RLyRjkCMTOxGceEZ+3XEvDS
	 hO7zfVVzrLiUAGekHUQQ8L+idPjjVLdVz7Y0nz1EqfXW8aNddraKifPth6LZsCmvVM
	 C1cCh0wJGBuOrWAp54+iGBEbGI0PytDw6ChLqTYoU/zd3hVWOmQzWFcyYEloikceUu
	 I3TYmodSQacAiNpE33/plP/rqy7ZffLIpnYSLftd9cxPvqWMTP2NnQgSPALcUY/wOt
	 iN1XTZ5Yim3Lg==
Message-ID: <sashiko-outbox-289888@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] smb: client: do not reuse another user's handle for
 a read-only open
Reply-To: sashiko-reviews@lists.linux.dev
To: "Michail Andreas Michalopoulos" <mike.michalo@gmail.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261227233452.85810-1-mike.michalo@gmail.com>
References: <20261227233452.85810-1-mike.michalo@gmail.com>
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
Date: Sun, 27 Dec 2026 23:46:04 +0000

> cifs_open() first looks for an open handle of the inode that it can
> reuse. For a writable open it passes FIND_FSUID_ONLY, so that on a
> multiuser mount only a handle of the same user is taken. For a read-only
> open it does not, and any user's handle matches. Before the commit below,
> the lookup started from the open files of the caller's own tcon.
>=20
> On a multiuser mount the server checks access when a file is opened,
> with the credentials of the user who opens it. Reusing a handle skips
> that check. While one user has a file open, or its close is still
> deferred, another user can open it for reading and read it through the
> first user's handle, even if the server denies them access.
>=20
> Pass FIND_FSUID_ONLY for read-only opens too. __find_readable_file()
> ignores the flag on mounts that are not multiuser, so nothing changes
> there.
>=20
> Fixes: 40e75e42f49c ("smb: client: fix open handle lookup in cifs_open()")
> Cc: stable@vger.kernel.org
> Signed-off-by: Michail Andreas Michalopoulos <mike.michalo@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227233452.8581=
0-1-mike.michalo@gmail.com?part=3D1
