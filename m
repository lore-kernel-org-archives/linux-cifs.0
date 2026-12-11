Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796978187;
	b=07WpCb5iWCvt1mEMv2aD6eirDd8D/EFikVx5nKH+8A/1VAB5/8k2DWOxtK5ngwKOiWr5
	 HaSEQF0MmtClUcgvpg6s3yturoQmM3PqTSxsxT3+U8Rqnco8HIeNew7Dl6TiW2JO7bAok
	 EPg84Gzqgw4bY8Bgneu52cTqM6EyGjVB4exYYLLJVeJ+Cl0Yab/0m6WCxx9e+cL+J1baf
	 bK+0oEeaDNrnIk/uettov9oUH5xiXBMtSvStgtqgyLofCTmuz6JXT9fsyfBqRK5UeUoVN
	 G60uoiXwlY9mO+U21hgNJAv/Y+bZyYBU58W0k46d8gT4zbLYL/k8tWXWlPwRU8mA/Lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796978187;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=jHwkSU/kUMSwJL6n0t0b9ZNjuCnIdmFCS3LyIDGXZ14=;
	b=K+3gA2dtUWtCaVHCg8GjTuRUQWxqSMF7YPFaz7qlF9byCMZpCuidTbWvKWC0xyx0Zov7
	 L6JMjaZ8Xy7A1JQKKqlcz/l9d1eIsg74udpei0aTbGz/igmCfoAVgPr7obwylEk8nV5Cs
	 6wLOqlOHwGnRvT0/expyher9h9G5yNQ2hGj5T5W2XJKqalRhEZznAVPD4OB4gbXpkwxtr
	 Pz0oKE2kYvMY07epClSziby60t73s1AvIgyHJDr20ufaYMq1hFDWbHRNH3r+LWyJcTimL
	 hrJzRD6BqJLuBg+TAbcY6JSKshth/IpvFZSKx0lPEennW1Q1zjx0+jE0+fH7QuRQjCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YJ4TkPtH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8500A606A6A1
	for <linux-cifs@vger.kernel.org>; Fri, 11 Dec 2026 08:36:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YJ4TkPtH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 18F7A1F0092B;
	Fri, 11 Dec 2026 08:36:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796978187;
	bh=jHwkSU/kUMSwJL6n0t0b9ZNjuCnIdmFCS3LyIDGXZ14=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YJ4TkPtHoT233KaVA0CY4WsFP+dFc0TlD3oNfb6FKtEtLxBiWH2SVaF3XIZwTbYg0
	 nYYocIByO3XV/LVepQxAm+VlwsqYHWBI52ZsLwOy3H2cIvFbuwQcnvxucKH1ur9zyJ
	 dKvBigRvlIaMuULbTldALUZ0lFLR2To1AqH0QOQGv/hQUs9OEctqj+VzP/9kAHJemJ
	 2B8r1fW7WIQgy/v/foP1cQm4jqhhu/gQKp2PWO4rBNLpyX5ayhOv18hgsvaocVrEtQ
	 FMQXpgA5xhRjrUnJMu11N1TiA0J0NxDMVWxI117PCgRIVCWYCaMKovFyuRR7Ss/Fhs
	 1lSEbHnWRaNlw==
Message-ID: <sashiko-outbox-262890@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 1/7] ksmbd: keep negotiated capabilities per
 connection
Reply-To: sashiko-reviews@lists.linux.dev
To: "RootSys GmbH Research" <team@rootsys.at>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <9fc75f27e177ec12f1b40f353de2b9ce7eb14f0b.1796976892.git.research@rootsys.at>
References: <cover.1796976892.git.research@rootsys.at>
 <9fc75f27e177ec12f1b40f353de2b9ce7eb14f0b.1796976892.git.research@rootsys.at>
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
Date: Fri, 11 Dec 2026 08:36:26 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] ksmbd: Signed-off-by uses corporate team alias violating Linux
  DCO
--

commit d795d5f12e75ab06bb83015979f65a144d57ab6f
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
As reported by mixalhs on v1 [1], does the Signed-off-by trailer satisfy the
Developer's Certificate of Origin?

The sole sign-off names a corporate entity, team name, and shared role
mailbox (RootSys GmbH Research <research@rootsys.at>) rather than an
individual human developer.

Documentation/process/submitting-patches.rst and
Documentation/process/5.Posting.rst require a personal sign-off from a sing=
le
known individual, and patches without one cannot be merged into mainline.  =
An
organization may only appear as affiliation alongside an individual author.

For contributions using coding assistants,
Documentation/process/coding-assistants.rst also requires the responsible
human submitter to add their own individual Signed-off-by tag.

[1] https://lore.kernel.org/r/D3CC3C6A-0F15-4533-9687-F776DD1BED94@gmail.com

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796976892.gi=
t.research@rootsys.at?part=3D1
