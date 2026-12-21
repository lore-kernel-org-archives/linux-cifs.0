Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797883569;
	b=rDCfyO98bkDUQRgYqJ5qEl+oMDmok7+G6X97LwcPoxIRWEk/GhKoFacj+sJ2eUGsnL1y
	 LubFekh+57otBm/SrN+PDSWYpBzhT6OsKuTHlp6lJf5mtMNSHL1O4JyQxAddhKKFLCom4
	 Lfq3LvCO53NMe2EhHOnTCDNtRKVT03dVmgJpbgsQb4fAdSATp+0dmWm2SUviSRutKb0CJ
	 gJkmcHPXIJR8wj0Wc8LTPEICIKHON/NgjDiU/AD0kzk5nhLpVTPjctqERZauv+Ag/fKNw
	 hxPXCD26MOsFlQ/JQH9TnByVvabHM+djq9d1t37bFSfZzzMc8/Itqm2K2/1fCZQwjyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797883569;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=aLxLRBTeBLq0aCKCQ86IKS8cSfSgYJhtrsOQHQx5YUo=;
	b=vFYQaV+DFJM5t7jYhFXxxS/1FVbODPiaGp4zdopEzb9kzopY26IhVNb7OeWaXcOMGK7b
	 1kW5+WoLV1rIB5+5oP/A/AWlLQAeGz14i1kKCjhourgqJ6vEIPNa5RlVwl+gXpieRKTjW
	 3KrLDwmZPGjFpCPwps2Uk7ZkOVPkmY/+1s02QwzHcEGzUnLw1Cp/t0wEPVi6FM6nWjkrZ
	 WeSOxqqXYhhVQHsGPvE4z/JzNl+anVGyNTe25nqXB0bFbMrIbMjvy5tGjhPsvMEGgyiPu
	 /sCujlCzkuyLFUkEqzeeWkQdajEU/xu7NDgmIk/QRu+LIPyyxwx9JzdwYfDMkpybAwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="d/7qon1P";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEAB9606A31A;
	Mon, 21 Dec 2026 20:06:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d/7qon1P
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CF3DE1F000DD;
	Mon, 21 Dec 2026 20:06:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797883569;
	bh=aLxLRBTeBLq0aCKCQ86IKS8cSfSgYJhtrsOQHQx5YUo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=d/7qon1PLIOf2BVZKaZ6DP3voMjDp7Zs1EFygnb/4VWhUkGMqsG0jkDXXxgF2JLL6
	 h/V6cfJoTlIG8JkULnevyztOCjgW6x2Vol0U18xAKN7oov72SlO0FrMRgPx2hpXRTU
	 ehqoTNC7Z9juN71wbT44NSZqQ4dc2ULk+BMAIb83fn+Fq1Ikqx2MuNwkSvDhchguhp
	 7zDMZpPkncADSZJcwxHqgsinPjufo4xBDwqd9H7vRleS7Swt+rvCNBjjUNR8AjPNPR
	 xHR51nmotwipj3KnYlZhlqy78zm60C4CDiZRkMHZ4vqfphNwuaDigb8A4gyutzpswq
	 P6JQt9N8PvqKA==
Message-ID: <sashiko-outbox-283166@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 08/15] smb: client: Clear idmap/SPNEGO caches when
 the last session is unloaded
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
In-Reply-To: <20261220200308.2963925-9-jarkko@kernel.org>
References: <20261220200308.2963925-1-jarkko@kernel.org>
 <20261220200308.2963925-9-jarkko@kernel.org>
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
Date: Mon, 21 Dec 2026 20:06:07 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] smb: client: sesInfoFree() misses evicting
  current->cached_requested_key
- [Low] smb: client: unused linux/ratelimit.h includes in cifs_spnego.c
  and cifsacl.c
--

commit e0a3c7ced1745a457fb479d768c8d3fb7c58fd79
Author: Jarkko Sakkinen <jarkko@kernel.org>

