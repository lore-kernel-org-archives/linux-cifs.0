Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797202890;
	b=zH1rMep36vD8hs9k4u9ObWM96IezfDlgxiscIltn7Qu2vK/a1j/szh/iHPb3hCRRbzL0
	 jRnR6OoLGyeOB+0FGhEeVZ+i+WrfRllaolWB/82SoR5pJTVoYOpG9cyomoudh46C2JMQv
	 XOK66LwzBHCev5IKXAoHqPpVaboC2iT3aKnUz07l8ifoZ601qTg1AQaQGwO0WmIfdnue1
	 rY92i64Ni3X7tF7lmBwWQP8/n/6SKzCp00EFuEJYNRooWu40r+5NPy0ARlD+oRGuvLkd3
	 n01azbqbiCYJxAzHxjhpbaxoI2CBvvWB+eARNXWzbe2X3poads1ktLB6S6uizyaucLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797202890;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=RO9sighrOgSX2B8sje8GP07N71RzygBs0MplekC/1Gc=;
	b=kiS3QdhbkPib3ckiqScPpgc4fbJvWpnN/ib+xtBZURTeyOfaVb0XoQGML7+7iWf9PkSc
	 1RVEdAhY7vsTec5KmvfoztQpS3f0RduUqq5mCeOB/yrb0TEexMKNL4eMbAik0wwJiXjgt
	 NWnZkZpiaW0cNhDGYbGkddD2moIaPASoyVGhyjZR0VN8t36B9dTEniwXlsAnCOVRAH0KV
	 n1DVzG2W35e6BVUT7h2H8oAU7wSIR6qcpq6/d7qHwe6SmvRjp/hgo28UAqEAHQGX4EVGE
	 1xu38iiTcNejeuoVOhTGSSkyknJClya1QWLiNXaEAt81oVMNlZ5BHmWaWkTU2wQ1dlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B8M5ILld;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E39A606A31D;
	Sun, 13 Dec 2026 23:01:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B8M5ILld
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F38AA1F01565;
	Sun, 13 Dec 2026 23:01:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797202889;
	bh=RO9sighrOgSX2B8sje8GP07N71RzygBs0MplekC/1Gc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=B8M5ILld1WdcsFPQgGwEGePipqRwe/y+cqYk3k4kfGFcAJLH6INX9za1+lbYW5Unx
	 0hFyl1nm39qRUK7lynbvmaH4mNeRyxUXjJ0DxA2bgvkOUbSsgXTzDG7ux0XQdMlQUc
	 Fx/kX1oPi87zSoTsaAlGpiCo8duztSF5EAwDpFR34L2XCxiybKtS8GJSiXqlaOjwab
	 sxOhZfC1ZoNZCI3dmCByghYgQSuiQxneTbO787xM4dNv2vvz/lBxRbfURh/Kzfh3HL
	 xB+Ix3ffsVT91dh/NPiZUSjLyd1IAOMpb4QEChbHztjwtRQRSWRHjbJPaDJxU8kqU9
	 FYBMmI1fAliJg==
Message-ID: <sashiko-outbox-267404@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 10/14] nvme-keyring: Move the PSK key type into a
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
In-Reply-To: <20261212225653.4053928-11-jarkko@kernel.org>
References: <20261212225653.4053928-1-jarkko@kernel.org>
 <20261212225653.4053928-11-jarkko@kernel.org>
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
Date: Sun, 13 Dec 2026 23:01:27 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] nvme-keyring: nvme_keyring_exit() races with deferred
  keyring_index_free_work()
- [Low] nvme-keyring: dead if (ret) guard skips key_gc_flush() in
  nvme_keyring_exit()
- [Low] nvme-keyring: unused keyctl.h and user-type.h includes in
  keyring.c
--

commit 9ce57d329cdc6fd8e416e9d132260b2fbe8935ae
Author: Jarkko Sakkinen <jarkko@kernel.org>

nvme-keyring: Move the PSK key type into a separate module

This commit splits nvme_tls_psk_key_type out of nvme-keyring.ko into a
separate nvme-psk-key.ko module and clears and flushes the .nvme keyring
on nvme-keyring module exit.

> diff --git a/drivers/nvme/common/keyring.c b/drivers/nvme/common/keyring.c
> index 87cb51e1f5a7f..62f9a1be11de6 100644
> --- a/drivers/nvme/common/keyring.c
> +++ b/drivers/nvme/common/keyring.c
> @@ -4,8 +4,8 @@
>   */
> =20
>  #include <linux/module.h>
> -#include <linux/seq_file.h>
>  #include <linux/key-type.h>
> +#include <linux/keyctl.h>
>  #include <keys/user-type.h>

[Severity: Low]
Are linux/keyctl.h and keys/user-type.h needed here?  Nothing in
keyring.c uses symbols from linux/keyctl.h, and moving
nvme_tls_psk_key_type to psk_key.c leaves keys/user-type.h unused as
well.

[ ... ]

>  static void __exit nvme_keyring_exit(void)
>  {
> -	unregister_key_type(&nvme_tls_psk_key_type);
> +	int ret;
> +
> +	ret =3D keyring_clear(nvme_keyring);
>  	key_revoke(nvme_keyring);
>  	key_put(nvme_keyring);
> +	if (ret)
> +		key_gc_flush(&key_type_keyring);

[Severity: Low]
Can key_gc_flush(&key_type_keyring) ever run behind this check?

nvme_keyring is allocated via keyring_alloc() so its type is always
&key_type_keyring, and keyring_clear() only returns non-zero (-ENOTDIR)
when keyring->type !=3D &key_type_keyring.  That makes ret always 0,
leaving nvme_keyring (and any sub-keyring linked into it holding PSK
keys) un-flushed on module exit.

> +	key_gc_flush(&nvme_tls_psk_key_type);
>  }

[Severity: Medium]
Can key_gc_flush(&nvme_tls_psk_key_type) return before the PSK keys
unlinked from .nvme are actually put and reaped?

keyring_clear() frees the keyring index via queue_rcu_work(system_dfl_wq,
&index->rcu_work).  key_gc_flush() only calls rcu_barrier() before
checking type->gc_pending, which guarantees the RCU callback queued the
work item on system_dfl_wq but not that the worker has executed it:

CPU0 (rmmod nvme-keyring)         kworker (system_dfl_wq)
nvme_keyring_exit()
  keyring_clear(nvme_keyring)
    keyring_index_free()
      queue_rcu_work(...)
  key_gc_flush(&nvme_tls_psk_key_type)
    rcu_barrier()
      ... rcu_work_rcufn() queues work
    atomic_read(&type->gc_pending)  <-- still 0, returns early
                                  keyring_index_free_work()
                                    __keyring_index_free()
                                      key_put(psk_key)

Once PSK keys pin nvme-psk-key.ko, unloading nvme-keyring.ko immediately
followed by unloading nvme-psk-key.ko (such as modprobe -r nvme-keyring)
can race with the pending work item and fail with -EBUSY.  Flushing
system_dfl_wq after rcu_barrier() in key_gc_flush() would close this
window.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212225653.4053=
928-1-jarkko@kernel.org?part=3D10
