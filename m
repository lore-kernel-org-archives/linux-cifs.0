Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797360850;
	b=rWB3Y/5conhTgUZ85nozeb0V10H1tMovfZ1W1ujsMoIjN5seZc/y9/aK4XVLrblNNA4v
	 KsT3CeRvUq3HxKTHqoltaA3Aq026o+FOLuJV2rGPV20Jzpq5CnEi3Wi6vM5GLXLdqWNtz
	 dtIXga6N7MMQeEdmsZY41aecBavPbFZT4PSMSyMJllyo6LM2TywIXzrKYsYRHqLwh6Hca
	 zzLDvJZt8I05uKB/3DvcF99u6sfztJAuNWRER++yEh+LaqHaxooowG+dFX+rMWKGPk4hG
	 tWi40p6hmeit0suQoBpXYI73agbMw/mcwiYUvX9ZRgCtXIZEkJ0ffI4b7O+IBq5vb0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797360850;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=nraHbiLnVHBNFXeuFFf2fBBW3af8SaYn/Xh96GJtAdk=;
	b=WLUOI9s2h936+W0oYuDzrV4Ep8txrfwqy8fi1p7CgsOuN6b2seC9jm2kfsrbxKKMXTYZ
	 5WotU0HnnSZevjoH0l11qeVZjLBeDXksfSOq9ZPUYBto9DnJ5doB0xPRU/4Jx6Ut1MR0l
	 /5vGJdSiyB83T9309U1INHauFd6BHNPE32UxwHkLOCDMvawE2iOeBszOrawrvZfRUQU3O
	 tE4IP6rA6d8d3cD+ul4j2NdE+tK0cZNTW76B8o70Hhy3GCOPvBEnYWE2Y1z0waSgNCM2G
	 D2iTIJ16D3roJaWSqx8EP2JFTrJ2PA2w6AgzzQ5DrBteoJnBbRdbM8szy6ATaROFR1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lle9g0PE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0642606A31D
	for <linux-cifs@vger.kernel.org>; Tue, 15 Dec 2026 18:54:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lle9g0PE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AA3EB1F00936;
	Tue, 15 Dec 2026 18:54:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797360849;
	bh=nraHbiLnVHBNFXeuFFf2fBBW3af8SaYn/Xh96GJtAdk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lle9g0PExL/82qYnkZoi0y49Itx+Poh/xbntEapqGYnCLbE6kif4a6ZOq+iBWK5a4
	 tyArPsCmm/5rzyE0l1+Y13jliNaGmIjdjWn8+3+gCTylPx8YP+McDNZJo3Gt9wUUh/
	 4yH+z2HhRjRa8648guoc/xDzfxGbIHWsd5Bdmh5ZKHczeu7mjm3wnzbWhArs7n9FwN
	 D4g/ndSKS8ngj6uBue6fKoVY/dN8Zkdbx8g5MSNWSVHhWRgaCd5fomFKf2tQIcmULi
	 tucKiRL2fzMhRYrgknXQBpu5pUo8ZOZL270QeMdka+J+HWOzJl4AWQVs5VYSuLk9R1
	 oCzowx5c1s5cg==
Message-ID: <sashiko-outbox-271282@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ksmbd: give global_ft.lock its own lockdep class
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sasha Levin" <sashal@kernel.org>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261215184623.1475736-1-sashal@kernel.org>
References: <20261215184623.1475736-1-sashal@kernel.org>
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
Date: Tue, 15 Dec 2026 18:54:09 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ksmbd: lockdep_set_class() races with proc_show_files() on
  global_ft.lock
--

commit e902286689fdfde0a7d111bacde713e5550fd0af
Author: Sasha Levin <sashal@kernel.org>

ksmbd: give global_ft.lock its own lockdep class

This commit gives global_ft.lock its own lockdep class during
initialization so lockdep does not report a recursive locking warning
when ksmbd_rebind_replay_fd() nests global_ft.lock inside a session file
table lock.

> diff --git a/fs/smb/server/vfs_cache.c b/fs/smb/server/vfs_cache.c
> index 6d237a304195b..8233c8966f70b 100644
> --- a/fs/smb/server/vfs_cache.c
> +++ b/fs/smb/server/vfs_cache.c
> @@ -2250,11 +2250,23 @@ void ksmbd_close_session_fds(struct ksmbd_work *w=
ork)
> =20
>  int ksmbd_init_global_file_table(void)
>  {
> +	static struct lock_class_key global_ft_lock_key;
> +	int ret;
> +
>  	INIT_DELAYED_WORK(&oplock_break_timer_work, ksmbd_oplock_break_timer);
>  	oplock_break_timer_pending =3D false;
>  	if (create_proc_files())
>  		pr_warn("Unable to create files procfs entry\n");
> -	return ksmbd_init_file_table(&global_ft);
> +	ret =3D ksmbd_init_file_table(&global_ft);
> +	if (ret)
> +		return ret;
> +
> +	/*
> +	 * global_ft.lock may be taken while a session file table lock is
> +	 * held, never the other way around.
> +	 */
> +	lockdep_set_class(&global_ft.lock, &global_ft_lock_key);

[Severity: Low]
Can lockdep_set_class() race with proc_show_files() on
global_ft.lock.dep_map?

create_proc_files() exposes /proc/fs/ksmbd/files before
ksmbd_init_file_table(&global_ft) and lockdep_set_class() run.  Once
rwlock_init() sets the shared static key, lockdep_set_class() updates
dep_map->name and dep_map->key without synchronization:

CPU0                                 CPU1
ksmbd_init_global_file_table()
  create_proc_files()
  ksmbd_init_file_table(&global_ft)
  lockdep_set_class(...)
    lockdep_init_map_type()
      lock->name =3D "&global_ft_lock_key"
                                     proc_show_files()
                                       read_lock(&global_ft.lock)
                                         register_lock_class() <-- torn
      lock->key =3D &global_ft_lock_key

If a concurrent reader opens /proc/fs/ksmbd/files in that window,
lockdep registers the shared ksmbd_init_file_table() key under
"&global_ft_lock_key".  Later session file table lock acquisitions with
the name "&ft->lock" then trigger WARN_ONCE() in look_up_lock_class().

Calling create_proc_files() after ksmbd_init_file_table(&global_ft) and
lockdep_set_class() avoids exposing global_ft.lock before its lockdep
class is set.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215184623.1475=
736-1-sashal@kernel.org?part=3D1
