Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797883563;
	b=LwJEpBcRr4uWoI/7g32zIIH4zvpbaKRYaGj3AryP6oU40Dh6fbdrWa9FbZiIRTyya2YK
	 Oa7uOmcos+tfvqt2HCBT9vbXTiA0O5GlkHsNWlyfTHWxK8pdUke+pkxUHsZQbrUTrCFf6
	 lZPsc4Ps4MhRoJnP6xr2NIeptJZkthBiSh9lvZWrvUQnhHRr6WQSGmmh8KeANbQTlyKfL
	 27EBkwMXGUuvgn43qQWVbpQdgRKHqYDOjWqX2KND131Gy8IqnhGq5NbNTRXepQdYYBU7P
	 cAPX/fadBT0uQjviK35AvtOwaFH2Nrb/QuiNZX8XCA+DwxR4P5qu5gsRKKlcznqvePQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797883563;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=iO/KKGTppuHXlfs+n2EwQV7Ek853r1SNlkz32QMJPrk=;
	b=uANmswTsPcZVUF2e1zSOUpgHMXFQHOtNSz/vwCnGDHTO76MOCAutxibpMaDY4TD8AiWC
	 VlQ8CQA1w2VBQJAOxwZ0u1+Y8bXkNIIwXPcmG9T1cTFWm8sHsA99khyc2XZCbgClGDV4N
	 EOSxY5Jq54EOHawbhtexdNujUTLmGhun9E5TIAZaHQQaP+zdrVKr7dFPm442qNdVIj1jC
	 cnq9k4F7L3XdEx2EtAq7KgnzUUb9LKUg5D5XF54h07f0bptMrAluTi9nOmx+V199GO/cp
	 RCTeJPFdtk2Mz2r6z2Ocj/gAC2S05rxpmCb99wTnVHQB1nvb38fsMaIWE8HMb4+3XHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=niIlLDEf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED285606A330;
	Mon, 21 Dec 2026 20:06:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=niIlLDEf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1E01F1F000DA;
	Mon, 21 Dec 2026 20:06:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797883562;
	bh=iO/KKGTppuHXlfs+n2EwQV7Ek853r1SNlkz32QMJPrk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=niIlLDEfXXN35p2BfjzpiXHUFXjhy35D4oETe7l9ABwlGdZnvW5cXogO355KYcE60
	 GCDXgj8applxn2VXFSdPhMSDPVii0pDfWaxf0H7SD/TrzxENuGJEPJMaoBoMBKPRwF
	 0N3Qtv50gRvwjhdWrMJkDBuMaydQsDt1VGrbsXmij+8IA3lDxbtzzS1xsALjyxbA/m
	 RzAuPnjtUCBMJhInd+XR0f1XLGdIZmTVuvI8C+ZRJDiLQoMnA3gL0IEDQ6kBkLMj6e
	 FNcwA0CDBFIAe7n9A/V+OE5uz9gwksnUbTRsPknKOAS1B2J6rx1OrUVSjDMNc2hHAS
	 4XNvwZhaPtuwA==
Message-ID: <sashiko-outbox-283163@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 05/15] KEYS: Add key_gc_flush() for draining RCU
 callbacks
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
In-Reply-To: <20261220200308.2963925-6-jarkko@kernel.org>
References: <20261220200308.2963925-1-jarkko@kernel.org>
 <20261220200308.2963925-6-jarkko@kernel.org>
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
Date: Mon, 21 Dec 2026 20:06:00 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Medium] keys: __key_gc_flush() aborts nested keyring reaping under
  unrelated churn
- [Medium] keys: __key_gc_flush() misses request_key_auth keys and RCU
  payload disposal
- [Medium] keys: flush_workqueue(key_gc_wq) stalls __key_gc_flush()
  behind GC RCU sync
- [Medium] keys: __key_gc_flush() scales O(N_keyrings) RCU waits and
  serializes globally
- [Medium] keys: global key_type atomic RMWs add cacheline contention in
  key_put()
- [Low] keys: key_alloc() rejects non-keyring restrict_link contrary to
  header docs
--

commit c8039cb8d00f3365e37d09558cfdad38bef5847a
Author: Jarkko Sakkinen <jarkko@kernel.org>

