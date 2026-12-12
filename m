Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797089886;
	b=FoXe98SYNhK6hG7BsBnm3nn49tsn/O5cT9p8OpojaOARZngh5x70Az9xSfopTXEbrxMr
	 G+zpsLRjFMNVObHUJsqIY9YjZzWeiG7ec408ih1OQv90ibBAE1twx/qc5IkJDlvnY3L84
	 W4SPbWUKOZUmCGroForITFaT2Q6qGj7V8/kIshWe7U1uXur1k92qOBMyi7Jo1vNTIVizX
	 3MbHQO5RhprRF+zMmdq2rBDlMGhiGceLDLm5sM5/z49H4Z9BdQ077uuWjoGSNAAE84BnG
	 y9aVJOCviQ/DfLgS0iDuS3+HRsGumgYObhAvjCg2durT/kfUpaQhXa+wdXWvxyQ2EmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797089886;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=WeaLLVjZpoGyFMZ4iAbNiZ8moVMB6ORcmnzJ2hB2ZQI=;
	b=42qNc6gJMMZksaqLIkpsFG99TSuPfk6RfsCgGLYjurlO2CsWhv00oj6U6lGBWw1xwjri
	 q7R+VZRmhW5ie6v5YUwK9Vr45/w97mgOUE1dDWwXLNDEs88KPpGF2f+cxF1IXmmmK4EWN
	 q7LdT3b5d4v6u1QzT6WmdNT8u5Js/wUJEo+A7xINNul+wk8dZJU3SM/YT+p6PCYqHjO2F
	 RDxXp0vHOCF/M/YVdmzanbQ/VJMCM1kdxPaBgyMVMhz00ntM8811M14I45U3/4Xd77dCZ
	 +ZLFqxEZ+qSyAwCYhr7YTh0m33AiULAGNwXXw+RsB4/lonGT3TO68vZywkvUXLLeFMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gR2heJNn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8707606A31D
	for <linux-cifs@vger.kernel.org>; Sat, 12 Dec 2026 15:38:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gR2heJNn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2CFA71F01562;
	Sat, 12 Dec 2026 15:38:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797089886;
	bh=WeaLLVjZpoGyFMZ4iAbNiZ8moVMB6ORcmnzJ2hB2ZQI=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=gR2heJNnK9BKfyXNK/XPoGVW98DKTtXfwyGYF6/iahM1VtQbJNXQSLhYYJhhmli3p
	 /hTGzil8ONM52r5U+z2NDQnkEB0Eia9leejDFTb9g7nLmTG1etp2jaDvhx5ZAbsrjZ
	 CFU5J2ArUZYPNsCwazH9i/JADS4BpZE1PxD2Ecmjd8gNasgkEaQtM8coFyWMqHOStX
	 yxxaM0epz/fDvhQjf2PHkWxv/OV9NmbhFsJIUlw4C7rsHvVsow6TSK4ioIgwJnCp34
	 Zpp7mfpKf6n5AZO6VEJlhLCRWNVVCku2GD+6pQUoJ4HmSzGyd3sdGt3MtuhJ4CYdPz
	 /EMDZUeK8oAIg==
Message-ID: <sashiko-outbox-265744@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 10/12] smb: client: add byte-range locks to the list
 before sending them
Reply-To: sashiko-reviews@lists.linux.dev
To: "Paulo Alcantara" <pc@manguebit.org>, linux-cifs@vger.kernel.org
In-Reply-To: <20261212150610.1422288-11-pc@manguebit.org>
References: <20261212150610.1422288-1-pc@manguebit.org>
 <20261212150610.1422288-11-pc@manguebit.org>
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
Date: Sat, 12 Dec 2026 15:38:05 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] smb: client: infinite retry loop on non-conflict -EACCES in
  cifs_lock_wait()
- [Medium] smb: client: missing read-oplock reset before retry in
  cifs_lock_wait()
- [Medium] smb: client: client-side polling in cifs_lock_wait()
  regresses blocking locks
- [Medium] smb: client: O(N^2) waiter wakeup storm on shared handles in
  cifs_lock_wait()
--

commit 672fe2bfe5790cc0b5dadc30c9a34ce3146d8d16
Author: Paulo Alcantara <pc@manguebit.org>

smb: client: add byte-range locks to the list before sending them

This commit inserts mandatory byte-range locks into the file's lock list
as pending before sending them to the server, and replaces server-side
blocking waits with client-side retry polling in cifs_lock_wait().

> diff --git a/fs/smb/client/file.c b/fs/smb/client/file.c
> index 10390c7c3d35e..9122ade0c707a 100644
> --- a/fs/smb/client/file.c
> +++ b/fs/smb/client/file.c

[ ... ]

