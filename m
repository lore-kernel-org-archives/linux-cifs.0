Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=144.76.82.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796595295;
	b=Q41jYzFAVtzQl9cJ3kgVuilQuPwmSxShhkD0VfXejpRSY56bp6Q1cq+Ssfgcz+unNqx2
	 xoIlSYrp4L3J/mF0pspWWOtBRB1v3Tcwr3uW5heEafP7S/EFn+nyJqrg4YtS0vC1VcAky
	 t4Z8Q+v+kzZiCAeW1cXPqZ6IAYgtB3croAKU3gnx3riksrZVpsHuVAh8srMyt4SFxNPS0
	 RWDtHhaKYyASNHTOwTHSvYSzSUTLWQWyNujS1ezDEu2JtNucjR/fW8F0TdpwqUgjc/rx+
	 y2lwbClZdJhYpDpDVDoX0vRkd1uoTv1IFK4GmLKLxaHWPkrCt01ocRLBtwCeHF0Eg/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796595295;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=xHKLvYZnyY4mDEMEdVYaLynqO7YWi1G1iY144qdZpTE=;
	b=U3rbQuQem23AKN0ycTznF6Mv/oC6clDuDRiQULCu72MimajGCA2yMnl6cRwY1OTfBTsv
	 wQFHfQFCXaFKfMNr31P4Yk/b2uDgh7NbRLrD1helGz47DzZs1IeCNC/vhneRchz1VnkjB
	 8FG+7jJDjeMIT/ZmTlYykHfR1IdiEBSi+rz3twSZ074MBIpzxfxM7uyw2qOS2fbRPwJk1
	 2byLJEPXs9NWs30oKPAO/qcXjOo3hcAxOF1UiQmmB7g8nGOnBfVbL32ZJSZQwc7XSdp6Y
	 0Sv2GnLXAOcgxbhnqMpmBolEbI9fNiMhsHAyTuB5D+cV+UIbET3R4QYTAIku2qsvbfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samba.org;
	spf=pass smtp.mailfrom=samba.org;
	dkim=pass header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=eaPHqGQ1;
	arc=none smtp.remote-ip=144.76.82.148
Received: from hr2.samba.org (hr2.samba.org [144.76.82.148])
	(using TLSv1.3 with cipher TLS_CHACHA20_POLY1305_SHA256 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D0C1606A31F
	for <linux-cifs@vger.kernel.org>; Sun,  6 Dec 2026 22:14:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D0C1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=samba.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samba.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (3072-bit key) header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=eaPHqGQ1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=samba.org;
	s=42; h=From:Cc:To:Date:Message-ID;
	bh=xHKLvYZnyY4mDEMEdVYaLynqO7YWi1G1iY144qdZpTE=; b=eaPHqGQ1dYRRZap5bFhHam3azC
	+tI6jkHdJcH0yMiKSVwK/Smfw2b7DWGNKjp6hpRmCkrCTRMkuBHdjbXNQBkceUeruKWNpa5aD7L19
	Kw4Vw1NiExwis/KXYb3R8XmiSH/GZcLUAzXtnPZt6io4nhzbyQLOfymjvmwoMDkdp8jKEAO+PFI44
	jdaBGNqQDqqqMv29o1wM05Ye5m14AWT1NqeGYqcWLWLpjr5sgEue7VORSeIYoZJOzpXSAavREG/Je
	FUwPktwlzFOuDqa6dFdUc8UgxqqDHinwBMfx0/mIxqjCzZVUZxL4XFGbC+ENLl+34x1Xt8h6TVxL5
	y/mTFyHUQjwQnLIDgRYrcCuqPgWzXVZXSVP/k22UqD4L24+be3WV1/MVvB7ZsckOZtMHEPxM7Uo5/
	68ITOE0L13zwZMjbfAugtIXbKmeMjZu1n35Ph9TNsC7wzHGb42rSb+z7sbqTwDbePnPv+9YGdOceh
	a4OuA2BSiWqJhGiWssMONgGP;
Received: from [127.0.0.2] (localhost [127.0.0.1])
	by hr2.samba.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__ECDSA_SECP256R1_SHA256__CHACHA20_POLY1305:256)
	(Exim)
	id 1xaKVQ-00000000r20-15os;
	Sun, 06 Dec 2026 22:14:52 +0000
Message-ID: <5658028e-6095-4d75-b8bf-a22450d6d558@samba.org>
Date: Sun, 6 Dec 2026 23:14:51 +0100
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/3] smb/client: fix refcount leak in smb2_async_readv()
 and smb2_async_writev()
To: Youling Tang <youling.tang@linux.dev>, linkinjeon@kernel.org,
 pc@manguebit.org, ronniesahlberg@gmail.com, sprasad@microsoft.com,
 tom@talpey.com, bharathsm@microsoft.com, chenxiaosong@chenxiaosong.com
