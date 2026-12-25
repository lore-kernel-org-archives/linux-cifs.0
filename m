Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798176874;
	b=D/rz+MrSc0+tYW4BgSqwWt+Lsdtc+dDR64FWNzh8GV2JptwhPHK4LZoCYogb5ZnefQz1
	 mYBYEeC/+eLQ7bpRM3Qy1u8vp3OBCABvcOBvt3f1Ri3U9Y3VMg4TuHWLiz7wgfm/HCnJ3
	 moE+T4AmWzecYI9Q0oK6//MjMw2bsPkKT4wIFJopqzG7/O6xDjogekkVyJNsg+Mhg6R0k
	 SrNX6kA5RSDOPzRHPahf6ib9Tc4mRu9oAXCi7RR/YH0xWXUBnHnssZwkMqrnzOGZWiJDB
	 nW/Q5dJffUNjnjKsPfP/HLGTqgPr9TM6QTnLK8o6vWshmld3yZRHSFaXDggSUe9WQWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798176874;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=waScdm8rb3FcDqcyRN/fmcD3lRI/OPLWsi79PmoowGI=;
	b=bTFrhoVHxfnZirLTsmkaJ9zm4TfWDkCuSo9qVq6lqBPSJbirkw/Q6x/SOOYHUcgqpMvX
	 pcXAAZ3Q49RyT+md+qzo9aYt5TY1HBjjXcBfhhmQgAWCKEq9EdzbCrlAvysBt4wvLpIhQ
	 odnGXfrcCBX/7BT+jqPR4aEvOjEIQ8LJfTMY1Of77C8BeFS21xGOPuDV6Bfzpua86IE2t
	 vCFXtiAGoJrPb4Ch0f85/bCLFDag/kCC0zPQgyZ2s4/KBHBODLi39c+xq8ong6X7T/qIQ
	 1k3R/QO5T3bvVG6boGSCBpmM4rygvpeEwu/oF/rakazvn5a8/h1WwUcfmSKxrsXC/EA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chenxiaosong.com;
	spf=pass smtp.mailfrom=chenxiaosong.com;
	dkim=pass header.d=chenxiaosong.com header.i=@chenxiaosong.com header.a=rsa-sha256 header.s=key1 header.b=viR3PL6y;
	arc=none smtp.remote-ip=95.215.58.55
Received: from out-55.mta1.migadu.com (out-55.mta1.migadu.com [95.215.58.55])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08B32606A31A
	for <linux-cifs@vger.kernel.org>; Fri, 25 Dec 2026 05:34:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08B32606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chenxiaosong.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chenxiaosong.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=chenxiaosong.com header.i=@chenxiaosong.com header.a=rsa-sha256 header.s=key1 header.b=viR3PL6y
X-Envelope-To: linux-cifs@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=Nz3E2uAM3ik9BrY+pLdo1wP8HEapHowdAR+f1GE5E/s=;
 c=simple/simple; d=chenxiaosong.com;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798176870; v=1; x=1798781670;
 b=viR3PL6yzOBS9Wm67wSPW0wxfBgb1ZVAZ71bFwE2bseCYoYWUs9Vyo/Qmk4YaB2TUKWCtPv6
 +r4xHvYUYHNEHvNHxorUjalg2TZ8oc7O5mZDfnyqZJv2IpuE+PxxHlR+/ME1ayfFVxonNgrSBZY
 WYe1TLwyXeSQnaAElN5JPpZO9iKBcqIMFgA4w7gYzYUFOG1VCwZ+5u7crAIoieGiXnZgoiDxwL5
 sIS1ZXkv2KB+6Lz7zwgzftajsBEGfo4qjGR4i1aMQLt3705JhFNZWAVZZgILz8PsBreCiLvozCo
 lVdpZ7wBRTbi+9vS2IXzB+U0aNn6DQ0rUjTUzlGV4UHzQ==
X-Envelope-To: linux-cifs@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id db74835abde1fe49;
	Fri, 25 Dec 2026 05:34:29 +0000
X-Mizu-Trace-ID: db74835abde1fe49
X-Migadu-Flow: FLOW_OUT
Message-ID: <783dfc29-1923-4e7c-90fa-649a60cbcea2@chenxiaosong.com>
Date: Fri, 25 Dec 2026 13:34:23 +0800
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
Subject: Re: [PATCH 2/2] smb/client: resume cached directory scans without
 serializing readers
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: pc@manguebit.org, ronniesahlberg@gmail.com, sprasad@microsoft.com,
 tom@talpey.com, bharathsm@microsoft.com, metze@samba.org,
 linux-cifs@vger.kernel.org, ChenXiaoSong <chenxiaosong@kylinos.cn>
References: <20261220160625.818529-1-chenxiaosong@chenxiaosong.com>
 <20261220160625.818529-3-chenxiaosong@chenxiaosong.com>
 <CAKYAXd_Db5qaw1_EopX-Xqf0YmFZv6K=Z_PQw8BEEgGxFEwg1Q@mail.gmail.com>
Content-Language: en-US
From: ChenXiaoSong <chenxiaosong@chenxiaosong.com>
In-Reply-To: <CAKYAXd_Db5qaw1_EopX-Xqf0YmFZv6K=Z_PQw8BEEgGxFEwg1Q@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Yes, I will fix this. Thanks for your suggestion.

On 12/24/26 10:31, Namjae Jeon wrote:
> __cifs_do_create() can invalidate the cache while
> index_cached_dirents() builds the index. Then cde->is_valid = 1 can
> mark the stale cache as valid again. The next readdir() can return the
> old list without the newly created file.
> Thanks for the patch.

-- 
ChenXiaoSong <chenxiaosong@chenxiaosong.com>
Chinese Homepage: https://chenxiaosong.com
English Homepage: https://chenxiaosong.com/en

