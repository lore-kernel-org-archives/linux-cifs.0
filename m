Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797093820;
	b=crENbL6v3wpMp9GZF4866Qxs91hzQILE4byok8IsCKhKYyVQ8L9OQQVIjRFg7b4MXgTD
	 7o5oy8Q1mVhhCSAGJe34AgAPiykLXBeYvOyVw8FlxC01H6ORLFd060db3e4KOIDkiyDw7
	 2d5uZLWqyteZvQ0iQ/Wh12M7Nbr/GjcCwtIPRSjDu0E9gNWrIXLeGjo7Hox/oFWXLcfAi
	 LJ9Oewt3YLw21bzovBrxlQQC0Cw6cR3iibIqtFp+Fh4SaUDOu/8mJenDIXj4Ecy/uBz5b
	 lDxuls7BrDDDSY1qDPfKCmjNfJcmHn9w5rI166LLORammNVAlgT712HsIl3mxUP4+AQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797093820;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=u3UqunYNYL+Q5pKWIC89z77AaBfGHATw7VfC8K8ogf4=;
	b=Sz6bNRkyNFsIpLKY5k5YYWSFUzP77yh4Fjd3RDwYgaxndFDS4LetrPLg0XEk/n7kMWDC
	 lzjWOFGtLz4qe85XSOTVuJiE6jnX//GJEDWtxj/4dwjj+zy0sukx3uqPb2w2tYafuJ0Oh
	 zIz8Q1yCZ4+jisggypoYEKwjo9RCnOw4eCwyAadZYHZegbkguDPRlA/UjzXFUtMxIvRb+
	 GNTWPlqGuXzXjioJagxHWj+8r9RXXFQPJ6IFsBtj8YRMUStST/M6QKSjrAFcy+zYFX03W
	 wA6pg32bA3/oS3iH+sjEiPjYkHhHZsgHuhibaU2zKuY4Qp7G8h8xC1qYboIhz7Hwyvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XtCVdgLo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAE33606A31A
	for <linux-cifs@vger.kernel.org>; Sat, 12 Dec 2026 16:43:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XtCVdgLo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 665DA1F00936;
	Sat, 12 Dec 2026 16:43:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797093820;
	bh=u3UqunYNYL+Q5pKWIC89z77AaBfGHATw7VfC8K8ogf4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XtCVdgLo6SLHfKlEA6hQF/mQe/2dj6+P6daqVZcdRwHzmJpDYmju/3YPaxRlDfjky
	 c8xtGAC1+CeNLvDvpjYocNkGOPKnqRW1sncmIiWfnogEAr5w46Xbah7x3i+uVYDOKT
	 VsYLJLZDL3FxmrCSQV+A9S/HAjUnDVFqPfdvmJnP1SaiQoxIH2xS56lk3RiQpCFUrr
	 gLeOpQ3ErE/rbru2JN2YQWMDBl4vxJ7a60VZQjXC0YXtoz8sSse0HN/FwHf0ysIUNK
	 w/JZOxFH5dXHLzSeznlJZp8OPUxAQyC3H5yHe4ggfez3VZ8t5ax8eA+UMzbJEHiGt5
	 fi9zFuNf12mKw==
Message-ID: <sashiko-outbox-265802@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 4/4] ksmbd: use the full session key for AES-256
 encryption keys
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hang Nan" <nanx95726@gmail.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261212162039.61961-5-nanx95726@gmail.com>
References: <20261212162039.61961-1-nanx95726@gmail.com>
 <20261212162039.61961-5-nanx95726@gmail.com>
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
Date: Sat, 12 Dec 2026 16:43:40 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] ksmbd: smb2_sess_setup() skips sess_key_lock on valid-session
  reauth
- [Medium] ksmbd: smb2_sess_setup() holds sess_key_lock across blocking
  auth IPC
--

commit 659ce3d39f0333f8887800f9efe66c96ef27bf0a
Author: Hang Nan <nanx95726@gmail.com>

ksmbd: use the full session key for AES-256 encryption keys

This patch records the session key length returned by the authentication
backend and passes it to generate_key() for SMB 3.1.1 AES-256 encryption
key derivation, adding a per-session mutex to serialize session key
updates and KDF calls.

> diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
> index e92ce32457473..021aef243e554 100644
> --- a/fs/smb/server/smb2pdu.c
> +++ b/fs/smb/server/smb2pdu.c

[ ... ]

