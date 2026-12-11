Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797008658;
	b=3NTVP3Yb5g2DnHpNRhVCvY58YXztHDNotGn54rovIjRsFpdASOapn0B8z4MQKmlO4elm
	 Dkq/Xgk9yIIlEc8zW/m/bLHxp1JXz/QH5k+tJZSlCrTCnSUSgxGieIIfV5E/jfqGevcS+
	 PewOVWQYm74uBKGsH/jaJlazvXo3TyqdyjF47qc/9P/WPcoJpIE0VpbzbwWcoVoxABWTK
	 eUmYXiwjfvdBjbfhD0G4tQdS5xxv6V1DAZOPACKxSioFAm7MF89aKmMCiLxWAvrkdkvB5
	 WsBFW3Er5tQfy+cyXXNpsywlpqVrKb1rMS8TUEmHPQBuq5kGTc6PYzMlQu0pDQKc8Gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797008658;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=rMXmVFPdE5muOMNrBkoNxrlz87xqdR51boybNFZ0hbQ=;
	b=qdg7H1vFqjNdEcgp5qndAfCkG1xFHOdu1luGy82zFJNpaVZmn+AacJ8GOLAb5bDxFcaj
	 svAcKICNe7BxFbzGSwP2I8om3IDHhFFgohrgwxKRLEagXrhipv0gxFBqfhis8vE8SUyYj
	 V6QrNe+nCUskybP3LbiCOdWLSeDOuEZ7gPstEvsCw4l/7joZPb98DcsEfRdeyO4NSACrj
	 ojNh1I2Q2up7AHb9qEodUntAzzN9k+Z1Dh7QprqrTw42NHoA5FgJ1/wiF+7jPME0D7oeF
	 Cvlry8HoD/OUWSCTG7hNVyevSOrb/B15o62POTZqWkn2y+fUEb02FVqknpeTP/ISUww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c7CAYJX1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4068C606C4C8
	for <linux-cifs@vger.kernel.org>; Fri, 11 Dec 2026 17:04:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c7CAYJX1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B38D11F0156A;
	Fri, 11 Dec 2026 17:04:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797008657;
	bh=rMXmVFPdE5muOMNrBkoNxrlz87xqdR51boybNFZ0hbQ=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=c7CAYJX1NLzYzzLFkEbOIrBQnnU22BxVX9qwGF9xcZ+zH53PhGA/2tR8j7vOqYEZv
	 Jr9jprOe9MDAfzpLHPbHHMeLt+tHofHgNfrf5FMAnuW/YwdDa8/+JtKSarW5T4Te0k
	 1UlN8xz1tsMpdy+Hk36rdpiK1J2xFB+yAbyFdd0kVRzbzk3zbZsof3eOjosrg4Smlq
	 I7jSeaUqLkEBVfEcxRHufFOPppqqlZ2fYib5RZV3fS480hH0CKjngIHeJz1w2U0KEd
	 u7CAOD4fm0VfoIxl4y38Se8FVPggETzvadZyiDc5og4DDR5kvuqMH5jiXzQU8u43Sf
	 TvHzA+Um2G74Q==
Message-ID: <sashiko-outbox-264052@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 08/10] smb: client: add byte-range locks to the list
 before sending them
Reply-To: sashiko-reviews@lists.linux.dev
To: "Paulo Alcantara" <pc@manguebit.org>, linux-cifs@vger.kernel.org
In-Reply-To: <20261211162743.1077989-9-pc@manguebit.org>
References: <20261211162743.1077989-1-pc@manguebit.org>
 <20261211162743.1077989-9-pc@manguebit.org>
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
Date: Fri, 11 Dec 2026 17:04:17 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] smb: cifs_find_fid_lock_conflict() skips partially
  overlapping pending locks
- [Medium] smb: client: cifs_lock_settle() wakes other-owner waiters on
  lock grant
--

commit 47e74a8b0919e2789da5675baf6f755a85a95bb7
Author: Paulo Alcantara <pc@manguebit.org>

smb: client: add byte-range locks to the list before sending them

This commit inserts mandatory byte-range locks into cfile->llist->locks
marked as pending before sending them to the server, removing them on error
and waking waiters once the server responds.

