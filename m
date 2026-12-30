Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798618564;
	b=HXba/C5OLS1GZ/kX4Tf4hNkjjG48syynzA+Pa7DKDvieuQ/UR6ULuwrlR0x6IYMRI3Yh
	 zJqki2uGiqif65ERXw85o9yoTIqACM991a/T15nzIx2DtdCyYpZLXXWZqezE1rYXWhumm
	 ps6hmq2xZGOgn3EtwVJrutgUi3XwHc5KNjDnduEB/LGFFa2hryN0/bLdM93gLDydIL3sG
	 iUqaucjExgHxGGfiDMM1+0s+ziIL6zvH/fI7j3dc+NGgYY8LuOnxbYh+joT01GsHP26Hs
	 oWTnjTJ2izjUqIK8ctjKEl28OpFmVNicQpD9kNd42wbMCRyb5242mnvSB2hQnBzM/QQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798618564;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/OowqvBTR/erdSZyUz7yNhxy/31uYNU8pVhLECYBgmI=;
	b=Wh7EDdu3YbuEVBIvIu7PS9eRgeoZ5R0SZESFUHyht0ikk1RyYyxDbc+DEmbGF9u2R19K
	 XCG0c2xMiJdKLIfCL4XYDbmo9FJjPgg4viHdsAogupaEP4B3wnegwsMYw4NkEO24lVe9A
	 fIFfQpiVWOv280UYxqrPqVBxcYasa1jlL7jbZ0yeBJGXaXxl86cpooa/Gx2YE11tok74R
	 7hPM6un4jEAg7hWXUkirVoKX+DkWiiXk8dak1KO6tKcbDBKsRX3F8zd3PlqRiMmyjxm7y
	 fAEwBuFPqtA7zcwl/ojqE6sX3oE1113PIXg2IcACjXxmXIBFwXdMfBTI9z3slYpAc5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AmkkLwGL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4117606A31F
	for <linux-cifs@vger.kernel.org>; Wed, 30 Dec 2026 08:16:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AmkkLwGL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 41A691F000D9;
	Wed, 30 Dec 2026 08:16:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798618564;
	bh=/OowqvBTR/erdSZyUz7yNhxy/31uYNU8pVhLECYBgmI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=AmkkLwGLlWtwu/xIQ3Jx5nQyMuXbAVkL/6VxrR2GIBGP0Z1zSwecELlaBHjeFX8NL
	 nUQj8A3hoRopgfIZGfMeoyHtmx+pC0kdgezKknfBNFkEm4D3eRkFyHcOm3LA8aL4SR
	 EiYQSBCUfItgOe4wjuITedcG0ptAggiEIU0BgK2g5zm4GqgYGra7rhdJCoXCMNfGTZ
	 kpgf9iu/EQt09efAbzqzg7qyRuwbN+I/x40orqoHW0gXcLXBWs3aNSkuToU3dDg0LQ
	 qgQ50FiQnvqteiNoVUbCCWQeI4eBRqyBRFfARqcg8uQcqd7KD+1LlAqflciHOKU+R1
	 nvu7z8z2+gnJw==
Message-ID: <sashiko-outbox-292464@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 3/4] ksmbd: do not derive encryption keys for guest
 sessions
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hang Nan" <nanx95726@gmail.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261230075328.247600-4-nanx95726@gmail.com>
References: <20261230075328.247600-1-nanx95726@gmail.com>
 <20261230075328.247600-4-nanx95726@gmail.com>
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
Date: Wed, 30 Dec 2026 08:16:03 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] ksmbd: guest/anonymous setup overwrites SessionFlags with
  ENCRYPT_DATA
- [High] ksmbd: related SESSION_SETUP in encrypted compound bypasses
  encryption
- [Medium] ksmbd: premature sess->sign and uninitialized channel key
  publication
--

commit 91ee9012969d2d7e8c4e3f8afbc7b2a6f1e0eef3
Author: Hang Nan <nanx95726@gmail.com>

ksmbd: do not derive encryption keys for guest sessions

This commit skips SMB3 encryption key derivation for guest and anonymous
sessions, sets the corresponding SessionFlags in NTLM and Kerberos setup,
and checks sess->enc before tree connects to encrypted shares and RDMA
transform operations.

> diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
> index eb42f56a17111..4369b9697487d 100644
> --- a/fs/smb/server/smb2pdu.c
> +++ b/fs/smb/server/smb2pdu.c

[ ... ]

