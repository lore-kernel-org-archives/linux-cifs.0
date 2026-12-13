Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797139002;
	b=WJyW82L32PB/K/IXdX28M5tCBeQA3eMSwGcyrHthL+N8H8/MHAVigfbxxtJUNybxYVdb
	 NywxCwvYQS+11+r5Z1t9HshWul+9WDleopYRV0DtBsE9ZVgZoDVzH8xRAvutf7bSxmRc4
	 qGv9EbGIWzXeFmG2Yl37CrRZLLuA15VLcHkJnbJDQSusQplbtrN09jflWHKCRZ3sDY5oz
	 zh3mTmtMPIT8hVsnfb0NsOr/MONK2ZikiS+1XYWC8FeH4xxw3QiCahQY2AcHJ9cQXb8KC
	 jxqAE6RybZ+oz8qZJt/y63z2VeMcOzdzquolNYl3kiRjAo1rhpjK5RVFoMHAXssCFrw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797139002;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ecKMRxuh5EnCcP/6gwQQce1HfUimzGOZjKeki+Ihd18=;
	b=IQiFt2ZWutAB+0rTBxazfE3sdQarZgOb3I17WLxkKcj23qEYQ5q6ujkRlf1OCuiXXTNt
	 Ec5s8nAEGclECIRfU4lCUG39Jn4OyBHtNFln9H4KVZ/knyTs5eu3pQwS+NmwSJ6aV1Y0H
	 3k7Nt0BJCWV2B/8tg9aByYkNFwKD2ed5x7IxiW5HugCgndFi48+Rpl4WZWupo/r+9SL8Z
	 MviMi4YOkDdxd//S5MTZDSmM5akNE8YmdhbazbXBBLcqETHiQq5S8qI9+aV79oh3mw+QS
	 5mGRKCFSJdKV3vmvWy5yZSpbMaAUbAMqMPqVtHF3dmbm7Pef73hIjy74v2XYDZdg3Rg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0JPWsUJq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CA2C606A31D
	for <linux-cifs@vger.kernel.org>; Sun, 13 Dec 2026 05:16:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9CA2C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0JPWsUJq
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f0414c1062so12542495ad.2
        for <linux-cifs@vger.kernel.org>; Sat, 12 Dec 2026 21:16:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797139001; cv=none;
        d=google.com; s=arc-20260327;
        b=UzeIKP9bXNi72s6jlGm/G66tdGXiPNWgcSgKwqJU+0LV+ZbThid+M+tdvUmRDDUso3
         oi/ItAQzyv5A2//5kU2LtsuKvmVnPTdkuCrL2Wd/na/d/dQJp4s4duqmi+qngjejraxJ
         0kZ8FlEXpfE6UQn6Bi8Jr35jE5wbVKJGC2VmDbPG/DWoPC0iGhLk4TrQ9AFF614qbukl
         557iAe7kC7mazTSPxSEgbxSH8iS6tGnqYxc7e5fecyeQU9Q2IG7GBl3k0mpfgE/qY41/
         WcYRrmG4dy9QQJeuMXvAj2ZGHxHAmKgEE2zmZUWscP6CIcaJe/rnpZj7Yx8E3DZIJ86N
         k7PA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ecKMRxuh5EnCcP/6gwQQce1HfUimzGOZjKeki+Ihd18=;
        fh=kyUmBcJ43F75fJPuhUaVBi2dkWfF0h8hp0kZyHPjDU0=;
        b=L4d5qbP7b5snuT2GcRhs9EcZnGsgSk8M+/LuBVpGjX4uijSRakQtoypy8mQorW+8bX
         5lVykoY44hd+e4r+mH2jK443ZQYPFi5j66+WmXqGMFzosjZRiAIRVau2fxpXj4t4gK6q
         G/tkj4npX+gI7bNCr+kIGqgEYO0oxHYQvhe1eJP8eloml7MehwjnlEGNuD+qQM2KJowe
         A25KrBRdI9QdGFuH6Mr9g94M1h8DSHeTCIiKLtHSdWOm6Y2Cibo9xfzCP3fUPp9OLsFr
         fVelQJ8OopjDxlsIDNPeSEf7dwmXff5XB+fFcUNYfWgPgLtg4HD99VbTsPByIHshZFIP
         Orzg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797139001; x=1797743801; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ecKMRxuh5EnCcP/6gwQQce1HfUimzGOZjKeki+Ihd18=;
        b=0JPWsUJqhCLc0ni6bbm2pyjlrzv/CxrOWbQTUtWXRSbN1XIDRHGkfmNJnKL4/UEPLJ
         7REgRJZN0iM6qfGgfcdmyGFsZAu6SbFjw1gty18XzoKmhxlzKE41VDaZZfIHTawkVPR1
         knMUL+vKD8ob/BU+qvPobZycgsH6hrojSlmmu0WvnlnAnsMVbHtihBdXDLsc/tKX0L+s
         aM0AKzrjdqHapB2PMcAtzj4mJepqtL6keLrHslpcx8P1UH6v5A88M+HRPaf/lrJ7jKNb
         SmWXf1OhF7lT7lqvprO7y5+8B1J24r6LRc8b4ZqWRrMFd2Pt3Lb+qrCYXqacC37Qc0hN
         RVvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797139001; x=1797743801;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ecKMRxuh5EnCcP/6gwQQce1HfUimzGOZjKeki+Ihd18=;
        b=vh25Yd5uoKgrrYI5uTbVWSodgOiURU1xnNA+mkz//29J3w0jg0QWas73nIFbIq/+sy
         iecp0AIo8hxAnfmXV6zr2Arbg/PScJEl8Zs1AOi13cK1fm2FfF4L1hwSW42NmzqD0SUu
         uvXq6819M+oB6c+xSiuZfGA6lPV3bn0WZh9DAXX9ecQDMoTHl0v2jvXbWPSftZ53bdMJ
         0riIE3Aq+k1d2iLTwnM5R7lMljUb+alB0oUtm7okuYH3XXFn7Z/wZsQBLsFEInclohqR
         Tpca1lZEWwAP2rOyTxULg4rEjrdnGmAoX461ATgSXQ41rJiaCWXUAXqfwxLX39mGMmk9
         WXbA==
