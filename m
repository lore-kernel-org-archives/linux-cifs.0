Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.189
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798506597;
	b=fX+T4/UwLVN+8M9RUi4ClfmjJUz3Dwl7I5DrTj/BeXMgMJ/wPJImSpUWJSnWMvVmz3kP
	 y1r0qlOx4LIROXPdwxuE0Q936Q3DXF36ngCJ1Xm0BypD1BAgNSOgN5wt4BYl2inHdV85o
	 cvqEKNjPbOMDOSeUeJBcgH2CgfEcp5V870HrbM1lRb1lyL2Yr7JUN+fF8h/ILd0uxPhrb
	 KfARNywO9wqdE+0xv4LjepjeKRTkE4sBcEMTNmkuPi1VWTWdPzThwKSU57vW96B827sAD
	 43Z0iRoT02ZPB8lX2ame6WLv0LRQHi/0ontZZ5rrf5yQCOGgl7B4s1lqloynOm2bVGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798506597;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=N562swIDzQn0ipMr2AyQiak4xahzFOu9la25LU3x6Jk=;
	b=ZllJYP8HrtLQhGptLuf2nqxss/CG0ZRxzAVgBnh5WV3k8ruz1W+P432tqTPBTGiwolKA
	 OSoEWz2zVNko3Li3n6KHWiF2axGsRWWyY1A4hUybTcpJEdzFLf8uaVor8c0s7sRuwbXBj
	 7D3nJqGQcT0IHVxBSYqJUOeSBYXJHZLlbQWB0FSxhSVQvl3hrje2/PumPk8oDRWqmXpLj
	 j6FCkKLXzqawzdDssqOeG1s6MHzrW+txKlRpIO+DZX8uxgIcA15T3Vc+L5jL7VRI12Sxf
	 3n2mwjtfOXHInvRZURNsdCOZz1I84R7XbbFNMJxx66HXTBKDFLRRZYjxmQ9TLu/zlAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chenxiaosong.com;
	spf=pass smtp.mailfrom=chenxiaosong.com;
	dkim=pass header.d=chenxiaosong.com header.i=@chenxiaosong.com header.a=rsa-sha256 header.s=key1 header.b=LfGItv6P;
	arc=none smtp.remote-ip=91.218.175.189
Received: from out-189.mta0.migadu.com (out-189.mta0.migadu.com [91.218.175.189])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9527D606A31F
	for <linux-cifs@vger.kernel.org>; Tue, 29 Dec 2026 01:09:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9527D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chenxiaosong.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chenxiaosong.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=chenxiaosong.com header.i=@chenxiaosong.com header.a=rsa-sha256 header.s=key1 header.b=LfGItv6P
X-Envelope-To: linux-cifs@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=Ex2AerZZWk1OLwwPQcLU5SuMHATGd4mzXMzI8fclSb0=;
 c=simple/simple; d=chenxiaosong.com;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798506593; v=1; x=1799111393;
 b=LfGItv6PUsazywrdQJtNp8G+X/YgN+ei1Xb2KGjPhyHwIjH8OYGw95seLIcgZtSCX1iSCu/o
 YAE3q2wNVA6JDneEv9gmLXjQdl3OPfn1FbgFpIAUhvKrP/EGqk0I++A46yP5+yma6phn240aIKj
 2qqwYN3UKdoylD7akx0pKyQGSHe1WoYBfaM83SlfTrkFi/fgh1XRahqs8HP6iz8HSb5I/CCadbU
 Sa9nS3Qumvp/UYmZOZKT748sHagxE0IaKtqdn9qvCM3uGPDipkpySfmUtOqxsVauJxgWzlhidvE
 MzKTv9DwEIQZX4dzitR4dDsAVI4ax3/eIu/qcXhNR8DSA==
X-Envelope-To: linux-cifs@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 0d261cfa70d153df;
	Tue, 29 Dec 2026 01:09:52 +0000
X-Mizu-Trace-ID: 0d261cfa70d153df
X-Migadu-Flow: FLOW_OUT
Message-ID: <a1b013fe-5cfe-4c1d-8557-43c121587dcf@chenxiaosong.com>
Date: Tue, 29 Dec 2026 09:09:49 +0800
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
Subject: Re: [RFC PATCH v2 00/17] smb/server: optimize SMB2 reply buffer
 sizing
To: Ian Bridges <icb@fastmail.org>
Cc: linkinjeon@kernel.org, tom@talpey.com, senozhatsky@chromium.org,
 ChenXiaoSong <chenxiaosong@kylinos.cn>, linux-cifs@vger.kernel.org
References: <20261219063408.660226-1-chenxiaosong@chenxiaosong.com>
 <20261229000118.112920-1-icb@fastmail.org>
Content-Language: en-US
From: ChenXiaoSong <chenxiaosong@chenxiaosong.com>
In-Reply-To: <20261229000118.112920-1-icb@fastmail.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Thanks for your review. I will fix these issues.

On 12/29/26 08:01, Ian Bridges wrote:
> Hi ChenXiaoSong,
> 
> I tested ksmbd with and without the series. I have replied to 2/17, 6/17,
> 12/17, 13/17, 15/17, 16/17 and 17/17 with my points on each patch.
> 
> I can also reproduce the points that Sashiko raised on 12/17 and 15/17.
> They are covered in my replies to those patches.
> 
> One point is about several patches, mainly 1/17, 4/17, 8/17 and 10/17.
> 
> The sizing helpers repeat some rules. Four cases of smb2_rsp_bound() have
> the same length check and the same max() with min_payload.
> smb2_query_info_rsp_bound() computes min_payload again, although its only
> caller applies it. The header plus the smaller of the requested and the
> allowed length is written out in three functions.
> 
> smb2_allocate_rsp_buf() also has its own list of commands to size, and
> both callers turn a bound of 0 into the largest buffer. Could
> smb2_rsp_bound() check the length and apply min_payload once for all
> commands, and return min_payload for a standalone command that it does not
> know? The list and the special case for 0 in smb2_allocate_rsp_buf() can
> then go. Truncated IOCTL and QUERY_DIRECTORY requests also get the small
> buffer this way.
> 
> Thanks,
> Ian

-- 
ChenXiaoSong <chenxiaosong@chenxiaosong.com>
Chinese Homepage: https://chenxiaosong.com
English Homepage: https://chenxiaosong.com/en

