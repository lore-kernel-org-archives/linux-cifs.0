Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796199375;
	b=sEtNnre9eNcGypT2lUnG7C96Yj4Gy88OGhVNb2UDr8S+pW92tK2JpRGj92sRyv5n+pB0
	 j2U/TEIkryP1IJh+4GXuDkRABWjzykCK8jNhT2czYz+wwqwcVvSejdFsIkLMcebVk6iST
	 HQOZWkzVdj/96rTp8gbuS9BWJjippRLNSpI3uQy0F4r5Vp+PrAhNz6V+foPoJft0aaMhH
	 kARXmrF09ezmHQj52/k9hSfxHOiD8+8cH8FQAi6YNfZeNAeJWsMG6F/cK/JAguRfLXale
	 It6FQtZAcLyawWKB3wDRmvMvTENghKzW9JdI17Nya7wZmt7NoBZWPMiKrHpjbTEWBEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796199375;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:Content-Language:To:
	 Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=WY/O87aAFSrXpbQ2LyM+6aa74Jo2I2am2S/QVhdPNe8=;
	b=rxAAbx7VqdsIOAUBRiVUwuNTQ10Qi+Ke8cRTZwvnOaTdEOpJa07p2094zNfTTqMpM7YG
	 z7IZ12Ad4FNza/+R7WYhJqzUSblPEfiZF7zTIGyoaOempqASwjBgVesUkIrZoEU6MNmbc
	 tOHFZVSKRRJU9qo5xfptcX9gHsz4BqBpSuTBgqHhh3sBoNk8B8QJTC7qZzJ3eW/z08uHB
	 8D0dSxmnz1uKfvgDKIcq2Cj7gbSHMnSyOQ22ANDL/DMyVQ023sYk9MsUHvkm68liXadWW
	 c0eeLYXmnCUExUEM4vlzdoqlAKqr8+LHCMFzay3fXGsqlHOleYjSrAWaJTUTDcaZXaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=otgv2kta;
	arc=none smtp.remote-ip=74.125.82.43
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3AB1606A32E
	for <linux-cifs@vger.kernel.org>; Wed,  2 Dec 2026 08:16:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3AB1606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=otgv2kta
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-1b59dfe466bso6194585c88.1
        for <linux-cifs@vger.kernel.org>; Wed, 02 Dec 2026 00:16:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796199374; x=1796804174; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=WY/O87aAFSrXpbQ2LyM+6aa74Jo2I2am2S/QVhdPNe8=;
        b=otgv2ktabUWR/xnF5U6vJjDK/OkCNEwzWTXh0x4g9wcG2wgms+fRk0hMaMBzezP6Uk
         F4w+t0xqWohVonhKjJzXLCt3GKD7Ws75yKfxAVAwYou6BWus3dSiXtRwj+BN6SnEQ6wt
         jkD9sYn9HdHIBoEBvl/fgvyEiGbW4nhpeLjKuevzck9ZmsAHMHPkMZIuNIp0P99bIfjn
         Ws3ePgW0JuVoCMxIghlqoiITz6ny+ow+TyvAlPVHRuLH0356J23FdFtYrYdp9odDKSL8
         b//TwPtJaDS95TNM5fNp1iuEZ/KtxY573/sVw6h/NwOyO6khzFr3uHhbPtUU2QspGfVe
         SV8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796199374; x=1796804174;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WY/O87aAFSrXpbQ2LyM+6aa74Jo2I2am2S/QVhdPNe8=;
        b=MrtFSS9ixldLnvCv4Tjig++GxpviUPqqja+OetAymiwHX7xp4uWGuvSaN97jzCwuv/
         bXNtFZohEe8JL+pQA1UKBefV8ZVpk0lGWN2JA09BmryazyE0tcHCyNXoW33LIjs1/ucG
         yxBm04vKVfOCuyTyiw7gNKLkdeB5G4X8sddd+V6hfPMxCeCKq2jqkSSgZ+tm4SaOICex
         UPTbkiSDdP1Me2l0K1PqWHcqhrX2wdbH3NenAzQ/wLzlbUmfTanqFPL2FOI+xqFSzCj7
         89loCR736Cv2LMD0X4SMvj1AQq/qW0lMZ8xQybmF+imFPj1Jsl/qV1uQ3JMBJVF6ih1K
         87kg==
X-Forwarded-Encrypted: i=1; AL+hErHfFMd6IFwq+bOpbkjhQdvfm/nMphg3DNeqcu5pfrrdms4/7Cyd+yDDp+1oVzNIK6OCnzV+ZkBT92Lh@vger.kernel.org
X-Gm-Message-State: APuU4Z+el38x9XJWnCIrv9JqRNp7QS7iE/wYYB/z3I1OfEYFs7xdZIzB
	lMDAHXl0D8jSMoeBAg1YTrnXy9yDXKQmPxx59ZcRGoFnjVIPO1N3L+A1zcrcPe4QBqA=
