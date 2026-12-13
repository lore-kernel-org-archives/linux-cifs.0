Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797202894;
	b=SedqhM44O4WVZjWbOoLW5ROpGhi9Ci72WdoaM69MfWkEjfYLQ/hxGEcdyGW46gyIskx2
	 9q+gLP0eCXE9aDamvKx3xCJSx8yHVr1nu9H/Zex2sxcTvmRfFWISpyoptxhhVvwAG5Fvy
	 avwXLDjXwBCeNEkFhHV3VjnVP56LoY0lMwFKYTFGkCtFacaYF2eU3Ya49TUkfv6+67FQJ
	 7h/oMTR9t2kp2SZr1HDpsJ+w9CgtIfU9ehxXyDgs+6zA1Cdf3QchWC/BAPLLbK9PikAB4
	 5rR0FzDx8ZCF2/cTptuZiU4eMu5U8vjDg+Yr7WNnxi6zJCzM7cje/I3iT2O+BgvgD0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797202894;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=KADL9NCpT7qVbXCm/hnQuKe54Trygay4W5hrFj/LLjE=;
	b=OUa2QnD5V4BGizqedtqWV91vRf5foE/PFQZh4WQt/bE/iViWC6j7fMq3CE68uMyDYIjz
	 4viFJBnEWASOlOnmxy6eYpxrHKnCtWIOfQQKkhI60/Z24lMFIBDtVb5/Er2nyYi/kUOuJ
	 8cpycbmZy+XQ98W5GkWWx8fXmYg0j0XA1vmD3q38qjQLwcoTV14Y8slxsK33Uzbc4MJne
	 Drn/ovbK0mZHvrTdWCxbv2PwuyZQdjstgQuE3krmvfeR+ksN610R1LuZvtq954aZfTtFi
	 uifwXtkSlG7mapogw+WyRyih2MdSCiM5SfM067/d9+Phi4APnyLvNh2P3znddJ9oWRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BR+UPj9r;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8743606A329;
	Sun, 13 Dec 2026 23:01:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BR+UPj9r
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A9E5A1F01562;
	Sun, 13 Dec 2026 23:01:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797202894;
	bh=KADL9NCpT7qVbXCm/hnQuKe54Trygay4W5hrFj/LLjE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BR+UPj9rdhCkefJVkjJ4T41l+BL1JMIZuGNc348g4Ca7KwHE96Tx5Ca5bKWLnfmgc
	 7PuWfgf6RT8q9bd1befXxzu6k5i+K+ORjZNS/LWM3Y7RCg9ZzdXRd5wUvMcRz66ptd
	 Rxn9sOvLu2nJR76fl5MV8SLd0widzuJLa+O057rBlclsowXqZkyRDsN92wxOJ/DzRd
	 IV49/jlC07l9gi80EhMREbEqIFlkkxL5reuABcAPqwDLPSoz9YCMxlt0D4JxOphRay
	 4rVhqRr0kQxbNoev5yYr3zUN/ObI/rFSAcMAr6DZZZcOG4Pe9n7ye6DaUu4Tdw7ak0
	 uGa2gLxGCg8bw==
