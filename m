Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797130524;
	b=mAVa23GrK9qnHpnO6t/tsJjDUqAvnNVOndQXh/rBi4iXCkrKFng7e9E04/+QaixtnzxD
	 YDHWQ8poBzBsLZEvsz2kIka0SIGwMpr2NhJlSAop1eCDa8sFAtNQpEEEHV74dg3QzZK67
	 4ykHtZk0tOAvTrjYm7+06tf9O0h86wrUA/t/beqRVh3shHxXiGuaFFiBowidNA/C05U5k
	 x8bR1+6Fl45mq8kThsDnxXpL3BrZfO6UWL1dsAz9+t6hVHifpOMaJTLPoC0Xl0mM1TNvy
	 002LjDMoq/mqG2Ed6gKL5J1R+KAn2ZjzzTxJgXslwX4EECQTtHGyDv9vTXYT4AVj5rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797130524;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=diT4yxmP2JLIFgyefXNJvMcRcAYZTktPddMIxlSqfHM=;
	b=vKr/SjVUd3SLAJWkoaWmf4XvvC1IPq88xvoDte8mit97NMIrDbLjzwnnev7kwD0fRvkG
	 5XavVjiG0T9ngGjClUoUeCLspKx6OvF1dAqVCDh572Cynvb8b/ML6IfTSG23C0vHNB7hR
	 p/wm8VxKpUvB0servny4q2cafBUN+NxI78E6Fts3i4EmzyD80xtOMuIRGc6iEsBO0FQ7I
	 f5zo1U8zgqkEWUGqK2/NCwDDDqgKshRMq8eo+3LxJanXlevCgTD9g+ID/ioVl5059zjO1
	 TFRPXRVG8gfAlRI/JQ8czG2YK3AdDZ0GwroRE43ks8TKhntldj4KBhbAXzkJspD3gmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="n/O3+eNw";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFA98606A31D
	for <linux-cifs@vger.kernel.org>; Sun, 13 Dec 2026 02:55:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n/O3+eNw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 44DF51F00936;
	Sun, 13 Dec 2026 02:55:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797130524;
	bh=diT4yxmP2JLIFgyefXNJvMcRcAYZTktPddMIxlSqfHM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=n/O3+eNwnxk/1Sg7vXx1EtwtFV9JoF7pgytJ7+aMpjOPpLgFnmUrfM0EzcsLmHvHz
	 Sko+1fBXo0dTivpXvQa66xso4qNnzkCKK3R9ghOMoqg18J/2ikLhT+z3UTMs6RYPGJ
	 RPty5HFdLx6uwqkr8Z5BYbGe23Te5kjgbyz8fCcLwtG9clAE+coFVe/XRdHQNBXcS0
	 DlRs/zavGDIiwW7HylKGLkTpG52bKQ18TK0eG7VxaXdRQoJfSGuWijFUmt5ammcFij
	 NdcKNQbp7zP8xBsz0Ztv6YRwn2Louh4+VXQy3XfN5ZZQTRCxlX3Cw6ntN69Q+n2sKM
	 elpdWnWM9pApw==
Message-ID: <sashiko-outbox-266242@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] smb: client: act on a pending mapping invalidation
 before caching on open
Reply-To: sashiko-reviews@lists.linux.dev
To: "Peter Graham" <petegeeg@gmail.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261213022640.22ab5b4477977644@gmail.com>
References: <20261213022640.22ab5b4477977644@gmail.com>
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
Date: Sun, 13 Dec 2026 02:55:23 +0000

Thank you for your contribution! Sashiko AI review found 8 potential
issues to consider:
- [High] smb: client: oplock reset without invalidation corrupts
  buffered writes/mmap
- [High] smb: client: zeroing oplock clobbers active leases and strands
  cached brlocks
- [High] smb: client: cifs_new_fileinfo() flushes dirty pages before
  openFileList add
- [High] smb: client: zeroing oplock lets lease downgrade re-enable
  stale read cache
- [Medium] smb: client: unlocked invalid-mapping check in
  cifs_reopen_file() races
- [Medium] smb: client: TOCTOU between mapping revalidation and
  set_fid() on open/reopen
- [Medium] smb: client: cifs_reopen_file() permanently drops caching
  after reconnect
- [Medium] smb: client: cifs_new_fileinfo() revalidates mapping even
  when oplock is 0
--

commit d6f0b2892b1a69ceb2f91658eebb93d36e9936dd
Author: Peter Graham <petegeeg@gmail.com>

