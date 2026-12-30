Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798610237;
	b=k87rCaVLUWWgv/oFBLS4u/XZjsEsMgFpDTGqTLTjOK0Vu0hBFeMtE39kkvWHKiMgU+XI
	 YOonB3ANuVo8h4Z6DTE+RV3b5IQKrnjEjXktEu9ZARITf07NOb+8EwNjIlFilTOqk/3KM
	 KcWL6cZHPp7hsemUaIZ4XgfG00PYXN1QQ9RgEzr93qBnqMPvKtvZezGiD6vfhHY5qD5PS
	 LTct0qq4nd+lOVzAdAr2oXSw1s7wekp7G046TwSAh5RfikXGOgS9372lrJ18Fou8noY2Z
	 n1NuyiEuplBnDE4d/vLByH3hiiCPlWW8jKt/EFmMu2C5qP9EReSaUzd3O9+q/Zr8r2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798610237;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=VxhD/w+3Df2a2/uIbBqHX6pUklomW9Xv3fz8uCbz5Hs=;
	b=MrjDKV+2rarldcqReo58nBvdcITq8qIj56ksBm32f6PPmjMIt6FT+4491Uvb1JYmTDqD
	 /wu8zg5bZ6ytHc5EsTAsnT5PEXjyNORUPk9FIHiUSZX4Vf37HeaIJo0D2twi4OiMZk/ZC
	 71SG/eP49D1wX5o8eqveZ9TYHCy4B5nDnEHAQVCBnWBJv8qJbJQhwoMsuXIfeh6P/iRSg
	 pwKuLBUwn1lQVUSh1eGpQMqMW2vXMgTtcgL2PxB6gwuSqOVKE99mMPJ8XPHMJkelN8Pbf
	 MORcO5dUosn7UrmPScVSnj2tUCbby8kgJwMCO8CwCvzbXcdC4Trc2SFfLpLbVwzXnrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OrfWLlGa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD62E606A31F
	for <linux-cifs@vger.kernel.org>; Wed, 30 Dec 2026 05:57:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OrfWLlGa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 75F111F000DA;
	Wed, 30 Dec 2026 05:57:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798610237;
	bh=VxhD/w+3Df2a2/uIbBqHX6pUklomW9Xv3fz8uCbz5Hs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OrfWLlGaxUHgDu06qCaPeKQNGvBVjOMxOhbxxsk6CQa3I9FwxsWmY+xAkb+NWb/x6
	 Wck4+P5V2y9dSTuT+DHlBYf6P1m0ct/0jEnpqTcQGC0Baw+S4350lPIG5e1lgScypQ
	 gQuO4beO9TIYBbkRCJlJRBgGmSsVpNiXhjDH8LBb7pp6lKNVspPnfNS0Z7mXyDZBjk
	 wWcax2a7VeA+TK6PH27yd+pPoJcJPX48wg9YjN+BjO4OSQY8ijGGeDkTi1jO+STV0e
	 7rkYwgGJc+q+5FROw6+eDsBboF7do90onrWUiyy2ohPcb+oCwLsQ3JUxdAZsl4344p
	 /o73WpEacaA7w==
Message-ID: <sashiko-outbox-292329@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 3/4] ksmbd: do not derive encryption keys for guest
 sessions
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hang Nan" <nanx95726@gmail.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261230054300.204891-4-nanx95726@gmail.com>
References: <20261230054300.204891-1-nanx95726@gmail.com>
 <20261230054300.204891-4-nanx95726@gmail.com>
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
Date: Wed, 30 Dec 2026 05:57:17 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] ksmbd: guest/anonymous sessions bypass global mandatory
  encryption
- [Medium] ksmbd: ntlm_authenticate() sets IS_NULL and skips user check
  on reauth
- [Medium] ksmbd: lost session_setup_reauth on NTLM round 2 races with
  key reads
- [Medium] ksmbd: missing per-session lock in smb2_sess_setup() races
  with key reads
- [Low] ksmbd: commit message inaccurately claims smp_load_acquire()
  addition
--

commit ba664f668df987391291fe166a43c733eab26e0a
Author: Hang Nan <nanx95726@gmail.com>

ksmbd: do not derive encryption keys for guest sessions

