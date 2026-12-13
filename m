Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797202884;
	b=4AmL7F8jP3KDLSF7dlh2z9YnEMAj4OTkW88YIRTmLClw7sHs6rhB+IJRyjm/xNlWbdw0
	 xCbuS4IC3Zh99Z/VUlXLi9q1P6erjZNTRdP984haaQyCsGj/ugnZfuuZYzKi/0v+S9zrj
	 Kxp95A0N5bk798UneOwf8GlZvkMxRppr9uyKZkVC5VdE9NgqEixakukBOpODUPTjmEdjr
	 NMb0q29iywSIERDANlBdBk+lj7i3CUiCRou6nvrm0OeJ1PIPVbgwYqGBERaCMj+NdLHO9
	 g+DQerp1r2avXjMD6p+VX2cN6TDBZdwo7neKPduqQHI0twqYH1k2T+oKTdG2ZIlDnIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797202884;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=cTAU1qR70coZftBA7aLk+pRHKVxslMcAyM98nWqTMIU=;
	b=d7W+KzzN1yhUTEhZrkJPqcPgG4uFnB/LwWSUc5e5hI7lH49v48KnOOw79SmUkFk6sBuW
	 /yu1hbzYFjzFcUITII+umjNxG/bNL/fwG4GAZW1y75BoiwasCfXpBm6RLAH7fGFZ+EBPo
	 Uir+7oEAgA8QOemNm6dnaZB3EC0LG4JJgRAylJUMznDGranBJ7uOqdRgHxKEzahH4XVyK
	 VOFqK20qPJuTkq5dsuPc09hp6fLZE9MdjRjdS28mk6KYW8Ulb8suUUNLN4lRNRVZx8m56
	 QjksEU7xKYJfHt+lZyyyDDktM5CcZFkt4FeI3mz8Q/7knUy6TtKuiH/qSHGpFo7CUpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I7rQVjLN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56609606A334;
	Sun, 13 Dec 2026 23:01:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I7rQVjLN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5423A1F01563;
	Sun, 13 Dec 2026 23:01:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797202884;
	bh=cTAU1qR70coZftBA7aLk+pRHKVxslMcAyM98nWqTMIU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=I7rQVjLNwqaL1eeVu36RyPTibVOSoBiDkV0+brBdHbgLAMoBN59YTnLk+MP76flD/
	 /j2VX+MYdt3TBeLpQ6mssbrWokoxyZePhk3YELZCNF3NtwjPcFDiHMaWu2puil1SJM
	 ce6nQK7xCyu4ZZVPd4RG7Zeq68+o9i/93ro/LNysqcUYu0nEAoDk8ZyZ+QPYRs4JgL
	 GXhDRkj5NejPHIcNiT5xQ3co+5cxZlprikWu948HF1QpXWdxAT6ih5hoSMVgEI/1XD
	 q3r9bI4LoollqDr4/Jkf9Y7lF79oTdZXfH0WOdSP5soMYuwiCLFm+bhV7herhB80kx
	 oeFwhcyOmuUCw==
Message-ID: <sashiko-outbox-267400@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 06/14] smb: client: Clear idmap/SPNEGO caches when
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
In-Reply-To: <20261212225653.4053928-7-jarkko@kernel.org>
References: <20261212225653.4053928-1-jarkko@kernel.org>
 <20261212225653.4053928-7-jarkko@kernel.org>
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
Date: Sun, 13 Dec 2026 23:01:21 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] smb: client: key_gc_flush() after keyring_clear() fails to
  drain keys
- [Medium] smb: client: cifs_cache_clear_workfn() holds mutex across
  key_gc_flush()
- [Medium] smb: client: serial key_gc_flush() on system_percpu_wq
  doubles teardown waits
--

commit db731b9bcddc78dc5dee81bed0ea31e29ac6eb1d
Author: Jarkko Sakkinen <jarkko@kernel.org>

smb: client: Clear idmap/SPNEGO caches when the last session is unloaded

This commit clears the cifs.idmap and cifs.spnego cache keyrings and
flushes key garbage collection via a work item when the last SMB session
is freed, flushing the work synchronously in normal process context.

> diff --git a/fs/smb/client/cifs_spnego.c b/fs/smb/client/cifs_spnego.c
> index 44c4072756804..8072f7b9811dc 100644
> --- a/fs/smb/client/cifs_spnego.c
> +++ b/fs/smb/client/cifs_spnego.c

[ ... ]

