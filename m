Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797202899;
	b=Uh1eoyo+piX5CHvWiR+xzsw8ykLSsedjyppeHrNNfonf6LAor0UN4ZRqOf9smVzNHZMT
	 bleqrYyOfiEbp1l8Fc+xd07iO6W34EkTgtql5SdvWNrG5CGrxgSzPEmXCRvr3C74Uu8Jm
	 EH7Lt1h17BqOXtgnR+W8ZwJ3TyQRuphQD8G8VRkQ3wwOQi/U3xJxIyZ64Z+OqdO+d3p+W
	 5o89hHV+1QWb52/dgTJeynxoNAYagtZQhmG9gy6I0/2ClnquT1oPdZGZKs4E3zedlJAMj
	 RjYKh/V3VeMrrt6653Igwf3ajto1biasBzrz5ADZJ/sLq+X/VL4yY7AuuAleE4oj+Xg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797202899;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=n+VI+SB73XDFJSXaA25IWuS5gIVYYEKkrJEqL6DlR4g=;
	b=s9R9TvqL5tNMGGi4N2eKos7kNQmBTYaeFW3vC34sziTTazpamrtVj/u/fLbNrLi4JorO
	 dHSn7n+iT9q0fPk11ILvYtYoJgNencGK6lQ+QznCyNRhT0SwUgrwY7mPTzHvuogkFFTwD
	 3fBSC0Pc6RmPlOS6RRTbzPbGqvQIV70RkGW2axDDyoz8iEMen3tVd8BFMqofc5J4qp8Eo
	 nyQMenwwVHKqknSjC2xdP5PgD8+tpDsqp37L20m+4uNPVjFCnhJCojLaIDF9+jwzWmZRm
	 sAXeaJwQIppW/G8gtWSRvIEqbEDj+k+51ggrVmwyfigguzZyYYOV8NDUn054OR6PncQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fBkyVaNn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12F48606A330;
	Sun, 13 Dec 2026 23:01:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fBkyVaNn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 138671F01562;
	Sun, 13 Dec 2026 23:01:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797202898;
	bh=n+VI+SB73XDFJSXaA25IWuS5gIVYYEKkrJEqL6DlR4g=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fBkyVaNnmhsLlOh208zymn79FZH/u8RF0ML+Wb3ExVYGW9arhowrTl6aKJ9t1T2Bk
	 aUitqfBuf17wRIcOFOKsbsV5rddn3AM7rRbJWfBud7M0BFjL91Hmcm38ercAWGR9Zp
	 McM3Tr5MpQdEkPh6BgWKNFu5UcHBzzHPORSFM0n729sPtE1AiX3/HCF9R5zac1LkK6
	 b8YBX+H2HVgeNYSZhGGUWVNeWTSfz1OqAYmE18EA9QUPl5GuBU6GqtQuio9CbwBbAe
	 ELqyS7JaCDTw2estvIpNroXeySbMvHSHOe4oiZR1bBdVZNR3kjPKfcWOSqCsnvgvBD
	 +Y7osW7AHicBw==
Message-ID: <sashiko-outbox-267408@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 14/14] KEYS: Remove key_type_dead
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
In-Reply-To: <20261212225653.4053928-15-jarkko@kernel.org>
References: <20261212225653.4053928-1-jarkko@kernel.org>
 <20261212225653.4053928-15-jarkko@kernel.org>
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
Date: Sun, 13 Dec 2026 23:01:36 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] keys: UAF on module init unwind after removing key_type_dead
- [Low] keys: stale Dead flag and restriction docs in core.rst
--

commit 8453250ca2b4619d5cad07108d9c6cc9a4ad0b8c
Author: Jarkko Sakkinen <jarkko@kernel.org>

KEYS: Remove key_type_dead

This patch removes key_type_dead, KEY_FLAG_DEAD, and the dead-keytype
reaping paths from the key garbage collector, relying on module pinning
by live keys and keyring restrictions instead.

