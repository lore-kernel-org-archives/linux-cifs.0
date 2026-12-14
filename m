Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797255845;
	b=LPKpADf190b1xCdFMDCTBd0mgV3QpDKfWPTP6KWOOQOZtN3+N7jYud/zNm4V4GAB8qy5
	 RTtZHIW5FrY7tZ030DJUV8xOjmRq4tLBgl31apzsGLgM1xzdC/BQgNPmlHGfMayBBP4g3
	 KR+oV3NuoRGNf2ezHckQsVWEgzGxA9oeJqMY07BGfREHR1SBopzXLPw7JUxqnE6TZvbYG
	 78ojHJyQQRDB9kUWjxp9kSpD85JU79aJJ943PP/Hfjc7gMn6JjVDj5IhdbLe6n/WWacTe
	 yFtC7WujzUOMYzHQO1ynOO2jN/L2E8/5xRjD6+5YrFnqrSMIO1OKk8hn7uEuHxkyRMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797255845;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:Content-Type:Mime-Version:Subject:In-Reply-To:
	 Date:Cc:Content-Transfer-Encoding:Message-Id:References:To:X-Mailer;
	bh=hUBa4RyiqAS9KEXyztK6NcTygGAD9X9eD1PIqAxGx9g=;
	b=3uqWeBkA9HHySvihklbmwn4iM0tDRVGOxwej0zX5jqmlS9i/ZM9qfpa4IFSeG+c2Txgs
	 PlKRFxLD7YUdk/94CqKUb4t5hRlRIHdZykMPNgjcxZYNm8TYluzj/6RtXx6Yhm3XjHUNG
	 eNL4U6wp6a2XBTHdEBhgTL+ktBc+ka0t/rwH9xP7JBk8vVqfEzfvEZjq4Q9svSfwKV3y1
	 GjAUQh9iJ8ezyloNhg0ZxMpuMZNLkNHRsqs/ttSWepev/yxQF+IToLL4ofjoA5sA+GcMh
	 y+/R4mESOVUg+ZVH95Kk5ISMJSq8XZMkpyQIrsNpGr9bcZImx9YdnNwOOSxi4iCt/lQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BHT82TH9;
	arc=none smtp.remote-ip=209.85.208.41
Received: from mail-ed1-f41.google.com (mail-ed1-f41.google.com [209.85.208.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 229D0606A31D
	for <linux-cifs@vger.kernel.org>; Mon, 14 Dec 2026 13:44:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 229D0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BHT82TH9
Received: by mail-ed1-f41.google.com with SMTP id 4fb4d7f45d1cf-6c2a323e1cbso21552a12.1
        for <linux-cifs@vger.kernel.org>; Mon, 14 Dec 2026 05:44:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797255843; x=1797860643; darn=vger.kernel.org;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:subject:mime-version:content-type:from:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=hUBa4RyiqAS9KEXyztK6NcTygGAD9X9eD1PIqAxGx9g=;
        b=BHT82TH92NyhXsgYPnjxzFPVfa0gWNC7U++DIdL26XQOvdVwOlIkzPFb4ehwX0x5do
         IAZ1yTETW9JqewqKg2/lAzQAnyZU4iWlerZ2BRWzrRwIvV7sLyei9gpgNHO0BdBXI8XY
         JgWK/2X9ZfVsUWhk3yWk03bV9146M7/Ln4T1MwwaHpUbeqYzIEhZ9QA0NB7JWzS7jnk1
         02Z7V7PTO4C8/y5UaNp/bv5Ffkn2qx7j7w5IxcLrB7EBfL6gOLonK+T3lVI9Go/h4OQN
         e10CscV12+YAzEWm2xVoInAK8M5w0WM4YVsKG8fsJAFwKEnq/KOQPqKq5O0wmDEHPvUs
         CIAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797255843; x=1797860643;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:subject:mime-version:content-type:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hUBa4RyiqAS9KEXyztK6NcTygGAD9X9eD1PIqAxGx9g=;
        b=mDOim2wFENezmIhwlRaeaANDW5chhz0F5NoHzkWjEn0UahEldSRR7YgoZ/9OYCLTet
         7Mwlb4fsqrGFz7J7eXEF5+xwjzf6Sxnh8baNSg8E+QC85orWYUFUr4tOz7rD8v4Hn1h/
         qO7CetXlSZBKOngjKetcLGBHx+Pw0j16yquPp/3NASyoRTKp+tYSUmzI4XjjcVmpvt93
         3k/QhWLH7RhzYghO8v/0cI162JyBI+aqn7px1IwBkJ+u2mbKrsQi6u4JCOI9NqiNzKqJ
         d/SOPYHuxXZrcf66dgQHaYr1qHvOQfGA6+jGFcwxs9c/mWPoQg+iqtSLwtsKNu55Yz4q
         LfxQ==
X-Gm-Message-State: APuU4Z/i8OsWS/Jf9dC4+lqLuzJDqBi4JvWuPLHXVnewiYHMcT75XGg5
	/QX+lN35bMAvxd/wRY5vbZUCPwRnvFnnJYJhQLxJEKa7sX3qBM/v5J7I
X-Gm-Gg: AZFdTZecnvxDN72pIzjmcd6/+QBZWZOARosc8ljbYaYLiU3mnoDqVTRKRwsSbnXfKbz
	EsmhywzHZllTObk5rHVnKOrFszo6QuTGKCg9IUHnnuRtthaGif1RDEEToY3SCq8BuJiv3jAYwrz
	wRcT2GVj/9bTZ1CEiyzd7LFp4XQs6saamgRi188RXVRsEfIWRL3MfBi8+9pecPm+lHDTB7Wnw8a
	itqkhu8HheyFnJBE7nV8OBHMq/sBTEb2kCc4KR9ODHrK8YUTGaCpanQIaxeenyhBLzCwsgXBwWp
	kyvAZlbemmmZGh93B236Oyg0bpYTNe3Zgqqs1/Mvy5EWXMVs7l5cna5qR5BRbTVW+ElHYXztZGK
	wpu5QUBgLeg3JeGyY3oVCgmwxxSWugUTBCWXTijmoBRof/C28mxYCK3dRPpUQeXsm01sS/5WR9e
	lSpObPtW8QmdO95KDgtFiRW67cj1gdVvkVAjh/C4wXR+7fLjGGi5aJZCV7XVrSRWjvh7dWhXvhL
	ip6NbWCOt1LdRe0KFwZAE363Zj0oQAGVhUSAsQytlBObKpYzCAzlOkyM/ydSmWoH2NFuZxQ1Rnj
	1R2esey5G9LuT9EZeK/SEyPE7ySUNWG0GFJTchi0jJJbqUjSQtj3LUQnONb/0Xym7tXb5ZPIXpR
	pHlIgN+YodarxMWKv+yN1yT02zSxr/ML31g==
X-Received: by 2002:a17:906:7f8f:b0:c55:4eec:57e4 with SMTP id a640c23a62f3a-c5639caf76amr4358066b.24.1797255843217;
        Mon, 14 Dec 2026 05:44:03 -0800 (PST)
Received: from smtpclient.apple (wlan-197237.nbw.tue.nl. [131.155.197.237])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5601807377sm178876966b.78.2026.12.14.05.44.02
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 14 Dec 2026 05:44:02 -0800 (PST)
From: Michail Andreas Michalopoulos <mike.michalo@gmail.com>
X-Google-Original-From: Michail Andreas Michalopoulos <Mike.michalo@gmail.com>
Content-Type: text/plain;
	charset=us-ascii
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3864.700.51.1.1\))
Subject: Re: [PATCH v4] ksmbd: support SMB2 quotas through mountd
In-Reply-To: <20261214113227.57080-1-linkinjeon@kernel.org>
Date: Mon, 14 Dec 2026 14:43:51 +0100
Cc: linux-cifs@vger.kernel.org,
 senozhatsky@chromium.org,
 tom@talpey.com,
 atteh.mailbox@gmail.com,
 chenxiaosong@chenxiaosong.com,
 chenxiaosong@kylinos.cn,
 icb@fastmail.org,
 wangzhaolong633@gmail.com
