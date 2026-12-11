Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796974295;
	b=xX6ixvqF2lk3O/ErgSJCpMaVihgbc0ic6idpMffnJEur0O3GR+CX9VeDL/Z9rTz+Gph9
	 yzAljJeKkTa3sWlF8cfbhQ5zRdvtvkmYNorQXYO/5NV0UYxOpgvKlyZib7Mo3Reeo1XqI
	 ouaGl51yGyDY1xNZUGwY9neeIYsCaQ//x3oikfFUgWkD6rWC9W3V2xobNt46f1xSqAWvi
	 45v76yCEadGmdaceloCAOHamjumnnoJg+Q1wBqzCTxtkP9kAPyW0uyXPBI/5yUxQmAcjU
	 HORIb89li9DoGtfNvrtLBF2UFztb+4OHATrxUSiuxbN9FBU6tp6UgsuKbr7qbxJ1UWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796974295;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=djgE7Cbr5ipJMYsWrh0A1LFcugoVbKenzdpc1LUjcgs=;
	b=hAKEuuUJA10i+ZbrqAcIvSbGeGRS9CBbgb6lSR+a/BC0eSP2dRjW32j86n/OdOJArRMb
	 ZCl/NsjXzz0161VbvbogIfAxAfak7j6lK+GkqOECAZ9PPOMMwsrWHgyQLORLZS7hYK1q1
	 r+l0fRGGdz3KeFEHM8RcJ95rZLydfbvH2Ts0klyy3KOP/aNJ4hfuzXJL+m4S2XgBpP011
	 2arAu3vdim5zNPWShU8msGVzOpWq/jmyQFJKrBW0C65emDNYb9wTd4v1C9z87i+OIVZFZ
	 LNYSIPEgeY6VwX8d8VHnHEfoR+bJd6NBdwHpJN/aZIX8IpROtQ5p6WKTwywsPbUN7jQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HrrSjijF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 328F7606A690
	for <linux-cifs@vger.kernel.org>; Fri, 11 Dec 2026 07:31:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HrrSjijF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 95BE91F00A10;
	Fri, 11 Dec 2026 07:31:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796974294;
	bh=djgE7Cbr5ipJMYsWrh0A1LFcugoVbKenzdpc1LUjcgs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HrrSjijFm4sTO/QWG/Rhy1zYwC5i3b7znHG0W76RlWVBMldImHUoRediC6OLPSWm3
	 hXRBOZM/YpVe7BAmolfE6ie7RZA52PbCR2kZP6CldPO0MsDLTFp1yMzT0hKmao2iWO
	 trRhPYlKCRirEQahc5xPZ3b5HZLAwn48z8dFCfENWON6ihmPKJffYNXikg7NhFlxD9
	 gEiAHC3QXY+3az5b71r+JJtf1fauQe1KEo3bw+ryakTl9fSabDB+yjmn+eWhVYWGrZ
	 ztfLEwE9EyMIPZdwcc0sX2yAC+lO75hSOWtFDpt+UsJh4VjcdBUo95inME7eDMeEi8
	 FnDXCLYRpzSsg==
Message-ID: <sashiko-outbox-262786@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 1/7] ksmbd: keep negotiated capabilities per
 connection
Reply-To: sashiko-reviews@lists.linux.dev
To: "RootSys GmbH Research" <team@rootsys.at>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <9fc75f27e177ec12f1b40f353de2b9ce7eb14f0b.1796893705.git.research@rootsys.at>
References: <cover.1796893705.git.research@rootsys.at>
 <9fc75f27e177ec12f1b40f353de2b9ce7eb14f0b.1796893705.git.research@rootsys.at>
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
Date: Fri, 11 Dec 2026 07:31:34 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] ksmbd: Signed-off-by uses corporate team alias violating Linux
  DCO
--

commit 8e48ace2f8613376bdec2a5d4b13529a79c5b07b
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
Developer's Certificate of Origin?  The sole sign-off names a corporate
entity and team alias rather than an individual human developer, so the
patch cannot be merged into mainline as submitted.

Documentation/process/submitting-patches.rst and
Documentation/process/5.Posting.rst require Signed-off-by to identify an
individual author.  An organization may be listed as an affiliation beside
a person's name, such as Patch Author (Company) <author@example.com>.

Since this commit notes AI-assisted work,
Documentation/process/coding-assistants.rst also requires the responsible
human submitter to add their own individual Signed-off-by tag.

[1] https://lore.kernel.org/r/D3CC3C6A-0F15-4533-9687-F776DD1BED94@gmail.com

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796893705.gi=
t.research@rootsys.at?part=3D1
