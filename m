Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798618221;
	b=cVOfZ4E6VEbE8QhhbiS0QNezvgi0ehELc2umafdHMO5d+KLGoXZMbb4DVRAEmal4lUWS
	 11X27zL8xM5H8+ngoqwdNbpkuhVN/CXmlMTdh6ewHWLSdfvtHtDA5sUDD54dXqZmiS+TR
	 iM8jK34elBDeDi4G3oAw1On8cN9eUlgn0u8zIRJ3NwOSn9k2KYPePrusCAFGE91QrS/uy
	 MTdBP7ZeXOurlucxC7r/0kKYfyI2bpxLdFI1wV/mjKPn1wQ0XBO77RYoUCQMr686IW2bP
	 3tyfO8jLsmtFIUtFHMoLsDmvkFvsqI97otP/yjgQnoUXw2ZREFhCPKeZUdDANbOyIPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798618221;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=T8heIC0GR4fJvwKMvibSSD/CnNXClLYUB8tI3ucDdF4=;
	b=UPwsXpXLsHLSv5Sc2JF+11b9sLcjJpbCjkriwWh6hK4qjT3SBm4pgqb9LBjj5TyHjCO2
	 6nCqPVp68uqJ6iY83T4qgqs9QDp2kd1BPt1KR875g6H0JioVOW6sANkZ3KRO4WzFRsjzA
	 UrSnFbJD8dp15L7XKUgsOiz27xvK0pltSsiPt9oWEtPXq4nDfI0l6qTgt/GZQAbn8OATr
	 T/5u2yNqJsm0slw4jlW4++FBT9L4WgEEOxRKo48gnsIWlrlfmOldzsOpWXpscIzB6ewGN
	 27N8ixWhKGR5Yau39sJt+NIyx0nya4L/AjZ5/md0nsmUofVSU1zaRxlb+2sMpGP6MkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hTEhAQmA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E99E5606A31F
	for <linux-cifs@vger.kernel.org>; Wed, 30 Dec 2026 08:10:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hTEhAQmA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6475D1F000D9;
	Wed, 30 Dec 2026 08:10:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798618220;
	bh=T8heIC0GR4fJvwKMvibSSD/CnNXClLYUB8tI3ucDdF4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hTEhAQmA9h3bEvWWBQwPDpVubcxQe71X/Gq1o96qMryFQbut5/Pgf1eawtmONlzy4
	 Usm4rfyqnN2kI5Al5Myi8to3cmspSWNuc+On1zmaczCPcWm88QqlW1+3LtA1PL6Haw
	 Z5/0G310otWy+NjXIg0Oul9TgZfvNH68/+UrAVEgFACkpUHorkRY01K1leMshRtEpj
	 lY0K2XdDRDw6Wp1SydQz7+UQ7M647Te2o8G/aKpgdSFZ11nAgMexv4rCF8DS78Qs6t
	 M+c/h/viijZSMNzhVDBaB2TVw8oKVLLrojtzGhs1bdY68seFh7Co2AmTL/jo5KJ7fR
	 0EylqCLLM7etw==
Message-ID: <sashiko-outbox-292460@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 1/4] ksmbd: enforce mandatory encryption and keep
 required signing
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hang Nan" <nanx95726@gmail.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261230075328.247600-2-nanx95726@gmail.com>
References: <20261230075328.247600-1-nanx95726@gmail.com>
 <20261230075328.247600-2-nanx95726@gmail.com>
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
Date: Wed, 30 Dec 2026 08:10:20 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [High] ksmbd: failed binding setup clears sess->reauth and wedges NTLM
  reauth
- [High] ksmbd: reauthentication omits SMB2_SESSION_FLAG_ENCRYPT_DATA_LE
- [Medium] ksmbd: IN_PROGRESS Kerberos expiry check breaks reauth
  request handling
- [Medium] ksmbd: concurrent reauth races in smb2_sess_setup() across
  lock drop
- [Medium] ksmbd: uninitialized signing key race during IN_PROGRESS
  setup
- [Medium] ksmbd: acquire-release inversion and TOCTOU in
  smb2_session_kerberos_expired()
