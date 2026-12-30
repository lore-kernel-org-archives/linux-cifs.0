Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798623217;
	b=bdWP9h0tLjS/XR6uPWVnkJ2U/07G7bUyvx2CTj9mXZWKudZyDnkWJcKlBbaxsIAw6H1s
	 AJc74URHlDCi6Bn30f5u1qF+9J3kpyxVx2c6x93ADR2vfeoazzq5kFGMm4dGpFdeplvOv
	 PHkFT+8e1KXb9gtFF/KgT4XtewFaKl1i3JyHNx8DgLE6U1itu+n49afb1lEnq3UlYFDHq
	 UvZb++PbOp20BOrwx0lnNXmGLtiWMlpedF8qXMtImK3Qpy8UApHKAWjNXhCfogibO9DBJ
	 gs4OCYIJ9ip79ME8SXoxVvQF/vPERkOc5DBuAEPaY4fj9qVWgnBAdsD3WoGcxj1ZCyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798623217;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=zdXg4tflVyViFKVYnw7um6IjOYT+qPJBxDn8sF8oDNI=;
	b=EmStrG6of3KQ1nS8wzYbhHME8xk4ykf0w2zR4cvmMW0UROd0XTd7+AYSYAgMX6PFPx7L
	 Wt9sjEv81B8/0Yr8AuUnoC6fXM1+3/fptIlv8NQLqJWnY6LjVGI95m6U630UKMz+BSqi5
	 IJpJ5My1n88qrIqhr0iUfNx5Xy4Tr8hMxp1xaiGiqL27ENctmwcHhJFiyKn77UF7KnT0c
	 OZtKXgXIcpEf6psSIaNF2c8UjcZ84LlRqWpcn5RjZ08G72zkmuS9YE8o0q9Wl1i6TuasC
	 haLznY2bRlmGZev0+b63t2xvJzPfriE/E8j97GCcCu4Ckss1+BmpJ4M94aFeX4p6MHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R1CVXqkb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D065A606A31F
	for <linux-cifs@vger.kernel.org>; Wed, 30 Dec 2026 09:33:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R1CVXqkb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 52FF71F000D9;
	Wed, 30 Dec 2026 09:33:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798623217;
	bh=zdXg4tflVyViFKVYnw7um6IjOYT+qPJBxDn8sF8oDNI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=R1CVXqkbfX9MV7dTWh0w855aChv3dTkCApsrsq/0wTUct8pfpv1mVQD4sdc0hlO5T
	 Eososd/Um92Giiiu0wr9JB2lpAygIZ/P69UlxLgCESbbLuJVc07FnPnEMDiw+JJef8
	 mfKPVobMxNqrlefOvnmDZQjDecjJEBUEcgmVlzM2zdqAVE8IMfD/g6okD8lFEbAuzH
	 7O4gQsie9cyAcSTpITcNiY9+ByHlO8PnH2RyhxZ2u7G6wu5Ta5dDi0VdU18fHo+yXB
	 fgm6yVr0h+tV5Vo03YzQ9YxuU8nBDRvnXmHOZXsnQakNrZa2OPWAvNsOdPPskADWNy
	 0xRveZuLHoACQ==
Message-ID: <sashiko-outbox-292612@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 3/4] ksmbd: do not derive encryption keys for guest
 sessions
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hang Nan" <nanx95726@gmail.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261230091438.302297-4-nanx95726@gmail.com>
References: <20261230091438.302297-1-nanx95726@gmail.com>
 <20261230091438.302297-4-nanx95726@gmail.com>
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
Date: Wed, 30 Dec 2026 09:33:36 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Critical] ksmbd: NULL sess->user dereference racing failed setup with
  binding
- [High] ksmbd: uninitialized sign_session read on multichannel binding
- [Medium] ksmbd: smb3_11_final_sess_setup_resp() still signs anonymous
  SMB3 responses
- [Medium] ksmbd: guest/anonymous sessions derive SMB3 signing keys and
  sign responses
- [Low] ksmbd: ntlm_authenticate() returns IS_NULL for empty-name guest
  reauth
--

commit d83de80cde33b0c6ca61e44e6057414c35dbde12
Author: Hang Nan <nanx95726@gmail.com>

ksmbd: do not derive encryption keys for guest sessions

