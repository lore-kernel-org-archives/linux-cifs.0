Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797089179;
	b=COAMeoSQ+as9zLjBZtb2Tt+esH28xbvdgIG+muIXtvWdRs7yxD+rQoCNlp32I09MnRxi
	 7jdigPT0XKvQ3+XuD2A+5fYZ+6j5f+DuDiHqtyi3dbYpK72cJMZYroZvNFsbw9q+cdDUX
	 l4fZWG3RUgNQqCKB/aKubxJKyt8DNI0JqnViTu6bArU+Q2ZI/qr46AdwQvv4wTesRHvj5
	 eQkgbuKrUtBpX1QgRhDiMHrY260fL2dxKqztSZQdoxEKeBmPTVyOsy9EHbJjQHnCmAE04
	 Ztwm9+xxJDQo7PpoHWh7PNzOhU71AYBW0veWaHTVhm1ihVlzw3azU5J2sSODWNPz4bA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797089179;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=VXY45v+vKhODKePVGFGQGedUfGwVpSLS8NDgK8o1LoQ=;
	b=32CBU5uEQJQghPoS/dlokcgLY2Blr10GHAU6w9fQ0YQME181Vpvrs+/VtkDs6BGxQhnN
	 jk3z9LNWI1Xl8Oux3eB2Vq64o7rfuNC9o4UdaKop7gOyZ7+r5FGTpbb5xS1q3oA5hAOrw
	 l1Z6XwAOcgAPmePpvptd2mu1zbeKJWp+rpHnLeeR0nbB9AqMRMHgTQMK01x3vuCIcbDa6
	 YcxOgO8qy1ckC/JGbR+uAU19G4Prx+jp3eLDYzPIR+dv9yLXH0rxgIyq4TNn/nMxsVrRV
	 /UnVc4GdsBXyGvWv0FsKHuZ/JFUpYtHZjaEG7i4sHO04BEiuM76hdpk1yKMkyCWwb8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fCVwfvuc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98B50606A31A
	for <linux-cifs@vger.kernel.org>; Sat, 12 Dec 2026 15:26:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fCVwfvuc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 633031F00936;
	Sat, 12 Dec 2026 15:26:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797089179;
	bh=VXY45v+vKhODKePVGFGQGedUfGwVpSLS8NDgK8o1LoQ=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=fCVwfvucyqtt7adszETc51hqI+wUhxbGMxr/e1J5xOw09RoUoh0Rkj4tSlyf6ZjZL
	 ZnCwrzrB/HnHivUumCfQy/6itfW5ivgO+GDXj51hLzFM2uLRS91yOIkZ4YW5JcRWiN
	 gkUGModHH+m9Igfl2hdigiuep/A4YcKBYsHWw79g3HjukWTreRbuiLLaBGAQ2tobGE
	 ETf/vW2tlXuAmDwmHgcaO2JFZEtj61iiyHPKOL5pi3ogBb/mEM0IHxt9/B9f9p5vVX
	 O3C+t6wUqMvakvVw0exjitbfWbrae6yW8/8KC80qHK4kAJ9RZaKp8FXL0yXZWmX/uc
	 C8bMcn5vg4j9Q==
Message-ID: <sashiko-outbox-265731@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 06/12] smb: client: copy signed unbuffered writes
 before sending them
Reply-To: sashiko-reviews@lists.linux.dev
To: "Paulo Alcantara" <pc@manguebit.org>, linux-cifs@vger.kernel.org
In-Reply-To: <20261212150610.1422288-7-pc@manguebit.org>
References: <20261212150610.1422288-1-pc@manguebit.org>
 <20261212150610.1422288-7-pc@manguebit.org>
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
Date: Sat, 12 Dec 2026 15:26:18 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] smb: client: storing write copy on subrequest bloats slab and
  extends lifetime
- [Medium] smb: client: per-subrequest kvmalloc causes vmalloc TLB
  shootdowns and SGE walks
- [Medium] smb: client: GFP_KERNEL in cifs_copy_write_data() risks
  reclaim deadlock
--

commit 3e350ae41552a87cdfbc0fed533d89dbfdde01c5
Author: Paulo Alcantara <pc@manguebit.org>

smb: client: copy signed unbuffered writes before sending them

This commit copies the payload of each signed unbuffered write subrequest
into a private buffer before signing and sending it so concurrent userspace
changes cannot invalidate the signature.  The copy is attached to
struct cifs_io_subrequest and freed in cifs_free_subrequest().

