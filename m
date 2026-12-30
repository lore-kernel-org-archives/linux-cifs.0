Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798610109;
	b=0f36QcWlw3c74GSEJgsP7CMqblPk1MpX43BiGGvm+HgZNA9ZkaDoPrEYVxoHw72tA+ot
	 9ue7v/OcacAa/Zn9W73AwBiL6BgvjDqi8vNTJ6TmtRFb6M6wnxkdFcvXvB/b5vbeGf0Sx
	 OsP2zARJpgZi2vH0KYKTaAx8rze13mPDsdgH5kW8okqEkqvEK9pm09YOKvqM70lVCbH0W
	 5oYODxhFA+o5x07AEwkrvEF2HASEa0u+DIIyKdJ0uEmp15JZ2Tz+LzPyUvbaegOvY4L3N
	 iT37Nr38SwL9P/Zputds4+4KKqf94OFhkroxpSB4rjGjNh+g6CCawpK8+eLl61DGoJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798610109;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ChYYeX7MWe1LvnA2O9mOF54Kog52R/MRIFdmpinJ85w=;
	b=B9yP/3zhagymbWSu8AfbTFj/CUDo+sx/bMEy/SALNGhRkgR08l0wmn4BBISR/YrcXOlI
	 Znz28Ws8A04jrqpPXilZEV7wiRpWaTobe7uW1AyJhaDaqJpuUDfOAWCawtrCPJ6bBiU+V
	 Z9qMQ7IeS/6cCNdRXmuUfFAL9f1zZTNzvBXy77cc7iLq43lIwv/uugW8QuqI4HIQDN9GE
	 eSsfzwDHGUOU2gLuFm84onpxR4a/9yBdn2ESRjGPQJhu/1489pH1euJnEGuRAHa3mV+AF
	 0AeVHMnNtE6eGlbPhfFLTH5hIiPoDaDqesxp6aysimKoeXMG2xQa1dh3itAFY37G4gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G7aJIJT+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC85E606A68F
	for <linux-cifs@vger.kernel.org>; Wed, 30 Dec 2026 05:55:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G7aJIJT+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 53C021F000D9;
	Wed, 30 Dec 2026 05:55:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798610109;
	bh=ChYYeX7MWe1LvnA2O9mOF54Kog52R/MRIFdmpinJ85w=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=G7aJIJT+i8ogCvpXoWCAatlyZ5fWKebCkQsdDQ2Y//jCpXFavgWG2KJXhqxOq+1zh
	 6mgbeXcsCMiu8fnY4TLE4QssSHlbD+oVSLA2ZsWp+qokvFQKDshouwG5rqLBGOs+93
	 7mDvScZf/3npIyuSTQfjRax6DL5jYAmv/6TAPepMOFOqeSsmQj9UUS3dJ3FnU1CEHR
	 3fGZY+Ao6tmhm9FBIt+YhOdLWNVtx66h++vloHoZPYL7CC/Gw4HbzIDBRkEgMuHl/p
	 ONmPth99zzBilM4bvHP1FmsmzDj88AW6t8LCbcds5u1jVKHqVdq4mfbTTd01wfKO9P
	 /xCyKVWbXgRwQ==
Message-ID: <sashiko-outbox-292326@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 4/4] ksmbd: use the full session key for AES-256
 encryption keys
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hang Nan" <nanx95726@gmail.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261230054300.204891-5-nanx95726@gmail.com>
References: <20261230054300.204891-1-nanx95726@gmail.com>
 <20261230054300.204891-5-nanx95726@gmail.com>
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
Date: Wed, 30 Dec 2026 05:55:08 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] ksmbd: TOCTOU on sess->state lets reauth overwrite live session
  keys
- [High] ksmbd: 2-round NTLM expired-session reauth overwrites live keys
- [Low] ksmbd: early return skips memzero_explicit() on stack reauth_key
--

commit bf1e2170d6ac20050b43de76644addab0d32cb42
Author: Hang Nan <nanx95726@gmail.com>

ksmbd: use the full session key for AES-256 encryption keys

This patch records the session key length returned by the authentication
backend and uses the full key in the SMB 3.1.1 AES-256 encryption KDF.
It also stages authentication keys in local buffers and installs
sess->sess_key under a new sess->sess_key_lock mutex after IPC returns.

> diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
> index 33977dd44a42a..b791afa68e210 100644
> --- a/fs/smb/server/smb2pdu.c
> +++ b/fs/smb/server/smb2pdu.c

[ ... ]

