Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798153301;
	b=bZje8jPGRlvPKjtlwe0C0InOtUFy4LlJubFDJfgndBc5Kwemganky0nJm3VZmZhInfP+
	 Q+Ll3wfTxrXjEdRDENWj22QSxcVbgJc+04hSPIriNUeDZcwJz5bhSEEo/A7BR9uGAthwC
	 ALtxR/x8Swz/5zhxg34PqKT+ZJTvJau/5CMLljujx5j93I3IzJw8e4tKcj2HelY1SSJVa
	 ufQi7YjGXPxvRzXcc8u8z+JARPFzeovelPDMcFNRiDveOi2p5rwFSH3pkNaii0EDsq56j
	 aoUjX3jGFGBUiZnywoL7BJahxgS6NYziawwkkdg3BQfM3MPTNHxg+Vh+a3Kn6qDRfzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798153301;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=eSrlj1vX+mX5OpbaaLwi3mvN0BeQxs7imb9cbhrV81M=;
	b=r6JHWXoK+LAdz61ubzR3iO0+ffJpAq37hLtWDGVZlfVQyGcFg2Gh1XX1YyDvERPpejbj
	 qcuk3UrRkLIFu56nUtRcCV3dnaambhFMt2miPSF6/Jc0bMqrzlauMYNjlY5ljvAIVKpIt
	 ZYf+XuN76bQhmBRgF/exisOZfpJCn8DqGkiR1T3xQ9i3+1isbkQ+5iS1UFI+4TKpLC7C9
	 +lRM+Q5sdPtS8fx+BMjk/wcGMvCC88Mjvk2bshAF7XGLf5ThFB0MrJ+tc3PJAZkMtU5nY
	 cGuFAxFtkcyIz9yazO8H0AEm9wcordTKrVBfoOAfDvYAiPH6H4L/7ZlB/IbFNZkkiBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YNrvKFzs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB648606A31A
	for <linux-cifs@vger.kernel.org>; Thu, 24 Dec 2026 23:01:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YNrvKFzs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4729E1F000D9;
	Thu, 24 Dec 2026 23:01:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798153301;
	bh=eSrlj1vX+mX5OpbaaLwi3mvN0BeQxs7imb9cbhrV81M=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=YNrvKFzs5FP9iHvZKwJR/Dp3Qkml0wZ5sGGWRcfFpJri7O/8h9n/xcVgMou5gN9+n
	 WJxWPRppd6L5aLAsBjrqKEuqx4BfPT/bJ4Hh5zAgQC/Z7H3P8N2ZNMztGhqxJFT+kz
	 zjD+rHPrrevs5LxYEoHWlwrMEmNTm6yyU/1K6h/HNnMDX/nf7BzMENUMnWInTI3/m0
	 xomPb7uwz+a6aOrwpg5waf9pFZ40gtskCDTMWfcZs4O276yIdcssqwlOImj8WfmbpF
	 tBn95EU1sDaY0mut++DcVJX0XozxDzOWXADAZ+nBDhSIsS44zp31XtTKdlH0phs8sy
	 SvF8zu6pAI1yA==
Message-ID: <sashiko-outbox-287740@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] smb: smbdirect: size rw credits for RDMA WRITEs without
 MRs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Stefan Metzmacher" <metze@samba.org>, linux-cifs@vger.kernel.org
In-Reply-To: <20261224223857.3216903-1-metze@samba.org>
References: <20261224223857.3216903-1-metze@samba.org>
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
Date: Thu, 24 Dec 2026 23:01:40 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] smb: smbdirect: non-power-of-two num_pages hangs
  multi-descriptor RDMA I/O
- [High] smb: smbdirect: max_rdma_ctxs inflation causes 38x MR and 3x WR
  amplification
- [Low] smb: smbdirect: accept.c comment and commit log cite unused
  bvec/IOVA path
--

commit 9fd1582df0056e4f0b667709213f580e3927b8b6
Author: Stefan Metzmacher <metze@samba.org>

smb: smbdirect: size rw credits for RDMA WRITEs without MRs

This commit clamps sc->rw_io.credits.max in smbdirect_accept_init_params()
to at least DIV_ROUND_UP(maxpages, SMBDIRECT_SEND_IO_MAX_SGE) so that RDMA
writes without MRs have enough send WRs.

