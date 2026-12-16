Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797385747;
	b=Co4ozY5TroWgpSBdvxqLi5LtmmjLfWCiaHkw7OT0Mr4NuGUB3I9L4O6URLCyMMJGapw/
	 VxmQG/RUN+ZaUnP80svaELSpbVY1g52Z/Tue1GN/p6ydSv0GkKyW+icvAWN2O+zZZucQ+
	 i7a+Db975UTbMfO5HQWZY/yj6oadsqAPqvzhguMhW2NHfyyj590+pCFp9HiaXqUU619dt
	 AnW44F2zak3Y5lUke2EoCezw5eTYFsp0+FY5aDDlPBvidW4JqH6n4aKVGr+0YPBjhlzHd
	 tffWx/cfTpZoGi05+hpyZIcuZ8I9XKsfMu16wMfVQY9ynIKUDBl/JlBdDGD0NL3ZROg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797385747;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=mlBZd2fojFgtoXwQu1Mdrg6ZgZvsv6TQJUdis9EaePo=;
	b=QBVGslt8kKlhvlDRN2BVo5fcdBG/llGX9Q9M1bqvwExLcgcOIt6frGSqN02WdlKnRD3+
	 qDWhC9a7w3eeNRXXKDFB0tyG9v87XKcsiPHTjHr984qA+HWoffhcpDHdqF+P+pSEfKvV9
	 ChAvyI8GpQZA2qqhrQZ9uW6O+pUjpe1zx5wyO9+CWhwnUWeKcATCoyTJ+oOS8HtZEXTve
	 hZQExiZEzN2dbERUkriN5zdxa5s1HX3C2pSjvzYQRIAfErbwrTJ4tjmqlfy6yXFDKCb35
	 ozmbzXxBvluNGgaXQXT8D1u3NnOHE1vC8p7PE5trV5UzWewsGmj/9r+8O5r5UhSiGRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OcMfFsnk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8FDA606A31D
	for <linux-cifs@vger.kernel.org>; Wed, 16 Dec 2026 01:49:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OcMfFsnk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6792D1F00936
	for <linux-cifs@vger.kernel.org>; Wed, 16 Dec 2026 01:49:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797385747;
	bh=mlBZd2fojFgtoXwQu1Mdrg6ZgZvsv6TQJUdis9EaePo=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=OcMfFsnkdTD666SYIjszZJFJFL3Op8gYI2oIQsJ2BhP3Ro67OKl4YQc6a+S4EY6jj
	 ruRXAYWLwOsmxKZhRtvAz+5tfViMF7+J0I2q12Roz6Trnd1NI2PtLUUDpSbBGxryhb
	 I4D7fRsgk8KZaI8AypBzqOYVHvI24LieFCcoWuq4+AD2srMQeZ8KCLQv54XqotIj4j
	 RFGbmZu8YiSf4rfU3GWQ8cwhnYwEf601WkmiRorSLtTPu/BeJuniV1vJGBjmD+styV
	 M+X9MzDuwjvwV9KlJV3yWQMNkzIF/Yap+MJD7IfddwrnT/z37yfSQWzOQqBPcvlnug
	 BUywSfH8LyHyw==
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c527383d51eso244037066b.0
        for <linux-cifs@vger.kernel.org>; Tue, 15 Dec 2026 17:49:07 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErES/MsljGgT9i9OKRVunl4ZSvAxNk0PGeLycIy3A2WapKbORtvYMPSo8Chyx94fZ4UAuTtQNJiOPw1m@vger.kernel.org
X-Gm-Message-State: AB4q+uFv98QKYGUk9bJn9ClOn0XOK9OhAQH4RbxryLMJ02HcD9xahnLz
	shdRcpybRei4LhVW429nESjDsPHgVEwuJtwwMx7IvXh/7hX9pzFvn4UZOVssyw8UAPs+WygGr5x
	11qT+Zo+InVwenZZdpvh3Y5LAr2skVTY=
X-Received: by 2002:a17:907:d310:b0:c55:64aa:921a with SMTP id
 a640c23a62f3a-c56746c9274mr41043066b.3.1797385746156; Tue, 15 Dec 2026
 17:49:06 -0800 (PST)
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203-fix-k1-ksmbd-fp-conn-flock-v1-1-8b9a9957e6c1@tuta.io> <A3IRmHuAkT84yYlmPsEiLD1dqVZyneAI3p40@y4sh.dev>
In-Reply-To: <A3IRmHuAkT84yYlmPsEiLD1dqVZyneAI3p40@y4sh.dev>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Wed, 16 Dec 2026 10:48:52 +0900
X-Gmail-Original-Message-ID: <CAKYAXd_j=FsrLwrfo=QrmdKUN_ifO9NRBk1BNToLV++ea_F2bg@mail.gmail.com>
X-Gm-Features: Aa3M54qksvaFnmB6Z6Oc-B1omhq4Gj6Wq1XOJj4hZ4crYmDACKBT9w-TsbLY0dg
Message-ID: <CAKYAXd_j=FsrLwrfo=QrmdKUN_ifO9NRBk1BNToLV++ea_F2bg@mail.gmail.com>
Subject: Re: [PATCH] ksmbd: update fp->conn under fp->f_lock in the durable
 unbind and rebind paths
To: Yash <_@y4sh.dev>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>, Tom Talpey <tom@talpey.com>, 
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>, linux-cifs@vger.kernel.org, bobmcd@tuta.io
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 2:41=E2=80=AFAM Yash <_@y4sh.dev> wrote:
>
> Hi Namjae,
>
> Gentle ping on this one. Ian Bridges added Reviewed-by and Tested-by
> earlier in the thread. Let me know if you want it rebased on
> ksmbd-for-next.
>
> (Writing from my other address; the patch was sent from bobmcd@tuta.io.)
I=E2=80=99ve already applied this patch to ksmbd-for-next and replied
confirming that. What=E2=80=99s the issue?

>
> Thanks,
> Yashvardhan
>
