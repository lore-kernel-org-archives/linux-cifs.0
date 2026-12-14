Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797250046;
	b=M3IN3BGNh5Qiqm6jWXd16DQdprmweL3xG8zOgAkZ0PUN4PkhpI/1LmN9uojwhldxh5XW
	 Wj8RmC/Leu3Dr3EM8MIDCojKK+MxO2B/s9dloZFx3itumEycN1BMOmVKqrmARmCjDPrqW
	 vcsj88tpDkM8mgxs82W+3+4hlYkqAbjjbTxzC1/VhB7IfBCwPOAO4S0rb6lxfl85UY8o3
	 NBWN4VfyDinRn+6KnowUfOmS2HdwtawwfBjylJdUe4mdkFUTL08wpOc9zLaAmV1j7XJBD
	 isZYNasfxMArJhdpGyAN7Iv9DNdzJSyrwT/b4M4auo2WNS+E0JaPXB+TBwLILzGYBvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797250046;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Bk+aybZ3L0GHYV4AhwzzHrfkoDoKBodfoSdR+beLqNU=;
	b=pOB88eYReMLJ0GQUEInpckAtImLlAdeEZ2nDzRnfB9r8Hn7sXeQBNiaFTV4SmoC/+t04
	 CuKVDEAyqVgAZaGYC+ggLX6H/vayalO8dYAO8uEqHSiVAqVwkbsdHFhY9kEHpUg8LZjmq
	 pShkytyVD3nnl+xN2h0TfqC4ZD1kCZQLScO6Oa4BczJ1AUQ6I5YQsHtZLSaqgufJkHc3u
	 pmLekDPTIXN2Vxl3Qa13SbGRCw6mOXOVJ8iAknkcaCY8/czZ17APAhP3VQOdibbBv0yTm
	 09oIyNJ3MxQmlqxBBKCvwB8JQDeE2wl5TZi57qFPlDyu5/5Yq6FqKnibaODhqEwTJKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="JcLeTCP/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D307E606A31D
	for <linux-cifs@vger.kernel.org>; Mon, 14 Dec 2026 12:07:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JcLeTCP/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5D75E1F01563;
	Mon, 14 Dec 2026 12:07:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797250046;
	bh=Bk+aybZ3L0GHYV4AhwzzHrfkoDoKBodfoSdR+beLqNU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JcLeTCP/XKeI2Tdp6Dlf9v2GISoU0YHlEIETZ25Y0ph9XY8OWMAX89U3oEJoPsUpn
	 FuqN6jWA2AAf2Lix9Rj4aE3t8P/dh+VS9kAns7KTDEdtaessOXvDiAUw62N0iA3sKN
	 rtDqM/OqpJamtCTLLE4MYXy0DC3wgp5oCL8GBDnaW5ZsjuPWRcRTMotxdOBAsuG8wE
	 wg0UVnQxFWun+jorhnj3Sbdp4Oe43sI2UxYRdpavGgC6M3CsfnzB7D7M36BJD3lta7
	 zC7vesLxepehlFSw4WShBubr0wmISIRC0evM5OgWWoHeU/sVcvXAIonewKgQncbI1W
	 aqzKipWkZMYEw==
Message-ID: <sashiko-outbox-268511@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] smb: server: enforce max_connections for SMB Direct
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shawn Shao" <shawnq1@163.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261214115554.1001459-1-shawnq1@163.com>
References: <20261214115554.1001459-1-shawnq1@163.com>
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
Date: Mon, 14 Dec 2026 12:07:25 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] smb: server: missing Fixes trailer referencing commit
  0d0d4680db22
--

commit d8311ce7c209a8a0f8c09fe8750abacb4c00725e
Author: Shawn Shao <shawnq1@163.com>

> smb: server: enforce max_connections for SMB Direct
>
> ksmbd enforces the global max_connections limit in the TCP accept path, b=
ut
> the SMB Direct listener creates connections without reserving a slot. Thu=
s,
> independent RDMA connections can exceed the configured server limit.
>
> The option is documented as the maximum number of simultaneous server
> connections. Maintain the active count in the common connection code and
> acquire and release a slot from both transport paths, including their err=
or
> paths.
>
> Signed-off-by: Shawn Shao <shawnq1@163.com>

[Severity: Low]
This looks like a bug fix for max_connections enforcement, which was
originally added only to the TCP transport path.  Should this include:

  Fixes: 0d0d4680db22 ("ksmbd: add max connections parameter")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214115554.1001=
459-1-shawnq1@163.com?part=3D1
