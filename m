Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797179629;
	b=a9jHggpO8jUd9oHv8EU77vEhm5rgFaCiMZ6+DlnYp/iDxogRADgEUmjsbTdQFwxO3IaL
	 B/ab5QtcOUWGjvSGIOQ8CRGe6H4hPl1LQURzzqqXBAekiYho0/LJaAK9lOiR4eKtv6xUg
	 8gHZEpXVBONxRtz/od1JKefBkmNvzbfbhLUTDbPIQMMDH1DCUhMa/zLjg+RojAkK5MbcF
	 AgA3dAu+Dqq1vaEF6DBVZuIdVvakjUmQ2wjeby6RzL/8EZYZlEuCoEMtnhllOL6ZGYlDK
	 wN+hWfyQc0Qsnchm6LpOQsLqYy1vE0Hug560ij11yQ8hY28YQye7bwp8/9Mphqz+RNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797179629;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=G2oO1mcnQL4lSBWebZatt4dgzXicA+K4zbbIBCAH9TY=;
	b=sJfdhvKIzGFEu0BCyRgwR5RGRxY5xg4sjQ28gAKybjn9M4owhLoV/3nQHhub75QDsjrc
	 0WhnugCE/ZGllDkJDRWryh5wIYkXAIjdEc21q+2HxVRGOuyQVvL7BnE+4pExoU+XJBGoL
	 BEw6YrHyDG3G9NUf4/5xvw7Q8xaKxUoFPpjF+L8m55qEW0/FwXWoZ3qVsjc9MaJzVonmh
	 uUoFVSx0WjR9C/QdwiB72/U/2s/pY0qUuAGu98uCnRNFfja4i7wzA/26dRvzAI4YJoaxS
	 zz2Vljzpq7lX1gJIMQ089BY1a+oEz2E2fVgFwQAk7NYOUKWGM151r4FlICEXqFHKbtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="BYK7/F9e";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B913606A327
	for <linux-cifs@vger.kernel.org>; Sun, 13 Dec 2026 16:33:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BYK7/F9e
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EF38A1F00936;
	Sun, 13 Dec 2026 16:33:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797179629;
	bh=G2oO1mcnQL4lSBWebZatt4dgzXicA+K4zbbIBCAH9TY=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=BYK7/F9ej/ZG5LcK9oM9cYgITlfhGU8GJ0XNckmfwMsRZLzeiMS+6cbslQrz+BGuK
	 kOdx4JmRO3t/J5/qO232LKAoK1fZE2dgCd9+soQe4lPOOaiOg2+zFvIbkrWO4e9Wyy
	 fzqs0iwcY2srANf+8jw3oL7u42dbIR+dmY5xkrzoXEU0kETjKWKvnZasGZ+wBjd4QK
	 UvzSW77jIIF7QRI0u/2uQ0EOCBecXmVSQOrRCCjfukMbq89zz+Hjx3uYKZbh9Gz8nJ
	 b00CN4IHTMvf2aqYZlARPSzjETjvnkWuL6+sqUuYZuJx6Xv6Y9Cb7L7KLoGSoZWqGa
	 xDRu24pkGXjOA==
Message-ID: <sashiko-outbox-266966@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 06/12] smb: client: copy signed unbuffered writes
 before sending them
Reply-To: sashiko-reviews@lists.linux.dev
To: "Paulo Alcantara" <pc@manguebit.org>, linux-cifs@vger.kernel.org
In-Reply-To: <20261213161520.1603884-7-pc@manguebit.org>
References: <20261213161520.1603884-1-pc@manguebit.org>
 <20261213161520.1603884-7-pc@manguebit.org>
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
Date: Sun, 13 Dec 2026 16:33:40 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] smb: GFP_NOFS folioq bounce alloc stalls in costly-order
  compaction
- [Low] smb: Fixes tag cites netfslib cutover instead of be4eb68846dc
--

commit 42128bf5f65609ce094e278864ad90ca19a09ece
Author: Paulo Alcantara <pc@manguebit.org>

