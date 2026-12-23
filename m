Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798013958;
	b=gMY1CeUnhblPJj0KvxJCBcUtXWZhYm2ZZ9TMzL/srD/GBsQ8xsfA1jcQW8UWPPRH6Uth
	 U7D6vNpVkX2LP7UY/Eyxd2+GqMVGP9rHbQg/t9PPhmPxwUhHHDv8TMt0hX3cTf5UmYzXf
	 ils2JJhZrAN8EmQE+mFOAc8EAa6t54UKjU5Nnc+lCqvcAblr3Jewni+shTNm6v2SMVZbW
	 Ns8DYz35HGN3vEahmQKJTQcfv+/gGcAzINZteqVoctgVlynKU3WP/npkCySUXYbQpuEJ9
	 agHX7Jn88eEeVp2rTL9br/5k/Kn1xAl214tNbcxaHVdDFy1oK+bXRjZyZ6c/pcXVvKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798013958;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=GzwgqPEqrpJDxqGr3S0YUriAYrVDbW3UoVWKYIl72oo=;
	b=XeoZNMqqoaAtJuuKBPj5u+s+qEqgPfXAUtDXDMle8IkbT/Xi8yUEdvtWIbH8grX5+6Rd
	 OY3J0xoLEnqmux/RHFAAX3K+MO4KLeVmJ1qvHAs4/M6HJh874v7sjgaujEmtB4cDSUZIv
	 meoLPLv+h0/MgEDElSU1l0PDL7e2rNJCWvEKkRiKjbuG9nNShfFGQvDBCypLzmIAHHX6C
	 p8c78OLgktNIsWfn2ouNLsDsIneY/jaTPO5tUSHJZX8SI07ZUfsnmLWIrsofkGKFGFKA4
	 astaF7d6DLSkFjpSaRY72ZSyU4r4p3WmHyNgpXVTqz59QsIOU+79DRWisIOVXN3K4AA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="VlaUrxw/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47E50606A31A
	for <linux-cifs@vger.kernel.org>; Wed, 23 Dec 2026 08:19:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VlaUrxw/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 118191F000D9;
	Wed, 23 Dec 2026 08:19:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798013958;
	bh=GzwgqPEqrpJDxqGr3S0YUriAYrVDbW3UoVWKYIl72oo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=VlaUrxw/gLlB+0mSASbLBGNrn9H/Qu9UiRr2GehNyBu94cUS/Hvpis+Ize2HnG8ch
	 fZ2DcpixvGR7r4zDAOL7LqsnED7Pp5gNnuVSnsiGPFJJZe4Vvu5BqlVcLx3MYxsyOV
	 aoALVeiq0Di4Dh5fN3CDZigKEwlDu8V8SCr13Dg5dpy+AWHaw/+ZT0N8tfslCOx/s2
	 uux6bawH4eksyVyJFGlFHbE7aSsTOUA1yJqFAB/uRLYSRaPTPofgCiyfkGJIfgsYrb
	 3dr+GJ6Vh1CvTxjaYYrlESt88SHTCNTP8qz11dUrZ8gpXKCTov7NZ9x74Igy1Jcvv/
	 1CIx8RaR7jUzg==
Message-ID: <sashiko-outbox-285793@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/2] ksmbd: require FILE_WRITE_DATA to fill holes
 when clearing sparse
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yonghun Shin" <choam2426@78researchlab.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261223080136.18925-3-choam2426@78researchlab.com>
References: <20261223080136.18925-1-choam2426@78researchlab.com>
 <20261223080136.18925-3-choam2426@78researchlab.com>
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
Date: Wed, 23 Dec 2026 08:19:17 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ksmbd: unlocked f_pos save/restore race in
  ksmbd_vfs_zero_holes()
- [Low] ksmbd: SEEK_HOLE before FILE_WRITE_DATA check creates
  hole-presence oracle
--

commit 0572b368008f8aa68ed4be052923e17c826c348d
Author: Yonghun Shin <choam2426@78researchlab.com>

ksmbd: require FILE_WRITE_DATA to fill holes when clearing sparse

This commit checks for FILE_WRITE_DATA_LE in ksmbd_vfs_zero_holes() after
SEEK_HOLE finds a hole, returning -EACCES otherwise, and defers allocating
the zero buffer until a hole is about to be filled.

Link: https://lore.kernel.org/linux-cifs/20261207224833.16631-1-dennylin070=
7@gmail.com/

> diff --git a/fs/smb/server/vfs.c b/fs/smb/server/vfs.c
> index 36363aa3dbb00..5fd626b6c3a9b 100644
> --- a/fs/smb/server/vfs.c
> +++ b/fs/smb/server/vfs.c

[ ... ]

> @@ -1161,6 +1157,16 @@ int ksmbd_vfs_zero_holes(struct ksmbd_file *fp)
>  			goto out;
>  		}
> =20
> +		/*
> +		 * Filling a hole writes file data. FSCTL_SET_SPARSE also takes
> +		 * a handle that may only write attributes or append, so check
> +		 * for FILE_WRITE_DATA here as for the other data writes.
> +		 */
> +		if (!(fp->daccess & FILE_WRITE_DATA_LE)) {
> +			err =3D -EACCES;
> +			goto out;
> +		}

[Severity: Medium]
Can concurrent requests on the same handle race on f->f_pos when
ksmbd_vfs_zero_holes() saves and restores it without locking?

queue_ksmbd_work() runs pipelined requests on the same handle concurrently.
ksmbd_vfs_zero_holes() saves and restores f->f_pos without f->f_pos_lock,
while vfs_llseek(f, pos, SEEK_HOLE) updates f->f_pos before the
FILE_WRITE_DATA_LE check rejects the handle:

CPU0                                CPU1
ksmbd_vfs_zero_holes()
  saved_pos =3D f->f_pos (0)
  vfs_llseek(f, 0, SEEK_HOLE)
    f->f_pos =3D hole
                                    ksmbd_vfs_zero_holes()
                                      saved_pos =3D f->f_pos (hole)
                                      vfs_llseek(f, 0, SEEK_HOLE)
  !(daccess & FILE_WRITE_DATA_LE)
  f->f_pos =3D 0
                                      !(daccess & FILE_WRITE_DATA_LE)
                                      f->f_pos =3D hole  <-- leaks hole off=
set

A refused attribute-only handle is left with f->f_pos at the hole offset,
so a later FilePositionInformation query can read it without
FILE_READ_DATA_LE.

Restoring a stale saved_pos also clobbers concurrent updates from
set_file_position_info() or reads/writes, and the unlocked 64-bit f->f_pos
accesses across kworkers are a data race.

[Severity: Low]
Does checking FILE_WRITE_DATA_LE only after SEEK_HOLE finds a hole turn
FSCTL_SET_SPARSE into a hole-presence oracle for handles without
FILE_READ_DATA_LE?

A handle without FILE_READ_DATA_LE or FILE_WRITE_DATA_LE gets
STATUS_ACCESS_DENIED if a sparse file has any hole or unwritten extent
before EOF and STATUS_SUCCESS otherwise, whereas
fsctl_query_allocated_ranges() gates extent queries on FILE_READ_DATA_LE.

This ordering also runs synchronous page-cache writeback via
file_write_and_wait() before rejecting an unauthorized handle.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223080136.1892=
5-1-choam2426@78researchlab.com?part=3D2
