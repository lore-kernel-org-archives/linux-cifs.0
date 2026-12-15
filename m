Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797360992;
	b=AbNE0jm8/WZNfPZCllikVxHxVcBvt+X2tdXO5uUK53ngZKBXVJQh/20tUbX1MEMmCK2l
	 BmbjoSogSLsr1ZZ6PmG7QcA6rmnI7zFhHsQ7UtgZ8tN0fIz9Qf4wMjBgRX0+F/VsActjV
	 RENqSAArYRcK7THw4H7iKYb+h/64k7mVC249KJxLU6ch4LBC8rRqHlf1TfdpO4wS2XRFe
	 kFEjhiuJxxS+pC2QF4f6dTIxhxUVA09j1TMast4/oxLav9xJB8txgpvrfdhUuYrIsvvx3
	 0GjHGaYl1W2A/NLn2zWppgpOQ8LbYWe8mBKztFgs9OyaLBjC+IkOBxEUH/Tf7iz/4bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797360992;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=msORS2yZG/EpMgaoans/PdlyjA4gM0vsaDHaOxCNg80=;
	b=udRaClyi7U8WyqPyI34WeNNntSkAlxVi1fe1/oZNZ2EfDn2g+ykKJmVJRK/efzgjGa/j
	 Xo/G82CEGlHiSkuP/L2vdVwp1iZ8DvPj40Ex+tVkblX173xn3+IFxFYvQMo0QiM/di5Ve
	 GrJddbZRGkPv4gUll4bwi6eSvxHxYpUT2TA1EPqHqCcIPNdvezpoA0ao49k/LAafe07yL
	 IgrsjNOuRITWDsXUg2Iyk9SgxvcqhNCDwjFDf99S8A0vVXt4gjACeliR1mndUR8rF6uBe
	 VZo5dETsLR+EEjsvcQI6PmihfBu0pVfZsrgQXJGAtVB396k+/iyopxLLEQLyfVV0EPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="jnsgW/hC";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86DFE606A31D;
	Tue, 15 Dec 2026 18:56:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jnsgW/hC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 18EAE1F00936;
	Tue, 15 Dec 2026 18:56:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797360992;
	bh=msORS2yZG/EpMgaoans/PdlyjA4gM0vsaDHaOxCNg80=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=jnsgW/hCSbuj/dqrgg/ad76pquviLboVlGBmZ764u2EtplqOvcFGyLOvuA6BaRTeX
	 X04BO67c6muS3UsSU3cWAvv9hLzM+2iPhinUxt6u+tL3JgOU6rgBBLGKr6SsNyisau
	 HI0IMySjszty7zpu6SJoFIK5DvOnj+m+yewL6nwTzG9rwM5v3dw1NIY9Dh+79xe5KZ
	 /6KFnz7Wfys3IbpDcvJYUa1P2nZy7HpYrRQIrdhwprhdzNZoY87X+Q9tkj383n6gjf
	 WukZD1S2WpizfjMcdqXCsBjjdFA1pD++9/vBlv/w3bjzpggDuqnOWq2fjKf6/LDF6a
	 UcjJlgMUgixfw==
Date: Tue, 15 Dec 2026 13:56:31 -0500
From: Sasha Levin <sashal@kernel.org>
To: sashiko-reviews@lists.linux.dev
Cc: linux-cifs@vger.kernel.org
Subject: Re: [PATCH] ksmbd: give global_ft.lock its own lockdep class
Message-ID: <ayGNXy1jnQqIxIY4@laps>
References: <20261215184623.1475736-1-sashal@kernel.org>
 <sashiko-outbox-271282@kernel.org>
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-271282@kernel.org>

On Tue, Dec 15, 2026 at 06:54:09PM +0000, sashiko-bot@kernel.org wrote:
>Thank you for your contribution! Sashiko AI review found 1 potential
>issue to consider:
>- [Low] ksmbd: lockdep_set_class() races with proc_show_files() on
>  global_ft.lock

This is a real (pre-existing) issue, and I'll send a patch for it in a bit.

-- 
Thanks,
Sasha
