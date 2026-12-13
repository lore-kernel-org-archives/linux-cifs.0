Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797202882;
	b=mqTbRQBh7TYQd40j7kdOHT6afDp3uH6Sl1PBtE2IipR1xYvLo7dP2k/1rhVFPr2+tTnN
	 715mGaoQwMhQ3zV6FbDu604yvuChkIMcJe0pcCIqVZvqdycwSH1gdt07Yahn8ryfEe6Ei
	 vs6dWLOUKc/fq4sp3qI379vZlcY9KR5QlVFV2X0CZlr8wqxCRu6UwCP+l/AsApAdvKhlw
	 QdLhO3ryGgkiEqmDINFcsfBxLYwx4MEpRQAG2KtZEJCzPoRNYLtkn1nlDarDBaV6HG9XG
	 Iz7W1tVk6rrz81rYtrqm0xQ33AhyC4CpNgkqLUntFM2SvTA+mlwLVJmzDAf5CcSqaGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797202882;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=AQHM5osVS8EOUbseYbK5wkbnWZVhf8lG2jhN1y5aCPM=;
	b=qF5Zogo+fGT/QTMdRbZsrgfNOAuPSmg7b5wS7uD/dtNVAgVFQUaJAvYZp9n4ibI0pzkv
	 V/nf1mToI+d63xYswJcYtUTBYFyBqxRAeGCp+n9yA0fpyBXruSQB+v95IX74UfW9B5T1t
	 qdD+Jjoy/R5oQy1MK1WaiI4LpBYMTF1u3cE8rmwxzgk+QD/7JCybgmiOK6BkxYQXaymCf
	 Yg9VwlnriD4NaDN2RXdeN+nQ1h7i9U8uYxwqOiQEdcPCResn2VCMdKcsenEEGAkW3dMn8
	 UP7QspChg5lfs9r18LoBf3FJPoG7c0UIGuIqQYc9Wthn0Nyk2ibILTUx3WUxPdKK5ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FyzkJ45E;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F39D7606A327;
	Sun, 13 Dec 2026 23:01:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FyzkJ45E
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1DC1E1F01567;
	Sun, 13 Dec 2026 23:01:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797202881;
	bh=AQHM5osVS8EOUbseYbK5wkbnWZVhf8lG2jhN1y5aCPM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FyzkJ45EiSU1itQ0Xvi4LmEetj7DSdMNeurlTZRvQrkywNIrq4kk+YoKnIp6XuzEV
	 dwwEMqMTul2YM7ylqx8XJUGE3RBrStChEFutYIk7On9wlKNxrpM5qSXjmBrmSnQSeX
	 NrgA594LiZMY+Euaov5sybU1telnEiVh3qUvjejuEXNxKSjhfr1tMlrAaMow+eEv9F
	 0H0B7juhz5tBjcKaIywuTBoaRIMk3l9BXEeJyAMBJ7XeHc4C7ly0GdKwwKnOhGu52f
	 sqat16yaTAxvB9hTKozS8ltbhEKrK0fPCYled2ENyf5Cy8b/bGk+X30VVkXrVov8qd
	 YlmiDVcks5lhw==
Message-ID: <sashiko-outbox-267399@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 05/14] NFSv4: Clear idmap keyring cache when the last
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
In-Reply-To: <20261212225653.4053928-6-jarkko@kernel.org>
References: <20261212225653.4053928-1-jarkko@kernel.org>
 <20261212225653.4053928-6-jarkko@kernel.org>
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
Date: Sun, 13 Dec 2026 23:01:19 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] nfsv4: key_gc_flush() returns before keyring_clear() rcu_work
  drops keys
- [Medium] nfsv4: cached_requested_key pins idmap key across synchronous
  flush_work()
- [Medium] nfsv4: nfs_idmap_clear_workfn() holds global mutex across
  key_gc_flush()
- [Medium] NFSv4: synchronous key_gc_flush() stall and cache wipe in
  nfs_idmap_delete()
--

commit cdbda060e129498aedc26cdccad1c16c45c3f43c
Author: Jarkko Sakkinen <jarkko@kernel.org>

NFSv4: Clear idmap keyring cache when the last client unloads

This commit tracks active NFSv4 idmap instances with an atomic counter and
clears the idmap keyring cache via a work item when the last client is
destroyed, flushing the work synchronously from normal process context.

