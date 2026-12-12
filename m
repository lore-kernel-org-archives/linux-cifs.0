Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797094167;
	b=XRL5Izj9mCYlad3fDK+2jQqP7nfh0PahrP3SQV2W0zqM5fZuThZw/b9PeRupUDdslPQP
	 BX5eRWo4hCuQpvKiuAvUbLj0J4Dn+9iR7CAear+maD6OsSCGu3NTgD59X5LnSgm+EhPie
	 8dLlfoG1ka0bjtgcBOAqssISz65rStusCZDzj1av6akNulXS2O09J89k6krBaOzE2XGRm
	 hZT0frfi1MowAPxr+Nndj72URp7mMHsi6E67JxWTKDX56GQpTYI3Q8moCguC/DKcjNG4x
	 pFGPLWd51siGWgt2Qoubu1UcgCJduMX3iIbYqoIb/zprdAwGKQVSAkhBeP0KKh8vSPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797094167;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=N4AH8awvCVb+6B94orhTzFt1W4RnVVkbbFBHx3CAxNQ=;
	b=n/fr+Ovox3ZiWJtCscOL6mQbGvQbw8v3Hr/w6elsNuw8T1mCrv40qHdhBCelY2QZ+weu
	 4uTTIuUhXV0l8NKKkx3I6R5pYtlOMIpk6pyLJMOgQpJbpuVznM74UMzamXCdGbhln1q2D
	 ksJsDpDUf7B0ECJBltCt75/V0RhcEHKh1yNLnAv0Zfi6PL8bAZSB4nPlALc19ZuOw7XLI
	 Y8ECx+cNM4rQ1Lq2iI8SHmeCWevXeZeuVIxnhFaPyuWSNWyLo3JSI9HhO2B5a5i9sIusO
	 ccCb4eU4OxyLWb3q2D8b+9j6rISZPBILReKwCj1/YKaZXKJKl7qzwsShrklCRa5P6vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cxeCKnYo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00B3C606A31A
	for <linux-cifs@vger.kernel.org>; Sat, 12 Dec 2026 16:49:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cxeCKnYo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BF12F1F01562;
	Sat, 12 Dec 2026 16:49:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797094166;
	bh=N4AH8awvCVb+6B94orhTzFt1W4RnVVkbbFBHx3CAxNQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cxeCKnYoACwXIdzjMUIAouhLKdWCARtunpraDpck0Oocv97zFs8NJg0Dnxvx4pCYb
	 A9sztw4dIBEupNKCKAEAsGw2I2UH8v8TKeBkBqSBrgttGXWMl+Wl0ar1PU77IF0Ia0
	 uE+wIh8JVLM6fIDfephXNsH+WzolQPo2qDT8nZSegOTeecI8t8uMiPHzVxkmoD6rjI
	 8Rfypeg2teOoVSILtwtP7O4NTcqBeM6h3HSBAWYebRVdg6yPIWWfxR8qPXuS/CZ2Ta
	 BuXsCjVturHJXTX7ObFBOhkGnY4cwgstMpi0C8vvPDgerKy1gsy9ISjvVPnnKhDRDX
	 GTDPNMlTI95Ig==
Message-ID: <sashiko-outbox-265810@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 1/4] ksmbd: enforce mandatory encryption and keep
 required signing
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hang Nan" <nanx95726@gmail.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261212162039.61961-2-nanx95726@gmail.com>
References: <20261212162039.61961-1-nanx95726@gmail.com>
 <20261212162039.61961-2-nanx95726@gmail.com>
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
Date: Sat, 12 Dec 2026 16:49:26 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] ksmbd: unauthenticated SMB2_CANCEL cancels requests on
  protected sessions
- [Medium] ksmbd: NTLM reauth round 2 overwrites keys and keeps
  kerberos_expiry
- [Medium] ksmbd: missing barrier and key race for IN_PROGRESS in key
  lookup
- [Medium] ksmbd: smb2_session_kerberos_expired() returns true for
  IN_PROGRESS sessions
- [Medium] ksmbd: __process_request() rejects unsigned SMB2_ECHO with
  valid SessionId
--

commit 60b6e15945375e6cdc99d9954cca462c3ab6ac31
Author: Hang Nan <nanx95726@gmail.com>

ksmbd: enforce mandatory encryption and keep required signing

This commit records mandatory session encryption in sess->enc_required,
preserves sess->sign when encryption is optional, and rejects plaintext
requests on encryption-required sessions.  It also allows decryption in
SMB2_SESSION_IN_PROGRESS for NTLM reauthentication, exempts CANCEL and ECHO
from the plaintext check, and adds acquire ordering when reading sess->stat=
e.

