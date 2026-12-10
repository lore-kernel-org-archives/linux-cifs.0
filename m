Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796886700;
	b=S5esaEpgj+b3d1oUGFhgd4zefLZ8ukRQ8B73I7Ah083hDNOYHQsbviDSltKBmyx2nHLM
	 maN7rk5wp/UKXEJv+h1wKhdClomh5+BNIp7UL6G4yhIaqheIjoVv9pkvENaN9RdL5bBt4
	 mXJMPumLyNtC9CLiKMub7APaLtTyImdHyB+HzQMRxNqsg0Oycb96Pq5TZr+7SVYmZDCBn
	 C/TK/FH8gV8j+8RcSX8pPCLzzdeQr8UBdPRwk3951rqVbaapNsJuufJqXAyaijbmsLFlP
	 k4vR7BptdT9GapJ2YoTaLjVIjgSXnKpa22C1fiG3O8/JWuQmD4v8O0NLnNokx6z1BNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796886700;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=TrP5fMbnoo/bZasPGEeEL+lL4zn/u2WVoa6w96tYqXA=;
	b=dazzFhcODXEodPler8/0jE1T7uFgK+ix3UTZLdJ8ZnC8WVkUgfllRJr3aIzkpO0PDB37
	 P0LSOdt1JGRMY7PtqIHQnT/S3O4YUdzzTokc5M9UxCcjeRaKbu7f3MkUrxVIFXuEszD5A
	 ALVsYnK1DZ874xjxCo26FXD6btWUCRAVydqiybjx2oPVPyVpbEIh+6NhN+PfewVQrTa2M
	 vOH5xFzCMVY+QTxI4KZSEySZWYFhwjUF1Ggo523cXtvA7N2rWkEEJnp/zHN+0OfpI5pss
	 qU+Cp7XNKYpNhhFOuAmjAS6xP2LzbxO74Zhtt+gHUqFGRriAID3VnneMKq6fhaRrZxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OuKhQatH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2456606A327
	for <linux-cifs@vger.kernel.org>; Thu, 10 Dec 2026 07:11:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OuKhQatH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5102E1F00936;
	Thu, 10 Dec 2026 07:11:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796886700;
	bh=TrP5fMbnoo/bZasPGEeEL+lL4zn/u2WVoa6w96tYqXA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OuKhQatHwXcMkfwX4/37jXs7g3RM1ke1awGeqdWpgCIrTKCKRr3TyDmkz80i3XT3K
	 h49/oKpA/MNEvxhAAWuDoKQ7q+ZAjb6oG6BPWjxywqmJZlGHfwPKzlqbeXfcQucOtX
	 oSyTD7ULpC0ClgoY2S2VbdnAuAW5szg93fHAaHx8Xp7U5cBvNFDm2SiS6NWLXR/jHC
	 HnUzkY9i88N6ZFpZei0ckxZqRn8zGVSZCL64QAZJExPi9CdJkKn841EmscSwkpFojj
	 JSHTiqEFXjtA7nNVGcSh+ifpkbz6Z3svO/VA/IemJ+LiiMQk0CA/BAHlgjG8nEvEpq
	 /4KiM/czr+jTQ==
Message-ID: <sashiko-outbox-260381@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 1/7] ksmbd: keep negotiated capabilities per
 connection
Reply-To: sashiko-reviews@lists.linux.dev
To: "RootSys GmbH Research" <team@rootsys.at>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <9fc75f27e177ec12f1b40f353de2b9ce7eb14f0b.1796885680.git.research@rootsys.at>
References: <cover.1796885680.git.research@rootsys.at>
 <9fc75f27e177ec12f1b40f353de2b9ce7eb14f0b.1796885680.git.research@rootsys.at>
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
Date: Thu, 10 Dec 2026 07:11:39 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] ksmbd: Signed-off-by uses corporate team alias violating Linux
  DCO
--

commit 19c6fe7d73167a52b04b8c471d0c221cd3901ef1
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
As reported by mixalhs on v1 [1], the sole Signed-off-by tag names a
corporate entity and shared team alias rather than an individual human
contributor.

Documentation/process/submitting-patches.rst requires Signed-off-by to
certify the Developer's Certificate of Origin under a known individual
identity, with any organization name included only alongside the
individual's name.

Because this patch is AI-assisted, Documentation/process/coding-assistants.=
rst
likewise requires the responsible human submitter to add their own
Signed-off-by.  Without an individual sign-off, the patch cannot be merged.

[1] https://lore.kernel.org/r/D3CC3C6A-0F15-4533-9687-F776DD1BED94@gmail.com

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796885680.gi=
t.research@rootsys.at?part=3D1
