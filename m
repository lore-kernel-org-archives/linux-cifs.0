Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796165069;
	b=a88pbr84w2pM8Gh3Ltfx4dCKfjmebrxdXQoq7wOZTmbPTLPBB6PhJo8ikl2iRxOX4wzf
	 h8CDkE7dTBnXamt6quC+IDLJuc5PLIQTS7s0YtLNFuqg9Ep/Z46h2pReYRRhwgdq1e7pc
	 eVmAYVc5ERDOBqXmz/mncAPczQEjfQrAklB4j9ls5dbtVv/DqJcuHNmVCU980Z8uaRtvw
	 hu4xYpFE4Ujzlq2sNSB+viyW4irls44nlr9D31+px89Vji4+cSwyawszzaw5eM8X5njw3
	 EzTYFYMNUQbVmk5kRy9i3xPD/XZNZPPrPIUG708jYnff0CAPOQOUlLl1V7/g0kMnJGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796165069;
	h=Received:DKIM-Signature:Received:X-Gm-Message-State:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=pqfquJnr0OleDMSEwE6eu9xkXZNrze3aBNG2ETj6zsk=;
	b=MGtZdHEkRv7i7Y0XbfGChBie16u0VqjT2INxiixbhoAL1qpwS6fTsSAa2c/IVB1f21eO
	 MsvsYUsGOzO+kghUbULonUQqFWUB5HVBS5AKCT4IWSYD9hNEShsDVg7+iGqkqMb/yz3Y5
	 LC0O6eG0unOXY8cK2tuMiIa8tsKxdME7yIWSeRfZBltg3OdJMvJVo/IPngA9KckDPJwDI
	 JHrw3Hl412py3XYlvIIIUNNi4NIbTLJu+eKwunM1NiQB+rUkiShQJ4sSji46SAdWiSP9t
	 R+SXAhbSXExhY0unIwmPU2lPW1f0nzLpmLXoyu3oG1GY2tbFB6pawB1MsHipj6FtjyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ki2DaNBA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD2F9606A320
	for <linux-cifs@vger.kernel.org>; Tue,  1 Dec 2026 22:44:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ki2DaNBA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 648D31F0089C
	for <linux-cifs@vger.kernel.org>; Tue,  1 Dec 2026 22:44:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796165069;
	bh=pqfquJnr0OleDMSEwE6eu9xkXZNrze3aBNG2ETj6zsk=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=Ki2DaNBAqqE062gl9jstjGuy5kHPnvSf6Qtjn7GTblAMb4byCo5yfflG2b9E+cleB
	 No+5QEFbqyusZOToHz8vrXQ9Iz8H+w+gugGbfaXPk1KlL02Fx7OBODxxI294K/e/0V
	 DAF8SUwDjbKFuhvUHTUfbV9puSCcrqElufQJgYLKM9jJBnEz9ze27Z1io/G+4bRZXG
	 0GYUH/zCV7u8VLXK+IJpTDurAjaLNDtBA20Z6y6RF8VI1Xt53uPh3Tz6WB+cyla+6w
	 SAEFoHdDEEANDufwJ7F+NHGshWasMNfxGTnDCJVuwRIJCk+3r+vxyWMChv8/eWrriG
	 O5IvszW58YlIw==
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c50d3ac6b51so2205539566b.1
        for <linux-cifs@vger.kernel.org>; Tue, 01 Dec 2026 14:44:29 -0800 (PST)
X-Gm-Message-State: APuU4Z+k3q/nuHxQT0nlHjAjZdk0rLWJNnijeqJAZQyl6PULWR5zWPU2
	tj/4ZryvrNw/cKFZklz1yEMVuueAio4ElZnVneebWwrw18WCpV/zeylRjNH4KiVuaDhedpRcDOV
	Z9yu5jRKDFtq5ykoE72LXgahW86Z317s=
