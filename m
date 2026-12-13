Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797180042;
	b=25gJgaFGbD5qY0ECFBT7sxySsktlzJp32xRQKitGvnUHAw2x+Gy702aqmXEdhLSk+r6V
	 cN2ZgbR6PMZ/lYwweVMLNTt3qYPzWw9D047NN0mPWKppceFkZVek2/M3QCUBvJoR045W1
	 IZTCjzGRlxFnx5EnBwQauMNWwXg1MMS6UIdTiqf1CJ5J0AtFTlQ+r/O3ELrbiI42jox6R
	 GX4FxO09vUh0N39oUq/0OQWR+Uh1fRhGjXLeoRHxy2USQOVTIM8KgqPdOPKVH0VrhSLGb
	 BZe4bncU25VeOBKSaXnmZfEUzz4X5nsRe91quXwfyvNMvrCRfzx+mbQKNa7bX/vbR3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797180042;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=muDlhXN5lrrHoDVRcPeBkm9U4g57NR6oWIbrFFpwVKE=;
	b=G8I0JrFm6vKx+D2clXxr30slX/7zUqlM2Cz81p4knNPsRsOIOreGFxlUpqCWDo8a+kb3
	 sk+6xPCJ5IovMu7a+vZlFYsOoEf1XPF5lSeP+nFnUkRVImS2Y+of1rxX16zAGU9hekh66
	 dE03+8hNSukKLy+1Ljr7VFmfzJITQQ+dKrmD/l/Hm7poEsq6VIj53YuTIbg/Ln82pqo1R
	 TmUw4vtFC1hOz03qf/o/8CvjU93lWz/F+EwJfA2DUtJrkLbaVhm04CC3bB9yE630FEnw2
	 rtjfeEqjk0ctMsf4/Cr3bTVm7LyFNzd0QFLq0DT9pRnz8OyHS+CQhMFVIpeobPTUnXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="nG6E+/Jn";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9584B606A31D
	for <linux-cifs@vger.kernel.org>; Sun, 13 Dec 2026 16:40:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nG6E+/Jn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5DAF71F01562;
	Sun, 13 Dec 2026 16:40:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797180042;
	bh=muDlhXN5lrrHoDVRcPeBkm9U4g57NR6oWIbrFFpwVKE=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=nG6E+/JnB+fXmzPEtwSo7JYeKbc2HDi9MzCdUQEWv1iazliLzztpGsmiR8GsR6mz4
	 tYL5o3J6nR7G6kR+OP9WAUfo6CXXlRbE3WYy20RZ1Mt/waTWa+R3MuCh1Z5I1gRJfK
	 rkDddfEoaSjYPmyto4cYFORWvgKFKs7KJdc9zy3Q4tICG0kVF9K+l4Mr+Sc7GmkN7C
	 j29WR0UaHnyqiGwfihJuTyz+KWJBlVR1+vJPUndLeDFwLhkxdwtS/AbxOH04qFwuzO
	 GwyfhLVlrnLscrGuijnHa1HMTm6IyVBqcCKOF/d3QKPPvW5uYttJXDjdRtjXTMOfGW
	 2xzxNiMxI97Zg==
Message-ID: <sashiko-outbox-266976@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 12/12] smb: client: don't drop own exclusive lock
 when testing for conflicts
Reply-To: sashiko-reviews@lists.linux.dev
To: "Paulo Alcantara" <pc@manguebit.org>, linux-cifs@vger.kernel.org
In-Reply-To: <20261213161520.1603884-13-pc@manguebit.org>
References: <20261213161520.1603884-1-pc@manguebit.org>
 <20261213161520.1603884-13-pc@manguebit.org>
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
Date: Sun, 13 Dec 2026 16:40:42 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] smb: client: cifs_getlk() lock_sem write hold deadlocks oplock
  break
- [Medium] smb: client: cifs_getlk() races with durable reconnect and
  fid updates
- [Medium] smb: client: cifs_getlk() polling lock_sem write hold stalls
  inode I/O
- [Medium] smb: excl_lock_same_range() ignores tcon->need_reconnect on
  disconnect
--

commit b7ad9861b5d83a9df3b33715b56d4895b41f8562
Author: Paulo Alcantara <pc@manguebit.org>

smb: client: don't drop own exclusive lock when testing for conflicts

This commit skips the server lock probe in cifs_getlk() when the current
open already holds an exclusive lock on the same range, and holds
cinode->lock_sem for writing across cifs_lock_test() and the server
probes.

> diff --git a/fs/smb/client/file.c b/fs/smb/client/file.c
> index d842e26e9a1bf..158a3701d1d08 100644
> --- a/fs/smb/client/file.c
> +++ b/fs/smb/client/file.c
> @@ -2320,6 +2320,22 @@ cifs_find_lock_conflict(struct cifsFileInfo *cfile=
, __u64 offset, __u64 length,
>  	return rc;
>  }
> =20
> +static bool excl_lock_same_range(struct cifsFileInfo *cfile, __u64 offse=
t,
> +				 __u64 length, __u32 shared_type)
> +{
> +	struct cifsLockInfo *li;
> +
> +	if (READ_ONCE(cfile->invalidHandle))
> +		return false;
> +	list_for_each_entry(li, &cfile->llist->locks, llist) {
> +		if (li->offset =3D=3D offset && li->length =3D=3D length &&
> +		    !(li->type & shared_type) && !li->pending &&
> +		    cifs_lock_held(cfile, li))
> +			return true;
> +	}
> +	return false;
> +}

