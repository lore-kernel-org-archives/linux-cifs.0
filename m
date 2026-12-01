Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796111978;
	b=DuyH5Mngiy7WzPPDEbaME6CokIYoiNwJirVIy01gGKboTdVzaPI5YzGty+RmA70OCCKs
	 KdFQUiLJOahIvAcn05OB/lzeTZXjlCdpSU+D0m3x1cz4UOB5dYwKwoM3cd2Lt/FaqdG+7
	 OpyBx5FKEMikXt3v7VJGfk7KvTcWOtPfPbiQTUUv1475Budc8t2KErR7qjLhLKcBp+Z4k
	 ZHcikskEvBUxzCMsC354TzSBsZcHvteZeRms8xAqrmis6Hf4rgikzPVvOIOPzCX3HP7Px
	 Tm6FIwbLNqU24YXUmn4mBM9And3iFzvNagXG1UfD/ZivNXBGGtSNezHB9naGV8Ch6mA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796111978;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=1vf2apIA9TdXWjc4y9FowFMujexreSfiB3mCMJa4mbI=;
	b=GhtJnh9pjpoNz+4wUuD4f521OMfaigSztwFGTvDk2aDhtOx2XW9fZirXuEvFhrAQVbN/
	 BVP/XCmYZcHph7+jLtQ/tL/iMdmyud8b36TTPWWAbjvlr0nYbyk7WkvgMC3GpNWrfkDnh
	 5nj4lNg24dPzek4ba2QaW+rl/0vGN1Epw0kh0uRLlC4Pgp37QW1CReg8sUD08r4tKLVJG
	 D+mNl1nMOwIalleEYWTfBxPebC+alUSoaQz7dhV4xmkwKMTKeOUGJhWDGtWYgg3Qvv/up
	 VqM0hqMo/3+ugkaAN/tg52JS4F7pY7vlogFMpi5qe0VogKkgHIpbFqh8FfbrKWHgbqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chenxiaosong.com;
	spf=pass smtp.mailfrom=chenxiaosong.com;
	dkim=pass header.d=chenxiaosong.com header.i=@chenxiaosong.com header.a=rsa-sha256 header.s=key1 header.b=K4yGwJ+l;
	arc=none smtp.remote-ip=91.218.175.18
Received: from mta0.migadu.com (out-18.mta0.migadu.com [91.218.175.18])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70F61606A31A
	for <linux-cifs@vger.kernel.org>; Tue,  1 Dec 2026 07:59:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70F61606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chenxiaosong.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chenxiaosong.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=chenxiaosong.com header.i=@chenxiaosong.com header.a=rsa-sha256 header.s=key1 header.b=K4yGwJ+l
X-Envelope-To: linux-cifs@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=iUG/lb5eXuwIF+sYwlH7MlVj0huGvlKdJfTx8pekhzI=;
 c=simple/simple; d=chenxiaosong.com;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796111974; v=1; x=1796716774;
 b=K4yGwJ+l07/3JgsAVFnuFfATiaEKJRbO22x2aV/cGtineJoffKgP+7KMhZSAj8C8SycSZY0Y
 6h6cPoru1bdXP5rDGUSFxpMCpqFbsqeie7FdDX0mlrqXERqlSPZW8QOhmA5lWLxjVloqIcdPJnh
 HatfiSbr8OTEtydwFBNJaD5DtxoIzKIZX4ZlV1w7UINGXv8ZoR5ZkUbnsSJ5m7lmxd3O07gqiPu
 erM212JSexy8ShbVIGzeJ3BwEOFa/KtRyumktF8LmMFcy36bKIjmZBdBOiIUjzzEcPTnECs/Pfp
 J87Jup10HaHQbqgIDv4QJ6FGy/Eegi/0iDpCs109Q6QkQ==
X-Envelope-To: linux-cifs@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 116554297534f449;
	Tue, 01 Dec 2026 07:59:33 +0000
X-Mizu-Trace-ID: 116554297534f449
X-Migadu-Flow: FLOW_OUT
Message-ID: <d401c7f6-840e-4c51-9351-46eed620a7ed@chenxiaosong.com>
Date: Tue, 1 Dec 2026 15:59:24 +0800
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
Content-Language: en-US
From: ChenXiaoSong <chenxiaosong@chenxiaosong.com>
In-Reply-To: <20261201055429.2235941-1-huiwen.he@linux.dev>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

An invalid value for "server request workqueue" in ksmbd.conf will also 
affect the execution of ksmbd.adduser.

ksmbd.conf:
```
[global]
	server request workqueue = invalid_value
```

```
ksmbd.adduser --add new_user
[ksmbd.adduser/5978]: ERROR: Invalid server request workqueue 
`invalid_value'
```

On 12/1/26 13:54, Huiwen He wrote:
> diff --git a/tools/config_parser.c b/tools/config_parser.c
> index 9b617fa..4052b39 100644
> --- a/tools/config_parser.c
> +++ b/tools/config_parser.c
> @@ -532,6 +532,18 @@ static int process_global_conf_kv(GHashTable *kv)
>   		global_conf.krb5_support = cp_get_group_kv_bool(v);
>   	}
>   
> +	if (group_kv_steal(kv, "server request workqueue", &k, &v)) {
> +		g_strchomp(v);
> +		if (!g_ascii_strcasecmp(v, "percpu"))
> +			global_conf.request_wq_mode = KSMBD_WQ_PERCPU;
> +		else if (!g_ascii_strcasecmp(v, "unbound"))
> +			global_conf.request_wq_mode = KSMBD_WQ_UNBOUND;
> +		else {
> +			pr_err("Invalid server request workqueue `%s'\n", v);
> +			return -EINVAL;
> +		}
> +	}

-- 
ChenXiaoSong <chenxiaosong@chenxiaosong.com>
Chinese Homepage: https://chenxiaosong.com
English Homepage: https://chenxiaosong.com/en

