Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798085211;
	b=2ymXuvs4EjRFwZ47q5m9fc4HVFfLXCiGvxYulKzij4bpIi2t8B5y7Ku99YZ+iAZV+iHc
	 0Xtu2ovTI6jcrXKc0pBQpF8LtQhjP78DicgVsvY0V+juUd2kCoQa121IJMFYd9RIZS30P
	 4wE8wLscwgeD9VAgJhb3z5SSPAByuo259rCeBYLxF6RdUXRDm0bmcK7tjNoFA51lewP4e
	 yotqP97Y9eEUNP0QeEugMbJgfP+cCea6Gvfa+cPKEbitSUfoyRDf/zaesPv7ChX4B6wml
	 B53ChM1yXBHx5Wm7RCwHIft5gNOCatj0n8q/KiUzZPMvkCZV9H0/xOPoPhMGNMcb86A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798085211;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=KdkPtXoE9oarnK21JWM8FO+LKXUQW7O/swOK6V8crXc=;
	b=aCzpRijLzETC2myxXDJVNmBVjY2g5xmJFSphdvuzSkY/Mdkw944JZpMZTCs6xFQj091i
	 0qpk975ijuAOizLMFAtxGlESCupsohqpPZp1cNc16hID1P4kFYFXxyBHREcEpKFQG3sKD
	 J+aoFo03tY2k/NqO/LIGv4oT23clPPIFp9HSqhOWTnp2ss4EjxFyCUwib6soCxLVxQ18L
	 U3LYQhPUKp5UUK6cwkYRQkL1duAA97r45Ril9xAFb1CziN9MG+JprIlsKb69cCcDRKbAc
	 Y9YCgwKGFQ0zPXbmOMuci3AU16hfH8lr86S3UD509nZ+H1E7V6JKfB2k/5Zqh3z6QYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cMwtY4Li;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BC05606A31A
	for <linux-cifs@vger.kernel.org>; Thu, 24 Dec 2026 04:06:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cMwtY4Li
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B40BC1F000D9;
	Thu, 24 Dec 2026 04:06:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798085210;
	bh=KdkPtXoE9oarnK21JWM8FO+LKXUQW7O/swOK6V8crXc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cMwtY4LiaE5Yeb1c+OWG+AdBSKDCHd/TFMTGOrxZG/z2kx+cwHlDSUkww2mprGenu
	 U8ZZ6/M4U39nRVmWTIox6GkNo/czmfWZmOoqvPu8eFx14LYXGhE/moVyO0uI5F7NBT
	 dYmT1+3PSxKly16dPyxTTpS/k47/uy5bTUhz/ANyiBG6FKrkpfnuE/WLq1cgyrq5OO
	 BSW9HREX7fTPiDF+CoqKRorZM72J0j8WdrlZiLvx+j1h2TZuHBHbr9ZwonEVCHSP2t
	 QmD6kugDCARVs2EJLP6+EGudDXZrh0Phtj6z6Rimf1UMR/ifcvEGzV595JSo+Y3X9Y
	 Cdv3UkJne7f9w==
Message-ID: <sashiko-outbox-286842@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] ksmbd: allow overlapping shared locks in a single
 SMB2_LOCK request
Reply-To: sashiko-reviews@lists.linux.dev
To: "Zong Cao" <zong.carry@gmail.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261224035312.190122-1-zong.carry@gmail.com>
References: <CAKYAXd8AR878RTAw9QAuzpU97XVKmmNkHTkP7w+oxC7hiTsZ2A@mail.gmail.com>
 <20261224035312.190122-1-zong.carry@gmail.com>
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
Date: Thu, 24 Dec 2026 04:06:50 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [High] ksmbd: missing locks_release_private() in
  ksmbd_file_lock_release_range()
- [High] ksmbd: race between ksmbd_file_lock_release_range() and
  smb2_lock()
- [High] ksmbd: global file_locks_unlock_mutex stalls unlocks
  server-wide
- [High] ksmbd: quadratic fp->lock_list rescan in
  ksmbd_file_lock_next_segment()
- [Medium] ksmbd: partial VFS unlock desyncs state in
  ksmbd_file_lock_unlock()
- [Medium] ksmbd: O(N) insertion under file_locks_lock in
  ksmbd_file_lock_list_add()
--

commit 66c4fac5fa9eeb23458c643f2c5b20d96e13a484
Author: Zong Cao <zong.carry@gmail.com>

ksmbd: allow overlapping shared locks in a single SMB2_LOCK request

