Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797090066;
	b=0G3XkTaTfir4EnBNCBuKoS07F2CUWleWyoh3BoEphq3WQfJ8pZX/pswUTV5te0AdJhL2
	 Gs/wVO6Cu7I+hxUJRr9fEk4049U7b8SNtNnfll36+21Tgy42iShtg6HojxyoD39oX8E0X
	 EpUzvgLXwmBLXaw/lqJ4208TCJZzPkL2fc8gY2mtawj/raY51WkewwGpF/gV7DHw7aS2k
	 oZ03lYbTyfCEzvbj9aSFUcsh5pmDkXJOyyXeSLCsN9egGTVzzzkEcBJYsvNLfpiF7adO6
	 f7+faQDWnYgM54KQha9uLNuUF7VmNK88v3lGz/5wRz8JBYJ3EP075S2H7eFIYXhOGJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797090066;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=xoi4GTwWtGT+5Ik+qsn528Dq5QcVKdhTWObrrFRG7f8=;
	b=j99YjXzboRBOlPPoIF0HQI5K7/HJKFV68z3sJEE8KBZOYPG9V/JAQLMWlsPZ4jMMRb5f
	 wX36/xE4Nb/y3NoJroJ7Vybl95Vdou8oFZyWlxrwaR6lHgDThB0KopzvajalxWC6YFXH5
	 JRrQ6IF1UHP2AxxOcXz9ln6waEs8+2MxlPiNTdFER+8aODDptUCTADsUHbXIvkqM8Cbux
	 Tm6UmK7uQ80U7tg/6fWuj2afnB0iPULmPQO5ByP/g7LB41kY/syqrrKUf9aIhLX7KL5eu
	 mTnEnQPLaMLNqfTBqm9KQqOoEmtn9pTnuFVzNqktf+TvjJ1VJXSvqCUEAQSDBtkMXRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VMdLKIdL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09A0C606A31D
	for <linux-cifs@vger.kernel.org>; Sat, 12 Dec 2026 15:41:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VMdLKIdL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 819A91F00936;
	Sat, 12 Dec 2026 15:41:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797090065;
	bh=xoi4GTwWtGT+5Ik+qsn528Dq5QcVKdhTWObrrFRG7f8=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=VMdLKIdL9MyWU79xr8Pa0/5gFsA8Z8UKCUtsUBt2Txm59JhAoH44Lu/pil2XzqCsJ
	 sB6bh2ONppLOexuluQLD/yaU/t9tL+AtwLV0RI6mUcIR2wfYgVi86lh72RbQuNivZk
	 DHfc9dbShPnj2NKBiWvu4Z9L1u3k3/uE+lzpA+HYd5BOlTmbQEJoMZqDij7cQwwvfr
	 t7Nu6uYhQtnDvGLOrbJyqRfp3iTWnwNGqnARpMbswLVBBqCesnV5Yg26dtbbvYLvD6
	 nWsoaw/x07ZdNAjbNq2BMsl7jTR3m+/IOikbrusMHfs+U6FD5tGA0eHqzLC1bjAXuy
	 XLDerbjCiT6cQ==
Message-ID: <sashiko-outbox-265748@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 11/12] smb: client: drop the byte-range lock if the
 VFS rejects it
Reply-To: sashiko-reviews@lists.linux.dev
To: "Paulo Alcantara" <pc@manguebit.org>, linux-cifs@vger.kernel.org
In-Reply-To: <20261212150610.1422288-12-pc@manguebit.org>
References: <20261212150610.1422288-1-pc@manguebit.org>
 <20261212150610.1422288-12-pc@manguebit.org>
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
Date: Sat, 12 Dec 2026 15:41:05 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] smb: client: cifs_lock_remove() drops lock tracking on any
  -EIO error
- [Medium] smb: client: expired rejected locks never pruned and keep
  oplocks disabled
- [Medium] smb: client: cifs_lock_find_rejected() ignores
  cfile->invalidHandle
- [Medium] smb: client: race between lock push epoch stamping and
  cifs_reopen_file()
