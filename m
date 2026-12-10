Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913972;
	b=ACPeOkiSFPTwhZ/MV26tzh2ita83mLC1iOI3I3b91dN1Dtqr0O+mA6ToeeFp6klLvcZM
	 QSfXOnim4gfs8O/pWzPIOCJFCMrxakxE1Yw74jVqSOBokys7JJ3zxcNMzkEyBebIzrKZX
	 10FRtvURcQy6P6qM6zCc74rTqu/OPRduQn+KmqkI5D0NuQz4vlfegePTKnV8GkR2Kc2nn
	 18SlQVwk6tIfj6XP1QvurbC1NvEsWBu+KEi3q8gu41GTSj6tjyg+3WycXGHfivOG2gJZ9
	 SzYK2lBXYaotW6/ACy2obc963IMjKqQzle6ADaefwHPCsnnCkZtqfKi21ibQRHQJKZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913972;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=qFy/VLYXcQ1zIjfdMS9OOGXd+X1TrCNq7Eui6Q8SV8c=;
	b=lMTs6lJCFDnS+Hz/ztR+SjmMrBf8wWIk2+Ez5zFr3XcZ+iOYKfowG33p3zyKY2ovZPvw
	 RO5PLmx9I6238dld66A13zGhgEozAtUGC7JkHzvFlvTOLR1ArXe7AOYAO42g6OfGWa2Qx
	 t4IftbAznJ8Yk01zjL1aEYOF2XdvkW4gPljHY5+Ghhl8vOzdmjB1cGxD88tJm+XlW5gWZ
	 Qr/UxapdwUWzjHqnEhZ6mpQpUuEFgxh1+o6B/SK6OWmWZ4VQ3FvdvGTcYd6M2cJ9Dtduu
	 s9OOW/asU0jARygnUyODf9bAOHvE3h95+CKmg0gj3gJnHvuFdqAW9e1DaQiLvdtZVYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QYsemTOc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 226FE606A327
	for <linux-cifs@vger.kernel.org>; Thu, 10 Dec 2026 14:46:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QYsemTOc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B55E91F0092B;
	Thu, 10 Dec 2026 14:46:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796913971;
	bh=qFy/VLYXcQ1zIjfdMS9OOGXd+X1TrCNq7Eui6Q8SV8c=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=QYsemTOczSqKNiVpq4Qi6I3SDyNRyPZjB+hsj6sc+ggQeo1eHJeFmYUmymVlEBJUs
	 Jlr+NCcrypQq+1Bt3DD1ui+bKsqhNEg/qMkv1ctXwDjnbbQvZDqHryf7kipCC8hR7j
	 iyvaJeinAEXPQJ1iPyoaQHbZLRKGM5gP9Tx6YrJ1eSV9b0v3bZAdHlP/fgoWgw6Lkb
	 uPtYOeh0hGXWhb+CcYHkCa90m06qBrVmNd/ve71LNR1kA/dnlpcWPM5CgO7o5Zww/S
	 8Sjpvkrlk/BqXcHged/LzhAABqQLIBWeOI25ehtKeM1TSaDtoPEV6XFHIAjR+eAujx
	 cNAn7e7RjzsDA==
Message-ID: <sashiko-outbox-261343@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/5] smb: client: send non-cached strict writes directly
 to the server
Reply-To: sashiko-reviews@lists.linux.dev
To: "Paulo Alcantara" <pc@manguebit.org>, linux-cifs@vger.kernel.org
In-Reply-To: <20261210142448.733335-2-pc@manguebit.org>
References: <20261210142448.733335-1-pc@manguebit.org>
 <20261210142448.733335-2-pc@manguebit.org>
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
Date: Thu, 10 Dec 2026 14:46:11 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] smb: cifs_strict_writev() skips generic_write_sync() on async
  -EIOCBQUEUED
- [High] smb: cifs_strict_writev() zaps cache and oplock before async
  write runs
--

commit f8cae8b0ea871a0a3279e84a531be432dfb82d07
Author: Paulo Alcantara <pc@manguebit.org>

smb: client: send non-cached strict writes directly to the server

This commit changes cifs_strict_writev() to call
netfs_unbuffered_write_iter() followed by generic_write_sync() instead of
netfs_file_write_iter() when the inode has no write oplock or lease.

> diff --git a/fs/smb/client/file.c b/fs/smb/client/file.c
> index e7ed1ad58f378..3ca9d976d5a10 100644
> --- a/fs/smb/client/file.c
> +++ b/fs/smb/client/file.c
> @@ -3631,8 +3631,10 @@ cifs_strict_writev(struct kiocb *iocb, struct iov_=
iter *from)
>  	 * affected pages because it may cause a error with mandatory locks on
>  	 * these pages but not on the region from pos to ppos+len-1.
>  	 */
> -	written =3D netfs_file_write_iter(iocb, from);
> +	written =3D netfs_unbuffered_write_iter(iocb, from);
>  	cifs_update_i_blocks_after_write(iocb, written);
> +	if (written > 0)
> +		written =3D generic_write_sync(iocb, written);

[Severity: High]
Can async O_SYNC or O_DSYNC writes skip generic_write_sync() here?

For an async kiocb from io_uring or Linux AIO,
netfs_unbuffered_write_iter_locked() queues netfs_unbuffered_write_async()
on system_dfl_wq and returns -EIOCBQUEUED.  Because written is negative,
generic_write_sync() is skipped.

Neither netfs_unbuffered_write_done() nor the io_uring/AIO ki_complete()
callbacks flush the file on completion.  This is a durability regression
from netfs_file_write_iter(), which ran synchronously and always called
generic_write_sync().

Non-O_DIRECT io_uring writes also incur an extra workqueue hop from io-wq
to system_dfl_wq.

>  	if (CIFS_CACHE_READ(cinode)) {
>  		/*
>  		 * We have read level caching and we have just sent a write

[Severity: High]
Do cifs_zap_mapping() and cifs_reset_oplock() run too early when
netfs_unbuffered_write_iter() returns -EIOCBQUEUED?

For a non-O_DIRECT async write, netfs_unbuffered_write_iter_locked()
creates the request with origin NETFS_UNBUFFERED_WRITE, queues
netfs_unbuffered_write_async(), and drops inode->i_rwsem without
incrementing i_dio_count.

Because i_dio_count stays 0, concurrent reads and page faults do not wait
for the queued write, and netfs_unbuffered_write_done() skips
invalidate_inode_pages2_range() for NETFS_UNBUFFERED_WRITE:

CPU0                    CPU1                  kworker
cifs_strict_writev()
  netfs_unbuffered_write_iter()
    queue_work(...)
    netfs_end_io_direct()
    return -EIOCBQUEUED
  cifs_zap_mapping()
  cifs_reset_oplock()
                        filemap_fault()
                          caches pre-write
                          data from server
                                              netfs_unbuffered_write_async()
                                                sends SMB2 WRITE
                                              netfs_unbuffered_write_done()
                                                skips invalidation
                                                <-- stale data cached

With no post-write invalidation or oplock reset on async completion, later
reads or mmap accesses permanently see stale pre-write data.  A concurrent
open() in that window can also re-acquire a lease, letting later buffered
writes race out of order with the queued unbuffered write.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210142448.7333=
35-1-pc@manguebit.org?part=3D1
