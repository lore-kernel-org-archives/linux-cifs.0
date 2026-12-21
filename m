Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868351;
	b=w26OxboLi6aut/QRFzr6B+bFBLBRfP7HauUrGX+hE1pdDBxkZ/d7Dh35oBmShzISdUBJ
	 GC4Vf61o3wYOj6jJ5BMoXf3ZeBIUBhXu2DvBtdoDljqAKaDCl1ook+XZJbr5C+ibgvntG
	 R4It0MUlIED/yd0o/O7lgcDk9PalyFHIlhsRdzru1F5EwFzZA6vCTKV/gqYg46cDQ4M/Y
	 8Nlx1B/t/qTHddgQltTnhqgJBPdmWz1G2ETbnbCpIIygi2G9h/Hzq9hXTmOI0WVDRlSk/
	 fM0WErf9JFcDS/W+nLheCw3wbYI01/vtVw04rMVbX9qgf1B84Y7M/YwKNjsqZPR883g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868351;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=mSElBFuRvJimhM+3steqDZQ5CKMcdrptkkK8EPd7b5M=;
	b=snSCOICFjeRwV1zHQIu4XwgdH/EVf/RioSbF2RilVYvmGj7Gv6p8rmiYBfGLbcl/hhjL
	 RF89sI5GCsLxYWf6rr+xj9deawr3XN18Fp6KwUEKsLywP4tGSzP2EU7kJjUv29zbrxgan
	 2vUGVaf/kJpcuLFe6tZixhfMJRbHa8gIz1uJgyCto7n5LBNeKXB3yv/9HpLkKpHT/KMGM
	 dJYFuh8uys4sybS+WgZPPgGaE+GiRYjlVtce5zcx39wT03T1JTwjltsrfNzc0xi084oiO
	 HEPUvg1p1Hbbl3yo2qdxTpsKK0D+1Pl2zmIvpUOEdanHMPFcIBChHOcGpdqC0pkVjuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D2Uta2GL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFAB2606A334
	for <linux-cifs@vger.kernel.org>; Mon, 21 Dec 2026 15:52:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D2Uta2GL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 72CA91F000D9;
	Mon, 21 Dec 2026 15:52:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797868350;
	bh=mSElBFuRvJimhM+3steqDZQ5CKMcdrptkkK8EPd7b5M=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=D2Uta2GLpq1QBOyGw9XsumnYnZUXTWT0YglK4sLN7yjD3X8lBbwihvW20W9dtaspL
	 tIF9q+1P8l8wHT/7DbeFq0DdeFQP7oI5N/JXlgjbFVGmpifwbmgOWEKf3gFaBpQc9g
	 66DYOxZAUSYGWgMcyZlSnEoWakhzfbOr/pmFbgGgqwvKcXTjJ6PaoeiNelRDIag0aW
	 98XweuPxvDrMPDOt1pRHol58ejoVDza2TvQMKVth4aKUPGOI5FEaU5+nxYHRvJAVig
	 wlKjl/xlOSmCgzegl1l6x/hnX0lk8BAA57o1FI7wtJx3eVAOq5It2vfTRCeYdyoHuV
	 EXWaH6DuZnvSQ==
Message-ID: <sashiko-outbox-281898@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] netfs: Retry a buffered write if the source page was
 unmapped
Reply-To: sashiko-reviews@lists.linux.dev
To: "Taras Yanchuk" <fotofiles@gmail.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261221153947.57381-1-fotofiles@gmail.com>
References: <20261221153947.57381-1-fotofiles@gmail.com>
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
Date: Mon, 21 Dec 2026 15:52:30 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] netfs: missing max_chunk backoff on copy_failed retry in
  netfs_perform_write()
--

commit a6f7b191e742b8c9c6751ca4188f57bb74b1e31f
Author: Taras Yanchuk <fotofiles@gmail.com>

netfs: Retry a buffered write if the source page was unmapped

This commit moves the copy_failed label in netfs_perform_write() into the
main write loop so that a zero-byte copy unlocks and drops the folio and
retries instead of returning -EFAULT.

> diff --git a/fs/netfs/buffered_write.c b/fs/netfs/buffered_write.c
> index 42ca521fcad32..f3a6bab44aefd 100644
> --- a/fs/netfs/buffered_write.c
> +++ b/fs/netfs/buffered_write.c
> @@ -358,6 +358,14 @@ ssize_t netfs_perform_write(struct kiocb *iocb, stru=
ct iov_iter *iter,
>  		written +=3D copied;
> =20
>  		folio_mark_dirty(folio);
> +
> +		/* If nothing could be copied, the source page got unmapped
> +		 * after we faulted it in (e.g. by reclaim, migration or NUMA
> +		 * balancing).  Drop the folio and go round again: the fault-in
> +		 * at the top of the loop returns -EFAULT if the address is
> +		 * really bad.
> +		 */
> +	copy_failed:
>  		folio_unlock(folio);
>  	retry:
>  		folio_put(folio);

[Severity: Medium]
Can retrying here without shrinking max_chunk livelock under memory pressur=
e?

On filesystems with large folios (cifs, afs), max_chunk starts at
mapping_max_folio_size(mapping).  Under a tight memcg limit or heavy
reclaim, faulting in the full chunk or allocating the large target folio
can evict the first source page before copy_folio_from_iter_atomic() runs.

Each retry then repeats the same large fault-in and allocation without
making progress, starving exclusive inode->i_rwsem waiters such as
truncate while netfs_start_io_write() holds inode->i_rwsem shared.

Halving max_chunk down to PAGE_SIZE on copy_failed, as
generic_perform_write() and iomap_write_iter() do with chunk, would
preserve the power-of-two alignment for offset and allow forward progress.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221153947.5738=
1-1-fotofiles@gmail.com?part=3D1
