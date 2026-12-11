Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796978547;
	b=YKxhuloJDDiVV0zfWnr5lSKeLXR/yyjTUOoxgGUYZ/ExjwkeQly9ldtFBUSKapQoj+/G
	 0/8G7d9vGMuVRKaBfaDSxsdmSuFc5+zByCsMcjJTez7sy0Ix8VI8YcmO4ef7NX+C/cqrW
	 c5B2VWScmzcylL+xIgyy60QbfUyRT0a1MuN+je8L9mU2l8RD9q7znnzX/OB9H0wmM38ac
	 lrVmfusnA6qkwunAU39N/7+m8w1DUqJIKRDvisgekx9/mT5Mt4YPPwKI6Z88oZGWqIHD7
	 grYtxOrU9DrCCvDP0UmqUC7C0CMMTp3xH9/kxt3/nbSnfqrsQZbVHuV2uWmmVwFUgOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796978547;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=+uMgVYvdxxGzBmgUH72Zq5qY2VmQr925wHEkAPIUJJQ=;
	b=Qwqv70zMvrX3qKTJTZJ29lXKR1Ns1FX1G5yCCUpnpJTEkRRVoeqIkuG74GIJdRT/rSmq
	 szwyIBeYH/RiK2BrA+uoSKDjA8natotyKc08fC923c1KI0AOV8mSHGMn6l5cRcOdLLSg2
	 YSgk6K09J0lGzBHeniXIDDEznLqlKRuM99KrC01drocyZ8iEOwx1w8ypnUymVlxvexwg9
	 AfJoewRmq1GUBWnWIFxj1+shV5LUjgYbZVZQxZkcHtR1ijGytWtKvIuXqQBhtGkFPT0Dp
	 f52edvgSpBkttASIdFNrZFlnw3ro0ghP+DrU5EvS+iwmykPGQ43Pe9KANxYRNz9u7AQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E9A4DOHD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86310606A68E
	for <linux-cifs@vger.kernel.org>; Fri, 11 Dec 2026 08:42:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E9A4DOHD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1E77D1F0093B;
	Fri, 11 Dec 2026 08:42:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796978547;
	bh=+uMgVYvdxxGzBmgUH72Zq5qY2VmQr925wHEkAPIUJJQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=E9A4DOHDWj4lb5rFEJG/yG0OYwUX6crKcwD+dVJ+KuUAtZelrFji9GKbGpqYib8bE
	 3LVw4+qzeYgbCy7r4DuIEijQW3o20qM4disRt49ZCVXk1/DyLobcGBeL0zzCWGwifF
	 dscnIaYnMjcp9cbWJMW2JXVFKqcF0f4md1cHvzpul/sSTZKQJqQ7hqvX7nDskbtKNx
	 7ExcomRwt6GTg3Cz5o9e4wkQDyHeeY8O/9UbXCWmDdwNEwHgYPKVDdS0Jgcj+jCfoV
	 HmONRJotYSIosjNFtTBwhszAJ0sftGW9WrALBZgeiUJyEu9JUlaHqmH5CCfAzDFHqS
	 TaZ3xW6N8UDoA==
Message-ID: <sashiko-outbox-262894@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 6/7] ksmbd: refuse session setup without encryption
 when it is mandatory
Reply-To: sashiko-reviews@lists.linux.dev
To: "RootSys GmbH Research" <team@rootsys.at>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <702a1d488e303bf06c834e1eaeef5bc8e84d423a.1796976892.git.research@rootsys.at>
References: <cover.1796976892.git.research@rootsys.at>
 <702a1d488e303bf06c834e1eaeef5bc8e84d423a.1796976892.git.research@rootsys.at>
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
Date: Fri, 11 Dec 2026 08:42:26 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] ksmbd: Signed-off-by names corporate group instead of
  individual author
--

commit 394c42414af8e66d91a5844b615587b6b1c7c48c
Author: RootSys GmbH Research <research@rootsys.at>