This commit skips SMB3 encryption key derivation for guest and anonymous
sessions, sets SMB2_SESSION_FLAG_IS_GUEST and SMB2_SESSION_FLAG_IS_NULL
in NTLM and Kerberos session setup, publishes sess->enc with
smp_store_release(), and checks sess->enc in tree connect and RDMA
transform paths.

> Publish sess->enc with smp_store_release() after generate_encryptionkey()
> fills the key buffers, and read it with smp_load_acquire() in
> ksmbd_get_encryption_key().  A pipelined encrypted request for an
> IN_PROGRESS session can otherwise observe the flag before the key writes
> are visible on weakly ordered CPUs.

[Severity: Low]
Is this commit message description accurate?  smp_load_acquire(&sess->enc)
in ksmbd_get_encryption_key() was already added in commit "ksmbd: enforce
mandatory encryption and keep required signing".  The only change in
fs/smb/server/auth.c in this patch removes the comment about IN_PROGRESS
reauthentication, which the commit message does not mention.

> diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
> index d1a8147c50675..33977dd44a42a 100644
> --- a/fs/smb/server/smb2pdu.c
> +++ b/fs/smb/server/smb2pdu.c

[ ... ]

> @@ -2522,6 +2523,7 @@ static int ntlm_authenticate(struct ksmbd_work *wor=
k,
>  		 * on reauthetication.
>  		 */
>  		if (conn->binding =3D=3D false && ksmbd_anonymous_user(user)) {
> +			rsp->SessionFlags =3D SMB2_SESSION_FLAG_IS_NULL_LE;
>  			ksmbd_free_user(user);
>  			return 0;
>  		}

[Severity: Medium]
Can this branch set SMB2_SESSION_FLAG_IS_NULL_LE and skip user verification
for a non-anonymous session?

When sess->state =3D=3D SMB2_SESSION_VALID, this checks only the incoming
anonymous user before ksmbd_compare_user(sess->user, user).  Reauthenticati=
ng
an established authenticated or guest session with an empty NTLM username
skips ksmbd_compare_user() and NTLM credential verification, returns
STATUS_SUCCESS, and reports SMB2_SESSION_FLAG_IS_NULL_LE while keeping the
original sess->user and signing/encryption state.

Checking ksmbd_anonymous_user(sess->user) here as well would avoid matching
non-anonymous sessions.

[ ... ]

> -	if (smb3_encryption_negotiated(conn) &&
> +	if (!guest && smb3_encryption_negotiated(conn) &&
>  			!(req->Flags & SMB2_SESSION_REQ_FLAG_BINDING)) {
>  		conn->ops->generate_encryptionkey(conn, sess);
> -		sess->enc =3D true;
> +		/*
> +		 * Publish sess->enc only after
> +		 * generate_encryptionkey() has written the key
> +		 * buffers; readers pair this with
> +		 * smp_load_acquire() in ksmbd_get_encryption_key().
> +		 */
> +		smp_store_release(&sess->enc, true);
>  		if (server_conf.flags & KSMBD_GLOBAL_FLAG_SMB2_ENCRYPTION) {
>  			rsp->SessionFlags =3D SMB2_SESSION_FLAG_ENCRYPT_DATA_LE;
>  			sess->enc_required =3D true;

[Severity: Medium]
Does NTLM reauthentication of an expired Kerberos session lose
work->session_setup_reauth on round 2 and overwrite live encryption keys
while lockless readers copy them?

On round 1 (NtLmNegotiate), smb2_sess_setup() sees SMB2_SESSION_EXPIRED,
sets work->session_setup_reauth, and writes SMB2_SESSION_IN_PROGRESS to
sess->state.  Round 2 (NtLmAuthenticate) runs in a new ksmbd_work that sees
SMB2_SESSION_IN_PROGRESS instead of SMB2_SESSION_EXPIRED, so
work->session_setup_reauth stays false and ntlm_authenticate() falls
through into generate_encryptionkey() while sess->enc is already true:

CPU0 (NTLM round 2)               CPU1 (encrypted request)
smb2_sess_setup()
  sess->state =3D=3D IN_PROGRESS
  session_setup_reauth =3D false
  ntlm_authenticate()
    generate_encryptionkey()      ksmbd_get_encryption_key()
      write smb3decryptionkey       smp_load_acquire(&sess->enc) =3D=3D true
                                    memcpy(..., smb3decryptionkey)
                                      <-- data race / torn key read

Because ksmbd_get_encryption_key() copies the key buffers without a lock in
SMB2_SESSION_IN_PROGRESS, concurrent encrypted traffic on the same or a
bound multichannel connection can read torn keys.

Skipping the session_setup_reauth early return also leaves
sess->kerberos_expiry set (so the next request re-expires the session) and
causes a failed round 2 to unregister the live session in out_err.

[ ... ]

> -	if (smb3_encryption_negotiated(conn) &&
> +	if (!guest && smb3_encryption_negotiated(conn) &&
>  	    !(req->Flags & SMB2_SESSION_REQ_FLAG_BINDING)) {
>  		conn->ops->generate_encryptionkey(conn, sess);
> -		sess->enc =3D true;
> +		/*
> +		 * Publish sess->enc only after
> +		 * generate_encryptionkey() has written the key
> +		 * buffers; readers pair this with
> +		 * smp_load_acquire() in ksmbd_get_encryption_key().
> +		 */
> +		smp_store_release(&sess->enc, true);
>  		if (server_conf.flags & KSMBD_GLOBAL_FLAG_SMB2_ENCRYPTION) {
>  			rsp->SessionFlags =3D SMB2_SESSION_FLAG_ENCRYPT_DATA_LE;
>  			sess->enc_required =3D true;

[Severity: Medium]
Can a concurrent SMB2_SESSION_SETUP re-enter key derivation while
destroy_previous_session() drops conn->srv_mutex and race with lockless
key reads?

smb2_sess_setup() only holds conn->srv_mutex and publishes sess->enc before
calling destroy_previous_session() and setting SMB2_SESSION_VALID.  When
PreviousSessionId points to a session on another connection,
destroy_previous_session() unlocks conn->srv_mutex while waiting for the
old session to go idle:

CPU0 (setup 1)            CPU1 (setup 2)          CPU2 (encrypted req)
krb5_authenticate()
  generate_encryptionkey()
  sess->enc =3D true
destroy_previous_session()
  ksmbd_conn_unlock(conn)
                          smb2_sess_setup()
                            state =3D=3D IN_PROGRESS
                            krb5_authenticate()
                              generate_encryptionkey()
                                write keys        ksmbd_get_encryption_key()
                                                    memcpy() <-- torn read

Because sess->state is still SMB2_SESSION_IN_PROGRESS, the second setup
overwrites the key buffers in place while ksmbd_get_encryption_key() copies
them locklessly.  If that second setup fails authentication instead,
out_err unregisters sess and CPU0 later marks the unregistered session
SMB2_SESSION_VALID.

[ ... ]

> @@ -3343,9 +3381,9 @@ int smb2_tree_connect(struct ksmbd_work *work)
>  		rsp->hdr.Id.SyncId.TreeId =3D cpu_to_le32(status.tree_conn->id);
>  		share =3D status.tree_conn->share_conf;
> =20
> -		/* A share that requires encryption needs a negotiated SMB3 cipher. */
> +		/* A share that requires encryption needs a session that can encrypt. =
*/
>  		if (test_share_config_flag(share, KSMBD_SHARE_FLAG_ENCRYPT_DATA) &&
> -		    !smb3_encryption_negotiated(conn)) {
> +		    (!smb3_encryption_negotiated(conn) || !sess->enc)) {
>  			ksmbd_tree_conn_disconnect(sess, status.tree_conn);
>  			status.tree_conn =3D NULL;
>  			share =3D NULL;

[Severity: High]
Does this allow guest and anonymous sessions to bypass server-wide
mandatory encryption (KSMBD_GLOBAL_FLAG_SMB2_ENCRYPTION)?

Because ntlm_authenticate() and krb5_authenticate() now skip the encryption
block when guest is true, both sess->enc and sess->enc_required remain
false.  __process_request() only rejects plaintext requests when
work->sess->enc_required is set, and smb2_tree_connect() checks only
per-share KSMBD_SHARE_FLAG_ENCRYPT_DATA, which share_config_request() does
not inherit from KSMBD_GLOBAL_FLAG_SMB2_ENCRYPTION.

As a result, an unauthenticated SMB3 client using a guest or anonymous
session can connect to IPC$ or any guest share without per-share encryption
enabled and transfer traffic in plaintext despite global mandatory
encryption.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230054300.2048=
91-1-nanx95726@gmail.com?part=3D3