Content-Transfer-Encoding: 7bit
Message-Id: <BAA315FE-DB7B-4367-91AE-6DEAD8D794DB@gmail.com>
References: <20261214113227.57080-1-linkinjeon@kernel.org>
To: Namjae Jeon <linkinjeon@kernel.org>
X-Mailer: Apple Mail (2.3864.700.51.1.1)

Hi Namjae!


I tested the credential part of v4 (the smb_common.c and
ksmbd_vfs_write() hunks plus the COPYCHUNK and duplicate-extents
overrides) on ksmbd-for-next 1779a66b47d8. The full patch doesn't apply
there, so I applied those hunks on their own. Setup: ext4 with user
quotas, 10 MiB block and 40 inode limits, as a non-root SMB user.

SMB2 WRITE, allocation and file creation stop at the limits, and
server-side copy and duplicate extents no longer go past them. Without
the patch, all of these went over. An smbtorture subset gives the same
results as without the patch, and there are no warnings in dmesg (KASAN
and lockdep build).

I didn't test the quota query/set path through mountd.

A few comments:

> -	if (!uid_eq(cred->fsuid, GLOBAL_ROOT_UID))
> +	if (!uid_eq(cred->fsuid, GLOBAL_ROOT_UID)) {
>  		cred->cap_effective = cap_drop_fs_set(cred->cap_effective);
> +		cap_lower(cred->cap_effective, CAP_SYS_RESOURCE);
> +	}

1. Could this hunk, the ksmbd_vfs_write() override and the COPYCHUNK
   and duplicate-extents overrides go in as a separate patch before
   the quota feature? They change behaviour for every non-root write,
   whether or not mountd supports quotas, so on their own they're
   easier to review and bisect. Just a thought.

> +	saved_cred = override_creds(filp->f_cred);
>  	err = kernel_write(filp, buf, count, pos);
> +	revert_creds(saved_cred);

2. Minor: the vfs_fsync_range() for write-through further down still
   runs with the worker's credentials. It shouldn't matter for quota, but
   covering both calls would keep the write path consistent.

> +	    req->CreateContextsOffset || req->CreateContextsLength) {
> +		rc = -EOPNOTSUPP;
> +		goto out;
> +	}

3. Do Windows clients send create contexts (MxAc, QFid) when they open
   $Extend\$Quota? If they do, they'd get STATUS_NOT_SUPPORTED here.
   Ignoring contexts that don't apply to a quota handle might be safer
   than failing the open.

> +		if (!ksmbd_ipc_quota_probe(work))
> +			attrs |= FILE_VOLUME_QUOTAS;

4. FS_ATTRIBUTE_INFORMATION now waits for the probe. With a slow
   daemon, each query can take up to KSMBD_QUOTA_PROBE_TIMEOUT (2s),
   and a timeout is cached for only one second, so the delay comes
   back about every second. cifs.ko sends this query at mount time.
   Could this report the cached result and refresh it in the
   background, or cache timeouts for longer?


Thanks, 

Michalis
