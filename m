Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797402599;
	b=KOwPMZP6G5QFTBzKuF5MLqrfym1SZOsKGCEDWs8A0+AoI+gU1jkchBSlBC4je8HVOQQT
	 NGSs3XBiw46MSrdK2zQrOHAg/xVl8z2RPjbaTgXClWRZRQWzbC1691KMtds/FKidtY+10
	 XAQoP71fr4dbzXyt3+kmG9vEW2GQ1hVmzFr3eiBC+p9x7Ix0A7eFF/ExfPSgDEugulE6x
	 ZVk43MWPFxzSuVX4SdCg+kSZYaTAzjzyRF1AySFq8FCH+2pqFm9cUh8sG8ps+hNzQ/r4V
	 qD/yrMENwu5CqJEhG/oKXokmBsPOT+uvjhCyqRCqmZrtkBH21nx0ZAF1CNAevDBtxzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797402599;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=pN4Lm1tAOYuZIuNPqefUFGgLUrTbcLSH5h5dqAiGXt8=;
	b=necvhX2bf/zTO5swNR82sL6YvnRd8lwCYCEeDCMuHz7zyvBQoACjOZ9oOgp7oedESC5x
	 oPbflSA/X6aqPdadxzl+PiNwhZTBh996bClD/Exk4l5Ldx6NT1SiSP7D3i7zu4C6ROSm4
	 VwiIiBE5CeZ3FsMtO+z80IHpCaHy35wn/SrKbd/v+e8u8AuISODbvTPJOIpgAwokH1NEB
	 kZ8HKJ56ofD+1OrHST/KLIb3oWfZfACZXOqIVqtbP+IMtTroCD2chRz7enc2aCGMdZhdA
	 otHkkmYGU6iRSPzOa4UxbfCvt7ZPM8dpMjCkn+66/j+WpCvXvHDX7F2keXswdJMdnjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YBtFe+XY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5C7A606A31F
	for <linux-cifs@vger.kernel.org>; Wed, 16 Dec 2026 06:29:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YBtFe+XY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 578EA1F00936;
	Wed, 16 Dec 2026 06:29:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797402599;
	bh=pN4Lm1tAOYuZIuNPqefUFGgLUrTbcLSH5h5dqAiGXt8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YBtFe+XYKqR9vFOAolADE45SjsJ09fTQza8GNlqxTPWKkfG0ao+SIuWMk2chR2aZB
	 n2B6SuNCzFw1ZJW+S8tsG8R8Zvcx95Vpvz7zmK7pq6S9N9cwBmQ9aY3P7HpECLi9Si
	 Bd1NNv2ujB+ELO3DfnFLsWc9iPqNmf7OTBvWmB+e9HWz8QOk59z20uRED1R4eZK5Ny
	 plenmKCtXdkHRkuQ6Yk2RPyxaIjh4y3ZuI1x3OwroZfsON837pP64n6lD3Yw+aVpTc
	 R8lByxUamKuaNrTN5MPY6grgqTDok80+f42pgv8FHcvE0CeuStjjdYhljsKzJIV/ha
	 FvJhzNX2sQvXg==
Message-ID: <sashiko-outbox-272311@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 1/3] smb: client: flush dirty pages on writable
 handle release
Reply-To: sashiko-reviews@lists.linux.dev
To: "Peter Graham" <petegeeg@gmail.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261216061041.1316dd57245463b3@gmail.com>
References: <20261216061041.be6eb077c79257af@gmail.com>
 <20261216061041.1316dd57245463b3@gmail.com>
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
Date: Wed, 16 Dec 2026 06:29:58 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] smb: client: cifs_close() filemap_flush() stalls
  delayed_fput_work and exit
- [High] smb: client: cifs_close() hangs on disconnected SMB1 mounts in
  reconnect
- [Medium] smb: client: Cc: stable omits 75f5c412fa867 unmount
  busy-dentry prerequisite
- [Medium] smb: client: unconditional full-inode filemap_flush() in
  cifs_close()
--

commit 79428232ec91a8860288dadfbc95d7d91767f02d
Author: Peter Graham <petegeeg@gmail.com>