Cc: linux-cifs@vger.kernel.org, Youling Tang <tangyouling@kylinos.cn>,
 ChenXiaoSong <chenxiaosong@kylinos.cn>
References: <20261204084111.1483103-1-youling.tang@linux.dev>
 <20261204084111.1483103-3-youling.tang@linux.dev>
Content-Language: en-US
From: Stefan Metzmacher <metze@samba.org>
In-Reply-To: <20261204084111.1483103-3-youling.tang@linux.dev>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Youling,

thanks for the analysis, the MR registered by smb2_async_readv() and
smb2_async_writev() is really leaked if the request isn't sent, and
netfs retries the subrequest.

I have a series that reworks the MR handling of the client,
"smb: smbdirect/server/client: fix RDMA read/write and MR registration
of large buffers". cifs registered a whole RDMA read/write buffer as a
single MR, which failed for buffers spanning more than max_frmr_depth
pages, so the I/O silently fell back to non-RDMA. With the series a
buffer is registered as an array of descriptors, and if the request
isn't sent, the MRs are deregistered on the error paths of
smb2_async_readv() and smb2_async_writev(), so a retry by netfs
doesn't leak them anymore. That also covers the other two patches of
your series.

The problems Sashiko found in your patches are already fixed in
ksmbd-for-next, which the series is based on:

   - An MR of a request that was never sent is always invalidated
     locally now. Every registration needs a local invalidation, unless
     the peer really invalidated the rkey remotely, the dialect based
     need_invalidate argument is ignored, see commit 7cc7e00f6c9d
     ("smb: smbdirect: introduce smbdirect_connection_invalidate_rkey()
     and its logic").

   - The registration and the invalidation use separate cqes, and an MR
     isn't deregistered before its IB_WR_REG_MR completed, see commits
     e79070cb769c ("smb: smbdirect: use separate cqes for MR
     registration and invalidation") and 41a3c5a0d4b0 ("smb: smbdirect:
     don't deregister an MR before its registration completed").

As both touch the same code, I'd prefer to fix it only once. I'll post
the series soon and Cc you and ChenXiaoSong, it would be great if you
could review it and test it with your reproducer.

Thanks!
metze


Am 04.12.26 um 09:41 schrieb Youling Tang:
> From: Youling Tang <tangyouling@kylinos.cn>
> 
> See the procedure below:
> 
>    netfs_prepare_write
>      netfs_alloc_subrequest
>        refcount_set(&subreq->ref, 2) // one for the list, one for I/O
> 
>    smb2_async_writev
>      wdata->mr = smbd_register_mr(...)
>      adjust_credits // fails before submission
>      __set_bit(NETFS_SREQ_NEED_RETRY, ...)
>      cifs_write_subrequest_terminated // MR still registered
>        netfs_write_subrequest_terminated
>          netfs_put_subrequest // drop this I/O's reference
>            __refcount_dec_and_test // 2 -> 1, returns false
> 
>    netfs_collect_write_results
>      if (test_bit(NETFS_SREQ_NEED_RETRY, ...)
>      netfs_retry_writes
>        netfs_retry_write_stream
>          netfs_get_subrequest // take an I/O reference for the retry (1 -> 2)
>          netfs_reissue_write
>            netfs_do_issue_write
>              cifs_issue_write // stream->issue_write()
>                __cifs_issue_write
>                  smb2_async_writev // wdata->server->ops->async_writev()
>                    wdata->mr = smbd_register_mr(...) // old MR reference leaks
> 
> Fixes: 69c3c023af25 ("cifs: Implement netfslib hooks")
> Signed-off-by: Youling Tang <tangyouling@kylinos.cn>
> Reviewed-by: ChenXiaoSong <chenxiaosong@kylinos.cn>
> ---
>   fs/smb/client/smb2pdu.c | 3 +++
>   1 file changed, 3 insertions(+)
> 
> diff --git a/fs/smb/client/smb2pdu.c b/fs/smb/client/smb2pdu.c
> index 74309e063403..8defc8bc7ae8 100644
> --- a/fs/smb/client/smb2pdu.c
> +++ b/fs/smb/client/smb2pdu.c
> @@ -5017,6 +5017,8 @@ smb2_async_readv(struct cifs_io_subrequest *rdata)
>   
>   async_readv_out:
>   	cifs_small_buf_release(buf);
> +	if (rc)
> +		smb2_release_io_mr(rdata);
>   
>   out:
>   	/* if the send error is retryable, let netfs know about it */
> @@ -5439,6 +5441,7 @@ smb2_async_writev(struct cifs_io_subrequest *wdata)
>   	}
>   
>   	if (rc) {
> +		smb2_release_io_mr(wdata);
>   		trace_smb3_rw_credits(wdata->rreq->debug_id,
>   				      wdata->subreq.debug_index,
>   				      wdata->credits.value,