smb: client: act on a pending mapping invalidation before caching on open

This commit calls cifs_revalidate_mapping() in cifs_new_fileinfo() before
setting the fid and oplock, and resets oplock to 0 if revalidation fails or
if CIFS_INO_INVALID_MAPPING is still set during cifs_reopen_file().

> diff --git a/fs/smb/client/file.c b/fs/smb/client/file.c
> index 2cc54cc155562..36b12faf45755 100644
> --- a/fs/smb/client/file.c
> +++ b/fs/smb/client/file.c
> @@ -1175,6 +1175,10 @@ struct cifsFileInfo *cifs_new_fileinfo(struct cifs=
_fid *fid, struct file *file,
>  		oplock =3D 0;
>  	}
> =20
> +	/* Invalidate a stale mapping before read caching is granted. */
> +	if (cifs_revalidate_mapping(inode))
> +		oplock =3D 0;
> +
>  	cifs_down_write(&cinode->lock_sem);
>  	list_add(&fdlocks->llist, &cinode->llist);
>  	up_write(&cinode->lock_sem);

[Severity: High]
Can cifs_revalidate_mapping() discard dirty folios here because cfile is not
on cinode->openFileList yet?

On a cache=3Dstrict mount, closing the last handle in _cifsFileInfo_put() s=
ets
CIFS_INO_INVALID_MAPPING while leaving cinode->openFileList empty.  Residual
dirty folios can still exist, for example from a MAP_SHARED write after
close() before munmap().

When the next writable open runs cifs_revalidate_mapping() before linking
cfile onto cinode->openFileList, cifs_begin_writeback() finds no writable
handle and fails with -EBADF.  It sets -EIO on the mapping and skips the
upload, so invalidate_inode_pages2_range() discards the dirty data.

[Severity: High]
Will unconditionally setting oplock =3D 0 clobber active Write/Handle leases
and strand cached byte-range locks on the inode?

Unlike the mandatory-lock check above it, both this path and
cifs_reopen_file() zero oplock without checking is_read_op(oplock).  Since
cifs_revalidate_mapping() waits killably on CIFS_INO_LOCK, a fatal signal or
writeback error can pass oplock =3D 0 to smb2_set_fid() during an active le=
ase.

smb2_set_fid() overwrites cinode->oplock and clears cinode->can_cache_brlcks
without flushing dirty pages or pushing cached locks.  Future lease breaks
then skip cifs_push_locks(), and smb2_unlock_range() sends unlock requests
for locks the server never held.

[Severity: Medium]
Can CIFS_INO_INVALID_MAPPING be set in the window between
cifs_revalidate_mapping() and set_fid()?

CPU0                                  CPU1
cifs_new_fileinfo()
  cifs_revalidate_mapping(inode) -> 0
  cifs_down_write(&cinode->lock_sem)
                                      _cifsFileInfo_put()
                                        lock(&cinode->open_file_lock)
                                        list_empty(&cifsi->openFileList)
                                        set_bit(CIFS_INO_INVALID_MAPPING)
                                        unlock(&cinode->open_file_lock)
  lock(&cinode->open_file_lock)
  set_fid(cfile, fid, oplock)  <-- grants read cache over invalid mapping

Because cifs_revalidate_mapping() drops CIFS_INO_LOCK before
cifs_down_write(&cinode->lock_sem) and open_file_lock, a concurrent last
close can set CIFS_INO_INVALID_MAPPING before cfile is linked onto
openFileList.

A concurrent cifs_getattr() or cifs_readdir() calling cifs_revalidate_cache=
()
can likewise set CIFS_INO_INVALID_MAPPING before set_fid() in both
cifs_new_fileinfo() and cifs_reopen_file().  set_fid() then grants read
caching over stale pages and a stale zero_point.

[Severity: Medium]
Should cifs_revalidate_mapping() be skipped here when oplock is 0?

Even when no read caching is being granted, such as when the server denies a
lease or the mandatory-lock check above cleared oplock, every wire open sti=
ll
acquires CIFS_INO_LOCK on cinode->flags.

If CIFS_INO_INVALID_MAPPING is set, this stalls open() behind synchronous
full-file writeback, VMA unmapping, and page invalidation even though falli=
ng
back to oplock =3D 0 is a no-op.

