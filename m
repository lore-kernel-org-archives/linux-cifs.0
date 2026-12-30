Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798617951;
	b=03vW17LYs+kNdCgE6Oj7tp7RgBBaBzgEk8x6U6taxFy4Gna1A9HGYY54YaM7hqE4OAcp
	 58K42N3X3NzpDK3GgQe8gieUESppUbE9S8u6q+4mVHCWKWkTkcnZ+1lq81fydsuyooH8H
	 KODLifL3Qta1RBvv9IMpDiP6AJTvehOKR0gKRt7fqjT38vuj1CMbDNPhmaOc6Y49sTRTJ
	 YVkHt4s7LhH6FBgqiCc3tM+LUxFZ7Go4ZmhHWbV3nz0MeVIkGOwMcvpH0c8vKVzI0k9pM
	 eyEU0YXn0arInQOUI5iuKnPzWfpNGeULnB+uUoterFXu+8bIl6J6MohoIhCW4Z5sWTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798617951;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=A8Y5uwOn8laORK4IhBeLE1E0oSiBEuaWR7gzPaFlWno=;
	b=lju8eo3KXC2k3yqUGUYZwiam5GlQzwZPIr9itso7nMOpeQKIxW8syuz996GAivbqLQhg
	 YiWUy7igeRYXGqf7FmP1vauekwjma7u8WplUjakZRwWg+h0+D7iGXEKQpnvRZwSmeZ2pe
	 rNxUK1GriVDd3VU5wAJE7b2WfJ0uyFgZALPj2sfNltz5LaeT7eBxJmnQ4eRKwt/6pS+mw
	 XVwm1v8KmhdlfS7NAvJooxbdIc7NwMj9Ai1uekVVaD9ONFP519ghZqKqjp9ehQUV42TyE
	 36nM/PHKH3gbqodZEabLnAdbx/KTh9WxZQewiMoaaCd/qEmjM5wgKuUoyXD/KBfB04Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="C8Z+/DO3";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30B5B606A31F
	for <linux-cifs@vger.kernel.org>; Wed, 30 Dec 2026 08:05:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C8Z+/DO3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9AA581F000D9;
	Wed, 30 Dec 2026 08:05:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798617950;
	bh=A8Y5uwOn8laORK4IhBeLE1E0oSiBEuaWR7gzPaFlWno=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=C8Z+/DO3CDmbFghDp0q0yBrRmxxWqCsfsEy3hccs4CV5DCjvuo/mywF01GwHwU7I6
	 2H+VSdwUmRIIe5s1J5AKzk6a5zR+4jlIZRRYvtqFL/yYenWfHcuvuyCm9aOFEpW7VN
	 vn1vnw0uKW9Ba1gZoPj3WRX8b1rt/YleL7/o/f8u8sd96qmnmNLIplcCPEDpW7e3XL
	 mNrnGoiMdP3z5pjC0Pztp2Kq3CoI0GQjb2E5NqqyThC9e8rqQFDBIorVsJqY7ygyrK
	 BYx72qTKc1SHBDJ5xoFHg1FD74W/kE02n6u65PjbD1vkE2pG3Bj9ALBuORsIj28q8n
	 0qyLbuOLPbRwQ==
Message-ID: <sashiko-outbox-292453@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 4/4] ksmbd: use the full session key for AES-256
 encryption keys
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hang Nan" <nanx95726@gmail.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261230075328.247600-5-nanx95726@gmail.com>
References: <20261230075328.247600-1-nanx95726@gmail.com>
 <20261230075328.247600-5-nanx95726@gmail.com>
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
Date: Wed, 30 Dec 2026 08:05:50 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Critical] ksmbd: misplaced krb5 key hunk breaks build, deadlocks
  NTLM, zeroes krb5 key
- [Medium] ksmbd: commit message contradicts diff on krb5 key install
  and prior commits
- [Medium] ksmbd: ntlm_authenticate() sets sess->sign before copying
  sess->sess_key
- [Low] ksmbd: missing Fixes trailer for AES-256 session key truncation
--

commit dd8d4e5fe148dca8d9f021230316e2c806c8b325
Author: Hang Nan <nanx95726@gmail.com>

> ksmbd: use the full session key for AES-256 encryption keys
>
> This patch records the session key length returned by the authentication
> backend and uses the full key in the SMB 3.1.1 AES-256 encryption KDF.
> It also stages authentication keys in local buffers and installs
> sess->sess_key under a new sess->sess_key_lock mutex after IPC returns.
>
> Decide whether a request is a reauthentication before entering the
> blocking authentication backend and preserve that decision across the
> thread-sleeping IPC.  A session that expires while the backend is
> running no longer makes the request fall through and overwrite the
> live session key with a reauthentication key; the existing keys and
> policy are kept and the session stays usable.
>
> The NTLM reauthentication round 2 and Kerberos reauthentication use
> local key buffers and jump through the common cleanup path, so
> reauth_key/new_key are wiped on every success as well as every error.
>
> A failed or concurrent SESSION_SETUP cannot overwrite the keys while
> another authentication is in progress: a new session that already has
> a user is rejected before authentication, and reauthentication returns
> before the key installation block.

