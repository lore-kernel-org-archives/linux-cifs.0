Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797180495;
	b=O42i2zLJMQSDIAaF7Kvnvf/qEP4qcOog+Cerj6Vwseh5yfUOdwsVAJr6pOElZqwlMwMa
	 CnlTYAMXPLmPRr9hI8giULy45Cjn5GtqIFFCU1NKbPaH07f6ZJ1QdbplOzTIJPym/4SSe
	 8vydohvmeoGmeCDiUIKxYYk3WdxtuVw+fNYUTt7qfvGjlvXBFTVSUkTTRO9CvUE35/yT7
	 ZN5evB438TkaveyIIxTITqgXqw9IYMhHQyddK8dNbfq0+aCQMphIPVNkEV/PLvSTqTMQl
	 V2TLxP2pvFEXFk0fj9KIsOhC1peIrtScOwnYu4kCN0rEDTWuW+hrmHKtjTnNDX6J+ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797180495;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=k3KzZhJeaoTIyD0GB57RyOshV1fQfv5qtnKpZnInZhU=;
	b=VI7JcbF0hsJ0jDufki6HaMICEfz07unbDpsfYKOFnHTb25zPadVthhNlY9zTFQpE0ox+
	 SQOb5oEnkEL0xY6AV8+PK35BBFvmgKg0PLjbA7SPaZW+c7MjW5Y4ZKaeZOaJ42dejtDcq
	 +kGBq+aNX7Nt/rk2Muabv72ycu8SPwYjaAcBWPUJzMhm5GNj01EMx5XfYUCnW1M2ANhvb
	 IpYf35cZHG7+GzJ1SB7wgGEVH0UlxtYB+ceaLMBU/tjhZNGlZFaUjzyl13HJZKnUz3SIE
	 qHc0uRcxCfo9vv+PXj1kLSauy21Mk8kfCenHk/g4HQWtlpR/ueEOuMoHcF18lhmQd1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NAlf84mR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42D41606A31D
	for <linux-cifs@vger.kernel.org>; Sun, 13 Dec 2026 16:48:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NAlf84mR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A1FDB1F00936;
	Sun, 13 Dec 2026 16:48:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797180494;
	bh=k3KzZhJeaoTIyD0GB57RyOshV1fQfv5qtnKpZnInZhU=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=NAlf84mRFAV/HOu0CTW6bPakvhK16jpfElsMwT22uyvMAcSQJRZy3aS+SOWI4ln0m
	 9b4gjpHEK9c7GHSffuOnu125XVuGc6YsQNzk/U9h+F9GbNuq41mpiThdswXzwnuZ8M
	 4u6ioXoApe12sdWoLqBUHPg/PT1lc5dhiUjSCrVWIC6c2aZyko7Gq1YCECuVzHvvdE
	 SME2BZu/Gtu0ee/NWLCEoLEE3rZetGW2SJTfRHchXAKQOSCzYX2FbWKm2XX/NBhOkQ
	 AigVxH6hXPO6EvOhP+a7eD/NJIk6kpMic/QSswQJgAVsmrHvcQqvkqUClglKnuRn2P
	 1TuJGj5yzfqyQ==
Message-ID: <sashiko-outbox-266985@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 11/12] smb: client: drop the byte-range lock if the
 VFS rejects it
Reply-To: sashiko-reviews@lists.linux.dev
To: "Paulo Alcantara" <pc@manguebit.org>, linux-cifs@vger.kernel.org
In-Reply-To: <20261213161520.1603884-12-pc@manguebit.org>
References: <20261213161520.1603884-1-pc@manguebit.org>
 <20261213161520.1603884-12-pc@manguebit.org>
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
Date: Sun, 13 Dec 2026 16:48:14 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [High] smb: client: oplock break deadlock via fh_mutex in
  cifs_fh_lock_valid()
- [Medium] smb: client: cifs_lock_add_if() reclaims rejected lock after
  lost unlock reply
- [Medium] smb: client: race between cifs_lock_find_rejected() and
  cifs_reopen_file()
- [Medium] smb: client: 20ms fh_mutex polling per batch under lock_sem
  in push_lockv()
- [Medium] smb: client: smb2/cifs_unlock_range() fail to drop rejected
  locks on -ENOLCK
- [Medium] smb: client: missing fh_mutex in smb2_unlock_range() and
  cifs_unlock_range()
--

commit 248bf3c2a01e0fd019075a5e2eceed1a0c05b65a
Author: Paulo Alcantara <pc@manguebit.org>

smb: client: drop the byte-range lock if the VFS rejects it