> diff --git a/fs/smb/client/file.c b/fs/smb/client/file.c
> index dd787bc82b480..edaaa762b6e6e 100644
> --- a/fs/smb/client/file.c
> +++ b/fs/smb/client/file.c

[ ... ]

> @@ -2194,6 +2195,12 @@ cifs_find_fid_lock_conflict(struct cifs_fid_locks =
*fdlocks, __u64 offset,
>  		if (offset + length <=3D li->offset ||
>  		    offset >=3D li->offset + li->length)
>  			continue;
> +		if (li->pending && rw_check !=3D CIFS_LOCK_OP)
> +			continue;
> +		if (li->pending &&
> +		    (li->offset !=3D offset || li->length !=3D length ||
> +		     !server->ops->compare_fids(cfile, cur_cfile)))
> +			continue;

[Severity: Medium]
Can skipping pending locks when li->offset !=3D offset or li->length !=3D l=
ength
still allow partially overlapping shared and exclusive locks on the same
handle to stack on the server?

Under SMB2 semantics, a shared lock on the same handle stacks on an
exclusive lock across any overlapping range, not only an identical one.
When two lock owners share a cifsFileInfo (such as via handle reuse in
cifs_open() or across fork()) without brlock caching:

CPU0 (Owner A)                    CPU1 (Owner B)
cifs_setlk(F_WRLCK, 0..100)
  cifs_lock_add_if() -> pending
  mand_lock() [in flight]
                                  cifs_setlk(F_SETLKW, F_RDLCK, 0..50)
                                    cifs_find_fid_lock_conflict()
                                      length differs -> skips pending lock
                                    mand_lock() <-- stacks on server
  cifs_lock_settle()
  locks_lock_file_wait() -> ok
                                    cifs_lock_settle()
                                    locks_lock_file_wait() -> sleeps

While Owner B sleeps in locks_lock_file_wait(), the stacked shared lock on
0..50 remains active on the server and in cfile->llist->locks, causing
Owner A's writes to its exclusively locked range to fail with -EACCES.

For F_GETLK, cifs_lock_test() similarly skips the partially overlapping
pending exclusive lock, so cifs_getlk() probes the server with a shared
lock that stacks and falsely reports F_UNLCK.

Dropping the li->offset !=3D offset || li->length !=3D length check (since
non-overlapping ranges are already filtered above) would make a pending
lock conflict with any overlapping non-shared-pair lock on the same handle.

[ ... ]

> @@ -2280,13 +2288,20 @@ cifs_lock_test(struct cifsFileInfo *cfile, __u64 =
offset, __u64 length,
>  	return rc;
>  }
> =20
> -static void
> -cifs_lock_add(struct cifsFileInfo *cfile, struct cifsLockInfo *lock)
> +static void cifs_lock_settle(struct cifsFileInfo *cfile,
> +			     struct cifsLockInfo *lock, int rc)
>  {
>  	struct cifsInodeInfo *cinode =3D CIFS_I(d_inode(cfile->dentry));
> +
>  	cifs_down_write(&cinode->lock_sem);
> -	list_add_tail(&lock->llist, &cfile->llist->locks);
> +	if (rc)
> +		list_del(&lock->llist);
> +	else
> +		lock->pending =3D false;
> +	cifs_del_lock_waiters(lock);
>  	up_write(&cinode->lock_sem);
> +	if (rc)
> +		kfree(lock);
>  }

[Severity: Medium]
Should cifs_lock_settle() avoid waking waiters belonging to other owners
when rc =3D=3D 0?

In cifs_find_fid_lock_conflict() for CIFS_LOCK_OP, clearing li->pending can
only resolve a conflict when li->owner =3D=3D owner (a same-owner shared or=
 OFD
lock).  Every waiter with a different owner is guaranteed to still conflict
with lock after the server grants it.

On a contended file without brlock caching, every lock grant wakes all
blocked waiters into cifs_lock_add_if().  Each waiter then contends on
cifs_down_write(&cinode->lock_sem), which polls with msleep(10), stalling
the new holder's I/O and unlock before re-sleeping on lock->blist.

When rc =3D=3D 0, waking only waiters with li->owner =3D=3D lock->owner avo=
ids the
spurious wakeup wave while leaving other-owner waiters to be woken when the
lock is unlocked or removed.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211162743.1077=
989-1-pc@manguebit.org?part=3D8
