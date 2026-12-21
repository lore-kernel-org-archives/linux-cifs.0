Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868704;
	b=HhMHY1ajJ0I0fgoz6bT6F3gPdigsAEYxKJpn4E1rr182unl5EBzVS6WEQVpWzuBkpEXd
	 Q3/DDLoveTZUW3BYGeRsg1WTpB+V06VzKET8r0bdiGaLRsSf6asLe3JKED/qtIaRJM28l
	 YoN1VejMzGUKnaCyJX8PH31ZV6HHdO5ZYHZrx/msQp4N5veizgWAItDv2OKNvg8hG8pxt
	 tZYGy2ZBY+oVRLLIRfNnHk74+5HfQN8M7Mq3+7VhmYwI1N4bm5lI0aIQwzXgfEGewOXyj
	 7Z/PScE6Zmq6K/HDVSpMnGblWQKqJ6J5ohMM0QFOOUNAa6KfdOee5xfBGY6yHh6KfJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868704;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ITHAMN5xFzxNp32GypBDAJIJMZjr+NZhRXsRonvN/NQ=;
	b=tncjLd9fYDZMeNCWS6SS12aYE1UVhTfGOWk0Q6wiwvTW25weIj/nGu+glg3Ydy2G7RdN
	 4LplRpWn0gojbJXhdST9yXSJv/N0xKow0reEfviE2kwlOOhQqeBS/AGPiraP/LXTE/ZqC
	 sunj/Uwr20Aj9mzFI+jHUmGeRKEg5uwvyNEIGsijrJp+xCl4yklvGHl0GYJtFaLiWfFmu
	 J0XHk8AQtKp/NE7K25FyuaIM8QmpFkZCOxevkCy0U5lhO9VmRk6r1pe8E/zKhkt6lLiWP
	 JNrEft+mH2VgQETTyfnRkEWhBy7MDuweUu+kDfu6HqwgPLsYK6pj+0AaqUsRaB2pT6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u1gAxzhc;
	arc=none smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68107606A33A
	for <linux-cifs@vger.kernel.org>; Mon, 21 Dec 2026 15:58:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68107606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u1gAxzhc
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c5678b92ac1so647221566b.0
        for <linux-cifs@vger.kernel.org>; Mon, 21 Dec 2026 07:58:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797868703; x=1798473503; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ITHAMN5xFzxNp32GypBDAJIJMZjr+NZhRXsRonvN/NQ=;
        b=u1gAxzhctt/BJKdi5cwT3FwCAJi95Uoof7YUGWUWLGBoEbj/7EebnURVqRX+m0a6v1
         /+SRAZ1AnGgxISbKAZSfLUmnEM0X8w87QOCna+l2simHWYhadFUbcTPpzm/m1F7cDAFw
         aVMXjx94iV8B9rtnOSCwGhHZCt0T+O0yotyRDo9QpbiXlnuU/6LZOsyNHvJuqmBb+R+0
         tuiZIfk5JzNm2j26+5sXTh1M+i8/l2diPR8Ubbyckkg0LRASrRnPL+QeeFH0Yvnyg7IX
         5EjcQHSJuFxpYQFMOvfwhLbtm0BKnZhvv+wXEL58v53/0/QYXuP+YeskO/X7kxPf0sFh
         884A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797868703; x=1798473503;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ITHAMN5xFzxNp32GypBDAJIJMZjr+NZhRXsRonvN/NQ=;
        b=l8Of7pLw3VQjZPWFw1s1DQvtzNNAvAj55rZbiyDmLOLFy5p3kuQcp1zj5MHVMx/zMr
         eY9zOQfO/ISPypDDEgnUKjmJI2G/rj2DoraWgVncwO7jLb4KlqRxmmvnFOLw2pUHhqI8
         nj1rlDnGuIn3tIpxu02nQjq5Nlh2bsg8fnpJItjov8tsJxaoX7rgkPIUoHhisNoo3U/3
         Dg7VINC/HIGQUeW2VCGhzio9XHKirGkhq3uNvR3T2L8w7YFnDoXVpPYAlSIkTRqm55h3
         nql5avOXHoG2GT8ZeHjFV7JuCmz1foruzp3LqNTHc9Cq4NyngxF1GJkwMxSWYCmH02yL
         bOCQ==
