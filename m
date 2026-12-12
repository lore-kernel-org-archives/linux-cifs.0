Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797093748;
	b=4W0puQcpgV+ukjRAG1892wvaQF8He8jci4CMIfuSfXeQOXz5/5mROSnuzSXFfVNboVnH
	 ao4qNpMsXpF6qnyeC76LNnzoR+Sto8oOCO2W9bjr4H0y9mCvG8UZ41Sdn1C2a+grn2x53
	 dIQWY8wntqo/sgWItzqrIyI0suAnWUWlS05aiOrx/xfc9+vo5xsxGQR8D+ZBINUtQIdwt
	 0qB2zqLxGcT/95Xw7XEwCliP8wtsTdO4EnRvGE3EvErUQ/PrpZFknqmWJ4W+TsbHsgnai
	 g0p3aRmFhKXHmAl6L0noTzrOwHt7Rg8+8PkBf8DmuAiL5gFUEG+c5mso1LYV7yhij7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797093748;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=5OLRcCs2FCJCYR/ge1fWTPRT82Ep3APwukdWXt8OjuQ=;
	b=zBS8Itg8DwDmPTY47fLVIk9+dXGlH/mkooVPCys9X3AH+llMduNtbr2yZJ3CyCejNd/w
	 HzinWJHw5SqwszTutMki9t5V4cSqh/d6r8XirKqIVIPnctykwJ6bEK7/5OevqjYJdjRDI
	 9MpTmHQbqJZDvzBhJPImT3p+0BiJnAI0OxgN5zt6Jzp2TCzIiJbYWJbnGarWsiB1H4qpV
	 97R/FwJGLH53BC5Ix811qMxh2l1GhcnsXlaLdDQ20ahB+I8iz/uhNmMvuWDwXuSVGZk4+
	 u+MnAShPgBfJYVD6QnVS5SOc3/K8p7iV4bM35+BR/ljV5uILZjWwnL3+23tdvNMCBnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SEHY+aOH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC85E606A31A
	for <linux-cifs@vger.kernel.org>; Sat, 12 Dec 2026 16:42:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SEHY+aOH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CA56E1F00936;
	Sat, 12 Dec 2026 16:42:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797093747;
	bh=5OLRcCs2FCJCYR/ge1fWTPRT82Ep3APwukdWXt8OjuQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=SEHY+aOHm2J2Vh3+sl1teBHAhUqaS3WglynfB3fxLXw2MfxYX3GiDAWlprTvdcetu
	 OK6taZZsYxYWUXDb4hedO0dzLZv2UmNnrmTPriFuz31sS5hUCqNcrpt7CZfA4Hwu7x
	 QNQRKG32WE+k0oW96sh1nVgrRSGVl+o4uNC0Wqynw/CmBLN26MJjPXVSOZxzQ8bA8N
	 t+3CENPlBX3IUyprm61ZCL6Ot1bcfnlb7LOLcfOIcCRRbr3zG8668u0JCPNTg0KAt6
	 ptVRHofVxEFWQ0KpHPlHpap0sMPSnKj93LAWAe2ok+ueqDKUsjiBVI8r3RVPkns98Y
	 kqL2ZSa99nwNg==
Message-ID: <sashiko-outbox-265800@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 3/4] ksmbd: do not derive encryption keys for guest
 sessions
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hang Nan" <nanx95726@gmail.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261212162039.61961-4-nanx95726@gmail.com>
References: <20261212162039.61961-1-nanx95726@gmail.com>
 <20261212162039.61961-4-nanx95726@gmail.com>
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
Date: Sat, 12 Dec 2026 16:42:27 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ksmbd: guest/anonymous auth skips keys without setting
  SessionFlags
- [Medium] ksmbd: missing acquire/release ordering on sess->enc
  publication
--

commit 0cd5ac7fc405d0e0afcf590ebc536c112655bd00
Author: Hang Nan <nanx95726@gmail.com>

ksmbd: do not derive encryption keys for guest sessions

This commit skips signing and SMB3 encryption key derivation for guest
and anonymous sessions in ntlm_authenticate() and krb5_authenticate(),
refuses them when encryption is mandatory, and checks sess->enc in
smb2_tree_connect() and the RDMA transform paths.

> diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
> index 8d8b03221b506..e92ce32457473 100644
> --- a/fs/smb/server/smb2pdu.c
> +++ b/fs/smb/server/smb2pdu.c

[ ... ]