> @@ -190,6 +191,19 @@ cifs_get_spnego_key(struct cifs_ses *sesInfo,
>  	return spnego_key;
>  }
> =20
> +void
> +cifs_spnego_clear_cache(void)
> +{
> +	int ret;
> +
> +	ret =3D keyring_clear(spnego_cred->thread_keyring);
> +	if (ret)
> +		pr_warn_ratelimited("Failed to clear SPNEGO cache: %d; cache pins rema=
in\n",
> +				    ret);
> +	else
> +		key_gc_flush(&cifs_spnego_key_type);
> +}
> +
>  int
>  init_cifs_spnego(void)
>  {

[Severity: Medium]
Can key_gc_flush() return here (and in cifs_idmap_clear_cache()) before
the cleared keys have been put and reaped?

keyring_clear() calls keyring_index_free(), which defers
__keyring_index_free() and its key_put() calls onto system_dfl_wq via
rcu_work:

security/keys/keyring.c:keyring_index_free() {
	...
	rcu_assign_pointer(keyring->index, NULL);
	/* rhashtable_destroy() may sleep, so defer via rcu_work. */
	queue_rcu_work(system_dfl_wq, &index->rcu_work);
}

key_gc_flush() only waits for rcu_barrier(), which finishes as soon as
rcu_work_rcufn() queues the work onto system_dfl_wq, before
keyring_index_free_work() runs.  If key_gc_flush() sees
type->gc_pending =3D=3D 0 (or an incomplete count) and returns early,
flush_work(&cifs_cache_clear_work) in sesInfoFree() returns while cleared
keys are still alive, so once keys pin their key-type module an immediate
rmmod cifs after unmount can fail with -EBUSY.

[ ... ]

> diff --git a/fs/smb/client/misc.c b/fs/smb/client/misc.c
> index a0e7818d3c8d0..38b6758a97c54 100644
> --- a/fs/smb/client/misc.c
> +++ b/fs/smb/client/misc.c

[ ... ]

> @@ -86,10 +93,31 @@ sesInfoAlloc(void)
>  		spin_lock_init(&ret_buf->chan_lock);
>  		get_random_bytes(&ret_buf->enc_nonce_high,
>  				 sizeof(ret_buf->enc_nonce_high));
> +
> +		mutex_lock(&cifs_session_mutex);
> +		atomic_inc(&sesInfoAllocCount);
> +		mutex_unlock(&cifs_session_mutex);
>  	}
>  	return ret_buf;
>  }
> =20
> +static void
> +cifs_cache_clear_workfn(struct work_struct *work)
> +{
> +	mutex_lock(&cifs_session_mutex);
> +	if (!atomic_read(&sesInfoAllocCount)) {
> +		cifs_idmap_clear_cache();
> +		cifs_spnego_clear_cache();
> +	}
> +	mutex_unlock(&cifs_session_mutex);
> +}

[Severity: Medium]
Does cifs_cache_clear_workfn() need to hold cifs_session_mutex across the
key_gc_flush() calls?

sesInfoAlloc() now acquires cifs_session_mutex on every new session
allocation, so holding it across both key_gc_flush() calls stalls
concurrent mounts (even unrelated ones) behind up to two rcu_barrier()
and two synchronize_rcu() waits, global key_gc_flush_lock/key_gc_lock
contention, and key_serial_tree scans.

cifs_session_mutex is only needed around the !atomic_read(&sesInfoAllocCoun=
t)
check and the keyring_clear() calls; key_gc_flush() only reaps keys that
are already unlinked and can run after releasing the mutex.

[ ... ]

> @@ -117,6 +144,14 @@ sesInfoFree(struct cifs_ses *buf_to_free)
>  		kref_put(&iface->refcount, release_iface);
>  	spin_unlock(&buf_to_free->iface_lock);
>  	kfree_sensitive(buf_to_free);
> +
> +	if (atomic_dec_and_test(&sesInfoAllocCount)) {
> +		schedule_work(&cifs_cache_clear_work);
> +		if (!(current->flags &
> +		      (PF_WQ_WORKER | PF_MEMALLOC | PF_MEMALLOC_NOFS |
> +		       PF_MEMALLOC_NOIO)))
> +			flush_work(&cifs_cache_clear_work);
> +	}
>  }

[Severity: Medium]
Should cifs_cache_clear_work be queued on system_long_wq or
system_dfl_long_wq instead of system_percpu_wq?

schedule_work() submits this work item to system_percpu_wq, even though it
runs multiple global RCU barriers and takes global key GC mutexes, which
conflicts with the system_percpu_wq guidance in include/linux/workqueue.h
against queueing long-blocking work there.

Also, cifs_cache_clear_workfn() runs cifs_idmap_clear_cache() through its
full key_gc_flush() before clearing the SPNEGO keyring, preventing the two
keyrings' RCU grace periods from overlapping and doubling the synchronous
teardown wait here when both caches are populated.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212225653.4053=
928-1-jarkko@kernel.org?part=3D6
