Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798324906;
	b=0teOHbJBEzDw0LQP60FIs5ZE9WI0cDvdm7I9yrFnCWxj5nnMlFM5NtNLT6tzFGuIaXNJ
	 fwqUVwF78HfufMILHUJtV/zRUVW0UKe5noiyD42BSYFy9r5/cqN7/Z5MdqjMfhXI28wHx
	 kH3NpmmclX0ACLNzvFWFNYbB1cfxsK+ZhFTMAM/A0m765x2oQhaoVe2HXP/1sGyhWfwrq
	 xjnTavE0dl0jaZnmcp1OaAPP8+mk4BRYW6rhNsKCZbzhbhCpKVclCXgwSwK+I3FcudXVQ
	 MdlQqKiEFOhD7tu+j8KBX2g1O1cYDTwYajdqmJVgc8uu6iQ1wf01Orj0zqAVSqOZsWA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798324906;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=mUZgQwcrzcmCzAt/DveUQby8mW1PvuwyyRM4yizpvSQ=;
	b=q+hHrq/OXr9N0hoODiBrgZ8Ka/Yuwjhk6H1tOHB2V1Xml68Pq2JB6zal1DiCZLYJ5hfb
	 vjryfbT3V34dFhlpa5znOXsELGOWzkWHWGJGdsOUypXqOzbcCJ8JdbLOIPINV/ANrvotT
	 aWCQzAqAIzJhIiIc1KLIQzGJMBQQ2Wh/Gi39VclEOaqq7R5hmT0vIUW98Ui3pu8dLsaCD
	 BIsRVeRH5wCOAMzzz0Kh2QzDWU4BEvw4Tu3Jne8opaIT8k0S3Aoj3sw9OPrAYJ6Mkrb2r
	 BXQSxnmGA23WEeku7sW9qvH1Qjpw2ZARO89tT4t1IUxFjhcRLDhNxxi7MuoBEdODC5A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="cQQI/WPi";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DDAD606A31A
	for <linux-cifs@vger.kernel.org>; Sat, 26 Dec 2026 22:41:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DDAD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cQQI/WPi
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6b587538a37so4959378a12.2
        for <linux-cifs@vger.kernel.org>; Sat, 26 Dec 2026 14:41:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798324904; cv=none;
        d=google.com; s=arc-20260327;
        b=adG6v8tOGBxZ8QLk+reGMJuoGRwB9zvp8cPSEiXK1w9xokfbEGluIGrSCuZPiI8Si1
         Ckoxuu1fVGKUUjEMCInEskzw72KYtY/gi9enGUAjiS9OJYsqJMWGOHtwAWw0MfcOBeh7
         8rHrPnt6qxVunWiuxHCCspxAKy5r+NT7fu9tK2rO+bhlpzeRlWrka3qv2mKeCnv9GCTd
         PfL9q/B4uti5wfL53qeU/PRmQ3Xq2yEa2+bP1f/34xDuYul03tUkyb+99uDrmPKf3b84
         geJgkIAdWnVfo/nonizIO+SINSfVDTCiTF4cWVwFVNvqptPHadtaQaIVZcbQ3MIPihEo
         mpMQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=mUZgQwcrzcmCzAt/DveUQby8mW1PvuwyyRM4yizpvSQ=;
        fh=qKrb/Bnzpiy2sRI3d4lT6BUnygSdtITudhtbiJ06kRs=;
        b=ewCND6tUMSq64HVftIavNsqSZlvyUK0AS7rExEYBvvahs24swjYhUS962a5shV3q3o
         A9ZctFwD88ySMbei+dWraq10QQchQzDuvzermBffXX6wHu3wHolexRQP1jfftAMRT2NK
         b+93E5T8+CK22QqRZMJTil39YAYGlD9HF86XX3nPX07iI/+Unecp7c9wntSm0A9hj2Rx
         d/b9TA+GlvpQGKBymbyWdxDP8K7Cm9W8o68pOYJ19RjtNN2StGR3Q80TXwKA7JKZ3Ewu
         mZ2RVgoblZASwtQDyv7o/RV174ZhWS4DT0diaQbMinih3jltMIBw+quyiUnY8xV5Tjem
         mdag==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798324904; x=1798929704; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mUZgQwcrzcmCzAt/DveUQby8mW1PvuwyyRM4yizpvSQ=;
        b=cQQI/WPidoxahueaaj0Qrt0bmeEUjmqQEaIBH479IwGJfAb1yctPndyU/Ph3IM41CM
         oEjtzd+F1x4HbFxzau4m+E8CydXoO2RNIIb0JhIodPG6sagT9rIiSBfMQQmgC7JJu/GB
         7ACHr/GC22SpeuzYQoxMd5+d3dRLiYvMCP4eLq7ukYYVmDvVuXBhvZiiN9Sq5W/Lk77P
         rv/4gRkVFvNeogqVSLudwv4Mc5+PXe0MR5elblcMy1PL4d3wLqGHLWHAEb1zUmjeM9ZD
         w/52yPW3BkIQN0HuR0dH51NJAwlCnpZWmcSqxVbCgG65mX23u84SHIpMunO/EGT3z0Pn
         tiJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798324904; x=1798929704;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mUZgQwcrzcmCzAt/DveUQby8mW1PvuwyyRM4yizpvSQ=;
        b=M311NAhp5dSioZdYHGwmf/R6tULt/s4U/L3EXBLP+5GpZBk2SFg4r5Q+9Aywh+G+2p
         WWZJu3oIV8+6IwXL19HJ9QKV48h+t2YbRGpyNIaxZifDfHwR33WDMBphl1+I1MToDa7V
         zrgVBbj0a2GtWVXl1+8clK7LVNOCj32bEUfOcSv5OilN8h0N9CFqPMODOKVzSE8kU4wR
         mpLJwLqaelVtjadE9JgvhgMb/jaEpMetpr7sRicKwwi5ZVbGlnDlA7mvT18mmw0Z94Qs
         a6gLsWFmnvsnqDDOkW5drVR/V3SVlKvbc/X9N9IAgRSe3dje1pPF3hy7sPkaOH4Phk5B
         Vy8A==