- [Medium] ksmbd: stale cached state in smb2_check_user_session()
  bypasses expiry
--

commit ae904f83542d116f7a40e4f71eab5657ffe97e12
Author: Hang Nan <nanx95726@gmail.com>

ksmbd: enforce mandatory encryption and keep required signing

This commit tracks mandatory encryption in sess->enc_required, preserves
required signing when encryption is not mandatory, rejects plaintext
requests on encryption-required sessions, and adjusts session state
handling for in-progress reauthentication.

> diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
> index da42fab68feb1..6b2cd4c87b05b 100644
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

[Severity: Medium]
Should this still report an expired session when READ_ONCE(sess->reauth)
is true?

During reauthentication of a Kerberos-expired session, sess->state is
SMB2_SESSION_IN_PROGRESS while sess->kerberos_expiry remains expired.
Returning false bypasses smb2_session_expired_cmd_allowed(), rejecting
concurrent CLOSE, LOGOFF, LOCK, and CANCEL requests.

On optional-signing sessions, unencrypted requests also drop work->sess
and return -ENOENT (STATUS_USER_SESSION_DELETED) instead of
-EKEYEXPIRED, and chained compound commands return -EINVAL.

> +
> +	if (state =3D=3D SMB2_SESSION_VALID &&
> +	    cmpxchg(&sess->state, SMB2_SESSION_VALID,
>  		    SMB2_SESSION_EXPIRED) =3D=3D SMB2_SESSION_VALID)
>  		ksmbd_counter_inc(KSMBD_COUNTER_SESSION_TIMEOUTS);
>  	return true;

[Severity: Medium]
Can reading sess->kerberos_expiry before smb2_session_state() let
cmpxchg() expire a freshly reauthenticated session?

smb2_session_kerberos_expired() loads sess->kerberos_expiry before the
smp_load_acquire(&sess->state) in smb2_session_state(), so it does not
pair with smp_store_release(&sess->state, SMB2_SESSION_VALID) in
smb2_sess_setup():

CPU0                              CPU1
smb2_sess_setup()                 smb2_session_kerberos_expired()
                                    read sess->kerberos_expiry (expired)
  ntlm_authenticate()
    sess->kerberos_expiry =3D 0
  smp_store_release(&sess->state,
                    VALID)
                                    smb2_session_state(sess) -> VALID
                                    cmpxchg(VALID -> EXPIRED) <-- races

After NTLM reauthentication, the session is left in SMB2_SESSION_EXPIRED
with kerberos_expiry =3D=3D 0, blocking further reauthentication and letting
ksmbd_reclaim_ended_sessions() destroy it.  Kerberos reauthentication
similarly leaves it expired until the new ticket's expiry passes.

Loading sess->state with smb2_session_state() before checking
sess->kerberos_expiry, and using READ_ONCE()/WRITE_ONCE() on the u64
expiry to avoid 32-bit tearing, would preserve the acquire-release order.

[ ... ]

