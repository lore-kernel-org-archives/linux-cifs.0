Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797898114;
	b=GSszGfoAAcHIZOPeznn2sd0KhNpWg8Qxf1LkJPgaddGzTja6eMXib7RmB80NvTGk1BnN
	 bYN+EBcMIZXnMxgQLMGcYBX4PhrJ5znqUeaH1uP3mXFFwlPjYRgecxggWCSnmcRmF63P9
	 37cfiAXuhNrHJoXTafmmvJ+UpRs8MgsubL7SpzlQ6bJ5FECbG2U/qlww+nsr8/iQuKOB5
	 qYf20f33jFNMc6S3WPEFFV3HJdXXnH0m1nYle3iReI3kExGdzbWKkeKCA0Zgbfx+X3box
	 hNZOlH+tYWNP+bXmUIu8QmrxiGaxMVqUPZ3yF6+zwYeMWyfSiHKq4a/OiwmH/DY4dDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797898114;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=1Pe+GF5U01Byfe/noYnPB0Oklitz12Scl4w0wIRJU/8=;
	b=XYxHvq6h0YkrudhR3lqmF3x4jENAK6nsk7Ka1yGhTBGpuavSqZd0pK3QXk5DYN02PKt9
	 WZEIROt5fg9Sl3Xkz2ct4Ey5/LWHzVWVz0liqzG6pxZfW9pgzvPKv6tn67eUqn9pLNZZt
	 7fF8vopj0TPbG0OIJI9pJgvwXQAh6c8liTdIFEfqm6LUUX55f5V32/TrSPU2cVQkz95NP
	 0ASHmVUcZjXBskrjrxPofh3wjs2oW75FXJJXVrcefOKNy0/HZv8unucT+BqefVPlkKM3W
	 Lacd7v0QtYX4LnGeHJBT3VY5kftDDnejOLVcfVQXPC/c6TYJygVmHlQHbcS7nrhUAlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bTu3d7Mt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 855FB606A31A;
	Tue, 22 Dec 2026 00:08:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bTu3d7Mt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3F6E11F000DD;
	Tue, 22 Dec 2026 00:08:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797898114;
	bh=1Pe+GF5U01Byfe/noYnPB0Oklitz12Scl4w0wIRJU/8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bTu3d7MtruzRcV5HsgHsqjB6oivLW8MzZEkIYb5ug4vu5nEd7F8Eia2LiKJFS4FBf
	 BbNAOqE9lFKUTbutdJL/UbW0migdlbn7Or6N05ygmURBid+Hz6EeRHffGJ+nVqSiXM
	 oHwyarQBg2V2uCD3qXarrKk76zVjOSEZjgnFuTSR0A3LZz3LP1PO9QYiOecJ0LYoeQ
	 EC6QLi5rw2TjVHNwoDM8b7tWFWekv4BNOA/BUAPEALA/WYN92sSsC5aFkfTGRGYuQd
	 xmg4RXHCj3SK5/s7lRIDj4Rhkwl0R3SAuzhvF4fiW7h/Ge5aD8cd5Eh6OMR2BMTxt5
	 eJ4lgKmDSt0SQ==
Message-ID: <sashiko-outbox-283518@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 07/15] NFSv4: Clear idmap keyring cache when the
 last client unloads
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
In-Reply-To: <20261221000657.335245-8-jarkko@kernel.org>
References: <20261221000657.335245-1-jarkko@kernel.org>
 <20261221000657.335245-8-jarkko@kernel.org>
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
Date: Tue, 22 Dec 2026 00:08:28 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] NFSv4: non-final nfs_put_client() bypasses
  key_drop_cached_request()
- [Medium] NFSv4: synchronous key_gc_flush() stalls and cache wipe in
  nfs_idmap_delete()
--

commit 7442f10e53ee10e25cd2419616033a2b1c3b4a52
Author: Jarkko Sakkinen <jarkko@kernel.org>

NFSv4: Clear idmap keyring cache when the last client unloads

This commit tracks active NFSv4 idmap clients in modular unloadable builds
and clears the idmap keyring cache and flushes key garbage collection when
the last client is torn down.

