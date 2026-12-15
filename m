Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797315576;
	b=tzxaimF7tFcYCTUfs8dBfjK/n2yTi1u5LA3fYI0xjQQSxJc2SomP2rVgquQ6ebuK40ni
	 O1O9GuqoT8mgm/KTKinwARZAF4O75EyD8aUmiwz81XjHlQ9+OV36gkd72MWvzkEwhDJwS
	 NZZY0TRXs0Dx1fMvncAw6ndnQCi5sjvsPiTLCsu50yOSu5yAQPI58PdQ7TnUN5DUT70R/
	 +Bgkgdgn9gtX0x4DM3OD6r3PMZZUDbQIDihweAM780kWIs3J2lvrQsxsdw4C1ED7athCx
	 OuLRxm0DKZNZaNB2e9fqdZGy53l1kuLaYIHxoFQ3U+OP/hUwJ+Zv0miRsWrmIx3u9qw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797315576;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=CjOWkcYFPTZ+8BC+ialJ64VxA0Y7oPo127/SDeNVPcs=;
	b=FHeltc4VGtwkzP7nMq8K6GKJ0PmhG2u5eTomNR3mMZs9x0+4uq0Di98K7QmWEt4B4ce+
	 87J98HEZ6J1YOMMK9BRIJc8a2MpeAZTRgWBm+qUTcv6ZA0waIuCS2SQeDECiSZ3iGD06B
	 PsSTB3cTF9gac7kSAIKwkC7aDG7atd79V/78+sI+JniHgU41kXeFZJOzCE+IL4CR0s4TS
	 zKPvUsGZcYH1mLJ29LNO8SesaX+ff7lFPPwlTvE4ZVrdOPUMhcp3/F2m15JUqboSA45m2
	 l8xAd9pHIQEnCl/WUxYM49SYe9ck3qbHmWJc4SpC4NMPI5hqaV9KW2dMmK1jVxOdH9A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fMEdMkPM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B698E606A31D
	for <linux-cifs@vger.kernel.org>; Tue, 15 Dec 2026 06:19:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B698E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fMEdMkPM
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8b68e59ab33so242199b3a.2
        for <linux-cifs@vger.kernel.org>; Mon, 14 Dec 2026 22:19:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797315575; cv=none;
        d=google.com; s=arc-20260327;
        b=L0kU71YAG81+Km/WMb2FhDermHaVGvCZsDDEFxSRuDONZfHHR4bDaolUyOBka8qhl7
         /T3Mp/qKheopiha2/59ekp9AW0qLu2c69vqzpOH3X0SgUMgb9Dzui+mIKzf8RMENEWUs
         2YQsWOLllWoHt3DOZOg2AF7smtUfUwo6zemeAVFkYTKhL4b+Vhm3qSr4mOudPLWuaeU7
         UxbhAPZ3D2+Sldq9a1XmivA9BWcT/seOfGeBqt51D/yKQt3KejUCJ623U0eg6QTRdta0
         6x/dtrrXD6H3pBdjB6NZ+NA3oF+qbg6u00T0h5hqcB71aeGh6xdfx8EPkASYjroMF5Ry
         n2Gg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=CjOWkcYFPTZ+8BC+ialJ64VxA0Y7oPo127/SDeNVPcs=;
        fh=53A5ew0CVkx7Cbx/7quVjIVUqacF8/jlE5sq7TOUu6o=;
        b=SS6nG/+Vl+9lWtuxY58E/8GxZk0P+TMJaAzLsSebkcxvqs+NL8i5V8MdC+XQK34bcy
         FY3lFTBAbawtyqQ45wc7Zaj2g1zwRnw2RvGkpWQl8mMuPuNReNtrQdWgNdhXL24ix7bJ
         fCks7McuaoR7rivUAxg1MqSGYcEEhKiLlpHDeTWbJ6KPjqase3oZeh+sAXSIl4YSe9rM
         PCsscyczL9gyGtJ4fQouTxaYbvTA+wHieAua6ZE11P3Jc2aDowRLLtpiv42ahl9Wbmf4
         G9WNluO27yuz41AnT8zhychpzzCgEmREnHDxuwLupZLfBxpDEdIKt2svvbvXZtPmwLdk
         LUHQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797315575; x=1797920375; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CjOWkcYFPTZ+8BC+ialJ64VxA0Y7oPo127/SDeNVPcs=;
        b=fMEdMkPMpLjXDt7fo9oSt0hPI/lKMfQ3SYxkQEh6t79kW+7WJkTrpfvkMlUmQGRtwC
         vmNEqRy09U+M8hgUYF9+x7dZXIYvzFJk75Eny0EZUbdFVo/wsOS8odM0ArRDZP+h8xj2
         l+PC6MJpq07vLWCzRdqFJaz0EeThOyBUbJ6qjpZ1eeDEYV8l3ZplzNBBX+TDIhBvEnHz
         dqpxm/Af+IG7dlFcJk2PC33dYvSs7OxYr5JAvVm5X/Yg16nGQqzvJhe4E+DdzqGR2wrm
         PXOeJIDKbmm2vMNEjZ3NeI30+yDc6pcj/mepgpDqc3cHuUTIaPqMxPBdeFS7PsCyfUL1
         zAEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797315575; x=1797920375;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=CjOWkcYFPTZ+8BC+ialJ64VxA0Y7oPo127/SDeNVPcs=;
        b=bhf9WIzQxVx6w/ZC7v2cCNUwXIxoXywGUi+EOLNkWIuFwqYcNzHW+SwKSamTC+rR/A
         fmXkABWiCW2ejbX+TFEHS4pM2SFkeSD4t4iMtvVnmYy5YjGW3LQV1GD43oI0wXvG53K6
         wUn2XophxNzCxJVWwaemWJbtWoR9F80IB+Zj6Bz0PtNCVtUa5Vlz3i0xqEuCdVFspzC/
         sBXTWxINHzhIMEaoFFymgIvryZGTOTHvVISjvZV4bzWSsO3a53zF0zAmO1JzVPwYRCbF
         rtnwBHbv4wJ3UfvFJLBG25u7A51WNPw7PjxcUP3z1x2GEBzn535GHGuQELSoIfUselIt
         6WZQ==
