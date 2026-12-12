Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797089964;
	b=sriZS/96JIE3HuSqMye2KHGUl3KRt1F++WNPEZOcg6hcB77czoAzXmD0FLzOIyJMnJCo
	 JwGPRl8+XgLMNfWx5GMKmVkzb7+7pjnuaTMjz5U3e5yVPK5DYEAKLM4edKpf4zl0xdBGk
	 qdotSia653GozKKpX3OD7wpvw2ZN2clWWaPT6ueWJDWfp5C1PLa7FSZIYOzU8vGkCNB85
	 HfvRer1MfwMz/nJyDke9L9MMRSwX7doxTGO7rWGUjgBGXNv8A+I1RzB2POhS7EnSOtAfu
	 ZFIzq4OIiddDCK47GM/2Wx0wcGKC29rKl64A1D5r16w7S56pNchkR5eAg80qWd2psmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797089964;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=lxh725i4RlKIr37v2olaGLVnP7zQBhLfDGoNqFSWURs=;
	b=qv1p/QtuPx/lcCytIf9di/PjXsGbTkz2Dqn/UrbH4MDEh8ZktcDVO9g4+/br3HljVGhJ
	 Ua/IhV0AjUZDF7zkSgk8JxExMUVrESnbD1Y1CPgKotDrzQPGv0qBSOlJtLLfGVL9wXSI7
	 /a7EKAwjE1aK5zQ1guJvv24rlFeCPdhi7L/Vt50/zsuExkTRFAava4MMkfDwkXGN/GZdY
	 1n3AXxVc1Zt00jXY4/jfEfsAHdhoKMhKIHhIAwzx1D5CTDTjkNFZjfVljmNwzfY5zRXIq
	 /lz6luwxuadjmotZ2Pdv9w4uoGb28U4gIZpw1qqxTdco3dfzZCzz3KFV0ahQIeY9z/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EnxB1JV9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71848606A31D
	for <linux-cifs@vger.kernel.org>; Sat, 12 Dec 2026 15:39:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EnxB1JV9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 292791F00936;
	Sat, 12 Dec 2026 15:39:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797089964;
	bh=lxh725i4RlKIr37v2olaGLVnP7zQBhLfDGoNqFSWURs=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=EnxB1JV9iYHu0Qcbe4Ey7ZEJ7/cgDD+AgaCR6pVx3juesL1ZQMODn8mlteQm8u1h6
	 HRVvy6R1Vthyc0YP5qgF5gaYtym2ld86qn7Sd0K4bJQlxZuiRMXTE1PbnQGUiGqDpF
	 L9hpsmYdUHkiT2MZi1PJ4qx4R75Shig/8WZDrZ2miugFIrCRy01g8G/7T2a6fE+C8M
	 9SIYTPs2TzuT9Ly+N27i+gcMtCuhUJXWe3SlK/X4HBY50VBa7b8yMihZG7l/boWS6Z
	 n+R3fbSIdcWllbZ84gf7Aui7DZOgAa1HoivA+K1AyRumGXnvOTy78pA6WRJ86tAws2
	 HzDZWkTySCvVg==
Message-ID: <sashiko-outbox-265745@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 12/12] smb: client: don't drop own exclusive lock
 when testing for conflicts
Reply-To: sashiko-reviews@lists.linux.dev
To: "Paulo Alcantara" <pc@manguebit.org>, linux-cifs@vger.kernel.org
In-Reply-To: <20261212150610.1422288-13-pc@manguebit.org>
References: <20261212150610.1422288-1-pc@manguebit.org>
 <20261212150610.1422288-13-pc@manguebit.org>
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
Date: Sat, 12 Dec 2026 15:39:22 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] smb: client: TOCTOU race between cifs_lock_test() and
  cifs_getlk() probe
- [Medium] smb: client: excl_lock_same_range() races with
  cifs_relock_file() on reconnect
- [Medium] smb: client: racy lock_epoch read in smb2_locks_pushed()
- [Medium] smb: excl_lock_same_range() trusts cifs_lock_held() on
  invalidated handles
--

commit 0961bc6deebb2f8f098f0bf4303fd22f46d6c0b2
Author: Paulo Alcantara <pc@manguebit.org>

smb: client: don't drop own exclusive lock when testing for conflicts

This commit adds excl_lock_same_range() so cifs_lock_test() reports
F_UNLCK without probing the server when the current handle already holds
an exclusive mandatory byte-range lock on the exact tested range.

