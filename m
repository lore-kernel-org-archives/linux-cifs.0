Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798460516;
	b=eO8llynEwK13Ed97SoO5FAMGuNTHpzXoMQeNL7f+nkuzN96jZ7Wm8MOZPPdQaTKHgyNV
	 +8T349G6eCgODuaNsLnt8LVV0VfQKI6mrTslDk6HAspvt4lSIpcKzzMqvNLBy/RayNLEm
	 YBg2syThpz3MFdhGTvHSackj64braILyrQ7XtmoaPVzYcZBrLzrSJ/wFO7RPNpcE9er1r
	 UWKg3TZNZu3AOZ9wdYreWqcU+EVHQbtN1SlXCyDcKLSpKe98/Lm3so74GfKjiQ7mVvrcO
	 DDb3s1bTWhoB7nI13io6Lgd85dKZtDEQVDrbtOlWJIm5zCQqxwRzHOfjNU8ar7WWqWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798460516;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Content-Type:Content-Transfer-Encoding:
	 Mime-Version:Subject:Date:Message-Id:References:Cc:In-Reply-To:To:
	 X-Mailer;
	bh=ItVjx7DT8s6Mqq4SNuZjqdpY6vE6E6S2e6owPWIZqzg=;
	b=1ZqWdzLI6G0BNj7A8GswaaqeDAxjvzkHbl+LvNpnrW4rzd2UyigOghikad9XjKe4djRf
	 hR5pyQX9oApVvDgv1qTZWL0DDF30WlmNw4BE0rDWuN+EBz5Xsiqy6rdaWPIQx1M8BDMOO
	 qiIpfGorHIDIL3WL0Lo7vcJ9TULHvjm8uVxNAA2Z4bTfzCK3GRs3r5A7tRM2lq3EJd5PL
	 SN2MWULsAH3/yqL9r4qC/V6tbyWXJPSRXWy5rsT8sMF8UwT3mCSZt+LvOcKySdjB/f06H
	 kL0Wld2MYjrfgaondMitG6+D8jJGzNO7eN+fiLQMF6KPEtuLxdhryn5zkvgepapfRqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eeODDwq0;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07FCB606A682
	for <linux-cifs@vger.kernel.org>; Mon, 28 Dec 2026 12:21:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07FCB606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eeODDwq0
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4f15e363f36so1730998f8f.2
        for <linux-cifs@vger.kernel.org>; Mon, 28 Dec 2026 04:21:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798460514; x=1799065314; darn=vger.kernel.org;
        h=to:in-reply-to:cc:references:message-id:date:subject:mime-version
         :content-transfer-encoding:content-type:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ItVjx7DT8s6Mqq4SNuZjqdpY6vE6E6S2e6owPWIZqzg=;
        b=eeODDwq0+QJ8bFhI65cODYxvi/g0aYRHLh9Pmw2kZdxPcMTzw059w/pINZ/YMDWvoo
         z5N+e8fvZpBvWfhxtBMdOMa3UsuoTeMtIpg8CAlu9XjUBaxeB7kbxLe+uaCpbF9n0bsD
         +yrQEn5up9ATE60MrB3sTR5H49a3hkd5TSd7BCV4Agvu4tIQEu41lpm855/4R/NqwW+P
         66BVZBxW49jKe66Wws3I60/yyuB5i1oNulQ1FAYFeqgYnZq7U89gvIbmkHoruRlYoY5q
         ZDA09Ww0KU7H9YBoZD8hrDkX3iv32Qan12JUS6ycux8jgel4r4AGDgUH2T7to2DZbmh4
         wohw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798460514; x=1799065314;
        h=to:in-reply-to:cc:references:message-id:date:subject:mime-version
         :content-transfer-encoding:content-type:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ItVjx7DT8s6Mqq4SNuZjqdpY6vE6E6S2e6owPWIZqzg=;
        b=C3eC6/DrJkIeiMZXSfUtwghQ444feIXtwuQr5j1Ib8k02ormNy/Z4+j+D4wnz9r+mf
         jvL1f8fNwTYs51/N6FeREnV7DGYnqvY0kWwAtHcOsRM+AmbvCMBEKzGOdi+cZDqsUw5Q
         SVX34WAoE7oY2c+oDpkVwCQYu+LjQOm9UQOn9MQDxKU3dq0O7Q/kecWgyq63mKuUMjGX
         tG9IOfmpuLKPqKAVvDPgVk7nR2tY8UGz7xaM+VB4mbBUlMEC4PPmjTKcPQ6SPZF9MeAg
         KzieqSVpYjezXVbDhbra9Zdu24UomvEoNn0wHCBDWgschdrgsFZsbB66q/341NSe2GtB
         InlA==
X-Forwarded-Encrypted: i=1; AL+hErHGZPuP7yEOoRRUuX7kSPyY5BbzyDi2tUBq6OppeP/u10d6jLAIJyJAoike6Z3c7KdRMjZiAO9gxUx4@vger.kernel.org
X-Gm-Message-State: AB4q+uGYJ2l8zpCzt7TjezlidS52ycsSYunXkEQPyHCUs4BqAHnbEYy9
	JfFm60jvPzF96Yvwe+lkJ2dn16Ny57DinXf/QKVJzH2aLFIzApm+trn6
