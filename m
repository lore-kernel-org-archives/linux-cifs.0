Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797202880;
	b=lLng37SL4Qt8j1jFLC7Y/P0LMK1/zSis1S+1eYHbnCtGtEDHBmIzRGXAeiq/HOX1zw39
	 ade5vOcMq9EgncjWj7YwTIvYOfWWfcH1HlgPKWh9yZxAeVN9M1OOu0ETTORcEnYjrhvNS
	 8J+jOtnQMXK+3C6zXzyzCmrgkuLxhkZfySBVVpqI0tGUONoaS9duZD7LHkmozpxesqk5z
	 eu1FVpWE9vEGCXjTXx0mkUCXFN+0fNnq/vkO9Z99LS65fCBFBYl535TgwqKTeKOmvwP01
	 IJmj3p3sehwmOuFYp0jgrjxPVW8zzWOKC9ZlmDCldweoQEVFJcyGfvSPAzqeR61uxDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797202880;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=IRilSCO6On7Tvnt7iFXZt8ULX1AvLqnJnsgP9Lgak/M=;
	b=zCau+l9Tvlb2gs5Tta/KU0it2haMnwUcTt6CTN7aaIv2+2qamX9C48BdODc+HoRAu1eW
	 vSAwOihp48l19WINUQUjz9bRF14HBgV8F1H7YA2SoBTb/vf4A7uGwzePn/ALPbjYvAhUE
	 Lf0XNDvAT4VzkN1A33q8yn+JCDxV0r6x1fD1bkfCODo0aCzSOgdPr9DQY/qnv2HXI9fuZ
	 inLxlYluujTJ7kOxx27RItsPAh2UM68QPvP3+bGFNqaeVYD2Bs1YlhZ7K2CahmiFRL37D
	 ihq4Jv8W3+Y5G8YxBwdRbqlyhlJPyrAmE4hPFXiwgN4HPaVFFF1FO4KlhivFZouKSWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H3bJRS54;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07BB3606A31D;
	Sun, 13 Dec 2026 23:01:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H3bJRS54
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DACF11F01562;
	Sun, 13 Dec 2026 23:01:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797202879;
	bh=IRilSCO6On7Tvnt7iFXZt8ULX1AvLqnJnsgP9Lgak/M=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=H3bJRS54XGH1UdYdwYUABOzmPHNP+8LXz0ivFpuDfgsThI8HKaKz7VGRJiZRoCfux
	 M9gTlxIbqr5Ukg3v3B88tNzdxjqRO615syk6yde0Lhkju3aYfI4PsmRqM9ouP4W4J4
	 FUGKdBBaOuaDxnQQYntj8s/TBrY/5lAYPt57OiuQ4N1bOQ+D71qIbjQuNB+R18Ma1J
	 +1xzXl3orNLBMkpKDTKPTgzA6Ik1ZhRO5x8iRDxUyvLfAJRAuDGhUJTI5qbY5aRV15
	 zWUWPaV2WYJYWirY+uz4J9JCXUGa0gnM5btFpydkO8W56wtayckUKbGBE5+Tv0SEQk
	 cCbkfvyttmz0w==
Message-ID: <sashiko-outbox-267398@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 04/14] dns_resolver: Move the key type into a
 separate module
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
In-Reply-To: <20261212225653.4053928-5-jarkko@kernel.org>
References: <20261212225653.4053928-1-jarkko@kernel.org>
 <20261212225653.4053928-5-jarkko@kernel.org>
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
Date: Sun, 13 Dec 2026 23:01:17 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] dns_resolver: exit_dns_resolver() does not flush
  system_dfl_wq before GC
- [Low] dns_resolver: dead ret check skips key_gc_flush() in
  exit_dns_resolver()
--

commit fbc14280db7e8d8adbc582dea4a35fb4cbfdc368
Author: Jarkko Sakkinen <jarkko@kernel.org>

dns_resolver: Move the key type into a separate module

This patch splits key_type_dns_resolver into a separate dns_resolver_key
module and adds keyring cleanup and key_gc_flush() calls to
exit_dns_resolver().

> diff --git a/net/dns_resolver/dns_query.c b/net/dns_resolver/dns_query.c
> index b8fb9a1245bf3..9fd3ac16b19da 100644
> --- a/net/dns_resolver/dns_query.c
> +++ b/net/dns_resolver/dns_query.c

[ ... ]

> +static void __exit exit_dns_resolver(void)
> +{
> +	int ret;
> +
> +	ret =3D keyring_clear(dns_resolver_cache->thread_keyring);
> +	key_revoke(dns_resolver_cache->thread_keyring);
> +	put_cred(dns_resolver_cache);
> +	/* Drain deferred credential and keyring destruction. */
> +	if (ret)
> +		key_gc_flush(&key_type_keyring);

[Severity: Low]
Can key_gc_flush(&key_type_keyring) ever run here?

keyring_clear() only returns an error (-ENOTDIR) when passed a key whose
type is not &key_type_keyring.  Since dns_resolver_cache->thread_keyring
is allocated with keyring_alloc(), ret is always 0 and this branch is dead
code.

Because prepare_kernel_cred() leaves cred->non_rcu at 0,
put_cred(dns_resolver_cache) defers put_cred_rcu() via call_rcu().  When
no dns_resolver keys are cached, key_gc_flush(&key_type_dns_resolver)
returns before rcu_barrier(), leaving both the credential and the
.dns_resolver keyring teardown undrained when the module exits.

> +	key_gc_flush(&key_type_dns_resolver);
> +}

[Severity: Medium]
Can exit_dns_resolver() return while cached dns_resolver keys are still
referenced by a pending keyring_index_free_work() item?

keyring_clear() detaches keyring->index and defers __keyring_index_free(),
which calls key_put() on each linked key, via
queue_rcu_work(system_dfl_wq, &index->rcu_work).  rcu_barrier() inside
key_gc_flush() only waits for rcu_work_rcufn() to enqueue the work onto
system_dfl_wq, not for the worker to execute it:

CPU0                               kworker
exit_dns_resolver()
  keyring_clear()
    keyring_index_free()
      queue_rcu_work(system_dfl_wq, ...)
  key_gc_flush(&key_type_dns_resolver)
    rcu_barrier()
    gc_pending =3D=3D 0 -> returns     <-- cached keys not yet reaped
                                   keyring_index_free_work()
                                     __keyring_index_free()
                                       key_put(link->key)

Once keys pin their key type module, unloading dns_resolver.ko immediately
followed by unloading dns_resolver_key.ko (for example via modprobe -r
dns_resolver) can race and fail with -EBUSY.  Calling rcu_barrier() and
flush_workqueue(system_dfl_wq) before key_gc_flush() would ensure the
cached key references are dropped before reaping.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212225653.4053=
928-1-jarkko@kernel.org?part=3D4