This commit relaxes the per-request lock conflict check in smb2_lock() so
overlapping shared locks in one SMB2_LOCK request are allowed, and adds
ksmbd_file_lock_release_range() with a sorted fp->lock_list so unlocks and
rollbacks only release or downgrade VFS sub-ranges not covered by remaining
locks on the open.

[ ... ]

> diff --git a/fs/smb/server/vfs_cache.c b/fs/smb/server/vfs_cache.c
> index 72ef420de8e8d..10bb79ebd5ec5 100644
> --- a/fs/smb/server/vfs_cache.c
> +++ b/fs/smb/server/vfs_cache.c
> @@ -771,6 +771,21 @@ bool ksmbd_file_lock_conflict(struct ksmbd_lock *loc=
k)
>  	return conflict;
>  }
> =20
> +/* Caller must hold file_locks_lock.  Keep fp->lock_list sorted by start=
. */
> +static void ksmbd_file_lock_list_add(struct ksmbd_file *fp,
> +				     struct ksmbd_lock *lock)
> +{
> +	struct ksmbd_lock *cmp;
> +
> +	list_for_each_entry_reverse(cmp, &fp->lock_list, flist) {
> +		if (cmp->start <=3D lock->start) {
> +			list_add(&lock->flist, &cmp->flist);
> +			return;
> +		}
> +	}
> +	list_add(&lock->flist, &fp->lock_list);
> +}

[Severity: Medium]
Can this O(N) reverse scan under the global file_locks_lock spinlock cause
a scaling regression for non-ascending lock workloads?

Replacing O(1) list_add_tail() with a linear walk turns descending or
random-offset insertions of N locks into O(N^2) work under file_locks_lock,
including for blocking non-virtual locks that skip ksmbd_file_lock_check().
In ksmbd_file_lock_add(), a single spin_lock(&file_locks_lock) hold inserts
up to 64 locks from a batch, extending global spinlock hold times and
stalling lock operations and close cleanup on unrelated opens.

[ ... ]

> +/*
> + * Serialize VFS range updates across concurrent unlocks so an F_RDLCK
> + * downgrade cannot run after another unlock has already released the ra=
nge.
> + */
> +static DEFINE_MUTEX(file_locks_unlock_mutex);

[Severity: High]
Does this global mutex stall SMB2 unlocks and rollbacks across all
unrelated opens, shares, and clients?

ksmbd_file_lock_release_range() holds file_locks_unlock_mutex across all
vfs_lock_file() calls in the loop.  On a share backed by a sleeping
f_op->lock handler (such as NFS, FUSE, or CephFS), or during a fragmented
unlock, one remote client can block unlocks server-wide.  Since
ksmbd_file_lock_release_range() only operates on fp->lock_list and
fp->filp, a per-open mutex on struct ksmbd_file would avoid cross-open
contention.

