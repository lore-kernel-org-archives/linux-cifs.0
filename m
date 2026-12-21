Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797883565;
	b=Ozxvkhhn8057qSe4MLJKLRRnG9zgW8Z1bmT7rCFj3Px9TDdM2y9KpZIMgajvdm0JDPLH
	 re3QqeamSJ4TT2SU9KcG021bdiIKz2JwAqaxaaxZrwrheeN5e1G2Hmejx5YnUTMTPXpvX
	 S6YSb3F9pXtaQ2XIsuEGqI3l1rbl/RAmVXh6vQbuXImlWLgI4ayVCIl9dtbZTPbpjVTzZ
	 w9rogRZpFzGjgzUg5/0w7vCrqb73F6KXNW43fgNDO3H4mHn4YID4VrihaRcWmvBmjS0cC
	 HOf2jS01de27HrW/5/ytscyza92mOt+S/C2orYxDshT75GlSH3twdC8G+KXHyA3tzww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797883565;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=GpWsw33cgRvabp+xcbbPOoRSWyWYSpuvYfdxdPkIz6w=;
	b=tw+mp68u1gUGMzv4dOoK8iquPtg+hmwDeoGSmZu3oqGGxXSl2LxeEzRLeQkMR/Fc745N
	 a3yz3crg101vOCtERC/0I1XLsFP/xJdp9GunQ3krvmglQVutm0mDStSSRESLCSZKm1/Dh
	 xvlTWKuqZZeYwXoDfRvP/TWcZkCQmhOSJTub+ms6lYNwVhK+Gg1YKRFwyV+f7IKu+9wkC
	 ZVd43oGwEKNXLjZQGC+zaWbG+QGNM67mqg4ZpFiyWjQueygmdBBt5gmg29MHEqiuRfU1a
	 DRzSEvB/bxU/OyjjZxyTLzewfXSNKwTTa/wttiZ5l2iy/sUVKGQPuSZKUMbZW+Luc9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Bn/3sDZF";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73DC2606A330;
	Mon, 21 Dec 2026 20:06:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bn/3sDZF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 50FA91F000DE;
	Mon, 21 Dec 2026 20:06:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797883565;
	bh=GpWsw33cgRvabp+xcbbPOoRSWyWYSpuvYfdxdPkIz6w=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Bn/3sDZF5fZv+W0flEoExjMxaZsHZthY8ejolMrdGAEp8fle5urMMRFMCBAZoboKi
	 ss17TZxMpmMdXHr3LtX7zJRB1BkQ1UUrJaSi3WGf2HQztzd55usjSTVby3CZdin+T5
	 GFZiqhqKuYP14LHA/G+xdHPbOrInNpFdKVuMUdnM9eKEDQuWMaSLbRoOKY7WXxPofJ
	 guWeoyV4DhmZ8fwiUM8gVF7ZW8aHZVfbnrmN+Ierb8/DKFkbyD2z88WsnwDWwpHj6o
	 ZDbl7IkXWPUTdU/aA4PAUWDPw65wzTMxa+kcDDn+ohgsh26PwtyJzQPbHBPi9rSXiC
	 kIIDyXXCNCllg==
Message-ID: <sashiko-outbox-283164@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 06/15] dns_resolver: Move the key type into a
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
In-Reply-To: <20261220200308.2963925-7-jarkko@kernel.org>
References: <20261220200308.2963925-1-jarkko@kernel.org>
 <20261220200308.2963925-7-jarkko@kernel.org>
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
Date: Mon, 21 Dec 2026 20:06:02 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] dns_resolver: exit_dns_resolver() does not drain
  request_key_auth refs
--

commit 7e14d617e5cfe5796f025b9ad23184da8f660247
Author: Jarkko Sakkinen <jarkko@kernel.org>

dns_resolver: Move the key type into a separate module

This commit splits key_type_dns_resolver out of dns_resolver.ko into a
separate dns_resolver_key.ko module and flushes the resolver keyring and
cached DNS keys via key_gc_flush() on module exit.

> diff --git a/net/dns_resolver/dns_query.c b/net/dns_resolver/dns_query.c
> index b8fb9a1245bf3..1e1f5fcf9ee44 100644
> --- a/net/dns_resolver/dns_query.c
> +++ b/net/dns_resolver/dns_query.c

[ ... ]

> +static void __exit exit_dns_resolver(void)
> +{
> +	key_revoke(dns_resolver_cache->thread_keyring);
> +	put_cred(dns_resolver_cache);
> +	key_gc_flush(&key_type_keyring, &key_type_dns_resolver);
> +}

[Severity: Medium]
Does this key_gc_flush() call drain DNS keys still pinned by a
request_key_auth key?

When a DNS upcall fails, complete_request_key() calls key_negate_and_link()
-> key_reject_and_link(), which invalidates authkey instead of revoking it.
Authkey stays linked in its _req.<serial> keyring and keeps its
request_key_auth object, which pins the dns_resolver key and credentials.

__key_gc_flush() runs one rcu_barrier() and flush_workqueue(key_gc_wq),
reaps key_type_keyring (dropping authkey to zero usage), and then reaps
key_type_dns_resolver.  Because key_type_request_key_auth is never reaped
and frees its payload via call_rcu(), the dns_resolver key stays alive.

Even on a successful upcall, if exit_dns_resolver() runs before
request_key_auth_rcu_disposal(), free_request_key_auth() queues a chained
put_cred_rcu() during the single rcu_barrier(), leaving .dns_resolver
pinned by dns_resolver_cache->thread_keyring when key_type_keyring is reape=
d.

Once keys pin their key type module, returning from exit_dns_resolver()
with a dns_resolver key still alive can make an immediate unload of
dns_resolver_key (e.g., modprobe -r dns_resolver) fail transiently with
-EBUSY until background RCU callbacks and key GC finish.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220200308.2963=
925-1-jarkko@kernel.org?part=3D6