X-Forwarded-Encrypted: i=1; AL+hErF3a3P7nL8DNvIeS2D0ryQ2aX5+E4DS1Yi+MY4e8JJFz3mmIJnLjCfVf4+UlDCwq12A4HACLTtqfUU+@vger.kernel.org
X-Gm-Message-State: AB4q+uExsysrLkRZY5BCA5EGg8FBY8YDLzGazFJUgt8aY5pquzKt5HrH
	8SFfhiWXm7C35lEZcqS0faGsUFoeMlB0A/vZkLucNmz6kfefH0KkbeYXjb0+KlZrDLRnkmQDjSJ
	X1o0AUssPsilH5niL0iBrIjN3ZR/zRfA=
X-Gm-Gg: AZFdTZeiau/sAXU+rojJswmreFUfAM74rxumQCjAJ9N8wlJ8Ot0Zdt+E4VyH6PJhf8j
	e/RkNVxaq37hMWskLdSj6sXaOHKGd/6GTRHHbgc/IFIqQs6SOFlEXh/gi+Bcj60W9qSMn1XCu3G
	jeF7K5gj48t/cfL2yMZnp/mF/TTjcIApa2aAvKKaHEYE5USGH/2sRhBLl+danUjxdHeUu5RW5es
	jRPA30i/jdS9GGBqKRbIXuQ+mT8lMsLZtqQq309gt6hj0DI7piidaYwsaIxfR/uPJnGp2KObMUh
	h8Yuk8oHMjp/pd9ppRyD9c+lndgOcC3RlavE6BFAACustNjBvjCwCXfBzT8w3+wgbi/6OfthG1M
	J0WPF2idObNH4t0pcFGWg3KZXSJ3XGzLvYcgtx6hrlUfX+QQ6nzdEonsNUGxo3qJWZ57TjgyU6a
	mFJMNbO2Sy0YPF9+t4hGFUfN7SMOPHw2MpG6tS94q3Dsk=
X-Received: by 2002:a05:6402:450f:b0:6d2:2776:d71b with SMTP id
 4fb4d7f45d1cf-6d2ffda1663mr8282910a12.29.1798324903840; Sat, 26 Dec 2026
 14:41:43 -0800 (PST)
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261224212337.66978-1-mike.michalo@gmail.com>
 <20261226222022.2948575-1-icb@fastmail.org> <20261226222934.2949939-1-icb@fastmail.org>
In-Reply-To: <20261226222934.2949939-1-icb@fastmail.org>
From: Michail Andreas Michalopoulos <mike.michalo@gmail.com>
Date: Sun, 27 Dec 2026 00:41:32 +0200
X-Gm-Features: Aa3M54rPMhf3kn5wDbTr7hjMMFwFqbifqTzQtSBTclPRCeafztgGSIX9psObiZQ
Message-ID: <CAO+rqLj3zB-yYET5u3oaf+Bjdr2Fts28bdirex+DOpx22F4ziA@mail.gmail.com>
Subject: Re: [PATCH] ksmbd: clear the cancel callback under request_lock
To: Ian Bridges <icb@fastmail.org>
Cc: linkinjeon@kernel.org, senozhatsky@chromium.org, tom@talpey.com, 
	chenxiaosong@chenxiaosong.com, linux-cifs@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Will take everything into consideration.

Thanks a lot Ian!

Kind regards and happy new year,
Michalis

On Sun, Dec 27, 2026 at 12:29=E2=80=AFAM Ian Bridges <icb@fastmail.org> wro=
te:
>
> On Sat, 26 Dec 2026 16:20:22 -0600, Ian Bridges wrote:
> > I did not find any issues in the code of this patch, just two nits abou=
t
> > the comments.
>
> I forgot to add my tag.
>
> Reviewed-by: Ian Bridges <icb@fastmail.org>
>
> Thanks,
> Ian
