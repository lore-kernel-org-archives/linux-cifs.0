Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797217484;
	b=ZzFB71Bqfq0h0CWutItcGi4SJ/xD3oX3qGNeqz0jHmBCUaHa3K2C6MbJlSlzO1nkbez8
	 WBxrZsTq58ExLvmC3LI8QvMRxlDNIEKgxBs2D6TR8Uyox9RgyTZoWIV8IyytbWBI1kVDf
	 /roGvCOmFKF2vY2Z5CCqjmXl5Khcc17xqTs1sQqip1g8/LaPDVIBcejK3G/5coDzGtD4i
	 A6cNW+Qf6FkVGcupsg6hPAMKzAGs0/TeiS6Drmpsmv7A11brWFFPwEFaBFbMSxLjrqcYs
	 jOBHC8CRMyPgjIP+1wB0xprOYy2tHkdrROEB53dKsZCqR7R2gYu1igb7ps5lV58TDGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797217484;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=BhUxQJcS/g8uiRRs7Ux1jBX5edgYvOvRK8SCO65niKc=;
	b=m4Sq29XpQO/nP4Fzkj+Ln3k9ov92J+JzbsG5BvI1wqh7GYqhIcLaADgN1lkp1vNioYbs
	 KJafAN+Z2r1T0kmRwa9JzG4KeLzlTvGCNvyRjqDDlNYyiKduLzo5+yU0sUduVrQRsLCHV
	 9u0UWRDb8CSWQJ5bFVGhtkMxF99ep+smcYrGYSnRyKgidSfJ2w2syddgE09zR8GF7U2pw
	 NzR5+NrHZoJZ9p5LzrEj2rdFuuu0mrGnNqfr5OyGjKm4vLNkOMejNSWYGNwO3dXOGRwCe
	 d2R3JUwMDsZ98hQ6/kR1pebktKtI5h9Oyd8PpSdcL98cRlVKEh5XrDS7ugq/CddwIPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chenxiaosong.com;
	spf=pass smtp.mailfrom=chenxiaosong.com;
	dkim=pass header.d=chenxiaosong.com header.i=@chenxiaosong.com header.a=rsa-sha256 header.s=key1 header.b=tKAQco9M;
	arc=none smtp.remote-ip=95.215.58.41
Received: from mta1.migadu.com (out-41.mta1.migadu.com [95.215.58.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86EFD606A31D
	for <linux-cifs@vger.kernel.org>; Mon, 14 Dec 2026 03:04:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86EFD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chenxiaosong.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chenxiaosong.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=chenxiaosong.com header.i=@chenxiaosong.com header.a=rsa-sha256 header.s=key1 header.b=tKAQco9M
X-Envelope-To: linux-cifs@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=jxCtN3T5aIi5S27ZRTrc9CEz5psADSZ+KKOa45ApCsY=;
 c=simple/simple; d=chenxiaosong.com;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797217480; v=1; x=1797822280;
 b=tKAQco9Mb8Gg+rrOm3URPBkfsZchk3SkRbB35M4EXjIsufeVbRpBn5e5FCpw1QIVpXxOwZIc
 5R82xSH+6moi4p1fMRzf3WnR7HYdMAWt1+iJYp478zrrDi4Lr8WPjSdANyGDG2KnR1FYOGUKHij
 kRQM3bgetAN/djHoPQwolALD8NTfzxYbEAKGQJXXwOLiB88CDoSVYzEAcuPBISujLd71MWlS88q
 UgIySfZU9PlNhn4O6mYTmSowUFOF2yW25UoJbNEX6TBGsOjpVgCAw515l0vsIu1jBVmqbtlF1EA
 ryDXMnUZzLkmxbakEgC2eO0iK3CPaQIjaTvoglUPXSEbw==
X-Envelope-To: linux-cifs@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id ed0fa9f09ce3957d;
	Mon, 14 Dec 2026 03:04:39 +0000
X-Mizu-Trace-ID: ed0fa9f09ce3957d
X-Migadu-Flow: FLOW_OUT
Message-ID: <957a7c5e-4fc8-43ef-bdc4-9e11f163636c@chenxiaosong.com>
Date: Mon, 14 Dec 2026 11:04:37 +0800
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
Subject: Re: [RFC PATCH 4/5] smb/server: limit stream information replies to
 the requested length
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: tom@talpey.com, senozhatsky@chromium.org, linux-cifs@vger.kernel.org,
 ChenXiaoSong <chenxiaosong@kylinos.cn>
References: <20261213083424.422715-1-chenxiaosong@chenxiaosong.com>
 <20261213083424.422715-5-chenxiaosong@chenxiaosong.com>
 <CAKYAXd9x_k7_Z6NjJ7iD4i9xEKVhWz1FivE7xU_bsB9=BWoP0A@mail.gmail.com>
Content-Language: en-US
From: ChenXiaoSong <chenxiaosong@chenxiaosong.com>
In-Reply-To: <CAKYAXd9x_k7_Z6NjJ7iD4i9xEKVhWz1FivE7xU_bsB9=BWoP0A@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Makes sense. I will make the changes. In the meantime, I will also send 
out the change notify patches as soon as possible.

On 12/14/26 09:52, Namjae Jeon wrote:
>> @@ -1186,7 +1195,7 @@ int smb2_allocate_rsp_buf(struct ksmbd_work *work)
>>                   * Leave room for the padding. kvzalloc() zeroes it.
>>                   */
>>                  pad_sz = ALIGN(sz - sizeof(__be32), 8) - (sz - sizeof(__be32));
>> -       } else if (cmd == SMB2_QUERY_DIRECTORY_HE || cmd == SMB2_IOCTL_HE) {
>> +       } else if (cmd == SMB2_QUERY_DIRECTORY_HE || cmd == SMB2_IOCTL_HE || stream_info) {
> Could we call smb2_rsp_bound() for QUERY_INFO requests in the common
> sizing path and remove stream_info? The helper already handles
> FILE_STREAM_INFORMATION, so this avoids checking the same class twice.

-- 
ChenXiaoSong <chenxiaosong@chenxiaosong.com>
Chinese Homepage: https://chenxiaosong.com
English Homepage: https://chenxiaosong.com/en