> diff --git a/fs/nfs/nfs4idmap.c b/fs/nfs/nfs4idmap.c
> index f629c397557da..886ded10446fe 100644
> --- a/fs/nfs/nfs4idmap.c
> +++ b/fs/nfs/nfs4idmap.c

[ ... ]

> @@ -479,6 +494,22 @@ nfs_idmap_new(struct nfs_client *clp)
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
> +	if (!atomic_read(&nfs_idmap_users))
> +		key_gc_flush(&key_type_id_resolver, &key_type_id_resolver_legacy);
> +}
> +
>  void
>  nfs_idmap_delete(struct nfs_client *clp)
>  {
> @@ -493,6 +524,23 @@ nfs_idmap_delete(struct nfs_client *clp)
>  	rpc_destroy_pipe_data(idmap->idmap_pipe);
>  	put_user_ns(idmap->user_ns);
>  	kfree(idmap);
> +
> +	if (!IS_MODULE(CONFIG_NFS_V4) || !IS_ENABLED(CONFIG_MODULE_UNLOAD))
> +		return;
> +
> +	key_drop_cached_request(&key_type_id_resolver);
> +	key_drop_cached_request(&key_type_id_resolver_legacy);
> +	if (!atomic_dec_and_test(&nfs_idmap_users))
> +		return;

[Severity: Medium]
Can a departing mount task still hold a cached idmap key when a concurrent
final unmount runs key_gc_flush()?

nfs_idmap_delete() only runs when nfs_put_client() drops clp->cl_count to 0.
When two NFSv4 mounts share a struct nfs_client, the first umount task drops
cl_count from 2 to 1 in cleanup_mnt() -> nfs_free_server() ->
nfs_put_client() and skips nfs_idmap_delete().

Because resume_user_mode_work() runs task_work_run() before clearing
current->cached_requested_key, the first task keeps its key reference live
while the second unmount runs key_gc_flush():

CPU0 (umount 1)                 CPU1 (umount 2)
resume_user_mode_work()
  task_work_run()
    nfs_free_server()
      nfs_put_client() (2 -> 1)
                                nfs_free_server()
                                  nfs_put_client() (1 -> 0)
                                    nfs_idmap_delete()
                                      keyring_clear()
                                      key_gc_flush()  <-- skips CPU0's key
  key_put(cached_requested_key)

The key is then released asynchronously after umount(2) returns, leaving the
key type in use and transiently pinning nfsv4.ko.  Dropping cached idmap ke=
ys
per departing server (such as in nfs4_destroy_server() before
nfs_put_client()) in addition to nfs_idmap_delete() would avoid this.

> +
> +	if (!key_type_in_use(&key_type_id_resolver) &&
> +	    !key_type_in_use(&key_type_id_resolver_legacy))
> +		return;
> +
> +	queue_work(system_dfl_long_wq, &nfs_idmap_clear_work);
> +	if (!(current->flags & (PF_WQ_WORKER | PF_MEMALLOC | PF_MEMALLOC_NOFS |
> +				PF_MEMALLOC_NOIO)))
> +		flush_work(&nfs_idmap_clear_work);
>  }

[Severity: Medium]
Won't running keyring_clear() and flush_work() here cause synchronous
teardown stalls and cold-cache upcall storms on every last-client unmount?

On modular unloadable builds, every 1-to-0 nfs_idmap_users transition blocks
umount and failed mount retries in flush_work() -> key_gc_flush().  That
runs global rcu_barrier(), flushes keyring_index_wq, and scans the global
key_serial_tree under key_gc_lock and key_serial_lock with synchronize_rcu(=
).

If any id_resolver key remains referenced (for example by userspace or a
concurrent task), __key_gc_flush() escalates to three rcu_barrier() calls
and a second full key_serial_tree scan, which repeats synchronously on every
failed mount retry.

Unconditionally calling keyring_clear() also discards valid uid/gid mappings
well before nfs_idmap_cache_timeout even when nfsv4 is not being unloaded,
forcing /sbin/nfsidmap upcalls on subsequent remounts such as automount or
ephemeral container workloads.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221000657.3352=
45-1-jarkko@kernel.org?part=3D7