[Severity: Medium]
Should excl_lock_same_range() also check tcon->need_reconnect?

When a connection drops, cifs_mark_tcp_ses_conns_for_reconnect() sets
tcon->need_reconnect, while cfile->invalidHandle is only set later when
smb2_reconnect() or cifs_reconnect_tcon() finishes session setup and
calls cifs_mark_open_files_invalid().

During that window, excl_lock_same_range() returns true and cifs_getlk()
reports F_UNLCK without probing, even if the server already closed the
non-durable handle and granted a conflicting lock to another client.

[ ... ]

> @@ -3069,9 +3086,10 @@ cifs_getlk(struct file *file, struct file_lock *fl=
ock, __u32 type,
>  	}
>  #endif /* CONFIG_CIFS_ALLOW_INSECURE_LEGACY */
> =20
> +	cifs_down_write(&cinode->lock_sem);
>  	rc =3D cifs_lock_test(cfile, flock->fl_start, length, type, flock);
>  	if (!rc)
> -		return rc;
> +		goto out;
> =20
>  	/* BB we could chain these into one lock request BB */
>  	rc =3D server->ops->mand_lock(xid, cfile, flock->fl_start, length, type,

[Severity: High]
Can holding cinode->lock_sem for writing across server->ops->mand_lock()
deadlock with cifs_oplock_break()?

Under a Read or Read+Handle lease, cinode->can_cache_brlcks is false, so
cifs_getlk() sends mand_lock() while holding cinode->lock_sem for
writing.

When the server breaks a lease or oplock and waits for client
acknowledgment before replying (as ksmbd's smb2_lock() ->
smb_break_all_oplock() does), cifs_oplock_break() must acquire
cinode->lock_sem in cifs_has_mand_locks() or cifs_push_locks() before
sending oplock_response():

CPU0                                cifsoplockd_wq
cifs_getlk()
  cifs_down_write(&cinode->lock_sem)
  server->ops->mand_lock()
    ... waits for SMB2_LOCK reply
    (server waits for break ack)
                                    cifs_oplock_break()
                                      cifs_push_locks()
                                        cifs_down_write(&cinode->lock_sem)
                                          <-- deadlock until server timeout

Both sides stall until the server's break timeout expires, blocking
cifsoplockd_wq and hanging all concurrent readers, writers, and opens on
that inode in cinode->lock_sem waits.

[Severity: Medium]
Does cifs_getlk() still risk dropping a durable or persistent handle's
exclusive lock if cifs_reopen_file() runs concurrently?

Unlike cifs_lock_send() and cifs_lock_release(), cifs_getlk() does not
hold cfile->fh_mutex.  For a durable or persistent handle reconnect,
add_durable_reconnect_v2_context() clears oparms->reconnect, so
cifs_reopen_file() clears cfile->invalidHandle under cfile->fh_mutex and
skips cifs_relock_file() without acquiring cinode->lock_sem:

CPU0                                CPU1
cifs_getlk()
  cifs_down_write(&cinode->lock_sem)
  excl_lock_same_range()
    cfile->invalidHandle =3D=3D true
    -> returns false
                                    cifs_reopen_file()
                                      mutex_lock(&cfile->fh_mutex)
                                      SMB2_open()  (durable reconnect)
                                      cfile->invalidHandle =3D false
                                      mutex_unlock(&cfile->fh_mutex)
  server->ops->mand_lock(lock)
    -> stacks on preserved excl lock
  server->ops->mand_lock(unlock)
    <-- drops own exclusive lock

The shared probe stacks on the server's preserved exclusive lock and the
unlock drops that exclusive lock while leaking the shared probe lock.

Separately, calling smb2_mand_lock() without cfile->fh_mutex reads
cfile->fid.persistent_fid and cfile->fid.volatile_fid concurrently with
SMB2_open() updating them, risking a torn fid pair or handle change
between the lock and unlock probes.

[Severity: Medium]
Will taking cifs_down_write(&cinode->lock_sem) unconditionally and
holding it across the mand_lock() RPCs introduce latency stalls and
inode-wide contention on shared files?

cifs_down_write() polls with down_write_trylock() and msleep(10) without
queueing on the rwsem.  Even purely local F_GETLK queries (cached locks,
local conflicts, or excl_lock_same_range() hits) now hit 10 ms sleeps
and can be starved by overlapping down_read(&cinode->lock_sem) callers
in cifs_strict_readv() and cifs_writev().

When a server probe is needed, holding cinode->lock_sem exclusively
across up to three synchronous mand_lock() network round-trips blocks
all concurrent reads, writes, opens, closes, and lock operations on that
inode for the duration of the RPCs.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213161520.1603=
884-1-pc@manguebit.org?part=3D12
