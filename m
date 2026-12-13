Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797202877;
	b=eUjL8vxpNXaPfzJ2yu7uddKF5oLZWIE6VcimfM8P41FuWxSM37SIsWg/Efu9deeSng6P
	 ZqEHESeVYM/imG2RP1++AGVFQOeLrGWejeJ3iiygfbkBL1+VW6HSVivTMaULfvRI7xv3n
	 WqOZbFVvplpRi3Psp59BgyOBJhVI22DbQS9o3auZhbs5k5KKIprpwhTmOez23ix1GQ87s
	 LZPnOdsJdiJCNxsOiToBdvcQC32nfRqpX9EzBkI56skanEDMMoaKNpeII7V8w8MEvR9Xx
	 TcJtuZtVAs8iLwHgERAfmZzbSijVLrjKh3bmSCWv32Mjwv+zh7PNAHlrwhFB76SMxUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797202877;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=+8rieVhvyJMg3k0semKr7vV9cSm2x2LXVWw0IHwMWa8=;
	b=fbpl/5+zDX67X9W89R6H3aUmTXDeQTpp1XBsTVSb4fFuNVcOOvSgvO/zytDJSKfKGq3o
	 q2UAQ8ql69j1nUgUUVa1nu2Rf5s5BxeNLYv21Y32BbfnneDlzARUMz4EhcXWMQQAcPF8S
	 Q4Bc0qnnJaimzGXo254TEiABleZm0UfYG+TgLJ4yN2HjbYaEQlGPKRTHfkERyI0hwqQwm
	 6lBRkRQ/dO5XBa+ftAAM3HZWNkhhGNVqAZGD/BTjEeq6vkI8C/DD8a+b9fFSNpl4Mpui5
	 naw7poDfW7uR+uTt6RlqGWUD5rI668PHF/dhQcaiDkju4olL8s0//ElIqgsQKGvTNbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LyLiOrWj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA7F3606A33B;
	Sun, 13 Dec 2026 23:01:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LyLiOrWj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A96A91F01567;
	Sun, 13 Dec 2026 23:01:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797202877;
	bh=+8rieVhvyJMg3k0semKr7vV9cSm2x2LXVWw0IHwMWa8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LyLiOrWjH1bYtgpsDLBDMbSkGBLznDZg28Zc3fJL9y+903Vesafgmgr6Ynv1wEvkk
	 /Ys8GCm9cxqNlgMlSdYtC8mKOZJrg1FfmDzO2Yd3I2N4sKz02vwEuIloPCsashLPks
	 RGVjI39/eAJTamtQ+Me7kiotS7kA1KNxMyk3PTq25qHWwV5lvq+ZMZ/+EP/A1dHQhi
	 CEKDhsyKoVTA0nRc436xaX/AbDEeXDl37MEf/GMHSXiKJVqWAcswfSVt00qVk0FAv+
	 7VDhcrKOtmq/Iqn1kJ14jl9W0/W0i39auS50UXqeR6gcMs1ajItcaf+Lf6aVmj5ZH0
	 K4fSm0ci2vFPw==
Message-ID: <sashiko-outbox-267397@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 03/14] KEYS: Add key_gc_flush() for draining RCU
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
In-Reply-To: <20261212225653.4053928-4-jarkko@kernel.org>
References: <20261212225653.4053928-1-jarkko@kernel.org>
 <20261212225653.4053928-4-jarkko@kernel.org>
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
Date: Sun, 13 Dec 2026 23:01:15 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] keys: key_gc_flush() fails to flush rcu_work queued by
  keyring_clear()
- [Medium] keys: key_gc_flush() single pass misses cascading and
  keyring-pinned keys
- [Medium] keys: unaligned nr_keys/gc_pending atomics cause false
  sharing in key_type
- [Medium] keys: coarse key_gc_lock/flush_lock and O(N) tree scan in
  key_gc_flush()
- [Low] KEYS: missing NULL check on restrict_link in keyring_restrict()
--

commit 2b13f616273a86b6d8be256149d876015beb84e1
Author: Jarkko Sakkinen <jarkko@kernel.org>

KEYS: Add key_gc_flush() for draining RCU callbacks

This commit adds nr_keys and gc_pending counters to struct key_type and
introduces key_gc_flush() to drain pending RCU callbacks and synchronously
reap unreferenced keys referencing a given key type.

> diff --git a/include/linux/key-type.h b/include/linux/key-type.h
> index bb97bd3e5af4f..ca73de01628f2 100644
> --- a/include/linux/key-type.h
> +++ b/include/linux/key-type.h
> @@ -161,6 +161,8 @@ struct key_type {
>  				     const void *in, const void *in2);
> =20
>  	/* internal fields */
> +	atomic_t		nr_keys;	/* Number of allocated keys */
> +	atomic_t		gc_pending;	/* Unreferenced keys pending GC */
>  	struct list_head	link;		/* link in types list */
>  	struct lock_class_key	lock_class;	/* key->sem lock class */
>  } __randomize_layout;

[Severity: Medium]
Does placing nr_keys and gc_pending directly in struct key_type introduce
cacheline false sharing with read-mostly fields?

Previously struct key_type was read-mostly after registration.  These two
atomics now share a 64-byte cacheline with link, lock_class, and the asym_*
callbacks (or arbitrary hot fields under CONFIG_RANDSTRUCT).

