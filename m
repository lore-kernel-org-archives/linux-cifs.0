Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.132
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797395160;
	b=mgkmNsN43AyDdj4SU6m71mkvJh9lr7dOHD6kZPBVIe2YOuKfuLcFgflRFrrIaSlBV3A8
	 FG1aUfBGo4nvGvKgJTY1D3wks2kMB7MLPj55dze4KrGqscJ2DBtOkYcEW8/aPQWc/hb6m
	 v6qQ0CJw/FtgqlrEVls8OLHAr/kbbI3uPbs7qCpE4UiffriseKFxOJqgUXFfcDjfBzALa
	 WzoACcF9aKaTH5z+W0rS1GJEp7PZugiKqeSKRnoFo8Dcemy3bT49PpLg4dz7/v3Dxo6IE
	 tybItFFC3I/rFymMQ8FXs4ELbg99FWMW3LLyhmp/sZpAf2ROKnOFgoD6yXpmHfGwtTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797395160;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=Bd4QK3OrGSJfxuy3xvQn2dcrihWb+UYbwzydkMtAndQ=;
	b=q452dx8z7PcrRgBxXNt+Aj2vSDaWGp9uEa+blZsnhmuYaLJ6OZnkCCMerTac14xttU2A
	 gOE7TNNIzWxYKYILe2ON3Tfa8PVw4KX5ppJX3Dftt/cn/0ehphVZNG8NElOdMQWjTicVP
	 R7dh5xJNubWSKRbXr8Hyuq4ahS9c+1j61PXucifFzQPcjB4OuLLwMENTPsuc8l5AP2r1i
	 CMuZlkDmH3m3llQYhFWlHJQhZJzShg9d9NpmPEG0VY3vBGo9vwWt85Z/1bHeSLLOY5NRZ
	 4gKsVYkH6SepkDAk7R0HMkT+W6NhXB45J5u5PS3fksP4hgxqEKQU9f8VUOZn1zQzPaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chenxiaosong.com;
	spf=pass smtp.mailfrom=chenxiaosong.com;
	dkim=pass header.d=chenxiaosong.com header.i=@chenxiaosong.com header.a=rsa-sha256 header.s=key1 header.b="B9o6/alY";
	arc=none smtp.remote-ip=95.215.58.132
Received: from mta1.migadu.com (out-132.mta1.migadu.com [95.215.58.132])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34F5A606A31F
	for <linux-cifs@vger.kernel.org>; Wed, 16 Dec 2026 04:25:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34F5A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chenxiaosong.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chenxiaosong.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=chenxiaosong.com header.i=@chenxiaosong.com header.a=rsa-sha256 header.s=key1 header.b=B9o6/alY
X-Envelope-To: linux-cifs@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=gf7pqcb08dTFsgKnMcKOUp8+ORMLeSgLrhdweT3/mKs=;
 c=simple/simple; d=chenxiaosong.com;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797395158; v=1; x=1797999958;
 b=B9o6/alYosEXXFkhzdXu8qI2/Va17zx12/kMaq8pA25E060vGiUdn20uwodxhk9gaB3KMfJt
 2YBRGjsldJAAT2v0j3+ELTTAQl6rfI0p82xK+z4swzl1idl3gaRvO35BTMHTb7juZ9iea3foTjC
 T3nllUH3CyXP0LottdisMOQrf28CQkYuVdbpnAF17uPubGNmXhtZNIQX/3mnvYA7f4VArB25xqB
 LGaxqxdYC2if/sfv7pBlHGtTlKnTGYXOC2zuHkajq0qjGUNQrfDnJek3jxSgDZGUxsvC6dbi2Vn
 VsGhz9378R8HzvBfgnkQiYin+lUd6y1WyuHr1QyPxK9/w==
X-Envelope-To: linux-cifs@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id f950e4660f52f51d;
	Wed, 16 Dec 2026 04:25:58 +0000
X-Mizu-Trace-ID: f950e4660f52f51d
X-Migadu-Flow: FLOW_OUT
Message-ID: <6db53f40-9221-4be3-adfb-34b33ea5fa7b@chenxiaosong.com>
Date: Wed, 16 Dec 2026 12:25:52 +0800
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
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Ze Tan <tanze@kylinos.cn>, Paulo Alcantara <pc@manguebit.org>,
 Ralph Boehme <slow@samba.org>, Sergey Senozhatsky
 <senozhatsky@chromium.org>, Tom Talpey <tom@talpey.com>,
 Ronnie Sahlberg <ronniesahlberg@gmail.com>,
 Shyam Prasad N <sprasad@microsoft.com>, Bharath SM
 <bharathsm@microsoft.com>, linux-cifs@vger.kernel.org,
 samba-technical@lists.samba.org
References: <cover.1797337087.git.tanze@kylinos.cn>
 <CAKYAXd_ByFy2im-QSpxywq_rz-y487+6h5M3csAft0eq1fsMgA@mail.gmail.com>
 <a6b7114b-ea36-466a-8ff8-1fc788229b90@chenxiaosong.com>
 <CAKYAXd9UyBRrt4hC4ej-y0S+GhV-yX1VJ-5f8+M+6j1awnMhMg@mail.gmail.com>
Content-Language: en-US
From: ChenXiaoSong <chenxiaosong@chenxiaosong.com>
In-Reply-To: <CAKYAXd9UyBRrt4hC4ej-y0S+GhV-yX1VJ-5f8+M+6j1awnMhMg@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Yes, it seems that Sashiko reviews the patches separately and marks the 
series as incomplete, so I will resend the entire patch series.

On 12/16/26 12:17, Namjae Jeon wrote:
> Please resend the entire series.

-- 
ChenXiaoSong <chenxiaosong@chenxiaosong.com>
Chinese Homepage: https://chenxiaosong.com
English Homepage: https://chenxiaosong.com/en