This commit skips SMB3 encryption key derivation and publication for guest
and anonymous sessions in ntlm_authenticate() and krb5_authenticate(), sets
SMB2_SESSION_FLAG_IS_GUEST_LE or SMB2_SESSION_FLAG_IS_NULL_LE on those
sessions, rejects related SESSION_SETUP commands in encrypted compounds,
and checks sess->enc in tree connect and RDMA transform paths.

> diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
> index 6ee9463c7c2f4..e16525fd24b3c 100644
> --- a/fs/smb/server/smb2pdu.c
> +++ b/fs/smb/server/smb2pdu.c

[ ... ]

> @@ -2549,6 +2549,7 @@ static int ntlm_authenticate(struct ksmbd_work *wor=
k,
>  	bool binding =3D conn->binding;
>  	bool reauth;
>  	bool sign_session;
> +	bool guest;
>  	int sz, rc;

[Severity: High]
Can sign_session be read uninitialized on multichannel binding?

When sess->state =3D=3D SMB2_SESSION_VALID and conn->binding is true,
ntlm_authenticate() jumps straight to binding_session, skipping the
assignment to sign_session.  The later check at if (sign_session) then
reads an uninitialized stack bool and can spuriously publish
sess->sign =3D true on a session that did not require signing, causing
subsequent unsigned requests to fail with STATUS_ACCESS_DENIED.

krb5_authenticate() has the same uninitialized sign_session read on its
binding_session jump.  Initializing sign_session to false in both
functions avoids this.

> @@ -2586,6 +2587,7 @@ static int ntlm_authenticate(struct ksmbd_work *wor=
k,
>  		if (conn->binding =3D=3D false &&
>  		    ksmbd_anonymous_user(user) &&
>  		    ksmbd_anonymous_user(sess->user)) {
> +			rsp->SessionFlags =3D SMB2_SESSION_FLAG_IS_NULL_LE;
>  			ksmbd_free_user(user);
>  			rc =3D 0;
>  			goto out;

[Severity: Low]
Should this check user_guest(sess->user) before setting
SMB2_SESSION_FLAG_IS_NULL_LE?

If ksmbd.mountd returns an empty account name with
KSMBD_USER_FLAG_GUEST_ACCOUNT set, initial NTLM setup and
krb5_authenticate() both prioritize user_guest() and report
SMB2_SESSION_FLAG_IS_GUEST_LE, whereas this reauthentication fast path
reports SMB2_SESSION_FLAG_IS_NULL_LE instead.

> @@ -2629,8 +2631,18 @@ static int ntlm_authenticate(struct ksmbd_work *wo=
rk,
>  			rc =3D -EPERM;
>  			goto out;
>  		}
> +		if (conn->binding =3D=3D false && ksmbd_anonymous_user(sess->user))
> +			rsp->SessionFlags =3D SMB2_SESSION_FLAG_IS_NULL_LE;
>  	}

[Severity: Medium]
Does smb3_11_final_sess_setup_resp() still force signing on the final SMB3
SESSION_SETUP response for anonymous sessions?

__handle_ksmbd_work() signs the reply whenever
smb3_11_final_sess_setup_resp() returns true, even when work->sess->sign
is false, and that helper only excludes user_guest():

fs/smb/server/smb2pdu.c:smb3_11_final_sess_setup_resp() {
	...
	if (le16_to_cpu(rsp->Command) =3D=3D SMB2_SESSION_SETUP_HE &&
	    sess->user && !user_guest(sess->user) &&
	    rsp->Status =3D=3D STATUS_SUCCESS)
		return true;
	...
}

With SMB2_SESSION_FLAG_IS_NULL_LE now set here and in krb5_authenticate(),
every successful SMB3 anonymous SESSION_SETUP response goes out with both
SMB2_SESSION_FLAG_IS_NULL and SMB2_FLAGS_SIGNED set, violating MS-SMB2
3.3.5.5.3.  Checking ksmbd_user_authenticated(sess->user) there would
exclude both guest and anonymous sessions.

> @@ -2663,23 +2675,26 @@ static int ntlm_authenticate(struct ksmbd_work *w=
ork,
>  		goto out;
>  	}
> =20
> -	sign_session =3D (rsp->SessionFlags !=3D SMB2_SESSION_FLAG_IS_GUEST_LE =
&&
> +	sign_session =3D (!guest &&
>  			(conn->sign || server_conf.enforced_signing)) ||
>  		       (req->SecurityMode & SMB2_NEGOTIATE_SIGNING_REQUIRED);
>  	if (sign_session)
>  		sess->sign_required =3D true;
> =20
>  	if (smb3_encryption_negotiated(conn) &&
> -			!(req->Flags & SMB2_SESSION_REQ_FLAG_BINDING)) {
> -		conn->ops->generate_encryptionkey(conn, sess);
> +		    !(req->Flags & SMB2_SESSION_REQ_FLAG_BINDING)) {
> +		if (!guest)
> +			conn->ops->generate_encryptionkey(conn, sess);
>  		if (server_conf.flags & KSMBD_GLOBAL_FLAG_SMB2_ENCRYPTION) {
> -			rsp->SessionFlags =3D SMB2_SESSION_FLAG_ENCRYPT_DATA_LE;
>  			sess->enc_required =3D true;
> -			/*
> -			 * Encryption covers every request of this session,
> -			 * so signing is redundant.
> -			 */
> -			sign_session =3D false;
> +			if (!guest) {
> +				rsp->SessionFlags =3D SMB2_SESSION_FLAG_ENCRYPT_DATA_LE;
> +				/*
> +				 * Encryption covers every request of this session,
> +				 * so signing is redundant.
> +				 */
> +				sign_session =3D false;
> +			}
>  		}
>  	}

[Severity: Medium]
Can guest and anonymous sessions still derive SMB3 signing keys and sign
responses here?

Moving sign_session =3D false inside if (!guest) leaves sign_session true
whenever the client sets SMB2_NEGOTIATE_SIGNING_REQUIRED, even under
KSMBD_GLOBAL_FLAG_SMB2_ENCRYPTION, so sess->sign is published true and
__handle_ksmbd_work() signs responses for a keyless session.  In addition,
conn->ops->generate_signingkey() is still called unconditionally when
guest is true, deriving predictable SMB3 signing keys from an all-zero
sess->sess_key that __process_request() will accept on incoming signed
requests.

krb5_authenticate() has the same behavior for both sign_session and
generate_signingkey().

[ ... ]

> @@ -2961,6 +2993,16 @@ int smb2_sess_setup(struct ksmbd_work *work)
>  	rsp->SecurityBufferLength =3D 0;
> =20
>  	ksmbd_conn_lock(conn);
> +	/*
> +	 * A related SESSION_SETUP in an encrypted compound must not replace
> +	 * work->sess with a keyless session while work->encrypted stays true;
> +	 * the response would otherwise be sent in plaintext.
> +	 */
> +	if (work->encrypted &&
> +	    (req->hdr.Flags & SMB2_FLAGS_RELATED_OPERATIONS)) {
> +		rc =3D -EINVAL;
> +		goto out_err;
> +	}

[Severity: Critical]
Can a binding SESSION_SETUP racing with a failed initial setup hit a NULL
pointer dereference on sess->user?

In commit "ksmbd: enforce mandatory encryption and keep required signing",
smb2_sess_setup() error cleanup writes SMB2_SESSION_EXPIRED to sess->state
before ksmbd_session_unregister() removes sess from sessions_table.  On
another connection, the multichannel binding path checks sess->state !=3D
SMB2_SESSION_IN_PROGRESS and immediately dereferences sess->user before
checking for SMB2_SESSION_EXPIRED:

CPU0 (conn1, failing setup)       CPU1 (conn2, binding)
smb2_sess_setup()
  ... (fails before sess->user)
out_err:
  WRITE_ONCE(sess->state,
             SMB2_SESSION_EXPIRED)
                                  smb2_sess_setup()
                                    ksmbd_session_lookup_slowpath()
                                    state =3D smp_load_acquire(&sess->state)
                                    user_guest(sess->user)  <-- NULL deref
  ksmbd_session_unregister()

An unauthenticated remote client can obtain sess->id from an initial NTLM
negotiate response on conn1 and race a failing authenticate request
against a binding request on conn2 to oops a worker thread while holding
conn->srv_mutex.  Checking state =3D=3D SMB2_SESSION_EXPIRED (or !sess->use=
r)
before user_guest(sess->user), or unregistering sess before marking it
expired, closes the window.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230091438.3022=
97-1-nanx95726@gmail.com?part=3D3