This commit tracks each mandatory byte-range lock with a unique id and open
epoch, unlocks the range from a worker if locks_lock_file_wait() fails, and
retains unreleasable entries as rejected locks until unlocked, reclaimed, or
invalidated by a fresh reopen.

> diff --git a/fs/smb/client/file.c b/fs/smb/client/file.c
> index 14e1ece936148..d842e26e9a1bf 100644
> --- a/fs/smb/client/file.c
> +++ b/fs/smb/client/file.c

[ ... ]

> @@ -2338,20 +2360,48 @@ cifs_lock_test(struct cifsFileInfo *cfile, __u64 =
offset, __u64 length,
>  }
> =20
>  static void cifs_lock_settle(struct cifsFileInfo *cfile,
> -			     struct cifsLockInfo *lock, int rc)
> +			     struct cifsLockInfo *lock, int rc,
> +			     unsigned int epoch)
>  {
>  	struct cifsInodeInfo *cinode =3D CIFS_I(d_inode(cfile->dentry));
> =20
>  	cifs_down_write(&cinode->lock_sem);
> -	if (rc)
> +	if (rc) {
>  		list_del(&lock->llist);
> -	else
> +	} else {
>  		lock->pending =3D false;
> +		lock->epoch =3D epoch;
> +	}
>  	up_write(&cinode->lock_sem);
>  	if (rc)
>  		kfree(lock);
>  }
> =20
> +static struct cifsLockInfo *cifs_lock_find_rejected(struct cifsFileInfo =
*cfile,
> +						    struct cifsLockInfo *lock)
> +{
> +	struct cifsLockInfo *li, *tmp;
> +
> +	list_for_each_entry_safe(li, tmp, &cfile->llist->locks, llist) {
> +		if (!li->rejected)
> +			continue;
> +		if (!cifs_lock_held(cfile, li)) {
> +			list_del(&li->llist);
> +			cifs_del_lock_waiters(li);
> +			kfree(li);
> +			continue;
> +		}
> +		if (!READ_ONCE(cfile->invalidHandle) &&
> +		    li->owner =3D=3D lock->owner &&
> +		    !((li->flags ^ lock->flags) &
> +		      (FL_POSIX | FL_FLOCK | FL_OFDLCK)) &&
> +		    li->offset =3D=3D lock->offset &&
> +		    li->length =3D=3D lock->length && li->type =3D=3D lock->type)
> +			return li;
> +	}
> +	return NULL;
> +}

[Severity: Medium]
Can cifs_lock_find_rejected() race with cifs_reopen_file() and return a
rejected lock from a dead epoch?

cifs_reopen_file() updates cfile->lock_epoch before clearing
cfile->invalidHandle under cfile->fh_mutex (without cinode->lock_sem), while
cifs_lock_find_rejected() checks cifs_lock_held() before
cfile->invalidHandle without fh_mutex:

CPU0                              CPU1
----                              ----
                                  cifs_lock_find_rejected()
                                    cifs_lock_held(cfile, li)
                                      /* sees epoch 1 =3D=3D 1 */
cifs_reopen_file()
  lock_epoch =3D 2
  invalidHandle =3D false
  mutex_unlock(&cfile->fh_mutex)
                                    !READ_ONCE(cfile->invalidHandle)
                                      /* returns dead-epoch li */

cifs_lock_add_if() then replaces the entry and returns 0 without calling
cifs_lock_send(), so cifs_setlk() installs the VFS lock and returns success
even though the new server handle does not hold it (and cifs_relock_file()
ignores errors if another client took a conflicting lock).

Separately, cifs_reopen_file() uses a plain store to cfile->invalidHandle
instead of smp_store_release(), and cifs_find_fid_lock_conflict() reads it
with READ_ONCE() rather than smp_load_acquire(), which can expose
invalidHandle =3D=3D false with a stale lock_epoch on weakly-ordered CPUs a=
nd
trigger false lock conflicts.

