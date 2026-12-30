Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798610308;
	b=n7Az0SkyknZ2yVgfDFXPaww2RamsldIS3DoKnlylUvZxtn9hmCdRSgbzuQBPNLg9r2xW
	 IOCAtnDV1VqBkDXMkvexMQDuJXaq10N10/+WDdl1HPR0hrZA6zWLTX1JvSkkA4luy3vkr
	 r3FWDwI9l3YRP58s5s1Y3k2DpD3UQjPWEfFKfiHN0zaWiWJXk5fdNIY2zbh7S8NDSBaKx
	 nTv/37s1yLu2HHUb053f8/SXe2Htu8oHDLNennkmdTQTE6agmi9iPBj9JetK+OuT2o6KW
	 RhrIqpuqXSlmf0kIS2uP2qoEgjy5UJiJPzs5eaDbYzUxutTiiz30LsKfpt4e6IbD82Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798610308;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=XbOdsOoNrG3ysdHUJwa0WodY7wJA7jvj4lzaWpsuG2A=;
	b=jD4mjSvX3CWmnv1emC85D0Z/tqHYFD58uSaMiDtT+/DlgVZFU7OAY5vlpuba41XLzOVm
	 UtfzbdmPaqY+X3H8YGYHySfckZ4IlRRL6lBqxtP+Amcwq8JyLPYsiDazRIBxh5nkByESY
	 ZTFVSyNnMtlzVOt8PUKBEGXUJN4slPUkmbqnFP0CbZAg/oPIN4340FsASrFNwPFs2TOka
	 VOmqzLFUpqg74hkDRUqcIwK82ZTJzzMjGg7VpcWkLBkjZ9swfgbZVdc72FARfwzwbgfof
	 OZe7DGL1hEuzBV9lOzC9XuDTBFSznfc2H5aLmDAdL/5MCx9sJRKQp1ao50xAJvhbfSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LO6tZMQ0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEBD9606A683
	for <linux-cifs@vger.kernel.org>; Wed, 30 Dec 2026 05:58:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LO6tZMQ0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 50DE11F000DB;
	Wed, 30 Dec 2026 05:58:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798610308;
	bh=XbOdsOoNrG3ysdHUJwa0WodY7wJA7jvj4lzaWpsuG2A=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LO6tZMQ06+JKKa8pkzdOeUnQYBNkmd70PvydLaYtnGDWi3rU5natXNC/jRk3GDYYn
	 CeegsNTEtlL78A0X3f8h6xXt/jrOu+CatAwFEcnWzS0mKSfvt158sAXlVvAFlphs5C
	 5MZeUoP9wlCt5VW9SVXuRkzu4S5E2k9IeThITeHHKGUSEMP7w084/DVCo//gzq04gq
	 5cwLmhQlsulz+XzYr8QellT/rf6bmc57Qfp3IaD0aGO4E789xCst3eA2JRiiItk+kq
	 hAYIWsj2EP/cUaGJkAvZhVNLs/h4vL9tr4SZ55kCMGmtNtTMuDhdYkRQyE7BKYXVUZ
	 hv0FwWOVrTFkQ==
Message-ID: <sashiko-outbox-292330@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 1/4] ksmbd: enforce mandatory encryption and keep
 required signing
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hang Nan" <nanx95726@gmail.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261230054300.204891-2-nanx95726@gmail.com>
References: <20261230054300.204891-1-nanx95726@gmail.com>
 <20261230054300.204891-2-nanx95726@gmail.com>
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
Date: Wed, 30 Dec 2026 05:58:26 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] ksmbd: stale session_setup_reauth in compound bypasses
  encryption policy
- [Medium] ksmbd: NTLM reauth round 2 overwrites keys and keeps
  kerberos_expiry
- [Medium] ksmbd: IN_PROGRESS Kerberos expiry check drops sess on
  encrypted replies
- [Low] ksmbd: dead tautological state check in
  ksmbd_get_encryption_key()
--