> @@ -2392,6 +2439,42 @@ cifs_lock_add_if(struct cifsFileInfo *cfile, struc=
t cifsLockInfo *lock,
>  	return rc;
>  }
> =20
> +static int cifs_lock_wait(struct cifsFileInfo *cfile,
> +			  struct cifsLockInfo *lock, unsigned int xid)
> +{
> +	struct cifsInodeInfo *cinode =3D CIFS_I(d_inode(cfile->dentry));
> +	unsigned int delay =3D CIFS_LOCK_RETRY_MIN_MS;
> +	struct TCP_Server_Info *server;
> +	int rc;
> +
> +	server =3D tlink_tcon(cfile->tlink)->ses->server;
> +	do {
> +		cifs_down_write(&cinode->lock_sem);
> +		list_del(&lock->llist);
> +		lock->pending =3D false;
> +		cifs_del_lock_waiters(lock);
> +		up_write(&cinode->lock_sem);

[Severity: Medium]
Can calling cifs_del_lock_waiters() on every -EACCES retry cause an O(N^2)
wakeup storm when multiple owners share the same open file?

When N owners block on a range held by a remote client, waiters 2..N queue
on the first pending lock's blist.  When it gets -EACCES, all N - 1 waiters
wake at once, contend on cifs_down_write(&cinode->lock_sem), and re-queue on
the next pending waiter's blist, cascading through all N waiters.

This produces O(N^2) wakeups and lock_sem write acquisitions (with 10 ms
trylock sleeps that also stall concurrent I/O) plus N failing RPCs per poll
round.

> +
> +		if (msleep_interruptible(delay)) {
> +			kfree(lock);
> +			return -ERESTARTSYS;
> +		}
> +		delay =3D umin(delay * 2, CIFS_LOCK_RETRY_MAX_MS);
> +
> +		rc =3D cifs_lock_add_if(cfile, lock, true, xid);
> +		if (rc <=3D 0) {
> +			if (rc)
> +				kfree(lock);
> +			return rc;
> +		}
> +		rc =3D server->ops->mand_lock(xid, cfile, lock->offset,
> +					    lock->length, lock->type, 1, 0,
> +					    false);

[Severity: Medium]
Should this retry also zap the mapping and reset a read-only oplock before
calling mand_lock(), as cifs_setlk() does before the first attempt?

While cifs_lock_wait() sleeps with lock unlinked, cifs_has_mand_locks() can
return false, allowing a concurrent open to install CIFS_CACHE_READ:

CPU0                              CPU1
cifs_lock_wait()
  list_del(&lock->llist)
  msleep_interruptible(delay)
                                  cifs_new_fileinfo()
                                    cifs_has_mand_locks() -> false
                                    installs CIFS_CACHE_READ
  cifs_lock_add_if()
  server->ops->mand_lock() -> 0   <-- lock granted with read oplock

Once granted, the inode holds a mandatory lock while CIFS_CACHE_READ and
cached pages remain active, risking stale reads or page-read conflicts with
non-overlapping locks on servers that delay read-lease breaks.

> +	} while (rc =3D=3D -EACCES);
> +	cifs_lock_settle(cfile, lock, rc);
> +	return rc;
> +}

[Severity: High]
Will this loop forever if mand_lock() returns -EACCES for a permanent error
rather than lock contention?

STATUS_ACCESS_DENIED, SMB1 ERRnoaccess, smb2_verify_signature(), and
reconnect auth failures all map to -EACCES, the same errno as
STATUS_FILE_LOCK_CONFLICT and STATUS_LOCK_NOT_GRANTED.  A blocking
flock(fd, LOCK_EX) on an O_RDONLY file can hit STATUS_ACCESS_DENIED here.

Previously, passing wait_flag to the server let those errors return -EACCES
immediately.  Now the syscall hangs indefinitely, polling the server once
per second and taking cinode->lock_sem for write twice per retry until
signaled.

[ ... ]

> @@ -3006,13 +3089,13 @@ cifs_setlk(struct file *file, struct file_lock *f=
lock, __u32 type,
>  		}
> =20
>  		rc =3D server->ops->mand_lock(xid, cfile, flock->fl_start, length,
> -					    type, 1, 0, wait_flag);
> -		if (rc) {
> -			kfree(lock);
> +					    type, 1, 0, false);
> +		if (rc =3D=3D -EACCES && wait_flag)
> +			rc =3D cifs_lock_wait(cfile, lock, xid);
> +		else
> +			cifs_lock_settle(cfile, lock, rc);
> +		if (rc)
>  			return rc;
> -		}
> -
> -		cifs_lock_add(cfile, lock);
>  	} else if (unlock)
>  		rc =3D server->ops->mand_unlock_range(cfile, flock, xid);

[Severity: Medium]
Does unconditionally passing wait=3Dfalse to mand_lock() regress latency and
fairness for contended multi-client blocking locks?

Previously, SMB2/3 servers queued blocking locks without
SMB2_LOCKFLAG_FAIL_IMMEDIATELY and granted them in FIFO order upon unlock.
Polling every 10 ms to 1000 ms adds up to 1 s wakeup latency, allows waiter
starvation, and generates 1-Hz failing RPCs and lock_sem write traffic.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212150610.1422=
288-1-pc@manguebit.org?part=3D10
