Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798329063;
	b=kXeOokGNWrFOWCTpfcGrx6QmkN9QjsK9Wb4iWG0BhOKqH1pG7W8RyfFwlRzgpVUoLfCG
	 2mJjGWW8xy7QA6faXlFQewXCs5qotaGIImuC9gqmC8sIdQwkyki3QLyGDY53BYVOIE1BZ
	 5eDJCQ/mMulWF29WvbJJNtU2FNvvgpFf2AVO2ib8RnFwfqI59OSZM23bF5qYFnpWOTj8i
	 JMkizoFi0ZihNaCT518rylMF0JyiuKYM167HNY9gkGquYwLrSUU+AwI0cwt3vd4104jXr
	 612kM7I6e8z2DvNzY1wX1DmtDgphk/QEfaGvTeiP8WSUsbddS4dpsHYRR8C0kfEYQrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798329063;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=i8yrU1XoMcF1lICAVAG91UbR2EGpv7t7U9ox5uOJm4c=;
	b=bqbqpoA+f0H78cKcUcJzZ5Hqcyzq/rSbCSyhmxNbB6h6VYTFVHdztjZD3lbRs4SPHhba
	 dar5fLBMvvddWxIXC+IPa0dFbq5ShTZbkJOCQQhmfCs1glDBGlnvQqM9KxsVwTNGhYA7n
	 49pbpXe2vs7v36v8P/WrQyUqMUktNxiVfduiuBl/RsotMgwFvk3Fld60xJAZHuVBMOFRh
	 VRK1/+Lku0pxHEJRCGncyb/+FPHmWAxxRmESLDjDxd/PHmozdMJ6Fe6jbcdrBqAUuu8+9
	 6xdDVhLHCI6O/x4LkMyP23kBmeznvjX/EOvo7vLZjPEfC691tajwJPrKINJyCg64qqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eD1FIawg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50251606A31A
	for <linux-cifs@vger.kernel.org>; Sat, 26 Dec 2026 23:51:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eD1FIawg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2E2C81F000DE
	for <linux-cifs@vger.kernel.org>; Sat, 26 Dec 2026 23:51:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798329063;
	bh=i8yrU1XoMcF1lICAVAG91UbR2EGpv7t7U9ox5uOJm4c=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=eD1FIawgGxPhlRk+JTh1V72aGDnKHMW1DhCS6/CVQcgG0kFkQDnkenCfBm1Dlqwr8
	 91LN7rDlRyiauvohmbi56LCZNh3KgaAbjr/GY0Xm1dhzOIlWEDTZpE4ZVIr49ORBzP
	 C5EiAK2n9580+P2C65vu8uR3207a3TmEcHYE5oYvvcRhHmKKzYx/ieErI6Nr0iC3r2
	 dTFdgrtKOj9ODwFfImPtGqM+/hZoCkwgPhHzI3LpfRwXb7mYHfC17mnLYj9MctVs18
	 vjdLWlDhCzeUe7YS+xDa9nwFptZiCZaxGplaVTsOrrsMzCqrSqXH1/Imwj+q8EIG5O
	 wGRv3bsrWrTIg==
Received: by mail-ed1-f41.google.com with SMTP id 4fb4d7f45d1cf-6d30bdc64cdso4876743a12.2
        for <linux-cifs@vger.kernel.org>; Sat, 26 Dec 2026 15:51:03 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHK2NsblpQF1tjHOEK7cFbdbeq029KpWl9PMOyvO52+zF3FT8tfD/SN9CtWQLaKvV4tEW+XXxBxHLn+@vger.kernel.org
X-Gm-Message-State: AB4q+uFYJL1ki4jIv79Jl5wI6cNeepC6AP2w5nhNGb9YRVXYFh6bYuPL
	8XyCcZbUh87wFGbNywA7qP3/WvbtKIM5ftdghJnm1tnQ7iRDFPXYgRBtNXq6qAAX6ObnHS0mrH/
	pdk4r0m7LnQ160L2j2p0q+/R+VOZAXNY=
X-Received: by 2002:a05:6402:912:b0:6cf:bb9b:a19b with SMTP id
 4fb4d7f45d1cf-6d2fce4b365mr7878080a12.3.1798329061819; Sat, 26 Dec 2026
 15:51:01 -0800 (PST)
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261226152742.88311-1-dwdnlzj@gmail.com>
In-Reply-To: <20261226152742.88311-1-dwdnlzj@gmail.com>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Sun, 27 Dec 2026 08:50:49 +0900
X-Gmail-Original-Message-ID: <CAKYAXd-7OQ0PZmkVSB-uKoiT0gA-agcy+mnn0TBEVe16uMBe8A@mail.gmail.com>
X-Gm-Features: Aa3M54rhHt859ys87FohtNbV_yqzCeWVKXuOKEU75YXtwR4qQ3pCbQJLQPLLMrU
Message-ID: <CAKYAXd-7OQ0PZmkVSB-uKoiT0gA-agcy+mnn0TBEVe16uMBe8A@mail.gmail.com>
Subject: Re: [PATCH] spnego: serialize access to shared Kerberos contexts
To: Jiwoong Wi <dwdnlzj@gmail.com>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>, Tom Talpey <tom@talpey.com>, 
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>, linux-cifs@vger.kernel.org, 
	bobtobabz@gmail.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 27, 2026 at 12:27=E2=80=AFAM Jiwoong Wi <dwdnlzj@gmail.com> wro=
te:
>
> Each Kerberos mechanism keeps a krb5_context that mountd's worker pool
> reuses across authentication requests. MIT Kerberos requires the
> application to restrict use of a context to one thread at a time.
> Concurrent requests can race while updating its error message, causing
> a double free and terminating the mountd worker process. A client does
> not need valid credentials to reach this path when Kerberos support
> and a working service keytab are configured.
>
> Add a mutex to each mechanism's private Kerberos context and hold it
> throughout authentication, including error reporting and cleanup. Use
> a GMutexLocker so every return releases the lock. Initialize and clear
> the mutex alongside the context, including setup failures. The existing
> shutdown order waits for the worker pool before freeing the contexts.
>
> On ksmbd-tools 050c9a21f30b23ab814bff10a299cbe21d1fc937, an x86-64
> QEMU test with ASAN-instrumented MIT Kerberos 1.22.5 and mountd reported
> three double frees and three SIGABRT events for 2,048 failed
> authentication requests, sent in 512 waves of four simultaneous
> SESSION_SETUP operations. The same requests sent serially produced no
> ASAN reports or aborts. With this change, the concurrent test also
> produced none. Four valid Kerberos authentications succeeded with the
> patched ASAN build, and all four existing make check tests passed.
>
> The vulnerability research and validation were conducted by members of
> the Tobabz team as part of the Best of the Best 15th program.
>
> Fixes: a2431ebc6d27 ("ksmbd-tools: add SPNEGO-based Kerberos 5 authentica=
tion")
> Link: https://github.com/krb5/krb5/blob/master/doc/threads.txt
> Signed-off-by: Jiwoong Wi <dwdnlzj@gmail.com>
This issue has already been fixed by commit "spnego: serialize access
to each Kerberos context".
Thanks.
