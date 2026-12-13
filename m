Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797202897;
	b=MvitZ42hcakavgDu2rmATneuYLCOkF54oQfe6J88DCRMRtMZ/GS2NPYv23L3+6D0p6u+
	 FZKYrg/E1UUOLR3tnPvb80OMw6RrZ8NonBzLxoESj2z4scm41n334OBAYEVrMnDdw09zq
	 yxAV1TM4bYK8Z/xxjMmCazYX8cICYvND1Zgw1Norms1NIZNxczTbZ7b09+LTacaUg6BpW
	 +P0H6FLcpXse15zhSZtPxWZjSfNCBgqxUJ/VQY0WwBHXaeyTqTPDRf7fr7h7+BVJAVUr0
	 itluasHcLZjQO+EFb2x8Ip0uagxg04c3QYXtp1smjBiejar19L5oTKYpY/vO71eEeeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797202897;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=kzKCFiw9Aq/pCJXE59T+FzqSVxGp9UEk+ZgCV8sEO8c=;
	b=huUw2roQpvaFldti2S69ojUPwOv4P064GVcUXrngZfDKPcHiJvPzQi/175d/RTJTvBph
	 aLEsEnfLof4sYiekdbssNhmg0TBDp0TKGsE1kis3NWKbs1RuJY7NUJplsRhszVhsRAc0A
	 Cfz6bwnb5/j8TRLDmA8ham7zAK1HxRKGq9lX3mzXMoEptvlyUWlcqnuQaXzgYGM1TRDLP
	 p4A1AHng9J3d17RsEXz2/Z9PZiFtzuLWP7B6l4uvKucedUr+aUohJb0FOgQ1u8db4uM3o
	 eR9SY9y0b8S3tWuHvKoCOwtpmALS7NbP77mLaDq+2swJhd9w9yyQ//G5XHUf88eN03w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c7rJw2vU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 130B2606A31D;
	Sun, 13 Dec 2026 23:01:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c7rJw2vU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DE9111F00936;
	Sun, 13 Dec 2026 23:01:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797202896;
	bh=kzKCFiw9Aq/pCJXE59T+FzqSVxGp9UEk+ZgCV8sEO8c=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=c7rJw2vUtSzJi3PnCaVBwNjxNdiWI8d8iSE9wrvJBO8lbIaIqdR9Hl2mxqpI+puAJ
	 Tm/ce0qFg5rbPm/mKTAksdNTB5hHbQjkWDsZ6wr9Xu5KeWfyaghp9gFCY1pB39/jQi
	 RaOrUvVaBGEh43rEdtZxumD4YQ4zqVadaoEvvDOqu2y37CW2ppjfjauGYWJTO407V4
	 x4TbbAzbf78r6f+FfNGMS3k287oI/9wxygEg5Tm69BKqXVj5xvqP4wWbxFUORKNt/V
	 kExvEVU1bQP34zZ0/geKtpWt4MQIvrRdwDmUnOA2N8OhERmMwbmxS6jutBzL0iqNzI
	 eU2kE2gacT5/A==
Message-ID: <sashiko-outbox-267407@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 13/14] KEYS: Pin the backing kernel module for a key
 type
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
In-Reply-To: <20261212225653.4053928-14-jarkko@kernel.org>
References: <20261212225653.4053928-1-jarkko@kernel.org>
 <20261212225653.4053928-14-jarkko@kernel.org>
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
Date: Sun, 13 Dec 2026 23:01:34 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] keys: key_alloc() returns -ENOENT instead of -ENODEV on
  unloading module
- [Low] keys: missing NULL check on restrict_link in keyring_restrict()
--

commit 5dd29967d8463e9213c71a4e2b247c1b6f101d9f
Author: Jarkko Sakkinen <jarkko@kernel.org>

KEYS: Pin the backing kernel module for a key type

This patch adds an owner field to struct key_type and pins the backing
module during key allocation and keyring restriction setup, releasing
the module reference under RCU read lock during garbage collection and
allocation failure cleanup.

> diff --git a/security/keys/key.c b/security/keys/key.c
> index c9aa72d23d344..a6ac676da4bd4 100644
> --- a/security/keys/key.c
> +++ b/security/keys/key.c

[ ... ]

> @@ -234,21 +235,32 @@ struct key *key_alloc(struct key_type *type, const =
char *desc,
> =20
>  	key =3D ERR_PTR(-EINVAL);
>  	if (!desc || !*desc)
> -		goto error;
> +		goto out;
>  	if (restrict_link && type !=3D &key_type_keyring)
> -		goto error;
> +		goto out;
> +
> +	if (!try_module_get(type->owner)) {
> +		key =3D ERR_PTR(-ENOENT);
> +		goto out;
> +	}
> +
> +	if (restrict_link && restrict_link->keytype &&
> +	    !try_module_get(restrict_link->keytype->owner)) {
> +		key =3D ERR_PTR(-ENOENT);
> +		goto out_put_module;
> +	}

[Severity: Low]
Should key_alloc() return -ENODEV instead of -ENOENT when
try_module_get() fails?

While a module is unloading before unregister_key_type() runs,
__key_create_or_update() passes key_type_lookup() and returns -ENOENT
from key_alloc() to add_key(2) callers.  key_create_or_update() and
key_create() document -ENODEV when a key type is unavailable.

> diff --git a/security/keys/keyring.c b/security/keys/keyring.c
> index 6f2a819fe0949..a759463b37b07 100644
> --- a/security/keys/keyring.c
> +++ b/security/keys/keyring.c

[ ... ]

> @@ -931,7 +936,13 @@ int keyring_restrict(key_ref_t keyring_ref, const ch=
ar *type,
> =20
>  	if (IS_ERR(restrict_link)) {
>  		ret =3D PTR_ERR(restrict_link);
> -		goto error;
> +		goto out;
> +	}
> +
> +	if (restrict_link && restrict_link->keytype &&
> +	    !try_module_get(restrict_link->keytype->owner)) {
> +		ret =3D -ENOENT;
> +		goto out_free_restriction;
>  	}

[Severity: Low]
Can keyring_restrict() dereference a NULL restrict_link in the success
branch below?

This patch guards restrict_link against NULL here and in the error paths,
matching the lookup_restriction() contract in struct key_type that allows
returning NULL, but the success branch still dereferences it:

security/keys/keyring.c:keyring_restrict() {
	...
	} else {
		if (restrict_link->keytype)
			atomic_inc(&restrict_link->keytype->nr_keys);
		keyring->restrict_link =3D restrict_link;
	...
}

No in-tree key type returns NULL from lookup_restriction() today, but one
following that contract would trigger a NULL pointer dereference while
holding keyring->sem.  Checking restrict_link && restrict_link->keytype
keeps the success path consistent with the surrounding checks.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212225653.4053=
928-1-jarkko@kernel.org?part=3D13
