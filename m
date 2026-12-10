Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913647;
	b=dw/nFBGFLmGKxTCeNsc9MBaSEs8CuQByBvLiVTr4HUmpqPjJMWCIWq16fGeNpnFNbCCR
	 lH/0w3KUGaAMpghq6B8FCclCPkfCHCjHyiVzJlsEFyb7zKtFQuhpzrYH1S/ieMr9a/jzB
	 c/UrRpOEmdz8ZafbuMKpLngMDb0Mch2rR90Y67VBm2vLugTHcdDZUMWG8BAU0CecqK23e
	 2jC5WifP5cjJiYWk5fN6veg1CEdzc1Kc0K4r/KyGSUEYTVnhh7oiu0RN7DB7A92lL+FXL
	 EMGdjpNUx/M/t6tdv6fYyzsgLDwhtd+7BdCOWoY6UtLr47Rb78cs6ZEhiG6OlA1Obow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913647;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=mjIg3o1RcdKpPA+DNhGsbUZ179y8d9rEiKO8CQ3WbE8=;
	b=4gIHI3YKBuHsTs2dnPNXJO2OTRuavApIBScy9lwRw/BgE9w6ZK0AM88XleyBHfbBu5tj
	 7STbe438a+VAnFxrOJvYdWSM86FIYgi+3RZpe7MEa7lC/UU931m+r7KHaI3WYT0r1pnqk
	 O2Jr/RipHORx7YWjZ8khqfKJD5xgim+U4cDtCgd/EGntn+P0qliiAFyxaaSV8hmqtH9zZ
	 iRHX9ujrqYoPhB7a/XsZYDUlqe6u7HbeEz+aEl29zHieYT2XGLCRg3tmSTt7y21ZjNNkX
	 w+mkS5UjEY9sS4e80+nQb0V3jbBylSFriWTz+9bS30baiOX4vobbpaOFzOsGf6MgWeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Oo1qx9FO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09CBD606A327
	for <linux-cifs@vger.kernel.org>; Thu, 10 Dec 2026 14:40:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Oo1qx9FO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 989581F00A07;
	Thu, 10 Dec 2026 14:40:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796913646;
	bh=mjIg3o1RcdKpPA+DNhGsbUZ179y8d9rEiKO8CQ3WbE8=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=Oo1qx9FO68DNwFP7U6B7Kwmv3Vs1oA38AnPI6u/fOHVaGF5S1XwJtWVHn/77oQp8y
	 TQEB3Ha8xZJ3MNvvV+QPdn/K3vMZ2shmZdKCUYIBoh/HCpLlDQq4KrukOhxxZqgS0K
	 T99i/3gl7zrVDyifHxernfdfiCYLG6bWZcqOOXeuLhNz007kd+JA0NLO8shi7k3Npf
	 Yqv66Ce9mOn7jd0TVPHb7HnSPs9ohBHHbXr2ZaSSH2t+k2f57LCNznTRypym7XOjB9
	 QCHDpxEtubf3UynEvY8T4LtOU2FKgAcdQwZrFFZKCOBU9Q1yCDFNi4GErOlpoHmKsA
	 DDXiSR5sr35oA==
Message-ID: <sashiko-outbox-261328@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 4/5] smb: client: drop the byte-range lock if the VFS
 rejects it
Reply-To: sashiko-reviews@lists.linux.dev
To: "Paulo Alcantara" <pc@manguebit.org>, linux-cifs@vger.kernel.org
In-Reply-To: <20261210142448.733335-5-pc@manguebit.org>
References: <20261210142448.733335-1-pc@manguebit.org>
 <20261210142448.733335-5-pc@manguebit.org>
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
Date: Thu, 10 Dec 2026 14:40:46 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] smb: client: use-after-free reading lock->id after
  cifs_lock_add_if()
- [Medium] smb: client: cifs_lock_undo() leaks stacked locks and stuck
  waiters
- [Medium] smb: client: cifs_lock_undo() leaks server lock on signal or
  unlock error
--

commit 079d326a75788bb72cfbd7606fc37c2cc7ea9842
Author: Paulo Alcantara <pc@manguebit.org>

smb: client: drop the byte-range lock if the VFS rejects it

This commit assigns a unique id to each cifsLockInfo and adds
cifs_lock_undo() to remove the entry, wake its waiters, and unlock the
range on the server when locks_lock_file_wait() fails in cifs_setlk().

> diff --git a/fs/smb/client/file.c b/fs/smb/client/file.c
> index d20655fae6bad..c359ad5f1be4f 100644
> --- a/fs/smb/client/file.c
> +++ b/fs/smb/client/file.c

[ ... ]

