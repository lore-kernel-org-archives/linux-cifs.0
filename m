Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796891453;
	b=5qkMyPvtFTTtZO9JQVr32TY/vgb3CQYeJPojeiPeozWrT1y2ay7wavTNI+fUGA9XFje7
	 g8Ex+bIm8zV/tWKkDbzhqfao3nwEHnNP2GSvQtquvakKaoeTqpLQMsJx9oalapMfSkBiX
	 ZmfNpDNcb0BDzJtu7JAw501c6mVS6rgMtjvod0IrrGgQK+p6shcetOV1sEfeUqJg/xqu5
	 gk0ZciaPJWmceE4GV8pMb5HBKR0X5wEPJY5KRUbuLvjpPOYhsHC8MDRSKoJqG4dDQXNWC
	 fI9AlqIwUqDQ/aQQ/iq80SoY2NVoCEM1jSyVIEbN/hBTLnLk4LV2lwcSWz+yJ5HTiuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796891453;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=1ayF554+kHOzTueDSLfg/Ly2mqLq2pM5cMjpz9DQQkw=;
	b=MlPWPVEASorhN26QDZ7FvFmA66DjXbM/ekUCY4RZYIRPjtLa4H87YKWndIhdAjC2F14o
	 csoklfQc81ethj+yEyba0GKQ3nTjDHHGW7Y8KpZw/SlS4EdV5coWjmPW05F64V5BL3zNE
	 RkZrqZEIiI8mGyv/mdlJzDFnBE/6OcPJibEHCg6Qsbj28iB8ueEYfmCs8dx/F+CxMhxNd
	 CHi+U6Ek8No5spiONJkBOXe8gbFSDvzuZdZyPQohIHyOZy2kkdtn6cIQjjojuIGSyVgiX
	 FWqUmgAh60kxua3JvjxB1WeaA1ilK5GuXncy46+Q3qQwDFEhLV3AdKPDRdaw8xNTO0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WBbMOq0A;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5D3F606A31A
	for <linux-cifs@vger.kernel.org>; Thu, 10 Dec 2026 08:30:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WBbMOq0A
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 906961F0092B;
	Thu, 10 Dec 2026 08:30:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796891453;
	bh=1ayF554+kHOzTueDSLfg/Ly2mqLq2pM5cMjpz9DQQkw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WBbMOq0ABXvW4/CUEDa+AE/dH1Kq2KSJDS17n9NlOdvv4gBGbSe+xL99IgrO1KzBQ
	 A6nrl54PMRnSW4BB0BRbMkLTU6WyfHM/yko5zGnIKJdlDICwckCVBcpid0ACFz2ECm
	 mkU7nx9HRZadugsuiwkk1QT1CWreOkzWnPZjQGkbHK4dWYobCWs+HrRYgi+Jc1uBoY
	 h6OT5wIQoKSL+qvevQq4vCxV4bl7NUpLlsRUTrAZ07zDz39iIKoZYJv7/V7eIjcx4j
	 cUwcOUnhB4BHykIHDIANWROUa2dm7IN259CBRYUAI4kdVs5sjPk1AorgmYbTgS1L4M
	 O812bMgkhibyg==
Message-ID: <sashiko-outbox-260534@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 1/7] ksmbd: keep negotiated capabilities per
 connection
Reply-To: sashiko-reviews@lists.linux.dev
To: "RootSys GmbH Research" <team@rootsys.at>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <9fc75f27e177ec12f1b40f353de2b9ce7eb14f0b.1796889999.git.research@rootsys.at>
References: <cover.1796889999.git.research@rootsys.at>
 <9fc75f27e177ec12f1b40f353de2b9ce7eb14f0b.1796889999.git.research@rootsys.at>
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
Date: Thu, 10 Dec 2026 08:30:53 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] ksmbd: Signed-off-by uses corporate team alias violating Linux
  DCO
--

commit ebfd3ac65e7e8860b2f9d93df6c0a7530752c3a5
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
As reported by mixalhs on v1 [1], does the Signed-off-by trailer satisfy
the Developer's Certificate of Origin?  It currently names a corporate
entity and shared team alias rather than an individual developer.

Documentation/process/submitting-patches.rst and
Documentation/process/5.Posting.rst require Signed-off-by to carry a
single human author's known identity, with any organization added only
as an affiliation (for example, Patch Author (Company) <email>).

Documentation/process/coding-assistants.rst likewise requires a
responsible human submitter to add their own Signed-off-by for
AI-assisted patches, and code without a proper sign-off cannot be merged
into mainline.

[1] https://lore.kernel.org/r/D3CC3C6A-0F15-4533-9687-F776DD1BED94@gmail.com

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796889999.gi=
t.research@rootsys.at?part=3D1
