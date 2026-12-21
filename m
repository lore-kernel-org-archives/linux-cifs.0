Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797883561;
	b=xL2PQ4W3w2hFmWQN8ggHj3v+ii37z957FRZr2LeUOtYmvvo6BZU0QHaAQre+6iSjiL+y
	 +ZMe+85s4WdFEFGaJZEaLzyivht4rpapep3J639azVquzlOSQnH7Wz8/ola4DCWcHsvLb
	 hDwBr+427pvqghmfJutYX/XRRu7wsQ5H0zeWcrT3BY39OnePNk1tbqNY+e7RZX/l3eLN9
	 IAwSG4OYJisURSZknrWGPeLele1mJ/nXnwqvTQm0TqOReQafTKBLWMHyqyw5FUFDdpOVY
	 p0hSAjlaJTWyz66WgLK+I+lpA5zlgIjbYRGE4Z5m0XHvwieRzQoW72Gd+/jaGu73w/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797883561;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=sGp/EQ/p1fFCNlDwIXsRT4VgpEadgFYYlwukOZPLxxo=;
	b=OslavZR6WkwZ/YDvD0+3gRncREKbwN02O7J1Oa5gtiqD1Lv2SrvuV9LM35IYqVaOZezk
	 BydKOIELC8XlfhWWvlIuyWeBOY4L5fpJzraf2X2Xhwv5jIRpeptYX8X4n2xrxvUUJgX7y
	 AvHiH7rw36bebio5FmpaQbwXO77Xlm0A6NWWgFc4S3iAGhlgAMvQ1BXIOZBLqFya53HgB
	 Twavt8GNmyjoBV6aRMFFmhreSMi8Z9ppipLaoVcHdhIZWgdqOECG20HlJlS6+SjEfRZzj
	 IAghjNuItgtHVJ0NUBGgwd7aeCPbdix6jmZhkWGeM4MefZZFRTs3qj4khwt5C5b0Q0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FvTHLIs5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F68B606A31A;
	Mon, 21 Dec 2026 20:06:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FvTHLIs5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ADC561F000D9;
	Mon, 21 Dec 2026 20:05:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797883560;
	bh=sGp/EQ/p1fFCNlDwIXsRT4VgpEadgFYYlwukOZPLxxo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FvTHLIs5nzJEm3/wtkH4PUTZdcP6p1Uu1FCF9NG5qCBbCXuJ/0M+EbC2IZ3yVsUDf
	 aNAssR4it9A8KlkNyqiZvhJlTl0vmNmp5aHv+GzaMHhbwpH00ec1pBRV6AREiwrvkA
	 EDvyA+C+3z6zQ1AxxJFlbxROUS5YAIwIxeK1/CL4DwTOnOHniDnu73q28Lil8X49fE
	 vRz4+l/sFtxZQUAVTdAvK8zwpWfwDQQGwmPFfJt5Y8AQAkzMmHaueqkm63ISXrl/Xh
	 P6kdqjJX6eLaZLi2TiJ744FFpqh+Dv95n8gUnqtZRn0mbz7rpL4JZpgpRo9Uvm71NN
	 mZM1adrX+b82Q==
Message-ID: <sashiko-outbox-283162@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 04/15] KEYS: key_garbage_collector(): process in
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
 Corbet" <corbet@lwn.net>, "Keith Busch" <kbusch@kernel.org>, "Marc Dionne" <marc.dionne@auristor.com>, "Mimi
 Zohar" <zohar@linux.ibm.com>, "Namjae Jeon" <linkinjeon@kernel.org>, "Paolo
 Abeni" <pabeni@redhat.com>, "Paul Moore" <paul@paul-moore.com>, "Paulo
 Alcantara" <pc@manguebit.org>, "Randy Dunlap" <rdunlap@infradead.org>, "Ronnie
 Sahlberg" <ronniesahlberg@gmail.com>, "Sagi Grimberg" <sagi@grimberg.me>, "Serge
 E. Hallyn" <serge@hallyn.com>, "Shuah Khan" <skhan@linuxfoundation.org>, "Shyam
 Prasad N" <sprasad@microsoft.com>, "Simon Horman" <horms@kernel.org>, "Sumit
 Garg" <sumit.garg@kernel.org>, "Sven Schnelle" <svens@linux.ibm.com>, "Tom
 Talpey" <tom@talpey.com>, "Trond Myklebust" <trondmy@kernel.org>, "Vasily
 Gorbik" <gor@linux.ibm.com>, "Willem de Bruijn" <willemb@google.com>, "Guicai
 Ma" <maguicai@kylinos.cn>, "Chuck Lever" <cel@kernel.org>, "Jeff Layton" <jlayton@kernel.org>
In-Reply-To: <20261220200308.2963925-5-jarkko@kernel.org>
References: <20261220200308.2963925-1-jarkko@kernel.org>
 <20261220200308.2963925-5-jarkko@kernel.org>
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
Date: Mon, 21 Dec 2026 20:05:58 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] keys: unaligned key_gc_flags shares cacheline with
  key_serial_lock
