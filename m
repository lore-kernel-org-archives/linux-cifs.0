Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797087860;
	b=L/5d6/NY5EsNPOiIFQ+wXHR7lRAaHqOTpaa/gj7h9df3awynu5tpHxCEgmmWWyBsKiSZ
	 C59QEHVtG5HYoCaNaVSGwK/yTZ7gBG7BltERRUJ+DoJaKuMMJfYP+9gBtx/38L7lHbiHX
	 NhiAnZa21231OmvDcQjkG6gttIfl+QYb0wMn1RTA3N7WMbZfYq25qWTUvWHdmEqWb9f3s
	 te3yxyomN23HF1WaukmkdjpFfI9LKoqirZxJxxem0ky5iGvLBykNYrJnyf5t0D+dTOnDC
	 ErBvCNm4Vdlc8el0BVk1myqBkJrFpahkd214gtCU9AAKeZFV/6sflYLoClbW8Nhn4UQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797087860;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=nD0ze3FZrzuojWyFRfEHGZM8c24+WN2jNUVgTCwGM+k=;
	b=J0MJuTCI+W41QzEs/JPLb6TdTD4W48F8q7+AaCVXlWqgWi3IcFUCeGbpaivzP1YLJCcW
	 kj+zeZp1p4LP1HThx8u1gj2+cc5q5LDsM+5F9O3km3fcQQbt2OELOOFP5w+UZfeuzIoT7
	 1afaXwdxgC48f1nUXB5SlsJ0BZmliGmJjwXQqOZoXGZs7r/pLzbortBh/GhOf1UO8bCSM
	 oWUlfHtntKrzomEgLHnO9ekEQDGyZD6aGPRE/Euup8snXzskxkBe/MDwu9AUa1iUfSSZd
	 IwiXf7w+LZ3V5TVwez9SVlpfMV1vDCR5bvqRK8Hn8+9QDO9d51QgTz7X+CTQ27O7z6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RVVFeJzv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D04A606A31A
	for <linux-cifs@vger.kernel.org>; Sat, 12 Dec 2026 15:04:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RVVFeJzv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 526981F00936;
	Sat, 12 Dec 2026 15:04:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797087860;
	bh=nD0ze3FZrzuojWyFRfEHGZM8c24+WN2jNUVgTCwGM+k=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RVVFeJzvLj0VXbZa2dBc5nfDpqcVLdsUtTgoANEHs1kfICUcJ6n0L1n3ToLMYHOxf
	 20UNGznwFHFrnVQzxAD7laf07p2I+4BzLP9+2LlOQsVePMedNpdw6sMkdAc3dBe5A+
	 x+/CcHT+v2iPfpoaxvxWdilYL9UmgICEOcfdKdoR5vvwV9+DfNUmw0/nk+9KRExNNM
	 3YUsTPVVtm+MIzantj/vsT3xuT0mRZO4xORUN+pU6A4/WqLElu4UN7hiOsl8o2BcTm
	 NEgopDwyAokFnx4zdUAnQybZQ+kXOygNAqnKmbbFLEYUc/bq70JK/ntTVjfC1EP8oV
	 aLmM2YGOFWkaw==
Message-ID: <sashiko-outbox-265695@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/4] ksmbd: enforce mandatory encryption and keep
 required signing
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hang Nan" <nanx95726@gmail.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261212144119.40247-2-nanx95726@gmail.com>
References: <20261212144119.40247-1-nanx95726@gmail.com>
 <20261212144119.40247-2-nanx95726@gmail.com>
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
Date: Sat, 12 Dec 2026 15:04:19 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] ksmbd: plaintext SMB2_CANCEL and SMB2_ECHO rejected on
  encrypted sessions
- [Medium] ksmbd: smb2_sess_setup() blocks two-round reauth of expired
  encrypted sessions
- [Medium] ksmbd: smb2_check_user_session() skips smp_load_acquire on
  expired Kerberos
--

commit 716bf841d24b0ea41833eb35faceb7492bf798b1
Author: Hang Nan <nanx95726@gmail.com>

ksmbd: enforce mandatory encryption and keep required signing

This commit tracks mandatory session encryption in sess->enc_required,
rejects plaintext requests for encryption-required sessions, and preserves
sess->sign when encryption is negotiated but not mandatory.

> diff --git a/fs/smb/server/server.c b/fs/smb/server/server.c
> index a376e2bed59b7..ea099dd0ac879 100644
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
Can this reject plaintext SMB2_CANCEL and SMB2_ECHO requests that carry a
valid SessionId?

For SMB2_CANCEL, aborting here skips smb2_cancel(), which leaves
work->send_no_response at 0.  __handle_ksmbd_work() then transmits an
unsolicited STATUS_ACCESS_DENIED reply, violating MS-SMB2 3.3.5.16; the same
happens for unsigned SMB2_CANCEL now that sess->sign is kept on
optional-encryption sessions.

For SMB2_ECHO, smb2_check_user_session() attaches work->sess only to handle
optional signing, so rejecting it here makes a valid SessionId fail with
STATUS_ACCESS_DENIED while SessionId 0 or a stale SessionId still succeeds.

[ ... ]

> diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
> index 876b15ac990a9..cebec41fc4a08 100644
> --- a/fs/smb/server/smb2pdu.c
> +++ b/fs/smb/server/smb2pdu.c

[ ... ]

> @@ -1222,7 +1232,7 @@ int smb2_check_user_session(struct ksmbd_work *work)
>  			work->sess =3D ksmbd_session_lookup_all_states(conn, sess_id);
>  		if (work->sess) {
>  			if (!smb2_session_kerberos_expired(work->sess) &&
> -			    work->sess->state !=3D SMB2_SESSION_VALID) {
> +			    smb2_session_state(work->sess) !=3D SMB2_SESSION_VALID) {
>  				ksmbd_user_session_put(work->sess);
>  				work->sess =3D NULL;
>  			}

[ ... ]

> @@ -1267,13 +1277,13 @@ int smb2_check_user_session(struct ksmbd_work *wo=
rk)
>  			return smb2_session_expired_cmd_allowed(cmd) ?
>  				1 : -EKEYEXPIRED;
>  		}
> -		if (work->sess->state !=3D SMB2_SESSION_VALID) {
> +		if (smb2_session_state(work->sess) !=3D SMB2_SESSION_VALID) {
>  			/*
>  			 * Keep the reference for an encrypted request so the caller can
>  			 * return STATUS_USER_SESSION_DELETED encrypted with the old key.
>  			 */
>  			if (work->encrypted &&
> -			    work->sess->state =3D=3D SMB2_SESSION_EXPIRED &&
> +			    smb2_session_state(work->sess) =3D=3D SMB2_SESSION_EXPIRED &&
>  			    work->sess->enc)
>  				return -ENOENT;
>  			ksmbd_user_session_put(work->sess);

[Severity: Medium]
Does calling smb2_session_kerberos_expired() before smb2_session_state()
bypass the smp_load_acquire() barrier on the expired-Kerberos paths?

In both the SMB2_ECHO_HE check and the main lookup path, a true return from
smb2_session_kerberos_expired() skips smb2_session_state().  Inside
smb2_session_kerberos_expired(), cmpxchg(&sess->state, SMB2_SESSION_VALID,
SMB2_SESSION_EXPIRED) fails when sess->state is already SMB2_SESSION_EXPIRED
(or still SMB2_SESSION_IN_PROGRESS), which provides no acquire ordering, yet
the helper still returns true:

CPU0                              CPU1
smb2_sess_setup()
  sess->enc_required =3D true;
  smp_store_release(&sess->state,
                    SMB2_SESSION_VALID);
                                  /* another worker expires sess->state */
                                  smb2_check_user_session()
                                    smb2_session_kerberos_expired()
                                      cmpxchg() fails (no acquire)
                                      return true;
                                  __process_request()
                                    if (work->sess->enc_required)
                                      <-- may read stale false

On weakly ordered architectures, __process_request() can then observe stale
work->sess->enc_required or uninitialized keys, allowing a plaintext request
on a mandatory-encryption session or signing/encrypting the expired reply
with uninitialized keys.

[ ... ]

> @@ -3000,6 +3014,23 @@ int smb2_sess_setup(struct ksmbd_work *work)
>  			goto out_err;
>  		}
> =20
> +		/*
> +		 * A reauthentication must not travel in plaintext once the
> +		 * session requires encryption.  Check before changing the
> +		 * session state or installing it into the work: rejecting a
> +		 * request after that would make out_err() unregister a live
> +		 * session.  smb2_sess_encrypted_req() also verifies that the
> +		 * transform belongs to this session, so a related compound
> +		 * cannot borrow another session's encryption.
> +		 */
> +		if (sess->enc_required &&
> +		    !smb2_sess_encrypted_req(work, sess)) {
> +			rc =3D -EKEYREJECTED;
> +			ksmbd_user_session_put(sess);
> +			sess =3D NULL;
> +			goto out_err;
> +		}
> +
>  		if (work->session_setup_reauth)
>  			WRITE_ONCE(sess->state, SMB2_SESSION_IN_PROGRESS);

[Severity: Medium]
Will two-round NTLM reauthentication of an expired session fail when
sess->enc_required is set?

Round 1 (NtLmNegotiate) arrives encrypted while sess->state is
SMB2_SESSION_EXPIRED, passes this check, and transitions sess->state to
SMB2_SESSION_IN_PROGRESS.  For round 2 (NtLmAuthenticate), a plaintext
request is now rejected here with -EKEYREJECTED, while an encrypted request
is rejected during decryption because ksmbd_get_encryption_key() only
accepts SMB2_SESSION_VALID or SMB2_SESSION_EXPIRED sessions:

fs/smb/server/auth.c:ksmbd_get_encryption_key() {
	...
	sess =3D ksmbd_session_lookup_all_states(work->conn, ses_id);
	if (sess && (!sess->enc ||
		     (sess->state !=3D SMB2_SESSION_VALID &&
		      sess->state !=3D SMB2_SESSION_EXPIRED))) {
		ksmbd_user_session_put(sess);
		sess =3D NULL;
	}

When that lookup returns NULL, smb3_decrypt_req() fails and
__handle_ksmbd_work() aborts the connection, leaving no way for round 2 to
complete.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212144119.4024=
7-1-nanx95726@gmail.com?part=3D1
