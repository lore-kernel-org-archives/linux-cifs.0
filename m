Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798648474;
	b=Ln4AvHw0RzR/vqg2WtKfiqYDLMjkMkDHV1EMEb6mewt66RkZfW+HEw3O2rDK/2vwD8HK
	 JMtDW184ESXN3n4rX2tOUQWB/YgPMNnZlN+xSR73AhWHG+KadsoBKshsIyXKihKzlciel
	 2OOilxNkIjQUS2J4cakZ9r1ajt+s2Vxu1DX2x1pRA0z+GxGP1xvt1JKpXtvGIoDGuWWfi
	 t52pXRZqsIADkDJTt9p7eB/O4E+v6FTR/z882H3DzBCrOobAYAW7JAU/tdgxRlig/d2n2
	 vHp427TWUJ/jyWnfy+qbDLSPbeSFT72uqnuS6TUZrsZkdDljd8pzmOvL+0tp+aLwCKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798648474;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=gTqRWVdz7ZT37lb9s1MU0Z29YaQSa6vJPkA7i/025oQ=;
	b=wczDdAHC6LBl/+K8zaV1uuMGvZX2WPFL/4tJtFNfBQer1RFiOotvjSb2DBu+frxrENP+
	 gKQNIjHA+OAEZdu81B9CwKN787ssgnEGFwEyEDEUQuky70irEWCHtTk3eT3kjidTCXOV4
	 kbFTUHMFvJSgplL959kZrPa7f2qsDrB0DYU0kLbnMY73rbSyKIuuNyEdi+EYC4BUBRfjs
	 NPqPcRVHkHK2Ex+uJRLF65ACz9T070GVhsEwBPJ4s97HtY+l+Aiky7Aful39jQGKvXO4l
	 Hr6uSjx20kTY3+lPl44D15YT948GUWDOO+MlnIUvgFI0w0V61RNdvIxc97sx8YQbhRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y4s9JXBy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F099A606A31F
	for <linux-cifs@vger.kernel.org>; Wed, 30 Dec 2026 16:34:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y4s9JXBy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 824481F000D9;
	Wed, 30 Dec 2026 16:34:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798648473;
	bh=gTqRWVdz7ZT37lb9s1MU0Z29YaQSa6vJPkA7i/025oQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Y4s9JXByjy7VreFlA2VPt+hDjPZ+FqWREKrscV90XbF9odCWcnEJmBraNQlie5p/h
	 gmYXC2ndeTFfC1B05g9SvBu5gWv6eWa+bca6KRNzKbp+S80Yp9jYUdqOkdBAqnIJa1
	 Bsr694VetJ4Qjk7YS7rLu932EAmuqVlmheQs+CRSwJnKIHonSL4iQf3FCpjj3WQIX8
	 LgxGwpyIMYfPyxP6pW+XE45aNGLN3RDxjYG/dziFLljJJSlSMTW389PewGWJJHIpPr
	 tTebgT1AobtMPyBGTLzjvmNNzxrziomqqtPBoi39t3rPCr9/ou5CDJBhTSrMHOrF2V
	 fiDIqHqU94kIA==
Message-ID: <sashiko-outbox-293070@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ksmbd: do not open a directory with O_PATH if the
 client can write
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Bridges" <icb@fastmail.org>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261230162517.777920-1-icb@fastmail.org>
References: <20261230162517.777920-1-icb@fastmail.org>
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
Date: Wed, 30 Dec 2026 16:34:33 +0000

> smb2_create_open_flags() uses O_PATH if the client only asks for
> FILE_READ_ATTRIBUTES. For a directory, the function first removes the
> write rights from the request. A client that asks for FILE_WRITE_DATA and
> FILE_READ_ATTRIBUTES then gets an O_PATH file, too. Such a file cannot be
> synced, and SMB2_FLUSH on the directory or on one of its named streams
> fails.
>=20
> Check for this before the write rights are removed. The directory is then
> opened with O_RDONLY. That lets no one in who was refused before, because
> smb2_open() already checks for read permission in this case.
>=20
> Fixes: e2e33caa5dc2 ("ksmbd: discard write access to the directory open")
> Cc: stable@vger.kernel.org
> Signed-off-by: Ian Bridges <icb@fastmail.org>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230162517.7779=
20-1-icb@fastmail.org?part=3D1