KEYS: Add key_gc_flush() for draining RCU callbacks

This patch tracks allocated and pending-GC key counts per key type and
adds key_gc_flush() to synchronously drain RCU callbacks, key_gc_wq, and
unreferenced keys of the requested types.

> diff --git a/include/linux/key-type.h b/include/linux/key-type.h
> index bb97bd3e5af4f..ad49fffb7351b 100644
> --- a/include/linux/key-type.h
> +++ b/include/linux/key-type.h

[ ... ]

> @@ -163,6 +164,11 @@ struct key_type {
>  	/* internal fields */
>  	struct list_head	link;		/* link in types list */
>  	struct lock_class_key	lock_class;	/* key->sem lock class */
> +	struct {
> +		atomic_t	nr_keys;	/* Keys and restrictions */
> +		atomic_t	gc_pending;	/* Unreferenced keys pending GC */
> +		unsigned long	gc_busy;	/* Serialize flushes of this type */
> +	} ____cacheline_aligned_in_smp;
>  } __randomize_layout;

[Severity: Medium]
Does co-locating nr_keys and gc_pending on a single shared cacheline in
struct key_type re-introduce global cacheline bouncing on final key_put()?

Every key_alloc() increments type->nr_keys, every final key_put()
increments key->type->gc_pending, and key_gc_unused_keys() runs two to
three unbatched atomic_dec_return_release() calls per destroyed key on
the same cacheline.  Under concurrent credential teardown (put_cred_rcu())
or keyring churn, CPUs contend on hot types such as key_type_keyring and
key_type_user, partially undoing the contention reduction in commit
"KEYS: key_garbage_collector(): process in chunks".

Using per-CPU counters or batching the decrements per chunk in
key_gc_unused_keys() could avoid bouncing this cacheline across cores.

[ ... ]

> diff --git a/security/keys/gc.c b/security/keys/gc.c
> index 7ac6fc9a7916b..48638a55f8d21 100644
> --- a/security/keys/gc.c
> +++ b/security/keys/gc.c

[ ... ]

> +static int key_gc_reap(struct key_type *type)
> +{
> +	struct key *key, *tmp;
> +	struct rb_node *cursor;
> +	int detached =3D 0;
> +	LIST_HEAD(graveyard);
> +
> +	if (!atomic_read_acquire(&type->gc_pending))
> +		return 0;
> +
> +	wait_on_bit_lock(&type->gc_busy, 0, TASK_UNINTERRUPTIBLE);
> +	mutex_lock(&key_gc_lock);

[ ... ]

> +				if (detached >=3D
> +				    atomic_read_acquire(&type->gc_pending))
> +					break;
> +			}
> +
> +			if (cursor && (!--chunk || spin_is_contended(&key_serial_lock) ||
> +				       need_resched())) {
> +				chunk =3D KEY_GC_CHUNK_SIZE;
> +				spin_unlock(&key_serial_lock);
> +				cond_resched();
> +				spin_lock(&key_serial_lock);
> +			}
> +		}
> +		spin_unlock(&key_serial_lock);
> +	}
> +
> +	mutex_unlock(&key_gc_lock);

[Severity: Medium]
Can key_gc_reap() and the keyring loop in __key_gc_flush() cause O(N)
RCU waits and global serialization under routine keyring churn?

In __key_gc_flush(), the keyring reap loop is bounded by the system-wide
key_type_keyring.nr_keys and never re-checks whether any requested type
still has nr_keys > 0.  On an active host where put_cred_rcu() regularly
drops unrelated session, process, or thread keyrings, each pass can reap
one keyring after a full synchronize_rcu(), repeating up to O(N_keyrings)
grace periods and full key_serial_tree scans.

In addition, every __key_gc_flush() calls key_gc_reap(&key_type_keyring)
first, so concurrent flushes of disjoint key types serialize globally on
key_type_keyring.gc_busy rather than per type as stated in the commit
message.

Inside key_gc_reap(), holding key_gc_lock across the entire tree walk and
cond_resched() yields stalls key_garbage_collector() and other flushers,
and the detached >=3D gc_pending early exit fails to trigger whenever a
concurrent key_put() has incremented gc_pending before clearing
KEY_FLAG_USER_ALIVE or drops a key behind cursor.

[ ... ]

