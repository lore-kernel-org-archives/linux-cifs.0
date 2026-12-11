Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797007966;
	b=ZiLvdlAN08Vbq2WVlbQC+zxNFTb1mJhono8dup09jlmhXhqgv3F+b/187ed+ZmidoFn8
	 F0mOmW4b61BlAWGgOuLMcCxQpNT/SlxcG3ZkyZ4hs2ekfiYZMFmXJKMoWgEvq832iPdbq
	 rdR7HaNNooNnFDEzQovDCuBEBv6l+5Sjh08HYLlyg3o+BnwAagxl4hfZ+lTCorn6HfQqL
	 ZCJUYdyqKTH97BR/JJG3L8lioP8IQxk3op+1VM7LD6o9HtzQvQEgl4uCh8uJqt76YZAEZ
	 5nx/Ch6Bmkw8rvDIpHEoFdI1dmgqfWwz8DzTJMEDzR4NKTIOGmwuNTw6Phb7XfbvxZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797007966;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=5j4T57issAunXTBxONiEcBZ3PF1R1VFD2R7RfVD6BCc=;
	b=cYkK4/ZECuyBt5/N5UPiDZLaA0T2/taIHH2pGcOmz/CosVnUiwVXFe/Hq2R6j0TUKN/j
	 vfScHE+klSqACUaOY1gbi07rpJaCMFklg+Gg6oKqaw/tWE5viXc636eH/eNmdCNj/7MjU
	 tbLQQka+mn15bLnVqgc+XUqiV4FQUgSW0E97TTuntzRrFydhR+a4OTp3sIn+ngd/EIpGd
	 2p/RH9wHRWCOXF1oJp05h4h0BbR3mXrWUvuqI/e+L0IxABTbeq3zAY08jhnn0nykBqsKb
	 wUmyh5Vj1MBXV+Fys0btELUgzSyrhSzcusI9O+dpTkYo9VczbJSb/ZrNKt1XdyS5OWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JPEQGDQz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0368606A31A
	for <linux-cifs@vger.kernel.org>; Fri, 11 Dec 2026 16:52:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JPEQGDQz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A22921F01563;
	Fri, 11 Dec 2026 16:52:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797007965;
	bh=5j4T57issAunXTBxONiEcBZ3PF1R1VFD2R7RfVD6BCc=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=JPEQGDQz8fLRn9aR4cP88g/SqKEnTkD1CqOd/aNDqxlLOci8t5wxlFlGLyMXEk6It
	 tPfJti2s+6go2+a0P2SXS4lR+AtbhwEyivF/4k/D7KP2HCni+QKlx+RaQ44pl8FKse
	 8M3wGAH1KXoY+tlGGLsUFlfFRsFYwze7FIVFS9Z3auD1hdFfnLIK84u3bL1a9pefag
	 A1PXojYbhYvumvQPdefc/IlyUwMbA5MNMKfyb6ud8e1U+ZCuAgEBbL6Rop1Cuq+GfO
	 rfPAR6lAhvu6t563s9Z3fHx5fAmEKR7zrX0QakJpocaJqbo/LIUbn6qlZEm0aylARv
	 6FE6BoVlsht+w==
Message-ID: <sashiko-outbox-264014@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 05/10] smb: client: send non-cached strict writes
 directly to the server
Reply-To: sashiko-reviews@lists.linux.dev
To: "Paulo Alcantara" <pc@manguebit.org>, linux-cifs@vger.kernel.org
In-Reply-To: <20261211162743.1077989-6-pc@manguebit.org>
References: <20261211162743.1077989-1-pc@manguebit.org>
 <20261211162743.1077989-6-pc@manguebit.org>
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
Date: Fri, 11 Dec 2026 16:52:45 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] smb: client: cifs_strict_writev() pins writable user pages
  across signing
- [Medium] smb: stale cache_read skips oplock reset in
  cifs_strict_writev()
--

commit c05164392b784dde0fa43a472bf6a3ceb2084de2
Author: Paulo Alcantara <pc@manguebit.org>

smb: client: send non-cached strict writes directly to the server