> ksmbd: refuse session setup without encryption when it is mandatory
>
> ksmbd.conf(5) documents "smb3 encryption =3D mandatory" as "clients that
> do not support encryption will be denied access to all shares". The
> kernel does not do that: KSMBD_GLOBAL_FLAG_SMB2_ENCRYPTION only makes
> the server advertise the capability and set
> SMB2_SESSION_FLAG_ENCRYPT_DATA on sessions that negotiated encryption.
> A client that cannot encrypt (SMB 2.1, or SMB 3.1.1 without an
> encryption context) gets an ordinary plaintext session and can use
> every share. That includes an attacker relaying a victim's NTLM
> authentication, who chooses the dialect and NEGOTIATE contexts itself.
>
> MS-SMB2 3.3.5.5 stops such a client at SESSION_SETUP, before it
> authenticates:
>
>   If the server implements the SMB 3.x dialect family,
>   Connection.Dialect does not belong to the SMB 3.x dialect family,
>   EncryptData is TRUE, and RejectUnencryptedAccess is TRUE, the server
>   MUST fail the request with STATUS_ACCESS_DENIED.
>
>   If Connection.Dialect belongs to the SMB 3.x dialect family,
>   EncryptData is TRUE, RejectUnencryptedAccess is TRUE, and
>   Connection.ClientCapabilities does not include the
>   SMB2_GLOBAL_CAP_ENCRYPTION bit, the server MUST fail the request with
>   STATUS_ACCESS_DENIED.
>
> Do the same: when encryption is mandatory, fail every SESSION_SETUP
> with STATUS_ACCESS_DENIED on SMB 2.x, on SMB 3.0 and 3.0.2 when the
> client's NEGOTIATE did not offer SMB2_GLOBAL_CAP_ENCRYPTION, and on SMB
> 3.1.1 when no common cipher was negotiated. smb3_encryption_negotiated()
> does not tell this yet: init_smb3_0_server() and init_smb3_02_server()
> set SMB2_GLOBAL_CAP_ENCRYPTION in the server's capabilities
> unconditionally when encryption is mandatory, so it holds on SMB 3.0
> and 3.0.2 whatever the client offered. Make it require the bit in the
> client's capabilities as well. That changes its result only where the
> server set the bit and the client did not, which is when encryption is
> mandatory, and such a client now gets no session, so its other callers
> (the NTLM SEAL flag, the session key setup and the share encryption
> check) are not affected.
>
> smb3_encryption_negotiated() also holds whenever conn->cipher_type is
> set, on any dialect, and only decode_encrypt_ctxt() sets it. A 3.1.1
> NEGOTIATE that fails after its encryption context was decoded, for
> example because it has no preauth integrity context, leaves the cipher
> there, and the connection accepts another NEGOTIATE. That one inherited
> the cipher and passed the check without offering encryption, on SMB 3.0
> as well as on 3.1.1. Clear conn->cipher_type at the start of
> smb2_handle_negotiate(), as deassemble_neg_contexts() already does for
> conn->signing_negotiated.
>
> Clients that worked before are refused now where they cannot encrypt:
> for example, a cifs mount with vers=3D2.1 succeeds under "smb3 encryption
> =3D mandatory" today and fails with EACCES with this change.
>
> A guest session cannot be encrypted either: no session key comes out
> of a guest login, and 3.3.5.5.3 derives encryption keys only for a
> session that is neither anonymous nor guest. ksmbd still derived them,
> from an all-zero session key, and replaced SMB2_SESSION_FLAG_IS_GUEST
> with SMB2_SESSION_FLAG_ENCRYPT_DATA in the response. Fail a guest login
> with STATUS_ACCESS_DENIED when encryption is mandatory, as Samba does.
>
> Found with AI-assisted code review and testing.
>
> Fixes: e2f34481b24d ("cifsd: add server-side procedures for SMB3")
> Cc: stable@vger.kernel.org
> Signed-off-by: RootSys GmbH Research <research@rootsys.at>

[Severity: High]
Should Author and Signed-off-by name an individual developer rather than a
corporate group and role mailbox?

Under Documentation/process/submitting-patches.rst, the Developer's
Certificate of Origin requires certification by a single identifiable human
author, with any organizational affiliation placed in parentheses alongside
the individual name rather than in place of it.

Documentation/process/coding-assistants.rst similarly requires an identifia=
ble
human submitter to sign off on AI-assisted work, and code without a proper
sign-off cannot be merged into mainline (Documentation/process/5.Posting.rs=
t).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796976892.gi=
t.research@rootsys.at?part=3D6
