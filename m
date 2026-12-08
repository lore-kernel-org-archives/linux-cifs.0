Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.187
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796738659;
	b=XwES7juCfuyHdmqo2EbYeH/foZYMyhoBlWCeRv/vqWNFHi7SoQNtDbvOX3W2wRIp+p5g
	 H1qke20Df/0V1nfAIp26yobsf3FR3XL878HUadymdZYtEvvXTiSx9Ki7rjuuvJ9O50CTF
	 S5uQs5VgzTQ0KClJ0Km6MnARgAzRv/85fKXIhqdo1HeabzOaG5VJQwSXQOKve8rcNtDgG
	 eHm3uI835xuod5lMhxUb4BRpUWC2tIyrkQ9jly1k9tnglR42TYpOCpPuz/BEqAx1FYeAO
	 rSQCfBQ0xJV378NbB91QYUhHzNY2pOu5TJyyJdolXLZeQwjw+RkU9RMj+AJi369pQtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796738659;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=jyc0SNJOXAgmhh7cYT+9vLl1ruvTU9VD9REFj7TwBtE=;
	b=tlw7+EFRbPfy2FdSe208RTNXvtpD44SplYrhMQ7mP60Evc2mmnAtKeyzs68UAktZBPFP
	 IWt5dMfREUOqsIZ1ixWglLDUU9fU/vQ4lKvehcMvhlgDzbvQTp4et8jDANdxLeFv58aHF
	 p2AzAM0l79InAyfwhJP5kYqJ9wYZhEYH3j01FOC4BVft6XvcjhcjDUP0N1BJOASU7hStP
	 aFuPSqlKPxYpuvSR8i3iApWWjVESYJkW1MIZltxhr1wEoyyDQSyEKICqZ6Zbfn2y4XtvM
	 FrVzE81pFPgMxTUrE8e6NIa8Yvq3XT2+bTST16vE2CxQyh9jQ7AG1BynIwx8eqx/bFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chenxiaosong.com;
	spf=pass smtp.mailfrom=chenxiaosong.com;
	dkim=pass header.d=chenxiaosong.com header.i=@chenxiaosong.com header.a=rsa-sha256 header.s=key1 header.b=Zl7yoLky;
	arc=none smtp.remote-ip=95.215.58.187
Received: from mta1.migadu.com (out-187.mta1.migadu.com [95.215.58.187])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC67D606A31D
	for <linux-cifs@vger.kernel.org>; Tue,  8 Dec 2026 14:04:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC67D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chenxiaosong.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chenxiaosong.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=chenxiaosong.com header.i=@chenxiaosong.com header.a=rsa-sha256 header.s=key1 header.b=Zl7yoLky
X-Envelope-To: linux-cifs@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=Wy2h0LmNP6qHSoawe4kesAkcJ7tOn9Y9eJGmczHA/wg=;
 c=simple/simple; d=chenxiaosong.com;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796738653; v=1; x=1797343453;
 b=Zl7yoLkyJckeE2K8vyyvTbxMrin4ouBVqsqVzYI425935OeNJkS8jkzAV2E9yeW5pcAt+BQn
 3L6YEcfb2IpVOfs7RhsxiUtJmTFGEcvRFDqLLDJUSofxQVZnBJlYTtimSq6Oj2bSAaWlrl+JKmi
 eqAkHB1i+fTQSRwEbO7zF3xDwfvIdGrDbeOGfq8H3TCtXf6Cln1dBXpOkrftcTuNXcBWUKDvv21
 NENSuQ5p3zIQEsgoeZSVD2kN0P/rSWhWnCdL/2NrHQTwwz8qlLddF/grYiqJyIgSR/rN8F5Z3/h
 RLy0c8e9eO0TapFkj9exUmtdRLoDtRRGmBC7miS3Pyqpg==
X-Envelope-To: linux-cifs@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id a87dd20b7fb47a74;
	Tue, 08 Dec 2026 14:04:11 +0000
X-Mizu-Trace-ID: a87dd20b7fb47a74
X-Migadu-Flow: FLOW_OUT
Message-ID: <c583c715-2e60-4222-9de8-c38ddd63a10f@chenxiaosong.com>
Date: Tue, 8 Dec 2026 22:04:08 +0800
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
To: Huiwen He <huiwen.he@linux.dev>, linkinjeon@kernel.org
Cc: linux-cifs@vger.kernel.org, senozhatsky@chromium.org, tom@talpey.com
References: <20261208070059.3814645-1-huiwen.he@linux.dev>
 <20261208070442.3815202-3-huiwen.he@linux.dev>
 <5de62701-e003-4b33-a903-d5e3496f90dc@chenxiaosong.com>
Content-Language: en-US
From: ChenXiaoSong <chenxiaosong@chenxiaosong.com>
In-Reply-To: <5de62701-e003-4b33-a903-d5e3496f90dc@chenxiaosong.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

For `FILE_ALL_INFORMATION`, we can't get a smaller `bound` for now. 
Since FILE_ALL_INFORMATION converts the full pathname to UTF-16 directly 
in the response buffer:
```
get_file_all_info()
{
	...
	if (buf_free_len < (filename_len + 1) * 2)
	...
	conv_len = smbConvertToUTF16(...);
	conv_len *= 2;
	file_info->FileNameLength = cpu_to_le32(conv_len);
	rsp->OutputBufferLength =
		cpu_to_le32(sizeof(struct smb2_file_all_info) + conv_len - 1);
}
```

But we can apply the same optimization to FILE_ALL_INFORMATION once the 
handler writes only the UTF-16 prefix that fits and still reports the 
full pathname length in FileNameLength.

On 12/8/26 21:28, ChenXiaoSong wrote:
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

-- 
ChenXiaoSong <chenxiaosong@chenxiaosong.com>
Chinese Homepage: https://chenxiaosong.com
English Homepage: https://chenxiaosong.com/en

