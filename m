Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797009015;
	b=FqtTeWdCsEj9Xz1YJpgyYOU2OO6pJ7WgazuyDeW1rAHqw3tk0JHtifdUPJMpLJYtN2bg
	 NURcnNnlhucaWHJNBsh2wOStuHpdUO3BGzFDFn/qyHxxzYJNkQenNUTJ3hCCqALq8yOXB
	 5mDB9Y/4OWmPKyFz4hCfKQsW2DVgbl+fANfGR/jPvM63pIUo5aqpx+sN2u8hIb5LdMxaE
	 XJs+NKhwBDnFHFkzKN8iiuoBKm1pdEH8dXEZqyKIX+BHDctJUzYDtjKrBkOHSFRLrpV+J
	 hB4+o5LjoNe4S7L/0yUXw82jY/4+J3uUlO+5tBFYEUuQd2B7xY7zRgqj5SMKyNQykpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797009015;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=g6i8jnY4L8TwXzsZenp7uGlUsJuTwFEaNc9TYehkxjU=;
	b=tFVhaougUNFenOMGfsTqIQ2lQ3c5dpiweTTqK2uxly/yaKhdg2mVnMEgi70AGtR2n/M8
	 rZGcRez/j2rcNEeV8PSvUt9ytvNl7bDDRq3xo+rsYgYxZobMk6nEkDzdd4QPGUB4MMJut
	 o8bIKuLBMTUkDE8ohyKZOa0u1Oid30gTtuhtn3psk3zl0Dk1lEI81U2ogjqGWAGa0CQmC
	 +lFohB0fyvn0UrXpjgR7958eLQ+AS1NArqMVeDM7zW8ER0uqJ6bzKfKSg9jTLZvx/mdUs
	 wBHdeT9HwF0Pv8YyYICyB+tVzjZqRNiWwBx7nnQSLA2hxoDwAs4Mg4daQQXkewFkfBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EfVGuqV6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B1FE606A329
	for <linux-cifs@vger.kernel.org>; Fri, 11 Dec 2026 17:10:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EfVGuqV6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 25EE91F01566;
	Fri, 11 Dec 2026 17:10:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797009015;
	bh=g6i8jnY4L8TwXzsZenp7uGlUsJuTwFEaNc9TYehkxjU=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=EfVGuqV60p/Gu4es6ZFB7X14WJAk5PzgeuVOe1rS8HP717JuPP4x2Ya5u5XXFHZ4b
	 oEq7f01vvHdX2pDfqnXbQ78B8xPF2jFtdQko4I5toojLY5l3RPYyJb9jUk+s2D3krF
	 kFEF0bjdl+DNAFsQ7frSHPlw+RxN31tbMlgXpNo1tiLDhG1duOWMf5i7JrbZbQoirj
	 ilHGXr+QlcTUCLgok152ezg1Vvq5rvQgPiiOkSVpNGP4XprCRx1ym0D79SqEe6QD2x
	 fUvlcuYlbLuyl52pnwVvXKW2ghFW0n0AQTRsf3343xt/ub1hTAgcCFFc0AiKBfBJXe
	 7KKZ2DyliL3xw==
Message-ID: <sashiko-outbox-264068@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 09/10] smb: client: drop the byte-range lock if the
 VFS rejects it
Reply-To: sashiko-reviews@lists.linux.dev
To: "Paulo Alcantara" <pc@manguebit.org>, linux-cifs@vger.kernel.org
In-Reply-To: <20261211162743.1077989-10-pc@manguebit.org>
References: <20261211162743.1077989-1-pc@manguebit.org>
 <20261211162743.1077989-10-pc@manguebit.org>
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
Date: Fri, 11 Dec 2026 17:10:14 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Medium] smb: client: cifs_lock_handle_lost() drops active server
  locks on reconnect
- [Medium] smb: client: stale on_server flag after reopen leaks rejected
  lock entries
- [Medium] smb: client: cifs_lock_handle_lost() misses closed handles
  and FID reuse
- [Medium] smb: client: cifs_lock_undo_unlock() races with reopen on
  live cfile->fid
- [Medium] smb: client: unsynchronized FID/invalidHandle reads in
  cifs_lock_remove()
- [Low] smb: client: plain write to on_server under read lock in
  cifs_relock_file()
--

commit ac39e4c5a859f042447dd182b4c5d5eed87f83fb
Author: Paulo Alcantara <pc@manguebit.org>

smb: client: drop the byte-range lock if the VFS rejects it

This commit adds a unique id and an on_server flag to struct cifsLockInfo,
and schedules a worker from cifs_setlk() to remove the entry and unlock the
range on the server when locks_lock_file_wait() fails.

> diff --git a/fs/smb/client/file.c b/fs/smb/client/file.c
> index edaaa762b6e6e..c03a11544a61f 100644
> --- a/fs/smb/client/file.c
> +++ b/fs/smb/client/file.c

[ ... ]