- [Medium] smb: client: cifs_lock_send() holds exclusive fh_mutex across
  lock RPCs
--

commit e77ff20392af70fc529b2f9bf2e17b7cc904efa6
Author: Paulo Alcantara <pc@manguebit.org>

smb: client: drop the byte-range lock if the VFS rejects it

This commit removes the local lock entry and unlocks the range on the server
when locks_lock_file_wait() fails in cifs_setlk(), tracking open generations
so that unlocks only target the open holding the lock.

> diff --git a/fs/smb/client/file.c b/fs/smb/client/file.c
> index 9122ade0c707a..1e26c19b59618 100644
> --- a/fs/smb/client/file.c
> +++ b/fs/smb/client/file.c

[ ... ]

> @@ -2383,6 +2395,23 @@ static void cifs_lock_settle(struct cifsFileInfo *=
cfile,
>  		kfree(lock);
>  }
> =20
> +static struct cifsLockInfo *cifs_lock_find_rejected(struct cifsFileInfo =
*cfile,
> +						    struct cifsLockInfo *lock)
> +{
> +	struct cifsLockInfo *li;
> +
> +	list_for_each_entry(li, &cfile->llist->locks, llist) {
> +		if (li->rejected && li->owner =3D=3D lock->owner &&
> +		    !((li->flags ^ lock->flags) &
> +		      (FL_POSIX | FL_FLOCK | FL_OFDLCK)) &&
> +		    li->offset =3D=3D lock->offset &&
> +		    li->length =3D=3D lock->length && li->type =3D=3D lock->type &&
> +		    cifs_lock_held(cfile, li))
> +			return li;
> +	}
> +	return NULL;
> +}

[ ... ]

