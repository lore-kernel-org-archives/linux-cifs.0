Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797656838;
	b=YcoO3Wxuh3Iuw5YAsfUcB0poGys/ijmLbtFAQ3sFuO2HD5p12nI44NhPBotAtCtiY92z
	 JZycdB0OoZ+RLrql/ozdEfYYvu99BZAv6kK0muIJrf8JjGywc4UicNLIYNWYLIP2Eq00i
	 7AWR/ugWqG3XoDZ+fBxfAfkGu3jUTNGlgoU6pZIU6B4H7iitSIbOGrGszu1kjD0XriyLO
	 Pnhrek52JN0MZkwaov5TqhLjF2P7uNRmigll7oOfE+eVPSS7cpuGt98nU7cGmxpBRAP0z
	 Qko2aEY3gZk5PCyErYLj7ZP9nmMOPElm+m9dlk+Jozda9u0svnBZTmB5Bm9piu2A7Pw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797656838;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=v3WFwJT9BcnYdsPkjRespaMED6ScGP8DcY/adspe3s0=;
	b=msC+hcuSGSuDP/8SFv5kehmiDEotHmrfHhUQRdRXDlcds7R7IcIDC/xs28ZivS0yis2N
	 J8gwxq2+WKO2J8tgOGkRlwICPwAwEbynSvGx9ERNI9EMbMpK0cG4tAVhuKvGTrhkDrWPD
	 xaFzioCyjsFiRNDhHTvESQaxbny7iHlLetIzlmbE87KumzJSE1bGtr8lNBpA+iAgBTYVT
	 2j7U7+SMkaroxjkxwZS4FsCJnjDDRWS+uG1w6j7CXRAx9iB5CFVpp9vgVUeuwWDxYCXKo
	 SAnj6N2v3zFRkQhfjpEmnfX3+Vk5aV7TOZ+sI+QMWPRpncUa/ZHZ/maNrNv94uTJRag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZPtW0bJV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54678606A32D
	for <linux-cifs@vger.kernel.org>; Sat, 19 Dec 2026 05:07:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZPtW0bJV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C7D381F000D9;
	Sat, 19 Dec 2026 05:07:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797656837;
	bh=v3WFwJT9BcnYdsPkjRespaMED6ScGP8DcY/adspe3s0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZPtW0bJVeKbjh0e7mVJmE1L5Mh2XTF+OGVpOVYoSxap7Q6LZHHiAZ33gnhiVymZOm
	 ykV0PkdWDdB5VEYEh4nRT5GwDpyaIM555syeYexS/W4y83g4HlSd5BGOtoCe1JdUE0
	 v5NWHovRyIScRAIJhu37zYVFfYTxSkE1TYlwP2QthSs8fnz/f8eSTRwGrHTDAO+I2v
	 sQcoeP4Nj6AiHTmTP3FSv3UPquq16pNYzo3MkgRygrNihzEXVcm0kTNa9uXS1RUOUj
	 wfNyH0OkLdKg6kB6JEJoZ8FEZwcZIEGiR+isP5kAbntCILwuND69CKn2jR0RbBPVXH
	 xSD1fpMw0tT9Q==
Message-ID: <sashiko-outbox-279030@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ksmbd: Avoid a false FORTIFY_SOURCE panic with Clang 23
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kees Cook" <kees@kernel.org>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261219032539.306554-1-kees@kernel.org>
References: <20261219032539.306554-1-kees@kernel.org>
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
Date: Sat, 19 Dec 2026 05:07:17 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] ksmbd: missing Signed-off-by trailer in commit message
--

commit 4bdc0f4f55c184c7e40d879688a8bf1fba900b48
Author: Kees Cook <kees@kernel.org>

> ksmbd: Avoid a false FORTIFY_SOURCE panic with Clang 23
>
> struct sd_parsed has several members of type struct sd_in, whose pointer
> has __counted_by_ptr(len). For such a pointer in a struct variable,
> Clang 23 takes the counter from the first member of that type. So in
> ksmbd_sd_decode(), it checks the read from parsed.sacl.p against
> parsed.owner.len, and three of the ksmbd_secdesc KUnit tests die with
> CONFIG_FORTIFY_SOURCE:
>
>   memcpy: detected buffer overflow: 48 byte read of buffer size 28
>
> The code is correct, and Clang 22 doesn't have this bug. Access the
> member through a pointer, for which Clang 23 uses the right counter.
>
> Tested on x86_64 with Clang 23.1.7: all of ksmbd's KUnit tests now pass.
>
> Found and fixed with an LLM's help, while testing a fix for Clang.
>
> Fixes: 217d4249c651 ("ksmbd: add a security descriptor decoder and encode=
r")

[Severity: High]
This commit is missing a Signed-off-by trailer, which is required for all
kernel patches under Documentation/process/submitting-patches.rst.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219032539.3065=
54-1-kees@kernel.org?part=3D1