smb: client: Clear idmap/SPNEGO caches when the last session is unloaded

When cifs is built as an unloadable module, this commit clears the idmap and
SPNEGO cache keyrings and flushes their key types from a work item once the
last SMB session is freed.

> diff --git a/fs/smb/client/cifs_spnego.c b/fs/smb/client/cifs_spnego.c
> index 3088f3643406d..ed4eca705ced9 100644
> --- a/fs/smb/client/cifs_spnego.c
> +++ b/fs/smb/client/cifs_spnego.c
> @@ -15,6 +15,7 @@
>  #include <linux/key-type.h>
>  #include <linux/keyctl.h>
>  #include <linux/inet.h>
> +#include <linux/ratelimit.h>
>  #include "cifsglob.h"
>  #include "cifs_spnego.h"
>  #include "cifs_debug.h"

[ ... ]

> diff --git a/fs/smb/client/cifsacl.c b/fs/smb/client/cifsacl.c
> index fd5a0b72f5746..5840ea9c0a4d9 100644
> --- a/fs/smb/client/cifsacl.c
> +++ b/fs/smb/client/cifsacl.c
> @@ -13,6 +13,7 @@
>  #include <linux/string.h>
>  #include <linux/keyctl.h>
>  #include <linux/key-type.h>
> +#include <linux/ratelimit.h>
>  #include <uapi/linux/posix_acl.h>
>  #include <linux/posix_acl.h>
>  #include <linux/posix_acl_xattr.h>

[Severity: Low]
Are these linux/ratelimit.h includes needed?  Neither cifs_spnego.c nor
cifsacl.c uses any ratelimit helpers.

[ ... ]

> diff --git a/fs/smb/client/misc.c b/fs/smb/client/misc.c
> index e0110f2a8a1b7..9f6b3bbe46047 100644
> --- a/fs/smb/client/misc.c
> +++ b/fs/smb/client/misc.c

[ ... ]

> @@ -117,6 +149,15 @@ sesInfoFree(struct cifs_ses *buf_to_free)
>  		kref_put(&iface->refcount, release_iface);
>  	spin_unlock(&buf_to_free->iface_lock);
>  	kfree_sensitive(buf_to_free);
> +
> +	if (atomic_dec_and_test(&sesInfoAllocCount) &&
> +	    IS_MODULE(CONFIG_CIFS) && IS_ENABLED(CONFIG_MODULE_UNLOAD)) {
> +		queue_work(system_dfl_long_wq, &cifs_cache_clear_work);
> +		if (!(current->flags &
> +		      (PF_WQ_WORKER | PF_MEMALLOC | PF_MEMALLOC_NOFS |
> +		       PF_MEMALLOC_NOIO)))
> +			flush_work(&cifs_cache_clear_work);
> +	}
>  }
> =20
>  struct cifs_tcon *

[Severity: Medium]
Should sesInfoFree() evict any matching cifs.idmap or cifs.spnego key from
current->cached_requested_key before queuing and flushing
cifs_cache_clear_work?

Under CONFIG_KEYS_REQUEST_CACHE, path lookup during umount(2) can hit a
cached cifs.idmap key via cifs_d_revalidate() -> sid_to_id() ->
request_key(), leaving a reference in current->cached_requested_key.
In resume_user_mode_work(), task_work_run() invokes cleanup_mnt() -> ... ->
sesInfoFree() before current->cached_requested_key is dropped.

Because that extra reference keeps key->usage non-zero, keyring_clear() does
not mark the key dead and key_gc_flush() skips it.  Once keys pin their key
type module, an immediate rmmod cifs after umount can transiently fail with
-EBUSY until the asynchronous GC work finishes.

Matching commit "NFSv4: Clear idmap keyring cache when the last client
unloads" by clearing a matching key from current->cached_requested_key
before queuing cifs_cache_clear_work would allow key_gc_flush() to reap it
synchronously.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220200308.2963=
925-1-jarkko@kernel.org?part=3D8
