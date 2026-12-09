Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.251
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796799629;
	b=h8kiR/9fNZLDs/IUpZnp12BdYTklwevETHB87oFQlcApYiXeMsyPdh1pxZKcPq8j6yNo
	 Vkm3Eb9xfT7TvW8QSRh/L1y66kYW5zMQ4JjF0HGC6YhYcvPQmhvhJ06cuVk1mjOcTRKxD
	 mhmFeS4Xt+Tg3TFnxw0YNnRhGxbzNA4/9ntuI6/KnRZOwoAchTZXcrnXw1IqGvX5cmiFC
	 NlnmpLrY1dfc6JDCCxQ14LhN/7EWYcNdTrg5M/QLFaZZXggVxM/JzjW+BJt/G55vimDBT
	 Jt4rU9RdC5E3XkukiSEFJxOYnM/TC13XSQE+cJyat2HJzFa7u9Pts1u5e+1lsvTiqUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796799629;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=H6mQN+qzJWcwPLjxJob/U8U1bm//j2BC0lk6LAQpnKc=;
	b=g6itefHdtwrXuFCU0UK9ptukS3e3yIOCzlTSqijqdpcH/nZK89sQaU4HqSe4voNR2nVJ
	 Lqsse9vSxSnJokQjmsKlrgNarOCI8Imwgm45pFMTvugz9zvxjUDUPtTHwbMffxG+KgpRA
	 d941VoEPomz1tfK7aCPiM0ycWQzKVADf1827tmQasjQqYOd5LnZIfU66u4f4DdUmVrFdR
	 Cajw4Nk/k6HR1ljJ98ASrg/TAPUI6xp9uXqUt3QtJfnytUpAkbGSYCFnsX/9ao/Mn+ExC
	 KQ7Jtc7IOLs9fsrlrDBNI5gxvw5R8zO0eHrfYZoaUZ+YiRY2X3yhFEmJ54CwGjpMMew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=IkUD72se;
	arc=none smtp.remote-ip=95.215.58.251
Received: from mta1.migadu.com (out-251.mta1.migadu.com [95.215.58.251])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E41A606A31D
	for <linux-cifs@vger.kernel.org>; Wed,  9 Dec 2026 07:00:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E41A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=IkUD72se
X-Envelope-To: linux-cifs@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=drWgwqisF1eXbRBcn/9+JW6NKooDJH+D0fMDZyOXT4s=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796799626; v=1; x=1797404426;
 b=IkUD72sePB5cZOBZfi5gSo4K0RBrcEXMJwHx9hXTYYgwL0346HQCWbGezi0CvSIcIn6qupFV
 K3VR7efxZsB5PDA2YDnwV5W6H65gBZ8IexH3MyzU5sFpar/Hcl/EbMJQq7rWgwN4rsIlfs/lTNV
 Uc+RWDMsSLgvS9Gsr6vN/Sd0=
X-Envelope-To: linux-cifs@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 81ba5bd444eed029;
	Wed, 09 Dec 2026 07:00:25 +0000
X-Mizu-Trace-ID: 81ba5bd444eed029
X-Migadu-Flow: FLOW_OUT
Message-ID: <d0673952-b27e-40c7-a770-53dae0ae1c1b@linux.dev>
Date: Wed, 9 Dec 2026 15:00:21 +0800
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
Subject: Re: [PATCH 3/3] ksmbd: shrink reply buffers for FILE_ALL_INFORMATION
 and POSIX queries
To: ChenXiaoSong <chenxiaosong@chenxiaosong.com>, linkinjeon@kernel.org
Cc: linux-cifs@vger.kernel.org, senozhatsky@chromium.org, tom@talpey.com
References: <20261208070059.3814645-1-huiwen.he@linux.dev>
 <20261208070442.3815202-3-huiwen.he@linux.dev>
 <5de62701-e003-4b33-a903-d5e3496f90dc@chenxiaosong.com>
Content-Language: en-US
From: hehuiwen <huiwen.he@linux.dev>
In-Reply-To: <5de62701-e003-4b33-a903-d5e3496f90dc@chenxiaosong.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Thanks for the suggestion. Most of the speedup from patch 3 comes
from shrinking the compound reply buffer from over 4 MiB to ~9 KiB,
so kmalloc() can satisfy the allocation and kvzalloc() no longer
falls back to vmalloc().

Although shrinking it further to ~2 KiB (when OutputBufferLength <= 1 
KiB) did not show a noticeable speedup in my rsync tests, it does
reduce memory usage. I will update this in v2.

Thanks,
Huiwen

在 2026/12/8 21:28, ChenXiaoSong 写道:
> For `SMB_FIND_FILE_POSIX_INFO`, we can get a smaller `bound`:
> 
>      size_t hdr_len = offsetof(struct smb2_query_info_rsp, Buffer);
>      bound = smb2_query_info_rsp_bound(req->InfoType, req->FileInfoClass);
>      bound = hdr_len + min_t(size_t, bound - hdr_len, le32_to_cpu(req- 
>  >OutputBufferLength));
> 
> Since SMB_FIND_FILE_POSIX_INFO converts the pathname in a temporary 
> buffer and only copies it into the response buffer after checking 
> `name_bytes > max_len - fixed_len`:
> ```
> find_file_posix_info()
> {
>      ...
>      if (name_bytes > max_len - fixed_len)
>      ...
>      if (!name_iov->iov_base) {
>          memcpy(&file_info->Sids[36], utf16_name, name_bytes);
>          kfree(utf16_name);
>      }
>      ...
> }
> ```
> 
> On 12/8/26 15:04, Huiwen He wrote:
>> @@ -988,6 +1017,15 @@ static size_t smb2_chained_rsp_bound(const 
>> struct smb_version_values *vals,
>>       case SMB2_CLOSE:
>>           *req_size = sizeof(struct smb2_close_req);
>>           break;
>> +    case SMB2_QUERY_INFO: {
>> +        const struct smb2_query_info_req *req = (const void *)hdr;
>> +
>> +        *req_size = sizeof(*req);
>> +        if (len < *req_size)
>> +            return 0;
>> +        bound = smb2_query_info_rsp_bound(req->InfoType, req- 
>> >FileInfoClass);
>> +        return bound ? max(min_payload, bound) : 0;
>> +    }
> 

