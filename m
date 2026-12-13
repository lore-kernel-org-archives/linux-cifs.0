Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797202888;
	b=Z+DYBgEdrKW0Egskkn+RonAN2qv1lRGlmtZkHysL620rNfZbMGqhGeApAE9bptXK0j/N
	 Q7BAGC1IaXPVyA9SfvfaEbKhnHkS+FAI9Bh0I3rnYb8f12LI7It9xkGmvvZCYTAL9RlRD
	 y4en1lpE6jTPL4qLDvDCRc/tshcgIb/6BYBRZMI8KABEgzEfzqcR1qtWPVidchY9xFi5a
	 uLOLcUV+Ckn/CN1COn15cm0BZCddbua4wm+6f4JTi1IG5bxGfNg2rE5QBgEzb3ZPUpLmD
	 gr+yxT7vxmvPXwKa25kJTdO8iAFAhkzz1+zAmDRv0UeqpmKUFfnDNLvjhJfwCtbdMTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797202888;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=T1HWBFqT3cSIu+H7W9CoB4F8QKLyFZhYGpzdAsF8fxc=;
	b=LPY4JNEFzluqqftm2sXEU+Vms4q2fscYfDcEdwXBuZH8ju3s/1+Qvvj4Zfbrs0wSiAHK
	 2q5cD6BboMUXe1ldYoakGNWUGyT8AT+5HPXDqfz6Jw/Ftdch9rCKlXvbkcdRofOznHkh4
	 obI7KzuLV1EKZE9YlqZGfmtY5vuKWVEvIT6+vF9FdwP2lRK8rScS561EjhNdM56R7nCMy
	 JU5L+lnCh0DLA1POu1E6zm9f8Pnw+Ch3Y6/yi1PcJe6gMSCpBJ2h3M2Tmr4wEscjvJgwW
	 ylZZK37wG4eF53lnqy/vC+F+71b7Ae0yoiIKNrkf+qGYnT5lclD8Lll8AbLVhfFvXiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j9MUhCrg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6C5A606A31D;
	Sun, 13 Dec 2026 23:01:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j9MUhCrg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BFEC61F01562;
	Sun, 13 Dec 2026 23:01:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797202887;
	bh=T1HWBFqT3cSIu+H7W9CoB4F8QKLyFZhYGpzdAsF8fxc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=j9MUhCrg2bC3KklG+MZv9ribcBuChgvTitbzd7wn+1J1NoLwDKppqJgOA5eP4MqJG
	 YRP+8GNcZ8JoGESJ4bOwoCUX7z23JwGr7U887LJMUtjoyS0aa76kiiY3y5TzUdNfmN
	 QXu0xbEdtiLBa1fGxI5ABUoTHNKGyoq1lEq1R4TCbsGA9Y7em71eDUmErrrgU4lEhQ
	 JBqXhMmgF5w+x/RT9ZpIGFV9AbcjlBh3QpD/IfUMnYlqW6iXuqgZ/xxpYWQ9VdHo1D
	 dds1eq/rQ85qadPrk7BmnSFYkdlR1aQcylNBUE1KLlJGqxdyq/bXAG75o16oIzthfb
	 yMt5Gh6zx6Q8A==
Message-ID: <sashiko-outbox-267401@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 07/14] s390/cert_store: Start tracking subsystem keys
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
In-Reply-To: <20261212225653.4053928-8-jarkko@kernel.org>
References: <20261212225653.4053928-1-jarkko@kernel.org>
 <20261212225653.4053928-8-jarkko@kernel.org>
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
Date: Sun, 13 Dec 2026 23:01:24 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] keys: race between keyring_gc() quota refund and final
  key_put()
- [Medium] s390/cert_store: -EPERM collides with -1 sentinel in
  cs_status_show()
- [Low] keys: keyring_gc() quota leak fix lacks Fixes trailer and commit
  split
--

commit 563bb40e67d36a4b6f0ce55b365287d13c4e2390
Author: Jarkko Sakkinen <jarkko@kernel.org>