X-Gm-Gg: AZFdTZfQCchPgHRmL94OWzmwAKlhk9KgFU+2gKg5HHgqk7FzDbaM8StOh0u6fWys87p
	St8KATdbeLCfoSC6XYyjFTkpwIKL5VXCrqgAJYGGgtoIlt6XCTza5mVr5Z/OppgNytVehCmZqCV
	NPYig+rdCnHUbB3obcU0aj5FVSHcFW407GcvQIzwHaeKSS56b0xHQ1dDndur2uCQ4DBbywBwP6q
	ivLKfo+BT+77l7vJbhI5L7RelD6KWYLzOK4z6vtZFuY18NNG1PaN88YE3tMDDtfLr6KKe6ufCNc
	Gpe6KwSv8U+3L8FUCJCRRpMlgtxcbGOEnb2X6lADKl0IOeQEvvN1oqL8TDr5MflkgsNr2/fUPyw
	yHXIlWJ6TmpmSZyNrRvqlj9BdfJOOionPk9vuaULGAh7tw78oLQVnkoEi+L4fleaJ0BaCSX3/wI
	RxCSps9GGx1LvwaDcOlF9/35N0AnPEL2aAEpOylvKpZ2dUyizBnLjVIQ0QDylu3sz+YLhsV/bux
	raFyxQGf5Ey0hNwJmLsDRO5ly/GTlwvm9EfyxvxKR/7rJEGuonj8FK6qUfH7eKarghaTB2r/tNW
	5iJyF2oN3zAWgqOZk9D9bJ9vYd8w4wW27yk8isYm98gMPrRvN+EiwyfN3LFT3ZngKo2UTJ1z/BB
	2iwyzZo84AtkKM+dWrEh7ZOQBnzpAGEXUS5WlNxau9kN+SwvP5w==
X-Received: by 2002:a05:7022:299:20b0:1b5:7c7b:c1f3 with SMTP id a92af1059eb24-1b57c7bc2a9mr27367729c88.15.1796199373515;
        Wed, 02 Dec 2026 00:16:13 -0800 (PST)
Received: from ?IPV6:2600:1702:7bd1:29f:8000::1? ([2600:1702:7bd1:29f:8000::1])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566fdce48sm123760430eec.14.2026.12.02.00.16.12
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 00:16:13 -0800 (PST)
Message-ID: <f491838c-f364-41a3-b886-ec75d281bf03@gmail.com>
Date: Wed, 2 Dec 2026 00:16:11 -0800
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
Subject: Re: [PATCH v3 3/3] xprtrdma: Wake connect worker on device removal
Content-Language: en-US
To: Chuck Lever <cel@kernel.org>, lixiasong1@huawei.com
Cc: trondmy@gmail.com, jlayton@kernel.org, neil@brown.name,
 okorniev@redhat.com, Dai.Ngo@oracle.com, tom@talpey.com, trondmy@kernel.org,
 anna@kernel.org, linux-nfs@vger.kernel.org, linux-rdma@vger.kernel.org,
 stable@vger.kernel.org, yuehaibing@huawei.com, zhangchangzhong@huawei.com,
 weiyongjun1@huawei.com, tmenninger@everpuredata.com, leon@kernel.org,
 metze@samba.org, linux-cifs@vger.kernel.org, samba-technical@lists.samba.org
References: <20261124021842.130141-4-lixiasong1@huawei.com>
 <308f5aff56453bbaaff95d79a1cd78e45f0dc93b.camel@gmail.com>
 <f516ede9-fd80-4c02-b4e3-1d2944d0cbd6@slotpi15m67>
From: Ammar Ratnani <ammrat13@gmail.com>
In-Reply-To: <f516ede9-fd80-4c02-b4e3-1d2944d0cbd6@slotpi15m67>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

> Ammar, Leon: is DISCONNECTED meant to reach an ID that never reported
> ESTABLISHED? The description of ba88a28b47a7 covers only the
> connected case.

I can say what was going through my head when I wrote the code in Commit
ba88a28b47a7 ("RDMA/core: Force disconnect if DREP and DREQ fail"). I
assumed that anyone calling rdma_disconnect() on a connected RDMA ID
would be prepared for the disconnect to actually happen, and thus would
be prepared to handle an RDMA_CM_EVENT_DISCONNECTED. I thought that
checking that the current state is RDMA_CM_CONNECT would be a sufficient
guard. I did not consider IDs that never reported ESTABLISHED, to answer
your question, Chuck.

I'd also like to point out that the reason ba88a28b47a7 exists is
because smbdirect_socket_destroy_sync() waited for the event, and would
hang if it never came. I see that the wait was removed in Commit
4ca76b89917a ("smb: smbdirect: don't wait for RDMA_CM_EVENT_DISCONNECTED
in smbdirect_socket_destroy_sync()"). Perhaps it would be safe to revert
ba88a28b47a7 altogether? Perhaps that wouldn't be correct though, since
then the event could get dropped?

--
Thank you,
- Ammar Ratnani
