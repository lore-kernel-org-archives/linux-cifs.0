Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798039540;
	b=lLVOJmA1YFvG4MZLdIKY/kghYtM4Vhm7/VJJU+bI9eNJs8wU4mm3FFbnv7y9Z9Db1hry
	 hT+467dtmbtZ+jj5RZpIKjB4h07kBGAb5LU9D3pfAJPYwD0AcjgX894uk2TKFl1zo99XX
	 ioxv5CreztWYadFRgVaFDlyq5Ahe5a5+V5iamdztb79+CWzqXdhMP0nwaY1HJscmWd0JQ
	 9X7PSEl4slBUD/rrv+tOqABz+nGUtkobnCXao2Jq50N6DoAwm39VfzgA/1pqKEQS1sx0o
	 PRJwQermZtHqKtsy33tzbqOk0wKDyiqku8v1+RLlHN+VXHD/diKR/4PNeTHX+Awl68Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798039540;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=0wRYrZy0uZ5HrvOpO8zBodUS4wUxCo0b3gjU8YLHIgI=;
	b=WU6LTc4i57O40k66lGESVRHN2ONmWi6ELteWgr/NZ1LF0sSvNTXfUUSSiMbQftp7Aubb
	 xHjjCgGmJpmG+rO+GQ4OZCghXDtIg+IZ2FQXTqyvNVHaWjzYKZBLAHlpnS7NOd5hzUtxA
	 D8A0p8Ie1XyWQURFaCx03Z8ymM9fHUnrqznaxZHzml4yNE7Do4vse8OBH4QSLLupTMZv3
	 f7k/ZJrhZaTMgLPKuDAKc0muT0gnAnkxKFu6vX04tSYcr5/NHfr094Vf3agaEwZcUOLxO
	 rrzlldVdaC8kblpOkw6TyEQm5dUEVunAEzHSyMskcVQW0WPRvwJ8BntCEaDKM1AFyMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nh2Sr5Nz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41716606A339
	for <linux-cifs@vger.kernel.org>; Wed, 23 Dec 2026 15:25:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nh2Sr5Nz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D376C1F000DB;
	Wed, 23 Dec 2026 15:25:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798039539;
	bh=0wRYrZy0uZ5HrvOpO8zBodUS4wUxCo0b3gjU8YLHIgI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Nh2Sr5NzUcQ5b+DwoLH5OaFbGU1NVXP5Oxiu7AZDsoOTytv/pOSUKwujinNcSJnJo
	 smzUnxJOApI9LPnR/Hz8thgveGPVuPo/9PDBVZnZJZtyE5M8C8ah3dngw/VoCY6LHk
	 3thlw2knm1myhOb73++ReBV+OtshNGVg+Cxy5cY7QuH6CHJCqSaR4AAOMFyP1EzI0M
	 8Y10KOr2Sk8+48Sl0bqO/SndNOI9Guw5M94CrjnACVwWY91w9b4y6eDl2bGL1keVTz
	 e9ymN8Ha1EktM8gHq9Z6LG4Tl5frCVK6pPtK2qB2NgWB4SYpzZ5yvMrYnFAsDnxXBx
	 OwgmWMwOn/mpw==
Message-ID: <sashiko-outbox-286340@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 1/2] ksmbd: count group ACEs in DACL order for
 MAXIMUM_ALLOWED
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hasan Flayyih Abdullah" <fleyah33x@gmail.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261223150423.1323-1-fleyah33x@gmail.com>
References: <20261223150423.1323-1-fleyah33x@gmail.com>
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
Date: Wed, 23 Dec 2026 15:25:39 +0000

Sashiko has finished reviewing this 2-patch series:

- Patch 2: no issues found.
- Patch 1 ("ksmbd: count group ACEs in DACL order for MAXIMUM_AL..."): 2
  potential issues (1 Medium, 1 Low)

A detailed review has been sent as a separate reply to patch 1.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223150423.1323=
-1-fleyah33x@gmail.com