X-Gm-Gg: AZFdTZftdOSryX6iBEhcC7q3GNRRY66PiaslTY4unpbXd4BBtb1pNNwo3ajdalKYsZZ
	lex2q0TeqHIZ3g2icQDuAatye/eynDdZaDo0WhBv9zsU1MOqLBcaM16gqt5m/sncJMJwBA29p4p
	a0DD6yvAio6mXGFsQXV/MIBH/1kACCax+G1FYfVK0cyGSHlw1MXuvf6Cr2bRk+AGWZ2t6lPPi3C
	65ZlbScIIyV/8MfqOBjdj9rFQzYoq0TJ2a74id4Q6SbZicXG+1MdMkD/u/NeGdCEw2LUcbdmkDM
	s6BdzZr3G1Ly4Lrf/IEyjIKjBa+ezpLID5Az8rwK1xZl/R80VnCKG8nWlGYjJ8rVZmyNfLJ7bgz
	ZEuHxw9w0ySn7d0FvY+8GG3eeOnqvPqHYgo25vp6KCNhEiPkwFw3QMSM1mhBbKpDE5wHltX3wJj
	4lIpIa77IJ2FQSZAq0rsmq9KMW2/NueG4fByomV9qRucb/22eGOBShxa3Yenolzv7jmTFVwsOd4
	iW/sAf+1+YE+Ot4cQqxSkNS8ZRPkG6HPh7uV9h4VjNgQ2Qfp9JQUpjhKaZ811TuqaSoB4Dsg+CP
	9+eMDH9Cp+N2WsDwf+XpAWK9/f0oOv7bmUuLnITakq38BXh2uncZfsML6hv5fVumWxI4nf1T4e1
	7v1OKOOhiTFREYSM0ve+pv1p2WbOA
X-Received: by 2002:a05:600c:8b32:b0:4bc:549a:d69 with SMTP id 5b1f17b1804b1-4bdcf8958efmr289178515e9.8.1798460514071;
        Mon, 28 Dec 2026 04:21:54 -0800 (PST)
Received: from smtpclient.apple ([2a02:1388:2a00:5050:19c1:40c4:a2dd:92ee])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda3a8ccb2sm491598685e9.1.2026.12.28.04.21.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 04:21:53 -0800 (PST)
From: mixalhs <mike.michalo@gmail.com>
X-Google-Original-From: mixalhs <Mike.michalo@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (1.0)
Subject: Re: [PATCH v5 1/2] ksmbd: do not turn the ACL mask into group permissions
Date: Mon, 28 Dec 2026 14:21:42 +0200
Message-Id: <21EC3DA5-BC5B-48AE-BAB1-5EB90606205C@gmail.com>
References: <CAKYAXd-ob07WWcLzBasP2NiCRMQ5Aq4BGiA_oXRkqGjrfuqsSw@mail.gmail.com>
Cc: senozhatsky@chromium.org, tom@talpey.com, chenxiaosong@chenxiaosong.com,
 linux-cifs@vger.kernel.org, stable@vger.kernel.org
In-Reply-To: <CAKYAXd-ob07WWcLzBasP2NiCRMQ5Aq4BGiA_oXRkqGjrfuqsSw@mail.gmail.com>
To: Namjae Jeon <linkinjeon@kernel.org>
X-Mailer: iPhone Mail (23B85)

Hi Namjae!

Thanks for the feedback, will take everything into account for the next batc=
h.

Happy new year!=20
Michail=20

> On 28 Dec 2026, at 14:07, Namjae Jeon <linkinjeon@kernel.org> wrote:
>=20
> =EF=BB=BFOn Sun, Dec 27, 2026 at 8:33=E2=80=AFPM Michail Andreas Michalopo=
ulos
> <mike.michalo@gmail.com> wrote:
>>=20
>> Hi Namjae!
> Hi Michail.
>=20
>>=20
>> Sashiko has a point on 1/2 that my commit message does not cover. It says=

>> which checks of vfs_remove_acl() are skipped for SELinux and Smack, but
>> not for EVM and IMA.
>>=20
>> For EVM there is one difference. If a file has an immutable EVM signature=
,
>> vfs_remove_acl() refuses to remove its ACL. With this patch, the ACL can
>> be removed if the owner, group and mode stay the same. If any of them
>> changes, notify_change() still refuses it.
>>=20
>> I think this is minor. The old code already set the new ACL with
>> set_posix_acl(), without these hooks, and nfsd does the same. The EVM
>> checksum does not go stale either, as it does not cover POSIX ACLs.
>>=20
>> This is from reading the code, I have not tested it with EVM.
>>=20
>> On 2/2, Sashiko is right that there is a small race. For a SID with only
>> deny ACEs, the current mode is read before set_info_sec() takes the inode=

>> lock, so a chmod at the same time can be lost. I can fix that in a v6, or=

>> in a patch on top.
>>=20
>> For EVM, I would leave the code as it is and only mention it in the commi=
t
>> message if there is a v6. Please tell me which you prefer.
> Given the regressions Ian reported in both patches, I would prefer to
> wait for v6. I'm particularly concerned about the temporary permission
> changes during ACL replacement, the EVM HMAC mismatch, and the
> handling of deny-only ACEs and default ACLs. Could you reconsider the
> ACL update sequence and the DACL mapping rules based on Ian's
> feedback?
> Since both patches are intended for stable kernels, please try to keep
> the fixes focused on the original problems and split out additional
> changes to the ACL mapping logic where possible.
>=20
> Thanks!
