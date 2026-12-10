Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=144.76.82.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796898169;
	b=gLP5mUrbHOi2w29dGx/KahPzIWYc7UJe+bGJgN7g21lQ3xSUJE7WCkTAWUPj+mo0Zla0
	 V1EwBoWeAAC/GT3j55qdkfHTX+vJXfhwigPc2LOi1Q3FpFzVQM/9yromoh7PuI0sSjdxx
	 qK21uf3Lq+/kjrxHJ7y2dl+FRrjXX6XLs4Udc0eE9bsa6ye1Om9cQ2pXllkEX+LMQRE2k
	 aLNWhLCoY9Z6uxuXH7YCwK7OoIpRPqApJCndiKtTIWV/yfS+JIdJRI7BxqrloeGFO1nty
	 rKsl5F9E6Vv1y/bQuyflSCdoqY/WMl9CJ9jKeMXkZTvV0CAsSKXZBdvYOyianMtT9LQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796898169;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=ZwU/SuDff8C+4zx/8vbIOTHzu8eFCB9qT0mhLqQt7fs=;
	b=QZt2UutDODeZbgp/iWUrsm6jU+5liSKiGT7NrIFfxKMIPkMAexETkR2Vsq1EaFJ4C4Sr
	 QU8v58avEkPQ0zysM68F2J7Mf5fRUXcinUpKQa13Gcn4z7jKgXei+sixQz4i3iKnL4d0y
	 vSeW6FNT8I4/KU59ybC/C5UlOR771wa7HevOE7dsOYtUQxBaBXgYuJfKJbWF0F30P3cIW
	 ox6h7dl37G67FFE4KuwwMWyzXg/h7B1DQL+Q6e7OQAgbFf4P6QqAuCMgwm0H+mi3Rz6rs
	 u2piBXS+8z3WS7fve2yfyNqIlWsf5jOm40f9b2DNu+VK2p7mvbD9/JMeUgXk1xhXGDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samba.org;
	spf=pass smtp.mailfrom=samba.org;
	dkim=pass header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=k6roUWfs;
	arc=none smtp.remote-ip=144.76.82.148
Received: from hr2.samba.org (hr2.samba.org [144.76.82.148])
	(using TLSv1.3 with cipher TLS_CHACHA20_POLY1305_SHA256 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06CA3606A31A;
	Thu, 10 Dec 2026 10:22:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06CA3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=samba.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samba.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (3072-bit key) header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=k6roUWfs
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=samba.org;
	s=42; h=From:Cc:To:Date:Message-ID;
	bh=ZwU/SuDff8C+4zx/8vbIOTHzu8eFCB9qT0mhLqQt7fs=; b=k6roUWfs51pCK19hyMnDTT4P0C
	iPB0zioRk4touXRkRd6zXDXwJQmt6q6BrY7j0nn/BBYuJQ7qBqo1n5idUL9B/bR64AC9Dm29z9+Fa
	fSfEVCj5fqHWYsurYLul3zRJJRsUB4tvEbfn/l09ZEvlR4sNgnZy+HD42eNq0hZfvRWLPvJc/C3OM
	d2s+0wB42mAv63txJB9ZjIZ41sspPZdBjwDMBN1SVfsLDgkLV4/Pju/tiX03acQP84yId7roZ0kCd
	KDPgJqI6YwitaVz+ARoKN3OgHOatxtJC5guZNtK/QRXP6zo1lDBYI+5jj/qhv7gee7B7tQJlXHQ/c
	M+CIhzlTudZeiqKTBA2894JDhlvy3maWLLfq88M474X8/4x6emLI/vmoGdCezAhU/n2e8xKqvFzzk
	O/6OqRylVlprtx8ktz7MNpFZbqzByxYu6gu5u37MqVqdEWepsvshnHJS/B+Bmjw4qmTD0DtzYS2+O
	hDkT50HqEB3sR7NCbh7GDwSr;
Received: from [127.0.0.2] (localhost [127.0.0.1])
	by hr2.samba.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__ECDSA_SECP256R1_SHA256__CHACHA20_POLY1305:256)
	(Exim)
	id 1xbbIU-00000001q0q-2rp8;
	Thu, 10 Dec 2026 10:22:46 +0000
Message-ID: <4dfa4784-9e34-416b-9448-ff85c9b3975f@samba.org>
Date: Thu, 10 Dec 2026 11:22:45 +0100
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
Subject: Re: [PATCH v4 0/14] smb: client: don't sleep through reconnects and
 umount
To: Paulo Alcantara <pc@manguebit.org>, Namjae Jeon <linkinjeon@kernel.org>
Cc: Ronnie Sahlberg <ronniesahlberg@gmail.com>,
 Shyam Prasad N <sprasad@microsoft.com>, Tom Talpey <tom@talpey.com>,
 Bharath SM <bharathsm@microsoft.com>, Eduard Zateev
 <hackerowskiy@gmail.com>, Aurelien Aptel <aaptel@nvidia.com>,
 linux-cifs@vger.kernel.org, samba-technical@lists.samba.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <cover.1796819475.git.metze@samba.org>
 <bc0442a9-b9f5-432f-ad5f-6145ad2280de@samba.org>
 <7035825505d625368819e8238d6aa678@manguebit.org>
Content-Language: en-US
From: Stefan Metzmacher <metze@samba.org>
In-Reply-To: <7035825505d625368819e8238d6aa678@manguebit.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Paulo.

>> This series needs smbdirect_socket_set_status() from ksmbd-for-next
>> and is based on the client fixes from cifs-fixes-7.4-rc6.
>>
>> ksmbd-for-next is still based on v7.4-rc4, so there's currently no
>> public tree the series applies to completely: on ksmbd-for-next only
>> patches 1-12 apply, patch 13 conflicts in SMB2_open() with
>>
>>     d07b26fe7c1c ("smb: client: fix -EACCES when creating read-only file without O_EXCL")
>>
>> That's also the reason Sashiko is not able to apply the patches,
>> so there's no Sashiko review of this series yet.
>>
>> The following smbdirect series depend on the same combination, so
>> having ksmbd-for-next on v7.4-rc6 would help for them as well.
> 
> I don't think you need any of that.  linux-next already has all the
> commits you need for this series to work.
> 
> You probably want to use the 'base-commit: ...' tags to tell sashiko
> where to apply your series on top and then perform the reviews.  AFAICT,
> it should work.

I think I've figure that out and will post a v5 shortly.

> Additionally, this series should go through #cifs-next with reviews from
> Namjae on the smbdirect patches.

Yes.

metze