X-Forwarded-Encrypted: i=1; AL+hErFIB+uG8Clbn23ZVHfsQ48njeh0NvuQS7jOl2CCu+mF9+MIrImDMOjBJ0+BF9iAeeQCaL48G2hBGErf@vger.kernel.org
X-Gm-Message-State: AB4q+uFs8L7FZdblZRH2QfFGsVHDvvtpSXAInIMKybu0ValKzHOu759G
	c70hTIOdUQgwc0Xrjo6AQnM0JJgl6GOkDFe+ruzkWPdOpCBm9KIbdrPuEnRjoJXY+I6IRvN1aON
	3knxthvKxk/HPfJLd07ilRkFVembkLA==
X-Gm-Gg: AZFdTZdQeeWtOQH3gvP47f1AGMiSBUvM9E4idLLEmR3wmCI1WJnTD6R3yMoDn/PgP3y
	bIO0stVS51BJUBcFrPUVtGfLXdqlp130R/hj6Wum65ozGw69tRYRghaVE4/JuaCjHBYnu5i54Jy
	fZIJrVVWfyU7pjegxVEvpHQIQF80o8S8PIvnfs8Yj+FowSGP4k+CMth75pR9YPqC9Sr/ckL2pxY
	KTi4N3Mue1sJq82pphsvBnMLKXqomuKcQyW9r1ymCK3wRJWWojIsctWWRTDdqE01AQaoZ1CZhKH
	Tz0p5gU5CFZ25LpBSQRUUbPN+W/Cna9tJYQ/bUpYQlCk4p1wrHQ4dIKy23C2QdA3V3LGYRAAdg9
	T5XZy9LBzfmuu23b2Z8bEQgZFpSGf8qafCqknhSOS4ifiqDeRcLvgRNe6snis7sV54uLyD47ojH
	xAnm87JZyn8GF+vg==
X-Received: by 2002:a17:903:2285:b0:2ed:21fb:e762 with SMTP id
 d9443c01a7336-2f49f51928amr25350355ad.12.1797139000739; Sat, 12 Dec 2026
 21:16:40 -0800 (PST)
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CA+wkgVBwKfDNz1fC=wsX12f5aXqwsLO0h0OUuGEzFHhZeEwMmg@mail.gmail.com>
 <20261212234707.7473-1-icb@fastmail.org>
In-Reply-To: <20261212234707.7473-1-icb@fastmail.org>
From: taigo nakajima <noppe18@gmail.com>
Date: Sun, 13 Dec 2026 14:16:23 +0900
X-Gm-Features: Aa3M54o5nWrLocA1Xyr4-q_030ao6C8I7K9ejdC2_LCRb5wn_kMYPeIImHobLlc
Message-ID: <CA+wkgVCyqqg4QB8oXHssA_Oui+8Ta4kqkL5RqxP7bDa-6zocVg@mail.gmail.com>
Subject: Re: [RFC] ksmbd: validate negotiate info on SMB 2.1 connections too
To: Ian Bridges <icb@fastmail.org>
Cc: Namjae Jeon <linkinjeon@kernel.org>, Sergey Senozhatsky <senozhatsky@chromium.org>, 
	Tom Talpey <tom@talpey.com>, ChenXiaoSong <chenxiaosong@chenxiaosong.com>, 
	linux-cifs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 13, 2026 at 8:47=E2=80=AFAM Ian Bridges <icb@fastmail.org> wrot=
e:
> I checked the current behaviour on ksmbd-for-next (cd6a6303c644) with
> a signed FSCTL_VALIDATE_NEGOTIATE_INFO request. The results below
> match your description, and every response is signed.
>
> On a connection that negotiated SMB 2.1, a request that lists 2.1,
> 3.0, 3.0.2, and 3.1.1 gets STATUS_NOT_SUPPORTED. On a connection that
> negotiated 3.0 from a client that offered only 2.1 and 3.0, the same
> list gets STATUS_INVALID_PARAMETER. A wrong Guid, SecurityMode, or
> Capabilities gets STATUS_INVALID_PARAMETER as well. On a 3.1.1
> connection the request succeeds. In every case a signed ECHO on the
> same connection still succeeds afterwards.

Thank you for testing this on ksmbd-for-next.

I don't have a bare-metal Linux box handy, so I set up a local test
environment using virtme-ng on WSL2 (ksmbd-for-next at cd6a6303c644)
and was able to reproduce these cases as well.

> Your proposal (b) makes a mismatch end the connection. MS-SMB2
> 3.3.5.15.12 asks for the same when MaxOutputResponse is too small to
> hold the response. ksmbd answers that with STATUS_INVALID_PARAMETER
> and keeps the connection. It could be handled in the same change.

I agree that it belongs in the same change, and I see the same
behaviour for a small MaxOutputResponse locally too.

Since this is a good opportunity to learn the codebase, I would like
to try writing the patch myself. It will cover validation on SMB 2.1
and the 3.3.5.15.12 disconnect conditions (mismatch, 3.1.1, and small
MaxOutputResponse), and I will send it once tested.

Thanks,
Taigo Nakajima
