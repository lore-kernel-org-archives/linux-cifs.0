Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798480837;
	b=Xywnma/U21h45BZDUf0OpYupp6HxK4pAnWvM+C4cpIUGUr7fha5i4BDbJgDJE2cssrYZ
	 nGj5V4Tlv0n3X1IXHHaTTqAZjZRGjVrR0Wco1Djx2Y6jlQTjarEOac1QVlV5pbAVGgWnY
	 2yAXId6onl1x2X/N3XmtTabrT94ONjP/UyBDOAjrDv5nWbguwm7LrBjQopxeOeVFs6SvI
	 AAZveYFU20EhQr1YqLKKUu+T34VQcNOHb1CaLPgbAflDPHocEtuLiOYmwmN72CPQ4DM7o
	 PsePQ0EOPEr/Ljg+TKYvOgGijZdZtUz23Dd0ZRcLwHeMBB85H9KxLEefTQMOAbW2J4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798480837;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=J8wFL2rnLV1SiboYTFzCwP9+qlJBnJB0pG58SSMLwy4=;
	b=NvhjPgQgAET3TkTWRMcs9n3kTrP8dNFFE2pJJIuBc2nDni7y2EmANluoZN5HYwOOB5hf
	 gILH9X95i7yw18h9acM6lMWSDwDlmEyjSi9/f96nCi7XBIP0RbbwvgaM9dfQurvx//+/y
	 FTuATcNbe57ELHoJrSSUgxO2LYAOOCRJYpJr+85owiYjNeVY1Pq1CoqM912fWtly+RvV4
	 VDmBa8kbmtncJrRZeRLK9gEc3y7WJuii/Ea28bmhmzzf0Dnv1h3qwjSuvz+8AIPomsZGP
	 U1upQVEh/aGd8w880Jd1EFzT5IlwtkJQZyD1qclsgOCPpMvBFVVsHG+qj5lQb+10dTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I+fYiHd5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C70BF606A31F
	for <linux-cifs@vger.kernel.org>; Mon, 28 Dec 2026 18:00:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I+fYiHd5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 54F871F000DA;
	Mon, 28 Dec 2026 18:00:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798480837;
	bh=J8wFL2rnLV1SiboYTFzCwP9+qlJBnJB0pG58SSMLwy4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=I+fYiHd57I7Y59K0wcHyYcjrDg+tOosueRnoihvUn6upQqnj1EOhWp254E632IkSQ
	 g6L8OSDv3/wWPuxYDbF2lESlisETxKvWNq+JSVrty3GCQng3H/+g7c7pfK41NFklXl
	 kC9zYabm7J4S61Cpwy52CU8hnBaAwl54H5gJaQAmv8yZLBhPivv6Iwh15sF21u7h4q
	 eAZDirNFLqN9F3vUdAzMJW3I9Vr82Xv3whrRzADMx1fLaFcp5LS1u2POujW6csxOQj
	 /9FD7Pe1xMqV0T+FAc5Rt8yiYItNUMyYKXJ9mhKuQrcyNRDCyVVFie2qXSP++280XD
	 XqfpRwF7s56BQ==
Message-ID: <sashiko-outbox-290698@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ksmbd: accept POSIX negotiate contexts longer than 16
 bytes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ralph Boehme" <slow@samba.org>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261228175059.1632491-1-slow@samba.org>
References: <20261228175059.1632491-1-slow@samba.org>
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
Date: Mon, 28 Dec 2026 18:00:36 +0000

> Since commit 33bcc30505fb ("ksmbd: validate POSIX negotiate contexts")
> ksmbd fails an SMB2 NEGOTIATE with STATUS_INVALID_PARAMETER if the
> SMB2_POSIX_EXTENSIONS_AVAILABLE context is not exactly 16 bytes long. A
> proposed revision of the SMB3 POSIX extensions adds an optional
> capabilities field after the 16 byte tag, so a client that offers
> capabilities sends a 32 byte context and can no longer connect.
>=20
> Accept any multiple of 16 bytes, like Samba does, and keep checking the
> tag in the first 16 bytes. ksmbd ignores the extra bytes and answers
> with the 16 byte tag, which tells the client that the server supports
> no capabilities.
>=20
> Fixes: 33bcc30505fb ("ksmbd: validate POSIX negotiate contexts")
> Cc: stable@vger.kernel.org
> Signed-off-by: Ralph Boehme <slow@samba.org>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228175059.1632=
491-1-slow@samba.org?part=3D1