> smb: client: flush dirty pages on writable handle release
>
> Dirty MAP_SHARED pages can be silently lost on munmap, process exit or
> unmount when the writable file descriptor was closed earlier, because
> later writeback finds no writable handle and fails with -EBADF. Start
> writeback with filemap_flush() in cifs_close() while the writable handle
> is still open and the mapping has dirty pages. Each submitted request
> pins a writable handle in cifs_begin_writeback() until completion, so
> cifs_close() does not wait for it. Using WB_SYNC_NONE avoids waiting on
> writeback already in flight, with the known limit that dirty pages can
> still be lost when another writeback holds the inode writeback lock or a
> folio is already under writeback.
>
> Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
> Cc: stable@vger.kernel.org # 6.10.x: 1d1981b7910c: smb: client: fail writ=
eback sends and reopens fast when the server is gone
> Cc: stable@vger.kernel.org # 6.10.x
> Assisted-by: Claude:claude-opus-5-5
> Assisted-by: Gemini:gemini-4-neon
> Signed-off-by: Peter Graham <petegeeg@gmail.com>

[Severity: Medium]
Should the stable backport also list 75f5c412fa86 ("smb: client: fix busy
dentry warning on unmount after DIO") as a prerequisite?

filemap_flush() starts an asynchronous netfs_io_request whose
cifs_begin_writeback() pins cfile->dentry until netfs_free_request() and
cifsFileInfo_put_work() drop it after cifs_close() has returned and
__fput() has released the mount.

75f5c412fa86 does not carry a Cc: stable tag, so on 6.10.x+ stable trees
without its cifs_kill_sb() wait on cifs_sb->outstanding_rreq and workqueue
flushes, an unmount right after release can hit shrink_dcache_for_umount()
busy-dentry warnings.

> diff --git a/fs/smb/client/file.c b/fs/smb/client/file.c
> index 2cc54cc155562..3c35f2f978b07 100644
> --- a/fs/smb/client/file.c
> +++ b/fs/smb/client/file.c
> @@ -1990,6 +1990,14 @@ int cifs_close(struct inode *inode, struct file *f=
ile)
>  	struct cifs_deferred_close *dclose;
>  	struct cifs_tcon *tcon;
> =20
> +	/*
> +	 * Start best-effort writeback while a writable handle is still open;
> +	 * each submitted request pins its own handle until completion.
> +	 */
> +	if (file->private_data && (file->f_mode & FMODE_WRITE) &&
> +	    mapping_tagged(inode->i_mapping, PAGECACHE_TAG_DIRTY))
> +		filemap_flush(inode->i_mapping);

[Severity: High]
Can this filemap_flush() stall delayed_fput_work system-wide or hang
exiting tasks in do_exit()?

cifs_close() runs in PF_KTHREAD context from delayed_fput_work and in
PF_EXITING tasks after exit_signals() has drained pending signals.  In
both contexts fatal_signal_pending(current) is permanently false, so
cifs_writeback_dying() does not defer subrequests to cifs_writeback_wq.

Even under WB_SYNC_NONE, submission still sleeps without a timeout on a
live connection: smb2_wait_mtu_credits() sleeps in wait_event_killable()
when server->credits <=3D 0, and cifs_call_async() falls back to
wait_for_free_request() and cifs_server_lock() when scredits <=3D 8.

writeback_get_folio() also calls uninterruptible folio_lock().  A slow or
credit-withholding server can head-of-line block the single global
delayed_fput_work item across unrelated filesystems or hang exiting
processes unkillably in do_exit().

[Severity: High]
Does this hang cifs_close() indefinitely on a disconnected hard SMB1
mount?

Previously _cifsFileInfo_put() skipped network I/O when
tcon->need_reconnect was set.  The nowait writeback path from
1d1981b7910c ("smb: client: fail writeback sends and reopens fast when
the server is gone") only covers SMB2/3.

On SMB1, open_file->invalidHandle stays false while disconnected and
cifs_wait_mtu_credits() ignores nowait, returning 0 instead of -EAGAIN.
cifs_async_writev() -> small_smb_init() -> cifs_reconnect_tcon() then
calls cifs_wait_for_server_reconnect() with nowait =3D false.

On a hard mount, that loops until reconnect or signal, stalling
delayed_fput_work, hanging do_exit(), or deadlocking umount -f before
__fput() can reach mntput() -> cifs_kill_sb() to set tcon->dying.

[Severity: Medium]
Won't this start full-inode writeback on every writable struct file
release even when other writable handles remain open?

cifs_open() reuses an existing writable cifsFileInfo when flags match
(incrementing cfile->count), and opens with differing flags or fsuids add
separate entries to cinode->openFileList.  In either case releasing one
struct file does not remove the last writable handle.

Previously releasing a shared handle (cfile->count > 1) just dropped the
refcount in _cifsFileInfo_put() with no I/O.  Flushing the whole mapping
unconditionally breaks page-cache write coalescing and amplifies SMB write
RPCs on shared writable files.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216061041.be6e=
b077c79257af@gmail.com?part=3D1
