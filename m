Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797883572;
	b=3tBreYvkNH0eNt5n7oZ169n5/A8KyMrqAKtdMcIpTvcdmQSYpy0w08/Tf1vIpapbwsWt
	 ZVa24uR+LN5dDMHCM0OzMK7nvU1p4CXUXr7RrihXaIvmqXz1RBGdCoFiK07Gw7zjcA+AP
	 9kTMx+k+PQGqkWD6nuppGr9fOuZE1i/ru3e5h6lwpYSZHmfS+eAhNSaEvPUVERY7GodYI
	 B89T4r6wRIZ+0JrPtjEAWDn9G/HmQngKY8Al0HNI7xJMeA04uqOPKmrYAb/L95saZUqyK
	 VNXBykOGoJlKLHHZrlNZtXj9XyhPBTVnzfZAPgW9/Duh0n4IwXXu/NxchrxUOthSEcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797883572;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=wAcJIWj8ZfHHJlSeQDVRNbihoVMwYVVndnAwb3VGUrs=;
	b=iOvbu/M3ONlxfoqiOy7hMZSrKEmXCbGW+eU7kxuIPyBrbGoA2t40mycarIJ8Te3Ha342
	 r0SxBpOxvmdasmPgPyJzCz7Vd6kU15mjYnhQ4E5foSi6Y3r0gYv4Reap6FSW8rL7GKo2n
	 GAgpU71+AL2CCnj2fdltfbLchB5Tz2YwqSTcd4qxWEyY0A0WhukBjmNWp457Tnib7+sEn
	 z18rs2q+U2rl+RFh8cnt3+9F5Onl1rg5PQ/37uU1enlu2RbGHi3VNNgQhycK+NJA30pw/
	 tr17ss98vXp6nefHLOYIknuFQqQgVeE5q2wAOkVStEcfoCdxax699DunvV1rEvvq4AA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hwSMZt9z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA1B6606A31A;
	Mon, 21 Dec 2026 20:06:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hwSMZt9z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2F2531F000DD;
	Mon, 21 Dec 2026 20:06:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797883572;
	bh=wAcJIWj8ZfHHJlSeQDVRNbihoVMwYVVndnAwb3VGUrs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hwSMZt9zvHYebnTXpV8/wmKL7ufzPHfeg2qg7xxkM8NS/IdsSShXfz7+4BT04B8Bm
	 ZFoEnf+ea8bFu0WEK+C7w089odxNKUbqgUHw12jlVWV87ff6i7MMLkre/AQLQt0nLV
	 YZUEpsG80gD2qOeqBjQjEZnK3EqYsU2vuTG11AGkludiPsegP14QMiiauHn+kDs8dA
	 DGJhgafvn8irVoZnN6CSpsME1YMV0A4SNHJemgeYqtnqCvVhZAfB5BOWy3c72d4XR6
	 IM2zM0KfVLISjRgbdG+w4k1w9O59Rasp5Kn+eGCBFzIBnJEymJo4cv9okzFL/8EiN5
	 oitzsSIxkm2lQ==
Message-ID: <sashiko-outbox-283172@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 14/15] KEYS: Pin the backing kernel module for a key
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
 Corbet" <corbet@lwn.net>, "Keith Busch" <kbusch@kernel.org>, "Marc Dionne" <marc.dionne@auristor.com>, "Mimi
 Zohar" <zohar@linux.ibm.com>, "Namjae Jeon" <linkinjeon@kernel.org>, "Paolo
 Abeni" <pabeni@redhat.com>, "Paul Moore" <paul@paul-moore.com>, "Paulo
 Alcantara" <pc@manguebit.org>, "Randy Dunlap" <rdunlap@infradead.org>, "Ronnie
 Sahlberg" <ronniesahlberg@gmail.com>, "Sagi Grimberg" <sagi@grimberg.me>, "Serge
 E. Hallyn" <serge@hallyn.com>, "Shuah Khan" <skhan@linuxfoundation.org>, "Shyam
 Prasad N" <sprasad@microsoft.com>, "Simon Horman" <horms@kernel.org>, "Sumit
 Garg" <sumit.garg@kernel.org>, "Sven Schnelle" <svens@linux.ibm.com>, "Tom
 Talpey" <tom@talpey.com>, "Trond Myklebust" <trondmy@kernel.org>, "Vasily
 Gorbik" <gor@linux.ibm.com>, "Willem de Bruijn" <willemb@google.com>, "Chuck
 Lever" <cel@kernel.org>, "Jeff Layton" <jlayton@kernel.org>
In-Reply-To: <20261220200308.2963925-15-jarkko@kernel.org>
References: <20261220200308.2963925-1-jarkko@kernel.org>
 <20261220200308.2963925-15-jarkko@kernel.org>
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
Date: Mon, 21 Dec 2026 20:06:09 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] keys: key_type_lookup() misses MODULE_STATE_GOING pinning and
  returns -ENOKEY
--

commit 4cbade69cfd43054faa94e7d6a93fb09263894e7
Author: Jarkko Sakkinen <jarkko@kernel.org>

KEYS: Pin the backing kernel module for a key type

This commit adds an owner module pointer to struct key_type, pins the
module when allocating keys or setting keyring restrictions, and
releases the reference during key garbage collection.

> diff --git a/security/keys/key.c b/security/keys/key.c
> index 94cc041f509a2..53a7003f3a92c 100644
> --- a/security/keys/key.c
> +++ b/security/keys/key.c

[ ... ]

> @@ -809,8 +828,11 @@ struct key_type *key_type_lookup(const char *type)
>  	/* look up the key type to see if it's one of the registered kernel
>  	 * types */
>  	list_for_each_entry(ktype, &key_types_list, link) {
> -		if (strcmp(ktype->name, type) =3D=3D 0)
> +		if (strcmp(ktype->name, type) =3D=3D 0) {
> +			if (ktype->owner && module_is_coming(ktype->owner))
> +				break;
>  			goto found_kernel_type;
> +		}
>  	}
> =20
>  	up_read(&key_types_sem);

[Severity: Medium]
Should key_type_lookup() pin ktype->owner with key_type_try_get() rather
than only checking module_is_coming()?

When no keys of a modular type exist, delete_module() can enter
MODULE_STATE_GOING and run mod->exit() while key_type_lookup() still
returns the unpinned ktype.  Callers such as __key_create_or_update()
then invoke module callbacks before reaching key_type_try_get():

CPU0                              CPU1
delete_module()
  try_stop_module()
    state =3D MODULE_STATE_GOING
  mod->exit()
    /* teardown before unreg */   __key_create_or_update()
                                    key_type_lookup()
                                    index_key.type->preparse()
                                      <-- runs during mod->exit()
    unregister_key_type()

Separately, breaking out of the loop when module_is_coming() is true
returns ERR_PTR(-ENOKEY).  Callers like keyring_restrict() and
request_key() propagate -ENOKEY directly, contradicting the commit
message statement that -ENODEV is returned during module initialization.

Pinning ktype->owner with key_type_try_get() in key_type_lookup()
(returning ERR_PTR(-ENODEV) on failure) and calling module_put() in
key_type_put() would close both the MODULE_STATE_GOING window and the
errno mismatch.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220200308.2963=
925-1-jarkko@kernel.org?part=3D14