> diff --git a/fs/smb/client/file.c b/fs/smb/client/file.c
> index 1e26c19b59618..6ec2f5e52eb63 100644
> --- a/fs/smb/client/file.c
> +++ b/fs/smb/client/file.c
> @@ -2310,6 +2310,20 @@ cifs_find_lock_conflict(struct cifsFileInfo *cfile=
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
> +	list_for_each_entry(li, &cfile->llist->locks, llist) {
> +		if (li->offset =3D=3D offset && li->length =3D=3D length &&
> +		    !(li->type & shared_type) && !li->pending &&
> +		    cifs_lock_held(cfile, li))
> +			return true;
> +	}
> +	return false;
> +}
> +
>  /*
>   * Check if there is another lock that prevents us to set the lock (mand=
atory
>   * style). If such a lock exists, update the flock structure with its

[Severity: Medium]
Can excl_lock_same_range() falsely return true after a disconnect
invalidates cfile?

On reconnect, cifs_mark_open_files_invalid() sets cfile->invalidHandle
without incrementing cfile->lock_epoch, which only bumps in
cifs_reopen_file().  If the server dropped a non-durable handle and another
client locked the range, cifs_lock_held() still returns true until reopen.

Calling F_GETLK or F_OFD_GETLK on that exact range then short-circuits to
F_UNLCK instead of reporting the conflict.  Reopening an invalidated handle
in cifs_getlk() before testing, as cifs_lock_release() does, would update
lock_epoch for fresh handles while preserving durable ones.

[Severity: Medium]
Does excl_lock_same_range() race with cifs_relock_file() after a
reconnect?

cifs_reopen_file() increments cfile->lock_epoch and releases fh_mutex
before calling cifs_relock_file(), which only takes a read lock on
cinode->lock_sem and therefore runs concurrently with cifs_lock_test():

CPU0                                  CPU1
cifs_reopen_file()
  cfile->lock_epoch++
  mutex_unlock(&cfile->fh_mutex)
  cifs_relock_file()
    down_read_nested(&lock_sem, ...)
                                      cifs_lock_test()
                                        down_read(&lock_sem)
                                        excl_lock_same_range()
                                          cifs_lock_held() =3D=3D false
                                        up_read(&lock_sem)
                                        return 1
    smb2_lockv()  /* relocks */
                                      cifs_getlk()
                                        mand_lock() lock+unlock
                                          <-- drops relocked excl lock
    smb2_locks_pushed()
      li->epoch =3D cfile->lock_epoch

Because li->epoch is updated only after smb2_lockv() (or cifs_lockv())
returns, cifs_getlk() can probe right after the exclusive lock is
reacquired.  The unlock drops that exclusive lock while smb2_locks_pushed()
marks it held in the new epoch, and leaks the shared probe lock.

[Severity: Medium]
Can a concurrent reopen cause smb2_locks_pushed() or cifs_locks_pushed() to
stamp a lock from an old handle with the new lock_epoch?

Unlike cifs_lock_send(), smb2_push_mand_fdlocks() and
cifs_push_mandatory_locks() send lockv without cfile->fh_mutex and read
cfile->lock_epoch afterwards:

CPU0                                  CPU1
cifs_push_locks()
  smb2_lockv() on FID1 (epoch 1)
                                      /* disconnect */
                                      cifs_reopen_file()
                                        mutex_lock(&cfile->fh_mutex)
                                        open FID2
                                        cfile->lock_epoch =3D 2
                                        mutex_unlock(&cfile->fh_mutex)
  smb2_locks_pushed()
    li->epoch =3D 2  <-- wrong epoch
                                      cifs_relock_file()
                                        smb2_lockv() -> -EACCES

If another client took a conflicting lock during the disconnect,
cifs_relock_file() fails to reacquire li on FID2, yet li->epoch already
matches cfile->lock_epoch.  excl_lock_same_range() then skips the server
probe and reports F_UNLCK, hiding the remote conflict.

Snapshotting cfile->lock_epoch under cfile->fh_mutex before sending lockv,
as cifs_lock_send() does, would prevent stamping locks with a newer epoch.

> @@ -2340,7 +2354,9 @@ cifs_lock_test(struct cifsFileInfo *cfile, __u64 of=
fset, __u64 length,
>  			flock->c.flc_type =3D F_RDLCK;
>  		else
>  			flock->c.flc_type =3D F_WRLCK;
> -	} else if (!cinode->can_cache_brlcks)
> +	} else if (!cinode->can_cache_brlcks &&
> +		   !excl_lock_same_range(cfile, offset, length,
> +					 server->vals->shared_lock_type))
>  		rc =3D 1;
>  	else
>  		flock->c.flc_type =3D F_UNLCK;

[Severity: Medium]
Is there a race between cifs_lock_test() dropping cinode->lock_sem and
cifs_getlk() probing the server?

cifs_lock_test() releases cinode->lock_sem before returning 1, and
cifs_getlk() then runs server->ops->mand_lock() without holding
cinode->lock_sem or cfile->fh_mutex:

CPU0                                  CPU1
cifs_lock_test()
  down_read(&cinode->lock_sem)
  excl_lock_same_range() =3D=3D false
  up_read(&cinode->lock_sem)
  return 1
                                      cifs_setlk() /* F_WRLCK */
                                        cifs_lock_send()
                                          mand_lock() excl lock
                                        cifs_lock_settle()
cifs_getlk()
  mand_lock() shared probe
  mand_lock() unlock
    <-- drops CPU1's excl lock

Because the shared probe stacks on CPU1's exclusive lock on the same
handle, the subsequent unlock drops CPU1's exclusive lock on the server
while the client still treats it as held, and leaves the untracked shared
probe lock behind.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212150610.1422=
288-1-pc@manguebit.org?part=3D12
