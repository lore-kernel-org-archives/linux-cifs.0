Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797087531;
	b=HRDekiHJL/GxYZMDeWUaXZzGiYmlNk+rU2b9Sba5MWibjW3CgFAFlV/qLIeqT6cmqECY
	 SSIYWJWxFdLNFlv3su8HEWAA0KIfNPjPpSOzdW2bCFaSGHHb37H19twCgqkPWJIEdUHfS
	 K5eSy9MoUDmfKOI4s+/AL7t5D4+PSb6SW55QOG7waz83aWX9qF7u/5UWwDZHh0duNWAwi
	 /yqimxvhVFdn7E+x899El0LV4KXmZMMhrCataF8zkckaOXidJvnxsvJG0/vAQfEMci/H0
	 5USPAmpQpxKpawd42kxnfRxVx+T18XXIU1/435Xq+1U+/fqNno/EKyO3L3Tlen4b4+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797087531;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Al1FWLIGU4Z6TRJGiWTQe4D5ig7QtmGe9VW2JkwjsGk=;
	b=sYPUNfTY7sJo+5Kf6TK1odg3ocZ8OpBQgmOYpHeViDjd3TW5jhcT7RPnFgVA8IAb9P9T
	 FsaSQMCYcvz1T5U9dYlp17IoS9v5WObwW3Ph1FIzs0VjyG1R6JrrsHzjUpjc0faQfLgTM
	 8hOzwaNPlEMtL1Glm0jGZijvSXsKhxt2VtXqS7A9ufqts/l6B/2pg7ldjhjZd4xw9grhG
	 7QMEkQO9dCSU/TOfpUfjvcDHOwsW/s1MOcz/027Ngk7QINOdmE4kFdrcIO/t+HUol45nX
	 n2+Djeq3t/KKM5VybBm+rNaTzBoJk1QimX/HjteTrB06v4e5OS2G+4uka1K5SIzGN0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="gd/jLlln";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABC3A606A31A
	for <linux-cifs@vger.kernel.org>; Sat, 12 Dec 2026 14:58:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gd/jLlln
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 389091F00936;
	Sat, 12 Dec 2026 14:58:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797087531;
	bh=Al1FWLIGU4Z6TRJGiWTQe4D5ig7QtmGe9VW2JkwjsGk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gd/jLllnHS0iDd8a/i53rypH8pbrW2sIfndnMD00kf7+fZS2Jpfl30+fVd54whsWz
	 y7Si8/pxFUXM+gD31HqYY9yFIgBp25wmmoyGQ/0bbZlBuSTNqslFR5ICruZpv2z67d
	 3p0pIgBavQ58gxxYGjZkD5vTmtn2BMVdobK4zjBJZnLjfkYAtP7fcmp7UA2ZxC83rJ
	 M6Aasn4f7gSACjN2UInuFhnk9bEO9yF3JppMdxOcAsfASAvajkaKUVvTEOLAvgPjuD
	 /LPXilGNKxSZQh4W47uHr+ofRH+1PwOLFOrymNeWwfTtVDyo7sZpkaDC3cNAHW6PnF
	 TIbXj5UQP1GEQ==
Message-ID: <sashiko-outbox-265687@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 4/4] ksmbd: use the full session key for AES-256
 encryption keys
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hang Nan" <nanx95726@gmail.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261212144119.40247-5-nanx95726@gmail.com>
References: <20261212144119.40247-1-nanx95726@gmail.com>
 <20261212144119.40247-5-nanx95726@gmail.com>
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
Date: Sat, 12 Dec 2026 14:58:50 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ksmbd: sess_key_lock held across auth IPC stalls multichannel
  and srv_mutex
--

commit 53a0179f746317559c505a80441419143dbd2727
Author: Hang Nan <nanx95726@gmail.com>

ksmbd: use the full session key for AES-256 encryption keys

This commit records the full session key length from the authentication
backend, uses it when deriving AES-256 encryption keys, and adds a
per-session sess_key_lock mutex around authentication and key derivation.

> diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
> index ba752609d5da7..7966f3f74a9e0 100644
> --- a/fs/smb/server/smb2pdu.c
> +++ b/fs/smb/server/smb2pdu.c

[ ... ]

> @@ -3104,7 +3112,9 @@ int smb2_sess_setup(struct ksmbd_work *work)
> =20
>  		if (conn->preferred_auth_mech &
>  				(KSMBD_AUTH_KRB5 | KSMBD_AUTH_MSKRB5)) {
> +			mutex_lock(&sess->sess_key_lock);
>  			rc =3D krb5_authenticate(work, req, rsp, &previous_session_id);
> +			mutex_unlock(&sess->sess_key_lock);
>  			if (rc)
>  				goto out_err;
> =20
> @@ -3117,8 +3127,10 @@ int smb2_sess_setup(struct ksmbd_work *work)
>  				rsp->hdr.Status =3D
>  					STATUS_MORE_PROCESSING_REQUIRED;
>  			} else if (negblob->MessageType =3D=3D NtLmAuthenticate) {
> +				mutex_lock(&sess->sess_key_lock);
>  				rc =3D ntlm_authenticate(work, req, rsp,
>  						       &previous_session_id);
> +				mutex_unlock(&sess->sess_key_lock);
>  				if (rc)
>  					goto out_err;

[Severity: Medium]
Does holding sess->sess_key_lock across krb5_authenticate() and
ntlm_authenticate() stall unrelated traffic on sibling connections?

Both functions perform blocking userspace Netlink IPCs in
ipc_msg_send_request() (up to IPC_WAIT_TIMEOUT), and channel bindings
never modify sess->sess_key or sess->sess_key_len.

Because smb2_sess_setup() already holds conn->srv_mutex via
ksmbd_conn_lock(), concurrent SMB3 channel bindings or reauthentications
on the same session wait on sess->sess_key_lock while holding their own
conn->srv_mutex.

__ksmbd_conn_write() needs conn->srv_mutex to transmit any response, and
tracked oplock or lease breaks fail with -EAGAIN on mutex_trylock(), so
unrelated traffic on a waiting connection stalls behind another
connection's authentication IPC.

Narrowing sess->sess_key_lock to the post-IPC update of sess->sess_key and
sess->sess_key_len plus the KDF calls, and skipping it for channel
bindings, would avoid holding the mutex across userspace waits.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212144119.4024=
7-1-nanx95726@gmail.com?part=3D4