> smb: client: copy signed unbuffered writes before sending them
>
> An unbuffered write sends the caller's pages as they are.  When the
> request is signed, the payload is read once to compute the signature
> and again to send or compress it, so if the caller changes the buffer
> meanwhile, the data no longer matches the signature and the server
> rejects the write.  Writes through the pagecache aren't affected, as
> the folios are kept stable while they're written back.
>
> Copy the payload of each signed unbuffered write subrequest into a
> folio queue of its own, as done for encrypted requests, once credits
> have sized it, and free the copy as soon as the request has been sent.
> Allocate it with GFP_NOFS, as the subrequest holds credits that
> writeback may be waiting for.  Encrypted requests, which are copied
> anyway, RDMA transfers, which don't carry the data in the signed
> request, O_DIRECT and swap writes are left as they are.
>
> netfslib still pins the caller's pages for such a write, and allocates
> the array describing them, as it can't tell that the filesystem is going
> to copy them.
>
> Fixes: 3ee1a1fc3981 ("cifs: Cut over to using netfslib")
> Cc: stable@vger.kernel.org
> Signed-off-by: Paulo Alcantara <pc@manguebit.org>

[Severity: Low]
Should the Fixes tag point to be4eb68846dc ("CIFS: Add direct I/O functions
to file_operations") instead of 3ee1a1fc3981 ("cifs: Cut over to using
netfslib")?

Before the netfslib cutover, cifs_direct_writev() already pinned and sent
caller pages directly for cache=3Dnone writes.  That earlier commit switched
cifs_file_direct_ops away from copying into private pages, so pre-netfslib
stable trees are also affected.

[ ... ]

> diff --git a/fs/smb/client/file.c b/fs/smb/client/file.c
> index 2cc54cc155562..90e700c24dbb4 100644
> --- a/fs/smb/client/file.c
> +++ b/fs/smb/client/file.c

[ ... ]

> +int cifs_copy_write_data(struct cifs_io_subrequest *wdata,
> +			 struct smb_rqst *rqst)
> +{
> +	struct netfs_io_request *wreq =3D wdata->rreq;
> +	size_t len =3D iov_iter_count(&rqst->rq_iter);
> +	size_t size =3D 0;
> +	int rc;
> +
> +	if (wreq->origin !=3D NETFS_UNBUFFERED_WRITE ||
> +	    IS_SWAPFILE(wreq->inode) || !len)
> +		return 0;
> +	rc =3D netfs_alloc_folioq_buffer(NULL, &rqst->rq_buffer, &size, len,
> +				       GFP_NOFS);
> +	if (rc < 0)
> +		return rc;

[Severity: High]
Can calling netfs_alloc_folioq_buffer() with plain GFP_NOFS stall signed
unbuffered writes in repeated costly-order compaction and reclaim?

On each iteration, netfs_alloc_folioq_buffer() requests a folio up to
MAX_PAGECACHE_ORDER with the caller's gfp flags and never lowers the order
after falling back to order 0:

fs/netfs/misc.c:netfs_alloc_folioq_buffer() {
    ...
		if (size - *_cur_size > PAGE_SIZE)
			order =3D umin(ilog2(size - *_cur_size) - PAGE_SHIFT,
				     MAX_PAGECACHE_ORDER);

		folio =3D folio_alloc(gfp, order);
		if (!folio && order > 0)
			folio =3D folio_alloc(gfp, 0);
    ...
}

Without __GFP_NORETRY, costly-order allocations enter synchronous direct
compaction and reclaim (and emit warn_alloc() warnings) on a fragmented
host.  One 4 MiB subrequest can repeat that slowpath hundreds of times while
holding SMB credits from cifs_prepare_write(), stalling concurrent writebac=
k.

Should netfs_alloc_folioq_buffer() add __GFP_NORETRY | __GFP_NOWARN for
order > 0 allocations and cap the order after a high-order fallback, as
__filemap_get_folio() does?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213161520.1603=
884-1-pc@manguebit.org?part=3D6