> @@ -2343,6 +2346,45 @@ cifs_lock_add_if(struct cifsFileInfo *cfile, struc=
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
> +		if (li !=3D lock && li->offset =3D=3D lock->offset &&
> +		    li->length =3D=3D lock->length)
> +			return true;
> +	}
> +	return false;
> +}
> +
> +static void cifs_lock_undo(struct cifsFileInfo *cfile, u64 id, unsigned =
int xid)
> +{
> +	struct cifsInodeInfo *cinode =3D CIFS_I(d_inode(cfile->dentry));
> +	struct TCP_Server_Info *server;
> +	struct cifsLockInfo *li;
> +
> +	server =3D tlink_tcon(cfile->tlink)->ses->server;
> +	cifs_down_write(&cinode->lock_sem);
> +	list_for_each_entry(li, &cfile->llist->locks, llist) {
> +		if (li->id !=3D id)
> +			continue;
> +		if (!cinode->can_cache_brlcks) {
> +			if (lock_range_stacked(cfile, li))
> +				break;

[Severity: Medium]
Does breaking out on lock_range_stacked() leave the rejected cifsLockInfo
stuck on cfile->llist->locks and its waiters asleep?

Breaking here skips list_del(), cifs_del_lock_waiters(), and kfree().
When two owners share a cfile (for example, parent and child taking F_RDLCK
on the same range) and the second owner's locks_lock_file_wait() fails, its
entry stays on cfile->llist->locks.  The first owner's unlock skips it due
to the owner check in smb2_unlock_range(), and closing the second owner's
fd never calls cifs_lock() once flc_posix is empty, leaving the ghost lock
blocking later conflicting locks until cfile is closed.

lock_range_stacked() also ignores li->type, so a failed FL_OFDLCK upgrade
from F_RDLCK to F_WRLCK on the same range matches the existing read lock
and leaves the exclusive entry behind to block other handles.  Even for a
same-owner stacked lock on a non-stacking server, keeping both entries
causes a later unlock to batch two unlocks for the same range, failing the
second and rolling back both.

> +			server->ops->mand_lock(xid, cfile, li->offset,
> +					       li->length, li->type, 0, 1,
> +					       false);
> +		}
> +		list_del(&li->llist);
> +		cifs_del_lock_waiters(li);
> +		kfree(li);
> +		break;

[Severity: Medium]
Can server->ops->mand_lock() fail with a pending signal here and leak the
server-side byte-range lock?

When locks_lock_file_wait() fails with -ERESTARTSYS due to a signal, the
signal is still pending when cifs_lock_undo() runs.  On both SMB1 and
SMB2/3, __smb_send_rqst() returns -ERESTARTSYS immediately if
fatal_signal_pending(current) is true without sending the unlock (for
example, SIGKILL while another process still holds cfile open).

On SMB1, CIFSSMBLock() also keeps CIFS_INTERRUPTIBLE_WAIT set for
non-blocking unlocks, so wait_for_response() aborts on any pending
non-fatal signal as well.  Because cifs_lock_undo() ignores the return
value and frees li anyway, client tracking is lost while the server retains
the lock until cfile is closed, blocking overlapping locks from other
handles.

[ ... ]

> @@ -2938,6 +2981,7 @@ cifs_setlk(struct file *file, struct file_lock *flo=
ck, __u32 type,
>  			kfree(lock);
>  			return rc;
>  		}
> +		lock_id =3D lock->id;
>  		if (!rc)
>  			goto out;

[Severity: High]
Is reading lock->id after cifs_lock_add_if() a use-after-free?

When cinode->can_cache_brlcks is true, cifs_lock_add_if() links lock onto
cfile->llist->locks, drops cinode->lock_sem, and returns 0.  Because
vfs_lock_file() does not serialize concurrent f_op->lock() calls on the
same struct file, another thread with the same lock owner can unlock and
free lock before cifs_setlk() reads lock->id:

CPU0                                CPU1
cifs_setlk()
  cifs_lock_add_if()
    list_add_tail(&lock->llist, ...)
    up_write(&cinode->lock_sem)
                                    smb2_unlock_range()
                                      cifs_down_write(&cinode->lock_sem)
                                      list_del(&li->llist)
                                      kfree(li)
  lock_id =3D lock->id;  <-- use-after-free

If the freed slab slot is reused for a new cifsLockInfo, lock_id captures
another lock's id and a failing locks_lock_file_wait() causes
cifs_lock_undo() to delete and unlock an unrelated active lock.  Saving
lock_id right after cifs_lock_init() succeeds avoids dereferencing lock
after publication.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210142448.7333=
35-1-pc@manguebit.org?part=3D4
