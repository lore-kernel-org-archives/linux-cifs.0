Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798095154;
	b=wKvze05SbPuK+4NU/9ERqPnWsptr6X7Wl7++39PIGV3ti7pI99e82RzOAy9ASJ3dTBbi
	 gtGk4ZmuvkJvkwrFjhPc2SfwGj33f/p0TGxDPGb0mk9PgX73Ih04JZMI4RA2i+N2HBj1C
	 pmpf7M8Nd564sM4weNxoxGu8FJPpp5KLaiTXttWl7gJ+qHdrZOmvjX9sMrK2JlkE+ep59
	 nQJYviVlom1FRwR5uzais1k74dwKyXcJD9IEI55YW6cESZPTLCSacMT46XtSs/sg9Hx12
	 VwF27eT68aFD3NDv8AX06PLi/zT5p+Mg/vS2PrfSzTwcwqSHWjO4qaxqGhkqEPjoRaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798095154;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=OreBjRoOKAd1JpKc8E6jfaljtqlLCoAhInV8QlnH740=;
	b=de2iKOoaJtxpw3bVTpIF65z6OhgYahsiLz1O0GhRkpJnswkCmjQ+5KN2GusVUkILi83p
	 RZ3h1BO+D6tjYR8UvMzDCHtB+5aL/j5BF4xNUpbRHHQnNd69IJELAFQsNsHW0qSbfSR3/
	 Jie1KY1xFznG5qGlqFJe+whj3O0y8YV9TgfPRN9TfEIsdFvLzGBbDm86RlKWse/edqXLy
	 plZMp+GH/YCbsod8+VC1eE+nSPXrotIMoS97//ESVOUNSZxrfH0rjAFjhYhXgRhoMioG3
	 sC++X4hqJPCqUOAKVwsWCqSznvsRbSOKD32VXhQsVpj1GUYbED0rzdEprUaRJmYWVqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YPWISrfu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DCDC606A31A
	for <linux-cifs@vger.kernel.org>; Thu, 24 Dec 2026 06:52:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YPWISrfu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CCF841F000D9;
	Thu, 24 Dec 2026 06:52:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798095153;
	bh=OreBjRoOKAd1JpKc8E6jfaljtqlLCoAhInV8QlnH740=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YPWISrfu42Ga7OWGP2zIhmETtVHV/jPcJMRF7iabRQqlG0SV2GYaSI9Q0nJgJwAk6
	 SvZsoLJWUvuQveILlo7o/rW57gpKAD0y8ZEbE7uFCZu7xz8LCH3APuHJVhBUuy0sUF
	 zjnS1jM9/hWI02R+WMPWtweBG+bmbh59yoP73Icoe/Y6Ky35eAw58AP72RBvQLon2v
	 ki1FG1pDs0apugFtZpPfLMBtyQsLwcRQ1irBzpfAuhMDyu1oc2DLo2GIWRGcBCBw3F
	 7X3DzHYkBtOz6FYRenl3mWidlt9IHhNSgff6LGs2XB46WEETMwakCppshe9cXVCCk7
	 4YMxQJnLcC/CQ==
Message-ID: <sashiko-outbox-286951@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 0/2] ksmbd: require FILE_WRITE_DATA to fill holes
 when clearing sparse
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yonghun Shin" <choam2426@78researchlab.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261224063958.52043-1-choam2426@78researchlab.com>
References: <20261224063958.52043-1-choam2426@78researchlab.com>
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
Date: Thu, 24 Dec 2026 06:52:33 +0000

Sashiko has reviewed this 2-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224063958.5204=
3-1-choam2426@78researchlab.com
