Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.146
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797002098;
	b=4RDP2YSvVl/WOkYzv3ibHUA5aHeZy5sD6A8C0ByoYt7pT4M2t5SY9/pSNNQYZWep2g/O
	 5BVnsciGPyHUTgHFHWB3OwM1rsA3fMgZLjfvpfuxzhnrWrHQzx7I824g1+ilqWkrOEC4L
	 lxmE3fGF9Ct/0ghrms5WP7YEhE84TcUMUbud2h1vTnXuEXtloYByoAMN6VTTqlvz3Jt8Y
	 xf6cTVIFAuQlJKWSqSs5lGv2KrvzFtNNeHtKTAiPAU51Bo4Y6nWuW/ZhR1WDJTQ/f5Hif
	 VqtjvmC2YQ6idgRnYJ200wO7t/84f6esmp03ab7nyRxy0pkOyFsBi2fsihHmHE3+gnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797002098;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=7sWmNcMo1lgLJ18TSNf2DVlngZCp3Jr1dLg79p3KGQ8=;
	b=wEJwmYHOeoRwBk/aNoLQHEudhdmAjSAv4bIp7JtlQ48CcFIpSFpwSpgwfV9c9eHQoc03
	 JUotFKrLPUNesNGOS490Za5zUgUcVc1QanVJIPfKGC50FYcsuXSITl0oFQWXmRuqHkCno
	 Z7Lxt1hXdem7YFfZQ+LXY0W3nuxJRM58iS59gJ2ZGBJjdqMpzgdTaTgGiX1xBJWX5n8EM
	 qe064JBCGaPv+ebykf0/p+yhVqOXYGOFXoLKH1uBuBkg0QR7wmWPIjJO+84xzczKiRyr9
	 +h0AesrsKvEfJPn9FFz/8qEYjqaaLpRILgul5mxqvwb+CFUoR19AV8V9pyLVumtwdeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fastmail.org;
	spf=pass smtp.mailfrom=fastmail.org;
	dkim=pass header.d=fastmail.org header.i=@fastmail.org header.a=rsa-sha256 header.s=fm1 header.b=HbjHRCOU;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=MD0eu+w6;
	arc=none smtp.remote-ip=103.168.172.146
