Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798438284;
	b=FeMAGjFAXliHsvxT1cvGextbv8kHNHtUuZp3KZG7Qmqfbz5g+J5Odn1/D+AZ44OUh2Mt
	 aGS1+7wX1jscjmBwbTpzHO9QeZGUhSS9UDyHxv9mAXaAWuCmUE8bwczohasA3xeyJBT8c
	 Sogoo0Cz464cQo+irjQlVqwGfkgMPIkQClmMiabYUmX85EBu912XHbDWfIaB+3AOau+fd
	 X4a289eGbvciI3XlNJu+HYfLXGn+m+/s0vB1aePzjOmipsnEqOKZOkgHXAK9MtWZoOTZg
	 Npj7Gg1VqoHgkTZfmvaPafj0k6PHAcVVIxuv54BMO0XWYY+IcjT328kegKRqVK58ebQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798438284;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=OJw26nHdIf0eLKCqSM2w1sjK2rgvppIeDQJ/Ci4+KMo=;
	b=G9YOhaB2ZmoN6NSrs4u6drzicRUY+GF/cP59A9oGdRMrQ1+PxMqgCktOQa1+MJkQKC+U
	 KBxzRnjoDS/bdDvSq+M7ShcF/y0zFLys2S3N2lTZClQbnxWxNCxNhApKpeKk07WZgtsN5
	 H6Ya+q2WbMD+DpX+ZulIyz/fzVAMzTOcxtO0nIBqRRl8vYGyiz2G+XTELd1chkuwSNbEL
	 xqJO8MATv3Xli/cI550Ls97iE3vf1TyYr1GiKjFLHoTXTKiSR5USQh7E/CiZgFbhp2Z2O
	 oXEdMpHQeCL7in8Oe9wJOx/dXuVhrvz+kJu7a0oloacIXqzZjmMY+qpx/Lw70i7b1SQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mU6wV1dk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EC79606A687
	for <linux-cifs@vger.kernel.org>; Mon, 28 Dec 2026 06:11:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mU6wV1dk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 07F301F000DA;
	Mon, 28 Dec 2026 06:11:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798438284;
	bh=OJw26nHdIf0eLKCqSM2w1sjK2rgvppIeDQJ/Ci4+KMo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mU6wV1dk7sBAZT6lXLyq/EMsDCOFvkmg1U5NV3rdhfHgybS7U4BhEs+zR6N6z8Qlf
	 5qB5IjVVoFWI3YUk/qM/fNXGpcg/4SdXWk57Zn4iZZvmGY2eKzjgLnFv80RpjrYyVL
	 D6LrQvgx+YyZDgvy7GccGgOmLnk6VkvKkve9DTRhB6JYFiR2SIwWAzZVuaYrf4OLOY
	 yAN7jiqr2Xzup+VgaiUbeMlREOET93TqoL5oHgP22ipg20tz0ETFp0GvP0zh0pJ70P
	 MqJYhnXfstun8XhAlORoh1P9C9MSohsKD9rl7Kf2FXBvNXmSJRCdKmSverfnsThgCo
	 /KN0tAcLbjxOA==
Message-ID: <sashiko-outbox-290049@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ksmbd: always initialize struct msghdr completely
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nicholas Gould" <ng.contact.secure@gmail.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261228060130.211528-1-ng.contact.secure@gmail.com>
References: <20261228060130.211528-1-ng.contact.secure@gmail.com>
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
Date: Mon, 28 Dec 2026 06:11:23 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] ksmbd: placeholder Signed-off-by trailer in commit message
- [Low] ksmbd: redundant msg_control and msg_controllen zeroing in
  ksmbd_tcp_readv()
--

commit f21fae4bb610120d480e7cbc58a65dfe45634953
Author: Nicholas Gould <ng.contact.secure@gmail.com>

> ksmbd: always initialize struct msghdr completely
>
> ksmbd_tcp_readv() initializes only msg_control and msg_controllen of its
> on-stack struct msghdr and hands it to kernel_recvmsg(). tcp_recvmsg()
> then reads msg->msg_get_inq, which was never initialized, so KMSAN reports
> an uninit-value in tcp_recvmsg. The ksmbd receive loop runs for every
> incoming SMB request, so the report fires on essentially every connection:
>
>   BUG: KMSAN: uninit-value in tcp_recvmsg net/ipv4/tcp.c:2968
>    tcp_recvmsg net/ipv4/tcp.c:2968
>    inet6_recvmsg net/ipv6/af_inet6.c:652
>    sock_recvmsg_nosec net/socket.c:1152 [inline]
>    sock_recvmsg net/socket.c:1174
>    kernel_recvmsg net/socket.c:1199
>    ksmbd_tcp_readv fs/smb/server/transport_tcp.c:424 [inline]
>    ksmbd_tcp_read fs/smb/server/transport_tcp.c:474
>    ksmbd_conn_handler_loop fs/smb/server/connection.c
>    kthread kernel/kthread.c:436
>
>   Local variable ksmbd_msg created at:
>    ksmbd_tcp_readv fs/smb/server/transport_tcp.c:404 [inline]
>    ksmbd_tcp_read fs/smb/server/transport_tcp.c:474
>
> struct msghdr has gained several fields that in-kernel callers must zero;
> initialize the whole structure, as commit 78fbb92af27d ("nbd: always
> initialize struct msghdr completely") did for the nbd driver.
>
> Fixes: f94fd25cb0aa ("tcp: pass back data left in socket after receive")
> Signed-off-by: Your Name <your.email@example.com>
> Cc: stable@vger.kernel.org

[Severity: High]
The Signed-off-by trailer still contains a placeholder name and email
address instead of a valid sign-off matching the patch author
(Nicholas Gould <ng.contact.secure@gmail.com>).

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
With ksmbd_msg zero-initialized here, can the explicit
ksmbd_msg.msg_control =3D NULL and ksmbd_msg.msg_controllen =3D 0
assignments just before the receive loop be removed?  Nothing modifies
ksmbd_msg between the declaration and those assignments, so they are now
redundant.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228060130.2115=
28-1-ng.contact.secure@gmail.com?part=3D1