> @@ -1945,6 +1949,10 @@ cifs_reopen_file(struct cifsFileInfo *cfile, bool =
can_flush, unsigned int flags)
>  		oplock =3D 0;
>  	}
> =20
> +	/* Do not grant read caching while a mapping invalidation is pending. */
> +	if (test_bit(CIFS_INO_INVALID_MAPPING, &cinode->flags))
> +		oplock =3D 0;
> +
>  	scoped_guard(spinlock, &cinode->open_file_lock)
>  		server->ops->set_fid(cfile, &cfile->fid, oplock);
>  	if (oparms.reconnect)

[Severity: High]
Is resetting oplock to 0 without invalidating the mapping enough to protect
buffered writes, splice_read, and existing mmaps?

When cifs_reopen_file() refreshes attributes after a peer append (or when
cifs_revalidate_mapping() fails in cifs_new_fileinfo()),
CIFS_INO_INVALID_MAPPING stays set with stale folios and a stale
netfs._zero_point.  Clearing cinode->oplock only diverts cifs_strict_readv(=
).

Subsequent non-O_DIRECT partial writes in cifs_strict_writev() still enter
netfs_perform_write() without revalidating the mapping.  Above the stale
zero_point, netfs_perform_write() zero-fills the unwritten bytes of the fol=
io
and writes those zeros back to the server, silently overwriting peer data.

filemap_splice_read() and faults on existing mmap() mappings also read from
the stale page cache and clamp reads to the stale zero_point, returning sta=
le
data or zeros despite oplock being 0.

[Severity: High]
Can a subsequent lease break downgrade re-enable read caching over the stale
mapping after oplock is forced to 0 locally?

When the server grants an RW or RHW lease at epoch E, forcing oplock =3D 0 =
here
(or in cifs_new_fileinfo()) makes smb3_set_oplock_level() store
cinode->oplock =3D 0 while still recording cinode->epoch =3D E, leaving cli=
ent
and server lease state out of sync.

If a remote peer then opens the file for reading, the server sends a lease
break downgrading RW to R at epoch E + 1.  smb3_downgrade_oplock() sees
epoch > old_epoch, upgrades cinode->oplock from 0 to CIFS_CACHE_READ_FLG, a=
nd
leaves *purge_cache false because old_state was 0.

cifs_oplock_break() then sees cache_read true and purge_cache false, skips
cifs_zap_mapping(), and serves subsequent reads from the stale page cache a=
nd
stale zero_point.

[Severity: Medium]
Can this unlocked test_bit(CIFS_INO_INVALID_MAPPING) race with an in-flight
cifs_revalidate_mapping()?

CPU0                                  CPU1
cifs_revalidate_mapping(inode)
  wait_on_bit_lock(CIFS_INO_LOCK)
  test_and_clear_bit(
    CIFS_INO_INVALID_MAPPING)
  filemap_invalidate_inode()
    ...                               cifs_reopen_file()
                                        test_bit(CIFS_INO_INVALID_MAPPING)
                                          -> 0
                                        set_fid(..., oplock)  <-- grants R
                                      cifs_strict_readv()
                                        filemap_get_pages()   <-- stale read
    invalidate_inode_pages2_range()

cifs_revalidate_mapping() clears CIFS_INO_INVALID_MAPPING before calling
filemap_invalidate_inode(), and only re-sets it on failure.  Either a
concurrent reopen or writeback re-entry via cifs_reopen_writeback() can read
the cleared bit and grant CIFS_CACHE_READ before stale folios are discarded.

A concurrent cifs_strict_readv() then reads those uptodate folios without
mapping->invalidate_lock, and if filemap_invalidate_inode() fails,
CIFS_INO_INVALID_MAPPING is re-set while CIFS_CACHE_READ stays enabled.

[Severity: Medium]
Does forcing oplock =3D 0 here without clearing CIFS_INO_INVALID_MAPPING or
scheduling recovery permanently drop caching for open handles after reconne=
ct?

Passing oplock =3D 0 to smb2_set_fid() strips read, write, and handle cachi=
ng
along with cinode->can_cache_brlcks.  Even if a later stat or lookup clears
CIFS_INO_INVALID_MAPPING, nothing restores cinode->oplock until a new open()
runs set_fid().

For the remaining lifetime of existing descriptors, reads in cache=3Dstrict
bypass the page cache and readahead, writes in cache=3Dloose flush synchron=
ously
on every write, and deferred close handle caching stays disabled.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213022640.22ab=
5b4477977644@gmail.com?part=3D1
