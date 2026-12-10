Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796887238;
	b=H0itVX0BdlkILuWK/medkgeuXSB1Y5iHXt43AJeh/uEV8t6UVIGDMvzp2qTmoTdHUxqh
	 QIxk982uUEDKLyRPklCp7m5Fy1j1O+eGybhp7Kj/EfuiDfdhZD1cWbZf3YM6gZMYyP0qA
	 CDh5g7e3gsUACgML+GTmZxYTPMYRmfDhzzRzFnqqU1nayGy8pRi9tlMeYLlhUpCrXm0Qd
	 Ni109kgUozWyk0o6AOj9vwGpi3nQeq0vJuz45CyGk1q2pxTPlvbhk8vS/K45R/v0+zGC0
	 NcLkPcsjSBW9t/4mzVW959Woz09OUMpMW/7Cr0DFMPxszS0kdPa/MHtL/M3HB3h7zrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796887238;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=5h4Cxujtf8zNqi1WdMm0LqHunjwNPqjljBablZArxxk=;
	b=UPwUOW+AIurW6FWE0z5ZgvMFb/kEHtab45gCqQV0+O6wcQvVREldr6kk16a0yj25NG58
	 88DN7gzMocq0l5j/j7ISq8WxDW2lIi1zXLQzp1BxvE25m56RexFjDiIL2k0JhEWwBl/ON
	 lITR53LS+GwMI0VSdD2e+I+znwYoFabE88IbBoGpHf0o7LUrrnauQ7Y95HJDr4espoNVU
	 ugD4i+cPQm+5uH5KCJGBUbOGo/cqLc9KWumyOvIcrnpQhS4IKCjDeqGz2XGjAeHWOfUX7
	 OP1RbhXNSPoI7V17NHnZux80NYXvySNjwL+j0f7tbovtGuLKUOTZPeeSfvLlv3cIOJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T1MimO3l;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA358606A32D
	for <linux-cifs@vger.kernel.org>; Thu, 10 Dec 2026 07:20:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T1MimO3l
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5E5D21F0092B;
	Thu, 10 Dec 2026 07:20:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796887238;
	bh=5h4Cxujtf8zNqi1WdMm0LqHunjwNPqjljBablZArxxk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=T1MimO3l4nTerVib9PPeR//8prHGdzWawsk7AEZxqqWGgHEI2CiCJqS1tMcT5ThcR
	 2kdWZNoPqYveL2TPsB3xCODXkeFkZqUvsB4K6DcUufrDfk0sPyMc8kvi58NcAHywPP
	 x1H3tJS5amucGp1RdGJG0j+ux3Mr93Degf/z0GOSmApRGCGM3Nj2zlpOje7btW0MUu
	 7yTvzyxiCwhXmFqnzYE2wmKnMgEhQKQbP2Ulxzq4T4sYK9+H3uyT9PX9uY7YqrDpDM
	 hGpYZRY7B5EeUlVEDS6URR5y37FmLQX80kO+seoB5IzOlcIDblFO0+tFDZax+qpTFm
	 D1wfYHyeVofsQ==
Message-ID: <sashiko-outbox-260393@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 5/7] ksmbd: refuse a binding request without a
 SessionId
Reply-To: sashiko-reviews@lists.linux.dev
To: "RootSys GmbH Research" <team@rootsys.at>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <5555def5c03219c62d81dc7988a0d174454db209.1796885680.git.research@rootsys.at>
References: <cover.1796885680.git.research@rootsys.at>
 <5555def5c03219c62d81dc7988a0d174454db209.1796885680.git.research@rootsys.at>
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
Date: Thu, 10 Dec 2026 07:20:38 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] ksmbd: Signed-off-by uses corporate department name instead of
  individual
--

commit 54e19203e869e716fa2d0f547be63a41a60764db
Author: RootSys GmbH Research <research@rootsys.at>

> ksmbd: refuse a binding request without a SessionId
>
> smb2_sess_setup() handles a SESSION_SETUP with SessionId 0 as the start
> of a new session and clears conn->binding, whatever its Flags say. The
> authentication paths, though, decide whether to derive encryption keys
> from the request's SMB2_SESSION_REQ_FLAG_BINDING bit. A request with
> SessionId 0 and that bit set therefore sets up a new session without
> encryption keys: sess->enc stays false, and with "smb3 encryption =3D
> mandatory" the response does not carry SMB2_SESSION_FLAG_ENCRYPT_DATA.
> A client, or an attacker relaying a client's NTLM authentication, gets
> a plaintext session from a server that requires encryption.
>
> A binding request always names the session it binds to (MS-SMB2
> 3.2.4.2.3, 3.3.5.5). Fail one without a SessionId with
> STATUS_INVALID_PARAMETER, as Samba does, and use conn->binding in
> ntlm_authenticate() and krb5_authenticate(), which is what the rest of
> both functions already looks at. A request with a SessionId and the
> bit set either binds, with conn->binding set, or is refused before it
> reaches them, with multichannel off too, by the binding checks in
> smb2_sess_setup(); for those the switch changes nothing.
>
> Found with AI-assisted code review and testing.
>
> Fixes: f5a544e3bab7 ("ksmbd: add support for SMB3 multichannel")
> Cc: stable@vger.kernel.org
> Signed-off-by: RootSys GmbH Research <research@rootsys.at>

[Severity: High]
Does this Signed-off-by tag satisfy the Developer's Certificate of Origin
(DCO)?  "RootSys GmbH Research <research@rootsys.at>" identifies a corporate
department and role mailbox rather than an individual human contributor.

Documentation/process/submitting-patches.rst requires a known identity with
the first Signed-off-by entry signalling primary authorship of a single
author.  For AI-assisted patches, Documentation/process/coding-assistants.r=
st
also requires the responsible human submitter to add their own Signed-off-b=
y.

Without a valid individual developer sign-off, the patch cannot be merged
into mainline (Documentation/process/5.Posting.rst).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796885680.gi=
t.research@rootsys.at?part=3D5
