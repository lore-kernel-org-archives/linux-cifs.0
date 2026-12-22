Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797898106;
	b=hStBbp+0+o2DmTETrIQ+R+RMNUU26mEd3z2uqgJ0Z7atE/krRnMFEKm6R4YFxJMIgd4U
	 G+BaUEyAoKV9KoTeotWoIko40ky5pCd9neuqbT73OM8zFpTfH8QlTkjwiT+L4OfA47xfD
	 PK0xtiESppixdbTrDKrFk5ELcv7p45XIhzsAj66Vsk/Y3VL2/m438uNbjcvsYEkvI818U
	 TKIP+zVN+qDe5HexdEbCG8yuYGOGf0GsuTIKN9vWdWyI9oGo8LlPtEGieIob64dAtHPRf
	 0bBgRV2rSJgtYZz1imvHU398l6SfgaJ43Y2Tpt4SOJlgUFDZR69LNOlNePw3Trk6YTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797898106;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=r+SfCJHGX037iAHxcbXZ8Dlft7yV+PryZ7+PA7jQDik=;
	b=MPBDHWEPlEfeKx96HZO6bHFc9/QO4jYTBPCD+m2qkFfmfl7uR5wsUPDfXD4aPRTB9W1/
	 x72cCF5X1rPwm6sgGlZyParhJtNUtR1vW9KH8k2WXknbXLImH1SFf3PcTNcOivPGej9uy
	 dBM4PL/IhlqDavZgtC90dEuVVFLpupP+mUEUE0iYTXpXW0lpLvKRrRuWDZ5VvOZ0LHV2P
	 pQhdc2gxDM7XZ3uYvi1Zoe2G8PQhpr8mVxBVNUVigp2KfrTVmIpfiQ+bHzd3yuRedTsDk
	 dnUo+rpvCxz91pwF8PLllc5LFnRV/gm8fD2FrB3oWfXsx8FufU+XKdD0IefZlq3G+nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="OVMsh+q/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35056606A31A;
	Tue, 22 Dec 2026 00:08:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OVMsh+q/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5D85B1F000D9;
	Tue, 22 Dec 2026 00:08:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797898106;
	bh=r+SfCJHGX037iAHxcbXZ8Dlft7yV+PryZ7+PA7jQDik=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OVMsh+q/nI6hvD4vOH8A/yp00JThLbwgIG5avNrEZrfQAWhLEOTY8cWjv+xcPGBNQ
	 /afGuWDQD/1e2JdX9aajKt5BZcc9SxZAP/rndQXdZCegbgSPdadd2MGLyx/jXtWTPC
	 86JBTyorjJ/ED41RPOPiKFvnTi6nJue9IJEvRs2mTyFxop0Wnz5I7v7JP+JRg5MnyZ
	 kAs45M7MXCY1eNet5wz3jyzP2xNdxt53+s0ownMWcANTPfztV11v99PEufeD+NwmIk
	 recD4z1xIurmtkuIbieKWRZjMp18OPkthxPyOt8nigDciiA4wjWIdhYPA5eUuZxAEF
	 S+ZjD6FHjPKVQ==
Message-ID: <sashiko-outbox-283516@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 05/15] KEYS: Add key_gc_flush() for draining RCU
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
In-Reply-To: <20261221000657.335245-6-jarkko@kernel.org>
References: <20261221000657.335245-1-jarkko@kernel.org>
 <20261221000657.335245-6-jarkko@kernel.org>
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
Date: Tue, 22 Dec 2026 00:08:24 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] KEYS: __key_gc_flush() fails to reap authkey after failed
  request-key upcall
- [Medium] keys: __key_gc_flush() amplifies barriers and scans when live
  keys exist
- [Medium] keys: global key_type atomic RMWs add cacheline contention in
  key_put()
- [Low] keys: key_gc_reap() scans key_serial_tree before
  key_gc_graveyard
--

commit 001ada98d4e47160bffed2e9b976e89352afe90b
Author: Jarkko Sakkinen <jarkko@kernel.org>

KEYS: Add key_gc_flush() for draining RCU callbacks

This commit adds key_gc_flush() and per-key_type counters to drain deferred
keyring index teardown and synchronously reap unused keys of requested
types, using a dedicated keyring_index workqueue.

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
Does co-locating nr_keys, gc_pending, and gc_busy on one shared cacheline
reintroduce cross-CPU contention in key_alloc() and final key_put()?

Commit "KEYS: key_garbage_collector(): process in chunks" added a lockless
READ_ONCE(key_gc_work.flags) fast path in key_schedule_gc_work() so final
key_put() avoids dirtying a global cacheline once GC is already pending.

With this change, every key_alloc() increments type->nr_keys and every
final key_put() (for example from put_cred_rcu() during task teardown)
increments key->type->gc_pending on the same shared cacheline for all key
types, including hot built-in types like key_type_keyring.

This forces cacheline bouncing across CPUs between key_alloc(), final
key_put(), and key_gc_unused_keys(), undermining the contention reduction
from that earlier commit.

[ ... ]

