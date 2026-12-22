Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797898108;
	b=vr6QhMVPWQr+PJDnSdm5jIaWP8wujYVNxzcnPI+gCwgL3b3u6+uWFs310xa2TtDIjQVP
	 xJfdnWRHf62T+Iu0mXPH+SyOOWOi0rb1QTj+SLzUQEanzenfdT3fWaK3bZPN/t6BH4/RO
	 j2LKn1ElaQofOGbqX6QKdc7qh/rDby/ESwO71ObUdDU7mkQtFQ9CvGXHDyAn4qAactPGD
	 qQbSU/8vpBFL/hJ13BV+NExUsKvMoRjGkuo6OQn/Yuz/lj18p527oFAir67rUIRpbPZ2s
	 1SvzX1c6Z0TgpGk+vbslIPds6dLNv0Q2LkKN1X1xoUVBX4qity7i5j+lw8LQoELs8UQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797898108;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=pRNdqWsFfQM6Lf+pSX4X5A5HgOYrrMBHBUkMZ2Fnv8g=;
	b=lY2CEjjZhpfM5DZGpdeFrxDXrCuLC3rHk4pBrZeBqcgQfoWpCwkTMj63PJygNRx+SzR9
	 Kvc2ZilX1+RhnQDaRrsn3UdTTrcFaeufmY1SVAiFAlmCzWvuxAg54KXnX/aNOROQPFJkd
	 Ijod5uhQlD4UMFO7ihwnpMFWif3w3Q0+w6g0R4YAoa0fwANvZMfv3usz+WjlxtykKONAc
	 CqyMtTB3oYkIpeFxh9S6ueqH282Jnj6cBW0qsgip/5lfRccl+wnI/ZlNyHn1OOFcueZXD
	 hT0woML8Gh1ryI5+drHSFlHEFE6ErHOmbFUn609ZXIYXSjaOaBtN4NQMnYtYzvcxfvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cpsi3FO+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53636606A337;
	Tue, 22 Dec 2026 00:08:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cpsi3FO+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 81CA01F000D9;
	Tue, 22 Dec 2026 00:08:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797898108;
	bh=pRNdqWsFfQM6Lf+pSX4X5A5HgOYrrMBHBUkMZ2Fnv8g=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cpsi3FO+3KFOCygeuVDFyAHsg4nGCeQl/n+WHC+zr8Goo3/eCCgfeyXdU17BgwOhX
	 y+KTXzk2fNL56G7JUJT3dGrdangGRmW9flj9eyXw5VkPYI/dIUwwgha0Jh9FJLa+CQ
	 M8JELgjBZKCuf2wE0FedjYN+61d0kXyVxJLtjeD1ydczP+GoT5fu64bmARE/oWCnF6
	 np/qRUlbDsyhzVVqo3QWUtjAvd4d5zI3LgI6lKwi0Ybj7ZWScBjSZvo2PNWMdpbr5s
	 qFAz96sn95UzOyYZSy6FJvZSLXXDU0qrtsVTcfQvTzT2txker7QDObqaSP2UPrNW8i
	 p8bU7DWfKA87A==
Message-ID: <sashiko-outbox-283517@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 06/15] dns_resolver: Move the key type into a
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
In-Reply-To: <20261221000657.335245-7-jarkko@kernel.org>
References: <20261221000657.335245-1-jarkko@kernel.org>
 <20261221000657.335245-7-jarkko@kernel.org>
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
Date: Tue, 22 Dec 2026 00:08:26 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] dns_resolver: exit_dns_resolver() leaves failed-upcall keys
  unreaped
--

commit c01e8a99f01aa873ee947ee5db3d292a24e57146
Author: Jarkko Sakkinen <jarkko@kernel.org>

dns_resolver: Move the key type into a separate module

This commit moves key_type_dns_resolver into a separate dns_resolver_key
module so that cached DNS keys no longer pin dns_resolver.ko on module
unload, and calls key_gc_flush() in exit_dns_resolver() to flush
unreferenced DNS keys.

> diff --git a/net/dns_resolver/dns_query.c b/net/dns_resolver/dns_query.c
> index b8fb9a1245bf3..0919178df33ad 100644
> --- a/net/dns_resolver/dns_query.c
> +++ b/net/dns_resolver/dns_query.c

[ ... ]

> +static void __exit exit_dns_resolver(void)
> +{
> +	key_revoke(dns_resolver_cache->thread_keyring);
> +	put_cred(dns_resolver_cache);
> +	key_gc_flush(&key_type_dns_resolver);
> +}

[Severity: Medium]
Can exit_dns_resolver() return while DNS keys from a failed request-key
upcall are still alive and unreaped?

On a failed upcall, complete_request_key() calls key_negate_and_link()
instead of key_revoke(authkey), so the auth key is only invalidated and
still pins the target dns_resolver key and dns_resolver_cache from the
temporary _req.<serial> session keyring.

Releasing _req.<serial> from the reaped usermodehelper task takes three
chained RCU callbacks (delayed_put_task_struct() ->
__put_task_struct_rcu_cb() -> put_cred_rcu()), while __key_gc_flush() only
runs one rcu_barrier() before reaping keyrings and auth keys:

security/keys/gc.c:__key_gc_flush() {
	...
	rcu_barrier();
	flush_workqueue(keyring_index_wq);
	key_gc_reap_keys(types);
	if (!key_gc_needed(types))
		return;

	key_gc_reap(&key_type_request_key_auth);
	rcu_barrier();
	rcu_barrier();
	key_gc_reap_keys(types);
}

If delayed_put_task_struct() or __put_task_struct_rcu_cb() is still pending
on entry, that first rcu_barrier() does not reach put_cred_rcu(), so
_req.<serial> still pins the auth key when key_gc_reap() runs on
key_type_request_key_auth.

The two later rcu_barrier() calls and final key_gc_reap_keys() then reap
_req.<serial> and drop the auth key's refcount to zero, but
key_type_request_key_auth is never reaped again and the dns_resolver key
remains live until background RCU callbacks and key_garbage_collector() run.

With commit "KEYS: Pin the backing kernel module for a key type" pinning
dns_resolver_key.ko per live key, immediately unloading dns_resolver_key
after rmmod dns_resolver (such as via modprobe -r dns_resolver) fails
transiently with -EBUSY.  Draining the task and cred RCU callbacks before
reaping keyrings and key_type_request_key_auth would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221000657.3352=
45-1-jarkko@kernel.org?part=3D6
