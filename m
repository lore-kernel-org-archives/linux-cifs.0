Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796783271;
	b=YIYfXEL5JCyshiN1muAHmx15ooN0hqWtQOqesD1bFBwYuVDzr7+XnKjBMNvk2w/N5uci
	 7nw54ERIKdPmBuOG7nISQvuq/eu7KrmQ+h0HT4xmZ+m7dBhWBTKv2HDJVv4QB/5dmDcOo
	 FUDccSXz1BpE2DViAtQkUEa9LeKdoO89mQXIh8ZRprYFVcfdqudWASLoD6wCX0PPRlFbP
	 F6YGLdFk7Kp15XMQPFj887/bQxtSn6bskPFqmOqhsnDvkVopU84D/7Xdug3sNW0xEzf4o
	 ZSi8WKk0AxJUcKpaNGCOBZavet9MaASZqLeH3olWv5mgKL0GXqpeGmhDoXDVs11FIKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796783271;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ERDunkZXq9brs57xPvtKDn5YPTmc4YFVfaw9UscXihk=;
	b=nf4PzWsPqw0NM1v+UKT8GVL1XXUn9NBN7yG8rOQ25bZNZSR3MDFXJVfRslZTSdCQstgt
	 yCO6myJl/ubfuUKNlB4WAEkEwqyf/ivpvRMV06O/1wqTnibvhUvzR1tQxvMjqRlxy40lk
	 oK/STa08h43hoZLh7ZL5nn0ek5TqsoCr4w0ZEjJtwq37IhWK+nMalxu0+gMxY1bj1lK+/
	 Ev/0oX8LCFG8E+WBmQBkd40b/YD6HIBSuq7NmdwRTa89J32TRVBkFeX+7kozgzM+FoTBV
	 wpgX57upVFTbAfau/JXcyTnTOPQIm7NQhs+5CwOLLQrofLm3p5rp+5NSlfeIqY/jfpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=o29Qo9eZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1895606A31D
	for <linux-cifs@vger.kernel.org>; Wed,  9 Dec 2026 02:27:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=o29Qo9eZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AC4411F0092B;
	Wed,  9 Dec 2026 02:27:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796783270;
	bh=ERDunkZXq9brs57xPvtKDn5YPTmc4YFVfaw9UscXihk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=o29Qo9eZuLsAgTky3rOhKEZks1GNrEtY6bODDu5M5LuVcmRklhQsWwhFxMmAJEaYQ
	 1lybCShlbPkqZFrH0/LrrwNUKsdASsIS43+5P7ACavfrjb/mExl8BTgrfj8tzf7YL6
	 vlE4R+2PK3Kin7ChUDxcU+CBvNa1dEiSQ0dgbdWGW1kuG89jKfOEDVc+yZQ+okbVHn
	 3bxn6XfxwFPxzY8dmfGI1cnHzJBQJLOweYoUpjrKNY7ofUfBj85EHvBmgWzadKsgav
	 fYdaqiPchwMNb5bRsHyqeQ3Yc4c+sx1xocCCHRxtvUeOKrIDBZmrD8lKk1Bz1rBsBg
	 WkdQiOFs4Cp5g==
Message-ID: <sashiko-outbox-257887@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 4/4] ksmbd: use the full session key for AES-256
 encryption keys
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hang Nan" <nanx95726@gmail.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261209021232.197402-5-nanx95726@gmail.com>
References: <20261209021232.197402-1-nanx95726@gmail.com>
 <20261209021232.197402-5-nanx95726@gmail.com>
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
Date: Wed, 09 Dec 2026 02:27:50 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] ksmbd: endianness mismatch comparing cipher_type in
  generate_key()
- [Medium] ksmbd: unsynchronized and unconditional sess_key_len writes
- [Low] ksmbd: missing Fixes trailer for AES-256 encryption key
  derivation
--

commit 0392ba3a2dcad90351a373d02c74fc5c61464031
Author: Hang Nan <nanx95726@gmail.com>

> ksmbd: use the full session key for AES-256 encryption keys
>
> MS-SMB2 3.3.5.5.3 derives the SMB 3.1.1 encryption and decryption keys
> from Session.FullSessionKey when an AES-256 cipher was negotiated; the
> signing key still uses Session.SessionKey, i.e. the first 16 bytes.
>
> generate_key() always initialized HMAC-SHA256 with the first 16 bytes of
> sess->sess_key, even though it selected the 256-bit L field for AES-256.
> A Kerberos session whose GSS session key is 32 bytes (AES-256 enctypes)
> therefore produced a different encryption key than the client, which
> does use the full key (fs/smb/client/smb2transport.c).  Such sessions
> cannot decrypt each other's traffic.
>
> Remember the length of the key returned by the authentication backend,
> pass it explicitly to generate_key(), and use it for the AES-256
> encryption KDF only.  NTLM keys stay at 16 bytes, as does the signing
> KDF for every dialect.  While here, convert cipher_type before
> comparing it so the 256-bit L field is selected on big-endian too.
>
> Signed-off-by: Hang Nan <nanx95726@gmail.com>

