Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796783745;
	b=NPVzPQp/HO0t3dH3vPH7kOeYOMEUsLaZUm5i+aaPDH3/uYJsKHEbmQ9b3Bl1SlZXg15y
	 MWg5OghPS3r2+ulPCBcBULXnbVL8+dk8sSB5U9blyr1cnnmnyoVGtRspzD47w3K12JE0v
	 00geB/lZqFw2ZNoJn0aT3zlEyRAtwlvLx6sIfIBPnZsYeO5QrIQIOKtxt73jXsvK/Rsst
	 UfJWk/FZSihrB2NGxwWhFrO2lWZb2uDiwZ1FQYfqUISHr/3cBn80oPNlrr8gIdYbMwUHo
	 yISgxdwza9jx0zWe1qIZEnjNjmMW24lx1x7hhIxVpyduyzBo5F1Vn9L+U+Hgoik8pWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796783745;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=fraoF5j1Eq7OVO60k0wMp6Hq2ozl6ZhXG4znyNW2j50=;
	b=sBjwuG1yy7r8IsrdZ/rZi29uykSYKP/WfQVQNpC17/LXJBrrOH4VE/SXVGbRj9INJQQO
	 ymqBFsZacoovGU9ULaOj3DbzUKNeMLKIHbf9FvPTUHHj191WncsmRnBcuUAyBUHHALem/
	 oktZgLQfcy8wEhNkVqVMuFSE30brpKUkNIHKdeYyDJXnD9TxEmf4TyCaGmUtSN4EXBz04
	 6tDp0Ydt5XElXoIhrrQPmHDUZbv0sKFmDbfXRFFjxS5e7LEh7CCeHX5CaVCJIirsUQ7Hf
	 y5elaFRxfUrRciMgd2vAyB28QU1QFsXcyf1zZTPsCwFqY0liPhMJ14dHItrxpX5T1pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WQrtYsgw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 359E9606A32D
	for <linux-cifs@vger.kernel.org>; Wed,  9 Dec 2026 02:35:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WQrtYsgw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BF4A31F00A06;
	Wed,  9 Dec 2026 02:35:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796783744;
	bh=fraoF5j1Eq7OVO60k0wMp6Hq2ozl6ZhXG4znyNW2j50=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WQrtYsgwB2s4URrrD33nJP9EA0wnvr4ddAVgvRVnTsNLxjKs7ucBkJMDQVWK8ttqm
	 yDH3pacw3nOoC/ImoStjytbPwgbzaCVAFMhlda93NZ/74Ndbxw09Ca/3X6FPbTYtPp
	 Pj1R1zZ73sJBsfm4fMlXeMk2hy/RlrmCO2RYjBxVrsapZxIEkt+UaLbczCLK9yYQGB
	 XdGwZpGzLuEswZVM5L+m1kZIElTjPjaj7PwdZIKyLePZWlXvjh1CYGlFN8ydGtOWxU
	 kYNKAq+hixuraIZf2DzmR/LU9yww3zAqyVLqRJnBLgtdI9eBHO2R/xzsu6YO8AvmOL
	 HSMAbj6MKuJmw==
Message-ID: <sashiko-outbox-257893@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/4] ksmbd: enforce mandatory encryption and keep
 required signing
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hang Nan" <nanx95726@gmail.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261209021232.197402-2-nanx95726@gmail.com>
References: <20261209021232.197402-1-nanx95726@gmail.com>
 <20261209021232.197402-2-nanx95726@gmail.com>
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
Date: Wed, 09 Dec 2026 02:35:44 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] ksmbd: __handle_ksmbd_work() lacks !work->encrypted guard for
  signing
- [Medium] ksmbd: late enc_required check in smb2_sess_setup()
  expires/unregisters sess
- [Medium] ksmbd: smb2_sess_setup() skips smb2_sess_encrypted_req() for
  enc_required
- [Medium] ksmbd: missing smp_load_acquire() on sess->state in
  smb2_check_user_session()
- [Low] ksmbd: missing Fixes trailer on security bug-fix commit
--

commit 81194ef77d6ba7b03b4f1d3e88ec2bdc2bca7944
Author: Hang Nan <nanx95726@gmail.com>