commit b6780e62071b71f40f8c6cc6fd4a9c74f4c5da77
Author: Hang Nan <nanx95726@gmail.com>

ksmbd: enforce mandatory encryption and keep required signing

This commit tracks mandatory session encryption in sess->enc_required,
preserves negotiated signing when encryption is optional, and enforces
encryption on plaintext requests and reauthentication.  It also adjusts
key lookup, Kerberos expiry checks, and NTLM reauthentication handling
while a session is in SMB2_SESSION_IN_PROGRESS.

> diff --git a/fs/smb/server/auth.c b/fs/smb/server/auth.c
> index 9c143ac43042e..7cee3f1301eed 100644
> --- a/fs/smb/server/auth.c
> +++ b/fs/smb/server/auth.c
> @@ -802,12 +802,27 @@ static int ksmbd_get_encryption_key(struct ksmbd_wo=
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
> -		if (sess && (!sess->enc ||
> -			     (sess->state !=3D SMB2_SESSION_VALID &&
> -			      sess->state !=3D SMB2_SESSION_EXPIRED))) {
> -			ksmbd_user_session_put(sess);
> -			sess =3D NULL;
> +		if (sess) {
> +			int state;
> +			bool enc_ready;
> +
> +			/* Pairs with smp_store_release(&sess->state, ...). */
> +			state =3D smp_load_acquire(&sess->state);
> +			/* Pairs with smp_store_release(&sess->enc, true). */
> +			enc_ready =3D smp_load_acquire(&sess->enc);
> +			if (!enc_ready ||
> +			    (state !=3D SMB2_SESSION_VALID &&
> +			     state !=3D SMB2_SESSION_EXPIRED &&
> +			     state !=3D SMB2_SESSION_IN_PROGRESS)) {
> +				ksmbd_user_session_put(sess);
> +				sess =3D NULL;
> +			}
>  		}
>  	}
>  	if (!sess)

[Severity: Low]
Is the state check here dead code?  SMB2_SESSION_EXPIRED,
SMB2_SESSION_IN_PROGRESS, and SMB2_SESSION_VALID are the only three
states defined in fs/smb/server/smb2pdu.h, so the three-way inequality
is always false and smp_load_acquire(&sess->state) is unnecessary.

[ ... ]

> diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
> index da42fab68feb1..0b368a91d86bc 100644
> --- a/fs/smb/server/smb2pdu.c
> +++ b/fs/smb/server/smb2pdu.c
> @@ -1177,13 +1177,36 @@ static bool smb2_session_expired_cmd_allowed(unsi=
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
> +	int state;
> +
>  	if (!sess->kerberos_expiry ||
>  	    ktime_get_real_seconds() < sess->kerberos_expiry)
>  		return false;
> =20
> -	if (cmpxchg(&sess->state, SMB2_SESSION_VALID,
> +	/*
> +	 * Do not expire a session while its authentication exchange is in
> +	 * progress: krb5_authenticate() has not published the new policy
> +	 * flags and keys yet, and callers use a true result to skip the
> +	 * SMB2_SESSION_VALID check.
> +	 */
> +	state =3D smb2_session_state(sess);
> +	if (state =3D=3D SMB2_SESSION_IN_PROGRESS)
> +		return false;
> +
> +	if (state =3D=3D SMB2_SESSION_VALID &&
> +	    cmpxchg(&sess->state, SMB2_SESSION_VALID,
>  		    SMB2_SESSION_EXPIRED) =3D=3D SMB2_SESSION_VALID)
>  		ksmbd_counter_inc(KSMBD_COUNTER_SESSION_TIMEOUTS);
>  	return true;

[ ... ]

> @@ -1267,13 +1290,13 @@ int smb2_check_user_session(struct ksmbd_work *wo=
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
Does returning false for SMB2_SESSION_IN_PROGRESS in
smb2_session_kerberos_expired() cause concurrent encrypted requests to
receive plaintext STATUS_USER_SESSION_DELETED replies during NTLM
reauthentication?

During two-round NTLM reauthentication of a Kerberos-expired session,
round 1 moves sess->state to SMB2_SESSION_IN_PROGRESS, and
ksmbd_get_encryption_key() now decrypts requests in that state.  If a
concurrent encrypted request arrives before round 2 completes,
smb2_session_kerberos_expired() returns false, and the check above only
keeps work->sess for SMB2_SESSION_EXPIRED.  work->sess is then cleared
to NULL, so __handle_ksmbd_work() skips encrypt_resp() and sends
STATUS_USER_SESSION_DELETED in plaintext instead of returning encrypted
STATUS_NETWORK_SESSION_EXPIRED or permitting expired-allowed commands.

The same happens for encrypted or signed SMB2_ECHO_HE requests, which
drop work->sess and reply unencrypted and unsigned.

[ ... ]

> @@ -2542,6 +2565,18 @@ static int ntlm_authenticate(struct ksmbd_work *wo=
rk,
> =20
>  	*previous_session_id =3D le64_to_cpu(req->PreviousSessionId);
> =20
> +	/*
> +	 * A Kerberos-expired session reauthenticated through NTLM keeps
> +	 * the established signing and encryption policy and keys.  The
> +	 * new credentials have been verified above; do not re-run the
> +	 * initial-setup key derivation, and clear the stale expiry so the
> +	 * next request does not expire the session again.
> +	 */
> +	if (work->session_setup_reauth) {
> +		sess->kerberos_expiry =3D 0;
> +		return 0;
> +	}
> +
>  	/*
>  	 * If session state is SMB2_SESSION_VALID, We can assume
>  	 * that it is reauthentication. And the user/password

[Severity: Medium]
Can round 2 of an NTLM reauthentication ever hit this
work->session_setup_reauth check?

NTLM authentication uses two separate SMB2_SESSION_SETUP requests and
two distinct ksmbd_work structs.  Round 1 (NtLmNegotiate) sees
SMB2_SESSION_EXPIRED, sets work->session_setup_reauth, and moves
sess->state to SMB2_SESSION_IN_PROGRESS.  When round 2
(NtLmAuthenticate) arrives in a fresh ksmbd_work, sess->state is
already SMB2_SESSION_IN_PROGRESS, so smb2_sess_setup() leaves
work->session_setup_reauth false.

Round 2 then skips both this early return and the SMB2_SESSION_VALID
check below, leaving sess->kerberos_expiry stale so the session
immediately re-expires, and falls through into initial key derivation.
That overwrites sess->sess_key and the signing and encryption keys in
place, encrypting the round 2 reply with the wrong key and racing with
unlocked ksmbd_get_encryption_key() readers.

[ ... ]

> @@ -3000,6 +3039,23 @@ int smb2_sess_setup(struct ksmbd_work *work)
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

[Severity: High]
Can a compound request leak work->session_setup_reauth from a rejected
SMB2_SESSION_SETUP into a chained session setup and bypass mandatory
encryption and signing?

smb2_sess_setup() sets work->session_setup_reauth =3D true when
sess->state =3D=3D SMB2_SESSION_EXPIRED before the signature and
sess->enc_required checks, and neither smb2_sess_setup() nor
init_chained_smb2_rsp() ever resets it.  When command 1 fails the check
above, __process_request() still continues to command 2 on the same
ksmbd_work.

If command 2 is a non-binding SMB2_SESSION_SETUP completing a new
session, ntlm_authenticate() (or krb5_authenticate()) sees the stale
work->session_setup_reauth and returns early, skipping sess->sign,
sess->enc_required, key derivation, and register_session_channel().
The new session is then published as SMB2_SESSION_VALID, allowing the
client to send subsequent requests in unsigned plaintext.  Clearing
work->session_setup_reauth at the start of smb2_sess_setup() would
prevent the state from leaking across chained commands.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230054300.2048=
91-1-nanx95726@gmail.com?part=3D1
