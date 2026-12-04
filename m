Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796387823;
	b=apNoNbKpMBKOKIdR8eKCYGTmp4mZqIDz8bbkrpnNzyqETcs7XwEK1XVBk2wZpepAe0oT
	 gteNw3M+FmTxQXC67lUcTi+oewheok7DJpGv5eLsYeHsE5tsq8hv5R1eGh4f4Qf/SegK9
	 1ELmTjtDG6bsWtUkt9vnXjki+N7IST3A38O8HtjJGb3FrKSai6hxi9IkNPZ6GKH/sfAgT
	 vsVT5eldNL+D8Yiy6T2y2xxMUswunLDjkkEESIbiMPvyAELxcwSNP7wR9ul/zSryXXx0B
	 vwQK66ocIbuPoWtSWvSzH6uq7fpn9lpnDFmAy2Pl0XjJ5Q4REOVxNeqJwEBsHSyui8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796387823;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=UrIQpn9nHclfwOhJjICcu6HX+aOidTDT+p6O1RQtur8=;
	b=LHYxAwYloy0k7fTCCAUkxmzommfaSF0u0U8ovx7BLss7+Gc5U7Bd965uiE16MiEs7TM1
	 yaX/ohoCV5QDrm8nMsj+ZmCLWG8witAOtc7w14SnzbeK7A0d9rBy6ZGgWaZQWycZM1Jfl
	 sWR9DPiXKfvx6J8rPv7OBoNk9LPfKrsttmc++pgq6LJM/UrG033Xnfsaon/lO7z/nwE6j
	 sqQw3xQRz7r/kDLxSmy5/ikrxVilcracWr4rUh9I/RBJHl6sjyc8huj3mX72gSYc99RzP
	 IkrFm/9BXa43BwSzzqTozUs3gH8mUoSoshDoLFCJXPkBl7e2qXMuGKUWqfv2v5sbI6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QVgimVhb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 395BB606A322
	for <linux-cifs@vger.kernel.org>; Fri,  4 Dec 2026 12:37:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QVgimVhb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 086731F0092C
	for <linux-cifs@vger.kernel.org>; Fri,  4 Dec 2026 12:37:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796387823;
	bh=UrIQpn9nHclfwOhJjICcu6HX+aOidTDT+p6O1RQtur8=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=QVgimVhbhV5ddHHeqAQBLb19zyQMvT2SDJQ+UzId4taTDdXCifCPBpyNgNTsObwgu
	 cYYqKZfjeVdI+SAHBZWlKgSFHjwQwZOopjZDG+CsbNEzICp+3EsFcSYe+Fbx9UKgxp
	 VskuUo2r6jJBHBbXd7s97XNB25nR1uj8geoVZXq4V45Vi/tAA8fsS7uzH4Whw4oT4w
	 fSa5SpCsSmnOcHL4RjtqxpayDyrz7LrGveRBxzqvzXhntLzANVbmPre/Rqa/6d/Qid
	 cOCRLleNtR0N2txl5ro476F+TiWUWfpRLWO6quvlcDwjOUunzaz903/tr/XCJJerwn
	 CJROTHNBrRSGw==
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6ba12b00c76so866681a12.0
        for <linux-cifs@vger.kernel.org>; Fri, 04 Dec 2026 04:37:02 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHVhcspCyWEjCQEuzPy0xjLLN5azu4OGxhVl5vcsnFnFhRE0sQHna4/jG8u2wgTDYxAisQWIlGhSZsU@vger.kernel.org
X-Gm-Message-State: APuU4Z/FVGgWSsAIZBg8ol/DKUqN1oVHLk0m4QxZRZo/FUNNlps+3teJ
	L9zSl1jq4gh4cFLpSjMcfF/R33uaAfcC52iuLKumi67Z9UVR8r3Oqhsd2lVZ5QTR6AbRGslILLM
	BZySyOfStAf/n1sJtM1XbzKtEU4vZldo=
X-Received: by 2002:a05:6402:1d55:b0:6bb:7b37:2e66 with SMTP id
 4fb4d7f45d1cf-6bcc1c0cf35mr1091212a12.28.1796387821681; Fri, 04 Dec 2026
 04:37:01 -0800 (PST)
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204060442.30849-1-icb@fastmail.org>
In-Reply-To: <20261204060442.30849-1-icb@fastmail.org>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Fri, 4 Dec 2026 21:36:49 +0900
X-Gmail-Original-Message-ID: <CAKYAXd9e2zwzrHJBT1uCmDm+VOFW15wDwJ7uBOcvR6i9qWvRYg@mail.gmail.com>
X-Gm-Features: Aa3M54oSCnd0-EgDdHg4nhd6ArAVCfzSUerfhy-6_UumjFBzbUH44DaekJwRq0M
Message-ID: <CAKYAXd9e2zwzrHJBT1uCmDm+VOFW15wDwJ7uBOcvR6i9qWvRYg@mail.gmail.com>
Subject: Re: [PATCH v3 0/2] ksmbd: fix the durable handle deadline and scavenger
To: Ian Bridges <icb@fastmail.org>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>, Tom Talpey <tom@talpey.com>, 
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>, linux-cifs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 4, 2026 at 3:04=E2=80=AFPM Ian Bridges <icb@fastmail.org> wrote=
:
>
> Patch 1 makes the durable handle deadline wrap-safe. With a 32-bit
> millisecond deadline, a timeout that crossed the counter wrap looked
> expired at once, which happens five minutes after boot.
>
> Patch 2 fixes three ways the durable handle scavenger can leave an
> expired handle in the file table, where it keeps its share access,
> locks and lease.
>
> Changes in v3
> - The deadline is a 64-bit jiffies value, so it does not wrap on 32-bit
>   systems either [1].
> - Patch 2 is new. Namjae's question showed that the scavenger can stop
>   while a skipped handle still waits [1].
>
> Tested on ksmbd-for-next 43dc36660aff with KASAN. The durable handle
> tests that fail on the base within five minutes of boot succeed with
> the series. Test delays held a reconnect and the stopping scavenger.
> On the base the expired handles stayed in the file table, and with the
> series they were removed. The durable handle, replay and session
> smbtorture tests otherwise give the same results as on the base, and
> KASAN reported nothing. Both patches build for i386 without warnings.
>
> This series was developed with LLM assistance.
>
> v1: https://lore.kernel.org/linux-cifs/20261203061636.3016138-1-icb@fastm=
ail.org/
> v2: https://lore.kernel.org/linux-cifs/20261203141229.3570996-1-icb@fastm=
ail.org/
>
> [1] https://lore.kernel.org/linux-cifs/CAKYAXd8EE=3DyR8y9pLYjDfLNXUgrkj2F=
NvU-qFNt+rNu59TORjw@mail.gmail.com/
>
> Ian Bridges (2):
>   ksmbd: use wrap-safe durable handle deadlines
>   ksmbd: keep the durable scavenger until disconnected handles are remove=
d
Applied them to #ksmbd-for-next.
Thanks!