X-Received: by 2002:a17:906:4fd1:b0:c46:7de7:e41d with SMTP id
 a640c23a62f3a-c51318a03d9mr3183736266b.18.1796165068012; Tue, 01 Dec 2026
 14:44:28 -0800 (PST)
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201032749.2224354-1-huiwen.he@linux.dev>
In-Reply-To: <20261201032749.2224354-1-huiwen.he@linux.dev>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Wed, 2 Dec 2026 07:44:15 +0900
X-Gmail-Original-Message-ID: <CAKYAXd-OQwWb8fH7bAposYZU97qrwLeNGrauJURfFGyzVzv=ug@mail.gmail.com>
X-Gm-Features: Aa3M54rh3HM9g6zBuebJCA4WThXM7ScXPkQNPONGtMPDQKogObTCtJ0FbVV2Hyw
Message-ID: <CAKYAXd-OQwWb8fH7bAposYZU97qrwLeNGrauJURfFGyzVzv=ug@mail.gmail.com>
Subject: Re: [PATCH 0/4] ksmbd: allow request dispatch on an unbound workqueue
To: Huiwen He <huiwen.he@linux.dev>
Cc: linux-cifs@vger.kernel.org, linux-kernel@vger.kernel.org, 
	senozhatsky@chromium.org, tom@talpey.com, chenxiaosong@chenxiaosong.com, 
	tj@kernel.org, jiangshanlai@gmail.com, stefan.chulski@broadcom.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 12:28=E2=80=AFPM Huiwen He <huiwen.he@linux.dev> wro=
te:
>
> From: Huiwen He <hehuiwen@kylinos.cn>
>
> ksmbd currently dispatches incoming requests to a per-CPU workqueue.
> Pipelined writes on a single connection can leave the receive thread
> and workers competing for the same CPU. An unbound workqueue lets
> workers use other CPUs, but the cost of cross-CPU handoffs can outweigh
> the gain from parallelism.
>
> Patch 1 fixes a race that can let ksmbd accept a new startup request
> before reset finishes restoring the server defaults.
>
> Patch 2 handles startup failures in the current control work item, so
> recovery does not depend on allocating another one.
>
> Patch 3 exports the helpers needed to set CPU scope before sysfs
> registration.
>
> Patch 4 lets ksmbd.mountd select the workqueue for all incoming SMB
> requests at server startup. With the companion ksmbd-tools patch,
> administrators can set "server request workqueue =3D unbound" in
> ksmbd.conf. The default is "percpu".
>
> Single-channel fio throughput in MiB/s on tmpfs (schedutil, 128 CPUs,
> 16 jobs, iodepth 32, mixed 50/50 read/write). Both unbound scopes are
> non-strict (shard =3D cache_shard); delta compares unbound (cpu) with
> per-CPU.
>
>   Size     I/O     per-CPU     unbound     unbound       delta
>                                (shard)      (cpu)
>   ------------------------------------------------------------
>   4 KiB    READ        294         182         243      -17.3%
>   4 KiB    WRITE       251         178         177      -29.5%
>   4 KiB    MIXED       263         146         199      -24.3%
>
>   64 KiB   READ       2583        1791        2171      -15.9%
>   64 KiB   WRITE      1640        1882        2013      +22.8%
>   64 KiB   MIXED      2194        1503        1834      -16.4%
>
>   256 KiB  READ       3119        3012        3127       +0.2%
>   256 KiB  WRITE      2183        3155        3233      +48.1%
>   256 KiB  MIXED      2906        3213        3239      +11.4%
>
>   1 MiB    READ       3398        3259        3413       +0.5%
>   1 MiB    WRITE      2047        3032        3091      +51.0%
>   1 MiB    MIXED      2859        3367        3416      +19.5%
>
> The October RFC explored using an unbound workqueue for selected
> WRITE requests [1].
>
> As a follow-up, I am looking into an adaptive mode that weighs the
> benefits of parallelism against the costs of spreading work across
> CPUs. The goal is to outperform both fixed modes on most workloads and
> become the default.
>
> [1] https://lore.kernel.org/r/20261022092514.2590010-1-huiwen.he@linux.de=
v
>
> Huiwen He (4):
>   ksmbd: keep server in RESETTING until defaults are restored
>   ksmbd: reset the server directly on startup failure
>   workqueue: export attribute and sysfs setup helpers
>   ksmbd: add request workqueue mode startup option
Applied them to #ksmbd-for-next.
Thanks!