X-Forwarded-Encrypted: i=1; AL+hErEnMqgQV5u0tFdfYP1e63O0dPuEBkMkoDczd2hA0n7KLecF+fD4EselVZj+fhvoRYc167pTxpBUmXzk@vger.kernel.org
X-Gm-Message-State: AB4q+uG9ckHuY6yqo5qMpzkYOpEV7N0s15HgyStzM5r3mFfOmJPy5qh2
	cmRQDvhumdNnVJipstbi2j4bsUbJJFgEOxTPD2kRgN/qJafxNIs/hvKjpPagnuiZtnMPv9Eu4Tx
	x3q96fXCldXXcTgnjmBm1O4ILTtDBvw==
X-Gm-Gg: AZFdTZeHPY6dpRG+YjH7qLmEFgGSsqP9OodVJT8dOZt/+PTzqO1ly+L9fB6bt2Lls5P
	DpYUDBPmWpGrwC14frROdLTOZC5YokJtR9rsh7HU4+679XOpptoQt8Je+w5A28u9d7REuPvlH7z
	20Di78fP+lPLkFpnZjaqJ5U3bHqqaiwNRbsA1YdWcTIjlzmeNIEL5zGeU2NtpVJlMZDF9xnrsHj
	gejSw4TD1/RD4fYaFujPqq//X0Op6TG1GuYP11I1GMPj2A/2THwp1MjlsnY7bRUBUV9ZXKvKaRr
	O5pmQXKDXRUlIdhhwPFglJS192lavlPKy33QxDuEuAe4ekH3glg+6R7WRXoreklHpVeObE4bbqH
	3gGyLpwHzDbl9CpmR+hTT4+//A5s8itwNeVQP
X-Received: by 2002:a05:6a00:1707:b0:8c9:1d91:9815 with SMTP id
 d2e1a72fcca58-8e9e6de62d0mr6443414b3a.8.1797315574731; Mon, 14 Dec 2026
 22:19:34 -0800 (PST)
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261213150920.4180971-1-noppe18@gmail.com> <CAKYAXd9p0yti7Y8HNkenUBaXBoHnySKNC682baP3z--XbH06eg@mail.gmail.com>
In-Reply-To: <CAKYAXd9p0yti7Y8HNkenUBaXBoHnySKNC682baP3z--XbH06eg@mail.gmail.com>
From: taigo nakajima <noppe18@gmail.com>
Date: Tue, 15 Dec 2026 15:19:16 +0900
X-Gm-Features: Aa3M54q4V3vlsQ6au8Yc2IuEvY6lEWJwz1G0HXk8Jd8s2LuPZGpKUPts42QnNfg
Message-ID: <CA+wkgVBWxcxYR_qmZaE-1140CABhQSC0bDWEGfDSG7SmzE+HQg@mail.gmail.com>
Subject: Re: [PATCH 0/2] ksmbd: follow MS-SMB2 for FSCTL_VALIDATE_NEGOTIATE_INFO
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>, Tom Talpey <tom@talpey.com>, 
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>, Ian Bridges <icb@fastmail.org>, 
	linux-cifs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Thanks for the quick review and for applying both patches, Namjae!

Best,
Taigo