> @@ -1221,8 +1244,11 @@ int smb2_check_user_session(struct ksmbd_work *wor=
k)
>  		if (!work->next_smb2_rcv_hdr_off && sess_id)
>  			work->sess =3D ksmbd_session_lookup_all_states(conn, sess_id);
>  		if (work->sess) {
> +			int state =3D smb2_session_state(work->sess);
> +
>  			if (!smb2_session_kerberos_expired(work->sess) &&
> -			    work->sess->state !=3D SMB2_SESSION_VALID) {
> +			    state !=3D SMB2_SESSION_VALID &&
> +			    state !=3D SMB2_SESSION_IN_PROGRESS) {
>  				ksmbd_user_session_put(work->sess);
>  				work->sess =3D NULL;
>  			}

[Severity: Medium]
Does keeping work->sess in SMB2_SESSION_IN_PROGRESS without checking
READ_ONCE(work->sess->reauth) race with initial signing key derivation?

During initial session setup, ntlm_authenticate() and krb5_authenticate()
set sess->sign =3D true and insert the new struct channel (allocated with
kmalloc_obj()) into sess->ksmbd_chann_list via register_session_channel()
before generate_smb3signingkey() initializes chann->smb3signingkey:

CPU0                              CPU1
ntlm_authenticate()               smb2_check_user_session() (ECHO)
  sess->sign =3D true                 keep work->sess (IN_PROGRESS)
  register_session_channel()      __handle_ksmbd_work()
    xa_store(..., chann)            smb3_set_sign_rsp()
                                      reads chann->smb3signingkey <-- uninit
  generate_smb3signingkey()
    memcpy(chann->smb3signingkey, ...)

An unsigned SMB2_ECHO then signs its reply with uninitialized slab bytes,
and a signed ECHO or signed non-ECHO request hitting the IN_PROGRESS
branch below reads uninitialized chann->smb3signingkey in
smb3_check_sign_req().  On SMB 2.0/2.1, this races with sess->sess_key.

[ ... ]

> @@ -1263,19 +1289,27 @@ int smb2_check_user_session(struct ksmbd_work *wo=
rk)
>  	/* Check for validity of user session */
>  	work->sess =3D ksmbd_session_lookup_all_states(conn, sess_id);
>  	if (work->sess) {
> -		if (smb2_session_kerberos_expired(work->sess)) {
> +		int state =3D smb2_session_state(work->sess);
> +
> +		if (smb2_session_kerberos_expired(work->sess))
>  			return smb2_session_expired_cmd_allowed(cmd) ?
>  				1 : -EKEYEXPIRED;
> -		}
> -		if (work->sess->state !=3D SMB2_SESSION_VALID) {

[Severity: Medium]
Can caching state before calling smb2_session_kerberos_expired() allow a
disallowed command to bypass Kerberos ticket expiration?

If the session transitions from VALID to EXPIRED and then to IN_PROGRESS
between the two calls, smb2_session_kerberos_expired() returns false for
SMB2_SESSION_IN_PROGRESS and the cached VALID state skips the error path:

CPU0                              CPU1
smb2_check_user_session() (WRITE)
  state =3D smb2_session_state() -> VALID
                                  ksmbd_expire_sessions()
                                    sess->state =3D EXPIRED
                                  smb2_sess_setup() (reauth)
                                    sess->state =3D IN_PROGRESS
  smb2_session_kerberos_expired()
    sees IN_PROGRESS -> false
  if (state !=3D VALID) -> false
  return 1;  <-- bypasses expiry

Disallowed commands such as CREATE, READ, or WRITE then execute on an
expired session whose reauthentication has not completed.

[ ... ]

> @@ -2542,6 +2586,22 @@ static int ntlm_authenticate(struct ksmbd_work *wo=
rk,
> =20
>  	*previous_session_id =3D le64_to_cpu(req->PreviousSessionId);
> =20
> +	/*
> +	 * A reauthentication keeps the established signing and encryption
> +	 * policy and keys.  The new credentials have been verified above;
> +	 * do not re-run key derivation.  A Kerberos-expired session also
> +	 * clears its stale expiry so the next request does not expire it
> +	 * again.
> +	 */
> +	if (reauth) {
> +		if (work->session_setup_reauth ||
> +		    (sess->kerberos_expiry &&
> +		     ktime_get_real_seconds() >=3D sess->kerberos_expiry))
> +			sess->kerberos_expiry =3D 0;
> +		rc =3D 0;
> +		goto out;
> +	}

[Severity: High]
Does returning early here leave rsp->SessionFlags as 0 instead of setting
SMB2_SESSION_FLAG_ENCRYPT_DATA_LE when sess->enc_required is true?

smb2_sess_setup() initializes rsp->SessionFlags to 0, and both this
reauthentication path and the reauthentication early returns in
krb5_authenticate() skip setting SMB2_SESSION_FLAG_ENCRYPT_DATA_LE.

On non-binding reauthentication, the Linux SMB3 client overwrites
ses->session_flags from rsp->SessionFlags.  Clients without a local seal
option then send subsequent requests in plaintext, exposing payloads on
the wire before __process_request() rejects them with STATUS_ACCESS_DENIED.

[ ... ]

> @@ -2960,10 +3039,26 @@ int smb2_sess_setup(struct ksmbd_work *work)
>  			if (sess->kerberos_expiry &&
>  			    ktime_get_real_seconds() >=3D sess->kerberos_expiry) {
>  				work->session_setup_reauth =3D true;
> +				WRITE_ONCE(sess->reauth, true);
>  			} else {
>  				rc =3D -EFAULT;
>  				goto out_err;
>  			}
> +		} else if (sess->state =3D=3D SMB2_SESSION_IN_PROGRESS) {
> +			if (READ_ONCE(sess->reauth)) {
> +				work->session_setup_reauth =3D true;
> +			} else if (sess->user) {
> +				/*
> +				 * Another request already authenticated this
> +				 * new session and is about to publish it
> +				 * VALID.  Do not run a second authentication
> +				 * or let out_err() unregister that session.
> +				 */
> +				rc =3D -EACCES;
> +				ksmbd_user_session_put(sess);
> +				sess =3D NULL;
> +				goto out_err;
> +			}
>  		}

[Severity: Medium]
Can a pipelined SESSION_SETUP re-enter reauthentication while
destroy_previous_session() drops conn->srv_mutex, because sess->reauth is
still true until after it returns?

When authenticated reauthentication carries a PreviousSessionId,
destroy_previous_session() unlocks conn->srv_mutex while waiting in
ksmbd_conn_wait_idle_sess().  Another SESSION_SETUP on the same session
then sees READ_ONCE(sess->reauth) =3D=3D true and bypasses the
else if (sess->user) guard:

CPU0                              CPU1
smb2_sess_setup() (reauth 1)
  destroy_previous_session()
    ksmbd_conn_unlock(conn)
                                  smb2_sess_setup() (reauth 2)
                                    sees sess->reauth =3D=3D true
                                    auth fails -> out_err:
                                      sess->state =3D EXPIRED
    ksmbd_conn_lock(conn)
  smp_store_release(&sess->state,
                    VALID)        <-- revives expired session

There are three related issues in this path:

- WRITE_ONCE(sess->reauth, true) runs before the reconnect, signature,
  and enc_required checks; if any of them fail, they set sess =3D NULL
  before goto out_err and leave sess->reauth stuck true.
- If ksmbd_conn_need_reconnect(conn) becomes true during
  destroy_previous_session(), smb2_sess_setup() returns STATUS_SUCCESS
  while leaving sess->state stuck in SMB2_SESSION_IN_PROGRESS.
- Across SMB3 multichannel connections, smb2_sess_setup() only holds
  per-connection conn->srv_mutex, so concurrent reauthentications on two
  channels race on sess->Preauth_HashValue, sess->state, sess->reauth,
  and sess->kerberos_expiry.

[ ... ]

> @@ -3146,6 +3259,7 @@ int smb2_sess_setup(struct ksmbd_work *work)
>  		if (sess) {
>  			bool try_delay =3D false;
> =20
> +			WRITE_ONCE(sess->reauth, false);
>  			/*
>  			 * To avoid dictionary attacks (repeated session setups rapidly sent)=
 to
>  			 * connect to server, ksmbd make a delay of a 5 seconds on session se=
tup

[Severity: High]
Can a rejected SMB3 multichannel binding request clear sess->reauth on
another connection's session and wedge its NTLM reauthentication?

When a binding SESSION_SETUP targets an IN_PROGRESS session (or fails the
dialect or cipher check before signature and ClientGUID verification), it
jumps to out_err with sess still non-NULL.  Unlike the expiry block below
it, WRITE_ONCE(sess->reauth, false) is not guarded by
!(req->Flags & SMB2_SESSION_REQ_FLAG_BINDING).

Once sess->reauth is cleared, round 2 of the victim's NTLM
reauthentication hits else if (sess->user) and fails with -EACCES
(STATUS_REQUEST_NOT_ACCEPTED), permanently wedging the session in
SMB2_SESSION_IN_PROGRESS.

Because ksmbd_acquire_smb2_uid() allocates SessionIds sequentially from
1, an unauthenticated peer on another connection can trigger this
remotely.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230075328.2476=
00-1-nanx95726@gmail.com?part=3D1
