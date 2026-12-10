Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=144.76.82.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796898103;
	b=g+zm0Sio2Z6v1DtHvzyqZErrvESU8k6QKKN1jfaZjBhblm2ENIg8B9mmCKbkzD4p0d1D
	 xjoeNFqBM6A+pacZBxKBEyARSl6yR2rb22w9LKVzUM7b7IQXr7xxTj09YxvhybkwwTXvx
	 4xLsO/CLpfS3diFNZEzfz4H6qda563ddhNjRxC/Y+uOxK64hfDYQiMjoVZa67kULXrtuQ
	 XAdHSDwafRwjTFZUdxldugxqXNG4lNCJOLvL8mroNoue0ChCczkBV9U3DQMvi1qpj/0Sm
	 95w6N51Lya3lwxmdbF/8pYhjWnj8qYd/DjgmqUMJ5DUDpC0LIB6S04+2wwTt2zKc0Ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796898103;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=4UUfOXkXfgAl4YmKyoxu3YiNXCM/G/HzbjwfOX5YZnU=;
	b=Qn0YZkta3REtiZclpdj4kggeuCoaGCswELBmdzSENXK0xUk9enFM3fF0jTD54Cyj98gC
	 a3zqnwoDe9ySnNkcGRBfAjDXjStpUEu0kUHvHgGVQAdNNq7F+9LpxMPgDuOYkMq+LMtQ1
	 7KaIc167opQZUkYeMasRlO/7jf3hGkBmJV90rM8WkOjHuV1yJ4OwMdkRfipvt4eKYePNh
	 W16+5yS3pBOOZa8FNBrbxqnRXbEPGVRWwzWVDGaV7MODYwcVN/xHL+vFDNncO8GYEs+q7
	 6T+jMyiUkwaRlB0FRMJfSLCgfV1rkJMey+A5FOeUMRCxZ/66ZLWt0n0E+gGMaRn77Sw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samba.org;
	spf=pass smtp.mailfrom=samba.org;
	dkim=pass header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=Bw5qbGau;
	arc=none smtp.remote-ip=144.76.82.148
Received: from hr2.samba.org (hr2.samba.org [144.76.82.148])
	(using TLSv1.3 with cipher TLS_CHACHA20_POLY1305_SHA256 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAB67606A330;
	Thu, 10 Dec 2026 10:21:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BAB67606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=samba.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samba.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (3072-bit key) header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=Bw5qbGau
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=samba.org;
	s=42; h=From:Cc:To:Date:Message-ID;
	bh=4UUfOXkXfgAl4YmKyoxu3YiNXCM/G/HzbjwfOX5YZnU=; b=Bw5qbGaujIGp7aTvuUsnzGa2nx
	RAry4GCz6V9oDlvg5iYRoCXS3s+eyPV7BsV1gwmKTSocJP+4b7mKX45lVLobCw/6t2vF9dBbB7FO3
	NC/cJZPCoSgIwQieAOrrUc3Xf7yLoaXPwCG8FhuhGP5TbqdrlJYk7HEOlAgG1uLpyS2dloIkoiKQB
	6AWhTheQnDV+VG+LZnYADny7oCKib83nP+5zKiB7z2wbiRAqON6raVZqMW2V8+AeJeVfYuTJvYkDV
	S6KlgQnH1myM38xv1newDKa26ackpqs9bHgu779vF8Eb9mtcR2xHKbR3xTH3zptDVsDfe9Zq2f1yP
	7vSWIddMAYCCXJCJkjHPGltQnOki028s1eReOUnWmU9iY9OUGOFx07vkBJa6gQ96A7fjRlnWkhg62
	zG0oU6IdgXHvTr0z3RIbzEe5royoPeV1rMmzuoaMrMp0/vgQKQDPD6qmkU3K1yb/vux14oO1+hswX
	lOjkH4pQyxNEUHQc7cwB2ogZ;
Received: from [127.0.0.2] (localhost [127.0.0.1])
	by hr2.samba.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__ECDSA_SECP256R1_SHA256__CHACHA20_POLY1305:256)
	(Exim)
	id 1xbbHO-00000001pxS-3HPg;
	Thu, 10 Dec 2026 10:21:39 +0000
Message-ID: <87767fca-4a33-4503-ad8d-991491b2f1e7@samba.org>
Date: Thu, 10 Dec 2026 11:21:38 +0100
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
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Paulo Alcantara <pc@manguebit.org>,
 Ronnie Sahlberg <ronniesahlberg@gmail.com>,
 Shyam Prasad N <sprasad@microsoft.com>, Tom Talpey <tom@talpey.com>,
 Bharath SM <bharathsm@microsoft.com>, Eduard Zateev
 <hackerowskiy@gmail.com>, Aurelien Aptel <aaptel@nvidia.com>,
 linux-cifs@vger.kernel.org, samba-technical@lists.samba.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <cover.1796819475.git.metze@samba.org>
 <bc0442a9-b9f5-432f-ad5f-6145ad2280de@samba.org>
 <CAKYAXd_Oa3PYXaFOfaj8Z2UR8LY1AZTTSPJ68J4k6CrgkSva8A@mail.gmail.com>
Content-Language: en-US
From: Stefan Metzmacher <metze@samba.org>
In-Reply-To: <CAKYAXd_Oa3PYXaFOfaj8Z2UR8LY1AZTTSPJ68J4k6CrgkSva8A@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Namjae,

>> could you bring ksmbd-for-next up to v7.4-rc6? A rebase is as good
>> as a merge of v7.4-rc6 for me, whatever you prefer.
> Okay, Done.

Thanks!

>>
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
> I will send a PR for smbdirect patches(20) this weekend.

Great! To be for rc7?

metze
