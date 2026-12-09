Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796783527;
	b=mLdMEPIuZQFQvc8wTKNLZCOISRJFV9s448jRnfhYaYh6JqRCyOBtKlzlAtRgoKQgoiUu
	 QO9CyH+z5VtIDEBmmNbY6KX0reavQnp5RVKUvLG3VbOFOHVirqyQ9ZUIP88uXVlnnqoqa
	 b4knvefBNfrLO5BMh/Cqhf8HfaxQeopBVSIXMqaZtwnJE1gZVYw37mUvFY7eg4WXR0hmu
	 UXZPssInGjYJgjcEF6nG8nr3BDvfmzsfG7iaRIk9VU47c1TueU3bMSpfi4D12U87EwKsR
	 FIOmL0SpMY3OX6mYKdFKJRHk35AObxaGfIVuXHdmcBSrU9nqxjohG41apqWnPrTv0Sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796783527;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=dFD+Tcgyg0lC6HPBvNFGFyjbhVxd8OilVq5ac7J1tto=;
	b=gf9oHqsiWyOUTRkf6fKXqVSohuYI3PKewBYUDvpGt9gDNLcCK1XR++qtEkn53se1daFP
	 dUtg56MvQd+V8LTJBd7xwAIdNPBTObH3+TwStb/G6VA4JHBX6XeY4JDK7E4hmxEExARiW
	 nLH8Q7hFxur3m7nP6Augq/ndMscOfwGn9bj7N7URlIqUWiGqgWzHOqE2F4X1PIlZ+iE9t
	 UfmS1YR7zJeJRhrn7yUvxRbsC71F96mhU97+l2tLhS3gNPxghaaD/Kupdl2Nr3yX/1chq
	 9MiF6rQl1KImlgOWQVN+w5EJDpoJrhhqD/xCr0wFHiygnBAzPxoV/m1aK157Mj2/D3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ng5gLCVK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A589D606A31D
	for <linux-cifs@vger.kernel.org>; Wed,  9 Dec 2026 02:32:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ng5gLCVK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 36DAB1F00936;
	Wed,  9 Dec 2026 02:32:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796783527;
	bh=dFD+Tcgyg0lC6HPBvNFGFyjbhVxd8OilVq5ac7J1tto=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ng5gLCVKl1aF+qRtI6UCNkfH61iWL0FUbz2jLLAR9qjqgzOhdbyH01ImL4+C6nnY5
	 aYOwCFOcu5C5QMyAPHQuokbN0KLn9pax3AaJazxjKM30h5bUEP+caAxGiPsK56HP45
	 YbsQOJa6pFIFLh3m8O0t39jS0v9HEMAr5CZjurSkA15LY2MEGRWfM9Dk63wnlfv/Cc
	 OLp4+UjMmrlVhrXWjdEFKNpiN+4F8NXC1PhJDlBo8CchSXkekOl051kCPQRildpfdd
	 4IJROba2XGaw+v8iG+hBEdPNHYt7GyOuSUNU/0cJYsOvnsMCQSrZ3tCab7z/VaF9Zp
	 /ku7JuSJDqNtQ==
Message-ID: <sashiko-outbox-257892@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/4] ksmbd: do not derive encryption keys for guest
 sessions
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hang Nan" <nanx95726@gmail.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261209021232.197402-4-nanx95726@gmail.com>
References: <20261209021232.197402-1-nanx95726@gmail.com>
 <20261209021232.197402-4-nanx95726@gmail.com>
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
Date: Wed, 09 Dec 2026 02:32:06 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] ksmbd: redundant signing of encrypted responses in
  __handle_ksmbd_work()
- [Medium] ksmbd: missing sess->enc check in RDMA crypto paths allows
  zero-key use
- [Low] ksmbd: missing Fixes trailer for guest encryption and signing
  fix
- [Low] ksmbd: redundant SessionFlags guest check inside !guest guard
--

commit 87eaa53d6d57cf7b34dcdedf531aeb5f0769578f
Author: Hang Nan <nanx95726@gmail.com>

> ksmbd: do not derive encryption keys for guest sessions
>
> A guest session has no session key: ntlm_authenticate() skips the
> credential exchange for user_guest(), leaving sess->sess_key zeroed.
> The session setup path nevertheless derived SMB3 encryption and
> decryption keys from that all-zero key and advertised
> SMB2_SESSION_FLAG_ENCRYPT_DATA when the global flag was set.
>
> The derived key is computable by anyone who observed the negotiate
> messages (the preauth hash) and the session id in the transform header,
> so "encrypted" guest traffic was not confidential.  It also does not
> match the key a real client derives, which breaks interoperable
> use of encryption with guest access.
>
> Only derive encryption keys for non-guest sessions, as MS-SMB2
> 3.3.5.5.3 requires.  Do not set the signing requirement for guest
> sessions either, since they cannot sign, and refuse guest sessions
> outright when encryption is mandatory instead of silently downgrading
> them.  A share with encrypt-data now requires a session that actually
> has encryption keys.
>
> Signed-off-by: Hang Nan <nanx95726@gmail.com>

