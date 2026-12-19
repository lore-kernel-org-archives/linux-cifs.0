Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797688496;
	b=S6+i0/gCXg5kmfYIXYsoe6Xr/JT5zs00STRoaoPG4dHGqbUb5WolFsIoOrEcOy4X2Fz2
	 Wmv7i8sh/TubtZg82jf0VCoHiiO3e8O4JkUW6pxeeSb5t98Mgn67voWSeDxUdwDT8WaTg
	 jFpwpGG4BRgwrmOQKZ6vgK/ItQUNU/cXn0QOEZ7xZRiITLO0vBLRnkMh8bZVSED6mh0OV
	 QYgvsrI0huwRS6FC+D09wksPvRccuKHM06/FemntUDFwR5z7Ww7oXRmXKLwLPg1EMwTeD
	 dhb7cn/45puXVKPC68AuyyThFkpCs2v8An1crt3J72er9EUIdQmTqTGJj/e+ubUX8Hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797688496;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=nEo2VaEpTo2s2k5QmISPvdHPke8m7d3DBBYTgna7fEU=;
	b=sBDYeU0GXNxcMAjUQSNaP2QMwStQZVlVWRqz0298iGFFwZq9Xo5hqHIirU2tF1iOcnl1
	 kZAXvxFnA5mpehXymlilWyVZU1wJy0MnSoIjOMsQTwFIiHiSPq+LVoykNAMI17k947wXe
	 smaJnMKqHY0apgMQ0Fr2M5bAIoDC8q3C91o1x+492MugZzhqlhLcCGrwVnpQ7NjFrbFOf
	 4YXbjfVmR4d5X3OxJkyF2nhmykuGqx3iCAJu1SbqaAvdyy/OgkfLMnfSh7xhLzUOMa4C4
	 kQKJCoKPVqaWP7qZfyjs9Xf49cY4GPIPJjVRwuIQkcFJTD5DVl9a8cxSewvzUVMMllg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KUrTqE6X;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B088D606A32F
	for <linux-cifs@vger.kernel.org>; Sat, 19 Dec 2026 13:54:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KUrTqE6X
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 66B1E1F000D9;
	Sat, 19 Dec 2026 13:54:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797688496;
	bh=nEo2VaEpTo2s2k5QmISPvdHPke8m7d3DBBYTgna7fEU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KUrTqE6Xds+iV/MS+MHKGQUrJSZQFaw8kD0GGaKnXB6c8dMj9gprKw+nZRPtZ1Kbt
	 giAzJVmhD5piCX9691h1RM45yr8QfpITxJU1FCjm1zzn4VSo5sUIA46H6LqHgR4jFJ
	 fJGs6ODGlf8DLjcB/zwXtn/foDab+qFg9t/okLHKReVDr4RV014zaoCtTFyTv83mA9
	 hW9nfwzft4NfF6LSZvB+VfDO37sfnluzY00lvOP0m62uzYyBC+q/s9cpFbCp0LJF5o
	 Umm5rCmiTUKAlqHt4XPr2b5vLam6TlsmXKnlRn+MFoZb5AEtKkYIqTgEA7kmDFzMgS
	 sS8h8Pq0IXzCA==
Message-ID: <sashiko-outbox-279514@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] smb: client: fix lock_sem recursion in cifs_writev() on
 reopen
Reply-To: sashiko-reviews@lists.linux.dev
To: "Zong Cao" <zong.carry@gmail.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261219134108.3863983-1-zong.carry@gmail.com>
References: <20261219134108.3863983-1-zong.carry@gmail.com>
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
Date: Sat, 19 Dec 2026 13:54:56 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] smb: client: missing Fixes tag for de74025052ef in
  cifs_has_mand_locks()
--

commit 6a2d4a141935b7ae09e5b727743d9f60d22051a6
Author: Zong Cao <zong.carry@gmail.com>

