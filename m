Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796002251;
	b=oVEZl46UthnN2gfvVcCaFNEq9pb4Fg8dUMFijpAtEvMXYizVOuBwaKdfUBuaTKmoww0T
	 iLOM+q/UToOiTublF6XMpKdHN0u9b3/8lwCSywyDiBnsCYUUKKZ9Cpt5TvVap11owYJaY
	 J0W5Mp3PGwtrvbJTEgYCqokxfpTutgwoRGmDjYVCTIpJuEMcNI1t9rCRr/3CTZ8EiOT5/
	 WQbWrlcRQ1yfBkXz4DolMJNeRksT+XQzx9SX9QOl6r3JIZtjcgczHzWXAiPWvkW4qVkEh
	 eITjav/g0IrHDm44oU5s914KPKAOxv2Is5DL3DctPUlDOQu/HoB1hDwh6gIiXH47j5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796002251;
	h=DMARC-Filter:X-UUID:X-CID-P-RULE:X-CID-O-INFO:X-CID-INFO:X-CID-META:
	 X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=2YMKhbopZh7n7WwK2MNeOf0woTplbSLD0Z2jnOe3XJc=;
	b=veEBucOcFFpxqtRVaCCHb/dB6NEM9uZlumg1vM7KuHBtTUY0RpQiK8eaplrJr+53yJLE
	 kM5ayaBEIy6vgKMo23DvI1UddRL6yd63pgL8j64GcfI0Hwboand5nMkmfgPALRCYcktCt
	 i5EZ578wejZjMSsJe7kqzEmlHIlUR2Heh1R18sKQYqeD5gSiTUJqN8BmAznCjLxQFoR8V
	 us2qqMECPgbr8CqDXBzHAt260YM+eIlax0uNbFAd27xMtJHLFUEh4gLcLnBC6WTuTvB9m
	 uuRHj7MaPIkxgiABQmGQCGI1l97JZSLlUt/mBHCmm9O18WsU1L3PMjqa18B/w+eCPKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80C30606A32C;
	Mon, 30 Nov 2026 01:30:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80C30606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: a6f6c014ec5d11f19a56ed5b684f684d-20261130
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:84aebe1c-81f5-4294-9583-0209b948909b,IP:15,
	URL:0,TC:0,Content:-5,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTIO
	N:release,TS:10
X-CID-INFO: VERSION:1.3.19,REQID:84aebe1c-81f5-4294-9583-0209b948909b,IP:15,UR
	L:0,TC:0,Content:-5,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:10
X-CID-META: VersionHash:7db8b62,CLOUDID:b22c4ee27a05f304a8702f45fd57d523,BulkI
	D:261117093439WEV58BDC,BulkQuantity:6,SF:10|38|64|66|78|80|81|82|83|102|12
	7|136|153|841|865|898|915,TC:nil,Content:0|15|52|99,EDM:-3|-100,IP:-2,URL:
	1,File:nil,RT:nil,Bulk:40,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:
	NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR,TF_CID_SPAM_ULS
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: a6f6c014ec5d11f19a56ed5b684f684d-20261130
X-User: hehuiwen@kylinos.cn
Received: from [192.168.3.165] [(116.128.244.171)] by mailgw.kylinos.cn
	(envelope-from <hehuiwen@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_128_GCM_SHA256 128/128)
	with ESMTP id 131103156; Mon, 30 Nov 2026 09:30:40 +0800
Message-ID: <7779c69b-3611-46b4-abc2-8b365278f69f@kylinos.cn>
Date: Mon, 30 Nov 2026 09:30:13 +0800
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
Subject: Re: [PATCH RFC v1] ksmbd: add use_unbound_wq module parameter for the
 ksmbd-io workqueue
To: ChenXiaoSong <chenxiaosong@chenxiaosong.com>,
 Stefan Chulski <stefan.chulski@broadcom.com>
Cc: Namjae Jeon <linkinjeon@kernel.org>,
 Sergey Senozhatsky <senozhatsky@chromium.org>, Tom Talpey <tom@talpey.com>,
 linux-cifs@vger.kernel.org, linux-doc@vger.kernel.org,
 linux-kernel@vger.kernel.org, Ilya Lifshits <ilya.lifshits@broadcom.com>,
 Gil Benamar <gil.benamar@broadcom.com>,
 Florian Fainelli <florian.fainelli@broadcom.com>,
 bcm-kernel-feedback-list@broadcom.com
References: <20261116074849.475815-1-stefan.chulski@broadcom.com>
 <CAKYAXd9KT=1vLYsnRKxmiM6pLJQNACXuodD8wNQzb8S5apiuRQ@mail.gmail.com>
 <CA+Fu+LPL7xqpV_vjjjehedOFtuuBqgZHZTSqJ+FgweUpYo2uBw@mail.gmail.com>
 <CAKYAXd--x9UajLQwzRUwxRZ7PFW5T02xyHdSAnThAo326p_kxw@mail.gmail.com>
 <CA+Fu+LPnXMd9rMtywkZL77XzLq8n+8AiBW2T8Cau10YnVbofiQ@mail.gmail.com>
 <CAKYAXd-xM=gmpjz7g0+n+ZBA4Vb0Sz2i7B89Cs7XdHUY7U6WdA@mail.gmail.com>
 <1840b905-479a-46e3-97a9-b2f40cd50c29@kylinos.cn>
 <CA+Fu+LNry=dgUdEpULq6vZhnLRdVX39syn4E0Qafia36dHTn8w@mail.gmail.com>
 <CA+Fu+LO0zw-pnZuBUeYg1eKsNqMVzG+e+HkPdVtFr-11QgTnsA@mail.gmail.com>
 <57b455c3-337f-4708-9048-bb53c4171889@chenxiaosong.com>
Content-Language: en-US
From: Huiwen He <hehuiwen@kylinos.cn>
In-Reply-To: <57b455c3-337f-4708-9048-bb53c4171889@chenxiaosong.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Hi Stefan,

This series only contains the read performance optimizations and does
not include the workqueue-related updates yet. I will send out a related
RFC today without the adaptive selection scheme for now.That part is
quite complex, so I am still refining it and there is still some work
left to finish.

Thanks,
Huiwen

在 2026/11/30 09:05, ChenXiaoSong 写道:
> Please see the email below:
> 
> https://lore.kernel.org/linux-cifs/ec609ac9-c250-4e38- 
> a0d1-9f7ff5252436@linux.dev/
> 
> On 11/29/26 16:20, Stefan Chulski wrote:
>> Hi Huiwen,
>>
>> Any update on this?
>>
>> Regards, Stefan.
> 

