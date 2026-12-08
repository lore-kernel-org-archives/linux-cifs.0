Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.91
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796736532;
	b=P1ZkXxyLWlWScfs0CB0RWyCQZ36HFbjlaPFhh/CO2yc1f74besWA8skrQUTRmrqg840g
	 /TpqjoAITMlrDDxwdG0sMRic+UZ4rAfWYtCF48W5J2hWi5ZIKjuInai4q+XfuaFqRRGyS
	 V7YTaZ5rf/X0VAq/MDPVsOU/rNELdL68SxIl3KkTn3zJ2U/VCrgevIFMAe7k8T6eJvAKD
	 lJD3/U9K/hfBkOFCsO5ta1E+hrTp6808BwyyRH+Vuih5lONY/EaX9oxkEwt6dRHj9b7pi
	 C6QWf93PyM957x3CXbsZQfLGdIhxBztPzDpJFipQW1Nyj5WelcAE4UUIH9WlotZjl8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796736532;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=easvkBrsuXGL65iv57A/HwscgoWxoR00f/FNKgqzLOk=;
	b=RkhGrc1hOqIb5muTXizRoBzjzCh0iKGR2rmMemqoPWqFuiU1ELAveK7qML+TcB+RF5ms
	 sprrkm6Lzy2t0ddvf09i8I8KRqfasN1atHf7DT8vkHSGhcR9Pq6kDTV5gB20sCMEJ9j6T
	 OONqb4QKK0cd81nYM4uogvaP2YFVZ45oU8knKRjUjz4oySYlZGpTzrfmBEzZKb1hYrsA/
	 1gRBIn6QSdKYOvtLdH+dKX+W7MI34LO0wuMHF0+ecPZzuo6of8hSjuQKCARLDqg+no2HH
	 /7lSFyJ8FKFSmmWyCQlV1sktL0DefMT3aNjt11VAG21JiHLGtl24qbtcxpj3LmEi2ZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chenxiaosong.com;
	spf=pass smtp.mailfrom=chenxiaosong.com;
	dkim=pass header.d=chenxiaosong.com header.i=@chenxiaosong.com header.a=rsa-sha256 header.s=key1 header.b=iQkynTp0;
	arc=none smtp.remote-ip=91.218.175.91
Received: from mta0.migadu.com (out-91.mta0.migadu.com [91.218.175.91])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1F12606A31D
	for <linux-cifs@vger.kernel.org>; Tue,  8 Dec 2026 13:28:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1F12606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chenxiaosong.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chenxiaosong.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=chenxiaosong.com header.i=@chenxiaosong.com header.a=rsa-sha256 header.s=key1 header.b=iQkynTp0
X-Envelope-To: linux-cifs@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=e2Z88S8fATZ5wtBtmvN+/a15Nu//u68O+ozra0hql4A=;
 c=simple/simple; d=chenxiaosong.com;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796736528; v=1; x=1797341328;
 b=iQkynTp098wxy2fICU80u9VZcw6yTtFcjmqcOx3F6Tln2R9T9DI4jIfpGa10oCODjw2aQzel
 0snIixUqx+QtvzcX9zGnDNtLwV8xDnbr172kpq3b2vkwG+XLgEDhpgIKyoy3NfDMavvOmpGlV4+
 vE4AdqL30JVOMAebJif7QG+Gc/gpL+ZuYxY4rRsdwf7ZVgHn1seZn++vKlgN1BkBcClV8UjwWzp
 o1uEYHLOGKgnW3zGrbCJlVtk7fvQMra9d00CeYdw0dIvw3m6GVkTiSiIG7LbCK0nXCS/1a13Wcd
 E05PXwWtwNXRx9rSzFEVmcqbF/Don7FyMXOrjfRql4mkg==
X-Envelope-To: linux-cifs@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id a5e7f02fe3a0354e;
	Tue, 08 Dec 2026 13:28:47 +0000
X-Mizu-Trace-ID: a5e7f02fe3a0354e
X-Migadu-Flow: FLOW_OUT
Message-ID: <5de62701-e003-4b33-a903-d5e3496f90dc@chenxiaosong.com>
Date: Tue, 8 Dec 2026 21:28:44 +0800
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
Content-Language: en-US
From: ChenXiaoSong <chenxiaosong@chenxiaosong.com>
In-Reply-To: <20261208070442.3815202-3-huiwen.he@linux.dev>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

For `SMB_FIND_FILE_POSIX_INFO`, we can get a smaller `bound`:

     size_t hdr_len = offsetof(struct smb2_query_info_rsp, Buffer);
     bound = smb2_query_info_rsp_bound(req->InfoType, req->FileInfoClass);
     bound = hdr_len + min_t(size_t, bound - hdr_len, 
le32_to_cpu(req->OutputBufferLength));

Since SMB_FIND_FILE_POSIX_INFO converts the pathname in a temporary 
buffer and only copies it into the response buffer after checking 
`name_bytes > max_len - fixed_len`:
```
find_file_posix_info()
{
	...
	if (name_bytes > max_len - fixed_len)
	...
	if (!name_iov->iov_base) {
		memcpy(&file_info->Sids[36], utf16_name, name_bytes);
		kfree(utf16_name);
	}
	...
}
```

On 12/8/26 15:04, Huiwen He wrote:
> @@ -988,6 +1017,15 @@ static size_t smb2_chained_rsp_bound(const struct smb_version_values *vals,
>   	case SMB2_CLOSE:
>   		*req_size = sizeof(struct smb2_close_req);
>   		break;
> +	case SMB2_QUERY_INFO: {
> +		const struct smb2_query_info_req *req = (const void *)hdr;
> +
> +		*req_size = sizeof(*req);
> +		if (len < *req_size)
> +			return 0;
> +		bound = smb2_query_info_rsp_bound(req->InfoType, req->FileInfoClass);
> +		return bound ? max(min_payload, bound) : 0;
> +	}

-- 
ChenXiaoSong <chenxiaosong@chenxiaosong.com>
Chinese Homepage: https://chenxiaosong.com
English Homepage: https://chenxiaosong.com/en