> @@ -2610,6 +2615,19 @@ static int ntlm_authenticate(struct ksmbd_work *wo=
rk,
>  		sess->sign_required =3D true;
>  	}
> =20
> +	/*
> +	 * Install the newly authenticated key only after the blocking
> +	 * authentication backend has returned.  A valid-session
> +	 * reauthentication used reauth_key and returned above, and a
> +	 * channel binding uses channel_key; neither touches sess->sess_key.
> +	 */
> +	if (!guest && !conn->binding && !work->session_setup_reauth) {
> +		mutex_lock(&sess->sess_key_lock);
> +		key_lock_held =3D true;
> +		memcpy(sess->sess_key, auth_key, SMB2_NTLMV2_SESSKEY_SIZE);
> +		sess->sess_key_len =3D SMB2_NTLMV2_SESSKEY_SIZE;
> +	}
> +
>  	if (!guest && smb3_encryption_negotiated(conn) &&
>  			!(req->Flags & SMB2_SESSION_REQ_FLAG_BINDING)) {
>  		conn->ops->generate_encryptionkey(conn, sess);

[Severity: High]
Does a two-round NTLM reauthentication of a Kerberos-expired session
fall through here and overwrite the live session keys?

In smb2_sess_setup(), round 1 (NtLmNegotiate) sees SMB2_SESSION_EXPIRED,
sets work->session_setup_reauth, and writes SMB2_SESSION_IN_PROGRESS to
sess->state before returning STATUS_MORE_PROCESSING_REQUIRED.  When
round 2 (NtLmAuthenticate) arrives in a new ksmbd_work, sess->state is
no longer SMB2_SESSION_EXPIRED, so work->session_setup_reauth stays
false.

ntlm_authenticate() then skips the work->session_setup_reauth early
return, leaves the stale sess->kerberos_expiry set, overwrites
sess->sess_key and sess->sess_key_len, and re-runs
generate_encryptionkey() and generate_signingkey().  This desynchronizes
the server's keys from the client's preserved keys while lockless
readers such as ksmbd_get_encryption_key() can still use the session in
SMB2_SESSION_IN_PROGRESS.

> @@ -2654,6 +2672,10 @@ static int ntlm_authenticate(struct ksmbd_work *wo=
rk,
>  	}
>  	rc =3D 0;
>  out:
> +	if (key_lock_held)
> +		mutex_unlock(&sess->sess_key_lock);
> +	memzero_explicit(reauth_key, sizeof(reauth_key));
> +	memzero_explicit(new_key, sizeof(new_key));
>  	if (binding)
>  		memzero_explicit(channel_key, sizeof(channel_key));
>  	return rc;

[Severity: Low]
Do the reauthentication success paths bypass this memzero_explicit() on
reauth_key?

In ntlm_authenticate(), both the work->session_setup_reauth and
SMB2_SESSION_VALID branches execute a direct return 0 after
ksmbd_decode_ntlmssp_auth_blob() fills reauth_key.  krb5_authenticate()
does the same on its SMB2_SESSION_VALID && !work->session_setup_reauth
path after ksmbd_krb5_authenticate() fills reauth_key.  Jumping to out:
with a zero return value would clear reauth_key on those paths too.

[ ... ]

> @@ -2731,6 +2759,18 @@ static int krb5_authenticate(struct ksmbd_work *wo=
rk,
>  		goto out;
>  	}
> =20
> +	/*
> +	 * Install the GSS session key only after the blocking SPNEGO
> +	 * request has returned.  A valid-session reauthentication used
> +	 * reauth_key and returned above; a binding uses channel_key.
> +	 */
> +	if (!guest && !conn->binding) {
> +		mutex_lock(&sess->sess_key_lock);
> +		key_lock_held =3D true;
> +		memcpy(sess->sess_key, auth_key, key_len);
> +		sess->sess_key_len =3D key_len;
> +	}
> +
>  	if ((!guest &&
>  	     (conn->sign || server_conf.enforced_signing)) ||
>  	    (req->SecurityMode & SMB2_NEGOTIATE_SIGNING_REQUIRED)) {

[Severity: High]
Can a concurrent sess->state transition let a valid-session
reauthentication fall through here and overwrite live session keys?

Both krb5_authenticate() and ntlm_authenticate() check
sess->state =3D=3D SMB2_SESSION_VALID at entry to select reauth_key, block
in userspace IPC without holding sess->sess_key_lock, and then re-check
sess->state afterward:

CPU0                                  CPU1
krb5_authenticate()
  sess->state =3D=3D SMB2_SESSION_VALID
  auth_key =3D reauth_key
  ksmbd_krb5_authenticate() (blocks)
                                      ksmbd_expire_sessions()
                                        cmpxchg(&sess->state, VALID,
                                                EXPIRED)
  sess->state =3D=3D SMB2_SESSION_VALID
    -> false, skips early return
  memcpy(sess->sess_key, ...)         <-- overwrites live session key
  generate_encryptionkey()            <-- races with lockless readers

Because no key reader (such as ksmbd_get_encryption_key(),
smb2_check_sign_req(), or smb3_check_sign_req()) acquires
sess->sess_key_lock, active workers can read torn or overwritten keys,
and the server permanently desynchronizes its keys from the client.  A
concurrent multichannel reauthentication of an expired session hits the
same fallthrough when a second channel observes
SMB2_SESSION_IN_PROGRESS.

Preserving the reauthentication decision across IPC and enforcing
write-once key installation under sess->sess_key_lock would prevent
reauthentication from overwriting active keys.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230054300.2048=
91-1-nanx95726@gmail.com?part=3D4
