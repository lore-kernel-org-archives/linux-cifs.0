Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797883567;
	b=ca8DUE60kXqdC/PA2o7BigpQjqhUUqlwXYNT2lXjg8dWBawEnwWOzUDjOZMUtH2gP7TV
	 poZ2uHTXJMTSp8XK6kNxoeHfEcqJCeK0S9Y06i4JxNpMvNvBdWHMK1Fi9LyCiVQoz1Pc2
	 fPGbVY0XXuPDfMv6MbI2qS76tB4I3V+nRZ9oVs2SYZpk4pFvMdB7LG9UOgdV8NjBs1f3Z
	 d/AB10QPCdkpjigtHF0U6ckSUv9UuqWpOJHj8rtdcEVA3cfsS7WyRmP2AtLmWyMK9g+/l
	 WMLELRab3d9TwgCFzynDliF6BUtyG3zQQyGOxpWx7GlBNoldA80wI/DOExYF9zb3gaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797883567;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=lB1h06jXEj4Y2umttuVIzaqKGpoTaLomkQwwi49KNIM=;
	b=N6O237BCGKe2BpOS3apJdzZNmgt2bSf16MlU2Wzc8XBi4xBiu90dTDkU9QiCvLgJhXOS
	 zboTjJbqFJjZ+QeNWA+J8xymhHvFp7zUHz4id6gr0TeSChekWaF4gHElzr3pVEU/z7wsO
	 IopS4UZmdfinABls+QRaYETlKrZon8B0lddU1sl29OTeQU8fSCD5vKQY4D/ApylZLaSVr
	 JUEBs9oO/RthFSjCA7kzw4l/9PyVjrgvnoEKCAyhaXf4R3mD7IvIAR4Uu3DeJKlalSkRw
	 hagauLhsAYMRFltO1vWJp23IHPjPQaICzI9nEWeR6XMLy1sgszdJdyig9ggsoo6OQUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jESrAeU0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AFFE606A31A;
	Mon, 21 Dec 2026 20:06:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jESrAeU0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 84FBA1F000DD;
	Mon, 21 Dec 2026 20:06:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797883567;
	bh=lB1h06jXEj4Y2umttuVIzaqKGpoTaLomkQwwi49KNIM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jESrAeU0XNGIySO9TSMg80wS5KKbiP2O3QJG8eRLCF75pRWYZGEI43w5GY6YXoa75
	 ttZJo2zQCfKwv85F85zqdziDKtbLF2iwGrWYsGTXh4guwH/c1vTSKdwQDN8hAFFCHb
	 OP+ciGoQYSxetm6KS12OR799DIiOCWtp8MyQFY+bE9YWaZ8aAAv8qfMnlkeqFC2Cc9
	 4Z4A8EtM2FRW1r0yGJ7h19on89/VnNHcijvdFrW6yKgfJr1TWNFSfXnVc/ftSEwi/V
	 m/0HmB/0kIeVnWTiu0MsquzfMF/mqtIssTAY73J9LLTSNLcVInO1ChDZQrzTKZ0R0b
	 7R6HQolmjQdBg==
Message-ID: <sashiko-outbox-283165@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 07/15] NFSv4: Clear idmap keyring cache when the last
 client unloads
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
In-Reply-To: <20261220200308.2963925-8-jarkko@kernel.org>
References: <20261220200308.2963925-1-jarkko@kernel.org>
 <20261220200308.2963925-8-jarkko@kernel.org>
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
Date: Mon, 21 Dec 2026 20:06:05 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] NFSv4: nfs_idmap_delete() drops cached_requested_key only on
  last client
- [Medium] NFSv4: synchronous key_gc_flush() stall and cache wipe in
  nfs_idmap_delete()
- [Low] NFSv4: nfs_idmap_delete() directly accesses
  current->cached_requested_key
- [Low] NFSv4: unused linux/ratelimit.h include added in
  fs/nfs/nfs4idmap.c
--

commit 32c9e421cc6580a111ca65f67056f5cc8d21969a
Author: Jarkko Sakkinen <jarkko@kernel.org>

NFSv4: Clear idmap keyring cache when the last client unloads

This commit tracks active NFSv4 idmap instances in modular builds with
CONFIG_MODULE_UNLOAD enabled, and clears the idmap cache keyring and flushes
its key types from a work item when the last client is destroyed.

> diff --git a/fs/nfs/nfs4idmap.c b/fs/nfs/nfs4idmap.c
> index f629c397557da..1ae5509d7139f 100644
> --- a/fs/nfs/nfs4idmap.c
> +++ b/fs/nfs/nfs4idmap.c
> @@ -47,6 +47,10 @@
>  #include <keys/request_key_auth-type.h>
>  #include <linux/module.h>
>  #include <linux/user_namespace.h>
> +#include <linux/mutex.h>
> +#include <linux/ratelimit.h>

