Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797197086;
	b=2q3RJbRpvDeS8WcpPrq2FGWpwrdVUy3qw39iOhD9KUsy2hee9mIdqTectYLik4Ppv/fX
	 FGomkyDLNfIPKwaXG7BV/EJxtPjnMrLoDGvPJoeNZPg23Fd7PjIwe4Aj1xpI4SEupCNZP
	 AAghnQBZTuCzsQBpoyjP6Zwy+9FG7KOv3oIlxVUgTpzInQtDq1pBUeqZ9N9EgEvR1A82a
	 gOR/KBVXsJ7wUdNWLumTOtH4wugGZL2IbRNrFnChw9JW+9x2Z7xdv/uFiJZrndRirt3QV
	 gk33PKLcDaMLsTsorTPAjuTCpu2gDZ8Ktn5XucUAq4OcumREIcJHjWSYXy9JXqKFdYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797197086;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=2cP6mDb2qX+0E++IBDEkanY8g52JJmgfKYqPx068cf8=;
	b=FJWW5H3+7UH8C3tWeRsnY/wZ+fZU3MH0TU8gdX/oLOOBry0JeMJ51Wj8BdR15zTro9yX
	 Y4DWlLqKdyCuSs73Ydk89EZMYEk/VbriSLC9LK9qOJWMwNWY6qwPkbhBHqMmj6ZELTmaN
	 KQd5g6XEp/VdWOVUQfklz0Lvarpr3aR6vdqd8PQzFfXp9cP31kseFj6/rGmkEDxX5nDVA
	 ErNhaWzXlzDEZQJ6ivNJy9M4PmgiV/IHbSA+XXyT0LlwIQv2A7ibiOkGWv6QfkUFCjdxF
	 ef27RYsP+a5Miq2ItCgtBU0yQQD1A/GIKtas3G+3zeRaOqRqnGhY8eWU6q713o894IA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Er6DiHbP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 129EF606A31D
	for <linux-cifs@vger.kernel.org>; Sun, 13 Dec 2026 21:24:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Er6DiHbP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BA6BE1F00936;
	Sun, 13 Dec 2026 21:24:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797197085;
	bh=2cP6mDb2qX+0E++IBDEkanY8g52JJmgfKYqPx068cf8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Er6DiHbPqKvraLsCH3w2j6vyyB8CcBzurd0S+UavMC/jP1S8m+MyboCW1KmUDL8Av
	 9exY9hyx73VtSifswT35Fr//QLZdzFbvF9DuU+phhaQAugG6Qz8LH1Eb6HxsG8l84N
	 y/s5/EO6soPczN1YEQp1YaIDQPlIJgb3mK0lDhqyrtk9W6+QN69oyxkaKAH25BOT51
	 ORlxWyDLRLW9aygetKBLijROdV8VLBQgIwBx7pxJiHdSKSGIVjw0uU8p46V/LCbBsl
	 AT+sWETmMk2rw0Am9D4DhyE5cl0266ec5LmO089L40hvbkM+2ipBRograID0lrWYZf
	 XuloIsNgSm9nw==
Message-ID: <sashiko-outbox-267277@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/3] smb: client: flush dirty pages on writable
 handle release
Reply-To: sashiko-reviews@lists.linux.dev
To: "Peter Graham" <petegeeg@gmail.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261213210826.0845c072c1ea52d5@gmail.com>
References: <20261213210826.8512c0d642c0a504@gmail.com>
 <20261213210826.0845c072c1ea52d5@gmail.com>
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
Date: Sun, 13 Dec 2026 21:24:45 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [High] smb: client: cifs_close() hangs unkillably in do_exit() under
  PF_EXITING
- [High] smb: client: cifs_close() sleeps unkillably in WB_SYNC_ALL
  writeback
- [High] smb: client: cifs_close() PF_KTHREAD flush can stall
  delayed_fput_work
- [Medium] smb: client: cifs_close() skips writeback start on pending
  fatal signal
- [Medium] smb: client: O(N) unmarked XArray scan under rcu_read_lock in
  cifs_close()
- [Medium] smb: client: unconditional full-inode writeback in
  cifs_close()
--

commit 7325e16ed3fc426c09f6bc42a5cd3fae33cc981d
Author: Peter Graham <petegeeg@gmail.com>

smb: client: flush dirty pages on writable handle release

This commit flushes dirty pages in cifs_close() before releasing or
deferring a writable file handle, using filemap_flush() for kernel threads
and filemap_fdatawrite() with a killable wait otherwise.

