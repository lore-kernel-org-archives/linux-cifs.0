Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797418298;
	b=waqavcJ4vMXG1tEHIfvAvO/0FlhL1GVyR+lAv6jcf+IWQTJ7DOwchVfELjwlTKhj73+/
	 E2LgRd9vZ0fZg4sVYzTBjkkfvjIxDdSEB4Cn9rcJtYD6NnuQa9svn5F4JyT/c9hVihgPZ
	 5Eb0tdvW9OOXyFfCxV6d0Y1KlEioA8valEFVBmRZSNfWisRvtE0zIfOAWctOp+47XcJDb
	 ztY3omczzkLmZdO5Cn0eXLdefRx4w4YLqx9gX6Aew7uW7vUV2tJirwln+d7R4YB7hq2Ws
	 en0RlJBQi2b89Vm+f+jNF2pb2trDwbC+Meq0SnFUaksrbOHR+CGSbbK2QjY3e0CM3ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797418298;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=8vzqIGfS+nYU3p9c6B70uBMTA4JTigky9suXR2XdArk=;
	b=b5psq2+7Vs/k77y4nMmk7LiCsTpjlMeq9dBLHxZrF2RzEju1k3AFOTtBfprvAZdz9DvK
	 u0MnglZdqsQL+FKvGjhN8AfvbQI6RCrP7iIsUWObpYBfYOe94zpxrSB9tNOt1frNsUyNF
	 pswo72IxKH0htiziOdL399nVjFjDrIKxZnyFAVWu3M8o33JsxNH7JC1yIbvOeRbD0ZM6v
	 HkG29k2uFd+Wa12nDA/V5DQBH9OZJ2clpzuy6izpm6/r40rsIW13ubNXuHhVQr9v1TuAE
	 pJOy2+BFHIQz3zTMZz/uJzIiZ8jwJ4GQWco7Zyvgua4byN2jqzjCG1QeS6qWocCmRQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ta2Q+uxF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7782606A320
	for <linux-cifs@vger.kernel.org>; Wed, 16 Dec 2026 10:51:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ta2Q+uxF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7B43B1F01567;
	Wed, 16 Dec 2026 10:51:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797418297;
	bh=8vzqIGfS+nYU3p9c6B70uBMTA4JTigky9suXR2XdArk=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=Ta2Q+uxFNMNECmWHF4Kcv7Uuwk0SE1EGXsmjmVN6QtGX/f+z1BUA0j++S3yBdlAQM
	 dKhEPoOeBZUw9ivbQQGveNyVLrTvCUdcEzp5o7N8CAiFMjwcF3tyVqDvQ4arTrxCV7
	 vXHj3DRNyr+1vYX70vql1TVIlQsAR2yaQj6MVnfjPPc1ZEQyQ63Efb/cOR0dVwEw13
	 BgnhokHxjqxq/zLfvZN/rUyR4AEcSs3yuanWikz5CspRjfJsgzrSntINRYWUrLYzk+
	 y09lXdPP38TzVvCR/PHX42MxzL2QoG3g4GG3j++t3RQRSYjZdsC6em8K8/naSAfq/U
	 n32YwK3JHErfw==
Message-ID: <sashiko-outbox-272801@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 09/23] smb: client: wait for pending mids instead of
 sleeping 46 seconds
Reply-To: sashiko-reviews@lists.linux.dev
To: "Stefan Metzmacher" <metze@samba.org>, linux-cifs@vger.kernel.org
In-Reply-To: <fa8a36607d6934f37e8fd3bbadd8fa287f3dcbd6.1797416283.git.metze@samba.org>
References: <cover.1797416283.git.metze@samba.org>
 <fa8a36607d6934f37e8fd3bbadd8fa287f3dcbd6.1797416283.git.metze@samba.org>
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
Date: Wed, 16 Dec 2026 10:51:37 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] smb: client: lockless list_empty_careful() on pending_mid_q
  during exit
