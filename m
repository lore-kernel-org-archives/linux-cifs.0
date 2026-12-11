Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796974534;
	b=0q9X6Ga+2n+wMnIsGCfxny0Tt7BbZfg6Tk0ZvCNs91RXnNVeJwTtqueqqzzyWpNarvy0
	 I+2y4nrt0OIeSibdjiE0xNq0oUmSgm1WORue8xRmekiho5bycx7WG4QkQK2gDsyP/BqRx
	 BHfkTalkwGYj5E51MEbUFV4T2l/wDKxCUexel5DVlYjLE1Q9G+N+/bLGsCFU96u6UGD9B
	 6Z/Ca+US+v1IorRF8K3bkq453IFtMzEnzksYmis8MkLHOKQjnrg5H0kyy+s0bEPyH8gYI
	 b+BMosIkvQa2mxknjSR77quW5j7bN6wCNW4bHZWcTVPKeQOgF/2WarlMJFsx5MZLB4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796974534;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=drpsBIoxuECS35k5eXJ5blLwsV3h/wWzjP1/TIKF2nk=;
	b=KU06wilGN7Ed2YCax0Bun+xqN3psZ6zncB6dxfyxidEt9kQOVvDxHLxldOhMse7aYQK2
	 AoOR5RmFC7tguqDryNnrwV9rnsZGwevZcahDUu7fnNlibxKQPJGWfm+5l3LY6ZMmUVo0e
	 Ml8O7FXRgtxYx18iZuDABPzYSKJdSC8dx9UsMaaTbDrPEtCLlVphSO+9pZIRmAI8FR0jZ
	 X2avd6amZBKQaeGaNIEtyDouUA3nBHgUzJqPjTzcSkimPuLzffeITVckFXP6v/3LE3l7M
	 3LlZ7+0h+fu8J/ufy4CymdK0h0hoQuUYXcyK0Ahvn0iY2O9Bg+I+9qbyeZnHAmq2Ucw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="XpB2Hv/1";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2ECD1606A31A
	for <linux-cifs@vger.kernel.org>; Fri, 11 Dec 2026 07:35:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XpB2Hv/1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A7AD51F0092B;
	Fri, 11 Dec 2026 07:35:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796974533;
	bh=drpsBIoxuECS35k5eXJ5blLwsV3h/wWzjP1/TIKF2nk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XpB2Hv/1okD38icV0qVYKkFUfCSRfcYLpeBhLmFhdi8ar+XVZaU16ZOVfYFc9beZR
	 ijWaRu9ww3TBJp+wV4sXdh+NPsZR47YxLOUNOLYu9rCukRZ5Zqg3JFwAYo+fLpA7/3
	 UgYZP+4ZKN5PuF2ye6s0MVnS5zDHi6+VPa/VLVb5mi9Jbb35BtcN77XN6Jfw51QwGt
	 gdWm/FfSPw8tGMqdwj7pVx18H9lpVvXwvuSJpUkEEqTY2QCftH8vLeWKtsJ17rAhoR
	 hv8I1X6gYm919XBivwoX5LI4DjiVU0/E6nP1Z4zEDh0ywGXx21CuIHbbVXnc+Vr1OE
	 n3NW8JGY+8Ckg==
Message-ID: <sashiko-outbox-262798@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 6/7] ksmbd: refuse session setup without encryption
 when it is mandatory
Reply-To: sashiko-reviews@lists.linux.dev
To: "RootSys GmbH Research" <team@rootsys.at>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <a20956efc98f9b9a3e76f06a774b88efb36352a9.1796893705.git.research@rootsys.at>
References: <cover.1796893705.git.research@rootsys.at>
 <a20956efc98f9b9a3e76f06a774b88efb36352a9.1796893705.git.research@rootsys.at>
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
Date: Fri, 11 Dec 2026 07:35:33 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] ksmbd: stale conn->cipher_type bypasses
  smb3_encryption_negotiated() check
- [High] ksmbd: Signed-off-by names corporate group instead of
  individual author
--

commit 874eead8e0b41591ec1eddc3b125b3c1ec355ad8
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
Should the Author and Signed-off-by lines name an individual developer
rather than a corporate group and role mailbox?

Under Documentation/process/submitting-patches.rst, the Developer's
Certificate of Origin requires certification by a single identifiable
human author, and Documentation/process/coding-assistants.rst notes that
only a human submitter can legally certify it for AI-assisted work.
Company affiliation can be added in parentheses alongside an individual
name instead, e.g. Individual Name (RootSys GmbH) <email>.

> diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
> index c1423783f48d3..b31df6eba03f1 100644
> --- a/fs/smb/server/smb2pdu.c
> +++ b/fs/smb/server/smb2pdu.c
> @@ -1730,11 +1730,13 @@ bool smb3_encryption_negotiated(struct ksmbd_conn=
 *conn)
>  		return false;
> =20
>  	/*
> -	 * SMB 3.0 and 3.0.2 dialects use the SMB2_GLOBAL_CAP_ENCRYPTION flag.
> -	 * SMB 3.1.1 uses the cipher_type field.
> +	 * SMB 3.0 and 3.0.2 dialects use the SMB2_GLOBAL_CAP_ENCRYPTION flag,
> +	 * which the server also sets when encryption is mandatory, so the
> +	 * client must have offered it too. SMB 3.1.1 uses the cipher_type
> +	 * field.
>  	 */
> -	return (conn->vals->req_capabilities & SMB2_GLOBAL_CAP_ENCRYPTION) ||
> -	    conn->cipher_type;
> +	return (conn->vals->req_capabilities & conn->cli_cap &
> +		SMB2_GLOBAL_CAP_ENCRYPTION) || conn->cipher_type;
>  }

[Severity: High]
Can a stale conn->cipher_type from a failed negotiate bypass
smb3_encryption_negotiated() and the mandatory-encryption check in
smb2_sess_setup()?

A client can send an SMB 3.1.1 negotiate with an
SMB2_ENCRYPTION_CAPABILITIES context that fails in
deassemble_neg_contexts(), such as by omitting
SMB2_PREAUTH_INTEGRITY_CAPABILITIES.

decode_encrypt_ctxt() has already set conn->cipher_type, and
smb2_handle_negotiate() returns an error while leaving conn->status at
KSMBD_SESS_NEW.  ksmbd_smb_negotiate_common() then allows a second
negotiate on the same connection.

Neither smb2_handle_negotiate() nor deassemble_neg_contexts() resets
conn->cipher_type, so a second negotiate selecting SMB 3.0/3.0.2 without
SMB2_GLOBAL_CAP_ENCRYPTION (or SMB 3.1.1 without an encryption context)
inherits the stale cipher.

Because smb3_encryption_negotiated() returns true for any non-zero
conn->cipher_type, an unauthenticated client bypasses the refusal in
smb2_sess_setup() and proceeds into authentication and session setup.

Resetting conn->cipher_type =3D 0 in smb2_handle_negotiate() and gating
the conn->cipher_type check on conn->dialect =3D=3D SMB311_PROT_ID would
close both paths.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796893705.gi=
t.research@rootsys.at?part=3D6
