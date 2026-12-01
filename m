Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796107644;
	b=OYcFuWYfrXwnUw/43OMu3+j1dwxBRZVh7AZUU9HDR5UFj0eY5/vtowaC0DteS5dS9a/t
	 AUrPMsDIwFqJDBtLYIfitd982yFRjqc4g8dHlNUOBP9BpQJMm5+gbXWfOLP8idJo4Ozup
	 lyPtzh1q+eO2X+TAFixjpA5MShVSkuN597C9EkKDjB8WUougYWJD3W9Oon9ZuzuBEB9l/
	 EmVzi7BrIcNN23nNbw2SrZfVW/73LCyAVA/R65QsVbwgfAi/VlURuKTj/o6VSLp+ZXLoe
	 uPz144Ue/MVEOtS59Hf58qoYzEijW6qefuhLcQTOD3nltWw5TGFN6iAtJPz4AbI4bOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796107644;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=0ki6/9EGd5qLn5QXjF66LqHEK7bKoY3QCOgc1R+okIk=;
	b=iWxjQNQP5GkVSvedGhAfNc9DgJhDI8cq8pzpjkq8Q23Z50cuHoQfnEDWa7aF91Z8P4w3
	 D2GNWtYjMmY0aMiLqEqOjle+pKUiLRIu1JNnCX9GVYkeuVrajMexypEGttcv8aL1f7CKb
	 EmMKGh9+cJdT6NpjW0jJcR0H8Mu3AhLO4IKjSqO+o8O1P3VEjQpKZ8fC5Lo6APYWqFmp2
	 WfnqssW2n0b8cynxILftOW8kToi19uucFaLVNpysIE0g8euk6abSYxxoFQD/XXQFYkFdR
	 P6JZmYoWFmgHe4E8yjTEi7zK5TxCHBi4G5hZrH7s0MuULG4WY730wW+7ETNmE0J/W4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chenxiaosong.com;
	spf=pass smtp.mailfrom=chenxiaosong.com;
	dkim=pass header.d=chenxiaosong.com header.i=@chenxiaosong.com header.a=rsa-sha256 header.s=key1 header.b=X4xsUXJ9;
	arc=none smtp.remote-ip=91.218.175.53
Received: from mta0.migadu.com (out-53.mta0.migadu.com [91.218.175.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C70A606A31A
	for <linux-cifs@vger.kernel.org>; Tue,  1 Dec 2026 06:47:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C70A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chenxiaosong.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chenxiaosong.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=chenxiaosong.com header.i=@chenxiaosong.com header.a=rsa-sha256 header.s=key1 header.b=X4xsUXJ9
X-Envelope-To: linux-cifs@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=JNsNNDqqqiRMcTRdvJnnKc6AYbFcq/xmUMbp57N7XjQ=;
 c=simple/simple; d=chenxiaosong.com;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796107640; v=1; x=1796712440;
 b=X4xsUXJ9ZF9I7bXABU2kzd58AnvjOzm1+lWRQOQcLsbpqhLHJDZ3a7Gev8ISFR0pjc325JKB
 QPMrX8V9y4rYUCReE/6jQ//W0SgcU2bMUGzNVIiezyQX/v1lnxuVHtF2aFafqr5nbzWc70MX2EP
 BbnunnY3lM3uXjE7GtE1TZZYEAVD4GAe5v4H1cOGoMczsKNGUBmcNKD6vEDDQl73+R9XsuZPd8N
 UM5jvWuA/ZG8TgSqXnNjBCq/5OfGGzSdkCW/PT9GXNXF24FaPAwXSOGPBDrUUvLVxM9SdvhIeVY
 EC/tKzNd7TGfN2lOpFLFQTrxY/1NoTmYqMAn4N9vcxu6A==
X-Envelope-To: linux-cifs@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 579586d98eed32b2;
	Tue, 01 Dec 2026 06:47:20 +0000
X-Mizu-Trace-ID: 579586d98eed32b2
X-Migadu-Flow: FLOW_OUT
Message-ID: <bed0aada-73e3-4bd6-bae4-5aa9b5e6799d@chenxiaosong.com>
Date: Tue, 1 Dec 2026 14:47:16 +0800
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
Subject: Re: [PATCH 3/4] workqueue: export attribute and sysfs setup helpers
To: Huiwen He <huiwen.he@linux.dev>, linkinjeon@kernel.org
Cc: linux-cifs@vger.kernel.org, linux-kernel@vger.kernel.org,
 senozhatsky@chromium.org, tom@talpey.com, tj@kernel.org,
 jiangshanlai@gmail.com, stefan.chulski@broadcom.com
References: <20261201032749.2224354-1-huiwen.he@linux.dev>
 <20261201032749.2224354-4-huiwen.he@linux.dev>
Content-Language: en-US
From: ChenXiaoSong <chenxiaosong@chenxiaosong.com>
In-Reply-To: <20261201032749.2224354-4-huiwen.he@linux.dev>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Tejun already added his Acked-by tag to the previous RFC version:
https://lore.kernel.org/linux-cifs/89ba20818d083796e6150c2bf697b5cb@kernel.org/

Acked-by: Tejun Heo <tj@kernel.org>

On 12/1/26 11:27, Huiwen He wrote:
> From: Huiwen He<hehuiwen@kylinos.cn>
> 
> The workqueue attribute helpers are not available to modules.
> 
> Export the allocation, application and release helpers for GPL modules.
> Also export workqueue_sysfs_register() so a module can apply attributes
> before exposing its queue in sysfs.
> 
> Signed-off-by: Huiwen He<hehuiwen@kylinos.cn>
> ---
>   kernel/workqueue.c | 4 ++++
>   1 file changed, 4 insertions(+)

-- 
ChenXiaoSong <chenxiaosong@chenxiaosong.com>
Chinese Homepage: https://chenxiaosong.com
English Homepage: https://chenxiaosong.com/en