> @@ -2360,6 +2366,142 @@ cifs_lock_add_if(struct cifsFileInfo *cfile, stru=
ct cifsLockInfo *lock,

[ ... ]

> +static int cifs_lock_undo_unlock(struct cifsFileInfo *cfile,
> +				 struct cifsLockInfo *li, unsigned int xid)
> +{
> +	struct cifs_tcon *tcon =3D tlink_tcon(cfile->tlink);
> +	struct TCP_Server_Info *server;
> +
> +	server =3D tcon->ses->server;
> +#ifdef CONFIG_CIFS_ALLOW_INSECURE_LEGACY
> +	if (is_smb1(server))
> +		return CIFSSMBLock(xid, tcon, cfile->fid.netfid, li->pid,
> +				   li->length, li->offset, 1, 0, (__u8)li->type,
> +				   false, 0);
> +#endif /* CONFIG_CIFS_ALLOW_INSECURE_LEGACY */
> +	return server->ops->mand_lock(xid, cfile, li->offset, li->length,
> +				      li->type, 0, 1, false);
> +}

[Severity: Medium]
Can cifs_lock_undo_unlock() unlock a different, still-valid shared lock on a
reopened handle when it races with cifs_reopen_file()?

Suppose cfile holds two shared locks on the same range: li1, which failed
locks_lock_file_wait(), and li2, which is valid and skipped by
lock_range_stacked() because li2->type =3D=3D li1->type.  cifs_lock_undo_un=
lock()
reads the live cfile->fid without holding cfile->fh_mutex, so a concurrent
reconnect and reopen can redirect the unlock onto the new handle:

CPU0                                CPU1
cifs_lock_remove()
  cifs_down_write(&cinode->lock_sem)
  li1->pending =3D true
  up_write(&cinode->lock_sem)
                                    cifs_reopen_file(cfile)
                                      cfile->fid =3D <new handle>
                                      cifs_relock_file(cfile)
                                        (skips pending li1, relocks li2)
  cifs_lock_undo_unlock(cfile, li1)
    mand_lock(..., cfile->fid, ...)  <-- unlocks li2 on new handle

The server releases li2 and returns 0, leaving li2 tracked in
cfile->llist->locks and the VFS even though it is no longer held on the
server.  Reading cfile->fid live without fh_mutex can also observe a torn
persistent_fid/volatile_fid pair while SMB2_open() updates them.  Passing
snapshotted FID values taken under fh_mutex (and skipping the unlock if
cfile->invalidHandle is already set) avoids targeting a reopened handle.

[ ... ]

> +static bool cifs_lock_handle_lost(struct cifsFileInfo *cfile, int rc,
> +				  __u64 vfid, __u16 nfid)
> +{
> +	return rc =3D=3D -EAGAIN || rc =3D=3D -EHOSTDOWN || cfile->invalidHandl=
e ||
> +	       cfile->fid.volatile_fid !=3D vfid || cfile->fid.netfid !=3D nfid;
> +}

[Severity: Medium]
Does cifs_lock_handle_lost() drop the local cifsLockInfo entry while the
server still holds the byte-range lock?

On SMB2/3 mounts with durable, resilient, or persistent handles, a transient
disconnect sets cfile->invalidHandle =3D true and returns -EAGAIN for
SMB2_LOCK.  When cifs_reopen_file() reconnects the handle via
add_durable_reconnect_v2_context() or add_durable_context(), the server
preserves the open handle and all of its byte-range locks even though
SMB2_open() installs a new volatile_fid.  Even without durable handles,
smb_send_kvec() returns -EAGAIN after a stuck send without closing the serv=
er
handle.

In these cases cifs_lock_handle_lost() returns true and cifs_lock_remove()
frees li, permanently orphaning the lock on the server until the file is
closed and blocking conflicting locks or I/O.

[Severity: Medium]
Does cifs_lock_handle_lost() also miss actual handle loss and FID reuse on
reopen?

When the server closes the handle (-EBADF from STATUS_FILE_CLOSED or
ERRbadfid), deletes the tree (-EREMCHG from STATUS_NETWORK_NAME_DELETED,
which only sets tcon->need_reconnect), or a socket send aborts
(-ECONNABORTED from __smb_send_rqst() before cifsd invalidates handles),
cfile->invalidHandle remains false so cifs_lock_handle_lost() returns false.
Likewise, if a fresh reopen completes while the unlock is in flight and the
server reassigns the same 16-bit netfid or volatile_fid, comparing raw FID
values misses the reopen instead of checking cfile->reopens.

In all of those cases cifs_lock_remove() retains the dead cifsLockInfo entry
in cfile->llist->locks until file close, blocking later overlapping client
locks.

> +static void cifs_lock_remove(struct cifsFileInfo *cfile, u64 id)
> +{
> +	struct cifsInodeInfo *cinode =3D CIFS_I(d_inode(cfile->dentry));
> +	struct cifsLockInfo *li;
> +	unsigned int xid;
> +	__u64 vfid;
> +	__u16 nfid;
> +	int rc =3D 0;
> +
> +	xid =3D get_xid();
> +	cifs_down_write(&cinode->lock_sem);
> +	li =3D cifs_lock_find(cfile, id);
> +	if (li && li->on_server) {

[Severity: Medium]
Can a stale li->on_server flag after a fresh reopen leak the rejected lock
entry in cfile->llist->locks?

li->on_server is never cleared when a handle is invalidated or freshly
reopened in cifs_reopen_file().  If a disconnect and fresh reopen happen
before cifs_lock_remove() runs, and cifs_relock_file() skips relocking
because the server granted a write oplock or lease (setting
cinode->can_cache_brlcks =3D true), li->on_server remains true even though =
the
new server handle does not hold the lock.

cifs_lock_remove() then snapshots the reopened handle's FIDs and sends an
unlock that fails with STATUS_RANGE_NOT_LOCKED (-EIO on SMB2, -ENOLCK on
SMB1).  Because cifs_lock_handle_lost() returns false, the rejected lock
stays in cfile->llist->locks until close, blocking overlapping locks and
allowing a later oplock break to push it back to the server.

> +		if (lock_range_stacked(cfile, li)) {
> +			li =3D NULL;
> +		} else {
> +			li->pending =3D true;
> +			vfid =3D cfile->fid.volatile_fid;
> +			nfid =3D cfile->fid.netfid;
> +			up_write(&cinode->lock_sem);
> +			rc =3D cifs_lock_undo_unlock(cfile, li, xid);
> +			cifs_down_write(&cinode->lock_sem);
> +			li->pending =3D false;
> +			if (rc &&
> +			    !cifs_lock_handle_lost(cfile, rc, vfid, nfid)) {
> +				cifs_del_lock_waiters(li);
> +				li =3D NULL;
> +			}
> +		}
> +	}

[Severity: Medium]
Are the plain reads of cfile->fid.volatile_fid, cfile->fid.netfid, and
cfile->invalidHandle here and in cifs_lock_handle_lost() racing with
cifs_reopen_file() and cifs_mark_open_files_invalid()?

cifs_reopen_file() updates cfile->fid and clears cfile->invalidHandle under
cfile->fh_mutex (and smb2_set_fid() writes the FID under
cinode->open_file_lock), while cifs_mark_open_files_invalid() sets
invalidHandle under tcon->open_file_lock.  Reading these fields under only
cinode->lock_sem causes KCSAN data races, can tear 64-bit volatile_fid reads
on 32-bit architectures, and can snapshot a reopened handle before
cifs_relock_file() runs:

CPU0                                CPU1
                                    cifs_reopen_file(cfile)
                                      cfile->fid =3D <new handle>
                                      cfile->invalidHandle =3D false
                                      mutex_unlock(&cfile->fh_mutex)
cifs_lock_remove()
  cifs_down_write(&cinode->lock_sem)
  li->pending =3D true
  vfid =3D cfile->fid.volatile_fid    <-- snapshots new handle
  up_write(&cinode->lock_sem)
                                      cifs_relock_file(cfile)
                                        (skips pending li)
  cifs_lock_undo_unlock(cfile, li)  <-- -EIO (STATUS_RANGE_NOT_LOCKED)
  cifs_lock_handle_lost() -> false  <-- li kept in cfile->llist->locks

That leaves the rejected lock orphaned in cfile->llist->locks, blocking
subsequent overlapping byte-range locks on the handle.

[ ... ]

> diff --git a/fs/smb/client/smb2file.c b/fs/smb/client/smb2file.c
> index 12027931c0c8a..243ed539420fd 100644
> --- a/fs/smb/client/smb2file.c
> +++ b/fs/smb/client/smb2file.c
> @@ -390,13 +390,23 @@ smb2_unlock_range(struct cifsFileInfo *cfile, struc=
t file_lock *flock,
>  	return rc;
>  }
> =20
> +static void smb2_locks_pushed(struct cifsLockInfo *li, unsigned int num)
> +{
> +	for (; num; li =3D list_prev_entry(li, llist)) {
> +		if (li->pending)
> +			continue;
> +		li->on_server =3D true;
> +		num--;
> +	}
> +}

[Severity: Low]
Is the plain write to li->on_server here (and in cifs_locks_pushed() in
fs/smb/client/file.c) a data race when called from cifs_relock_file()?

cifs_relock_file() holds cinode->lock_sem only for reading via
down_read_nested(), and smb2_push_mandatory_locks() walks every entry on
cinode->llist.  When two handles on the same inode are reopened concurrentl=
y,
both threads can write li->on_server =3D true on the same cifsLockInfo entr=
ies
at the same time, triggering a data race under KCSAN.  Using
WRITE_ONCE(li->on_server, true) resolves this cleanly since all readers hold
cinode->lock_sem for write.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211162743.1077=
989-1-pc@manguebit.org?part=3D9