> diff --git a/fs/smb/server/auth.c b/fs/smb/server/auth.c
> index 9c143ac43042e..160cc0d2efe44 100644
> --- a/fs/smb/server/auth.c
> +++ b/fs/smb/server/auth.c
> @@ -802,10 +802,16 @@ static int ksmbd_get_encryption_key(struct ksmbd_wo=
rk *work, __u64 ses_id,
>  		 * buffers.  Anyone can encrypt with those, and a decrypted request
>  		 * skips the signing checks, so never decrypt with them.
>  		 */
> +		/*
> +		 * IN_PROGRESS is a reauthentication of an established
> +		 * session: its old encryption keys remain valid until the
> +		 * second NTLM round completes.
> +		 */
>  		sess =3D ksmbd_session_lookup_all_states(work->conn, ses_id);
>  		if (sess && (!sess->enc ||
>  			     (sess->state !=3D SMB2_SESSION_VALID &&
> -			      sess->state !=3D SMB2_SESSION_EXPIRED))) {
> +			      sess->state !=3D SMB2_SESSION_EXPIRED &&
> +			      sess->state !=3D SMB2_SESSION_IN_PROGRESS))) {
>  			ksmbd_user_session_put(sess);
>  			sess =3D NULL;
>  		}

[Severity: Medium]
Can admitting SMB2_SESSION_IN_PROGRESS here let a concurrent decrypt_req()
copy uninitialized or torn decryption keys?

CPU0 (initial setup)            CPU1 (decrypt_req)
ntlm_authenticate()
  generate_encryptionkey()
  sess->enc =3D true;             ksmbd_get_encryption_key()
                                  if (!sess->enc || ...)
                                  memcpy(key, sess->smb3decryptionkey, ...)
                                    <-- stale / all-zero key on weak arch
smb2_sess_setup()
  smp_store_release(&sess->state,
                    SMB2_SESSION_VALID)

During initial setup, ntlm_authenticate() and krb5_authenticate() write the
keys and set sess->enc with plain stores while sess->state is still
SMB2_SESSION_IN_PROGRESS, before smb2_sess_setup() publishes
SMB2_SESSION_VALID with smp_store_release().  Because ksmbd_get_encryption_=
key()
now accepts all three states with plain loads and no locking, a worker on a
weakly-ordered CPU can observe sess->enc before the key stores are visible
and copy an all-zero or partially written key.

Even for SMB2_SESSION_VALID and SMB2_SESSION_EXPIRED, this lookup lacks
smp_load_acquire(&sess->state) to pair with smb2_sess_setup().  During round
2 NTLM reauthentication, ntlm_authenticate() also overwrites the keys and
toggles sess->sign in place without synchronizing against concurrent worker=
s.

[ ... ]

> diff --git a/fs/smb/server/server.c b/fs/smb/server/server.c
> index a376e2bed59b7..83618e395264f 100644
> --- a/fs/smb/server/server.c
> +++ b/fs/smb/server/server.c
> @@ -203,10 +203,30 @@ static int __process_request(struct ksmbd_work *wor=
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
> +		if (work->sess->enc_required &&
> +		    command !=3D SMB2_SESSION_SETUP_HE &&
> +		    command !=3D SMB2_CANCEL_HE &&
> +		    command !=3D SMB2_ECHO_HE) {
> +			conn->ops->set_rsp_status(work, STATUS_ACCESS_DENIED);
> +			return SERVER_HANDLER_ABORT;
> +		}
> +		/*
> +		 * CANCEL must reach smb2_cancel() so it can set
> +		 * send_no_response; a signing failure here would produce
> +		 * the unsolicited reply the protocol forbids.
> +		 */
> +		if (work->sess->sign && !signed_req &&
> +		    command !=3D SMB2_CANCEL_HE) {
> +			conn->ops->set_rsp_status(work, STATUS_ACCESS_DENIED);
> +			return SERVER_HANDLER_ABORT;
> +		}
>  	}

[Severity: High]
Does exempting SMB2_CANCEL_HE from both checks let an unauthenticated peer
cancel in-flight requests on protected sessions?

smb2_check_sequence_number() skips sequence-window validation for
SMB2_CANCEL, and smb2_cancel() cancels matching entries on
conn->async_requests and conn->requests without verifying session ownership.
An on-path attacker who sees a SessionId on the wire can inject an
unencrypted, unsigned SMB2_CANCEL and abort blocking locks or change
notifications on mandatory-encryption or signing-required sessions.

Setting work->send_no_response =3D 1 and returning SERVER_HANDLER_ABORT when
SMB2_CANCEL_HE fails the encryption, signing, or signature check avoids an
unsolicited reply without running smb2_cancel().

[Severity: Medium]
Should SMB2_ECHO_HE also be exempt from the work->sess->sign check?

