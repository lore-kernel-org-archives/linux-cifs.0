Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.216
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797391140;
	b=STHAI1Jwk09dBWejps0nnaNTK2fKJji13AuBMn6nHTWAhOTiJ37O0Wv6bC0eGsb+/PWs
	 n6DjR1LimWK16iBzTs/2AGBFhT4HroAKCcm6GE+EFESdl+4OAk/ACyxg8tfS6jdc+HBGW
	 rHpAfzGiTYgqSpXTPgqRoDBmlltqaAqoEk0QDotR1jKX0lOVYj42qK7bSDt+XAxYJzNVs
	 VYgS0Neqrlv1Ie5WVp21gu4xUD5G7vSgqn3o9eOM5Gjg/gOGPRDhG8IXUYeOA+YqdUtd3
	 JAzfJaVZ5WPmSdM0xf12tCFhfdMs+f08Exuc0XkLnZEpXyTJj1yxKgvuDaxmwaBIyww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797391140;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=g9JQcxKNrl5Spdc5kfCnt2zMhpfXvl8spQExOAHRqEw=;
	b=02xjlNANEuxNpKLJlT7iRdGnFZSyogcF/yBGtwx0RmpMBQj/Yd4KkkwUTV4IbOCPy+7a
	 mKWXGZPT7KByhpz3Vgm8i2HR2ggucUE9ZRDUPtyqaeyvpSwx8rIqjcrI6dyTW7y+HFIvY
	 2NeIxXDsKv0gX244pfvol3YvjqCDllzMsmT84Yg/HtovjB/8uN9aHLsxCtFg5ftrQ28dY
	 4tQxFLYHpO7BoQRTnWj9uEyQsrhdujCr6+nVsn4DVje+4mcvlEHI1Gmd1vItdBT5NJlB0
	 Vor6lm8UgN3fERtkzTqJOgvDU1lB/zBzF8U9RXA3bUUdOCiYgkAJoluglp8M49wy3FA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chenxiaosong.com;
	spf=pass smtp.mailfrom=chenxiaosong.com;
	dkim=pass header.d=chenxiaosong.com header.i=@chenxiaosong.com header.a=rsa-sha256 header.s=key1 header.b=phk7Jnp3;
	arc=none smtp.remote-ip=91.218.175.216
Received: from mta0.migadu.com (out-216.mta0.migadu.com [91.218.175.216])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 020A7606A31D
	for <linux-cifs@vger.kernel.org>; Wed, 16 Dec 2026 03:18:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 020A7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chenxiaosong.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chenxiaosong.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=chenxiaosong.com header.i=@chenxiaosong.com header.a=rsa-sha256 header.s=key1 header.b=phk7Jnp3
X-Envelope-To: linux-cifs@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=rIJhqShRme1o5T/jfP4PkR7Rh0XRwiCyAKtAjpmXIOw=;
 c=simple/simple; d=chenxiaosong.com;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797391136; v=1; x=1797995936;
 b=phk7Jnp32T/wu0AtiTAsu/oUs0uX2elkM42y5zqY53Z8bSeGd3UCK1zz5cUI9HUfc2DDjr5Y
 SEZl5N7ur0XAQAztJ1j0RqncNJuejKE3LnWgA+VIXP7GmPUtGq9fTh/l8k8WEj3BTIzrEaN6lPp
 W7nnFDPxB1FkHEYwp3YXGPEppmTrWeFXcp47ccXX72l5yftYeNDCgg6zO50esrbyjunokyEadUG
 2dEPhNqrGSxMpHOxzQ30soyFlvoOusXv9QKLDqWYSsYB8PAEJ0+ByMQ3gKBVOe6gM3+v8KMBr/z
 6qUj9nKXncT1zxyQpD3hVfxcw/JOyoLZ2MJPTuYsLedrA==
X-Envelope-To: linux-cifs@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 2de05a7992492654;
	Wed, 16 Dec 2026 03:18:55 +0000
X-Mizu-Trace-ID: 2de05a7992492654
X-Migadu-Flow: FLOW_OUT
Message-ID: <a6b7114b-ea36-466a-8ff8-1fc788229b90@chenxiaosong.com>
Date: Wed, 16 Dec 2026 11:18:46 +0800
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
Subject: Re: [RFC PATCH 00/29] smb: support SMB3 POSIX v2 namespace-qualified
 EAs
To: Namjae Jeon <linkinjeon@kernel.org>, Ze Tan <tanze@kylinos.cn>
Cc: Paulo Alcantara <pc@manguebit.org>, Ralph Boehme <slow@samba.org>,
 Sergey Senozhatsky <senozhatsky@chromium.org>, Tom Talpey <tom@talpey.com>,
 Ronnie Sahlberg <ronniesahlberg@gmail.com>,
 Shyam Prasad N <sprasad@microsoft.com>, Bharath SM
 <bharathsm@microsoft.com>, linux-cifs@vger.kernel.org,
 samba-technical@lists.samba.org
References: <cover.1797337087.git.tanze@kylinos.cn>
 <CAKYAXd_ByFy2im-QSpxywq_rz-y487+6h5M3csAft0eq1fsMgA@mail.gmail.com>
Content-Language: en-US
From: ChenXiaoSong <chenxiaosong@chenxiaosong.com>
In-Reply-To: <CAKYAXd_ByFy2im-QSpxywq_rz-y487+6h5M3csAft0eq1fsMgA@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Namjae,

His email account is temporarily having issues that prevent him from 
sending emails, I will send the remaining patches on his behalf soon.

On 12/16/26 10:12, Namjae Jeon wrote:
> I noticed that this patch series contains 29 patches, but only 19 are
> visible on the mailing list. It looks like the remaining 10 patches
> may not have been delivered. Could you please check and resend them if
> necessary?
> 
> https://lore.kernel.org/linux-cifs/ 
> cover.1797337087.git.tanze@kylinos.cn/T/#t

-- 
ChenXiaoSong <chenxiaosong@chenxiaosong.com>
Chinese Homepage: https://chenxiaosong.com
English Homepage: https://chenxiaosong.com/en

