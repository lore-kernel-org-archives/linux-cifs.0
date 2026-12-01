Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.236
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796114234;
	b=2glncPS+NGCFu0ChSKMj/b4WBnYsfP3z4wcosw5s6/FvdH8EoP8QRZTahwXM/7oaWPwG
	 f+gE9kvJDmVHMs+KmBMSe5oN5/XQyfKPhlKsn8e/bljaU0fWIFS7I/YJ5vHMuuxn2csfj
	 9KqgO0HX+B5LZYXAnVd+dy0OyKm8FcXijV+GnQLp1eFEY4VMN8b4mnpcM9f16NT6WD2Mh
	 nj0JH+mz3SUvZAZsn7rZd3aKv85YtbYSkfgPe9F9nGhcVgJP73cSPZLwbmS9bGmJrX8Y0
	 AS/s2drgPc8x+SzvntpDNdVDqS4foKOuiMsHhSEZpC1hj+C+Zf/nhxZBzUv+EEt8iaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796114234;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=zu7SC/B5mNkYZ2udHbaSF1TiWoLuh1i0hLJ7pgUQdqw=;
	b=LDTFlFOKywG7tB2IkEKku+AEP/psuJmt6SmVpLEjs916Z7yCVZNd2XDhVwlqQzX1MBzR
	 TryFvdUPfY5dugKAGp+gmkTiSkG385iH1ahKyR6ob5AYJVdlaZKsod7ptSIAXgkzqjOyd
	 IsX1n5PKd0sy5cZ3t2Hjw9ufv8ELFdrTEnrzcEmCJNnuheNEC3UPFhCsSdAMyJskpO/pJ
	 NBeqlYcqMpYazr9iJJ8osLd4yAu1ybeZPNnRo+eKdxBYMyjgLrBjE3p4Cyi47lEpvIMnn
	 AEPZLpFAqnSCQQT22TE/g2O4++2JZCsbYwJu3EfJsovy2/5IRT5eqQdeYz94HTD1cHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chenxiaosong.com;
	spf=pass smtp.mailfrom=chenxiaosong.com;
	dkim=pass header.d=chenxiaosong.com header.i=@chenxiaosong.com header.a=rsa-sha256 header.s=key1 header.b=GhwaNurd;
	arc=none smtp.remote-ip=95.215.58.236
Received: from mta1.migadu.com (out-236.mta1.migadu.com [95.215.58.236])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBD4B606A31A
	for <linux-cifs@vger.kernel.org>; Tue,  1 Dec 2026 08:37:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EBD4B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chenxiaosong.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chenxiaosong.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=chenxiaosong.com header.i=@chenxiaosong.com header.a=rsa-sha256 header.s=key1 header.b=GhwaNurd
X-Envelope-To: linux-cifs@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=Rrof/sDN1X9xGhx7LookLOFI3WzGSzrD+0LeI/nOaAw=;
 c=simple/simple; d=chenxiaosong.com;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796114229; v=1; x=1796719029;
 b=GhwaNurd93F+PQl/MM0NM5uBB5TKAy1Y6U0N0T6tBjQSR5rsXbK/IFcfY4ECPAYfoEfMbnnn
 Z2din8VhfPD0J+VPx3Pnbd2LgmNVdt8geLBkeTchsOQ1CfACQ8mOkA9iUNr5bsABmaX0vAXaPj/
 cDmla6pwFkAkWkQPGj5VinaHMl5kRGaa5vPykvNQPiCWcUpjZh1Qmou+H+zq/p/bwHzu6GgvSqB
 pzvtz7TVz0RSYbGFUUeL+IXLyQOxlzyCOgF+5me+cMjWciqb8Uwbtev9PqIMnV7G79ViztPTGOE
 337YOoirvOo16mibT0dtDW3dIIp1JzgXox2wOwIBfGMQg==
X-Envelope-To: linux-cifs@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id e5f7deda43e1de90;
	Tue, 01 Dec 2026 08:37:08 +0000
X-Mizu-Trace-ID: e5f7deda43e1de90
X-Migadu-Flow: FLOW_OUT
Message-ID: <b08ec465-ad26-4335-85fb-9027f32ce290@chenxiaosong.com>
Date: Tue, 1 Dec 2026 16:37:02 +0800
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
Subject: Re: [PATCH] ksmbd-tools: add the "server request workqueue" option
To: Huiwen He <huiwen.he@linux.dev>, linux-cifs@vger.kernel.org
Cc: linkinjeon@kernel.org, stefan.chulski@broadcom.com
References: <20261201055429.2235941-1-huiwen.he@linux.dev>
 <d401c7f6-840e-4c51-9351-46eed620a7ed@chenxiaosong.com>
Content-Language: en-US
From: ChenXiaoSong <chenxiaosong@chenxiaosong.com>
In-Reply-To: <d401c7f6-840e-4c51-9351-46eed620a7ed@chenxiaosong.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

We can return -EINVAL only when executing ksmbd.mountd.

```
--- a/tools/config_parser.c
+++ b/tools/config_parser.c
@@ -538,9 +538,11 @@ static int process_global_conf_kv(GHashTable *kv)
                         global_conf.request_wq_mode = KSMBD_WQ_PERCPU;
                 else if (!g_ascii_strcasecmp(v, "unbound"))
                         global_conf.request_wq_mode = KSMBD_WQ_UNBOUND;
-               else {
+               else if (TOOL_IS_MOUNTD) {
                         pr_err("Invalid server request workqueue 
`%s'\n", v);
                         return -EINVAL;
+               } else {
+                       pr_info("Ignoring invalid server request 
workqueue `%s'\n", v);
                 }
         }
```

On 12/1/26 15:59, ChenXiaoSong wrote:
> An invalid value for "server request workqueue" in ksmbd.conf will also 
> affect the execution of ksmbd.adduser.
> 
> ksmbd.conf:
> ```
> [global]
>      server request workqueue = invalid_value
> ```
> 
> ```
> ksmbd.adduser --add new_user
> [ksmbd.adduser/5978]: ERROR: Invalid server request workqueue 
> `invalid_value'
> ```
> 
> On 12/1/26 13:54, Huiwen He wrote:
>> diff --git a/tools/config_parser.c b/tools/config_parser.c
>> index 9b617fa..4052b39 100644
>> --- a/tools/config_parser.c
>> +++ b/tools/config_parser.c
>> @@ -532,6 +532,18 @@ static int process_global_conf_kv(GHashTable *kv)
>>           global_conf.krb5_support = cp_get_group_kv_bool(v);
>>       }
>> +    if (group_kv_steal(kv, "server request workqueue", &k, &v)) {
>> +        g_strchomp(v);
>> +        if (!g_ascii_strcasecmp(v, "percpu"))
>> +            global_conf.request_wq_mode = KSMBD_WQ_PERCPU;
>> +        else if (!g_ascii_strcasecmp(v, "unbound"))
>> +            global_conf.request_wq_mode = KSMBD_WQ_UNBOUND;
>> +        else {
>> +            pr_err("Invalid server request workqueue `%s'\n", v);
>> +            return -EINVAL;
>> +        }
>> +    }
> 

-- 
ChenXiaoSong <chenxiaosong@chenxiaosong.com>
Chinese Homepage: https://chenxiaosong.com
English Homepage: https://chenxiaosong.com/en

