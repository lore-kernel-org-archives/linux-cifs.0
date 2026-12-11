Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797007344;
	b=MMmjFBU13D3NupieKZUV6qvAXXflYiAicIDyYaIWJVbyViZJRLTxEla9CnukQOb2Ftjg
	 HHfl9+dJHfPkDaFDiJxM3TG69Kvb2mUPQJF9lyuA97U21ftkuciZpCDSjs/9WONeTW2tA
	 Bl9PECr7DKJALLg99BndmLP+ycxQ05qIubhBRilUwqOUabz5VEQGpSgCLAoK7V9SLrinU
	 PnhoZvx9M8awEp5SMeb3uEr9rKGS1p5PSMXjxVvKnp4q4ZUAajC0ebYGanULeDs62lm6C
	 ew00zwpGVsNqozy+9RRuCqMQifr7a42fwVioAJm5VarT8V81C2oQtB03pLJGUBshh6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797007344;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=TYIzgG00MX5UdW3xDiYEUJeU+TcOdteM1qtp4KqFFhA=;
	b=NBUHat1ap/IaxtSs7Qe7ZoyD4fj/9foz28NFgpKDrBjQU/ekgNxqi6L2y6si18JPnZzS
	 /r6z1Tab2tmFw4asgAYVsDUKEW6r1Wcnl45appfEbSTHz1bQ8TiuFbssQGtIrGquEMm7t
	 gm5mH3RZprIeL803FnwkmlpqrDmeJXHrfGfEo1Nd0JWLbhRVNrNd+u+3wcfEbfEosP5tL
	 1LbjcRvzioKpvGKryQ99ZVAs/aQ2gFBFaeSwRbf3YBP7IgYDfxI3y6Z7nVGIzEh4uenOe
	 AEESxNc+m2+FUp4ZVLKs3Lm+rw2HGzL3FAGNSRSTOgqrbKJnPRTO+xPavMbCDJcBwyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KfgjZjmp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 252C3606A31A
	for <linux-cifs@vger.kernel.org>; Fri, 11 Dec 2026 16:42:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KfgjZjmp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E45F01F01562;
	Fri, 11 Dec 2026 16:42:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797007344;
	bh=TYIzgG00MX5UdW3xDiYEUJeU+TcOdteM1qtp4KqFFhA=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=KfgjZjmpPdjBIGrrV0/bXKLGk5qnQ3j+nokzK20lf8+6wqs3PCuALZfbGPjwKoTb7
	 Awmrs9z90GZJfRZeQTUb2v063bj3CrDgso22DhuSsotsxm5bpBtavcVr7ce8y+ygXJ
	 w8+RbLKN3xBfKkf5E5T3jNR+SUfgWPnSC/bXnP9b7F8YKk0KkDKEdVKr+OC5FJJnTK
	 vVlx/xewTnL7iJIu6XW1C+XMOjSguMiEgNUB/3LuAjoghf271eiVbpMo36RNHtCP5N
	 o3fkVNRAgZtmKXyiwrsVsfhc8BVnLsoTsrh5Z+8tOLHwm/mTqrV5WuejrUKuryfykS
	 iH3yHX545ecoA==
Message-ID: <sashiko-outbox-263994@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 01/10] netfs: Advance the iterator by what a
 synchronous unbuffered write sent
Reply-To: sashiko-reviews@lists.linux.dev
To: "Paulo Alcantara" <pc@manguebit.org>, linux-cifs@vger.kernel.org
In-Reply-To: <20261211162743.1077989-2-pc@manguebit.org>
References: <20261211162743.1077989-1-pc@manguebit.org>
 <20261211162743.1077989-2-pc@manguebit.org>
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
Date: Fri, 11 Dec 2026 16:42:23 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] netfs: missing Fixes trailer for iterator mismatch fix
--

commit 988698baf93d76ef646c7d5c922bcab768526dc7
Author: Paulo Alcantara <pc@manguebit.org>

> netfs: Advance the iterator by what a synchronous unbuffered write sent
>
> netfs_unbuffered_write_iter_locked() consumes the whole of a user
> iterator up front and never advances a kernel one, so a short
> synchronous write leaves the iterator out of step with the file
> position.  No caller retries the remainder of such a write today, but
> the following patches issue O_APPEND and cifs strict writes from aio and
> io_uring synchronously, and io_uring would then resend the wrong data or
> nothing at all.
>
> Leave the iterator advanced by the amount written.
>
> Cc: stable@vger.kernel.org
> Signed-off-by: Paulo Alcantara <pc@manguebit.org>

[Severity: Low]
This fixes an iterator tracking bug in
netfs_unbuffered_write_iter_locked() and carries Cc: stable@vger.kernel.org.
Should it also include a Fixes tag pointing to the commit that introduced
the function?

  Fixes: 153a9961b551 ("netfs: Implement unbuffered/DIO write support")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211162743.1077=
989-1-pc@manguebit.org?part=3D1