[Severity: Low]
This fixes a bug where guest sessions derived SMB3 encryption keys from
an all-zero session key and set sess->sign when
SMB2_NEGOTIATE_SIGNING_REQUIRED was requested.  Should this include:

  Fixes: ac090d9c90b0 ("ksmbd: fix guest connection failure with nautilus")

> diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
> index 6a2bd76b62b00..0640e0897a873 100644
> --- a/fs/smb/server/smb2pdu.c
> +++ b/fs/smb/server/smb2pdu.c

[ ... ]

> @@ -2441,14 +2454,15 @@ static int ntlm_authenticate(struct ksmbd_work *w=
ork,
>  		return 0;
>  	}
> =20
> -	if ((rsp->SessionFlags !=3D SMB2_SESSION_FLAG_IS_GUEST_LE &&
> -	     (conn->sign || server_conf.enforced_signing)) ||
> -	    (req->SecurityMode & SMB2_NEGOTIATE_SIGNING_REQUIRED)) {
> +	if (!guest &&
> +	    ((rsp->SessionFlags !=3D SMB2_SESSION_FLAG_IS_GUEST_LE &&
> +	      (conn->sign || server_conf.enforced_signing)) ||
> +	     (req->SecurityMode & SMB2_NEGOTIATE_SIGNING_REQUIRED))) {
>  		sess->sign =3D true;
>  		sess->sign_required =3D true;
>  	}

[Severity: Low]
Is the inner rsp->SessionFlags !=3D SMB2_SESSION_FLAG_IS_GUEST_LE check
redundant now that the whole condition is guarded by !guest?

guest already checks rsp->SessionFlags =3D=3D SMB2_SESSION_FLAG_IS_GUEST_LE
in ntlm_authenticate(), and krb5_authenticate() never sets that flag.
Both conditionals can be simplified to check !guest alongside
conn->sign || server_conf.enforced_signing || (req->SecurityMode &
SMB2_NEGOTIATE_SIGNING_REQUIRED).

> -	if (smb3_encryption_negotiated(conn) &&
> +	if (!guest && smb3_encryption_negotiated(conn) &&
>  			!(req->Flags & SMB2_SESSION_REQ_FLAG_BINDING)) {
>  		conn->ops->generate_encryptionkey(conn, sess);
>  		sess->enc =3D true;

[Severity: Medium]
Does leaving sess->sign true alongside sess->enc cause
__handle_ksmbd_work() to sign every encrypted response before encrypting
it?

Since commit "ksmbd: enforce mandatory encryption and keep required
signing" only clears sess->sign under global mandatory encryption,
per-share encryption with required signing leaves both flags set.

Unlike smb2_send_interim_resp(), __handle_ksmbd_work() does not guard
signing with !work->encrypted:

fs/smb/server/server.c:__handle_ksmbd_work() {
	...
	sign_rsp =3D work->sess &&
		   (work->sess->sign ||
		    smb3_11_final_sess_setup_resp(work) ||
		    conn->ops->is_sign_req(work, command));
	...
}

Every encrypted response therefore runs ksmbd_sign_smb3_pdu() over all
response iovecs right before encrypt_resp() AEAD-encrypts the same
payload, hurting throughput on large SMB2_READ responses.  Guarding
sign_rsp with !work->encrypted avoids the redundant pass.

[Severity: Medium]
Can smb2_prep_rdma_read() and smb2_write_rdma() still pass a guest
session's all-zero encryption keys to ksmbd_crypt_rdma()?

Guest and anonymous sessions now stay SMB2_SESSION_VALID with sess->enc
false and zeroed smb3encryptionkey and smb3decryptionkey.  However,
smb2_prep_rdma_read() and smb2_parse_rdma_write_transform() only check
work->encrypted and conn->rdma_transform_ids, not work->sess->enc.

On an SMB 3.1.1 RDMA connection with RDMA encryption negotiated, a peer
with authenticated session A and guest session B can send an encrypted
compound under session A's transform header.

Command 1 sets work->tcon on A, and a related SMB2_SESSION_SETUP moves
work->sess to B because ksmbd_check_transform_session() skips the
SessionId check for SMB2_FLAGS_RELATED_OPERATIONS.  A related
SMB2_CREATE and RDMA READ/WRITE then use B's all-zero key.

That breaks RDMA payload confidentiality and integrity and lets the
guest session access files through session A's tree connection.
Checking work->sess && work->sess->enc in smb2_prep_rdma_read() and
smb2_parse_rdma_write_transform() would close this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209021232.1974=
02-1-nanx95726@gmail.com?part=3D3