Message-ID: <sashiko-outbox-267406@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 12/14] KEYS: trusted: Unregister key type on module
 exit in TEE backend
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jarkko Sakkinen" <jarkko@kernel.org>, keyrings@vger.kernel.org
Cc: linux-cifs@vger.kernel.org, linux-s390@vger.kernel.org, linux-security-module@vger.kernel.org, "Alexander
 Gordeev" <agordeev@linux.ibm.com>, "Anna Schumaker" <anna@kernel.org>, "Benjamin
 Coddington" <bcodding@hammerspace.com>, "Bharath SM" <bharathsm@microsoft.com>, "Christian
 Borntraeger" <borntraeger@linux.ibm.com>, "Christoph Hellwig" <hch@lst.de>, "David
 Howells" <dhowells@redhat.com>, "David S. Miller" <davem@davemloft.net>, "Eric
 Dumazet" <edumazet@kernel.org>, "Heiko Carstens" <hca@linux.ibm.com>, "Jakub
 Kicinski" <kuba@kernel.org>, "James Bottomley" <James.Bottomley@HansenPartnership.com>, "James
 Morris" <jmorris@namei.org>, "Jens Axboe" <axboe@kernel.dk>, "Jonathan
 Corbet" <corbet@lwn.net>, "Keith Busch" <kbusch@kernel.org>, "Marc Dionne" <marc.dionne@auristor.com>,
 =?utf-8?b?TWFyZWsgQmVow7pu?= <kabel@kernel.org>, "Mimi Zohar" <zohar@linux.ibm.com>, "Namjae
 Jeon" <linkinjeon@kernel.org>, "Paolo Abeni" <pabeni@redhat.com>, "Paul
 Moore" <paul@paul-moore.com>, "Paulo Alcantara" <pc@manguebit.org>, "Randy
 Dunlap" <rdunlap@infradead.org>, "Ronnie Sahlberg" <ronniesahlberg@gmail.com>, "Sagi
 Grimberg" <sagi@grimberg.me>, "Serge E. Hallyn" <serge@hallyn.com>, "Shuah
 Khan" <skhan@linuxfoundation.org>, "Shyam Prasad N" <sprasad@microsoft.com>, "Simon
 Horman" <horms@kernel.org>, "Sumit Garg" <sumit.garg@kernel.org>, "Sven
 Schnelle" <svens@linux.ibm.com>, "Tom Talpey" <tom@talpey.com>, "Trond
 Myklebust" <trondmy@kernel.org>, "Vasily Gorbik" <gor@linux.ibm.com>, "Willem
 de Bruijn" <willemb@google.com>, "Chuck Lever" <cel@kernel.org>, "Jeff
 Layton" <jlayton@kernel.org>
In-Reply-To: <20261212225653.4053928-13-jarkko@kernel.org>
References: <20261212225653.4053928-1-jarkko@kernel.org>
 <20261212225653.4053928-13-jarkko@kernel.org>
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
Date: Sun, 13 Dec 2026 23:01:32 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] keys: trusted_tee_init() leaks key_type_trusted registration
  on error
--

commit ca62f16e9ced7aaeb53767e6af311613f6f36909
Author: Jarkko Sakkinen <jarkko@kernel.org>

KEYS: trusted: Unregister key type on module exit in TEE backend

This commit tracks key_type_trusted registration with a boolean flag and
moves unregister_key_type() from trusted_key_remove() to trusted_tee_exit().

> diff --git a/security/keys/trusted-keys/trusted_tee.c b/security/keys/tru=
sted-keys/trusted_tee.c
> index 87ea549f7f0b9..4b67f504a54b2 100644
> --- a/security/keys/trusted-keys/trusted_tee.c
> +++ b/security/keys/trusted-keys/trusted_tee.c

[ ... ]

> @@ -284,8 +290,6 @@ static int trusted_key_probe(struct tee_client_device=
 *rng_device)
> =20
>  static void trusted_key_remove(struct tee_client_device *dev)
>  {
> -	unregister_key_type(&key_type_trusted);
> -
>  	mutex_lock(&trusted_key_tee_mutex);
>  	tee_client_close_session(pvt_data.ctx, pvt_data.session_id);
>  	tee_client_close_context(pvt_data.ctx);
> @@ -320,6 +324,8 @@ static int trusted_tee_init(void)
>  static void trusted_tee_exit(void)
>  {
>  	tee_client_driver_unregister(&trusted_key_driver);
> +	if (trusted_key_registered)
> +		unregister_key_type(&key_type_trusted);
>  }
> =20
>  struct trusted_key_ops trusted_key_tee_ops =3D {

[Severity: Medium]
Can trusted_tee_init() leak the key_type_trusted registration if
tee_client_driver_register() fails?

bus_add_driver() probes devices via driver_attach() before calling
module_add_driver().  If module_add_driver() fails after
trusted_key_probe() registers key_type_trusted, driver_detach() runs
trusted_key_remove(), which no longer unregisters the key type.

trusted_tee_init() then returns the error without cleaning up, so
init_trusted() skips setting trusted_key_exit and aborts module loading.
With CONFIG_TRUSTED_KEYS=3Dm, trusted.ko is freed while key_type_trusted
stays in key_types_list, causing a use-after-free on the next add_key().

Checking trusted_key_registered on error in trusted_tee_init() and calling
unregister_key_type(&key_type_trusted) while clearing the flag would avoid
this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212225653.4053=
928-1-jarkko@kernel.org?part=3D12