> diff --git a/fs/smb/client/file.c b/fs/smb/client/file.c
> index 2cc54cc155562..9cbedb9b6795f 100644
> --- a/fs/smb/client/file.c
> +++ b/fs/smb/client/file.c

[ ... ]

> @@ -1990,6 +1992,18 @@ int cifs_close(struct inode *inode, struct file *f=
ile)
>  	struct cifs_deferred_close *dclose;
>  	struct cifs_tcon *tcon;
> =20
> +	if (file->private_data && (file->f_mode & FMODE_WRITE) &&

[Severity: Medium]
Should this flush be skipped when cfile->count > 1 or another writable
handle remains on cinode->openFileList?

cifs_open() reuses cached writable handles, so _cifsFileInfo_put() often
only decrements cfile->count without closing the server handle.  Flushing
here forces full-inode WB_SYNC_ALL writeback and serializes closers on
NETFS_ICTX_WB_LOCK even while a writable handle remains open.

> +	    !fatal_signal_pending(current) &&

[Severity: Medium]
Can !fatal_signal_pending(current) on the outer if skip starting writeback
altogether instead of only skipping the wait as in cifs_flush()?

When a task receives SIGKILL after munmap() or close(), get_signal() runs
task_work_run() -> ____fput() -> cifs_close() while SIGKILL is still
pending.  Skipping filemap_fdatawrite() drops the last writable handle
and leaves dirty MAP_SHARED pages to fail with -EBADF on a healthy server.

cifs_prepare_write() already handles dying tasks by deferring subrequests
to cifs_writeback_wq with req->cfile pinned, so guarding only
cifs_wait_writeback_killable() would avoid stranding dirty pages and match
the commit message.

> +	    filemap_range_needs_writeback(inode->i_mapping, 0, LLONG_MAX)) {

[Severity: Medium]
Can filemap_range_needs_writeback() over (0, LLONG_MAX) trigger an O(N)
scan of clean cached folios under rcu_read_lock()?

Whenever either root tag is set, filemap_range_needs_writeback() calls
filemap_range_has_writeback(), which walks every leading clean folio from
index 0 without cond_resched().  On large files with dirty pages near the
tail, every writable close pays that linear scan inside rcu_read_lock().

For the full mapping, checking mapping_tagged() for PAGECACHE_TAG_DIRTY
or PAGECACHE_TAG_WRITEBACK directly gives the same answer in O(1).

> +		if (current->flags & PF_KTHREAD) {
> +			filemap_flush(inode->i_mapping);

[Severity: High]
Can filemap_flush() still stall delayed_fput_work on a hung mount?

WB_SYNC_NONE only skips waiting for writeback completion; submission
still runs synchronously in the kworker and can block in folio_lock()
(writeback_get_folio()), smb2_wait_mtu_credits() when credits <=3D 0 before
CifsNeedReconnect, or cifs_call_async() on cifs_server_lock() and send.

On SMB1 hard mounts, cifs_async_writev() -> small_smb_init() also blocks
indefinitely in cifs_reconnect_tcon().  Because delayed_fput() drains
delayed_fput_list serially in one global work item, stalling here blocks
deferred file teardown system-wide.

> +		} else {
> +			filemap_fdatawrite(inode->i_mapping);

[Severity: High]
Does filemap_fdatawrite() enter unkillable D-state sleeps before
cifs_wait_writeback_killable() is ever reached?

filemap_fdatawrite() uses WB_SYNC_ALL, so when writeback is already in
flight, netfs_writepages() -> netfs_wb_begin_wait() sleeps in
TASK_UNINTERRUPTIBLE until it completes.  folio_prepare_writeback() also
calls unkillable folio_wait_writeback() on dirty folios under writeback.

On a hard mount to an unreachable server, a task calling munmap() or
close() while writeback is active hangs in unkillable D state and ignores
SIGKILL.

> +			cifs_wait_writeback_killable(inode->i_mapping, 0,
> +						     LLONG_MAX);
> +		}
> +	}

[Severity: High]
Will a killed or exiting process still hang unkillably here during
do_exit()?

do_exit() calls exit_signals() before exit_mm(), exit_files(), and
exit_task_work().  exit_signals() sets PF_EXITING and drains
tsk->pending.signal, so fatal_signal_pending(current) is always false
when exit_task_work() runs ____fput() -> cifs_close().

Because wants_signal() rejects new signals once PF_EXITING is set, no
subsequent SIGKILL can wake folio_wait_writeback_killable().  A task
holding dirty MAP_SHARED pages on a hard mount to an unreachable server
then hangs permanently in D state inside do_exit().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213210826.8512=
c0d642c0a504@gmail.com?part=3D1
