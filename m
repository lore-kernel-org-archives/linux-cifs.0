Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797881031;
	b=4PFjWVfrUiwMedMFseGGZ73RV9uftfAbt6WvcvwyiRMJUYz+ahx02+J5tNTDL908Z+ou
	 +y+dTaa8IAIye5E58N0RdO72uwyKYdO2zJPH0M1vjJI/DSAAQUA9XJrfu1gn9y3BMMur8
	 7uRHPbog3vBx2AgPbZPPE4KlOMKMJE6C0Lp0nwFKKfH1NN3ECPRmhZxTP22zqB2Gwgzbr
	 +eKFsGYeyz7CMHjvB+NNMR9+k9VaGsTTA3TulRqwJta0i9Q9wr9ADZrX/qRA3IYepatLk
	 jl6HqMKFfZEwxbQh0dCApnSPczaUGtlkAmGiCksM3rkF71Bad3qX43ASlWSOTmC5rXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797881031;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=DgBX9y7GgPawhLMfWqVAinDXF6Gdd9aLFhz2BA9CBCM=;
	b=WeJJBgzDMOEUztQlBpO/Mf9nIsD56g8uT4biuX/vbr1znysKMjX7G3UD0KZDmKe0DYfn
	 o5Lo725qpM1HUloRdvW3DVEb27xKEgcf4yEh+xcb6gMpDNvODMo0XB8X/Zmf3hBJTz9Ih
	 JPUQN2dbzOljshcTNb3Za84uJphFQUQLez715mEx6KQ1+eGpxsA0iOEUS+n4s/NqsSHek
	 IfLaPgxInG6yh1an3Sq3gBweJbtfE5QWZbboqmQyhrtKbChbGsCokCAl+rhrULmRydYPq
	 oJl2k3sNsj78UklYK+R6NcsXbj8OlziSqSgO+ZpZtL3PZhvScArWWuDfosf5LEOEnnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H1MKY2zj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6824F606A334
	for <linux-cifs@vger.kernel.org>; Mon, 21 Dec 2026 19:23:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H1MKY2zj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 107391F000DA;
	Mon, 21 Dec 2026 19:23:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797881031;
	bh=DgBX9y7GgPawhLMfWqVAinDXF6Gdd9aLFhz2BA9CBCM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=H1MKY2zjFvfr+yeA4zldyZqIaALUZcNH8jl1bGjWqQFSQ7icCu67/L+JumbBZ8pBC
	 Lu6UN3NP8f7otpndByS11aOhxW/bf0wiuSrE6dqngYLI738AlB9VQfAeqtXr7EBZFp
	 1WW/ogrgCU/nBEVEAeJuITDRwzXWvNhbHWELowxWe/+U5fZPUi1FNuO7lL3U9eHt6T
	 lZo4YyqELyZQT+oe/ibl7BbSaXQKpGmjKDE9gOGGMzb2dWwlpNhX75gMUYYzuEtRsq
	 QhRccOQNUDfyoT3mLgs8NRgiFYJ8tEszuE4xTW1iCsayTZFZrQljuvE2NIxQ8+vrAp
	 5M9x+lvWBKCRQ==
Message-ID: <sashiko-outbox-282839@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH AUTOSEL 7.3-6.18] ksmbd: use requested mode in POSIX
 creates
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sasha Levin" <sashal@kernel.org>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261221171316.1184659-840-sashal@kernel.org>
References: <20261221171316.1184659-1-sashal@kernel.org>
 <20261221171316.1184659-840-sashal@kernel.org>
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
Date: Mon, 21 Dec 2026 19:23:50 +0000

> From: Namjae Jeon <linkinjeon@kernel.org>
>=20
> [ Upstream commit 2cddef9fab171a76ab14dce7a05e95a9735213d6 ]
>=20
> The share mode helpers treat a requested POSIX mode of zero as an
> unspecified mode, replacing it with the share's default permissions.
>=20
> Use the requested mode, including zero, before applying the share masks
> and forced modes. Pass an explicit default-mode sentinel for non-POSIX
> creates to keep their existing mode selection.
>=20
> Signed-off-by: Namjae Jeon <linkinjeon@kernel.org>
> Signed-off-by: Sasha Levin <sashal@kernel.org>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221171316.1184=
659-840-sashal@kernel.org?part=3D1