> diff --git a/fs/smb/client/cifsglob.h b/fs/smb/client/cifsglob.h
> index 3bfa9b1bacf5e..3510350319f12 100644
> --- a/fs/smb/client/cifsglob.h
> +++ b/fs/smb/client/cifsglob.h
> @@ -1534,6 +1534,7 @@ struct cifs_io_subrequest {
>  	unsigned int			cur_sleep;	/* time to sleep before replay */
>  	unsigned long			retry_deadline;
>  	struct kvec			iov[2];
> +	void				*copy;
>  	struct TCP_Server_Info		*server;
>  #ifdef CONFIG_CIFS_SMB_DIRECT
>  	struct smbdirect_mr_io		*mr;

[Severity: Medium]
Does the write copy need to be stored on struct cifs_io_subrequest?

Both cifs_async_writev() and smb2_async_writev() sign and send rqst
synchronously inside cifs_call_async(), then immediately release req at
async_writev_out (where stack-local data_iov also goes out of scope).

Adding void *copy grows struct cifs_io_subrequest from 256 to 264 bytes on
64-bit kernels with CONFIG_CIFS_SMB_DIRECT enabled, which SLAB_HWCACHE_ALIGN
rounds up to 320 bytes for every CIFS/SMB I/O subrequest.  Deferring kvfree=
()
to cifs_free_subrequest() also keeps up to wsize (default 4 MiB on SMB3)
pinned per in-flight write across the server response RTT and retry sleeps.

Keeping the bounce buffer local to cifs_async_writev() and
smb2_async_writev() and calling kvfree() at async_writev_out alongside
cifs_small_buf_release(req) avoids both.

[ ... ]

> diff --git a/fs/smb/client/file.c b/fs/smb/client/file.c
> index 2cc54cc155562..dc60328d91cec 100644
> --- a/fs/smb/client/file.c
> +++ b/fs/smb/client/file.c
> @@ -401,6 +401,49 @@ static void cifs_prepare_write(struct netfs_io_subre=
quest *subreq)

[ ... ]

> +int cifs_copy_write_data(struct cifs_io_subrequest *wdata, struct kvec *=
iov,
> +			 struct iov_iter *iter)
> +{
> +	struct netfs_io_request *wreq =3D wdata->rreq;
> +	size_t len =3D iov_iter_count(iter);
> +	struct iov_iter src =3D *iter;
> +
> +	if (wreq->origin !=3D NETFS_UNBUFFERED_WRITE ||
> +	    IS_SWAPFILE(wreq->inode) || !len)
> +		return 0;
> +	kvfree(wdata->copy);
> +	wdata->copy =3D kvmalloc(len, GFP_KERNEL);
> +	if (!wdata->copy)
> +		return -ENOMEM;
> +	if (copy_from_iter(wdata->copy, len, &src) !=3D len)
> +		return -EFAULT;
> +	iov->iov_base =3D wdata->copy;
> +	iov->iov_len =3D len;
> +	iov_iter_kvec(iter, ITER_SOURCE, iov, 1, len);
> +	return 0;
> +}

[Severity: Medium]
Can calling kvmalloc() with GFP_KERNEL here deadlock with pagecache
writeback?

cifs_prepare_write() acquires SMB2 credits via smb2_wait_mtu_credits() befo=
re
smb2_async_writev() calls cifs_copy_write_data(), while cifs_server_lock()
(which enters memalloc_nofs_save()) is only taken later in cifs_call_async(=
).
With 21 or more concurrent signed unbuffered writers stalled in direct
reclaim, server->credits drops to 8 while server->in_flight exceeds
2 * MAX_COMPOUND:

Unbuffered writers (21+)           Writeback (same server)
cifs_prepare_write()
  smb2_wait_mtu_credits()
    server->credits =3D 8
    server->in_flight > 20
smb2_async_writev()
  cifs_copy_write_data()
    kvmalloc(..., GFP_KERNEL)
                                   netfs_writepages()
                                     folio_start_writeback(folio)
                                     smb2_wait_mtu_credits()
                                       credits->value =3D 0
                                     cifs_call_async()
                                       wait_for_free_credits()
                                         wait server->credits >=3D 11
      shrink_folio_list()
        folio_wait_writeback()  <-- waits forever

Under legacy cgroup v1 memcg reclaim, may_enter_fs() is true with __GFP_FS
set, so shrink_folio_list() blocks uninterruptibly on the folio whose
writeback is stuck in wait_for_free_credits() (global pfmemalloc throttling
also loses the 1-second GFP_NOFS timeout).  Using GFP_NOFS, matching
cifs_small_buf_get() and smb3_init_transform_rq(), avoids __GFP_FS reclaim
while credits are held.

[Severity: Medium]
Could per-subrequest kvmalloc() trigger vmalloc TLB shootdowns and SMBDirect
SGE fragmentation on multi-page signed unbuffered writes?

Above PAGE_SIZE, __kvmalloc_node_noprof() strips __GFP_DIRECT_RECLAIM on the
kmalloc path, so writes up to wsize (default 4 MiB on SMB3) fall back to
vmalloc under fragmentation.  Freeing those buffers via kvfree() fills the
lazy vmap list and triggers cross-CPU flush_tlb_kernel_range() IPIs.

On signed SMBDirect mounts, smb3_use_rdma_offload() is disabled and passing=
 a
vmalloc-backed ITER_KVEC forces per-4-KiB-page vmalloc_to_page() walks and
single-page SGEs in smbdirect_map_sges_from_kvec().

None of the rqst.rq_iter consumers need a virtually contiguous mapping, so
bounce-buffering into a folio_queue via netfs_alloc_folioq_buffer() and
iov_iter_folio_queue() (as smb3_init_transform_rq() does for encrypted
writes) would avoid vmalloc and SGE splitting.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212150610.1422=
288-1-pc@manguebit.org?part=3D6