smb2_check_user_session() attaches work->sess to SMB2_ECHO_HE whenever
SessionId is non-zero and valid, even without SMB2_FLAGS_SIGNED.  Because
this patch keeps sess->sign set on optional-encryption SMB3 sessions, an
unsigned SMB2_ECHO carrying a valid SessionId is now rejected with
STATUS_ACCESS_DENIED (which can cause clients to drop the connection on
keepalive failure), whereas the same request succeeds with SessionId 0 or
under mandatory encryption.

[ ... ]

> diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
> index 876b15ac990a9..6996a83304a7b 100644
> --- a/fs/smb/server/smb2pdu.c
> +++ b/fs/smb/server/smb2pdu.c
> @@ -1177,13 +1177,29 @@ static bool smb2_session_expired_cmd_allowed(unsi=
gned int cmd)
>  	       cmd =3D=3D SMB2_LOGOFF_HE || cmd =3D=3D SMB2_LOCK_HE;
>  }
> =20
> +static int smb2_session_state(struct ksmbd_session *sess)
> +{
> +	/*
> +	 * Pairs with smp_store_release() in smb2_sess_setup(): the
> +	 * encryption requirement and keys must be visible to a reader
> +	 * that observes SMB2_SESSION_VALID.
> +	 */
> +	return smp_load_acquire(&sess->state);
> +}
> +
>  static bool smb2_session_kerberos_expired(struct ksmbd_session *sess)
>  {
>  	if (!sess->kerberos_expiry ||
>  	    ktime_get_real_seconds() < sess->kerberos_expiry)
>  		return false;
> =20
> -	if (cmpxchg(&sess->state, SMB2_SESSION_VALID,
> +	/*
> +	 * Load with acquire even when the cmpxchg below fails because the
> +	 * state is already EXPIRED: callers use the true result to skip
> +	 * the explicit state check and must still see enc_required/keys.
> +	 */
> +	if (smb2_session_state(sess) =3D=3D SMB2_SESSION_VALID &&
> +	    cmpxchg(&sess->state, SMB2_SESSION_VALID,
>  		    SMB2_SESSION_EXPIRED) =3D=3D SMB2_SESSION_VALID)
>  		ksmbd_counter_inc(KSMBD_COUNTER_SESSION_TIMEOUTS);
>  	return true;

[Severity: Medium]
Can smb2_session_kerberos_expired() return true while sess->state is still
SMB2_SESSION_IN_PROGRESS?

CPU0 (krb5 setup)                 CPU1 (smb2_check_user_session)
ksmbd_krb5_authenticate()
  sess->kerberos_expiry =3D ...
                                  smb2_session_kerberos_expired()
                                    smb2_session_state() -> IN_PROGRESS
                                    return true;
                                  /* skips SMB2_SESSION_VALID check */
                                  return 1 or -EKEYEXPIRED  <-- before keys
krb5_authenticate()
  sess->sign / enc_required =3D ...
smb2_sess_setup()
  smp_store_release(&sess->state,
                    SMB2_SESSION_VALID)

ksmbd_krb5_authenticate() writes sess->kerberos_expiry while sess->state is
SMB2_SESSION_IN_PROGRESS, before krb5_authenticate() sets sess->sign,
sess->enc_required, and the session keys.  If the ticket is already expired
(or expires while sleeping in destroy_previous_session()), returning true
lets smb2_check_user_session() skip the SMB2_SESSION_VALID check, admitting
CLOSE, LOGOFF, LOCK, and CANCEL before policy flags are set and invoking
ksmbd_sign_expired_rsp() on uninitialized keys for other commands.

Saving the result of smb2_session_state(sess) and returning false when it
is SMB2_SESSION_IN_PROGRESS keeps callers synchronized with
SMB2_SESSION_VALID.

[ ... ]

> @@ -2564,13 +2580,15 @@ static int ntlm_authenticate(struct ksmbd_work *w=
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

[Severity: Medium]
Does round 2 of encrypted NTLM reauthentication overwrite the established
session keys and leave sess->kerberos_expiry set?

Round 1 of reauthenticating a Kerberos-expired session moves sess->state to
SMB2_SESSION_IN_PROGRESS in smb2_sess_setup().  When round 2 decrypts under
the new SMB2_SESSION_IN_PROGRESS allowance in ksmbd_get_encryption_key() and
enters ntlm_authenticate(), the sess->state =3D=3D SMB2_SESSION_VALID early
return is skipped, so ksmbd_decode_ntlmssp_auth_blob() overwrites
sess->sess_key and execution falls through into generate_encryptionkey() and
generate_signingkey().  __handle_ksmbd_work() then encrypts the round 2
response with the overwritten key, breaking client decryption.

Falling through also re-evaluates sess->sign and sess->enc_required against
the current server_conf.flags instead of preserving the established policy.
In addition, neither ntlm_authenticate() nor smb2_sess_setup() clears
sess->kerberos_expiry, so the next request immediately transitions the
session back to SMB2_SESSION_EXPIRED.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212162039.6196=
1-1-nanx95726@gmail.com?part=3D1
