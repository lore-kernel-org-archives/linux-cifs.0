Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797602731;
	b=i43VYH5FUrDPN6ObJ5OQZXXSpjOSn7BnGNh8/qv4szUBttOwn4KQ+1aIUpcBfPEuOYgR
	 BkkIR1wTcg/S+dYVTgj8KATChGN8jSH7VaVkm2yJtOFQrgT5jTSzfNQJ/0YrrCZwi4fQj
	 HlgsKNHW+QPZtwGdow016opX8dhnsiYAM49DSyL7BKH/rLgSil/Vq3wUOS3EO/X5BVT3/
	 Ghovhr68U6pTp/JT41V8ZW9Vou+Yxhv439KTVCm9k7KXUQ1maunnI76oan1BTvwcnKbhQ
	 pusAL8I+EBTZXIVrbxjb2qjk9ber9SH13P2bhUAh1JtMyC51R9WzNOzegTEi+n0/K5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797602731;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=ezxj6IodbhNvulKHX1wwb5CefHHtmQmGOr2yrQr5KLc=;
	b=KhMEfhvb7jrXnE9BKEXe/ANa8abR6Jm0Te1OZdG0YhneG/nUErD7ORVKHAtH/I0jl7Va
	 fJ3mBhVtNja7okw835PEoPuID5hwQnDxDFZT58cNinP7qXAhHeNNmRZt9SiCvHVSjBS62
	 M5U2wBSCUaYjH0N3Tj764zt6aehtELLcBDyoYIFdpgdF4bYp7w9ez7DfPCoqkq5lpqGLG
	 j6MvTAp9zXfB+ZGGNutv6pzKQR/sFbJ0QbhtkvprXVV4K65FykeFyKIaGvKhBmCVX9con
	 WU9zkVoZ/0h/wXTSvtPFulPk+yj/1gw7UtAX6QsQ62xdgKuG8HaOSVRxiEIuC2+02gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chenxiaosong.com;
	spf=pass smtp.mailfrom=chenxiaosong.com;
	dkim=pass header.d=chenxiaosong.com header.i=@chenxiaosong.com header.a=rsa-sha256 header.s=key1 header.b=sv+nheqf;
	arc=none smtp.remote-ip=91.218.175.195
Received: from mta0.migadu.com (out-195.mta0.migadu.com [91.218.175.195])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7FA6606A33E
	for <linux-cifs@vger.kernel.org>; Fri, 18 Dec 2026 14:05:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7FA6606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chenxiaosong.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chenxiaosong.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=chenxiaosong.com header.i=@chenxiaosong.com header.a=rsa-sha256 header.s=key1 header.b=sv+nheqf
X-Envelope-To: linux-cifs@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=69g+uXHSNQGKflklYbO+5Y/7ZE1Y4jazGa5kRa5UXLQ=;
 c=simple/simple; d=chenxiaosong.com;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797602727; v=1; x=1798207527;
 b=sv+nheqfh3gn6nZQUOO7NvuLnwiHK+gMNx83gDxWXQG5Ud0XkB0xfkTXBAEzrV0eFGg/ANQz
 b7QfTwyHVqJiyUPtQH3+YVwjShQi5bMlGBI/vayJtvISKzsYXf46AbUstH8E77g3VetY7H5OuDK
 UsHpZjOqjTV6xv6+m2KTs6CQk7mV91lZh+Kn0aQF8TaGVwAxnaoLH8hLgrIrCiwoZlTor3JZI/+
 2dHPM8tQ3bUOThjkYQgopJvO0+W8XG5cnsntdxwUkhQyjCIduJ3V0JqVaF9f99e44/c9zb45Sa9
 XLHn7hjb3YQjm+zrlv5mcD6vxRXReir/K3iTHhheqXnSw==
X-Envelope-To: linux-cifs@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id df52d3e9cec12ea4;
	Fri, 18 Dec 2026 14:05:26 +0000
