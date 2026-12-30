Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798623367;
	b=P535mG/2HBN6AAKsBZ3gr7DOKzywDf08zNDFwCtSmCPrxWiZZOJkf+jX1EW/aHr8zdql
	 K6wYoUp9MLRyEi0yIIIaKkjn5i10VMN3KE9deZMKX00cxqDBkkydWua/UG78cCYqLPM1Z
	 BuESeB5yt+Sgm8WfAdmJDiQ8Bx/mSeHlOUumGPFjwE7dvx54M6/sSrrCHRmsCbD+ViOTx
	 LQE5JxFfF6Ks1md75CeeB/Gu5DoTpdQKCBHYRqfep74nY+FDvMlAx1qrjN17pjdGrTjj1
	 p/eDBTHvhBEp52OkdCv2ig4G6i3HRGRluExByLB/ST4izblOPFmh22CD6QEELjuINwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798623367;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=MfiVKYkIwsz6+iECL0NH27UUZ/QmdB2/Ksf/Jd+GLI4=;
	b=aSE+BkpIp7+ES1FNtERW5eD5VlrHe3rmL1jbu/VZJ6GpLiDFLmOjZBwovTS2A9dSeQ+E
	 jvGXySHaizfPj7NhhGsejaEdgDnKluj5F9RtAjBHWZXUF77CSTrFa4jtbh0RKyItwQ3sU
	 Tp/b3oq5oKwcJqq7SaTy1oQd8PbS/RGcOz2h10LHtuuyMvRBks4HKcfIZXhSTV26kTzmn
	 faTDeHI45qvULSylRTyH2S+sAHOLgyTh1yZHwjthRbJLl/hpYjG0ICw9v1Q0p2V+3QLfT
	 SJAzVnvg+PL76WzNjR8ch0iu4yJinsPHg3fRzY/3YPObZocFsURjKvFokvfQ1muz3vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IDmBh1zi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0DF1606A31F
	for <linux-cifs@vger.kernel.org>; Wed, 30 Dec 2026 09:36:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IDmBh1zi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 52D8F1F000D9;
	Wed, 30 Dec 2026 09:36:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798623366;
	bh=MfiVKYkIwsz6+iECL0NH27UUZ/QmdB2/Ksf/Jd+GLI4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=IDmBh1zikhHhO6/ZT2N2wBICUSC3HqNO8yn9g3i0ac9r6w2LWBnULY5moJEeFO3j+
	 c46Gp+gq5IokSMQOoBVkAxS/WK8s+Rv9e9QB+qKmUdxxuiR7icQRol85SVfAwcM5kI
	 WV9iceQf6IYyc45ifQNxzJl9Rb4NLKgAUWhXGHw9wnruHXeDEDf1tCaIpDQ9XXpnuQ
	 WAebU69kOQ3Wt9nT5emFWQFPfOKJmPxLA9AWWLTIyVAJoQAZgelgu7K9Ccz7OfOvDD
	 MgJFBNZ5K0CwBGw/4hnwnZHIX+Y4a5XahC7dprXL99GyBWmxhRkAVB8pj+QIeaeih2
	 9xTjFaTXO8J0g==
Message-ID: <sashiko-outbox-292620@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 1/4] ksmbd: enforce mandatory encryption and keep
 required signing
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hang Nan" <nanx95726@gmail.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261230091438.302297-2-nanx95726@gmail.com>
References: <20261230091438.302297-1-nanx95726@gmail.com>
 <20261230091438.302297-2-nanx95726@gmail.com>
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
Date: Wed, 30 Dec 2026 09:36:05 +0000

Thank you for your contribution! Sashiko AI review found 11 potential
issues to consider:
- [Critical] ksmbd: NULL sess->user dereference on multichannel binding
  after failed setup
- [High] ksmbd: uninitialized sign_session on binding path in
  ntlm/krb5_authenticate()
- [High] ksmbd: SessionId 0 with BINDING flag bypasses mandatory
  encryption
- [Medium] ksmbd: commented-out encryption flag in krb5_authenticate()
  reauth
- [Medium] ksmbd: reconnect else branch in smb2_sess_setup() expires
  bound session
- [Medium] ksmbd: premature auth_lock release before state update in
  smb2_sess_setup()
- [Medium] ksmbd: missing auth_lock revalidation and state bugs in
  smb2_sess_setup()