> @@ -2362,9 +2412,9 @@ static int
>  cifs_lock_add_if(struct cifsFileInfo *cfile, struct cifsLockInfo *lock,
>  		 bool wait, unsigned int xid)
>  {
> -	struct cifsLockInfo *conf_lock;
>  	struct cifsInodeInfo *cinode =3D CIFS_I(d_inode(cfile->dentry));
>  	unsigned int delay =3D CIFS_LOCK_RETRY_MIN_MS;
> +	struct cifsLockInfo *conf_lock, *old;
>  	bool exist;
>  	int rc =3D 0;
> =20
> @@ -2372,6 +2422,17 @@ cifs_lock_add_if(struct cifsFileInfo *cfile, struc=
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
Can cifs_lock_add_if() reclaim a rejected lock that the server already
released?

If cifs_lock_undo_unlock() succeeds on the server but the connection drops
before the client receives the reply, cifs_lock_release() fails (when the
CIFS_REOPEN_NOWAIT retry cannot reopen yet) and cifs_lock_remove() keeps the
entry with li->rejected =3D true and its original epoch.  When the handle l=
ater
reconnects as a durable or persistent handle,
add_durable_reconnect_v2_context() clears oparms->reconnect, so
cifs_reopen_file() clears invalidHandle without incrementing
cfile->lock_epoch.

If the same owner then requests the same range and type, cifs_lock_add_if()
matches the stale rejected entry and returns 0 without calling
cifs_lock_send(), granting the VFS lock locally even though the server does
not hold it and another SMB client may hold a conflicting lock.

[ ... ]

> +bool cifs_fh_lock_valid(struct cifsFileInfo *cfile)
> +{
> +	while (!mutex_trylock(&cfile->fh_mutex)) {
> +		if (READ_ONCE(cfile->invalidHandle))
> +			return false;
> +		msleep(20);
> +	}
> +	if (!READ_ONCE(cfile->invalidHandle))
> +		return true;
> +	mutex_unlock(&cfile->fh_mutex);
> +	return false;
> +}

[Severity: High]
Can holding cfile->fh_mutex across mand_lock() in cifs_lock_send() and
cifs_lock_release() deadlock with cifs_fh_lock_valid() during an oplock
break?

cifs_oplock_break() runs cifs_push_locks() before sending oplock_response(),
and smb2_push_mandatory_locks() iterates every open handle on cinode->llist:

kworker (cifs_oplock_break)       task / undo worker
---------------------------       ------------------
                                  cifs_lock_send() / cifs_lock_release()
                                    mutex_lock(&cfile1->fh_mutex)
                                    mand_lock() /* waits on server */
cifs_push_locks(cfile2)
  cifs_down_write(&cinode->lock_sem)
  smb2_push_mandatory_locks()
    smb2_push_lockv(cfile1)
      cifs_fh_lock_valid(cfile1)  <-- spins in msleep(20)

If the server withholds the SMB2_LOCK reply on cfile1 until the oplock break
on cfile2 is acknowledged, cifs_fh_lock_valid(cfile1) spins uninterruptibly
while holding cinode->lock_sem, blocking the oplock ack and all lock or clo=
se
operations on the inode.

The same uninterruptible spin happens in cifs_relock_file() if
cifs_lock_undo_work() stalls in cifs_lock_release() on an unresponsive
server, which also hangs unmount in flush_workqueue(cifsoplockd_wq).

[ ... ]

> @@ -2954,7 +3201,8 @@ cifs_unlock_range(struct cifsFileInfo *cfile, struc=
t file_lock *flock,
>  				continue;
>  			if (types[i] !=3D li->type)
>  				continue;
> -			if (cinode->can_cache_brlcks) {
> +			if (cinode->can_cache_brlcks ||
> +			    (li->rejected && !cifs_lock_held(cfile, li))) {
>  				/*
>  				 * We can cache brlock requests - simply remove
>  				 * a lock from the file's list.

[Severity: Medium]
Should cifs_unlock_range() and smb2_unlock_range() hold cfile->fh_mutex
across checking cifs_lock_held() and calling cifs_lockv() / smb2_lockv()?

cifs_reopen_file() replaces cfile->fid and bumps cfile->lock_epoch under
fh_mutex before taking cinode->lock_sem to relock:

CPU0                              CPU1
----                              ----
smb2_unlock_range()
  cifs_down_write(&cinode->lock_sem)
  cifs_lock_held(cfile, li)
    /* epoch 1 =3D=3D 1, batches li */
                                  cifs_reopen_file()
                                    mutex_lock(&cfile->fh_mutex)
                                    ops->open() /* new cfile->fid */
                                    lock_epoch =3D 2
                                    mutex_unlock(&cfile->fh_mutex)
  smb2_lockv(cfile->fid, ...)     <-- -ENOLCK on new handle

Without fh_mutex, the unlock can read a new (or torn) cfile->fid and send t=
he
unlock against the fresh handle before cifs_relock_file() runs.  The server
then returns -ENOLCK, causing the unlock path to put tmp_llist back on
cfile->llist->locks and fail F_UNLCK without updating VFS locks.

> diff --git a/fs/smb/client/smb2file.c b/fs/smb/client/smb2file.c
> index 12027931c0c8a..bf331b54952e8 100644
> --- a/fs/smb/client/smb2file.c
> +++ b/fs/smb/client/smb2file.c
> @@ -331,7 +331,8 @@ smb2_unlock_range(struct cifsFileInfo *cfile, struct =
file_lock *flock,
>  			continue;
>  		if (li->owner !=3D flock->c.flc_owner || li->pending)
>  			continue;
> -		if (cinode->can_cache_brlcks) {
> +		if (cinode->can_cache_brlcks ||
> +		    (li->rejected && !cifs_lock_held(cfile, li))) {
>  			/*
>  			 * We can cache brlock requests - simply remove a lock
>  			 * from the file's list.

[Severity: Medium]
When a rejected lock with a matching lock_epoch is already absent on the
server, does batching it into smb2_lockv() (and cifs_lockv() in
cifs_unlock_range()) poison subsequent F_UNLCK calls?

If a rejected entry remains after a lost unlock reply and durable reconnect,
smb2_unlock_range() moves it into tmp_llist alongside any valid locks in the
unlock range.  When the server replies STATUS_RANGE_NOT_LOCKED (-ENOLCK),
smb2_unlock_range() moves all of tmp_llist back to cfile->llist->locks and
returns -ENOLCK to cifs_setlk(), which skips locks_lock_file_wait() for
non-FL_CLOSE unlocks and leaves both the rejected entry and the batched val=
id
locks stuck until close or a non-durable reopen.

> @@ -390,29 +391,47 @@ smb2_unlock_range(struct cifsFileInfo *cfile, struc=
t file_lock *flock,
>  	return rc;
>  }
> =20
> +static int smb2_push_lockv(struct cifsFileInfo *cfile, struct cifsLockIn=
fo *li,
> +			   unsigned int num, struct smb2_lock_element *buf,
> +			   const unsigned int xid)
> +{
> +	struct cifs_tcon *tcon =3D tlink_tcon(cfile->tlink);
> +	int rc;
> +
> +	if (!cifs_fh_lock_valid(cfile))
> +		return -EBADF;
> +	rc =3D smb2_lockv(xid, tcon, cfile->fid.persistent_fid,
> +			cfile->fid.volatile_fid, current->tgid, num, buf);
> +	for (; !rc && num; li =3D list_prev_entry(li, llist)) {
> +		if (li->pending || li->rejected)
> +			continue;
> +		WRITE_ONCE(li->epoch, cfile->lock_epoch);
> +		num--;
> +	}
> +	mutex_unlock(&cfile->fh_mutex);
> +	return rc;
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
> -	struct cifs_tcon *tcon =3D tlink_tcon(cfile->tlink);
> =20
>  	list_for_each_entry(li, &fdlocks->locks, llist) {
> -		if (li->pending)
> +		if (li->pending || li->rejected)
>  			continue;
> +		last =3D li;
>  		cur->Length =3D cpu_to_le64(li->length);
>  		cur->Offset =3D cpu_to_le64(li->offset);
>  		cur->Flags =3D cpu_to_le32(li->type |
>  						SMB2_LOCKFLAG_FAIL_IMMEDIATELY);
>  		if (++num =3D=3D max_num) {
> -			stored_rc =3D smb2_lockv(xid, tcon,
> -					       cfile->fid.persistent_fid,
> -					       cfile->fid.volatile_fid,
> -					       current->tgid, num, buf);
> +			stored_rc =3D smb2_push_lockv(cfile, last, num, buf, xid);
>  			if (stored_rc)
>  				rc =3D stored_rc;
>  			cur =3D buf;
> @@ -421,10 +440,7 @@ smb2_push_mand_fdlocks(struct cifs_fid_locks *fdlock=
s, const unsigned int xid,
>  			cur++;
>  	}
>  	if (num) {
> -		stored_rc =3D smb2_lockv(xid, tcon,
> -				       cfile->fid.persistent_fid,
> -				       cfile->fid.volatile_fid,
> -				       current->tgid, num, buf);
> +		stored_rc =3D smb2_push_lockv(cfile, last, num, buf, xid);
>  		if (stored_rc)
>  			rc =3D stored_rc;
>  	}

[Severity: Medium]
Does acquiring cfile->fh_mutex via cifs_fh_lock_valid() per batch in
smb2_push_lockv() (and cifs_push_lockv() for SMB1) cause repeated 20 ms
polling stalls while holding cinode->lock_sem?

smb2_push_mandatory_locks() walks all handles on cinode->llist under
down_read_nested(&cinode->lock_sem), so concurrent reopens on the same inode
or an overlapping cifs_lock_send() / cifs_lock_release() contend on
cfile->fh_mutex and stall in msleep(20) on each max_num batch, delaying lock
restoration, concurrent locking on the inode, and oplock break
acknowledgments.  Acquiring fh_mutex once per cfile instead of per batch
would at least avoid multiplying the stalls across batches.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213161520.1603=
884-1-pc@manguebit.org?part=3D11
