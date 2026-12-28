Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798438888;
	b=Ijh3swYMXZExzHL7L1mCiZYKoZ15DnvMIWbqHTlso7Y9XUqQw14OqC/JDiho7tGn4XlP
	 r64adZSn+CnceJrSLxIBYnJe5WDkEWdBapW290olC7/Q7veL2Cv1xg+rCVVUaPQhFvL9L
	 699haHYamIRft3WGqn7MxKXJRtWMTzXP/gQmQgjIP6Q0rNmsKQz6vrY0NHv8JE484imtH
	 HO608pAYaTkV83WQfj460O/dv54d+XfCMlkkYPLzfy8Db1MECUQDF/owy9ei+RUF937U7
	 kiN3eJRN/dbg2MZFbMyVRyOeQyAI1Jqw4MYkvRXVamXIcbpfSW/2+WlIwx5N1IiOHzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798438888;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=97m36KifTFe1S8wmOkcfey1/1qIdCILpPZAau2P3RWE=;
	b=BWXNIpfifv//akQOC4v+SfdgxZS1Al2vgPVo2FhTdgolXIfMvu9KTbZK0iCPOULhFSGY
	 fYb85R2L12s3sdOm5cA0akx+LlOogg6mvbe4cMtqfoGoHnoGqk0V9EVSY4zWwGdDs/ri2
	 fYSD2vBF1JkYgDtaJBSd2ROsw2N+C1atG5/2sXxLCsHoB+07N4ElIJOy4UDNh95W6IAyz
	 Z1coocCY0X5SGQmUq0Spr1+zotl5jV4tB0FtcR2nRHM3spOCQ+frjMKOJnoDYRYcQ8LUZ
	 lU/RotgaDHlFSLkHpM/CwJeDA8rPzp4tS7si0gKC/UT0H32GKjHOu7hWGMhKFyre0Cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hvBrU2WV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94F41606A31F
	for <linux-cifs@vger.kernel.org>; Mon, 28 Dec 2026 06:21:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hvBrU2WV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 23C131F000DB;
	Mon, 28 Dec 2026 06:21:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798438888;
	bh=97m36KifTFe1S8wmOkcfey1/1qIdCILpPZAau2P3RWE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hvBrU2WVL1uLzSZt4Q0xZha+cBHtNvr+gYgfcOx6irT7koU6WqNn4N/+Vt38iKO8s
	 mFEuzGT+p7Tig1OcAkPJCZ1bP1Dj6G3wyYCvwgnvXMzNyvalAkCPvFomd0V6slk6Qd
	 SWzWbat/opjnOniVasSwCw/tTSOe3dPAF0Owr1NMlB3V4ybcwWQtKJmYLNFJvdWLw4
	 6mdZl889ORF4zIxpoBI1V23nVbazn67BYT0lyvNoSNRfTHl1tIirN9SRvIy8FidOpb
	 KvQbpYDFAk1QvO7qnxdm1JiR37JTNoN34zNVgv8X8PrVo5ioOutGL8gP9R2kLgOPmg
	 Zpgne/QyL1CTA==
Message-ID: <sashiko-outbox-290059@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] ksmbd: always initialize struct msghdr completely
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nicholas Gould" <ng.contact.secure@gmail.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261228061625.227764-1-ng.contact.secure@gmail.com>
References: <20261228060130.211528-1-ng.contact.secure@gmail.com>
 <20261228061625.227764-1-ng.contact.secure@gmail.com>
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
MIME-Version: 1.0
Date: Mon, 28 Dec 2026 06:21:27 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ksmbd: redundant msg_control and msg_controllen zeroing in
  ksmbd_tcp_readv()
--

commit 8010f06352336f6f5d097fd5af1d75f1722c5537
Author: Nicholas Gould <ng.contact.secure@gmail.com>

ksmbd: always initialize struct msghdr completely

This commit zero-initializes the on-stack struct msghdr in ksmbd_tcp_readv()
so kernel_recvmsg() does not pass uninitialized fields such as msg_get_inq =
to
tcp_recvmsg().

> diff --git a/fs/smb/server/transport_tcp.c b/fs/smb/server/transport_tcp.c
> index 09ec711996259..11e12f1e87fb3 100644
> --- a/fs/smb/server/transport_tcp.c
> +++ b/fs/smb/server/transport_tcp.c
> @@ -423,7 +423,7 @@ static int ksmbd_tcp_readv(struct tcp_transport *t, s=
truct kvec *iov_orig,
>  	int length =3D 0;
>  	int total_read;
>  	unsigned int segs;
> -	struct msghdr ksmbd_msg;
> +	struct msghdr ksmbd_msg =3D {};
>  	struct kvec *iov;
>  	struct ksmbd_conn *conn =3D KSMBD_TRANS(t)->conn;

[Severity: Low]
With ksmbd_msg zero-initialized at declaration, can the explicit
ksmbd_msg.msg_control =3D NULL and ksmbd_msg.msg_controllen =3D 0 assignmen=
ts
just below in ksmbd_tcp_readv() be removed?  ksmbd_msg is not modified befo=
re
them, so they are now redundant and could mislead readers into thinking only
those two fields are initialized.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228061625.2277=
64-1-ng.contact.secure@gmail.com?part=3D1