[Severity: Medium]
Does the commit message match what this diff actually changes?

The first paragraph states that this patch installs sess->sess_key under
sess->sess_key_lock after IPC returns, but the Kerberos key-installation
block was applied inside ntlm_authenticate() instead of
krb5_authenticate(), leaving Kerberos without it.

Paragraphs two through four describe reauthentication classification
before blocking IPC, reauth_key staging and cleanup, and rejecting a new
session that already has a user.  Those changes were already made in
commit "ksmbd: enforce mandatory encryption and keep required signing"
and are not part of this diff.

> Signed-off-by: Hang Nan <nanx95726@gmail.com>

[Severity: Low]
This fixes AES-256 session key truncation in the SMB 3.1.1 encryption
KDF.  Should this include:

  Fixes: 5a0ca7700591 ("cifsd: add support for AES256 encryption")

[ ... ]

> diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
> index 4369b9697487d..dfbd41ca5dd11 100644
> --- a/fs/smb/server/smb2pdu.c
> +++ b/fs/smb/server/smb2pdu.c

[ ... ]

> @@ -2629,6 +2631,18 @@ static int ntlm_authenticate(struct ksmbd_work *wo=
rk,
>  		goto out;
>  	}
> =20
> +	/*
> +	 * Install the GSS session key only after the blocking SPNEGO
> +	 * request has returned.  A valid-session reauthentication used
> +	 * reauth_key and returned above; a binding uses channel_key.
> +	 */
> +	if (!reauth && !guest && !binding) {
> +		mutex_lock(&sess->sess_key_lock);
> +		key_lock_held =3D true;
> +		memcpy(sess->sess_key, auth_key, key_len);
> +		sess->sess_key_len =3D key_len;
> +	}
> +

[Severity: Critical]
Was this Kerberos GSS key-installation block meant for
krb5_authenticate() rather than ntlm_authenticate()?

key_len is only declared in krb5_authenticate(), so this breaks the
build when CONFIG_SMB_SERVER is enabled.

With both blocks in ntlm_authenticate(), every initial non-guest,
non-binding NTLM session setup also acquires sess->sess_key_lock twice
without an intervening unlock, causing an immediate self-deadlock.

Meanwhile, krb5_authenticate() stages the GSS key in new_key and wipes
it at out: without ever copying new_key or key_len into sess->sess_key
and sess->sess_key_len.  New Kerberos sessions therefore derive SMB3
encryption and signing keys from all-zero key material (and sign SMB
2.0/2.1 packets with an all-zero key), allowing a remote peer to decrypt
or forge traffic.

>  	if ((!guest &&
>  	     (conn->sign || server_conf.enforced_signing)) ||
>  	    (req->SecurityMode & SMB2_NEGOTIATE_SIGNING_REQUIRED)) {
> @@ -2636,6 +2650,19 @@ static int ntlm_authenticate(struct ksmbd_work *wo=
rk,
>  		sess->sign_required =3D true;
>  	}
> =20
> +	/*
> +	 * Install the newly authenticated key only after the blocking
> +	 * authentication backend has returned.  A reauthentication used
> +	 * reauth_key and returned above, and a channel binding uses
> +	 * channel_key; neither touches sess->sess_key.
> +	 */
> +	if (!reauth && !guest && !binding) {
> +		mutex_lock(&sess->sess_key_lock);
> +		key_lock_held =3D true;
> +		memcpy(sess->sess_key, auth_key, SMB2_NTLMV2_SESSKEY_SIZE);
> +		sess->sess_key_len =3D SMB2_NTLMV2_SESSKEY_SIZE;
> +	}
> +

[Severity: Medium]
Can setting sess->sign before installing sess->sess_key race with
concurrent SMB 2.0/2.1 signing readers?

ntlm_authenticate() now stages the key in new_key, sets sess->sign =3D
true without release ordering, and only copies auth_key into
sess->sess_key afterwards.  smb2_check_sign_req() and
smb2_set_sign_rsp() read work->sess->sess_key without taking
sess->sess_key_lock, while smb2_check_user_session() keeps work->sess
attached for a pipelined SMB2_ECHO on an SMB2_SESSION_IN_PROGRESS
session:

CPU0                              CPU1
ntlm_authenticate()
  sess->sign =3D true
                                  smb2_check_user_session()
                                    /* IN_PROGRESS ECHO keeps sess */
                                  smb2_set_sign_rsp()
                                    ksmbd_sign_smb2_pdu(...,
                                      sess->sess_key, ...)  <-- data race
  mutex_lock(&sess->sess_key_lock)
  memcpy(sess->sess_key, ...)

A concurrent pipelined SMB2_ECHO (or signed command) can observe
sess->sign =3D=3D true and read an all-zero or torn sess->sess_key,
producing a corrupt signature or accepting a zero-key-signed request.
Installing sess->sess_key before setting sess->sign with release/acquire
ordering (or synchronizing the signing readers) avoids this window.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230075328.2476=
00-1-nanx95726@gmail.com?part=3D4