> s390/cert_store: Start tracking subsystem keys
>
> cert_store falls back to unregistering and re-registering
> key_type_cert_store_key to purge keys when keyring invalidation fails.
> Once unregister_key_type() stops reaping live keys via key_type_dead,
> that fallback can no longer clear extant certificates.
>
> Register key_type_cert_store_key once during init before creating sysfs
> attributes, and track subsystem-created keys explicitly so that the
> refresh operation unlinks and invalidates previous entries directly.
>
> Unlink the old keyring from its parent before invalidating it so GC
> cannot remove the link first. When GC removes links to invalidated
> certificates from other keyrings, refund the quota for those links.
> Otherwise, invalidating 50 keys leaves 200 bytes charged to an empty
> keyring.
>
> Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>

[Severity: Low]
The keyring_gc() change in security/keys/keyring.c fixes a pre-existing
core keys quota leak introduced by commit b2a4df200d57 ("KEYS: Expand
the capacity of a keyring").  Should that fix be split into its own
patch with:

  Fixes: b2a4df200d57 ("KEYS: Expand the capacity of a keyring")

> diff --git a/arch/s390/kernel/cert_store.c b/arch/s390/kernel/cert_store.c
> index 6e518ff383228..2e855c3c53eb8 100644
> --- a/arch/s390/kernel/cert_store.c
> +++ b/arch/s390/kernel/cert_store.c

[ ... ]

> @@ -738,13 +701,13 @@ static int fill_cs_keyring(void)
>  	if (rc)
>  		goto cleanup_keys;
> =20
> -	rc =3D -ENOMEM;
>  	cs_keyring =3D create_cs_keyring();
> -	if (!cs_keyring)
> +	if (IS_ERR(cs_keyring)) {
> +		rc =3D PTR_ERR(cs_keyring);
>  		goto cleanup_keys;
> +	}
> =20
>  	rc =3D add_certificates_to_keyring(vcssb, cs_keyring);
> -	key_put(cs_keyring);
>  	if (rc)
>  		goto cleanup_keys;

[Severity: Medium]
Can propagating raw errors from create_cs_keyring() collide with the
-1 sentinel in cs_status_show()?

keyring_alloc() returns -EPERM (-1) when the user session keyring has a
link restriction such as restrict_link_reject() installed.

refresh_store() stores that rc in cs_status_val, so cs_status_show()
matches -1 and reports "uninitialized" instead of "failed (-1)" even
after purging an active cert_store keyring.

[ ... ]

> diff --git a/security/keys/keyring.c b/security/keys/keyring.c
> index 851fedb047a5f..6f2a819fe0949 100644
> --- a/security/keys/keyring.c
> +++ b/security/keys/keyring.c
> @@ -1672,6 +1672,7 @@ void keyring_gc(struct key *keyring, time64_t limit)
>  			WRITE_ONCE(index->nr, index->nr - 1);
>  			call_rcu(&link->rcu, keyring_link_free_rcu);
>  		}
> +		key_payload_reserve(keyring, index->nr * KEYQUOTA_LINK_BYTES);
>  	}
> =20
>  	up_write(&keyring->sem);

[Severity: High]
Can this key_payload_reserve() call race with a concurrent final
key_put() and corrupt key->user->qnbytes?

In security/keys/gc.c, key_garbage_collector() jumps to found_keyring
and calls keyring_gc() without pinning key->usage via
refcount_inc_not_zero().

A concurrent final key_put() does not take keyring->sem or clear
KEY_FLAG_IN_QUOTA, so it subtracts the full pre-GC key->quotalen from
key->user->qnbytes before keyring_gc() applies the negative delta a
second time:

CPU0 (kworker)                    CPU1
key_garbage_collector()
  spin_unlock(&key_serial_lock)
  keyring_gc(key, ...)
    down_write(&key->sem)
    /* unlink dead keys */
                                  key_put(key)
                                    refcount_dec_and_test(&key->usage)
                                    user->qnbytes -=3D key->quotalen
    key_payload_reserve(key, ...)
      user->qnbytes +=3D delta  <-- double-subtracts removed link bytes

Because qnbytes is a signed int, double-subtracting it can drive it
negative and permanently lock the user out of key_alloc() with -EDQUOT
via unsigned promotion in the maxbytes comparison, or let an
unprivileged user bypass key_quota_maxbytes.

Acquiring a reference with refcount_inc_not_zero(&key->usage) before
found_keyring (falling back to wait_unreferenced_key) and dropping it
after keyring_gc() would prevent the race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212225653.4053=
928-1-jarkko@kernel.org?part=3D7
