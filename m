Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797089296;
	b=yyPNCR67gzK4/LGkD+wDgS+58da3PNZkEJyX6+s3zCDhPQbVxx3NJdOFKy8ES2SyX3jf
	 pA6qWnyazPTXu8XtBcbGtgZTAnr9eWC6aeQjRYZiYclsleL2DuHdfQA2Q7uRCx7+Zw6s3
	 43sCvmmksDsKpi1cucNy/BDQBizfIbHzIhi8GNXUgZxmcKdD9/iD8YaHdPh1w9fA9w4l9
	 cm6fSaEym1TC8dpb2ryQKWFIefZT5utZ7tMiYwrHNCCOyCgagsERn4tKfyBDjmEML2paA
	 dyfCb5t9E3Jv/IKsZh+TG1E/IjJotbCyJm4JECT8dSc+guNkaSpXB3i7XV8TqaaBaAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797089296;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=X7gE0iE8Dt59WHIWGi0uTh/HWfaF7KYOmdy5OOO25a8=;
	b=OkOghEtfhKOmuLEkgCnJN5qiPUSkLSEAOfdwz+LxUwvlP+GcWx/iiSBh1ZU+enbU3pDs
	 1Pd83JYgNtlzU7sGm3NI9vS0S11WPY6msnIwVkEHe4IsGn6Bli5qYPLbY7wZiPQXk66tt
	 Uf3Vnw7hbRK8mjv/xAwgDoMLjnB/vKv9axwqHB+JbhH/qGgCutEwOOygbJgguONNO0SeL
	 /bjoBk8tIyXoXsV4JhRmDkNfZqNoJUbvUnhjY8zcRqrBqalGyhzcnYARjJBc0KOpTHOd/
	 fvNh9gzSAOaB33H0wz9u9iMLurnnzty+r/n/ciDwH7FJdDmcynr9A+aHRH0MMiXBOsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="S1/VRX85";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF823606A31A
	for <linux-cifs@vger.kernel.org>; Sat, 12 Dec 2026 15:28:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S1/VRX85
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 56D061F00936;
	Sat, 12 Dec 2026 15:28:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797089296;
	bh=X7gE0iE8Dt59WHIWGi0uTh/HWfaF7KYOmdy5OOO25a8=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=S1/VRX85UsDFtQ2spQCOBHsvwoJrME1iOhzpPBRhqkgXOqptdTzHRbvrtPXtNgW72
	 gfgJJQSLbBwkRy7ZyNSO8sty3fOxw+6xCVf4db7b0wqfG1J5pntHJpj8eQIURQEnD0
	 qo07vB9NXEOKWBzO2pNT4DCafauYi/I3vEH5yROAcKMQihZpBFookEHMTVX7hx5798
	 CZSwaxy1LokyMeUoyjQ/bTD8dYMVoTyEZlCphTVsF4rVjkzkgUj+7NuoSQY9+uPvP5
	 ObNWtUv7VAMD/BwsKVZCdM4dHmCMRzDQ8w3G6YUpotoS372DCo+zNx+Bql3C583ecW
	 WW12swjm1BfOg==
Message-ID: <sashiko-outbox-265733@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 07/12] smb: client: send non-cached strict writes
 directly to the server
Reply-To: sashiko-reviews@lists.linux.dev
To: "Paulo Alcantara" <pc@manguebit.org>, linux-cifs@vger.kernel.org
In-Reply-To: <20261212150610.1422288-8-pc@manguebit.org>
References: <20261212150610.1422288-1-pc@manguebit.org>
 <20261212150610.1422288-8-pc@manguebit.org>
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
Date: Sat, 12 Dec 2026 15:28:15 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] smb: client: strict signed writes hit kvmalloc()/vmalloc()
  bounce copies
--

commit eddf4382ca1e3331b07099695b66b859d5c3ffed
Author: Paulo Alcantara <pc@manguebit.org>

smb: client: send non-cached strict writes directly to the server

This commit switches non-write-leased writes in cifs_strict_writev() from
netfs_file_write_iter() to netfs_unbuffered_write_iter(), using a
synchronous kiocb copy when syncing or invalidating read cache, and waits
for in-flight unbuffered writes before changing file size.

> diff --git a/fs/smb/client/file.c b/fs/smb/client/file.c
> index dc60328d91cec..c8b2949b4bfaf 100644
> --- a/fs/smb/client/file.c
> +++ b/fs/smb/client/file.c

[ ... ]

> @@ -3679,9 +3680,18 @@ cifs_strict_writev(struct kiocb *iocb, struct iov_=
iter *from)
>  	 * affected pages because it may cause a error with mandatory locks on
>  	 * these pages but not on the region from pos to ppos+len-1.
>  	 */
> -	written =3D netfs_file_write_iter(iocb, from);
> -	cifs_update_i_blocks_after_write(iocb, written);
> -	if (CIFS_CACHE_READ(cinode)) {
> +	if (iocb_is_dsync(iocb) || CIFS_CACHE_READ(cinode)) {
> +		kiocb_clone(&sync_iocb, iocb, iocb->ki_filp);
> +		written =3D netfs_unbuffered_write_iter(&sync_iocb, from);
> +		iocb->ki_pos =3D sync_iocb.ki_pos;
> +	} else {
> +		written =3D netfs_unbuffered_write_iter(iocb, from);
> +	}

[Severity: Medium]
Can switching cifs_strict_writev() to netfs_unbuffered_write_iter() cause
per-subrequest vmalloc() bounce copies and TLB shootdowns on signed mounts?

On default cache=3Dstrict mounts with SMB signing (without encryption) and =
no
write lease, writes now use NETFS_UNBUFFERED_WRITE.  For each subrequest up
to wsize (4 MiB default, up to 32 MiB), cifs_copy_write_data() allocates a
kvmalloc() bounce buffer and copies the payload, later freed via kvfree().

Because kvmalloc() drops __GFP_DIRECT_RECLAIM above PAGE_SIZE and always
uses vmalloc() above KMALLOC_MAX_SIZE (4 MiB), large subrequests routinely
hit vmalloc().  Freeing them via vfree() triggers flush_tlb_kernel_range(),
adding vmap lock contention and cross-CPU TLB shootdown IPIs on write().

In addition, netfs_extract_user_iter() allocates a bio_vec array with
kvmalloc() and pins all user pages even though signed writes copy the data
out instead of sending those pages zero-copy.

Copying signed unbuffered writes into a folio_queue via
netfs_alloc_folioq_buffer(), as smb3_init_transform_rq() already does for
encrypted writes, would avoid vmalloc() allocations and TLB shootdowns.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212150610.1422=
288-1-pc@manguebit.org?part=3D7
