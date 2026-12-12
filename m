Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797089589;
	b=2zmdWdYgSMK5uamNTv2G0CiVy0uQYwXW+BrHZ0b8ss5aaciNy4Jpie9ONa2V5Es1xPoa
	 jB33t9WWEGy+xC0MF83DI22E7eBwvQHUeG4y5WeAA6Iqwalnj9xDGE0XkW4lCpnhXVmvr
	 gxj8nenLtdqceBKgbX/Dfg6TQDTk7NsSZv57k7ogoXGy21fb9qFn7GRHTx/CeDzDjZlIo
	 edi2WVhIdIhyS+Gqnot1eXz4+1500qJdVxksgFg79gJWTT8KXGo+O4pTPVcGLrYfVyHK8
	 F9ZgLUTMRSbT+DcUMK8P8eoJJg+12DULolYik6F3X5etxa5+rNg43Ss/Axy2h0mWLYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797089589;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=g6+HXxmWLo3xsZZvakEN62vPZlKsaDxjsQm4UH1JqDg=;
	b=TiDfpXFHvASqQun92vw0sKD29CC3dFcCW6eYyQ3P5y/GklyZvCxwANyfzpi94BUd578q
	 VLdFvNuh73SFtn9aNvCaf4BDHOemuMmY1+YRp+CCWJ3KJKAvx3cddkC4jhZoG5BtZw1Ms
	 /W5zV5ShO17Uqb1EYutGflNreHeHgJxiC1CBYJ/f9WYIsWgTqYOkrTGylTLGnmQQQ63a4
	 L3tNeQhI1/QcEnabOzAMdXZvwgm4+4CxNd14BOJvyb9yLLmd4szlbYR7zUvo2wmWSaQxH
	 GWfHz2wrKyWIs4XJOgib57FJgWzWcly2a34B9AeIMczit1qQEal3+KlkY+KqDryp/Dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QPDP9n7A;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8D66606A31A
	for <linux-cifs@vger.kernel.org>; Sat, 12 Dec 2026 15:33:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QPDP9n7A
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3C1AF1F00936;
	Sat, 12 Dec 2026 15:33:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797089589;
	bh=g6+HXxmWLo3xsZZvakEN62vPZlKsaDxjsQm4UH1JqDg=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=QPDP9n7A3NcG3AywBPaPAGyj4Fj99O3bTRDYwJyi0JOBlF4LG9k17LZUDMFsWah9f
	 RdllGtzvGCiUIPhvLb31G2yEj1o0g5PEIqLiKz9/in0sZbkkjwFfyg9LNFjK+6ZZZ3
	 bfn7H7WGCm6v8qghqHsSPeuf5I56diTqiZcaaZfKghHcjVwRf/fvKlyvcY8nHYYGrD
	 B3g6tEhk7xVYa7As8k3CkxmEtRaJcqQEjapQ++751BzNFCmjdt+bpQWkoDL8f7HhjU
	 TRPBgyQRxmQfWtY7N1aWSM/ufrfHZlpKit5BU9rb0YWvtWWfijjKMu+Mie8vzYUpoA
	 fBAu3i/qvhx/Q==
Message-ID: <sashiko-outbox-265738@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 09/12] smb: client: compare lock owners in byte-range
 lock conflict checks
Reply-To: sashiko-reviews@lists.linux.dev
To: "Paulo Alcantara" <pc@manguebit.org>, linux-cifs@vger.kernel.org
In-Reply-To: <20261212150610.1422288-10-pc@manguebit.org>
References: <20261212150610.1422288-1-pc@manguebit.org>
 <20261212150610.1422288-10-pc@manguebit.org>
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
Date: Sat, 12 Dec 2026 15:33:08 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] smb: client: may_stack_lock() ignores pid mismatch for SMB1
  mandatory locks
--

commit accf82804e23ebf0acfd326ab84643f3be8a5e5b
Author: Paulo Alcantara <pc@manguebit.org>

smb: client: compare lock owners in byte-range lock conflict checks

This commit passes the lock owner into cifs_find_lock_conflict() and
compares lock owners instead of fids and tgids when checking byte-range
lock conflicts, while still allowing a shared lock to stack across flock
and POSIX/OFD locks on the same handle in the same process.

> diff --git a/fs/smb/client/file.c b/fs/smb/client/file.c
> index b4f3fd9a3d027..10390c7c3d35e 100644
> --- a/fs/smb/client/file.c
> +++ b/fs/smb/client/file.c
> @@ -2219,11 +2219,20 @@ cifs_del_lock_waiters(struct cifsLockInfo *lock)
>  #define CIFS_READ_OP	1
>  #define CIFS_WRITE_OP	2
> =20
> +static inline bool may_stack_lock(struct cifsLockInfo *li, fl_owner_t ow=
ner,
> +				  __u16 flags, int rw_check)
> +{
> +	if (rw_check !=3D CIFS_LOCK_OP)
> +		return current->tgid =3D=3D li->pid;
> +	return li->owner =3D=3D owner ||
> +	       (((li->flags ^ flags) & FL_FLOCK) && li->pid =3D=3D current->tgi=
d);
> +}

[Severity: Medium]
Can dropping the pid check when li->owner =3D=3D owner desynchronize cached
SMB1 mandatory locks from the server?

On SMB1 mounts using mandatory byte-range locks, lock ownership on the
wire is keyed by (Fid, Pid) via li->pid in cifs_push_mandatory_locks()
and cifs_unlock_range().

With an exclusive oplock (can_cache_brlcks), a process can take
flock(LOCK_EX), fork() so the child shares the same fl_owner_t, and have
the child take flock(LOCK_SH).  may_stack_lock() now lets
cifs_lock_add_if() cache both locks under different pids.

On a later oplock break or reconnect, cifs_push_mandatory_locks() pushes
the parent's exclusive lock first and the child's shared lock second.
The SMB1 server rejects the child's shared lock because another pid
holds the exclusive lock, yet the entry stays in cfile->llist->locks.

When the file is later unlocked, cifs_unlock_range() tries to unlock
that unpushed lock, gets a server error, moves the phantom entry back
onto cfile->llist->locks, and returns the error to cifs_setlk(),
leaving the VFS lock and phantom entry stuck until the file is closed.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212150610.1422=
288-1-pc@manguebit.org?part=3D9
