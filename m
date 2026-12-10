Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913977;
	b=r698ANFfZNEBVyywHICPVDw6PDXv8MjxvsqEOL3eMhV7Q12sfBUP7TIlN74SjR+J7ajV
	 gDSzKX4eQI2jmwyJz096JhpoumzzWWkSdnrOJ5fxxCA7FCuNX53+xGAlmlp3+APv8XBWw
	 qD6n1Jp2RFU2Tlc10FwBM4sRi1LOJqiPSuDUtmpMW3vaEDIJZ+RZdzBUeVnWc2As0ogf3
	 lN/OZplutBM7WjKn+PaRFqVdYbWO2XnbBVU+4MI5ggpPuCqq1aP5ClHJnOGDWuEfrWcON
	 nR8zVb3IYKVyPMqBPTZUdlaGXAytxetYIPXS8RQa+02LU9e44uHuucMQCDUN7V+CvHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913977;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=N0wywdNnWwpkPa+2mmocIKKaUDvs5xUi3bBsE19cqzk=;
	b=TRKeiyx1OXX6oLlVTHtcgnjcskjXXUnvoAl15/MdjLd1TZ/9vKy5PCXFmg+nP+rwgVuk
	 c0n4ki6QkE1I1jbGWrE6BV+mxj+U1a0pmdR3kk2PjNJVonG7w/QumeZvm+vQrxo9YgKov
	 MEfRbGg0mmAlPOu2KhVa9WNnhnf1Bntn/114XpO5tJakVnFX5A2ikG0qt3fBkdK9XOx9r
	 rUK9PMQeWe1MlilNz3cBk66aN7nMY7W4VhK24HUlhT7J9zl5Mx+NUMdt95L+yBNKgs32p
	 eq+mM/MPCClN9exFhx3vct7L8UgDAhMp6kjPuMHVQrGLYm6jhvUcjQ/BiR8NvJjvuMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pvi3QmZI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98862606A31A
	for <linux-cifs@vger.kernel.org>; Thu, 10 Dec 2026 14:46:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pvi3QmZI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4E5821F00936;
	Thu, 10 Dec 2026 14:46:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796913977;
	bh=N0wywdNnWwpkPa+2mmocIKKaUDvs5xUi3bBsE19cqzk=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=Pvi3QmZIYIayTlVmF1zP1Q1c93TXLZ21F4tE9bg4pkPpXxoGAI+h5wGj6LjIb5UO5
	 qRuJeroOn/swBo6iTLXfoO0xgqnhsQUrcmGgv8DndilhRJmmMWaaWQa6sxZHaZEx0Z
	 w9NnGYHaUqnLscpb59DTPp5eCg9dG/vHx21DaIXr7/dUj+IB/9mF/gnsIBoB3cAi0u
	 dF5FghqxDpWAFkc87akde8Vjm7pG7Scoggm8pcbdJRVt0WT3q2EsvfqvOig96xURkP
	 DzSy+lr9ZW0yFvn8fFu0web9n9KUjYpVc5USvY6f2LiheZKUmZXukXWWYSU4lp/vQJ
	 4i1IEzlcD73rg==
Message-ID: <sashiko-outbox-261344@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/5] smb: client: byte-range lock and strict write fixes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Paulo Alcantara" <pc@manguebit.org>, linux-cifs@vger.kernel.org
In-Reply-To: <20261210142448.733335-1-pc@manguebit.org>
References: <20261210142448.733335-1-pc@manguebit.org>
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
Date: Thu, 10 Dec 2026 14:46:16 +0000

Sashiko has finished reviewing this 5-patch series:

- Patches 2, 3, and 5: no issues found.
- Patch 1 ("smb: client: send non-cached strict writes directly..."): 2
  potential issues (2 High)
- Patch 4 ("smb: client: drop the byte-range lock if the VFS rej..."): 3
  potential issues (1 High, 2 Medium)

Detailed reviews have been sent as separate replies to patches 1 and 4.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210142448.7333=
35-1-pc@manguebit.org
