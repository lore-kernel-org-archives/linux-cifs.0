Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796937293;
	b=gjcJj/WZWojv/V+hfkrs+kxuWzhn03Dgh5usTonj5BZT4RJmQzp54Y5arLyGC3V5HAzv
	 GBJgajvp9FPmtC3N/74xc5UiV/gwfIzumizMn7ffVdC0QVT1g64ld9cbNToR74a5w4Tgt
	 6kX/4uq/iD6Vs3+s8VSQBs3pbx5gKgf1ZHaD9FV3/W0KKWOpf2g4mWdI+NBmErU1p8GQ9
	 1Um5XCpijWsLTIT0+yDYNIx34D430FUNjXRWEG4xU1nbV2obiSlK8dzjf2KlbX00fn4SJ
	 slLUWC+eI2pt7xVGRuhRn+CETTO85dshOT5GGaE7XPJQxGa86juPcAAWjufE69HO72w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796937293;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=1YEQej70or/L7POCI3dYbM0DS4Y5mqRokzsWQWCORng=;
	b=KuuPAYdNO34+GiebPeul1eO4/ZMtidgrtAiq8Rc6m+ydgK4o50C38MQsJ0TUwXr+f79D
	 95s4ai7N+IseWbN56hLtMKJqgAlkh2dwZTJpxRj5+geMmCaGK3Sb3Lgdm15AkK3Xqalcd
	 bwP4fv5x2OvQT+ImjSXVGDwDObgomHz8ClOu/KyrpgiNpZGp64g2eo7c8zRxxURSIHEmf
	 r4j+u9GL3bekHHuf3Bo4MWafZsduoJ9Eco1ThzKx2DxcA25pUBZ80fFasEpfmaMAyMi3y
	 QTaKO2zyOB+ACZiQNdpudlmyK+WU9Ekdx7hjWPPh+mECedCtXJ3NezkRQzHPtFH0LJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=miZJBdbN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AB15606A32D
	for <linux-cifs@vger.kernel.org>; Thu, 10 Dec 2026 21:14:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=miZJBdbN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 069F01F0092B;
	Thu, 10 Dec 2026 21:14:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796937293;
	bh=1YEQej70or/L7POCI3dYbM0DS4Y5mqRokzsWQWCORng=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=miZJBdbN4iFgrp9Vxg9cIJFmM4Bsqlirj2lrIEVroZuNrD8nV9ep6H1YEjfgDW/1c
	 FiCl9UfmqncenIJUT8fzpnE6pVc313r+Dr0rN93dluo2XN3CVTFjshMqUjuRT5JfmN
	 /SBetwDYngIJVoKxs0D+rr7mw062hiScyoCF2WOydtjHTbrp35QN5KWfFEyYWNVU93
	 P23lIP7LIp28eUwEk98Z4MlXSykm0Z/Jmynib/MyGttQ5oGnyUYIp2G+EESfSWfM8p
	 BB2r38PrNuwwZmt+lmxDs1QfOGxJssnvrYoDKTvdLSZ1hXYE2OomPxrQYCOGpwe2B0
	 fpCwZieG03DXw==
Message-ID: <sashiko-outbox-262078@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/5] smb: client: send non-cached strict writes
 directly to the server
Reply-To: sashiko-reviews@lists.linux.dev
To: "Paulo Alcantara" <pc@manguebit.org>, linux-cifs@vger.kernel.org
In-Reply-To: <20261210205204.811155-2-pc@manguebit.org>
References: <20261210205204.811155-1-pc@manguebit.org>
 <20261210205204.811155-2-pc@manguebit.org>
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
Date: Thu, 10 Dec 2026 21:14:52 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] smb: client: concurrent O_APPEND race in cifs_strict_writev()
- [High] smb: client: cifs_strict_writev() desyncs iov_iter on partial
  writes
- [Medium] smb: client: cifs_strict_writev() pins writable user pages
  across signing
- [Medium] smb: client: cifs_strict_writev() unconditionally serializes
  async writes
--

commit 108ed2b526389029223631d8dc3994a2d8c73b5c
Author: Paulo Alcantara <pc@manguebit.org>

smb: client: send non-cached strict writes directly to the server

This commit changes cifs_strict_writev() to send non-cached writes through
netfs_unbuffered_write_iter() on a synchronous clone of the kiocb, followed
by generic_write_sync().