> @@ -3106,6 +3115,13 @@ int smb2_sess_setup(struct ksmbd_work *work)
>  		goto out_err;
>  	}
> =20
> +	/*
> +	 * A binding or a reauthentication of a still-valid session
> +	 * keeps the existing key.  Only initial and expired-session
> +	 * authentication update sess_key and its KDF inputs.
> +	 */
> +	key_lock =3D !conn->binding &&
> +		   smb2_session_state(sess) !=3D SMB2_SESSION_VALID;

[Severity: High]
Can valid-session reauthentication still overwrite sess->sess_key without
holding sess->sess_key_lock, and can key_lock race with concurrent session
expiration?

When sess->state is SMB2_SESSION_VALID, work->session_setup_reauth is
false and key_lock evaluates to false.  Both krb5_authenticate() and
ntlm_authenticate() still pass sess->sess_key as auth_key and overwrite
it (along with sess->sess_key_len in ksmbd_krb5_authenticate()) before
checking sess->state =3D=3D SMB2_SESSION_VALID and returning early.  On
SMB 2.02/2.10, smb2_check_sign_req() signs directly with
work->sess->sess_key, so this corrupts active signing keys and leaves
sess->sess_key_len stale on NTLM reauthentication.

Because key_lock is computed from an unlocked snapshot of sess->state, a
multichannel session expiring mid-authentication also lets an unlocked
thread fall through into key derivation concurrently with a locked one:

CPU0 (channel 1)                  CPU1 (channel 2 / expiry)
smb2_sess_setup()
  key_lock =3D false (VALID)
  ntlm_authenticate() (unlocked)
    ...
                                  ksmbd_expire_sessions()
                                    sess->state =3D SMB2_SESSION_EXPIRED
                                  smb2_sess_setup()
                                    sess->state =3D SMB2_SESSION_IN_PROGRESS
                                    mutex_lock(&sess->sess_key_lock)
                                    ...
    sess->state !=3D VALID
    generate_encryptionkey()  <-- unlocked KDF races with CPU1

Separately, for expired-session Kerberos reauthentication
(work->session_setup_reauth), smb2_sess_setup() sets SMB2_SESSION_IN_PROGRE=
SS
and takes sess->sess_key_lock even though krb5_authenticate() writes to
stack-local reauth_key and returns early without touching sess->sess_key
or running the KDF, which contradicts the comment above.

>  	if (server_conf.auth_mechs & conn->auth_mechs) {
>  		rc =3D generate_preauth_hash(work);
>  		if (rc)
> @@ -3113,7 +3129,11 @@ int smb2_sess_setup(struct ksmbd_work *work)
> =20
>  		if (conn->preferred_auth_mech &
>  				(KSMBD_AUTH_KRB5 | KSMBD_AUTH_MSKRB5)) {
> +			if (key_lock)
> +				mutex_lock(&sess->sess_key_lock);
>  			rc =3D krb5_authenticate(work, req, rsp, &previous_session_id);
> +			if (key_lock)
> +				mutex_unlock(&sess->sess_key_lock);
>  			if (rc)
>  				goto out_err;
> =20
> @@ -3126,8 +3146,12 @@ int smb2_sess_setup(struct ksmbd_work *work)
>  				rsp->hdr.Status =3D
>  					STATUS_MORE_PROCESSING_REQUIRED;
>  			} else if (negblob->MessageType =3D=3D NtLmAuthenticate) {
> +				if (key_lock)
> +					mutex_lock(&sess->sess_key_lock);
>  				rc =3D ntlm_authenticate(work, req, rsp,
>  						       &previous_session_id);
> +				if (key_lock)
> +					mutex_unlock(&sess->sess_key_lock);
>  				if (rc)
>  					goto out_err;

[Severity: Medium]
Should sess->sess_key_lock be held across the blocking userspace Netlink
IPC waits inside krb5_authenticate() and ntlm_authenticate()?

smb2_sess_setup() already holds conn->srv_mutex when it acquires
sess->sess_key_lock, and both authentication handlers sleep in
ipc_msg_send_request() for up to IPC_WAIT_TIMEOUT per IPC.  When a
multichannel session expires and sibling channels reauthenticate
concurrently, waiting channels block on sess->sess_key_lock while holding
their own conn->srv_mutex, stalling unrelated SMB2 responses and causing
tracked oplock/lease breaks in __ksmbd_conn_write() to return -EAGAIN.

Narrowing sess->sess_key_lock to the post-IPC sess_key/sess_key_len update
and KDF calls (and skipping it for work->session_setup_reauth) would avoid
holding the mutex across blocking IPC.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212162039.6196=
1-1-nanx95726@gmail.com?part=3D4