> diff --git a/fs/nfs/nfs4idmap.c b/fs/nfs/nfs4idmap.c
> index f629c397557da..140601d293b31 100644
> --- a/fs/nfs/nfs4idmap.c
> +++ b/fs/nfs/nfs4idmap.c

[ ... ]

> @@ -479,6 +493,24 @@ nfs_idmap_new(struct nfs_client *clp)
>  	return error;
>  }
> =20
> +static void nfs_idmap_clear_workfn(struct work_struct *work)
> +{
> +	int ret;
> +
> +	mutex_lock(&nfs_idmap_cache_mutex);
> +	if (!atomic_read(&nfs_idmap_users)) {
> +		ret =3D keyring_clear(id_resolver_cache->thread_keyring);
> +		if (ret) {
> +			pr_warn_ratelimited("NFS: Failed to clear idmap cache: %d; cache pins=
 remain\n",
> +					    ret);
> +		} else {
> +			key_gc_flush(&key_type_id_resolver);
> +			key_gc_flush(&key_type_id_resolver_legacy);
> +		}

[Severity: Medium]
Can key_gc_flush() return before keyring_clear() has actually dropped
references to the unlinked keys?

keyring_clear() -> keyring_index_free() defers __keyring_index_free() to
system_dfl_wq via queue_rcu_work(), where key_put() increments
type->gc_pending.  Since rcu_barrier() in key_gc_flush() only waits for
rcu_work_rcufn() to queue that work, it can see gc_pending =3D=3D 0 and exi=
t.

flush_work(&nfs_idmap_clear_work) then returns while cleared id_resolver
and id_resolver_legacy keys are still referenced, so an immediate rmmod
nfsv4 after umount can fail with -EBUSY once keys pin their key type module.

> +	}
> +	mutex_unlock(&nfs_idmap_cache_mutex);
> +}

[Severity: Medium]
Does nfs_idmap_cache_mutex need to be held across the two key_gc_flush()
calls?

Each key_gc_flush() can run rcu_barrier(), walk the global key_serial_tree
under key_serial_lock, and wait on synchronize_rcu().  Holding the global
mutex across those waits stalls concurrent nfs_idmap_new() mounts across
all network namespaces whenever the active client count drops to zero.

Once keyring_clear() returns, key_gc_flush() only reaps keys without
KEY_FLAG_USER_ALIVE and skips live keys from new clients, so dropping
nfs_idmap_cache_mutex before calling key_gc_flush() would avoid that stall.

[ ... ]

> @@ -493,6 +525,14 @@ nfs_idmap_delete(struct nfs_client *clp)
>  	rpc_destroy_pipe_data(idmap->idmap_pipe);
>  	put_user_ns(idmap->user_ns);
>  	kfree(idmap);
> +
> +	if (atomic_dec_and_test(&nfs_idmap_users)) {
> +		schedule_work(&nfs_idmap_clear_work);
> +		if (!(current->flags &
> +		      (PF_WQ_WORKER | PF_MEMALLOC | PF_MEMALLOC_NOFS |
> +		       PF_MEMALLOC_NOIO)))
> +			flush_work(&nfs_idmap_clear_work);
> +	}
>  }

[Severity: Medium]
What happens if current->cached_requested_key still holds a reference to an
idmap key when flush_work(&nfs_idmap_clear_work) runs?

With CONFIG_KEYS_REQUEST_CACHE enabled, an earlier idmap lookup in the same
userspace syscall caches a key reference in current->cached_requested_key
via request_key_and_link() -> cache_requested_key().  That reference is not
dropped until resume_user_mode_work() runs after the syscall and task_work.

While that reference is held across flush_work(), key_gc_flush() cannot
reap the key synchronously; the final key_put() only runs on return to
userspace, leaving a window where an immediate rmmod nfsv4 fails with -EBUS=
Y.

[Severity: Medium]
Won't flushing nfs_idmap_clear_work synchronously on every 1-to-0
transition regress unmount latency and defeat idmap caching?

Normal umount runs in process context without those task flags, so
flush_work(&nfs_idmap_clear_work) blocks callers in nfs_kill_super() behind
up to two rcu_barrier() waits, two global key_serial_tree scans under
key_serial_lock, and two synchronize_rcu() grace periods.

Wiping id_resolver_cache->thread_keyring whenever the last client goes away
also defeats nfs_idmap_cache_timeout across transient remount workloads
such as autofs or short-lived container mounts, forcing cold-cache
userspace upcalls on the next mount even when nfsv4 is never unloaded.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212225653.4053=
928-1-jarkko@kernel.org?part=3D5
