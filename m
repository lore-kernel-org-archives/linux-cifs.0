Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796937175;
	b=dWtgNBwF+QIGgsXVdb3WuwVLUH9rVDZRjjpn1xzlaQBVWD0pxB1ijpOP3c96i/xUi1Wr
	 SSTrGQv9H+KSba8F2DMSA0VcdepX7ALjvUrzXLnICHaEoJHKHNFkiCKmbJ9+SeigQE+63
	 dWIu/dgeVyz0A1Wmcm5hgYPq7NHA2P92XkrvQ2NEDOOcaf8mwX6mClTcyPaEy7rHXmo7k
	 Iyfbj30RMaXUG8ZOeC2zgcCR/AOyuKA1Oi+L+JaUfRF/geNsstfH4ovOB/9P2bNBGdpMm
	 m5eQC0lArKpcBc9+dXVPJtDCrwtgwmZv2hS7mnFCsppodBRyAumfzHzWMmQXHIdstvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796937175;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=SsObMmlIRoKw8FxkxwCX8YL+A5RmvcH2WZb5eTTLuPU=;
	b=BW9qTSjfGessAISEOOvZEieBjEUz6K+TnyggXJVBJHIQJV1icWtMbt0kF8piJmzT/Y33
	 mLd431p7+Vrje0fEFXvkcIQcOxE+f0wAdZFsAFcgKMrUETl1xWCN20EFWFsVztwZCITXS
	 gX0PZrhMtK2TqHlPhC4z9f+xemuHWF4Q9OioBy4g62BOJWyff/UHiMSaZEauOJjwQCGhs
	 D11wpW+wnC55CcJDE7VtH+dTefAdhYf5m0J8uNDolCcT3eC/y6f0zT1AQcIEZSht4kNoF
	 zzZ36lgTsBpfhxhcbzgDcdyvmEfq/ZNlx0z14zZe5p/Lm+5rM98JORPWNhBz6QY+UfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EVXTyctK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EC89606A31D
	for <linux-cifs@vger.kernel.org>; Thu, 10 Dec 2026 21:12:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EVXTyctK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 54BE41F00936;
	Thu, 10 Dec 2026 21:12:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796937175;
	bh=SsObMmlIRoKw8FxkxwCX8YL+A5RmvcH2WZb5eTTLuPU=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=EVXTyctKm/rMDHtXbEfiKmNLEjKl8mrb2OosXN7vlFR+0lxIMjYrjtQN7442tL+HU
	 YZiugJAwFsxarfn/nkAyTr/NNRZbea6cI9c1NydZbevOBYZecQ8MtE2iY2M4gU1txj
	 XyRNKfrYpIwQE4WmsE80jIzRj/YGbpuZImUkcihth15n+QczyfZB6v8PFfwqC41azX
	 Gv7LUJIYEjJSX5ruNfutccLNHEpxlARI7KQm016Ky8Fb/i87obxmK2mAr0D/eh1MJj
	 xaN+ego2G6TptGGC5kSJH38QYE159fwqqbD0MwxuvVMwGvp2Bi6pwDROQ0SKiy8fGH
	 DhIbbDUhJCJBw==
Message-ID: <sashiko-outbox-262075@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 4/5] smb: client: drop the byte-range lock if the VFS
 rejects it
Reply-To: sashiko-reviews@lists.linux.dev
To: "Paulo Alcantara" <pc@manguebit.org>, linux-cifs@vger.kernel.org
In-Reply-To: <20261210205204.811155-5-pc@manguebit.org>
References: <20261210205204.811155-1-pc@manguebit.org>
 <20261210205204.811155-5-pc@manguebit.org>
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
Date: Thu, 10 Dec 2026 21:12:54 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] smb: client: cifs_lock_undo() fails to clean up lock on
  pending signal
- [Medium] smb: cifs_lock_undo() relies on racy cinode->can_cache_brlcks
- [Medium] smb: client: lock_range_stacked() misses other owners' locks
  on shared cfile
- [Medium] smb: client: cifs_lock_undo() keeps rejected OFD write lock
  upgrade
--

commit 7d66bbb4d09f7f73f15d0232ef1f156fd82a84fd
Author: Paulo Alcantara <pc@manguebit.org>

smb: client: drop the byte-range lock if the VFS rejects it

This commit adds cifs_lock_undo() to remove a client byte-range lock entry
and unlock it on the server if locks_lock_file_wait() fails in cifs_setlk().

> diff --git a/fs/smb/client/file.c b/fs/smb/client/file.c
> index 21047ea4eaba8..b3d30f9a6191b 100644
> --- a/fs/smb/client/file.c
> +++ b/fs/smb/client/file.c

[ ... ]

> @@ -2343,6 +2346,48 @@ cifs_lock_add_if(struct cifsFileInfo *cfile, struc=
t cifsLockInfo *lock,
>  	return rc;
>  }
> =20
> +static bool lock_range_stacked(struct cifsFileInfo *cfile,
> +			      struct cifsLockInfo *lock)
> +{
> +	struct cifsLockInfo *li;
> +
> +	list_for_each_entry(li, &cfile->llist->locks, llist) {
> +		if (li !=3D lock && li->owner =3D=3D lock->owner &&
> +		    li->offset =3D=3D lock->offset && li->length =3D=3D lock->length)
> +			return true;
> +	}
> +	return false;
> +}

[Severity: Medium]
Can lock_range_stacked() miss locks held by other owners on a shared cfile?

