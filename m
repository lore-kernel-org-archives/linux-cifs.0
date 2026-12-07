Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.209
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796613419;
	b=La7mo7R1rxMBh0JD/amJxoJzCkfFWMbq60P3ZfIvPh7nDv0Nmo4TqmclH5PHGCAinRiT
	 EgViT+V3vGztleTzYCj9Ms8VlZWQ+COFyPmaDSWrHSz8CA7pb3xJDMEWmXArZIZ6O+GHY
	 K5RgWV++12QcqvSJiffW8gHBtavXi3uJwvKm3fsw+2UDP1/3MOqX8JqWK57xLg3sa7oSK
	 1k11UFmMduOh76JESLZyXSXE4o+kOt0l7nk3w78oNX715MALqplA0RbjO+NHKYALFlDLW
	 zCj8mOX9vaa6KhCIjfY0VSZNoLqI+qqDnSxDQj52ELR6AkFku4N4Ym1ZUBMX1ai3HoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796613419;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=2cbP5LeeM3TjZearcp4ESKMYopEGcIs20aNgFZbv2WA=;
	b=OjWZWTPbcShze8+qDnGDyGNmPVPg5BlKuu1rsoW138uKFP1ZwCWkq82Q09V8XKSejr5+
	 IexDK5qjNsCtZkv+ORCWXdJiC7kQ5HXCzZcgBJcYHWEIu2U+KavgdyECibC/v///v5I39
	 VyUJzAQODvCUoFZPzjrNL5qjIzRqIMyizt4ixUmjHR9GaZxLjhtQKZ0Cdb+4cVlx4zlFl
	 nR1xrOe6oOT1IAqJ3phQz9HGufyC+KwooQ8RM1P73jRlBItq8cMIRhLkNTb5vh7ujxtZj
	 WtNWg5jKjJK1I9CSf2+eYMjpob01NlqxjJhYF6UpXA+ij0vEKv8P82waml5WPc3/okA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chenxiaosong.com;
	spf=pass smtp.mailfrom=chenxiaosong.com;
	dkim=pass header.d=chenxiaosong.com header.i=@chenxiaosong.com header.a=rsa-sha256 header.s=key1 header.b=ptK7KxNm;
	arc=none smtp.remote-ip=95.215.58.209
Received: from mta1.migadu.com (out-209.mta1.migadu.com [95.215.58.209])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 633DB606A31D
	for <linux-cifs@vger.kernel.org>; Mon,  7 Dec 2026 03:16:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 633DB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chenxiaosong.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chenxiaosong.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=chenxiaosong.com header.i=@chenxiaosong.com header.a=rsa-sha256 header.s=key1 header.b=ptK7KxNm
X-Envelope-To: linux-cifs@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=HWjwsJmnUvqrCcupcifdDO7sZaosO08J3fLv1Ifyg/Q=;
 c=simple/simple; d=chenxiaosong.com;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796613415; v=1; x=1797218215;
 b=ptK7KxNmF5/sLWHsPr01y6uA+rvwcIMFOFjNaDj6VyLA2HgWzA/ud9CUjgMK74gGwtEX85X6
 emj70moP0+0W2DoDPxzdwmRW5KST/to1Ed8tuMHrnWa9xFxFcHO1uQs7GuQHvZBIgmu8doW0wze
 1/jif8NxQcWxLGIV7r/mcoqV9x9+9NaTAW+bm/fOo4yOZAWzgphWP/bSfExHETW+vKssRBylYNk
 7vMD1y/YJV6hBUkaXCbYS2NEFVCFYDUdR3lifMW2nj9X62kDoImnWDsSRLwrazt56c9wpn4+o0x
 J7jNkXE1tnonuVmqUZrm8EphAydNZ+EuZDHPj0iWLKIxQ==
X-Envelope-To: linux-cifs@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 4b025c06db51aeaf;
	Mon, 07 Dec 2026 03:16:54 +0000
X-Mizu-Trace-ID: 4b025c06db51aeaf
X-Migadu-Flow: FLOW_OUT
Message-ID: <e0db51c8-07a7-4064-8992-2d9ad203d4f8@chenxiaosong.com>
Date: Mon, 7 Dec 2026 11:16:50 +0800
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
To: Stefan Metzmacher <metze@samba.org>, Youling Tang
 <youling.tang@linux.dev>, linkinjeon@kernel.org, pc@manguebit.org,
 ronniesahlberg@gmail.com, sprasad@microsoft.com, tom@talpey.com,
 bharathsm@microsoft.com
Cc: linux-cifs@vger.kernel.org, Youling Tang <tangyouling@kylinos.cn>,
 ChenXiaoSong <chenxiaosong@kylinos.cn>
References: <20261204084111.1483103-1-youling.tang@linux.dev>
 <20261204084111.1483103-3-youling.tang@linux.dev>
 <5658028e-6095-4d75-b8bf-a22450d6d558@samba.org>
Content-Language: en-US
From: ChenXiaoSong <chenxiaosong@chenxiaosong.com>
In-Reply-To: <5658028e-6095-4d75-b8bf-a22450d6d558@samba.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Hi Stefan,

Thanks for your fixes. I look forward to your patches and would be happy 
to review them once you post them.

I happened to discover this refcount leak while analyzing the netfs 
code. Unfortunately, we don't have any RDMA hardware, so we are unable 
to test it at the moment.

On 12/7/26 06:14, Stefan Metzmacher wrote:
> Hi Youling,
> 
> thanks for the analysis, the MR registered by smb2_async_readv() and
> smb2_async_writev() is really leaked if the request isn't sent, and
> netfs retries the subrequest.
> 
> I have a series that reworks the MR handling of the client,
> "smb: smbdirect/server/client: fix RDMA read/write and MR registration
> of large buffers". cifs registered a whole RDMA read/write buffer as a
> single MR, which failed for buffers spanning more than max_frmr_depth
> pages, so the I/O silently fell back to non-RDMA. With the series a
> buffer is registered as an array of descriptors, and if the request
> isn't sent, the MRs are deregistered on the error paths of
> smb2_async_readv() and smb2_async_writev(), so a retry by netfs
> doesn't leak them anymore. That also covers the other two patches of
> your series.
> 
> The problems Sashiko found in your patches are already fixed in
> ksmbd-for-next, which the series is based on:
> 
>    - An MR of a request that was never sent is always invalidated
>      locally now. Every registration needs a local invalidation, unless
>      the peer really invalidated the rkey remotely, the dialect based
>      need_invalidate argument is ignored, see commit 7cc7e00f6c9d
>      ("smb: smbdirect: introduce smbdirect_connection_invalidate_rkey()
>      and its logic").
> 
>    - The registration and the invalidation use separate cqes, and an MR
>      isn't deregistered before its IB_WR_REG_MR completed, see commits
>      e79070cb769c ("smb: smbdirect: use separate cqes for MR
>      registration and invalidation") and 41a3c5a0d4b0 ("smb: smbdirect:
>      don't deregister an MR before its registration completed").
> 
> As both touch the same code, I'd prefer to fix it only once. I'll post
> the series soon and Cc you and ChenXiaoSong, it would be great if you
> could review it and test it with your reproducer.
> 
> Thanks!
> metze

-- 
ChenXiaoSong <chenxiaosong@chenxiaosong.com>
Chinese Homepage: https://chenxiaosong.com
English Homepage: https://chenxiaosong.com/en

