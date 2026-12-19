Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797702902;
	b=tM6AP0BTlnYXcm2nbePss3Gf1Z8yz13k7eJ/tm1uhfV5HGfH9mVfmN4EIiYwckXJ5yPe
	 2GQgM8vXPAqbr650Vi1JNess2cPdOdVrf6IFrTvi7qNXxrGIQ7ZdewalA+Ne/ZvYhnMtt
	 PBOXsUfyB/m+e2zPVgPE59cSGvBHp4y8I7F/se01q41R6PE+Av+McRR57RX2CeNH0l+RZ
	 KGibmjyBwT9jIvL15BlMVOx05Hz+aw3CgGjRxFmmBCPFJwCRY3YyAkHKpV+sVwqkDVz8Z
	 trMvl5wkHbltBAI0U2c96QwcQLDnMCd+LPT7OJBLL9ynBqEMko6jV0b3oZfjkzu8aEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797702902;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=IsER9AsWQ+J4vwGH93yn3wwT8QwgMcNFkjBl6TP0mow=;
	b=x04uLbIdAQhxp7DrPEoY5w/pqiLokK+YZ4KDb+pwrJ0jVsazgahPXIxee0H2+bY1weKH
	 U0qgtasPzCuJRC1Be92I9ztBdwxn9O1mPqsx1/b10kvQHsmz89OkarFB7ik15xk+KK8KC
	 05kwDBb3BA/sHfd4Im9OuQIrB5xRasVmI2P0XoVPDRT9Xa6nDzYI1+NyHlA87wlQKc8Jr
	 NCUTKOGKLC98NrRfRKk0k7//kqZ6lTGA990RKjz07+0xipMOMNemjRu58tdNNBhzMBta8
	 2sAq52Sdn09wtZyKB+QjPNhtPyuQVX8xxnVXT9uZue9bBCmi8pvonDWLJyuEJCdyQPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="R+PI3/5K";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 783A3606A32F
	for <linux-cifs@vger.kernel.org>; Sat, 19 Dec 2026 17:55:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R+PI3/5K
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E18521F000D9;
	Sat, 19 Dec 2026 17:55:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797702902;
	bh=IsER9AsWQ+J4vwGH93yn3wwT8QwgMcNFkjBl6TP0mow=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=R+PI3/5Kpwe/437a6oLxeNgnnB3A9A1MkTVMr+BLulGPj0dVAmlPvvBkMhxp02Dv7
	 Mf1HIVZ4G/EEIxttjvhuI8P/4nt0Pfy3vs0G/Lcor6bvX1Tm3ELuM5lqhNJBTVU9q9
	 ybGkVx7Pcm9ev3UWSNElO+DCSQvtMqa+wMEvQnZLwg0+TqXYdIAGTGP4np2zwVYthf
	 AeTHOikGiUWPC+IVxZsQM/lZWSCQ4186mgIjonRlasDBYxUOFmDiAeKCYHu88YHsOW
	 6V2buZOQt/QuMZE50ruj6q3FaoIWx26VBSTvQ11s2fBGNPUSKQv5A4Ed5g1E74rlBi
	 7TzYCjEtkVf3w==
Message-ID: <sashiko-outbox-279719@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH] smb/server: match literal suffixes directly in
 directory searches
Reply-To: sashiko-reviews@lists.linux.dev
To: ChenXiaoSong <chenxiaosong@chenxiaosong.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261219174946.708051-1-chenxiaosong@chenxiaosong.com>
References: <20261219174946.708051-1-chenxiaosong@chenxiaosong.com>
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
Date: Sat, 19 Dec 2026 17:55:01 +0000

> From: ChenXiaoSong <chenxiaosong@kylinos.cn>
>=20
> For patterns like "*.pdf", only the end of each file name can match.
> Compare the suffix directly to avoid scanning the whole name.
>=20
> Across 88 pairs of runs, full directory scans with "*" showed no
> repeatable slowdown.
>=20
> Key Test Steps:
>=20
>   # Server (ksmbd exports /tmp/s_test as "test")
>   # Use tmpfs or a warm ext4 directory on a RAM-backed loop device.
>   python: d =3D Path("/tmp/s_test/dir-bench")
>           d.mkdir()
>           for i in range(20000):
> [ ... ]
>   Mode        Pattern Pairs Scans Before (scans/s) After (scans/s) Gain
>   tmpfs       *.pdf   8     250   163.85           236.89          +44.58%
>   ext4        *.pdf   8     250   159.40           216.71          +35.95%
>=20
> Signed-off-by: ChenXiaoSong <chenxiaosong@kylinos.cn>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219174946.7080=
51-1-chenxiaosong@chenxiaosong.com?part=3D1
