Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798424180;
	b=KxG9IxCiIujjBjt4Bze9aa8rWSP/GFty76SwHqsLYkaecwTRdMl7RPmCwdTxYFQwa/3I
	 lkZ9x6exyOjaJJboJv7F8fd7hygPCeBKKpcrvRMDAB/kaEIPjO943R65ZFG37MYzNFxvn
	 M375pyoJjJ3QqQdqSUt6Z5dbQBKtX8DNviwxNVQhheDKOmXfjsEdc4XaMlgDl8bxT5lX3
	 LYEp4vxPqa9zLqIRiW9TdoJ7jv7xkW+/GrU7IlRmP06Zd6GBZ5QK3WCByVLWfnk4mVoN5
	 gOLKoVp9ZmAN0zu0Uypf146OwHrUajaAftpNueuwbiDr08yCXDK4bic6/1Xqbe8eBDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798424180;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=sHU2/IZvM325QYXZHWXLPPJOmgMamNQTCQtFXoR5dGQ=;
	b=F2VgFq4o2acqYli66f/ib3gxaAJRrequb/JJIk7luEXQ473xAQcH9Gq1nIf6mphwjw49
	 fQuf2jXedmA6M17Q/aYEIvnnlfllHsezUa8jv050Ht1KjZj8YLsgzvTVx9FlqC+UHDa+3
	 xm51F/YSvjn5dWG4EmYhCJWNuL8Q/6uWyyO8OKXKyJ8fEFYvpIbHdy7dSiOLwdz95XfzH
	 /5HwV+Z4oJBM2WinLfJs9bS+wa1hlHOR+LUTA3z6DR8QNcYNNQYFHWRKN1DOmFFJ+0NlY
	 NpWcYpWUKZDKtE36JkSZaHwsUY1tQavWNEouoIRnV/kXcIQMK4TODmR67sqIl+ze/Lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chenxiaosong.com;
	spf=pass smtp.mailfrom=chenxiaosong.com;
	dkim=pass header.d=chenxiaosong.com header.i=@chenxiaosong.com header.a=rsa-sha256 header.s=key1 header.b=GpoLpnmG;
	arc=none smtp.remote-ip=95.215.58.179
Received: from out-179.mta1.migadu.com (out-179.mta1.migadu.com [95.215.58.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F30FD606A31F
	for <linux-cifs@vger.kernel.org>; Mon, 28 Dec 2026 02:16:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F30FD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chenxiaosong.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chenxiaosong.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=chenxiaosong.com header.i=@chenxiaosong.com header.a=rsa-sha256 header.s=key1 header.b=GpoLpnmG
X-Envelope-To: linux-cifs@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=DcR0Kth9yR0JaCPojbfVtz2u6FOfuJgL91d9Kzx3qXs=;
 c=simple/simple; d=chenxiaosong.com;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798424176; v=1; x=1799028976;
 b=GpoLpnmGRO3i7DC73zpKYZD5PO0AmrCCRKr1ZiK/Ze2r+3Qr/x/wT8SCgjfjIM08vhjCr8Dc
 e3G4obGxhYgl69XryiNfta5HWXjf/pRaRwj1LDSqeD1mtHTNNkk2afFypkS7nKI4Y6KJp7LROnq
 8mPwED3CYCVoVA3MO6tznL0BBpnfXzMJnhVLaClB/U2JoidSiCCnrylUs8oiNNKZatrtvDb6xgv
 9Iow/YWLi8sdp12WkhujdDroBydTfKmBNHLNfNxydHxPqvdDhFJID9aMXvPiw9Jaa4zpUp7iwjg
 z6QWXnv6Shefuh3Fnge9msWzYzTOYmwjvYj5gSyrZh6mg==
X-Envelope-To: linux-cifs@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 2a88ff3d97a0e7cd;
	Mon, 28 Dec 2026 02:16:15 +0000
X-Mizu-Trace-ID: 2a88ff3d97a0e7cd
X-Migadu-Flow: FLOW_OUT
Message-ID: <ee709497-f8be-49c4-ab8b-4317bb6f3ecf@chenxiaosong.com>
Date: Mon, 28 Dec 2026 10:16:07 +0800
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
Subject: Re: [PATCH smb3-posix-extensions] FSA: allow rename over files with
 only POSIX opens
To: Ralph Boehme <slow@samba.org>, linkinjeon@kernel.org, pc@manguebit.org,
 tom@talpey.com, senozhatsky@chromium.org, Stefan Metzmacher
 <metze@samba.org>, ChenXiaoSong <chenxiaosong@kylinos.cn>
Cc: linux-cifs@vger.kernel.org, samba-technical@lists.samba.org
References: <20260805082018.309542-1-chenxiaosong@chenxiaosong.com>
 <20390239-0e72-40ee-95d5-1f6235ff8c46@samba.org>
 <47938248-0b4d-49c3-83b1-88b657f93543@chenxiaosong.com>
 <78984def-1448-4321-8320-1ea86935347d@chenxiaosong.com>
 <88e20bce-3c1f-4842-855d-e311d9a4164b@samba.org>
Content-Language: en-US
From: ChenXiaoSong <chenxiaosong@chenxiaosong.com>
In-Reply-To: <88e20bce-3c1f-4842-855d-e311d9a4164b@samba.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

OK, thanks for your work.

On 12/28/26 00:54, Ralph Boehme wrote:
> 
> there are more things to take care of for rename. I had some WIP patches 
> sitting in a local tree and was waiting for having more time to wrap 
> this up.
> 
> Current state is here:
> 
> <https://gitlab.com/smb3-posix-extensions/smb3-posix-extensions/-/ 
> merge_requests/12>
> 
> I would be hoping to finish this in the coming days, but I keep spotting 
> more subtle issues that need careful consideration.

-- 
ChenXiaoSong <chenxiaosong@chenxiaosong.com>
Chinese Homepage: https://chenxiaosong.com
English Homepage: https://chenxiaosong.com/en