> diff --git a/Documentation/security/keys/core.rst b/Documentation/securit=
y/keys/core.rst
> index a60b2f725a0b3..d21c178a51ae2 100644
> --- a/Documentation/security/keys/core.rst
> +++ b/Documentation/security/keys/core.rst
[ ... ]
> @@ -1289,9 +1285,9 @@ payload contents" for more information.
>      the function that will be called each time an attempt is made to lin=
k a
>      key into the new keyring.  The structure may also contain a key poin=
ter
>      and an associated key type.  The function is called to check whether=
 a key
> -    may be added into the keyring or not.  The key type is used by the g=
arbage
> -    collector to clean up function or data pointers in this structure if=
 the
> -    given key type is unregistered.  Callers of key_create_or_update() w=
ithin
> +    may be added into the keyring or not.  If an associated key type is =
set, its
> +    owning module is pinned for the lifetime of the restriction.  Caller=
s of
> +    key_create_or_update() within

[Severity: Low]
Should the other two references to dead keys and unregistered restriction
key types in Documentation/security/keys/core.rst be updated as well?

The /proc/keys flags table still lists "D  Dead" even though
KEY_FLAG_DEAD was removed and proc_keys_show() now unconditionally prints
'-' in that column.  The KEYCTL_RESTRICT_KEYRING section also still
states that unregistering the requested key type blocks adding further
keys, which contradicts the module-pinning behavior documented here.

[ ... ]

> diff --git a/security/keys/key.c b/security/keys/key.c
> index a6ac676da4bd4..d3b73ebbfedee 100644
> --- a/security/keys/key.c
> +++ b/security/keys/key.c
[ ... ]
> @@ -1371,18 +1305,19 @@ EXPORT_SYMBOL(__register_key_type);
>   * unregister_key_type - Unregister a type of key.
>   * @ktype: The key type.
>   *
> - * Unregister a key type and mark all the extant keys of this type as de=
ad.
> - * Those keys of this type are then destroyed to get rid of their payloa=
ds and
> - * they and their links will be garbage collected as soon as possible.
> + * Unregister a key type.
>   */
>  void unregister_key_type(struct key_type *ktype)
>  {
> +	/* GC drops the module reference before decrementing nr_keys. */
> +	if (atomic_read_acquire(&ktype->nr_keys))
> +		synchronize_rcu();
> +
>  	down_write(&key_types_sem);
> +	WARN_ON_ONCE(atomic_read(&ktype->nr_keys));
>  	list_del_init(&ktype->link);
> -	downgrade_write(&key_types_sem);
> -	key_gc_keytype(ktype);
>  	pr_notice("Key type %s unregistered\n", ktype->name);
> -	up_read(&key_types_sem);
> +	up_write(&key_types_sem);
>  }
>  EXPORT_SYMBOL(unregister_key_type);

[Severity: High]
Can unregister_key_type() leave live or GC-pending keys pointing to a
freed struct key_type and module when a module_init() fails and unwinds?

During do_init_module(), module_is_live() is true for MODULE_STATE_COMING,
so try_module_get() in key_alloc() succeeds once register_key_type() runs.
If a later init step fails (e.g. nfsiod_start() in init_nfs_fs()),
do_init_module() ignores mod->refcnt and calls free_module():

CPU0 (modprobe)                     CPU1 (unprivileged user / kworker)
do_init_module() [MODULE_STATE_COMING]
  init_nfs_fs()
    nfs_register_key_type()
                                    add_key() -> key_alloc()
                                      try_module_get(type->owner) [succeeds]
    nfsiod_start() -> error
    nfs_unregister_key_type()
      unregister_key_type()
        WARN_ON_ONCE(nr_keys)
        list_del_init(&ktype->link)
  free_module(mod)
                                    key_gc_unused_keys()
                                      type->destroy(key)  <-- use-after-free

Any later access via /proc/keys, keyctl(), or key_gc_unused_keys() then
jumps into freed module text and writes to freed nr_keys, gc_pending, and
mod->refcnt fields.

In addition, unregister_key_type() checks nr_keys and calls
synchronize_rcu() before taking key_types_sem and unlinking ktype, so a
concurrent key_alloc() can still succeed before the write lock is
acquired; it also does not flush GC-pending keys on key_gc_wq.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212225653.4053=
928-1-jarkko@kernel.org?part=3D14