[Severity: Low]
Is <linux/ratelimit.h> needed here?  Nothing in fs/nfs/nfs4idmap.c uses any
ratelimit helpers.

[ ... ]

> @@ -479,6 +495,21 @@ nfs_idmap_new(struct nfs_client *clp)
>  	return error;
>  }
> =20
> +static void nfs_idmap_clear_workfn(struct work_struct *work)
> +{
> +	struct key *keyring =3D id_resolver_cache->thread_keyring;
> +
> +	mutex_lock(&nfs_idmap_cache_mutex);
> +	if (atomic_read(&nfs_idmap_users)) {
> +		mutex_unlock(&nfs_idmap_cache_mutex);
> +		return;
> +	}
> +	keyring_clear(keyring);
> +	mutex_unlock(&nfs_idmap_cache_mutex);
> +
> +	key_gc_flush(&key_type_id_resolver, &key_type_id_resolver_legacy);
> +}
> +
>  void
>  nfs_idmap_delete(struct nfs_client *clp)
>  {
> @@ -493,6 +524,24 @@ nfs_idmap_delete(struct nfs_client *clp)
>  	rpc_destroy_pipe_data(idmap->idmap_pipe);
>  	put_user_ns(idmap->user_ns);
>  	kfree(idmap);
> +
> +	if (IS_MODULE(CONFIG_NFS_V4) && IS_ENABLED(CONFIG_MODULE_UNLOAD) &&
> +	    atomic_dec_and_test(&nfs_idmap_users)) {
> +#ifdef CONFIG_KEYS_REQUEST_CACHE
> +		struct key *key =3D current->cached_requested_key;
> +
> +		if (key && (key->type =3D=3D &key_type_id_resolver ||
> +			    key->type =3D=3D &key_type_id_resolver_legacy)) {
> +			current->cached_requested_key =3D NULL;
> +			key_put(key);
> +		}
> +#endif

[Severity: Medium]
Can gating the cached_requested_key release on atomic_dec_and_test() leave
an idmap key pinning nfsv4 after concurrent unmounts?

During umount(2), cleanup_mnt() runs from task_work_run() in
resume_user_mode_work() before current->cached_requested_key is dropped.
If a non-last unmounting task resolved an idmap key during the syscall, it
skips releasing the cached key while the last task flushes key GC:

CPU0 (umount 1)                 CPU1 (umount 2)
resume_user_mode_work()
  task_work_run()
    cleanup_mnt() -> ...
      nfs_idmap_delete()
        dec_and_test() -> 1
        (keeps cached key)
                                nfs_idmap_delete()
                                  dec_and_test() -> 0
                                  flush_work(&nfs_idmap_clear_work)
                                    key_gc_flush(...)  <-- key still live
  key_put(cached_requested_key)
    (only queues async GC)

Because __key_gc_flush() skips live keys, CPU1's flush misses it and both
umount(2) calls can return while the unreferenced key still pins nfsv4,
making an immediate rmmod fail with -EBUSY.  Dropping the cached key before
atomic_dec_and_test(&nfs_idmap_users) would avoid this.

[Severity: Low]
Should dropping current->cached_requested_key live in a keys-subsystem
helper instead of being open-coded here?

Outside core task/cred paths and security/keys/request_key.c, no other
subsystem touches current->cached_requested_key or guards on
CONFIG_KEYS_REQUEST_CACHE directly.  A helper in include/linux/key.h
alongside key_gc_flush() would keep that caching detail encapsulated.

> +		queue_work(system_dfl_long_wq, &nfs_idmap_clear_work);
> +		if (!(current->flags &
> +		      (PF_WQ_WORKER | PF_MEMALLOC | PF_MEMALLOC_NOFS |
> +		       PF_MEMALLOC_NOIO)))
> +			flush_work(&nfs_idmap_clear_work);
> +	}
>  }

[Severity: Medium]
Can synchronously flushing nfs_idmap_clear_work on every 1-to-0 transition
stall umount and failed-mount paths while thrashing the idmap cache?

On modular builds with CONFIG_MODULE_UNLOAD, process-context teardowns
(nfs_kill_super() -> ... -> nfs_idmap_delete()) block in flush_work().
With nr_keys > 0, __key_gc_flush() runs rcu_barrier(), flushes key_gc_wq,
and scans key_serial_tree under key_serial_lock with synchronize_rcu().

Clearing id_resolver_cache->thread_keyring on every last-client unmount
also discards mappings before nfs_idmap_cache_timeout, forcing cold-cache
upcalls on ephemeral or autofs remounts even when nfsv4 stays loaded.

Because __key_gc_flush() checks nr_keys rather than whether keyring_clear()
unlinked anything, and nfs_idmap_clear_workfn() runs it without re-checking
nfs_idmap_users after unlocking, failed mounts or immediate remounts still
pay those global barriers if any idmap key remains referenced elsewhere.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220200308.2963=
925-1-jarkko@kernel.org?part=3D7