> smb: client: fix lock_sem recursion in cifs_writev() on reopen
>
> In cifs_writev() (called from cifs_strict_writev()), cinode->lock_sem
> is acquired with down_read() across netfs_buffered_write_iter_locked().
> If the source buffer is a MAP_SHARED mapping of an SMB file whose page
> must be faulted in after a reconnect (cfile->invalidHandle =3D=3D true),
> fault_in_iov_iter_readable() enters filemap_fault() (taking
> mapping.invalidate_lock) -> netfs_read_folio() -> cifs_prepare_read()
> -> cifs_reopen_file() -> cifs_has_mand_locks(), which calls plain
> down_read(&cinode->lock_sem).
>
> lockdep reports this as recursive locking, and as a circular dependency
> with mapping.invalidate_lock once a direct write or another mmap fault
> is involved.
>
> Reproduced against an unpatched v7.4-rc5+ (d14d00a5fea1, lockdep) by
> writing to a file from a MAP_SHARED mapping of the same file after
> forcing a reconnect:
>
>   WARNING: possible recursive locking detected
>   7.4.0-rc5-gd14d00a5fea1 #1 Not tainted
>   --------------------------------------------
>   python3/337 is trying to acquire lock:
>   ffff88810077a8a0 (&cifsi->lock_sem){++++}-{4:4}, at: cifs_reopen_file+0=
x1966/0x2d50
>
>   but task is already holding lock:
>   ffff88810077a8a0 (&cifsi->lock_sem){++++}-{4:4}, at: cifs_strict_writev=
+0x6aa/0xf60
>   ...
>   Call Trace:
>    down_read+0x96/0x4b0
>    cifs_reopen_file+0x1966/0x2d50
>    cifs_reopen_file_retry+0x204/0x760
>    cifs_prepare_read+0x867/0xea0
>    ...
>    filemap_fault+0x3e3/0x2640
>    ...
>    fault_in_iov_iter_readable+0x101/0x2c0
>    netfs_perform_write+0x194/0x18c0
>    cifs_strict_writev+0x749/0xf60
>
> It is not a real deadlock: every writer takes lock_sem through
> cifs_down_write(), which loops on down_write_trylock(), so a nested
> reader never waits behind a queued writer.  cifs_relock_file(), which
> runs right after cifs_has_mand_locks() in cifs_reopen_file(), already
> tells lockdep so with down_read_nested().  Still, the first splat
> disables lockdep for the rest of the boot.
>
> Also, since commit 836bb3268db4 ("smb3: fix lock breakage for cached
> writes"), cifs_writev() only looks for lock conflicts when
> CIFS_MOUNT_NOPOSIXBRL is set, yet it still takes lock_sem on every
> mount, unlike cifs_strict_readv().
>
> Use down_read_nested(&cinode->lock_sem, SINGLE_DEPTH_NESTING) in
> cifs_has_mand_locks() to match cifs_relock_file(), and only acquire
> cinode->lock_sem in cifs_writev() when CIFS_MOUNT_NOPOSIXBRL is set.
>
> Tested against the reproducer on v7.4-rc5+ (d14d00a5fea1), on default
> and forcemandatorylock mounts; compile-tested on cifs-next
> (c1a388a3cbab).
>
> An AI assistant was used to help draft this patch and changelog.
>
> Fixes: 836bb3268db4 ("smb3: fix lock breakage for cached writes")
> Cc: stable@vger.kernel.org
> Signed-off-by: Zong Cao <zong.carry@gmail.com>

[Severity: Low]
Commit 836bb3268db4 ("smb3: fix lock breakage for cached writes") only gated
cifs_find_lock_conflict() on CIFS_MOUNT_NOPOSIXBRL in cifs_writev(); it did
not introduce the recursive down_read(&cinode->lock_sem) on reopen.

The cifs_has_mand_locks() call in cifs_reopen_file() was added by commit
de74025052ef ("CIFS: Reset read oplock to NONE if we have mandatory locks
after reopen"), and was missed when commit 560d388950ce ("CIFS: silence
lockdep splat in cifs_relock_file()") switched cifs_relock_file().

Without that tag, stable backport selection stops at 2024 and misses older
branches that still hit the lockdep splat.  Should this also include:

  Fixes: de74025052ef ("CIFS: Reset read oplock to NONE if we have mandator=
y locks after reopen")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219134108.3863=
983-1-zong.carry@gmail.com?part=3D1
