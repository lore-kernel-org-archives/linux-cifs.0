Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797598374;
	b=w4DR0pGBtGY0X6ixrqo4l9UgBNYKzWaF9659dGIqX8ZXYElJtbmf6G+qX4OuvVlc0LhQ
	 JTbcMHxtSHmHjkkIVEG2grtMriKLm71Gl0KZrNTlwVkND4UzqMfredNEuDhspNTg8jhKK
	 POklegpt2itYWLQHMTszI32eKpZzWriIWibkAG33HJ0PInokRvJhce5aC+e4IfPCAAww7
	 kfuEhgjucOFUv3jHxFhQYY3NwJsb3vClDQ9m5aOIPee3k1k5CGag8rJrTbBejOfYB6adH
	 h+iWIgJQN6q69J8g5WfTdLpZLTagOyYd1VmfsOWBYoNTtRoWY5U0pXnMOOM6A/lzoXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797598374;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Ktna9FV8MUFMyjBMi98gZhbFV/XtS5yRhgDV9OQFgNc=;
	b=UEstWJOO9AxZ0wNsnzOEriJ7R+p6Cx2Yu4NekrM+RgHSQ4kBwZPUAK68dTbM2CUplNr8
	 HDmUt8whkYTHRZasxJ336PuJSg8yXnDpbvA8wBDM7Iw2wW4V/DRpvUjWTObiTxBo/D6P0
	 /B/5m48WZFLDkaZuQomrux9OHGCQKRJzZGrWFNAk0kXdJ8zbxI7lJ7QPGxy5uOFbRDKNC
	 4qCnM1B7bUZbMqg3FMjkQGADjMoBRXTyivV1ynKMvH1VL9kRk874DkbEdXQdP2cNQNPpE
	 3K0NQmuBmphXiTnU1yKmxOIGO3JmLxmjJgCclbhyWetNWitJB2Gnh5w3WMIAe09PNUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JCxIGfm2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21F80606A334;
	Fri, 18 Dec 2026 12:52:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JCxIGfm2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D85A81F000D9;
	Fri, 18 Dec 2026 12:52:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797598374;
	bh=Ktna9FV8MUFMyjBMi98gZhbFV/XtS5yRhgDV9OQFgNc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JCxIGfm2ZGhkGzaVQUJSQSta6/si4wc1xppyvp1AmcbC3UFMlOd2g6qrow0sUO5cK
	 /y/QM1D2B5X28svxMkXNVEjhtUl/t0ZZrvNr1OPlbZFAkBsDiKUEwC2f0ET4RgM1kR
	 /kbU0JB+xn+lWQZujcjmNDz1YrOBIfIR0/k9kokR1uwGR0fG5PDpsfBoQkfAUA+EmT
	 dDwrF4P5Tiu/kSzS6UGD81QeVUZ+BZkBQjB3j+fWapZOhj8iwpEFWHwdHo2uOoYdDI
	 APuQ9mWV3aQtHVKQKdie6uYmtCG/SSSfNVDJERBjU4dJMGwqmQ0M0J2cSRvOn6BrLC
	 hFpMBH/EXLZ5w==
Message-ID: <sashiko-outbox-277681@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 6.1.y] smb: smbdirect: don't expose DMA addresses as
 iova of our MRs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sasha Levin" <sashal@kernel.org>
Cc: linux-cifs@vger.kernel.org, linux-rdma@vger.kernel.org
In-Reply-To: <20261218123826.2818009-1-sashal@kernel.org>
References: <2026121620-quickness-truck-1457@gregkh>
 <20261218123826.2818009-1-sashal@kernel.org>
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
Date: Fri, 18 Dec 2026 12:52:53 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] smb: smbd_register_mr() iova randomization corrupts
  ocrdma_build_reg() FBO
--

commit c493d598a490fb39a480d7c0af94af2cb8dd1ccb
Author: Stefan Metzmacher <metze@samba.org>

smb: smbdirect: don't expose DMA addresses as iova of our MRs

This commit replaces the upper bits of smbdirect_mr->mr->iova with random
bits in smbd_register_mr() so SMB Direct does not expose raw DMA addresses
to the remote peer and avoids IOVA wrap-around on irdma.

> diff --git a/fs/smb/client/smbdirect.c b/fs/smb/client/smbdirect.c
> index 894f5ffca909f..60c9cd78b0771 100644
> --- a/fs/smb/client/smbdirect.c
> +++ b/fs/smb/client/smbdirect.c

[ ... ]

> @@ -2416,6 +2419,32 @@ struct smbd_mr *smbd_register_mr(
>  		goto map_mr_error;
>  	}
> =20
> +	/*
> +	 * ib_map_mr_sg() uses the DMA address of the first page as
> +	 * iova, which goes to the peer as offset of the buffer
> +	 * descriptor. Don't expose DMA addresses (without an IOMMU
> +	 * physical addresses) to the peer, the hardware only needs
> +	 * the offset within the first page in the low bits, all
> +	 * other bits are up to us.
> +	 *
> +	 * The low 24 bits (or more for a page size above 16 MiB) are
> +	 * only that page offset, so in traces they show the position
> +	 * within the MR plus that offset (an SMB3 READ/WRITE is at
> +	 * most 16 MiB). The bits above up to bit 55 are random, which
> +	 * makes it harder to reuse an old offset with a token whose
> +	 * key wrapped around.
> +	 *
> +	 * The top byte is always 0, so iova + length stays far below
> +	 * 2^64 even for a length of U32_MAX. irdma rejects the access
> +	 * to an MR ending exactly at 2^64 with IRDMA_AE_AMP_TO_WRAP,
> +	 * which happened with an IOMMU that allocates the first
> +	 * 64-bit IOVA range at the very top.
> +	 */
> +	shift =3D max_t(unsigned int, 24, ilog2(smbdirect_mr->mr->page_size));
> +	random_bits =3D ((u64)get_random_u32() << shift) & GENMASK_ULL(55, 24);
> +	page_offset =3D smbdirect_mr->mr->iova & (smbdirect_mr->mr->page_size -=
 1);
> +	smbdirect_mr->mr->iova =3D random_bits | page_offset;

[Severity: High]
Can overwriting smbdirect_mr->mr->iova break fast memory registration on
ocrdma adapters?

ocrdma_set_page() stores the first page's DMA address in mr->pages[0], and
ocrdma_build_reg() computes the hardware first byte offset by subtracting
it from mr->ibmr.iova rather than masking by the page size:

drivers/infiniband/hw/ocrdma/ocrdma_verbs.c:ocrdma_build_reg() {
    ...
	fbo =3D mr->ibmr.iova - mr->pages[0];

	fast_reg->va_hi =3D upper_32_bits(mr->ibmr.iova);
	fast_reg->va_lo =3D (u32) (mr->ibmr.iova & 0xffffffff);
	fast_reg->fbo_hi =3D upper_32_bits(fbo);
	fast_reg->fbo_lo =3D (u32) fbo & 0xffffffff;
    ...
}

Once mr->iova no longer shares the upper DMA address bits of mr->pages[0],
that subtraction produces a bogus 64-bit fbo on every SMB Direct MR
registration over ocrdma, causing MR registration or peer RDMA accesses to
fail and tear down the connection, or programming an invalid DMA offset.

Fixing ocrdma_build_reg() to compute fbo as
mr->ibmr.iova & (mr->ibmr.page_size - 1), matching ocrdma_mbx_reg_mr(),
would avoid this regression.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218123826.2818=
009-1-sashal@kernel.org?part=3D1