> ksmbd: enforce mandatory encryption and keep required signing
>
> smb3_encryption_negotiated() only reports whether a cipher was
> negotiated.  It does not mean that this session must be encrypted, but
> the session setup code treated it that way: whenever it was true,
> sess->sign was cleared, and SMB2_SESSION_FLAG_ENCRYPT_DATA was only
> written into the response when the global encryption flag was set.
>
> The mandatory state was never recorded, so the receive path only
> enforced signing when sess->sign was true and never enforced session
> encryption at all.  A client that requested signing (or an
> administrator using "server signing =3D mandatory") therefore ended up
> with a session that neither required signatures nor rejected plaintext
> requests, even with "smb3 encryption =3D mandatory".  An on-path attacker
> could strip SMB2_FLAGS_SIGNED and modify a request, or inject plaintext
> requests into a session that was supposed to be encrypted.
>
> Track the mandatory state in sess->enc_required, keep the negotiated
> signing requirement when encryption is not mandatory, and reject
> plaintext requests for an encryption-required session.  Binding
> SESSION_SETUP is exempt from the encryption check because it is signed
> but not encrypted; a non-binding SESSION_SETUP (reauthentication) is
> checked in smb2_sess_setup().
>
> Signed-off-by: Hang Nan <nanx95726@gmail.com>