> +void __key_gc_flush(struct key_type * const *types)
> +{
> +	struct key_type * const *p;
> +	int remaining, reaped;
> +
> +	for (p =3D types; *p; p++)
> +		if (atomic_read_acquire(&(*p)->nr_keys))
> +			break;
> +	if (!*p)
> +		return;
> +
> +	rcu_barrier();
> +	flush_workqueue(key_gc_wq);

[Severity: Medium]
Does flush_workqueue(key_gc_wq) defeat dropping key_gc_lock across
synchronize_rcu() in key_garbage_collector()?

Because keyring_index_free() queues index->rcu_work onto key_gc_wq
alongside key_gc_work, flush_workqueue(key_gc_wq) waits for any running
or queued key_garbage_collector() work item to finish, including its
synchronize_rcu().  Using a dedicated workqueue for keyring index
teardown would avoid blocking flushes behind unrelated GC passes.

Separately, the commit message says a destroyed keyring frees its index
from an rcu_work item, but keyring_destroy() calls __keyring_index_free()
synchronously; only keyring_clear() and keyring_revoke() defer index
teardown via queue_rcu_work().

> +	/* Bound nested keyring teardown even if new keyrings keep arriving. */
> +	remaining =3D atomic_read(&key_type_keyring.nr_keys);
> +	while (remaining > 0) {
> +		reaped =3D key_gc_reap(&key_type_keyring);
> +		if (!reaped)
> +			break;
> +		remaining -=3D reaped;
> +	}

[Severity: Medium]
Can unrelated keyring churn cause this loop to stop before reaping
pre-existing nested keyrings?

Suppose N keyrings exist at entry, including an unreferenced outer
keyring KR1 linking an inner keyring KR2 that holds the last reference
to a target key K.  Because key_put() immediately refunds qnkeys and
qnbytes while incrementing key_type_keyring.gc_pending, concurrent tasks
can create and release M >=3D N unrelated keyrings before pass 1 finishes.

Pass 1 then destroys KR1 (dropping KR2's final reference) plus those M
keyrings and returns reaped > N, making remaining <=3D 0 and terminating
the loop without a second pass to reap KR2.  K remains pinned and
__key_gc_flush() returns prematurely, which can leave module references
held and cause delete_module() to fail with -EBUSY.

> +	for (p =3D types; *p; p++)
> +		if (*p !=3D &key_type_keyring)
> +			key_gc_reap(*p);
> +}

[Severity: Medium]
Can target keys from request_key() upcalls remain pinned when
__key_gc_flush() returns?

On a failed upcall, complete_request_key() invalidates the authkey via
key_reject_and_link() -> key_invalidate(), which unlike key_revoke()
leaves struct request_key_auth pinning rka->target_key until the authkey
is destroyed.  Reaping key_type_keyring drops the temporary session
keyring's reference to the authkey, but __key_gc_flush() never reaps
key_type_request_key_auth, and request_key_auth_destroy() further defers
key_put(rka->target_key) via call_rcu(&rka->rcu,
request_key_auth_rcu_disposal) without a follow-up rcu_barrier().

Even on a successful upcall, free_request_key_auth() running during the
initial rcu_barrier() calls put_cred(rka->cred), deferring put_cred_rcu()
across a second RCU grace period.  In either case key_gc_reap(*p) sees
gc_pending =3D=3D 0 and returns while target keys and their module referenc=
es
are still alive.

[ ... ]

> diff --git a/security/keys/key.c b/security/keys/key.c
> index f2e6d62bc8ea0..94cc041f509a2 100644
> --- a/security/keys/key.c
> +++ b/security/keys/key.c
> @@ -235,6 +235,8 @@ struct key *key_alloc(struct key_type *type, const ch=
ar *desc,
>  	key =3D ERR_PTR(-EINVAL);
>  	if (!desc || !*desc)
>  		goto error;
> +	if (restrict_link && type !=3D &key_type_keyring)
> +		goto error;

[Severity: Low]
Should this new -EINVAL check be noted in the commit message and
reflected in include/linux/key.h?  The comment on struct
key::restrict_link still states that restrict_link is ignored for
non-keyring keys, which contradicts rejecting it in exported key_alloc().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220200308.2963=
925-1-jarkko@kernel.org?part=3D5