> @@ -2572,14 +2585,14 @@ static int ntlm_authenticate(struct ksmbd_work *w=
ork,
>  		return 0;
>  	}
> =20
> -	if ((rsp->SessionFlags !=3D SMB2_SESSION_FLAG_IS_GUEST_LE &&
> -	     (conn->sign || server_conf.enforced_signing)) ||
> -	    (req->SecurityMode & SMB2_NEGOTIATE_SIGNING_REQUIRED)) {
> +	if (!guest &&
> +	    (conn->sign || server_conf.enforced_signing ||
> +	     (req->SecurityMode & SMB2_NEGOTIATE_SIGNING_REQUIRED))) {
>  		sess->sign =3D true;
>  		sess->sign_required =3D true;
>  	}
> =20
> -	if (smb3_encryption_negotiated(conn) &&
> +	if (!guest && smb3_encryption_negotiated(conn) &&
>  			!(req->Flags & SMB2_SESSION_REQ_FLAG_BINDING)) {
>  		conn->ops->generate_encryptionkey(conn, sess);
>  		sess->enc =3D true;

[Severity: Medium]
Does this plain store to sess->enc race with concurrent decryption in
ksmbd_get_encryption_key()?

Since commit "ksmbd: enforce mandatory encryption and keep required
signing", ksmbd_get_encryption_key() accepts SMB2_SESSION_IN_PROGRESS
without holding conn->srv_mutex and reads sess->enc with a plain load.
Both ntlm_authenticate() and krb5_authenticate() publish sess->enc while
sess->state is still SMB2_SESSION_IN_PROGRESS, before the later
smp_store_release(&sess->state, SMB2_SESSION_VALID) in smb2_sess_setup().

kworker 0 (SESSION_SETUP)         kworker 1 (pipelined encrypted req)
ntlm_authenticate()               smb3_decrypt_req()
  generate_encryptionkey()          ...
  sess->enc =3D true                    ksmbd_get_encryption_key()
                                        if (sess->enc && IN_PROGRESS)
                                        memcpy(key, sess->smb3decryptionkey)
                                          <-- data race / partial key

On weakly ordered architectures, a pipelined encrypted request for the
in-progress SessionId can observe sess->enc before the writes to
sess->smb3decryptionkey become visible, causing AEAD decryption to fail
and abort the connection.  Using smp_store_release(&sess->enc, true) in
ntlm_authenticate() and krb5_authenticate(), paired with
smp_load_acquire(&sess->enc) in ksmbd_get_encryption_key(), would order
the key writes before publication.

[ ... ]

> @@ -2660,6 +2674,17 @@ static int krb5_authenticate(struct ksmbd_work *wo=
rk,
> =20
>  	rsp->SecurityBufferLength =3D cpu_to_le16(out_len);
> =20
> +	/*
> +	 * Guest and anonymous sessions have no session key, so they can
> +	 * neither sign nor encrypt.  Refuse them when encryption is
> +	 * mandatory instead of silently downgrading the session.
> +	 */
> +	guest =3D user_guest(sess->user) || ksmbd_anonymous_user(sess->user);
> +	if (guest && (server_conf.flags & KSMBD_GLOBAL_FLAG_SMB2_ENCRYPTION)) {
> +		retval =3D -EKEYREJECTED;
> +		goto out;
> +	}
> +
>  	/*
>  	 * If session state is SMB2_SESSION_VALID, We can assume
>  	 * that it is reauthentication. And the user/password
> @@ -2680,14 +2705,14 @@ static int krb5_authenticate(struct ksmbd_work *w=
ork,
>  		goto out;
>  	}
> =20
> -	if ((rsp->SessionFlags !=3D SMB2_SESSION_FLAG_IS_GUEST_LE &&
> -	    (conn->sign || server_conf.enforced_signing)) ||
> -	    (req->SecurityMode & SMB2_NEGOTIATE_SIGNING_REQUIRED)) {
> +	if (!guest &&
> +	    (conn->sign || server_conf.enforced_signing ||
> +	     (req->SecurityMode & SMB2_NEGOTIATE_SIGNING_REQUIRED))) {
>  		sess->sign =3D true;
>  		sess->sign_required =3D true;
>  	}
> =20
> -	if (smb3_encryption_negotiated(conn) &&
> +	if (!guest && smb3_encryption_negotiated(conn) &&
>  	    !(req->Flags & SMB2_SESSION_REQ_FLAG_BINDING)) {
>  		conn->ops->generate_encryptionkey(conn, sess);
>  		sess->enc =3D true;

[Severity: Medium]
Can skipping sess->sign and sess->enc here without setting
SMB2_SESSION_FLAG_IS_GUEST_LE or SMB2_SESSION_FLAG_IS_NULL_LE in
rsp->SessionFlags break SMB3 clients?

krb5_authenticate() now skips key derivation for user_guest(sess->user)
and ksmbd_anonymous_user(sess->user), but leaves rsp->SessionFlags as 0;
ntlm_authenticate() similarly omits SMB2_SESSION_FLAG_IS_NULL_LE for
non-guest anonymous users.

Leaving rsp->SessionFlags zeroed tells the client that a normal
authenticated session was established.  For a Kerberos guest session on
SMB 3.x, smb3_11_final_sess_setup_resp() still returns false, so ksmbd
sends an unsigned final SESSION_SETUP response with SessionFlags =3D=3D 0
that compliant clients reject; and if the client sends encrypted traffic
or a signed SMB 3.1.1 TREE_CONNECT, ksmbd_get_encryption_key() rejects
it because sess->enc is false and aborts the connection.

Setting SMB2_SESSION_FLAG_IS_GUEST_LE for user_guest(sess->user) and
SMB2_SESSION_FLAG_IS_NULL_LE for ksmbd_anonymous_user(sess->user) in
both paths would match MS-SMB2 3.3.5.5.3.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212162039.6196=
1-1-nanx95726@gmail.com?part=3D3