[Severity: Low]
This fixes AES-256 encryption key derivation for Kerberos sessions.  Should
this include:

  Fixes: 5a0ca7700591 ("cifsd: add support for AES256 encryption")

> diff --git a/fs/smb/server/auth.c b/fs/smb/server/auth.c
> index 9c143ac43042e..b30b90fa4fc59 100644
> --- a/fs/smb/server/auth.c
> +++ b/fs/smb/server/auth.c

[ ... ]

> @@ -570,17 +573,17 @@ static void generate_key(struct ksmbd_conn *conn, c=
onst char *sess_key,
>  	__u8 L256[4] =3D {0, 0, 1, 0};
>  	unsigned char prfhash[SMB2_HMACSHA256_SIZE];
>  	struct hmac_sha256_ctx ctx;
> +	u16 cipher_type =3D le16_to_cpu(conn->cipher_type);
> =20
> -	hmac_sha256_init_usingrawkey(&ctx, sess_key,
> -				     SMB2_NTLMV2_SESSKEY_SIZE);
> +	hmac_sha256_init_usingrawkey(&ctx, sess_key, sess_key_len);
>  	hmac_sha256_update(&ctx, i, 4);
>  	hmac_sha256_update(&ctx, label.iov_base, label.iov_len);
>  	hmac_sha256_update(&ctx, &zero, 1);
>  	hmac_sha256_update(&ctx, context.iov_base, context.iov_len);
> =20
>  	if (key_size =3D=3D SMB3_ENC_DEC_KEY_SIZE &&
> -	    (conn->cipher_type =3D=3D SMB2_ENCRYPTION_AES256_CCM ||
> -	     conn->cipher_type =3D=3D SMB2_ENCRYPTION_AES256_GCM))
> +	    (cipher_type =3D=3D SMB2_ENCRYPTION_AES256_CCM ||
> +	     cipher_type =3D=3D SMB2_ENCRYPTION_AES256_GCM))
>  		hmac_sha256_update(&ctx, L256, 4);
>  	else
>  		hmac_sha256_update(&ctx, L128, 4);

[ ... ]

> +static unsigned int ksmbd_enc_key_len(struct ksmbd_conn *conn,
> +				      struct ksmbd_session *sess)
> +{
> +	u16 cipher_type =3D le16_to_cpu(conn->cipher_type);
> +
> +	if ((cipher_type =3D=3D SMB2_ENCRYPTION_AES256_CCM ||
> +	     cipher_type =3D=3D SMB2_ENCRYPTION_AES256_GCM) &&
> +	    sess->sess_key_len)
> +		return sess->sess_key_len;
> +	return SMB2_NTLMV2_SESSKEY_SIZE;
> +}

[Severity: High]
Does converting conn->cipher_type with le16_to_cpu() introduce a regression
on big-endian hosts?

SMB2_ENCRYPTION_AES256_CCM and SMB2_ENCRYPTION_AES256_GCM in
fs/smb/common/smb2pdu.h are already __le16 (cpu_to_le16(0x0003) and
cpu_to_le16(0x0004)), matching conn->cipher_type.

Comparing host-endian cipher_type against them always fails on big-endian
CPUs, so generate_key() selects L128 and ksmbd_enc_key_len() falls back to =
16
bytes, breaking AES-256 encryption for every session.  It also introduces
sparse endianness warnings; comparing conn->cipher_type directly avoids bot=
h.

> diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
> index 0640e0897a873..33cf01c92301a 100644
> --- a/fs/smb/server/smb2pdu.c
> +++ b/fs/smb/server/smb2pdu.c
> @@ -2440,6 +2440,8 @@ static int ntlm_authenticate(struct ksmbd_work *wor=
k,
>  		rc =3D -EKEYREJECTED;
>  		goto out;
>  	}
> +	if (!guest)
> +		sess->sess_key_len =3D SMB2_NTLMV2_SESSKEY_SIZE;
> =20
>  	*previous_session_id =3D le64_to_cpu(req->PreviousSessionId);

[Severity: Medium]
Can this overwrite sess->sess_key_len on channel binding and race across
connections?

When conn->binding is true, ntlm_authenticate() writes the key into a local
channel_key rather than sess->sess_key, yet this updates sess->sess_key_len
before checking conn->binding or SMB2_SESSION_VALID.  Binding an NTLM chann=
el
to a 32-byte Kerberos session therefore clobbers sess->sess_key_len to 16.

Because smb2_sess_setup() only holds the per-connection conn->srv_mutex,
concurrent NTLM channel bindings also have a data race on sess->sess_key_le=
n.
ksmbd_krb5_authenticate() has the same race on valid-session Kerberos
reauthentication, where auth_key =3D=3D sess->sess_key without a per-sessio=
n lock.

Only setting sess->sess_key_len during initial session key establishment wh=
en
auth_key =3D=3D sess->sess_key and the session is not already valid or bind=
ing
would avoid both issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209021232.1974=
02-1-nanx95726@gmail.com?part=3D4