This commit switches cifs_strict_writev() from netfs_file_write_iter() to
netfs_unbuffered_write_iter() for writes without a write oplock or lease,
cloning the kiocb for synchronous execution when dsync or read-cache
invalidation is required.

> diff --git a/fs/smb/client/file.c b/fs/smb/client/file.c
> index e7ed1ad58f378..593c70dd4dc22 100644
> --- a/fs/smb/client/file.c
> +++ b/fs/smb/client/file.c

[ ... ]

> @@ -3631,9 +3633,19 @@ cifs_strict_writev(struct kiocb *iocb, struct iov_=
iter *from)
>  	 * affected pages because it may cause a error with mandatory locks on
>  	 * these pages but not on the region from pos to ppos+len-1.
>  	 */
> -	written =3D netfs_file_write_iter(iocb, from);
> -	cifs_update_i_blocks_after_write(iocb, written);
> -	if (CIFS_CACHE_READ(cinode)) {
> +	cache_read =3D CIFS_CACHE_READ(cinode);
> +	if (iocb_is_dsync(iocb) || cache_read) {
> +		kiocb_clone(&sync_iocb, iocb, iocb->ki_filp);
> +		written =3D netfs_unbuffered_write_iter(&sync_iocb, from);
> +		iocb->ki_pos =3D sync_iocb.ki_pos;
> +	} else {
> +		written =3D netfs_unbuffered_write_iter(iocb, from);
> +	}

[Severity: Medium]
Can routing normal non-O_DIRECT writes through netfs_unbuffered_write_iter()
break SMB2/SMB3 signing when userspace modifies the write buffer?

cifs_set_ops() sets mapping_set_stable_writes() for signed or compressed
mounts, which previously protected these writes when netfs_file_write_iter()
copied user data into page-cache folios.  netfs_unbuffered_write_iter()
instead calls netfs_extract_user_iter(), pinning live writable userspace
pages directly into rqst.rq_iter.

On signed, non-encrypted mounts, cifs_call_async() reads those pages first
in smb2_setup_async_request() -> smb2_sign_rqst() and again in
smb_send_rqst() during transmission (or in smb_compress()).  If another
thread mutates the buffer in between, the payload diverges from the header
signature and the server rejects the write with STATUS_ACCESS_DENIED
(-EACCES).

> +	if (written > 0) {
> +		cifs_update_i_blocks_after_write(iocb, written);
> +		written =3D generic_write_sync(iocb, written);
> +	}
> +	if (cache_read) {
>  		/*
>  		 * We have read level caching and we have just sent a write
>  		 * request to the server thus making data in the cache stale.

[Severity: Medium]
Can snapshotting cache_read before netfs_unbuffered_write_iter() cause
cifs_strict_writev() to skip cifs_zap_mapping() and cifs_reset_oplock()?

cinode->oplock can gain CIFS_CACHE_READ_FLG during the write without holding
inode->i_rwsem or waiting on CIFS_INODE_PENDING_WRITERS:

CPU0                              CPU1
cifs_strict_writev()
  cache_read =3D CIFS_CACHE_READ()  /* false */
  netfs_unbuffered_write_iter()
                                  cifs_open()
                                    cifs_new_fileinfo()
                                      set_fid() /* grants read lease */
    ... sends write PDU ...
  if (cache_read)                 <-- stale, skips cache zap and reset

This can also happen in a single thread if cifs_prepare_write() ->
cifs_reopen_file() acquires a read lease via set_fid() before sending the
write, or after an async unbuffered write returns -EIOCBQUEUED.

Because a write sharing the client's lease_key does not break its own SMB2/3
read lease, and netfs_unbuffered_write_done() never clears cinode->oplock
(and skips invalidation if wreq->transferred is 0 or -EBUSY), subsequent
cifs_strict_readv() calls can return stale cached data.  Re-checking
CIFS_CACHE_READ(cinode) after the write covers the synchronous case, while
async writes in strict mode also need to account for read leases acquired
before completion.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211162743.1077=
989-1-pc@manguebit.org?part=3D5
