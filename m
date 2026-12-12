Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=143.255.12.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797034103;
	b=hnlEFFg0rBxQ3p0n44Po1jwSgR8O2I2h146IiA+fEv7td/karCbKnh7aBa1/07JSrbKr
	 gpWZwldtqAG1J6pFYhq3UEbTC3gZTljyc+HA1AiHD8aZY6jiwS7Md3PFywGz57URiHPhx
	 tEIT+ObsvUXGz3Jl0ud89q1IXwUxQsT2eYZn3nJostwUqe9U4Vzs0lf6Uiy6WZGJ54IlQ
	 zYkVmF/IT6hteJBS57Y7wG66xHSWsoK9wTuTl4KtPTjeAMofKP8JC/yDzityiSDBOd/ld
	 1TCx5eoFD4eoCuFpLGskafFd+WTuVRw/vLIKbcQi9IQ9A+fwpZcJFFzet5I8mFg149Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797034103;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:Date:MIME-Version:Content-Type;
	bh=GyUMzh2HJf4bh07vEea0kwKON0rTMpTFOYNR/xOSCOg=;
	b=BRtYoxfseqm5mpCwXjxDo/2zuGFs1sf1suti1l88UwW4l5NphnyMomI7Bg0OKIKcT2wt
	 Hnfk5RRbi0pvRlB65qF3PmyhGd4UGc5DvXlIWVO9OKRxxU5r9vkxvAdvgWnsrLEOXVhYu
	 N1saKuI3UwQQjWAGRjEK+mUC4L7iRQRVSyvDgq40fSGX2GQ7jxETNVEBe8Pmn1GJMpS9F
	 GyprUmBMDZa5IHI9+ocrgQW+by0dovYyINvdLYzxsF3ualIaV4wCjwJa9lt2zsDfiYLE9
	 j+7UYW8dEmsweS8Rontalm6L/q43A4piHY6TG6ncNOOXpA5n6Awhc5hNmkQQlcYHcrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=manguebit.org;
	spf=pass smtp.mailfrom=manguebit.org;
	dkim=pass header.d=manguebit.org header.i=@manguebit.org header.a=rsa-sha256 header.s=dkim header.b="Rt/Lh8RJ";
	arc=none smtp.remote-ip=143.255.12.172
Received: from mx1.manguebit.org (mx1.manguebit.org [143.255.12.172])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 530EA606A325;
	Sat, 12 Dec 2026 00:08:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 530EA606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=manguebit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=manguebit.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=manguebit.org header.i=@manguebit.org header.a=rsa-sha256 header.s=dkim header.b=Rt/Lh8RJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=manguebit.org; s=dkim; h=Content-Type:MIME-Version:Date:References:
	In-Reply-To:Subject:Cc:To:From:Message-ID:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=GyUMzh2HJf4bh07vEea0kwKON0rTMpTFOYNR/xOSCOg=; b=Rt/Lh8RJQLsOUsOVEwtIz2SKpl
	ljsMWa9K/FSOM70+kE2RgC2gVx+lNJHcT/ZzXqj3YnDTEnN6IkfHK89KNenkCsMmBiZiIwU8haP1s
	Yw8XeTk8aRlyK1VCrcUTqNFOt1ewYUut0Dw9jxHHjK4t80MFqo4sV06IqGCqM/lV6NIojb/yocEP6
	9U+tVUrTe4dSUtKB/ySY91D2mUzuOKau+vtoAibWU/A1igk/6cCFHX/lENoAzYEMK6g/ymfKWaVLr
	OZavYCJMnMicxgPhI0e73E4wZJqzSaew6LclX92+dVsFcKCj0HltvIND14t5sPh+Htma9fca/XptF
	Qj2CzbiA==;
Received: from pc by mx1.manguebit.org with local (Exim 4.100.1)
	id 1xcAez-00000000IVm-3TPA;
	Fri, 11 Dec 2026 21:08:21 -0300
Message-ID: <fa5d3ffd9b256b09973a747d539aba81@manguebit.org>
From: Paulo Alcantara <pc@manguebit.org>
To: Siddharth Chintamaneni <sidchintamaneni@gmail.com>
Cc: Ronnie Sahlberg <ronniesahlberg@gmail.com>, Shyam Prasad N
 <sprasad@microsoft.com>, Tom Talpey <tom@talpey.com>, Bharath SM
 <bharathsm@microsoft.com>, Allen Pais <apais@microsoft.com>, Rachel Menge
 <rachelmenge@linux.microsoft.com>, Hardik Garg
 <hargar@linux.microsoft.com>, Siddharth Chintamaneni
 <sidchintamaneni@gmail.com>, Gillian Laming <glaming@microsoft.com>,
 linux-cifs@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] smb: client: fix dentry leak and data race in
 open_cached_dir()
In-Reply-To: <20261130183550.150287-1-sidchintamaneni@gmail.com>
References: <20261130183550.150287-1-sidchintamaneni@gmail.com>
Date: Fri, 11 Dec 2026 21:08:21 -0300
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

Siddharth Chintamaneni <sidchintamaneni@gmail.com> writes:

> find_or_create_cached_dir() adds a newly allocated cached_fid entry onto
> cfids->entries under cfids->cfid_list_lock with cfid->dentry == NULL and
> cfid->on_list == true, after which open_cached_dir() drops
> cfid_list_lock to resolve the dentry via path_to_dentry() and assigns
> cfid->dentry = dentry without re-acquiring cfid_list_lock.
>
> This unlocked assignment creates two concurrency issues:
>
> 1. If invalidate_all_cached_dirs() runs while open_cached_dir() is in
>    path_to_dentry(), it moves cfid from cfids->entries to cfids->dying,
>    clears cfid->on_list, and schedules cfids_laundromat_worker(). When
>    cfids_laundromat_worker() pops cfid from cfids->dying and executes
>    dput(cfid->dentry) followed by cfid->dentry = NULL concurrently with
>    open_cached_dir() assigning cfid->dentry = dentry, the worker can
>    call dput(NULL) and then overwrite the newly assigned cfid->dentry
>    with NULL:
>
>   Thread 1 (open_cached_dir)          Thread 2 (invalidate / laundromat)
>   --------------------------          ----------------------------------
>   find_or_create_cached_dir()
>     list_add(&cfid->entry, &entries)
>     cfid->on_list = true
>   spin_unlock(&cfid_list_lock)
>   dentry = path_to_dentry(...)        invalidate_all_cached_dirs()
>                                         list_move(&cfid->entry, &dying)
>                                         cfid->on_list = false
>                                       cfids_laundromat_worker()
>                                         dput(cfid->dentry) [sees NULL]
>   cfid->dentry = dentry
>                                         cfid->dentry = NULL [overwrites]
>   close_cached_dir(cfid)
>     smb2_close_cached_fid()
>       [sees cfid->dentry == NULL]
>       -> dentry leaked, triggering BUG: Dentry still in use on unmount!
>
> 2. Reader paths walking cfids->entries or cfids->dying under
>    cfids->cfid_list_lock (such as close_all_cached_dirs() and
>    open_cached_dir_by_dentry()) read and dereference cfid->dentry
>    concurrently with the unlocked write in open_cached_dir().
>
> Fix this by holding cfids->cfid_list_lock when checking parent_cfid and
> initializing cfid->dentry and cfid->tcon in open_cached_dir(), and
> aborting with dput(dentry) if !cfid->on_list indicates the entry was
> already invalidated while cfid_list_lock was dropped.
> ...

Applied.