> diff --git a/fs/smb/smbdirect/accept.c b/fs/smb/smbdirect/accept.c
> index d9e2fea73e384..ca640d427cfbb 100644
> --- a/fs/smb/smbdirect/accept.c
> +++ b/fs/smb/smbdirect/accept.c
> @@ -231,6 +231,20 @@ static int smbdirect_accept_init_params(struct smbdi=
rect_socket *sc)
>  		sc->rw_io.credits.max =3D rdma_rw_mr_factor(sc->ib.dev,
>  							  sc->rdma.cm_id->port_num,
>  							  maxpages);
> +		/*
> +		 * rdma_rw_mr_factor() assumes the MR based rdma_rw path,
> +		 * which is always the case for iWarp, but only for RDMA
> +		 * READs: RDMA WRITEs never use MRs. If the IOVA based bvec
> +		 * path isn't available either (e.g. siw, which uses
> +		 * virtual DMA), rdma_rw_ctx_init_bvec() falls back to
> +		 * rdma_rw_init_map_wrs_bvec(), which needs one WR per
> +		 * qp->max_write_sge pages. That gets cap.max_send_sge
> +		 * (SMBDIRECT_SEND_IO_MAX_SGE) from ib_create_qp(), see
> +		 * smbdirect_connection_create_qp().
> +		 */

[Severity: Low]
Is this comment (and the commit message) describing an unmerged bvec
conversion rather than the current code?

smbdirect_connection_rdma_xmit() calls the scatterlist API
rdma_rw_ctx_init(), not rdma_rw_ctx_init_bvec().  rdma_rw_ctx_init() has
no IOVA-based bvec path and calls rdma_rw_init_map_wrs() for all non-MR
transfers with sg_cnt > 1 on every RDMA device, not just virtual-DMA
devices like siw or rxe.

The commit message also quotes a "credits:6 > max:2" failure on siw, but
no such check or log message exists in fs/smb/.

> +		sc->rw_io.credits.max =3D max(sc->rw_io.credits.max,
> +					    DIV_ROUND_UP(maxpages,
> +							 SMBDIRECT_SEND_IO_MAX_SGE));

[Severity: High]
Does raising sc->rw_io.credits.max here cause 38x Fast-Reg MR pool
over-allocation and 3x send WR inflation because credits.max is passed
directly as qp_cap.max_rdma_ctxs in smbdirect_connection_create_qp()?

At the default 8 MiB max_read_write_size (2048 pages), credits.max jumps
from 9 to 343.  On all iWARP devices and on mlx5 (where
rdma_rw_can_use_mr() is true via max_sgl_rd), rdma_rw_init_mrs() then
preallocates 343 Fast-Reg MRs per connection even though RDMA writes never
use MRs.

On erdma (max_mr =3D max_qp << 1), maximum concurrent connections per
1024-QP queue block collapse from ~227 to 5 before ib_mr_pool_init() fails
with -ENOMEM.  Because smbdirect_listen_connect_request() runs
smbdirect_accept_connect_request() synchronously under the listener's
id_priv->handler_mutex, unauthenticated connect requests also trigger 343
synchronous firmware MR allocations per connection, stalling accepts and
exhausting HCA MR limits.

In addition, smbdirect_rdma_rw_send_wrs() and rdma_rw_init_qp() multiply
max_rdma_ctxs by 3 (reg + inv + rw), inflating rdma_send_wr from 27 to
1029 even though non-MR writes only need 1 WR per 6 SGEs.

Keeping max_rdma_ctxs sized by rdma_rw_mr_factor() while sizing the send
queue for max(3 * mr_ctxs, DIV_ROUND_UP(maxpages,
SMBDIRECT_SEND_IO_MAX_SGE)) would avoid both the 38x MR waste and the 3x
WR amplification.

>  		sc->rw_io.credits.num_pages =3D DIV_ROUND_UP(maxpages, sc->rw_io.credi=
ts.max);
>  		/* add one extra in order to handle unaligned pages */
>  		sc->rw_io.credits.max +=3D 1;

[Severity: High]
Can setting sc->rw_io.credits.num_pages to 6 with only +1 slack in
credits.max deadlock valid aligned multi-descriptor RDMA transfers?

At the default 8 MiB max_read_write_size, num_pages becomes 6 and
credits.max becomes 343 on all RDMA devices.  Because 6 does not divide
powers of two, smbdirect_connection_rdma_xmit() rounds up each descriptor
independently: 4 x 2 MiB (or 8 x 1 MiB) descriptors need
4 * DIV_ROUND_UP(512, 6) =3D 344 credits, exceeding credits.max (343).

smbdirect_connection_wait_for_rw_credits() calls
smbdirect_socket_wait_for_credits(), which does not check needed against
credits.max and waits in wait_event_interruptible() until credits.count >=3D
needed or disconnect.  Since credits.count can never reach 344, the
ksmbd_io_wq worker hangs until teardown while holding an open ksmbd_file
and the payload buffer.

For RDMA writes chaining those descriptors via per-descriptor
rdma_rw_ctx_init() -> rdma_rw_init_map_wrs(), the chain also posts 344
WRs in one ib_post_send(), exceeding the 343 max_rdma_ctxs QP budget.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224223857.3216=
903-1-metze@samba.org?part=3D1