- [Medium] ksmbd: auth_lock revalidation failure sends plaintext error
  reply
- [Medium] ksmbd: compound check ignores kerberos expiry under auth_lock
  contention
- [Low] ksmbd: NTLM reauth of valid Kerberos session leaves
  kerberos_expiry set
- [Low] ksmbd: ECHO keys_ready check omits sess->sign for IN_PROGRESS
  sessions
--

commit 698139aca26f4eb8734f6b69e520b4ba04d682fe
Author: Hang Nan <nanx95726@gmail.com>

ksmbd: enforce mandatory encryption and keep required signing

This commit records mandatory session encryption in sess->enc_required,
preserves negotiated signing when encryption is not mandatory, and adds
sess->auth_lock and sess->reauth to serialize session setup,
reauthentication, and Kerberos expiry transitions.

> diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
> index da42fab68feb1..fb88fbae21b3b 100644
> --- a/fs/smb/server/smb2pdu.c
> +++ b/fs/smb/server/smb2pdu.c

[ ... ]

> @@ -1221,8 +1275,17 @@ int smb2_check_user_session(struct ksmbd_work *wor=
k)
>  		if (!work->next_smb2_rcv_hdr_off && sess_id)
>  			work->sess =3D ksmbd_session_lookup_all_states(conn, sess_id);
>  		if (work->sess) {
> +			bool keys_ready;
> +			int state =3D smb2_session_state(work->sess);
> +
> +			/* Pairs with smp_store_release(&sess->enc, true). */
> +			keys_ready =3D smp_load_acquire(&work->sess->enc);
> +			if (READ_ONCE(work->sess->reauth))
> +				keys_ready =3D true;
>  			if (!smb2_session_kerberos_expired(work->sess) &&
> -			    work->sess->state !=3D SMB2_SESSION_VALID) {
> +			    state !=3D SMB2_SESSION_VALID &&
> +			    !(state =3D=3D SMB2_SESSION_IN_PROGRESS &&
> +			      keys_ready)) {
>  				ksmbd_user_session_put(work->sess);
>  				work->sess =3D NULL;
>  			}

[Severity: Low]
Should keys_ready also check smp_load_acquire(&work->sess->sign), as the
non-ECHO path below does?

For a signed-only session (sess->enc is false, sess->sign is true) still
in SMB2_SESSION_IN_PROGRESS, a signed SMB2_ECHO arriving before
sess->state becomes SMB2_SESSION_VALID will have work->sess dropped,
skipping request signature verification and returning an unsigned ECHO
response.

[ ... ]

> @@ -1248,7 +1311,7 @@ int smb2_check_user_session(struct ksmbd_work *work)
>  			return -EINVAL;
>  		}
>  		smb2_session_kerberos_expired(work->sess);
> -		if (work->sess->state !=3D SMB2_SESSION_VALID) {
> +		if (smb2_session_state(work->sess) !=3D SMB2_SESSION_VALID) {
>  			pr_err("compound request on a non-valid session (state %d)\n",
>  					work->sess->state);
>  			if (smb2_session_kerberos_expired(work->sess) &&

[Severity: Medium]
Can a chained command in a compound request bypass Kerberos expiration
here when sess->auth_lock is held?

smb2_session_kerberos_expired() now returns true without changing
sess->state when mutex_trylock(&sess->auth_lock) fails, such as during a
concurrent valid-session reauthentication or binding.  Because this
caller discards that return value and only checks whether
smb2_session_state() left SMB2_SESSION_VALID, it falls through and
returns 1, allowing disallowed chained commands on an expired session.

[ ... ]

> @@ -2542,6 +2630,24 @@ static int ntlm_authenticate(struct ksmbd_work *wo=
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
> +		if (sess->enc_required)
> +			rsp->SessionFlags |=3D SMB2_SESSION_FLAG_ENCRYPT_DATA_LE;
> +		if (work->session_setup_reauth ||
> +		    (READ_ONCE(sess->kerberos_expiry) &&
> +		     ktime_get_real_seconds() >=3D READ_ONCE(sess->kerberos_expiry)))
> +			WRITE_ONCE(sess->kerberos_expiry, 0);
> +		rc =3D 0;
> +		goto out;
> +	}

[Severity: Low]
Should sess->kerberos_expiry be cleared unconditionally on NTLM
reauthentication?

If a client proactively reauthenticates a still-valid Kerberos session
via NTLM before kerberos_expiry elapses, work->session_setup_reauth is
false and the timestamp check fails.  The superseded kerberos_expiry
remains armed and will later expire the NTLM-reauthenticated session.

> @@ -2550,27 +2656,28 @@ static int ntlm_authenticate(struct ksmbd_work *w=
ork,

[ ... ]

>  	if (smb3_encryption_negotiated(conn) &&
>  			!(req->Flags & SMB2_SESSION_REQ_FLAG_BINDING)) {
>  		conn->ops->generate_encryptionkey(conn, sess);
> -		sess->enc =3D true;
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
> +			sign_session =3D false;
> +		}
>  	}

[Severity: High]
Can a client bypass mandatory global encryption by sending a standalone
SESSION_SETUP with SessionId 0 and SMB2_SESSION_REQ_FLAG_BINDING set?

smb2_check_message() only rejects SMB2_SESSION_REQ_FLAG_BINDING in
compound requests, and smb2_sess_setup() handles !req->hdr.SessionId by
creating a new session with conn->binding =3D false without rejecting the
flag.  Both ntlm_authenticate() and krb5_authenticate() check the raw
req->Flags instead of !binding, so they skip generate_encryptionkey(),
sess->enc_required, and smp_store_release(&sess->enc, true), leaving the
session able to send plaintext requests even under mandatory encryption.

The error path in smb2_sess_setup() has the same raw req->Flags check
instead of work->session_setup_binding, so a failed SessionId-0 setup
with BINDING set also skips ksmbd_session_unregister() and leaves the
failed session registered.

[ ... ]

> @@ -2589,6 +2696,22 @@ static int ntlm_authenticate(struct ksmbd_work *wo=
rk,
>  		}
>  	}
> =20
> +	/*
> +	 * Publish encryption and signing only after the channel and its
> +	 * signing key exist.  A pipelined request keeps an IN_PROGRESS
> +	 * session only when sess->enc is set, and must not observe key
> +	 * material or channel signing keys that are still being derived.
> +	 */
> +	if (smb3_encryption_negotiated(conn) &&
> +	    !(req->Flags & SMB2_SESSION_REQ_FLAG_BINDING)) {
> +		/* Pairs with smp_load_acquire(&sess->enc). */
> +		smp_store_release(&sess->enc, true);
> +	}
> +	if (sign_session) {
> +		/* Pairs with smp_load_acquire() of sess->sign. */
> +		smp_store_release(&sess->sign, true);
> +	}

[Severity: High]
Is sign_session read uninitialized here on every multichannel binding
request?

Both ntlm_authenticate() and krb5_authenticate() declare sign_session
without an initializer and jump over its assignment via
"goto binding_session" when sess->state =3D=3D SMB2_SESSION_VALID and
conn->binding is true.  If the uninitialized stack byte is non-zero,
smp_store_release(&sess->sign, true) spuriously enables mandatory
signing on the bound session, breaking unsigned requests and violating
the sess->sign =3D=3D false invariant on mandatory-encryption sessions.

[ ... ]

> @@ -2640,39 +2770,43 @@ static int krb5_authenticate(struct ksmbd_work *w=
ork,
>  	rsp->SecurityBufferLength =3D cpu_to_le16(out_len);
> =20
>  	/*
> +	if (reauth && sess->enc_required)
> +		rsp->SessionFlags |=3D SMB2_SESSION_FLAG_ENCRYPT_DATA_LE;
> +
>  	 * If session state is SMB2_SESSION_VALID, We can assume
>  	 * that it is reauthentication. And the user/password
>  	 * has been verified, so return it here.
>  	 */

[Severity: Medium]
Was the SMB2_SESSION_FLAG_ENCRYPT_DATA_LE assignment accidentally placed
inside the block comment?

Because it is commented out, Kerberos reauthentication of a
mandatory-encryption session returns rsp->SessionFlags =3D=3D 0, causing
clients that refresh the flag to stop encrypting requests that ksmbd
then rejects with STATUS_ACCESS_DENIED.  Commit "ksmbd: do not derive
encryption keys for guest sessions" later uncomments this block, but
this patch is broken on its own for bisection and standalone backports.

[ ... ]

> @@ -3000,14 +3182,52 @@ int smb2_sess_setup(struct ksmbd_work *work)

[ ... ]

> +	mutex_lock(&sess->auth_lock);
> +	auth_locked =3D true;
> +	if ((starting_reauth &&
> +	     (READ_ONCE(sess->state) !=3D SMB2_SESSION_EXPIRED ||
> +	      cmpxchg(&sess->reauth, false, true))) ||
> +	    (work->session_setup_reauth && !starting_reauth &&
> +	     !(READ_ONCE(sess->state) =3D=3D SMB2_SESSION_IN_PROGRESS &&
> +	       READ_ONCE(sess->reauth))) ||
> +	    (initial_setup &&
> +	     (READ_ONCE(sess->state) !=3D SMB2_SESSION_IN_PROGRESS ||
> +	      sess->user)) ||
> +	    (valid_reauth &&
> +	     READ_ONCE(sess->state) !=3D SMB2_SESSION_VALID)) {

[Severity: Medium]
Should this post-auth_lock check also revalidate that sess->state is
still SMB2_SESSION_VALID for multichannel binding requests?

The binding branch reads sess->state before taking sess->auth_lock and
sets none of the four flags checked here.  If expiry or an NTLM
reauthentication changes sess->state before auth_lock is acquired:

CPU0 (binding)                    CPU1 (expiry / reauth)
smb2_sess_setup()
  state =3D smp_load_acquire(&sess->state)
  /* observes VALID */
                                  mutex_lock(&sess->auth_lock)
                                  sess->state =3D EXPIRED (or IN_PROGRESS)
                                  mutex_unlock(&sess->auth_lock)
  mutex_lock(&sess->auth_lock)
  /* no binding revalidation */
  ntlm_authenticate()
    /* state !=3D VALID: skips goto binding_session */
    sess->sign =3D true;            <-- corrupts policy
  smp_store_release(&sess->state, VALID)  <-- revives expired session

In both ntlm_authenticate() and krb5_authenticate(), falling past
"if (sess->state =3D=3D SMB2_SESSION_VALID)" runs initial-setup policy
(even setting sess->sign on an enc_required session), and the completion
path then overwrites sess->state back to SMB2_SESSION_VALID and clears
sess->reauth.

> +		mutex_unlock(&sess->auth_lock);
> +		auth_locked =3D false;
> +		work->sess =3D NULL;
> +		ksmbd_user_session_put(sess);
> +		sess =3D NULL;
> +		rc =3D -EACCES;
> +		goto out_err;
> +	}

[Severity: Medium]
Does clearing work->sess here cause an encrypted reauthentication
request that fails revalidation to get a plaintext error reply?

__handle_ksmbd_work() only calls conn->ops->encrypt_resp(work) when
work->sess is non-NULL.  On a mandatory-encryption session where two
encrypted reauthentication requests race on auth_lock, the loser drops
work->sess and sends STATUS_REQUEST_NOT_ACCEPTED in plaintext instead of
encrypted with the session key.

[ ... ]

> @@ -3120,11 +3340,19 @@ int smb2_sess_setup(struct ksmbd_work *work)
>  	if (rc < 0) {
>  		bool setup_in_progress =3D sess &&
>  			READ_ONCE(sess->state) =3D=3D SMB2_SESSION_IN_PROGRESS &&
> -			!(req->Flags & SMB2_SESSION_REQ_FLAG_BINDING);
> +			!(req->Flags & SMB2_SESSION_REQ_FLAG_BINDING) &&
> +			!work->session_setup_reauth;
> =20
>  		/* Authentication errors must not leave the new session published. */
> -		if (setup_in_progress)
> +		if (setup_in_progress) {
> +			/*
> +			 * Let a concurrent setup waiting on auth_lock observe
> +			 * that this session failed instead of authenticating
> +			 * an unregistered session.
> +			 */
> +			WRITE_ONCE(sess->state, SMB2_SESSION_EXPIRED);
>  			ksmbd_session_unregister(conn, sess);
> +		}

[Severity: Critical]
Can setting sess->state to SMB2_SESSION_EXPIRED before unregistering
trigger a NULL pointer dereference on sess->user from a concurrent
multichannel binding request?

An unauthenticated remote peer on connection 1 can create an IN_PROGRESS
session with sess->user =3D=3D NULL via NtLmNegotiate and then fail a second
SESSION_SETUP before sess->user is assigned, while connection 2 binds to
that session ID:

CPU0 (conn 1, failed setup)       CPU1 (conn 2, binding)
smb2_sess_setup()                 smb2_sess_setup()
  ...                               sess =3D ksmbd_session_lookup_slowpath()
  WRITE_ONCE(sess->state,
             SMB2_SESSION_EXPIRED)
                                    state =3D smp_load_acquire(&sess->state)
                                    /* state !=3D IN_PROGRESS */
                                    user_guest(sess->user)
                                      <-- NULL pointer dereference
  ksmbd_session_unregister(...)

In the binding branch of smb2_sess_setup(), only SMB2_SESSION_IN_PROGRESS
is rejected before calling user_guest(sess->user), which dereferences
user->flags unconditionally.  Checking !sess->user (or state !=3D
SMB2_SESSION_VALID) before user_guest() would close this.

[ ... ]

> @@ -3196,6 +3430,13 @@ int smb2_sess_setup(struct ksmbd_work *work)
>  			rsp->hdr.Status =3D STATUS_INSUFFICIENT_RESOURCES;
>  	}
> =20
> +	if (authenticated && work->session_setup_reauth)
> +		WRITE_ONCE(sess->reauth, false);
> +	if (auth_locked) {
> +		mutex_unlock(&sess->auth_lock);
> +		auth_locked =3D false;
> +	}

[Severity: Medium]
Does clearing sess->reauth and releasing sess->auth_lock before
destroy_previous_session() and the final state update break session
serialization?

destroy_previous_session() drops conn->srv_mutex and can sleep up to 120
seconds in ksmbd_conn_wait_idle_sess(), and on multichannel another
connection uses a separate srv_mutex:

CPU0 (reauth completing)          CPU1 (concurrent reauth / expiry)
smb2_sess_setup()
  WRITE_ONCE(sess->reauth, false)
  mutex_unlock(&sess->auth_lock)
  destroy_previous_session()
    ksmbd_conn_unlock(conn)
                                  mutex_lock(&sess->auth_lock)
                                  /* reauth fails or ticket expires */
                                  WRITE_ONCE(sess->state, EXPIRED)
                                  mutex_unlock(&sess->auth_lock)
  smp_store_release(&sess->state,
                    VALID)        <-- revives expired session

Unlocked WRITE_ONCE(sess->reauth, false) below can also clobber a newly
started concurrent reauthentication.  In addition, clearing sess->reauth
while sess->state is still SMB2_SESSION_IN_PROGRESS opens a window where
concurrent requests on an expired-session reauthentication fail with
STATUS_USER_SESSION_DELETED and signed non-encrypted ECHO drops
work->sess.

> @@ -3206,12 +3447,16 @@ int smb2_sess_setup(struct ksmbd_work *work)
>  			destroy_previous_session(conn, sess->user, previous_session_id);
>  		if (!ksmbd_conn_need_reconnect(conn)) {
>  			ksmbd_conn_set_good(conn);
> +			WRITE_ONCE(sess->reauth, false);
>  			/*
>  			 * The session's keys are generated by now. Pairs with
>  			 * smp_load_acquire() where a binding request is
>  			 * verified with them.
>  			 */
>  			smp_store_release(&sess->state, SMB2_SESSION_VALID);
> +		} else {
> +			WRITE_ONCE(sess->reauth, false);
> +			WRITE_ONCE(sess->state, SMB2_SESSION_EXPIRED);
>  		}
>  	}

[Severity: Medium]
Can this else branch expire a live multichannel session belonging to
other connections while still returning STATUS_SUCCESS?

Another session's logoff or destroy_previous_session() can set
conn->status to KSMBD_SESS_NEED_RECONNECT via ksmbd_all_conn_set_status()
without holding conn->srv_mutex.  Unlike out_err above, this else branch
does not guard against SMB2_SESSION_REQ_FLAG_BINDING, runs without
sess->auth_lock, leaves kerberos_expiry non-zero (preventing reclamation
of a new Kerberos session), and executes after ksmbd_iov_pin_rsp() has
already pinned the STATUS_SUCCESS response.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230091438.3022=
97-1-nanx95726@gmail.com?part=3D1