> +/*
> + * Find the next sub-range inside [cur, end] that needs a VFS update aft=
er a
> + * lock has been removed from @fp.  Because fp->lock_list is sorted by s=
tart,
> + * this is a single forward pass under file_locks_lock.  Uncovered gaps =
return
> + * F_UNLCK; when @downgrade is true, ranges covered only by remaining sh=
ared
> + * locks return F_RDLCK so a released exclusive lock is downgraded in th=
e VFS.
> + */
> +static bool ksmbd_file_lock_next_segment(struct ksmbd_file *fp, loff_t c=
ur,
> +					 loff_t end, bool downgrade,
> +					 loff_t *seg_start, loff_t *seg_end,
> +					 unsigned char *seg_type)
> +{
> +	struct ksmbd_lock *cmp;
> +	loff_t gap_hi =3D end;
> +	loff_t shared_end =3D 0;
> +	bool has_shared =3D false;
> +
> +	spin_lock(&file_locks_lock);
> +	list_for_each_entry(cmp, &fp->lock_list, flist) {

[Severity: High]
Does restarting the list_for_each_entry() walk from the head of
fp->lock_list on every segment lookup create an O(N^2) spinlock scan?

ksmbd caps lock_count per PDU at 64, but fp->lock_list can accumulate an
unbounded number of locks across requests.  Unlocking a wide range over N
disjoint 1-byte locks calls ksmbd_file_lock_next_segment() O(N) times, each
re-walking earlier entries under the server-wide file_locks_lock spinlock
and starving unrelated lock operations and file closes.

[ ... ]

> +int ksmbd_file_lock_release_range(struct ksmbd_file *fp, struct file_loc=
k *fl,
> +				  bool downgrade)
> +{
> +	loff_t cur =3D fl->fl_start;
> +	loff_t end =3D fl->fl_end;
> +	loff_t seg_start, seg_end;
> +	unsigned char seg_type;
> +	int ret =3D 0;
> +
> +	mutex_lock(&file_locks_unlock_mutex);
> +	while (ksmbd_file_lock_next_segment(fp, cur, end, downgrade,
> +					    &seg_start, &seg_end, &seg_type)) {
> +		fl->c.flc_type =3D seg_type;
> +		fl->fl_start =3D seg_start;
> +		fl->fl_end =3D seg_end;
> +		ret =3D vfs_lock_file(fp->filp, F_SETLK, fl, NULL);

[Severity: High]
Does reusing fl across multiple vfs_lock_file() calls without calling
locks_release_private(fl) leak filesystem lock state or corrupt lists?

On CephFS, ceph_lock_message() sets fl->fl_ops =3D &ceph_fl_lock_ops and
calls ceph_fl_copy_lock(fl, NULL) on every iteration, incrementing
i_filelock_ref and overwriting fl->fl_u.ceph.inode with a new igrab(inode).
Because locks_free_lock(fl) only runs once after return, an N-segment
release leaks N - 1 inode references and i_filelock_ref counts, blocking
inode eviction and unmount.

On AFS in write flock mode, afs_do_setlk() reinitializes fl->fl_u.afs.link
without holding vnode->lock while it is still linked on
vnode->granted_locks from an earlier F_RDLCK downgrade, corrupting the list
and causing a use-after-free.  Calling locks_release_private(fl) after each
vfs_lock_file() call would clean up fl->fl_ops while preserving flc_file,
flc_owner, flc_pid, and flc_flags.

> +		if (ret)
> +			break;
> +		if (seg_end >=3D end)
> +			break;
> +		cur =3D seg_end + 1;
> +	}
> +	mutex_unlock(&file_locks_unlock_mutex);
> +	return ret;
> +}

[Severity: High]
Can ksmbd_file_lock_release_range() race with a concurrent smb2_lock()
acquisition on the same fp and silently remove or downgrade the new VFS
lock?

file_locks_unlock_mutex only serializes against other unlocks and
rollbacks, not against smb2_lock() acquisitions.  Meanwhile,
ksmbd_file_lock_next_segment() drops file_locks_lock before vfs_lock_file()
runs, and smb2_lock() acquires the VFS lock (and may sleep in
smb_break_all_oplock()) before publishing it via ksmbd_file_lock_add().

For example, with shared lock S1 [0, 100] and exclusive lock E1 [0, 100]
held on fp:

CPU0 (unlock E1 [0, 100])          CPU1 (blocking excl E2 [0, 100])
ksmbd_file_lock_check()
  removes E1, was_excl =3D true
ksmbd_file_lock_release_range()
  ksmbd_file_lock_next_segment()
    sees S1 -> seg_type =3D F_RDLCK
    spin_unlock(&file_locks_lock)
                                   smb2_lock()
                                     vfs_lock_file(F_WRLCK [0, 100])
                                     ksmbd_file_lock_add()  /* E2 excl */
  vfs_lock_file(F_RDLCK [0, 100])  <-- downgrades E2 in VFS

E2 remains recorded as exclusive on fp->lock_list while the VFS holds
F_RDLCK, causing check_lock_range() to reject writes even from the
exclusive lock owner.

[ ... ]

> @@ -825,8 +958,11 @@ int ksmbd_file_lock_unlock(struct ksmbd_lock *lock)
>  	if (!match)
>  		return -ENOENT;
> =20
> -	if (match->vfs_locked)
> -		ret =3D vfs_lock_file(lock->fl->c.flc_file, F_SETLK, lock->fl, NULL);
> +	if (match->vfs_locked) {
> +		bool is_excl =3D match->flags & SMB2_LOCKFLAG_EXCLUSIVE;
> +
> +		ret =3D ksmbd_file_lock_release_range(fp, lock->fl, is_excl);
> +	}
>  	if (ret) {
>  		spin_lock(&file_locks_lock);
>  		match->pending =3D false;

[Severity: Medium]
Can a mid-loop failure in ksmbd_file_lock_release_range() leave
ksmbd_file_lock_unlock() out of sync with the VFS lock table?

ksmbd_file_lock_release_range() breaks on the first failing vfs_lock_file()
call (for example, -ENOLCK from posix_lock_inode() on allocation failure
when splitting a lock) without rolling back earlier segments.  Clearing
match->pending =3D false then leaves match active in file_locks and
fp->lock_list for the full range even though the prefix was already
unlocked or downgraded in the VFS.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224035312.1901=
22-1-zong.carry@gmail.com?part=3D1
