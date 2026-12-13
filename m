Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797202875;
	b=cXUrepk7DFJ5yonicUm1HDNDkPwuyPvSIF2fZbT3HVQQxWpbZCGlu3nmvanR/TzIoIYi
	 ZdjXwbbNy2NDE+ww0SA1zKT7dRFWPs5o5eep3Xx1ENW9AHCJYaGbyy9yxh3krbDbMgsgH
	 y/SZVbT3X/WFHE5zIyBhozINitJst3Hvb6/T8wVr0/KNvvJjgOs4Djz+Jo+v7gDjtCd0c
	 as27gcolqrTOYkUPeKP2pDcZ8MrU5+Dm7DhVbY+SGJJJmzsgStouz0exJpVltw4z131Lw
	 3f338yu9zI7vRjLk0w9VVcq//A5L/Hhpn/LKiCV5ZdH42fBw73U9lQUs+6zfe+JX6Wg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797202875;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=T5OTeIOAiKfm8MTIyjMsluJdCiZbeOW+Yeo2D1XkxSw=;
	b=HW21QLiwpxKvb4Nkrd7//oIH6G/DeE8JiGKSdR4iTnhMS+DYJGkRaSsNNb0gSI1VXI4X
	 zaSulAAkPBknmCuyD826zshkgNpv4iDnSoI61jZ9995XF+6AhH8znOELFBKKfBqqnzUUs
	 QcKMaIokr5gi5Wj61wUMM1mqwpr3rTyk6ZesYqHAxjvNlTsSbwIkbt3xsNxw2HJDw/ngP
	 sSv2OxwzekF5S5oxxTfnS51DNob3rRlxVnBxgN7v9p0zeMYwU2n5hwaTuegbOusbT8N++
	 LIYfggrM8JSazHCZL1gx6brekZJUTgqDiVMOlitV8cUcY6+PfSSx+b8/MT5Heq+2Zcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NobCaJq3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21ADB606A31D;
	Sun, 13 Dec 2026 23:01:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NobCaJq3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8B06E1F00936;
	Sun, 13 Dec 2026 23:01:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797202874;
	bh=T5OTeIOAiKfm8MTIyjMsluJdCiZbeOW+Yeo2D1XkxSw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NobCaJq39R6RFFMcrslxPAXH7Xc2xaNj6Mn1BQdxbjtbau6FV1mQ3q5cRI18t/Hmg
	 TPqy1b9OZZBLI9cTOCATtE4c0kfPa2oIiZI5RDYBVTqqrjjVwqEblZrzuL+R/jZHki
	 m7L1LaxO0VfiJxC6lhZ4Rjivs0AdpiesZJTMR583kIANqS4kYmvX6L/ivaaYP3WuHv
	 OQQY59lTwxEB6rMmdNkcowEkzsaET+Lf/sNxtnVxv+dJ6tMgyG47x1muJ9bqd8Tn73
	 LiRh0KAC/P7GxI9O64ortoYKyqdvmdX1IP1pH63bhld5PrgOXLARqN9kUwxIsN5Hog
	 5gLr81DxjTxzg==
Message-ID: <sashiko-outbox-267395@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 02/14] KEYS: key_garbage_collector(): process in
 chunks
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
 de Bruijn" <willemb@google.com>, "Guicai Ma" <maguicai@kylinos.cn>, "Chuck
 Lever" <cel@kernel.org>, "Jeff Layton" <jlayton@kernel.org>
In-Reply-To: <20261212225653.4053928-3-jarkko@kernel.org>
References: <20261212225653.4053928-1-jarkko@kernel.org>
 <20261212225653.4053928-3-jarkko@kernel.org>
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
Date: Sun, 13 Dec 2026 23:01:11 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] keys: cacheline false sharing in key_gc_work during
  key_garbage_collector()
- [Medium] keys: redundant key_gc_flags CAS and per-chunk pool lock
  contention
--