- [Low] keys: undisclosed expiry timer and immediate GC behavioral
  changes
--

commit 48f388c5186e74ece2ffb9f31d00ee5dbdb0fe9f
Author: Jarkko Sakkinen <jarkko@kernel.org>

> KEYS: key_garbage_collector(): process in chunks
>
> key_garbage_collector() scans the entire serial tree and destroys all
> unused keys in one work item. As the tree grows, a single invocation
> can occupy a worker for seconds and trigger workqueue lockup warnings.
>
> Limit each scan and destruction batch to 64 keys. Save the cursor and
> the collection state in key_gc_work and requeue the work to continue.
> Resume destruction without waiting for another RCU grace period, and
> remember requests for a new pass that arrive during collection.
>
> Skip the flag update and queue_work() when a pass has already been
> requested, so that final key_put() calls do not contend on key_gc_flags
> and the worker pool lock each time collection is requeued. Place the
> work item on its own cacheline, away from the scan state.
>
> A previous sweep of chunk sizes from 1 to 1024, with three runs per
> size, found that processing one key at a time reduced variance by 97%
> relative to 64 keys but increased total task time by 133%.
>
> keygcbench reports the following GC work item times in ms (variance
> in ms^2):
>
>                   min       avg       max        variance
> Before
>   unused      111.998   372.831   811.786       97481.035
>   expired       0.001  1374.340  2450.068     1045055.435
>   combined      0.001   873.585  2450.068      822023.313
> After
>   unused        0.007     0.023     6.187           0.019
>   expired       0.002     0.289   700.700          83.489
>   combined      0.002     0.101   700.700          24.504
>
> Link: https://git.kernel.org/pub/scm/linux/kernel/git/jarkko/linux-tpmdd-=
test.git/tree/br2-external/package/keygcbench
> Reviewed-by: Guicai Ma <maguicai@kylinos.cn>
> Tested-by: Guicai Ma <maguicai@kylinos.cn>
> Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>

[Severity: Low]
Should the commit message document the expiry timer and immediate GC
behavioral changes in this patch?

In key_garbage_collector(), storing the delay-adjusted expiry in gc->end
and passing it to key_schedule_gc() fixes commit 39299bdd2546 ("keys,
dns: Allow key types (eg. DNS) to be reclaimed immediately on expiry"),
which delayed KEY_TYPE_INSTANT_REAP keys by key_gc_delay.

That fix could be split into its own patch with a Fixes: tag, or at
least noted here.  Separately, key_schedule_gc()'s immediate branch now
calls key_schedule_gc_work(true), setting KEY_GC_KEY_EXPIRED to reap
keyring links rather than only queueing key_gc_work.

> diff --git a/security/keys/gc.c b/security/keys/gc.c
> index a095e5d485296..7ac6fc9a7916b 100644
> --- a/security/keys/gc.c
> +++ b/security/keys/gc.c

[ ... ]

> @@ -36,6 +47,7 @@ static unsigned long key_gc_flags;
>  #define KEY_GC_KEY_EXPIRED	0	/* A key expired and needs unlinking */
>  #define KEY_GC_REAP_KEYTYPE	1	/* A keytype is being unregistered */
>  #define KEY_GC_REAPING_KEYTYPE	2	/* Cleared when keytype reaped */
> +#define KEY_GC_REAP_REQUESTED	3	/* Another complete pass was requested */
>
>  DEFINE_SRCU(key_type_srcu);
>
> @@ -48,6 +60,23 @@ struct key_type key_type_dead =3D {
>  	.name =3D ".dead",
>  };
>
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
> +	smp_mb(); /* Publish the final put before testing for a pending pass. */
> +	if ((READ_ONCE(key_gc_flags) & flags) =3D=3D flags)
> +		return;
> +	if (!(set_mask_bits(&key_gc_flags, 0, flags) & BIT(KEY_GC_REAP_REQUESTE=
D)))
> +		queue_work(key_gc_wq, &key_gc_work.work);
> +}

[Severity: Medium]
Can key_gc_flags share a cacheline with key_serial_lock?

Final key_put() now checks READ_ONCE(key_gc_flags) here to avoid
contention, and key_gc_work.work is isolated with
____cacheline_aligned_in_smp, but key_gc_flags is left unaligned in
gc.o's .bss.

All other globals in security/keys/gc.c are non-zero initialized, so
gc.o's .bss holds only key_gc_dead_keytype and key_gc_flags.  Since
security/keys/Makefile links gc.o right before key.o, key_gc_flags lands
just ahead of key_serial_lock and key_user_lock in standard SMP builds.

Under concurrent key churn and GC, writes to key_serial_lock and
key_user_lock will bounce the cacheline against READ_ONCE(key_gc_flags)
on final key_put() and set_mask_bits(&key_gc_flags, ...).  Giving
key_gc_flags its own aligned and padded cacheline would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220200308.2963=
925-1-jarkko@kernel.org?part=3D4