When !cinode->can_cache_brlcks, cifs_lock_add_if() drops cinode->lock_sem
before cifs_setlk() sends mand_lock() over the wire.  Two distinct owners
sharing the same cfile (such as parent and child after fork(), or mixed
F_SETLK and F_OFD_SETLK on one fd) can race across that window:

CPU0 (owner A, F_WRLCK)           CPU1 (owner B, F_RDLCK)
cifs_lock_add_if() -> 1
                                  cifs_lock_add_if() -> 1
mand_lock(EXCLUSIVE) -> 0
cifs_lock_add(lock_A)
locks_lock_file_wait() -> 0
                                  mand_lock(SHARED) -> 0
                                  cifs_lock_add(lock_B)
                                  locks_lock_file_wait() -> -EAGAIN
                                  cifs_lock_undo(lock_B)
                                    lock_range_stacked() -> false
                                    mand_lock(UNLOCK)  <-- drops lock_A

On SMB2/3 servers, a shared lock on the same Open as an exclusive lock is
allowed to stack, and an unlock on that range prefers releasing the exclusi=
ve
lock first.  Owner A's exclusive lock is silently dropped on the server whi=
le
the client and VFS still assume owner A holds it.  Simply removing the
li->owner =3D=3D lock->owner check would instead leave owner B's rejected l=
ock
stranded on cfile->llist->locks because owner B will never unlock it.

> +static void cifs_lock_undo(struct cifsFileInfo *cfile, u64 id, unsigned =
int xid)
> +{
> +	struct cifsInodeInfo *cinode =3D CIFS_I(d_inode(cfile->dentry));
> +	struct TCP_Server_Info *server;
> +	struct cifsLockInfo *li;
> +	int rc;
> +
> +	server =3D tlink_tcon(cfile->tlink)->ses->server;
> +	cifs_down_write(&cinode->lock_sem);
> +	list_for_each_entry(li, &cfile->llist->locks, llist) {
> +		if (li->id !=3D id)
> +			continue;
> +		if (!cinode->can_cache_brlcks) {

[Severity: Medium]
Is cinode->can_cache_brlcks safe to check here for deciding whether to unlo=
ck
on the server?

cifs_setlk() drops cinode->lock_sem before calling locks_lock_file_wait(),
while smb2_set_fid() and cifs_set_fid() overwrite cinode->can_cache_brlcks
under cinode->open_file_lock without holding cinode->lock_sem:

CPU0 (cifs_setlk)                 CPU1 (cifs_open)
mand_lock(LOCK) -> 0
cifs_lock_add(li)
locks_lock_file_wait()
                                  cifs_new_fileinfo() (RHW lease)
                                    smb2_set_fid()
                                      can_cache_brlcks =3D true
locks_lock_file_wait() -> err
cifs_lock_undo()
  can_cache_brlcks =3D=3D true
  kfree(li)  <-- server lock leaked

cifs_new_fileinfo() only resets read-only oplocks when mandatory locks exis=
t,
so a concurrent open that upgrades to a write lease flips can_cache_brlcks =
to
true and causes cifs_lock_undo() to free li without unlocking on the server.
In the opposite direction, if can_cache_brlcks turns false without pushing =
li
(for example, when cifs_push_locks() fails push_mand_locks() yet still clea=
rs
can_cache_brlcks), mand_lock() fails with -EIO and leaves li stranded on
cfile->llist->locks.  Tracking on each cifsLockInfo whether it was acquired
or pushed on the server would avoid this race.

> +			if (lock_range_stacked(cfile, li))
> +				break;

[Severity: Medium]
Does breaking out on lock_range_stacked() strand a rejected OFD write lock
upgrade?

cifs_find_fid_lock_conflict() allows a same-owner FL_OFDLCK upgrade from
F_RDLCK (L1) to F_WRLCK (L2) on the same cfile and range.  If L2 is added to
cfile->llist->locks and locks_lock_file_wait() then fails (for instance,
colliding with another owner's F_RDLCK that raced in while lock_sem was
dropped), lock_range_stacked() ignores li->type, matches L1, and returns
true.

cifs_lock_undo() then breaks out without removing L2 or calling
cifs_del_lock_waiters(li), leaving the rejected exclusive lock on
cfile->llist->locks to block future overlapping shared locks and strand
waiters queued on L2->blist while the VFS only holds F_RDLCK.

> +			rc =3D server->ops->mand_lock(xid, cfile, li->offset,
> +						    li->length, li->type, 0, 1,
> +						    false);
> +			if (rc)
> +				break;

[Severity: Medium]
What happens when locks_lock_file_wait() fails with -ERESTARTSYS due to a
pending signal?

Signal interruption is a primary failure path for blocking F_SETLKW and
flock() calls, and current still has the signal pending when cifs_lock_undo=
()
invokes server->ops->mand_lock().  On SIGKILL, __smb_send_rqst() sees
fatal_signal_pending(current) and returns -ERESTARTSYS before transmitting
the unlock PDU on both SMB1 and SMB2/3, so cifs_lock_undo() breaks out and
leaks both the server lock and the cifsLockInfo entry if another task shares
the open file.

On SMB1, CIFSSMBLock() also sets CIFS_INTERRUPTIBLE_WAIT on non-blocking
unlocks, so any caught non-fatal signal causes wait_for_response() to return
-ERESTARTSYS after the unlock PDU is already on the wire, leaving a ghost
cifsLockInfo on cfile->llist->locks with its waiters unwoken.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210205204.8111=
55-1-pc@manguebit.org?part=3D4