> @@ -2402,6 +2431,17 @@ cifs_lock_add_if(struct cifsFileInfo *cfile, struc=
t cifsLockInfo *lock,
>  	exist =3D false;
>  	cifs_down_write(&cinode->lock_sem);
> =20
> +	old =3D cifs_lock_find_rejected(cfile, lock);
> +	if (old) {
> +		lock->pid =3D old->pid;
> +		lock->epoch =3D old->epoch;
> +		list_replace(&old->llist, &lock->llist);
> +		cifs_del_lock_waiters(old);
> +		up_write(&cinode->lock_sem);
> +		kfree(old);
> +		return 0;
> +	}

[Severity: Medium]
Can cifs_lock_find_rejected() match a rejected lock after the handle has be=
en
invalidated?

If cifs_lock_release() fails while cfile->invalidHandle is true (for example
when CIFS_REOPEN_NOWAIT fails during reconnect), cifs_lock_remove() keeps t=
he
entry as rejected with li->epoch still equal to cfile->lock_epoch.  If the
same owner then retries the lock before cfile is reopened, cifs_lock_add_if=
()
returns 0 and cifs_setlk() grants the lock locally without contacting the
server, even though the server may have already closed the handle and dropp=
ed
the lock.

On non-persistent mounts where idle invalidated handles are not automatical=
ly
reopened, cfile->lock_epoch also stays unchanged, so overlapping locks from
other owners or handles fail with -EACCES or poll msleep_interruptible()
indefinitely until I/O reopens cfile or it is closed.

[ ... ]

> @@ -2439,15 +2484,27 @@ cifs_lock_add_if(struct cifsFileInfo *cfile, stru=
ct cifsLockInfo *lock,
>  	return rc;
>  }
> =20
> +static int cifs_lock_send(struct cifsFileInfo *cfile,
> +			  struct cifsLockInfo *lock, unsigned int xid,
> +			  unsigned int *epoch)
> +{
> +	struct TCP_Server_Info *server;
> +
> +	server =3D tlink_tcon(cfile->tlink)->ses->server;
> +	guard(mutex)(&cfile->fh_mutex);
> +	*epoch =3D cfile->lock_epoch;
> +	return server->ops->mand_lock(xid, cfile, lock->offset, lock->length,
> +				      lock->type, 1, 0, false);
> +}

[Severity: Medium]
Does holding cfile->fh_mutex exclusively across mand_lock() serialize
concurrent lock RPCs and stall handle reopens?

The VFS calls cifs_lock() without per-file serialization, so concurrent
non-overlapping lock requests on a shared struct file when brlocks are not
cached now block behind each other for full network round-trips, reconnect
waits, and replay backoffs inside smb2_lockv().  At the same time,
cifs_reopen_writeback() and cifs_reopen_persistent_handles() use
mutex_trylock() on fh_mutex and defer with -EAGAIN whenever a lock RPC is in
flight.

Since cifs_lock_send() only reads cfile->lock_epoch and cfile->fid, using an
rw_semaphore for fh_mutex and taking a read lock here would still exclude
reopens without serializing concurrent lock RPCs.

[ ... ]

> +static void cifs_lock_remove(struct cifsFileInfo *cfile, u64 id)
> +{
> +	struct cifsInodeInfo *cinode =3D CIFS_I(d_inode(cfile->dentry));
> +	struct cifsLockInfo *li;
> +	unsigned int xid;
> +	int rc =3D 0;
> +
> +	xid =3D get_xid();
> +	cifs_down_write(&cinode->lock_sem);
> +	li =3D cifs_lock_find(cfile, id);
> +	if (li && cifs_lock_held(cfile, li)) {
> +		if (lock_range_stacked(cfile, li)) {
> +			rc =3D -EBUSY;
> +		} else {
> +			li->pending =3D true;
> +			up_write(&cinode->lock_sem);
> +			rc =3D cifs_lock_release(cfile, li, xid);
> +			cifs_down_write(&cinode->lock_sem);
> +			if (rc =3D=3D -EIO || rc =3D=3D -ENOLCK)
> +				rc =3D 0;
> +		}
> +	}

[Severity: Medium]
Should cifs_lock_remove() treat every -EIO from cifs_lock_release() as
range-not-locked?

While SMB2 maps STATUS_RANGE_NOT_LOCKED to -EIO, map_smb2_to_linux_error()
also returns -EIO as the default fallback for unmapped server statuses and
client-side transport errors.  On SMB1, ERRnotlocked maps exclusively to
-ENOLCK, so -EIO is always a transport or server error.

Converting an unrelated -EIO to 0 deletes the local entry while the server
still holds the lock, leaving an untracked mandatory lock that local confli=
ct
checks miss and that the owner can no longer unlock or reclaim until the
handle closes or freshly reopens.

> +	if (li && rc) {
> +		li->pending =3D false;
> +		li->rejected =3D true;
> +		cifs_del_lock_waiters(li);
> +	} else if (li) {
> +		list_del(&li->llist);
> +		cifs_del_lock_waiters(li);
> +		kfree(li);
> +	}
> +	up_write(&cinode->lock_sem);
> +	free_xid(xid);
> +}

[Severity: Medium]
Can expired rejected locks linger on cfile->llist->locks and keep read
oplocks disabled?

After a fresh reopen bumps cfile->lock_epoch, rejected entries from an older
epoch are skipped by conflict checks, lock pushes, and
cifs_lock_find_rejected(), and are never pruned until file close (since the
failed lock request gives userspace no reason to unlock the range).  This
also happens immediately here if a concurrent fresh reopen advances
cfile->lock_epoch while cinode->lock_sem is dropped, because the check after
reacquiring lock_sem does not re-verify cifs_lock_held(cfile, li).

Because cifs_has_mand_locks() only checks !list_empty(&cur->locks), any
expired rejected entry forces cifs_new_fileinfo(), cifs_reopen_file(), and
cifs_oplock_break() to strip read oplocks to None for the remaining lifetime
of cfile, and expired entries accumulate on the list.

[ ... ]

> diff --git a/fs/smb/client/smb2file.c b/fs/smb/client/smb2file.c
> index 12027931c0c8a..0684055ef3968 100644
> --- a/fs/smb/client/smb2file.c
> +++ b/fs/smb/client/smb2file.c

[ ... ]

> @@ -390,20 +391,34 @@ smb2_unlock_range(struct cifsFileInfo *cfile, struc=
t file_lock *flock,
>  	return rc;
>  }
> =20
> +static void smb2_locks_pushed(struct cifsFileInfo *cfile,
> +			      struct cifsLockInfo *li, unsigned int num)
> +{
> +	unsigned int epoch =3D READ_ONCE(cfile->lock_epoch);
> +
> +	for (; num; li =3D list_prev_entry(li, llist)) {
> +		if (li->pending || li->rejected)
> +			continue;
> +		WRITE_ONCE(li->epoch, epoch);
> +		num--;
> +	}
> +}
> +
>  static int
>  smb2_push_mand_fdlocks(struct cifs_fid_locks *fdlocks, const unsigned in=
t xid,
>  		       struct smb2_lock_element *buf, unsigned int max_num)
>  {
>  	int rc =3D 0, stored_rc;
>  	struct cifsFileInfo *cfile =3D fdlocks->cfile;
> -	struct cifsLockInfo *li;
> +	struct cifsLockInfo *li, *last;
>  	unsigned int num =3D 0;
>  	struct smb2_lock_element *cur =3D buf;
>  	struct cifs_tcon *tcon =3D tlink_tcon(cfile->tlink);
> =20
>  	list_for_each_entry(li, &fdlocks->locks, llist) {
> -		if (li->pending)
> +		if (li->pending || li->rejected)
>  			continue;
> +		last =3D li;
>  		cur->Length =3D cpu_to_le64(li->length);
>  		cur->Offset =3D cpu_to_le64(li->offset);
>  		cur->Flags =3D cpu_to_le32(li->type |
> @@ -415,6 +430,8 @@ smb2_push_mand_fdlocks(struct cifs_fid_locks *fdlocks=
, const unsigned int xid,
>  					       current->tgid, num, buf);
>  			if (stored_rc)
>  				rc =3D stored_rc;
> +			else
> +				smb2_locks_pushed(cfile, last, num);
>  			cur =3D buf;
>  			num =3D 0;
>  		} else
> @@ -427,6 +444,8 @@ smb2_push_mand_fdlocks(struct cifs_fid_locks *fdlocks=
, const unsigned int xid,
>  				       current->tgid, num, buf);
>  		if (stored_rc)
>  			rc =3D stored_rc;
> +		else
> +			smb2_locks_pushed(cfile, last, num);
>  	}
> =20
>  	return rc;

[Severity: Medium]
Can smb2_locks_pushed() stamp locks pushed on an old handle with a newer
open's lock_epoch?

Unlike cifs_lock_send(), smb2_push_mand_fdlocks() calls smb2_lockv() without
holding cfile->fh_mutex and reads cfile->lock_epoch only after the RPC
returns.  cifs_reopen_file() updates cfile->fid and bumps cfile->lock_epoch
under fh_mutex without holding cinode->lock_sem:

CPU0                              CPU1
smb2_push_mand_fdlocks()
  smb2_lockv(...)  /* epoch E */
                                  cifs_reopen_file()
                                    lock(&cfile->fh_mutex)
                                    ... fresh open ...
                                    cfile->lock_epoch =3D E + 1
                                    unlock(&cfile->fh_mutex)
  smb2_locks_pushed()
    epoch =3D cfile->lock_epoch     <-- reads E + 1
    li->epoch =3D epoch             <-- stamps old lock with E + 1

If the new handle does not hold those locks (for instance because
cifs_relock_file() failed or skipped pushing when can_cache_brlcks was set),
cifs_lock_held() falsely returns true for epoch E + 1.  A later
cifs_lock_remove() can then send a spurious unlock on the new handle or keep
a non-existent lock as rejected, blocking future overlapping locks and I/O
until another fresh reopen.  cifs_push_mandatory_locks() and
cifs_locks_pushed() in fs/smb/client/file.c have the same race.

Holding cfile->fh_mutex across the batch lock RPC and epoch snapshot
(respecting the cinode->lock_sem -> cfile->fh_mutex order) would keep the
handle and epoch consistent.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212150610.1422=
288-1-pc@manguebit.org?part=3D11