- [Low] smb: client: unmarked tcpStatus stores race with lockless
  READ_ONCE()
--

commit c75f8fb82944bae2d815d470d2242b00087ace4b
Author: Stefan Metzmacher <metze@samba.org>

smb: client: wait for pending mids instead of sleeping 46 seconds

This commit replaces the fixed 46-second msleep() in clean_demultiplex_info=
()
with wait_event_timeout() on server->response_q for server->pending_mid_q to
empty, waking it from mid removal paths when the server is exiting.

> diff --git a/fs/smb/client/connect.c b/fs/smb/client/connect.c
> index 22f4d256445d9..5653644aa2740 100644
> --- a/fs/smb/client/connect.c
> +++ b/fs/smb/client/connect.c

[ ... ]

> @@ -1211,7 +1209,9 @@ clean_demultiplex_info(struct TCP_Server_Info *serv=
er)
>  		 * response and going ahead and killing cifsd.
>  		 */
>  		cifs_dbg(FYI, "Wait for exit from demultiplex thread\n");
> -		msleep(46000);
> +		wait_event_timeout(server->response_q,
> +				   list_empty_careful(&server->pending_mid_q),
> +				   46 * HZ);
>  		/*
>  		 * If threads still have not exited they are probably never
>  		 * coming home not much else we can do but free the memory.

[Severity: Low]
Is lockless list_empty_careful() safe to use on server->pending_mid_q here?

list_empty_careful() is only safe when list_del_init() is the sole
concurrent mutation, but senders like smb2_get_mid_entry() still call
list_add_tail() under server->mid_queue_lock while clean_demultiplex_info()
waits.

__list_add() and __list_del() also write pending_mid_q.prev with plain
stores, racing with READ_ONCE(head->prev) in list_empty_careful() under
KCSAN.

Checking list_empty(&server->pending_mid_q) under server->mid_queue_lock
in a helper would avoid both issues and drop the unconditional smp_mb() in
cifs_wake_up_mid_queue_empty_locked() on every mid removal.

[ ... ]

> diff --git a/fs/smb/client/transport.c b/fs/smb/client/transport.c
> index 3c5d67e12499b..558bb944cca86 100644
> --- a/fs/smb/client/transport.c
> +++ b/fs/smb/client/transport.c
> @@ -120,6 +120,28 @@ void __release_mid(struct TCP_Server_Info *server, s=
truct mid_q_entry *midEntry)
>  	cifs_tcp_server_put(server);
>  }
> =20
> +/*
> + * clean_demultiplex_info() waits for the pending mids to
> + * be removed once the server is exiting.
> + */
> +void
> +cifs_wake_up_mid_queue_empty_locked(struct TCP_Server_Info *server)
> +{
> +	lockdep_assert_held(&server->mid_queue_lock);
> +
> +	/*
> +	 * Order the removal of the mid before reading tcpStatus,
> +	 * clean_demultiplex_info() sets CifsExiting before it checks
> +	 * pending_mid_q in wait_event_timeout(), which has the barrier
> +	 * on its side, otherwise both may see the old values and it
> +	 * would wait the full time.
> +	 */
> +	smp_mb();
> +	if (READ_ONCE(server->tcpStatus) =3D=3D CifsExiting &&
> +	    list_empty(&server->pending_mid_q))
> +		wake_up_all(&server->response_q);
> +}

[Severity: Low]
Does READ_ONCE(server->tcpStatus) race with unmarked writes to
server->tcpStatus?

cifs_wake_up_mid_queue_empty_locked() reads server->tcpStatus under
server->mid_queue_lock, while writers such as clean_demultiplex_info() and
cifs_put_tcp_session() update it under server->srv_lock with plain
assignments.

With no shared lock, pairing READ_ONCE() with plain stores causes a KCSAN
data race.  Converting the server->tcpStatus stores to WRITE_ONCE() would
close it.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797416283.gi=
t.metze@samba.org?part=3D9