Received: from fout-a3-smtp.messagingengine.com (fout-a3-smtp.messagingengine.com [103.168.172.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B797A606A31A
	for <linux-cifs@vger.kernel.org>; Fri, 11 Dec 2026 15:14:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B797A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fastmail.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fastmail.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fastmail.org header.i=@fastmail.org header.a=rsa-sha256 header.s=fm1 header.b=HbjHRCOU;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=MD0eu+w6
Received: from phl-compute-09.internal (phl-compute-09.internal [10.202.2.49])
	by mailfout.phl.internal (Postfix) with ESMTP id E4CD1EC03F4
	for <linux-cifs@vger.kernel.org>; Fri, 11 Dec 2026 10:14:56 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-09.internal (MEProxy); Fri, 11 Dec 2026 10:14:56 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fastmail.org; h=
	cc:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm1; t=1797002096; x=
	1797088496; bh=7sWmNcMo1lgLJ18TSNf2DVlngZCp3Jr1dLg79p3KGQ8=; b=H
	bjHRCOUcZjbtuEplw2x+XAvh+V8Wa2kX41OBkp8XHfV3qMK8KmPM9zj0KBpAG2e9
	6hbe3bvGRf7yIJzaY5uLGAacM1+SDc1XhLfOP3OJ09OTiVCChXKePpNJsL1SqLTm
	8v+k1UptpwHiah147e4dRde+R+YTgrZ9YzlIOiE3CAfEhWRXWpweZgS9RJAjC7Rj
	bpG6lMGykTDY7FiZIx5FOaKteHTy8uY56GwP1PX8iddwwA/a8a/48Rr/EY/xIhSp
	snZjACEabgGg4wEmx64uI4eJ5N5WDdGmAsVSyBHayxgCe7R1etp2SbmPgIyIvTTO
	qEV10PbvblhN+shEDepNw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm1; t=1797002096; x=1797088496; bh=7
	sWmNcMo1lgLJ18TSNf2DVlngZCp3Jr1dLg79p3KGQ8=; b=MD0eu+w6uNk/79XKT
	mfmVWThznvhlt/XYuYsxTjbRv8MfYvwrBxUUK2rISs8gQ4attiYPv+cXb2BmmjZT
	i0lOazytlXPLnraSAHZgGZX4/HXKE2fQMhnHAH8FKwVunsMOvc3kbZGgbnttEY4v
	jlCM7xk1MFZsAoEk7sz5WgDOIFCiVtDfMqPGwIlQdXhZv6Ur7gm6ukvmqLYrvzJB
	hq6ECcwqI6uK3fpf7SeY4/Knl0VaKgNL9TOj9fzFASUUB2iwSxY8wMirfPWhSZa1
	chOR1afPJd96eOgs2N1cSw3ezt1ax4EzL5XHLQ/vlkI1wRmpLkUwITU1hB4hSfn1
	vGwKw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=fastmail.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797002096; d=fastmail.org;
	mf=PGljYkBmYXN0bWFpbC5vcmc+;
	rt=PGxpbnV4LWNpZnNAdmdlci5rZXJuZWwub3JnPg==;
	s=fm1:rsa-sha256:OwCYpdimz9PwQWgWsYatfuLXqmJArwHC3o9VPtIIvEO4WWK
	AwH0vyA5938WC1q1gGYbID0Qyj9VAJR1bVK98GhE9r6CwEgVJK8dUAWwuNiyaQxl
	FYN6OJ5Ob9n77X3rKL85O8M394F1RJ35ul/Dw5r2flgykjBszbmjp7bfj9V8o0Py
	O5wPcrOPlLyUca/AtaHOWIz6PhdKrb/DA2GWweXfAHGXSTXFac8ASwWR5aLcZC7t
	S0Z8sKNlXKNqmv0nXUkHYPwNS3z4imQ8fZ/DFJQT15SQAbBs2E8HPSH+FZLPmIfw
	2QJA2/litDoB1lXDFnOJKcML382NmxRag9wJT6w==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:dbtQe2oYtxz1tbW/nBQ3nMR2/SxU7uMyLfbo3PPdJug=:Jx38cf2v+0w1ToPmGr2TSbzIenjRH0YpY1p1lzJzBWE=;
X-ME-Sender: <xms:cBMcayxUEDw7lYmTWHHLu0-Yy6GQfTimmjEM91YaOXxzhwxSVnYw7Q>
    <xme:cBMcawhj8f2QgvXGQ8ptVhsWY5lDpEy4784hnql94fslmcgjFS-KQq0evvntMoZ5e
    PUwas5r5z-BBiFRaomtkw84m9nJXrzUyn7awsTFTjrMZ_bTWak2xMrX>
X-ME-Received: <xmr:cBMca2k2ZCUpGv8GkUjJDyBrZMRIBPfzvqwkr4p5OacPxkCMZhf-g6R_iMx_rwQ_>
X-ME-Proxy-Cause: dmFkZTGLXLyU49E0HNrfiipEgT/NX9K8bsSblpfM4pRZ/uGPqVLMI3FPd7M0EcsOnoW3Dq
    QKDl0dWwX3VrCsniaBO+h5AXswa15DZOGvudHKGqLSoSl7WyQ6FipxiPhnx08jFM4gocda
    9pSIO/b1Ink57FJO3xr2GgRB90T4ZFE8iKserZRsDHvDH2JMyze7Z0x9qdeNJRyRsE9Ray
    jGFinwgLunZDFma1TJtYgIGDyOC32dkvISogPiTuYkDE4MvR2R26YY3nhAW8kRuogbKaQi
    +11l2mTCI14wspZkkt3Y3uBsXH66gcMOO0xJBAAaJhFEoEHa9LeTB6Pc5A6Cc1tPgTAdab
    z2cO73ChDAe0ILIyv1yQi4QMFxrJ/xE/L3pRvsrniXRxCEEv9gx4HicJPkLKZXKB60U6g2
    2l9y03/mMAL7RLxjHIDvax8JguiTNE+5+AX7Rkg+SJ0Rl6NKFxJ5GyW6/UeeY8zi+jIMiz
    RYBasx5f2NoKPNxSx9nOrpteWT1ObIW9LgAp7Klal50x6qQJCWHEw+J7n7Hl+Fsk1o4Ybl
    +6OXco6AVUy7DlBl+KX2tcwHPU/1sAtzbPmvcw96cVZlUFX0rUIqZAqzdRhveXhfd297Hd
    1TnlMh2sbs66C6eR3s0zMZ1z4CDa7lz+1Pk4gCRCvUPOOghgPZ/d3ieGszSw
X-ME-Proxy: <xmx:cBMca-juCLrgMYVLlZG8WogWeA2OYyKyQNvLlvBLo1QvFXFP3FZ63A>
    <xmx:cBMcay39BvKFImHw6jkNS14D0z5UheZHDbG6i9ny4Y5g9CtWYw2h4Q>
    <xmx:cBMca_KZORLEM8KFuFHqPhOPS-tPK-UrGIGZPs66iJ8fo9oLmYxPPg>
    <xmx:cBMca6xTyL02d_887WMqg9hRJoJ4I0f0vSrlYrTBs78hLzAOFB2bTA>
    <xmx:cBMca7q8T0wN6n3BFqNJuLjBQDltpqt9QbHdvFreMy2NLkxz0hV4sjvp>
Feedback-ID: ib53e4b78:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 11 Dec 2026 10:14:55 -0500 (EST)
From: Ian Bridges <icb@fastmail.org>
To: Hasan Flayyih Abdullah <fleyah33x@gmail.com>
Cc: linkinjeon@kernel.org,
	senozhatsky@chromium.org,
	tom@talpey.com,
	chenxiaosong@chenxiaosong.com,
	linux-cifs@vger.kernel.org,
	Ian Bridges <icb@fastmail.org>
Subject: Re: [PATCH v3 1/2] ksmbd: count group ACEs in DACL order for MAXIMUM_ALLOWED
Date: Fri, 11 Dec 2026 09:14:47 -0600
Message-ID: <20261211151447.3401697-1-icb@fastmail.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261211120745.1171-1-fleyah33x@gmail.com>
References: <20261211120745.1171-1-fleyah33x@gmail.com>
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

On Fri, Dec 11, 2026 at 03:07:43PM +0300, Hasan Flayyih Abdullah wrote:
> +			__le32 checked = FILE_READ_DESIRED_ACCESS_LE |
> +					 FILE_WRITE_DESIRE_ACCESS_LE |
> +					 FILE_EXECUTE_LE | FILE_DELETE_LE;

Could you test a MAXIMUM_ALLOWED open and an explicit FILE_EXECUTE
open on a regular file where the DACL grants the caller only
FILE_GENERIC_READ and FILE_EXECUTE, and the caller may read the file
but has no execute permission in the file's mode or POSIX ACL?
smb2_create_open_flags() does not request MAY_EXEC on the file, so I
would expect both handles to have FILE_EXECUTE.

Thanks,
Ian
