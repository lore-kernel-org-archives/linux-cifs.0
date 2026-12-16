Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797424889;
	b=PMcKKjcJDnN8TAFerEKZOasUpz0ycW05xnraVVZ5v7GOsKdmleiZS9/Wi65sKqymr09P
	 /mfqr8J+mzRpJJ39aYsem5+Ji4IhGem57KLmkQJxWC907wEfdv2BKKbt65p4A80LAfN01
	 RAZ0HS4baoOgf+iKv3VvTxRlgwNthV2Fce+TxHb6I866ivvrAi8OqH5EEWblNpshXCvQY
	 CUCzNoppZ3m5RbXkG3D6FfJx+HkglKZsCM8Ifw1jXmDuGGt8HIlBRT1C0EswkLkqsfFan
	 TZUg7nz+6HRhpKM3TFmLayNfoB1EgpDNdIBVwnum5rHG719Q5au7wY03HuBdWa0j5wg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797424889;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=tQ6gU9eUovOW7RDiQi7tgzftbjg6qeCT9DitVNEQAQk=;
	b=FzPW2117ViRIm1SFqoP7t8ev3qWGyKqK8qKAn5SnK0brvn5Cnln0fWlbV9jTAs0vS1bA
	 3UvUzlr9ymWkj63pbqULgrSxnR/xxVbjH+maiHyULcqkw5hpCENrWwGrK54SYyTzwqDKZ
	 p0yAzvCpOs7hk7HgjHuDzpc7HvX6h9cK2RtiIKSM41HjUbk9aaPqP08bmKlLsnNvsSds9
	 7yKQqEPASdtJ1O4PC7KnTYCmtciko7JDaXrp7RSByaSp9DAArW5303A5zS550WBRZ5fHC
	 izyK97IkM/MvG8SYDk+WrsCxivnLPQHaNIEK/XWKlAEtbw3ufiuQ03f7lR7G8Bf+Hvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jOWKRnEH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7DD9606A320
	for <linux-cifs@vger.kernel.org>; Wed, 16 Dec 2026 12:41:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jOWKRnEH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 719D71F00936;
	Wed, 16 Dec 2026 12:41:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797424889;
	bh=tQ6gU9eUovOW7RDiQi7tgzftbjg6qeCT9DitVNEQAQk=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=jOWKRnEH+JSioWkzI9uiiiSS2J+OVqYlJGsaI+T9ewef9nHUYzu9pIWoVm2icafgI
	 nyOCvThlaC0Yqv1XO8C9eHw8c+2iAddG5tqjnE+1IS69NtKPcFs1ZDblxQrSR4NcRh
	 QeYwe6DaOYISDLzP75+srhyjYB4gbrzegmesoD6V5smkZY0XxBK4cwRzrszU9K3Rsd
	 JhNIJpIVZqJANiOT//0Gxsde2XoicLXTckqbGLmzszXuCgpsTCqO523GRxZJIRYdl7
	 XRghmOtd/ibJi/aA/sR8B7KJxjcgd4uBtU7iWtIvQDnUSQ48erR75igQsMtC6Lr857
	 2+zy7DaFHD7Pw==
Message-ID: <sashiko-outbox-273026@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RESEND v5 1/2] ksmbd: use file credentials for writes
 and copy operations
Reply-To: sashiko-reviews@lists.linux.dev
To: "Namjae Jeon" <linkinjeon@kernel.org>, linux-cifs@vger.kernel.org
In-Reply-To: <20261216122838.12021-1-linkinjeon@kernel.org>
References: <20261216122838.12021-1-linkinjeon@kernel.org>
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
Date: Wed, 16 Dec 2026 12:41:29 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ksmbd: missing Fixes trailer on quota/credential bug-fix commit
--

commit c736b6b9dd7bc211c849bce79661d48b93dd519f
Author: Namjae Jeon <linkinjeon@kernel.org>

> ksmbd: use file credentials for writes and copy operations
>
> ksmbd workers can retain CAP_SYS_RESOURCE while allocating blocks for
> a non-root user. The quota code checks this capability when deciding
> whether to allow an allocation over the user's limit.
>
> Drop CAP_SYS_RESOURCE for non-root filesystem credentials. Use the
> open file's credentials for writes and write-through syncs, and the
> destination file's credentials for COPYCHUNK and duplicate extents,
> including the copy fallback.
>
> Propagate EDQUOT from truncation and report STATUS_QUOTA_EXCEEDED
> for create, write, set-info and copy operations. These changes also
> apply when ksmbd.mountd has no quota support.
>
> Tested-by: Michail Andreas Michalopoulos <mike.michalo@gmail.com>
> Signed-off-by: Namjae Jeon <linkinjeon@kernel.org>

[Severity: Low]
This looks like a bug fix for non-root credential and quota enforcement.
Should this include Fixes: trailers?

  Fixes: e2f34481b24d ("cifsd: add server-side procedures for SMB3")
  Fixes: f44158485826 ("cifsd: add file operations")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216122838.1202=
1-1-linkinjeon@kernel.org?part=3D1
