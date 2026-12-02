Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796176843;
	b=eGBGLCnCjQdRpoLTql/zsgpia772kwHxicEc4K9uCgL5Bf+MWFyLAaWXXDfLmjlF6z3j
	 KBUeSh0wmso8pxyo8SJitbJHYbfZ0SDpGM1SS3E1MJXTUUFm2JxpWdUgLFdy7pJ5yN8K+
	 rzWQch6uMlatumGnHCsW/l66Kcf6Dmyl7RcV8akFUhZqTiiQLgstokCBqGpVIo2daV80k
	 adTenA/jfbvEpGoC+rD1V5d7sKKRiZ77DxN8VJTIhOPEoRBCxhugysn8yVREg00owcyr5
	 M8xQnqdff3sOi6Gjlaq8SwCjkJwMLK2CQImxqWnaPER7h4Ik4376vDbztiyUrhHM7/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796176843;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:From:To:Cc:References:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=s34hRf1bMIeR+YuWytZzXJBKltm+mjkbB8+NLoJWKQI=;
	b=nRg5jktg2osYSy2kHWpg40lI5ZcanfO9B+jRY7IhA67MS1w10OZE+hpliU3Wkx3tuFbb
	 GgEd86x8le1BUxg6ExXh8d8x1MxEYpclfTv+JTjIE0+fYyvFUodzjjm9NAK7a1dbK6wLH
	 FiwuM6DLIFB2L/jFCkDe/QNY4xbYZkcTXc44dBDJqEHvabc9v8pRnf8jSVDxQpMIKQoBI
	 pEc34ObTSHOP7DkT/6yTrwGRKO8Z2wFTRvqY3AtbFC9q5tIkIwU6UAWLRIgGrCLL2XNbG
	 pYRA8ds5h6YF5pRA0bSIp5zg7VxDIGEFblladR6o0XClDIkkHT5cH0oz63OvuUIdTjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chenxiaosong.com;
	spf=pass smtp.mailfrom=chenxiaosong.com;
	dkim=pass header.d=chenxiaosong.com header.i=@chenxiaosong.com header.a=rsa-sha256 header.s=key1 header.b=XMd5ZuzH;
	arc=none smtp.remote-ip=91.218.175.195
Received: from mta0.migadu.com (out-195.mta0.migadu.com [91.218.175.195])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80E59606A31A
	for <linux-cifs@vger.kernel.org>; Wed,  2 Dec 2026 02:00:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80E59606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chenxiaosong.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chenxiaosong.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=chenxiaosong.com header.i=@chenxiaosong.com header.a=rsa-sha256 header.s=key1 header.b=XMd5ZuzH
X-Envelope-To: linux-cifs@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=phOonIryYbBp6RXevp6dahgRok4oWuaUoD7hlrdiv00=;
 c=simple/simple; d=chenxiaosong.com;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796176839; v=1; x=1796781639;
 b=XMd5ZuzHHQE5bJC42hf0h7gePqtd9vPIgdy4lG72EJ7rzykt0sl7pveJUc7v3KvqUPGrrm8f
 5RQGrAVCLdks9sRR+9Ueh9UmmH9zOpLKR0HO5mKL/2sJ9A579toAvwg0pcnbGBv5/HcGsHXAdtY
 lC2FKhdP3NOXkpw5Tad5gcqMNmJGgbd/I8AQL5c1syu9VqLPqnVFv8Qe3HHXahSgswW66bkAHK7
 NIVAtNdQAub88/6l8db88lwoSJiEpvrEWT61vnGTBuTz0CTScnD81n/yUsToLc7FTYuwP4N9M7s
 56FGcNQl7rxFcrKUPZwRZqLGghbqaiqvVNT/CmWEqQSaw==
X-Envelope-To: linux-cifs@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id dd3b9384d4cbc02a;
	Wed, 02 Dec 2026 02:00:36 +0000
X-Mizu-Trace-ID: dd3b9384d4cbc02a
X-Migadu-Flow: FLOW_OUT
Message-ID: <a883d6b8-3d79-467b-a2cf-f6f9784274f1@chenxiaosong.com>
Date: Wed, 2 Dec 2026 10:00:33 +0800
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
Subject: Re: [PATCH v2 0/2] ksmbd: fix delete-on-close of named streams
From: ChenXiaoSong <chenxiaosong@chenxiaosong.com>
To: Ian Bridges <icb@fastmail.org>, linkinjeon@kernel.org
Cc: senozhatsky@chromium.org, tom@talpey.com, gael.blivet@gmail.com,
 linux-cifs@vger.kernel.org
References: <20261202012941.2332340-1-icb@fastmail.org>
 <ec46c9db-2ef3-4fa2-9738-e9cf8611bd61@chenxiaosong.com>
Content-Language: en-US
In-Reply-To: <ec46c9db-2ef3-4fa2-9738-e9cf8611bd61@chenxiaosong.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Perhaps we can add these test cases to xfstests or smbtorture.

On 12/2/26 09:43, ChenXiaoSong wrote:
> Could you share your functional test scripts?
> 
> On 12/2/26 09:29, Ian Bridges wrote:
>> Scripts
>> opened several handles of a stream, marked it by delete-on-close or by
>> FileDispositionInformation, and closed the handles in different orders,
>> also as a user who cannot write the file. The marked stream was removed
>> only at its last close, and a new open of it failed with
>> STATUS_DELETE_PENDING. On the base the stream was removed at the first
>> close, and a READ on another handle failed with STATUS_FILE_CLOSED.
>> Test delays held opens and closes in the race windows, and the stream
>> was still removed only at its last close. With patch 1 alone, every
>> test gave the same results as on the base.
> 

-- 
ChenXiaoSong <chenxiaosong@chenxiaosong.com>
Chinese Homepage: https://chenxiaosong.com
English Homepage: https://chenxiaosong.com/en