commit 4014d9238e53eff251d156e6130ba029f9816a4f
Author: Jarkko Sakkinen <jarkko@kernel.org>

KEYS: key_garbage_collector(): process in chunks

This commit splits key_garbage_collector() tree scanning and key
destruction into 64-key chunks, storing the scan cursor and pass state in
key_gc_work and requeuing the work item between chunks.

Link: https://git.kernel.org/pub/scm/linux/kernel/git/jarkko/linux-tpmdd-te=
st.git/tree/br2-external/package/keygcbench

> diff --git a/security/keys/gc.c b/security/keys/gc.c
> index a095e5d485296..e38ee48398856 100644
> --- a/security/keys/gc.c
> +++ b/security/keys/gc.c

[ ... ]

> @@ -21,7 +18,21 @@ unsigned key_gc_delay =3D 5 * 60;
>  static void key_garbage_collector(struct work_struct *work);
> =20
>  struct workqueue_struct *key_gc_wq __ro_after_init;
> -DECLARE_WORK(key_gc_work, key_garbage_collector);
> +
> +static struct {
> +	time64_t start;			/* expiry range start */
> +	time64_t end;			/* expiry range end */
> +	struct rb_node *cursor;		/* serial tree position */
> +	u8 state;			/* state flags */
> +	struct work_struct work;	/* work item */
> +} key_gc_work =3D {
> +	.work =3D __WORK_INITIALIZER(key_gc_work.work, key_garbage_collector),
> +};

[Severity: Medium]
Does packing the scan state and work into key_gc_work introduce cacheline
false sharing while key_garbage_collector() holds key_serial_lock?

On 64-bit builds without lockdep, start, end, cursor, state, and work.data
sit in the same 64-byte cacheline.  In key_garbage_collector(), the scan
loop writes gc->cursor =3D rb_next(gc->cursor) on every tree node under
key_serial_lock.

Meanwhile, remote CPUs calling key_put() -> key_schedule_gc_work() ->
queue_work() atomically modify work.data via
test_and_set_bit(WORK_STRUCT_PENDING_BIT, ...).  Bouncing this cacheline
inflates key_serial_lock hold times and increases key_lookup() contention.

Caching the scan state in local variables across the loop or placing work
on its own cacheline would avoid this.

[ ... ]

> @@ -48,6 +60,21 @@ struct key_type key_type_dead =3D {
>  	.name =3D ".dead",
>  };
> =20
> +/*
> + * Schedule a new GC pass or re-schedule an ongoing GC pass.
> + */
> +void key_schedule_gc_work(bool expired)
> +{
> +	unsigned long flags =3D BIT(KEY_GC_REAP_REQUESTED);
> +
> +	if (expired)
> +		flags |=3D BIT(KEY_GC_KEY_EXPIRED);
> +
> +	/* Publish all request flags together, after the caller's updates. */
> +	set_mask_bits(&key_gc_flags, 0, flags);
> +	queue_work(key_gc_wq, &key_gc_work.work);
> +}

[Severity: Medium]
Can key_schedule_gc_work() avoid the global try_cmpxchg() on key_gc_flags
and repeated queue_work() calls when KEY_GC_REAP_REQUESTED is already set?

Every final key_put() now calls set_mask_bits(&key_gc_flags, 0, flags),
which runs a try_cmpxchg() loop even when the requested bits are already
set.

Because key_garbage_collector() requeues itself every 64 keys,
process_one_work() clears WORK_STRUCT_PENDING_BIT once per chunk instead
of once per pass.  Remote key_put() callers can then repeatedly win
test_and_set_bit(WORK_STRUCT_PENDING_BIT) and enter __queue_work().

With IRQs disabled, those callers contend on the GC CPU's per-CPU
worker_pool->lock, which is shared with system_wq.  Skipping the update
and queue_work() when the requested flags are already set would avoid both
sources of contention.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212225653.4053=
928-1-jarkko@kernel.org?part=3D2