X-Forwarded-Encrypted: i=1; AL+hErH7Z8rvHE7G522iexCjRO/8F7zAxES1p/siJtkxEYGPqBPXj2+UQZsMLNTwCelcexOB/bHW44gDqy1P@vger.kernel.org
X-Gm-Message-State: AB4q+uHFzvpq4q6DHHMoL3tVYw41Cv4vfoN7GvDusKF7Y76DLmZRaOQN
	8K6fNALTAn+EqdnV2YdYB21qPmAb1yul8EL9+U7QaUY4twuO14aKMsI0
X-Gm-Gg: AZFdTZdeNtsx/bagQuJBG1Y0nQ6s3DsfoXhdtRIR4jtfkql6bDDcYQMlAX27a3n5MWZ
	nOKLu/98jnkdiPNMsjh2P7z6nbtkNr30E6W4K5N4ScraDgKJoYopbRco8hgLJ1c6H/1LZ8gWp+v
	l4z1M9Zv8VtHJ0+wAJAxPbXneajqzcE1HHRTrZaUO+p9IYzJszfXb6ZgfNifGudmYejobufFnnT
	hcgWdiC+osTiNd2j29uXMPYwzq7x2qTaMlTzgAi4ZyOhvsZUOAFDEkrgIDLyRwGm+ZwkIl+Tu86
	rIbR1/27eXkhCM955/ELmV2371dWgAtGlYxuzN/JF1FetlKDCw+O8STMZ5XfPlhODo0lFdgP5Xj
	5nh29RdHnyQGI49a/kyG9CnRDs9WJp6Fx+9+tV+rO0REgJ5gmDKCwh4BIPmdISRdetLcwyOWf8t
	LIn0MUem3pc1OJHWRtX0T8g4PWJtRVZIHHU6u2e7H6+WOtDlOqOoWi2frzuX2D3kuQnab6k95wF
	l5o15dpc+O5QbAHnnniMdayHWSPD5rRvvKdubjrSqd3Y1na40r0edi0E7rPHR51BMV7IZlRtmku
	uP/UY2YJmnpt3dwiEPJeJT6ED7v3HWYcoGrTEYmZhdKQgpHKqZUYcJoTcM9foXlFuJGPmbywxZ9
	rbUwnLWrJoYSOCAGjo6yq3lFfEt4P/Av+aw7cEa++2Crv/Li/7TZMQEIhnPVF0fw7mil00Yx6fb
	J2ddIKLyopDcnFussSl5Lea4vKeoDas17Nho7nDkyj26zWP8Low6hgSvUZklG5w7ND/DxNo87KU
	YhHeJaGrOsCeR4MzX8l
X-Received: by 2002:a17:907:72c5:b0:c52:55ed:709f with SMTP id a640c23a62f3a-c599c20a6d9mr468689866b.5.1797868702655;
        Mon, 21 Dec 2026 07:58:22 -0800 (PST)
Received: from localhost.localdomain ([181.116.95.254])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a438e2fsm182512166b.5.2026.12.21.07.58.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 07:58:22 -0800 (PST)
From: Taras Yanchuk <fotofiles@gmail.com>
To: dhowells@redhat.com,
	pc@manguebit.org,
	ndokutovich@gmail.com
Cc: rus.roman@gmail.com,
	netfs@lists.linux.dev,
	linux-fsdevel@vger.kernel.org,
	linux-cifs@vger.kernel.org
Subject: Re: [PATCH] netfs: Retry a buffered write if the source page was unmapped
Date: Mon, 21 Dec 2026 12:57:41 -0300
Message-ID: <20261221155741.58242-1-fotofiles@gmail.com>
X-Mailer: git-send-email 2.45.2.windows.1
In-Reply-To: <20261221153947.57381-1-fotofiles@gmail.com>
References: <20261221153947.57381-1-fotofiles@gmail.com>
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Please drop this patch. Nikolai Dokutovich posted a fix for the same bug two
days earlier, and I missed it:

https://lore.kernel.org/netfs/20261219023133.45-1-ndokutovich@gmail.com/

That patch also reduces the chunk size on a retry, as
generic_perform_write() does. Mine does not, and the Sashiko review of it
rightly points out that it could livelock under memory pressure.

One more data point for it: reclaim is not the only trigger. On mainline
64d0b2eb8742, automatic NUMA balancing alone made write() on a CIFS mount
return -EFAULT with plain anonymous memory (6 of 8.9 million writes in 60 s
with a shortened scan period, 0 of 10 million with balancing off). The
numbers for "patched" in my mail are for my patch; I have not tested
Nikolai's.

Thanks,
Taras