> diff --git a/security/keys/gc.c b/security/keys/gc.c
> index 559ec8749b8ed..cf7037d2ddcf1 100644
> --- a/security/keys/gc.c
> +++ b/security/keys/gc.c
[ ... ]
> +static void key_gc_reap(struct key_type *type)
> +{
[ ... ]
> +	cursor =3D rb_first(&key_serial_tree);
> +	while (cursor) {
> +		key =3D rb_entry(cursor, struct key, serial_node);
> +		cursor =3D rb_next(cursor);
> +
> +		if (key->type =3D=3D type &&
> +		    !test_bit_acquire(KEY_FLAG_USER_ALIVE, &key->flags)) {
> +			if (key_gc_work.cursor =3D=3D &key->serial_node)
> +				key_gc_work.cursor =3D cursor;
> +			rb_erase(&key->serial_node, &key_serial_tree);
> +			list_add_tail(&key->graveyard_link, &graveyard);
> +			detached++;
> +			if (detached =3D=3D atomic_read_acquire(&type->gc_pending))
> +				break;
> +		}
[ ... ]
> +	}
> +	spin_unlock(&key_serial_lock);
> +
> +	/* The worker may have detached keys while we dropped the locks. */
> +	if (detached < atomic_read_acquire(&type->gc_pending)) {
> +		list_for_each_entry_safe(key, tmp, &key_gc_graveyard, graveyard_link) {
> +			if (key->type =3D=3D type)
> +				list_move_tail(&key->graveyard_link, &graveyard);
> +		}
> +	}
> +	mutex_unlock(&key_gc_lock);
> +
> +	if (!list_empty(&graveyard)) {
> +		synchronize_rcu();

[Severity: Low]
Can checking key_gc_graveyard only after scanning key_serial_tree defeat
the early exit here?

Because key_put() schedules key_garbage_collector() immediately and
__key_gc_flush() sleeps in rcu_barrier() and flush_workqueue() first, the
worker often moves pending keys of type into key_gc_graveyard before
key_gc_reap() runs.

Those keys still count toward type->gc_pending until key_gc_unused_keys()
destroys them, so detached can never reach type->gc_pending during the tree
walk, forcing a full scan of key_serial_tree even when no keys of type
remain in it.

Moving keys from key_gc_graveyard into the local graveyard also runs a
redundant synchronize_rcu() if the worker had already entered
KEY_GC_DESTROYING.  Draining matching entries from key_gc_graveyard before
scanning key_serial_tree would preserve the early exit.

[ ... ]

> +static void key_gc_reap_keys(struct key_type * const *types)
> +{
> +	struct key_type * const *p;
> +	unsigned int depth;
> +
> +	/* Try the requested types first. Most cache clears need no more.
> +	 * Then allow one pass per searchable keyring level, plus the root.
> +	 */
> +	for (depth =3D 0; ; depth++) {
> +		bool pending =3D atomic_read_acquire(&key_type_keyring.gc_pending);
> +
> +		for (p =3D types; *p; p++)
> +			key_gc_reap(*p);
> +		if (!pending || depth > KEYRING_SEARCH_MAX_DEPTH ||
> +		    !key_gc_needed(types))
> +			break;
> +		key_gc_reap(&key_type_keyring);
> +	}
> +}

[Severity: Medium]
Can live keys of a requested type cause __key_gc_flush() to run excessive
global rcu_barrier() calls and full-tree scans?

key_gc_needed() checks nr_keys, which stays non-zero whenever any live key
or keyring restriction exists for a flushed type (as expected when another
mount, session, or task still holds one).  In that case, key_gc_reap_keys()
reaps unrelated pending keyrings up to KEYRING_SEARCH_MAX_DEPTH + 1 times.

__key_gc_flush() then falls through to two more unconditional rcu_barrier()
calls and a second key_gc_reap_keys() pass even when
key_type_request_key_auth has nothing pending, adding up to three global
rcu_barrier() calls and 14 keyring scans with synchronize_rcu() waits.

Multi-type callers also invoke key_gc_reap() sequentially per type, doing
separate key_serial_tree scans and synchronize_rcu() grace periods instead
of batching all requested types into one pass.

> +void __key_gc_flush(struct key_type * const *types)
> +{
> +	if (!key_gc_needed(types))
> +		return;
> +
> +	rcu_barrier();
> +	flush_workqueue(keyring_index_wq);
> +	key_gc_reap_keys(types);
> +	if (!key_gc_needed(types))
> +		return;
> +
> +	/* A failed upcall leaves the auth key in its session keyring.
> +	 * Its RCU callback drops the target and may queue put_cred_rcu(),
> +	 * which can in turn release the requester's keyrings.
> +	 */
> +	key_gc_reap(&key_type_request_key_auth);
> +	rcu_barrier();
> +	rcu_barrier();
> +	key_gc_reap_keys(types);
> +}

[Severity: Medium]
Can __key_gc_flush() return without reaping the request_key_auth key or
its target key after a failed /sbin/request-key upcall?

When the usermodehelper exits, release_task() -> put_task_struct_rcu_user()
defers exit_creds() to delayed_put_task_struct().  Because
prepare_kernel_cred() sets cred->non_rcu to 0, exit_creds() queues a second
RCU callback (put_cred_rcu()) before dropping the _req.<serial> keyring.

On a failed upcall, key_reject_and_link() invalidates authkey without
revoking it, so authkey keeps rka->target_key pinned until authkey is
destroyed.

The first rcu_barrier() only drains delayed_put_task_struct(), so
_req.<serial> and authkey are still live at key_gc_reap().  The next
rcu_barrier() drops _req.<serial>, and the final key_gc_reap_keys() puts
authkey, returning with authkey and its target key still uncollected.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221000657.3352=
45-1-jarkko@kernel.org?part=3D5
