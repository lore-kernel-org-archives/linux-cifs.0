Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797898104;
	b=vptwKDgNL5RDd+ldwm5/9iy9AM1k+AOssl2PS2/1vCI1tkk1fPSfTFDcptNpeO+QLnpr
	 7M9ZdHF/IkrZkcm0AEd0wh6GFHyeUBgVg5l80Ystj+V9EgEGzeYOgFawtiIv+E89O3I8r
	 p0NKYEeSIhisS4ly7ElvDfyq08zzi55bC55vW20HBJDPu5y4cBx5ualfcfJdRVnzMnE96
	 D+3fcf7P0TnZMm5UuZeutBlQsTL0rI+8OlcnmA4oHl9CxOXDUSQYN/iCezUfF+R5GWpnZ
	 3m9BqhCyBHktJiJBWnsRESVVR7SC/y+l88zvx5UVILLSiygllt4uTwEXO+nA/l3gZrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797898104;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=V0/lSD6B7M/IP39a10uBQvafblBUKCEkE0f+cEhZJ84=;
	b=detkesZymSM3iVPoogr2/6oe11KuSHohIgiZN7NrwU/aNAtZYCksuMS0oEerpBPrWWCy
	 XE/dqQKKCzNi9BaFod6Q7zFiQkxMzinWyYmbaghFb6thJtiy5vOtI7ESWJB7kcWbcu+db
	 IdWsRWVUNQ2IkO+xLmThIW9YiKO2jdD3OtNbnABs+GVEYrONAcFWpxxkxXgOUqYvU9p4D
	 FEbiSXPHCT/A56X5Abj/Pewkz600/vka4bRbMNcu1xYBufITRe7FGWXhqumv5WISKL6na
	 7vr8DlpAqC1HyKa2iaKKVlSBFFzYchltPmmvawob4yqal1WxM5zxt26bTvudVN+gI1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YS0OhBYV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DA5F606A31A;
	Tue, 22 Dec 2026 00:08:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YS0OhBYV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 319461F000D9;
	Tue, 22 Dec 2026 00:08:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797898103;
	bh=V0/lSD6B7M/IP39a10uBQvafblBUKCEkE0f+cEhZJ84=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YS0OhBYV7HOrf+1ALdQEXwG80XFQSt0xgXLx/nEaGYJ2jI9sD/krCq9299gTleCnL
	 1/Htfe0Zx5ZbBHh877Px6MsdTFiyuMHYCHpL0ph/d2uy//aNWWBKvzFjvwqjwlWyhr
	 kxhutADh0/W5gbKkx+57KAvdzS3MMmQhMN7zf1G19hWs9lGNoYFM1Ywgi+sbzfNQCr
	 WWoq2yAE6oLFmwzrv1LuksdiHWU6KCWA1WO160j7u+trmO5TZth54hxmzCoEfKuSN1
	 3WvGcNy06b0AhI/xrzBsAe3ZAgHWrhoLePUZdM64K+E2Ovd+cwjDRAhxNhYJx3s2Dv
	 WfdHXMc1iIwtQ==
Message-ID: <sashiko-outbox-283514@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 03/15] KEYS: Move key garbage collection to a
 dedicated workqueue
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
In-Reply-To: <20261221000657.335245-4-jarkko@kernel.org>
References: <20261221000657.335245-1-jarkko@kernel.org>
 <20261221000657.335245-4-jarkko@kernel.org>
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
Date: Tue, 22 Dec 2026 00:08:17 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] KEYS: key_init() WQ_PERCPU key_gc_wq shares system_percpu_wq
  worker pools
--

commit 9253424c04ace8e561657d6992ccfd734927d238
Author: Jarkko Sakkinen <jarkko@kernel.org>

KEYS: Move key garbage collection to a dedicated workqueue

This commit allocates a dedicated key_gc workqueue in key_init() with
WQ_PERCPU and queues key_gc_work on it instead of using schedule_work().

> diff --git a/security/keys/key.c b/security/keys/key.c
> index c08082443418e..21a9d67f7f57d 100644
> --- a/security/keys/key.c
> +++ b/security/keys/key.c

[ ... ]

> @@ -1366,6 +1366,10 @@ void __init key_init(void)
>  	key_jar =3D kmem_cache_create("key_jar", sizeof(struct key),
>  			0, SLAB_HWCACHE_ALIGN | SLAB_PANIC | SLAB_NO_MERGE, NULL);
> =20
> +	key_gc_wq =3D alloc_workqueue("key_gc", WQ_PERCPU, 0);
> +	if (!key_gc_wq)
> +		panic("Cannot create key_gc workqueue\n");

[Severity: Medium]
Does allocating key_gc_wq with WQ_PERCPU and max_active 0 actually separate
execution from system_percpu_wq?

workqueue_init_early() creates system_percpu_wq with the same WQ_PERCPU flag
and max_active 0.  In alloc_pwq() -> get_percpu_pool(), any WQ_PERCPU
workqueue without WQ_HIGHPRI or WQ_BH maps to the same per-CPU normal
worker_pool, so key_gc_work still shares workers and pool locks with it.

key_gc_wq only hosts the single static key_gc_work item and has no
flush_workqueue() or drain_workqueue() callers in this patch or the rest of
the series, so the separate flush domain is unused.

Allocating this workqueue permanently reserves a struct pool_workqueue per
possible CPU and per-node flush structures at boot with no execution or flu=
sh
benefit.

If key_garbage_collector() needs to be decoupled from per-CPU system worker=
s,
using system_dfl_wq or system_dfl_long_wq (or an unbound workqueue if a flu=
sh
or reclaim domain is needed) avoids per-CPU pool_workqueue duplication.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221000657.3352=
45-1-jarkko@kernel.org?part=3D3