X-Mizu-Trace-ID: df52d3e9cec12ea4
X-Migadu-Flow: FLOW_OUT
Message-ID: <fad025bd-d391-4654-bde4-b9cbfc38f232@chenxiaosong.com>
Date: Fri, 18 Dec 2026 22:05:18 +0800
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
Subject: Re: [RFC PATCH 5/5] smb/server: bound compound reply space for short
 reads
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: tom@talpey.com, senozhatsky@chromium.org, linux-cifs@vger.kernel.org,
 ChenXiaoSong <chenxiaosong@kylinos.cn>
References: <20261213083424.422715-1-chenxiaosong@chenxiaosong.com>
 <20261213083424.422715-6-chenxiaosong@chenxiaosong.com>
 <CAKYAXd-CHfa-oiWNzRdCZr4RRKg270_u6kLAAkHSJuUGi_nbuA@mail.gmail.com>
Content-Language: en-US
From: ChenXiaoSong <chenxiaosong@chenxiaosong.com>
In-Reply-To: <CAKYAXd-CHfa-oiWNzRdCZr4RRKg270_u6kLAAkHSJuUGi_nbuA@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/14/26 09:47, Namjae Jeon wrote:
>> @@ -1051,6 +1051,17 @@ static size_t smb2_rsp_bound(const struct smb_version_values *vals,
>>          case SMB2_CLOSE:
>>                  *req_size = sizeof(struct smb2_close_req);
>>                  break;
>> +       case SMB2_READ: {
>> +               const struct smb2_read_req *req = (const void *)hdr;
>> +
>> +               *req_size = sizeof(*req);
>> +               if (len < *req_size || req->Channel != SMB2_CHANNEL_NONE ||
>> +                   le32_to_cpu(req->Length) > vals->max_read_size)
>> +                       return 0;
>> +               /* The next header offset includes the separate data iov. */
>> +               bound = offsetof(struct smb2_read_rsp, Buffer) + le32_to_cpu(req->Length);
> The READ payload is carried in a separate iov...

Sorry for the late reply. I did not notice this email earlier. Are you 
asking why we need to add req->Length?

For example, READ (4096 bytes) + CLOSE compound request:

  iov[1]        iov[2]          iov[3]
+-------------+---------------+-------------+
| READ rsp    | READ data     | CLOSE rsp   |
| 80 bytes    | 4096 bytes    |             |
+-------------+---------------+-------------+
0             80              4176

ksmbd_iov_pin_rsp_read() includes the READ payload length in the
RFC1002 message length:
```
ksmbd_iov_pin_rsp_read()
{
         ...
         __ksmbd_iov_pin(work, ib, len);
         inc_rfc1001_len(work->iov[0].iov_base, len);

         if (aux_size) {
                 __ksmbd_iov_pin(work, aux_buf, aux_size);
                 inc_rfc1001_len(work->iov[0].iov_base, aux_size);
                 ...
         }
         ...
}
```

init_chained_smb2_rsp() then advances next_smb2_rsp_hdr_off by
4176 bytes (80 + 4096):
```
init_chained_smb2_rsp()
{
         ...
         len = get_rfc1002_len(work->response_buf) -
               work->next_smb2_rsp_hdr_off;
         ...
         new_len = ALIGN(len, 8);
         ...
         rsp->NextCommand = cpu_to_le32(new_len);
         ...
         work->next_smb2_rsp_hdr_off += new_len;
         ...
         rsp_hdr = ksmbd_resp_buf_next(work);
         ...
}
```

This offset is also used to locate the CLOSE response header in
response_buf:
```
ksmbd_resp_buf_next()
{
         return work->response_buf + work->next_smb2_rsp_hdr_off + 4;
}
```

-- 
ChenXiaoSong <chenxiaosong@chenxiaosong.com>
Chinese Homepage: https://chenxiaosong.com
English Homepage: https://chenxiaosong.com/en