> @@ -2617,7 +2629,7 @@ static int ntlm_authenticate(struct ksmbd_work *wor=
k,
>  		goto out;
>  	}
> =20
> -	if ((rsp->SessionFlags !=3D SMB2_SESSION_FLAG_IS_GUEST_LE &&
> +	if ((!guest &&
>  	     (conn->sign || server_conf.enforced_signing)) ||
>  	    (req->SecurityMode & SMB2_NEGOTIATE_SIGNING_REQUIRED)) {
>  		sess->sign =3D true;

[Severity: Medium]
Can setting sess->sign here race with a pipelined request before signing
keys are derived?

Both ntlm_authenticate() and krb5_authenticate() store sess->sign =3D true
before register_session_channel() and generate_signingkey() run (and
before encryption may clear sess->sign).  register_session_channel() then
allocates struct channel with kmalloc_obj() without zeroing
chann->smb3signingkey and immediately publishes it in
sess->ksmbd_chann_list:

CPU0 (SESSION_SETUP)          CPU1 (SMB2_ECHO)
ntlm_authenticate()
  sess->sign =3D true
  register_session_channel()
    chann =3D kmalloc_obj(...)
    xa_store(..., chann)
                              smb2_check_user_session()
                                /* keeps IN_PROGRESS work->sess */
                              __handle_ksmbd_work()
                                if (work->sess->sign)
                                  smb3_set_sign_rsp()  <-- uninit key read
  generate_signingkey()
    memcpy(chann->smb3signingkey, ...)

This data race lets smb3_set_sign_rsp() (or smb3_check_sign_req() on a
signed request) use 16 bytes of uninitialized slab memory from
chann->smb3signingkey, producing invalid wire signatures or spurious
STATUS_ACCESS_DENIED errors.  Multichannel binding on an already-valid
session hits the same window between register_session_channel() and
generate_signingkey().

Deriving the signing key into a zero-initialized channel before
xa_store() publishes it, and publishing the final sess->sign value with
release/acquire ordering after generate_signingkey(), would close this
window.

> @@ -2625,9 +2637,17 @@ static int ntlm_authenticate(struct ksmbd_work *wo=
rk,
>  	}
> =20
>  	if (smb3_encryption_negotiated(conn) &&
> -			!(req->Flags & SMB2_SESSION_REQ_FLAG_BINDING)) {
> -		conn->ops->generate_encryptionkey(conn, sess);
> -		sess->enc =3D true;
> +	    !(req->Flags & SMB2_SESSION_REQ_FLAG_BINDING)) {
> +		if (!guest) {
> +			conn->ops->generate_encryptionkey(conn, sess);
> +			/*
> +			 * Publish sess->enc only after
> +			 * generate_encryptionkey() has written the key
> +			 * buffers; readers pair this with
> +			 * smp_load_acquire() in ksmbd_get_encryption_key().
> +			 */
> +			smp_store_release(&sess->enc, true);
> +		}
>  		if (server_conf.flags & KSMBD_GLOBAL_FLAG_SMB2_ENCRYPTION) {
>  			rsp->SessionFlags =3D SMB2_SESSION_FLAG_ENCRYPT_DATA_LE;
>  			sess->enc_required =3D true;

[Severity: High]
Should setting rsp->SessionFlags to SMB2_SESSION_FLAG_ENCRYPT_DATA_LE
and clearing sess->sign be guarded by if (!guest) here and in
krb5_authenticate()?

When KSMBD_GLOBAL_FLAG_SMB2_ENCRYPTION is enabled, this block still runs
for guest and anonymous sessions even though sess->enc remains false.
It overwrites SMB2_SESSION_FLAG_IS_GUEST_LE or SMB2_SESSION_FLAG_IS_NULL_LE
on a keyless session, hiding the guest/anonymous fallback from SMB3
clients and advertising encryption without keys, and clears sess->sign
even when the client set SMB2_NEGOTIATE_SIGNING_REQUIRED.

[ ... ]

> @@ -10174,6 +10216,14 @@ static int smb2_prep_rdma_read(struct ksmbd_work=
 *work,
>  	    !(conn->rdma_transform_ids & BIT(SMB2_RDMA_TRANSFORM_ENCRYPTION)))
>  		return 0;
> =20
> +	/*
> +	 * The transform was decrypted with the session in the transform
> +	 * header, but a related operation can have replaced work->sess.
> +	 * Never use the result with a session that has no encryption keys.
> +	 */
> +	if (!work->sess || !work->sess->enc)
> +		return -EACCES;

[Severity: High]
Can a related SMB2_SESSION_SETUP inside an encrypted compound still
bypass enc_required and downgrade the compound response to plaintext
outside the RDMA paths?

ksmbd_check_transform_session() skips the SessionId check when
SMB2_FLAGS_RELATED_OPERATIONS is set, so a related SMB2_SESSION_SETUP
inside an encrypted compound can replace work->sess with a keyless guest
or anonymous session (or NULL on error) while work->encrypted stays true.

Subsequent related commands on that keyless session, such as
SMB2_TREE_CONNECT to a share without KSMBD_SHARE_FLAG_ENCRYPT_DATA, then
bypass work->sess->enc_required in __process_request() (which only checks
it when !work->encrypted) and smb2_tree_connect() (which only checks
!sess->enc for per-share encryption).

At send: in __handle_ksmbd_work(), work->sess && work->sess->enc is then
false, so encrypt_resp() is skipped and the entire compound response,
including earlier responses for the original encrypted session such as
SMB2_READ data, is sent in plaintext.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230075328.2476=
00-1-nanx95726@gmail.com?part=3D3