[Severity: Low]
This fixes security bugs in SMB3 session encryption and signing
enforcement.  Should it include:

  Fixes: 37ba7b005a7a ("ksmbd: set SMB2_SESSION_FLAG_ENCRYPT_DATA when enfo=
rcing data encryption for this share")
  Fixes: e2f34481b24d ("cifsd: add server-side procedures for SMB3")

[ ... ]

> diff --git a/fs/smb/server/server.c b/fs/smb/server/server.c
> index a376e2bed59b7..9b0dd394746fc 100644
> --- a/fs/smb/server/server.c
> +++ b/fs/smb/server/server.c
> @@ -203,10 +203,21 @@ static int __process_request(struct ksmbd_work *wor=
k, struct ksmbd_conn *conn,
>  	}
> =20
>  	signed_req =3D conn->ops->is_sign_req && conn->ops->is_sign_req(work, c=
ommand);
> -	if (work->sess && work->sess->sign && !work->encrypted &&
> -	    !signed_req) {
> -		conn->ops->set_rsp_status(work, STATUS_ACCESS_DENIED);
> -		return SERVER_HANDLER_ABORT;
> +	if (work->sess && !work->encrypted) {
> +		/*
> +		 * A session established with mandatory encryption must not
> +		 * accept plaintext requests.  SESSION_SETUP is exempt here:
> +		 * a binding request is signed but not encrypted, and a
> +		 * reauthentication request is checked in smb2_sess_setup().
> +		 */
> +		if (work->sess->enc_required && command !=3D SMB2_SESSION_SETUP_HE) {
> +			conn->ops->set_rsp_status(work, STATUS_ACCESS_DENIED);
> +			return SERVER_HANDLER_ABORT;
> +		}
> +		if (work->sess->sign && !signed_req) {
> +			conn->ops->set_rsp_status(work, STATUS_ACCESS_DENIED);
> +			return SERVER_HANDLER_ABORT;
> +		}
>  	}

[Severity: Medium]
Can a pipelined plaintext SMB2_CANCEL race with session setup completion
and read a stale work->sess->enc_required =3D=3D false on weakly-ordered
architectures?

smb2_sess_setup() publishes sess->enc_required with
smp_store_release(&sess->state, SMB2_SESSION_VALID), but
smb2_check_user_session() reads work->sess->state with a plain load
instead of smp_load_acquire().  For SMB2_CANCEL, both
smb2_validate_credit_charge() and smb2_check_sequence_number() return
early without taking conn->credits_lock, so no lock or acquire barrier
orders the two loads:

CPU0                                    CPU1
smb2_sess_setup()
  ntlm_authenticate()
    sess->enc_required =3D true
  smp_store_release(&sess->state,
                    SMB2_SESSION_VALID)
                                        smb2_check_user_session()
                                          if (work->sess->state !=3D
                                              SMB2_SESSION_VALID)
                                        __process_request()
                                          if (work->sess->enc_required)
                                            <-- sees false, bypasses check

This is also a data race against smp_store_release(&sess->state,
SMB2_SESSION_VALID) for any pipelined command.  Replacing the plain loads
of work->sess->state in smb2_check_user_session() with
smp_load_acquire(&work->sess->state) pairs with the release store.

> diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
> index 44b4f4b277e25..f9c242caf8647 100644
> --- a/fs/smb/server/smb2pdu.c
> +++ b/fs/smb/server/smb2pdu.c
> @@ -2452,13 +2452,15 @@ static int ntlm_authenticate(struct ksmbd_work *w=
ork,
>  			!(req->Flags & SMB2_SESSION_REQ_FLAG_BINDING)) {
>  		conn->ops->generate_encryptionkey(conn, sess);
>  		sess->enc =3D true;
> -		if (server_conf.flags & KSMBD_GLOBAL_FLAG_SMB2_ENCRYPTION)
> +		if (server_conf.flags & KSMBD_GLOBAL_FLAG_SMB2_ENCRYPTION) {
>  			rsp->SessionFlags =3D SMB2_SESSION_FLAG_ENCRYPT_DATA_LE;
> -		/*
> -		 * signing is disable if encryption is enable
> -		 * on this session
> -		 */
> -		sess->sign =3D false;
> +			sess->enc_required =3D true;
> +			/*
> +			 * Encryption covers every request of this session,
> +			 * so signing is redundant.
> +			 */
> +			sess->sign =3D false;
> +		}
>  	}

[Severity: High]
Does keeping sess->sign true alongside sess->enc here (and in
krb5_authenticate()) cause __handle_ksmbd_work() to sign every encrypted
response?

When global encryption is not mandatory, both sess->enc and sess->sign
now remain true on sessions with required signing, such as per-share
encryption or client-requested encryption with mandatory signing.  Unlike
smb2_send_interim_resp(), __handle_ksmbd_work() does not guard signing
with !work->encrypted:

fs/smb/server/server.c:__handle_ksmbd_work() {
    ...
	sign_rsp =3D work->sess &&
		   (work->sess->sign ||
		    smb3_11_final_sess_setup_resp(work) ||
		    conn->ops->is_sign_req(work, command));
    ...
}

As a result, every encrypted response (including large SMB2_READ
payloads) takes sess->chann_lock, sets SMB2_FLAGS_SIGNED, and runs a
full-payload smb3_set_sign_rsp() pass right before encrypt_resp()
AEAD-encrypts it, and encrypted compound prefixes are also re-signed in
smb2_send_interim_compound_prefix().  That violates MS-SMB2 3.3.4.1.1
and adds heavy redundant signing and lock overhead to the encrypted I/O
path.  Guarding sign_rsp with !work->encrypted avoids this regression.

[ ... ]

> @@ -2896,6 +2900,17 @@ int smb2_sess_setup(struct ksmbd_work *work)
>  	work->sess =3D sess;
>  	installed =3D true;
> =20
> +	/*
> +	 * A non-binding SESSION_SETUP (reauthentication) must not travel in
> +	 * plaintext once the session requires encryption.  Binding requests
> +	 * are signed but not encrypted and are handled above.
> +	 */
> +	if (sess->enc_required && !work->encrypted &&
> +	    !(req->Flags & SMB2_SESSION_REQ_FLAG_BINDING)) {
> +		rc =3D -EKEYREJECTED;
> +		goto out_err;
> +	}
> +
>  	negblob_off =3D le16_to_cpu(req->SecurityBufferOffset);
>  	negblob_len =3D le16_to_cpu(req->SecurityBufferLength);
>  	if (negblob_off < offsetof(struct smb2_sess_setup_req, Buffer)) {

[Severity: Medium]
Does jumping to out_err with sess still non-NULL expire or unregister
the session when rejecting a signed plaintext reauthentication?

This check runs after smb2_sess_setup() has already switched a
Kerberos-expired session's state to SMB2_SESSION_IN_PROGRESS and
installed work->sess =3D sess.  Because sess is not put and cleared to NULL
before goto out_err (as the protection check just above does), out_err
unregisters a Kerberos-expired session via ksmbd_session_unregister()
(tearing down its tree connects and open files) and forcibly expires an
active SMB2_SESSION_VALID session.

Leaving sess non-NULL can also trigger the 5-second ssleep(5) delay and
NEED_RECONNECT transition under conn->srv_mutex when
KSMBD_USER_FLAG_DELAY_SESSION is set, and drops an inherited prev_sess in
compound requests.  Moving this check into the non-binding else branch
before mutating sess->state, with ksmbd_user_session_put(sess) and
sess =3D NULL before goto out_err, avoids these state corruptions.

[Severity: Medium]
Can a related SMB2_SESSION_SETUP chained inside a compound encrypted
under another session bypass this enc_required check?

On a multi-session connection, ksmbd_check_transform_session() allows a
chained SMB2_FLAGS_RELATED_OPERATIONS command to carry a different
SessionId than the outer transform, and ksmbd_smb2_check_message() only
rejects binding SESSION_SETUP in compounds.  Because work->encrypted is
set from the first session's transform, a signed non-binding
SESSION_SETUP for an enc_required session passes without being encrypted
under its own key, and after work->sess is replaced,
__handle_ksmbd_work() encrypts the whole compound response with the
target session's key instead of the first command's session key.

Checking !smb2_sess_encrypted_req(work, sess) instead of !work->encrypted
matches the check just above and ensures the outer transform belongs to
sess.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209021232.1974=
02-1-nanx95726@gmail.com?part=3D1