Every key_alloc(), final key_put(), and key_gc_unused_keys() across all CPUs
and UIDs now dirties that global cacheline, invalidating ktype->link for
concurrent key_type_lookup() callers.  Isolating these counters on their own
cacheline (or using per-CPU counters) would avoid bouncing the read-mostly
fields.

[ ... ]

> diff --git a/security/keys/gc.c b/security/keys/gc.c
> index e38ee48398856..a0999bd4066a0 100644
> --- a/security/keys/gc.c
> +++ b/security/keys/gc.c

[ ... ]

> +void key_gc_flush(struct key_type *type)
> +{
> +	struct key *key, *tmp;
> +	struct rb_node *cursor;
> +	int detached =3D 0;
> +	LIST_HEAD(graveyard);
> +
> +	if (!atomic_read_acquire(&type->nr_keys))
> +		return;
> +
> +	rcu_barrier();
> +	if (!atomic_read_acquire(&type->gc_pending))
> +		return;

[Severity: High]
Does rcu_barrier() wait for keyring_clear() to drop its key references?

Contrary to the commit message, keyring_clear() and keyring_revoke() do not
release links directly in a call_rcu() callback.  keyring_index_free() queu=
es
index->rcu_work on system_dfl_wq via queue_rcu_work(), so rcu_barrier() only
waits until rcu_work_rcufn() enqueues the work item, not until
keyring_index_free_work() executes key_put():

CPU0                                kworker (system_dfl_wq)
keyring_clear()
  keyring_index_free()
    queue_rcu_work(...)
key_gc_flush(type)
  rcu_barrier()
    [rcu_work_rcufn() queues work]
  atomic_read_acquire(&type->gc_pending)
    <-- still 0, returns early
                                    keyring_index_free_work()
                                      __keyring_index_free()
                                        key_put()

As a result, key_gc_flush() can return early without reaping the cleared
keys, leaving their key type pinned when a caller proceeds to module unload.
Flushing the workqueue carrying index->rcu_work after rcu_barrier() would
wait for those key_put() calls before checking gc_pending.

> +	mutex_lock(&key_gc_flush_lock);
> +	if (!atomic_read_acquire(&type->gc_pending))
> +		goto out_unlock;
> +
> +	mutex_lock(&key_gc_lock);

[ ... ]

> +	if (detached < atomic_read_acquire(&type->gc_pending)) {
> +		spin_lock(&key_serial_lock);
> +		cursor =3D rb_first(&key_serial_tree);
> +		while (cursor) {

[Severity: Medium]
Do key_gc_lock, key_gc_flush_lock, and the unchunked key_serial_tree walk
cause key_gc_flush() to stall behind unrelated keys?

key_garbage_collector() holds key_gc_lock across synchronize_rcu(),
keyring_gc(), and key_gc_unused_keys(), so key_gc_flush() blocks behind
unrelated background GC work and RCU grace periods.

Conversely, key_gc_flush() holds key_gc_lock across an O(N) walk of the
entire global key_serial_tree, blocking background GC and contending on
key_serial_lock with key_lookup() and key_alloc_serial().

Holding key_gc_flush_lock across synchronize_rcu() and key_gc_unused_keys()
also serializes flushes of unrelated key types behind each other's RCU grace
periods.

[ ... ]

> +	if (!list_empty(&graveyard)) {
> +		synchronize_rcu();
> +		while (!list_empty(&graveyard)) {
> +			key_gc_unused_keys(&graveyard);
> +			cond_resched();
> +		}
> +	}
> +
> +out_unlock:
> +	mutex_unlock(&key_gc_flush_lock);
> +}

[Severity: Medium]
Can a single pass miss keys of type that are pinned by unreferenced keyring=
s?

When key_gc_unused_keys() destroys a detached restricted keyring (such as an
asymmetric key_or_keyring restriction where both keyres->keytype and
keyres->key reference key_type_asymmetric), keyring_destroy() calls key_put=
()
on keyres->key and on every key linked in keyring->index.  Those target keys
only increment type->gc_pending after the scan has finished, so
key_gc_flush() returns with them unreaped.

Likewise, if an unreferenced unrestricted keyring holds the final links to
keys of type, only key_type_keyring.gc_pending is incremented while
type->gc_pending stays zero, causing key_gc_flush(type) to return early
without reaping either the keyring or its contained keys.

[ ... ]

> diff --git a/security/keys/keyring.c b/security/keys/keyring.c
> index f9ea74b7a4c9a..851fedb047a5f 100644
> --- a/security/keys/keyring.c
> +++ b/security/keys/keyring.c

[ ... ]

> @@ -939,6 +942,8 @@ int keyring_restrict(key_ref_t keyring_ref, const cha=
r *type,
>  	} else if (keyring_detect_restriction_cycle(keyring, restrict_link)) {
>  		ret =3D -EDEADLK;
>  	} else {
> +		if (restrict_link->keytype)
> +			atomic_inc(&restrict_link->keytype->nr_keys);
>  		keyring->restrict_link =3D restrict_link;
>  		notify_key(keyring, NOTIFY_KEY_SETATTR, 0);
>  	}

[Severity: Low]
Can restrict_link be NULL here?

struct key_type::lookup_restriction() documents NULL as a valid non-error
return value, and keyring_restrict() only checks IS_ERR(restrict_link) befo=
re
reaching this branch.  Dereferencing restrict_link->keytype without checking
restrict_link first would cause a NULL pointer dereference if any key type
uses that documented return value (no current in-tree implementation does, =
as
asymmetric_lookup_restriction() is the only one).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212225653.4053=
928-1-jarkko@kernel.org?part=3D3
