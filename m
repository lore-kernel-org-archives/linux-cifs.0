Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874368;
	b=T86/RxP88GsUlCVjmKP2JXfSfiTXAkeM8qDqZo8K/6ocYFjk4kKIutJvUIrMD+feAA8h
	 U+euCH9y8dQnAp5f0PC6Rttt3c9OWhiZ5lVkYV3TwZ3o8kxJNmtKoMeYQRjLazWE0lzYQ
	 xnNGPvkMAT5xMZjlfuzUbKWHI/E4V9oBy1y+P21Su+cHNAI+Hv8msP4Fjs1XEa3OeYpZR
	 D7hXE9R2TB8HXI3X9t7Y7qFgGW5/SbhSpkINO1cIoWMgY1atDgKpwJmo66uWQSYh+0Mos
	 VX28WKjAuEyjFOxBEQnEyDHx91C/RkF1QHC1KfQkFVECqKyx16VCJflAslFecQ5YG1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874368;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=GPEgDpxXhaJnZxCHAtcHma3c+2Fa9T61Wx8yKpKIbM0=;
	b=Tpyc0raGAOOkVdWlTrk/lKXY7f/+UULQ+NHEUh8fHpGwMQC7oevGGU+D22UGpxA6pmpY
	 SjiuBhaL7Jy2RNqucyzDLa5IYTxaL53pgSkR6jaxyz2Na771GpX1KahQPloU+zEsgdQyo
	 H/dN5jUjsSPjfdKcXHKmN+IV53COP1E8KPJ2PKluR7Uk23WtPG15vnPcaRabcLkN8mKaU
	 hTmIxf7s98v0NE4/DAaJs6DwMkaSc9mV7Tgjvpmn2xjihl/O1zbc29k8OJgrTbOHrKoZ9
	 ESAAIwUl4qTF3SRKokE9vuSxIiAerI4z7MCyuen9IsJABXQ9SjLXq61H4CnhfN9dYSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j8kkkL9l;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90E15607BAB8
	for <linux-cifs@vger.kernel.org>; Mon, 21 Dec 2026 17:32:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j8kkkL9l
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 269441F000DC;
	Mon, 21 Dec 2026 17:32:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874368;
	bh=GPEgDpxXhaJnZxCHAtcHma3c+2Fa9T61Wx8yKpKIbM0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=j8kkkL9l/+HZV/jo4902L5V16Fccblu3B/GO9MVw7WHhV3S88U27UFLdWI79ooKMu
	 Uzk9M2c5dz80x41og0+E4ypCHwwHDNoHEn+NBRVWeVC62/6mXT902nYt3f2A16mSd/
	 mKwcGO8VRgUKOnHl6AlTd8dt48acmqhicfd8jJkRClg79AwTzUfdM6AJ1UcNZgRsXp
	 zit8zVGy4G6OeQM3wnPE8RFC0WPdKDQvjTzWz/LGtmwE5kpSwWoxSD65LTIKRuOA9q
	 ssI+YHdr+N/oyVmSublChcQth0Xxfw1gkNz6lObqrzd87Js5eIizM15VJc1wAMHjlU
	 Ixx9je7fAwoEA==
Message-ID: <sashiko-outbox-282099@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH AUTOSEL 7.3] ksmbd: release connection lock while
 draining old session
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sasha Levin" <sashal@kernel.org>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261221171316.1184659-16-sashal@kernel.org>
References: <20261221171316.1184659-1-sashal@kernel.org>
 <20261221171316.1184659-16-sashal@kernel.org>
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
Date: Mon, 21 Dec 2026 17:32:47 +0000

> From: Namjae Jeon <linkinjeon@kernel.org>
>=20
> [ Upstream commit a5003e47a9e68c0944c1681ba64c81dfbb8b34bc ]
>=20
> Previous-session teardown waits for requests on the old channels. Holding
> srv_mutex during that wait can block their responses and prevent the drain
> from completing.
>=20
> Record the previous session ID during authentication, finish using the
> request's authentication state, and release srv_mutex while the old
> session drains. Keep the response binding decision in the work item becau=
se
> signing and preauthentication hashing run after the drain.
>=20
> Reported-by: Pan Guihua <pan.guihua@datatom.com>
> Signed-off-by: Namjae Jeon <linkinjeon@kernel.org>
> Signed-off-by: Sasha Levin <sashal@kernel.org>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221171316.1184=
659-16-sashal@kernel.org?part=3D1