> diff --git a/fs/smb/client/file.c b/fs/smb/client/file.c
> index e7ed1ad58f378..3ccf7716eec42 100644
> --- a/fs/smb/client/file.c
> +++ b/fs/smb/client/file.c

[ ... ]

> @@ -3631,8 +3632,12 @@ cifs_strict_writev(struct kiocb *iocb, struct iov_=
iter *from)
>  	 * affected pages because it may cause a error with mandatory locks on
>  	 * these pages but not on the region from pos to ppos+len-1.
>  	 */
> -	written =3D netfs_file_write_iter(iocb, from);
> +	kiocb_clone(&sync_iocb, iocb, iocb->ki_filp);
> +	written =3D netfs_unbuffered_write_iter(&sync_iocb, from);
> +	iocb->ki_pos =3D sync_iocb.ki_pos;
>  	cifs_update_i_blocks_after_write(iocb, written);
> +	if (written > 0)
> +		written =3D generic_write_sync(iocb, written);
>  	if (CIFS_CACHE_READ(cinode)) {

[Severity: High]
Can concurrent O_APPEND writers now race and overwrite each other's data?

Previously, netfs_file_write_iter() serialized writers through
netfs_start_io_write(), which took an exclusive write lock on
inode->i_rwsem.  netfs_unbuffered_write_iter() calls netfs_start_io_direct()
instead, which holds only a shared read lock on inode->i_rwsem.

When two writers append to the same file on separate file descriptions
without a write lease, both enter generic_write_checks() concurrently and
compute the same i_size offset.  smb2_async_writev() sends that offset in
req->Offset, so both writes land at the same position and overwrite data.

[Severity: High]
Will a partial synchronous write leave the caller's iov_iter out of sync
with ki_pos on io_uring retries?

Opening a file without O_DIRECT and then setting O_DIRECT | O_NONBLOCK via
fcntl(F_SETFL) keeps cifs_file_strict_ops while letting io_write() call
cifs_strict_writev() inline.  Cloning iocb into sync_iocb clears
ki_complete, so netfs_unbuffered_write_iter_locked() runs synchronously.

In netfs_unbuffered_write_iter_locked(), an ITER_BVEC from
IORING_OP_WRITE_FIXED is copied by value and never advanced.  If a
multi-subrequest write stops early after T bytes (for example due to a
pending signal), io_write() retries via io-wq at orig_pos + T.

Because io_init_rw_fixed() skips re-importing when io->bytes_done is
non-zero, the retry writes from buffer offset 0 at orig_pos + T.  This
corrupts the file, writes up to T bytes past the requested end, and returns
a result larger than the requested length.

For IORING_OP_WRITE, netfs_extract_user_iter() advances the iterator by the
full length upfront without reverting on a partial write, leaving zero
bytes on retry and causing a silent short write.

[Severity: Medium]
Does routing non-O_DIRECT writes through netfs_unbuffered_write_iter()
bypass mapping_set_stable_writes() on signed mounts?

cifs_set_ops() sets mapping_set_stable_writes() when signing or compression
is enabled, which previously protected normal writes because they copied
into page-cache folios.  netfs_unbuffered_write_iter_locked() instead pins
the live writable userspace pages via netfs_extract_user_iter().

If another thread modifies the userspace buffer between smb2_sign_rqst()
and __smb_send_rqst() (or smb_compress()), the payload diverges from the
computed signature and the server rejects the write with
STATUS_ACCESS_DENIED, causing spurious -EACCES errors or short writes.

[Severity: Medium]
Should kiocb_clone() be avoided when neither sync nor cache invalidation
is needed?

kiocb_clone() clears ki_complete, so netfs_unbuffered_write_iter() blocks
for the full SMB round-trip even when neither generic_write_sync() nor
CIFS_CACHE_READ(cinode) applies.  That collapses libaio queue depth to 1
and holds the per-inode io-wq slot instead of returning -EIOCBQUEUED.

Cloning to sync_iocb only when iocb_is_dsync(iocb) ||
(iocb->ki_flags & IOCB_DONTCACHE) || CIFS_CACHE_READ(cinode) would preserve
the ordering without serializing steady-state async writes.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210205204.8111=
55-1-pc@manguebit.org?part=3D1
