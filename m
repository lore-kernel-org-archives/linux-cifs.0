Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796807172;
	b=TGwDRxwjyKB0U5OC/SDUMtqbPSNj1uCdNAdHPs4rC1iAORoYsWJ9iIU3ZorxoF9bxRnA
	 mM0Oxv9bRXbwkTsM+egyjvwKOpX+MK2ft6k1KkLUR+d1qH/3dKp3IdoY3bA2/N7uAJDtS
	 uuGIc5XBG6a5kPZ5vOe5xFZra/UA6LZB92JK9RWKpPt6vGUyHWM1mJx/gxx3kcaOFG15g
	 JBQftWnYNvSPF8+E6GEZlmBeHyjCy61geWLXFluwDPnJugeitYfSqiE9xGk5uX0VlcCjU
	 MbV04r2UB3XeV4wt0Jc+L7TUGllJsb/yW1eNeXwiB/LAXOM9N6f50IJBW01dhjeSuoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796807172;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=NjdyuzBVilxWy6kLnoj23gyqFb7AoRi+zRnWCpoZXBs=;
	b=GluDZ0czKEUrbltRmALHzERlnNc/PJ2/nFJU5HO9yJqtrgu831MJhPF9JHE1ppHsZL7e
	 uHzX1wvfLcYBePx1y8GUjCe028p51Z75YlPYD3PKEBFZwm9Yv5TbIJ2YP57AA51LQNydl
	 DV/AOPDHO7Yy55KERUws2J162iG00Tw09fJ4uDFbcioNdsY3zfoEHaFNqw0s3DuPhY3ai
	 wwlGoZrjcuSHuBOitrln26NtJcyeb6nTbpXcZJB+Dc1aUcQT+sUNSg367YMhxV3SytO2h
	 nwDxCBBQhw/ZSdygnRYdKPjoBwnqX37R/sYQmk94tr0sAcqxUELtR0+Ew3YnAXxZ1iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Cx5eST01;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DF32606A31D
	for <linux-cifs@vger.kernel.org>; Wed,  9 Dec 2026 09:06:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Cx5eST01
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CA2721F0092B;
	Wed,  9 Dec 2026 09:06:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796807171;
	bh=NjdyuzBVilxWy6kLnoj23gyqFb7AoRi+zRnWCpoZXBs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Cx5eST0117d/8PSBg7FM/iEbxL770jWgEISH+ogMowfS6QnZq6zBpaa2ic+h8aUTv
	 87LE1pIMq4Szu1JKqLeSDhtiEqZpJwgvvHmlVhlJa4TbrO4SLBWsglDKqq6fYOh24Q
	 X/V/3eobcU5j3dNHw6mRRtXajgu/T9U0IFO9Vi/6hUuDiMgCN29UHwK1NU1L80+/Dk
	 hCJKhmMxBYy/deG9L8Is0MKVSife6/8dQYyfez43d0EJ2m7dn+Lc/Yvm4iSIa/rKj+
	 qR8rHrYkQdviI8DHdMKCv1UyyaGEN5rcO3Wb2vFT94LSTu8uQ2nyKUXwODHjrIRtsj
	 Vgpd4/DfTSJ9Q==
Message-ID: <sashiko-outbox-258335@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 1/7] ksmbd: keep negotiated capabilities per
 connection
Reply-To: sashiko-reviews@lists.linux.dev
To: "RootSys GmbH Research" <team@rootsys.at>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <9fc75f27e177ec12f1b40f353de2b9ce7eb14f0b.1796796235.git.research@rootsys.at>
References: <cover.1796796235.git.research@rootsys.at>
 <9fc75f27e177ec12f1b40f353de2b9ce7eb14f0b.1796796235.git.research@rootsys.at>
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
Date: Wed, 09 Dec 2026 09:06:11 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] ksmbd: Signed-off-by uses corporate team alias violating Linux
  DCO
--

commit f85233745a82d3c9d861aec6ffbc844a778072a1
Author: RootSys GmbH Research <research@rootsys.at>

> ksmbd: keep negotiated capabilities per connection
>
> init_smb2_1_server(), init_smb3_0_server(), init_smb3_02_server() and
> init_smb3_11_server() point conn->vals at the static
> smb21/smb30/smb302/smb311_server_values tables and then OR capability
> bits into conn->vals->req_capabilities. Those bits therefore land in
> the table shared by every connection of that dialect and are never
> cleared, not even by restarting the server or changing its
> configuration; later NEGOTIATE responses advertise them.
>
> For SMB 3.0 and 3.0.2 this changes security decisions:
> smb3_encryption_negotiated() tests req_capabilities, so once a single
> client has offered SMB2_GLOBAL_CAP_ENCRYPTION, every later session of
> that dialect is treated as having negotiated encryption, including
> sessions of clients that never offered it. An attacker can trigger this
> with one NEGOTIATE.
>
> In the default "smb3 encryption =3D auto" mode, such a later SMB 3.0
> client that offered no encryption gets sess->enc set and sess->sign
> cleared in SESSION_SETUP, but is not told to encrypt. With mandatory
> signing, its unsigned plaintext requests then pass __process_request(),
> which only checks sess->sign. That is the gap "ksmbd: require signing
> on sessions that negotiated encryption" closes for clients that do
> offer a cipher; here it opens for a client that never did.
>
> Give each connection its own copy of its dialect's table and set the
> capability bits there.
>
> Found with AI-assisted code review and testing.
>
> Fixes: e2f34481b24d ("cifsd: add server-side procedures for SMB3")
> Cc: stable@vger.kernel.org
> Tested-by: Michail Andreas Michalopoulos <mike.michalo@gmail.com>
> Signed-off-by: RootSys GmbH Research <research@rootsys.at>

[Severity: High]
As reported by mixalhs on v1 [1], does the sole Signed-off-by trailer satis=
fy
the Developer's Certificate of Origin?  RootSys GmbH Research
<research@rootsys.at> names a corporate entity and shared team mailbox rath=
er
than an individual developer.

Per Documentation/process/submitting-patches.rst and
Documentation/process/coding-assistants.rst, Signed-off-by is a personal
certification by a single known individual (with any organization listed on=
ly
alongside their name).  Without an individual sign-off, this cannot be merg=
ed.

[1] https://lore.kernel.org/r/D3CC3C6A-0F15-4533-9687-F776DD1BED94@gmail.com

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796796235.gi=
t.research@rootsys.at?part=3D1
