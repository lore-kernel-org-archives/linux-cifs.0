Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798439707;
	b=JdsZBazjAlFrXqJCL1CbIHfwY83e25G4bm5GOi5Ex1XYPIeqUKxLoCFCJht7mOBnWWEe
	 lX3xrBK/VgBQkFqtlQo/HHXxVS4wxLUsIuQ7/BFk5RGY7oVZrIzuGhdopP6vPGRahzkik
	 xqdS1PvovtpM+83tf3PvdZD+KHGyz0nOIlvHsSymLgfJVfkHVoysVX97Jbl5oM5AB+MB/
	 KaiNkKaseuwfm8WrNU6gZtzv8N8od9hNHyGEnpqSnutZtV6KYea1VAWZ7KxU7AL6+C74V
	 /H1zzOhoqfsPSldTzJuJ7jaXD3ZDxsQh+yerSmXVzPYaI5dSFqugpSrGn4+QdaLeHhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798439707;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=hmX+niqaADVFt1NoDWoK53ix9ObKR4tWsJllvo+sG6o=;
	b=wMdvkEKZ4W2yW6nyLVnkSRCfTLr1uCbruWMvicETRX5RO2Y8P1gTUju4iH0jgYVI7fte
	 yIsrvzdCF6wpDcALR8UgvqllMjbo/hiOnOIQzcNFoy5oWA0qKuo6jZljVQgqm5m3NXOVL
	 IPY05f+1F/NOt3xzVRHr4w9UcQRP1SKctk3vaoUYawk4h96SjCXpYD1cLaxawP9O0wTqB
	 qC0mUtOtD+HsIiQFrbXhbtTV1aXomc+HRcfTek1T78F9vD9ybgQIPHn+eD80bEMOBjiFc
	 twwD9fWRXaTjhejdanNW94XHlQCql4O/ZdbBjUaJFZKyMsnTASt20590zOtKJ9nR+ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A+RfP9lM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6397D606A31F
	for <linux-cifs@vger.kernel.org>; Mon, 28 Dec 2026 06:35:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A+RfP9lM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DDC211F000DA;
	Mon, 28 Dec 2026 06:35:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798439707;
	bh=hmX+niqaADVFt1NoDWoK53ix9ObKR4tWsJllvo+sG6o=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=A+RfP9lMH5ioBuOCKPuYLTaVBlOjqYuBJ1ix2i5gLnt05b8AJLhzuXIKI2PRq2zlD
	 ZAFb5R9wvj7d+fNnvUCsFH1F6w/Cdk3PzDN42aFptWu+At63EZPWIjspny6r+FvA9g
	 HF6ZV+z1txyJepQbyca4TBG7WSjBnvA8vwVSiXpJ7wL32FX/NK2dSb/ZMZMwHiIsGt
	 x4FT1ANwzgVsugf7w+wTXykoMtAjaFlkXIvLjxiMGhMEcxHoLdygH53GK7ixK0gBv4
	 wZkp9/JPMJYtKB7AwWWKPFRAQX3fZLe6TlY0lZGd0/tp9+krk4cr87nJGXR3Pn04Y/
	 1GgE/gQobNYng==
Message-ID: <sashiko-outbox-290065@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] ksmbd: always initialize struct msghdr completely
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nicholas Gould" <ng.contact.secure@gmail.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261228063004.236756-1-ng.contact.secure@gmail.com>
References: <20261228061625.227764-1-ng.contact.secure@gmail.com>
 <20261228063004.236756-1-ng.contact.secure@gmail.com>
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
Date: Mon, 28 Dec 2026 06:35:06 +0000

> ksmbd_tcp_readv() initializes only msg_control and msg_controllen of its
> on-stack struct msghdr and hands it to kernel_recvmsg(). tcp_recvmsg()
> then reads msg->msg_get_inq, which was never initialized, so KMSAN reports
> an uninit-value in tcp_recvmsg. The ksmbd receive loop runs for every
> incoming SMB request, so the report fires on essentially every connection:
>=20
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
>=20
>   Local variable ksmbd_msg created at:
>    ksmbd_tcp_readv fs/smb/server/transport_tcp.c:404 [inline]
>    ksmbd_tcp_read fs/smb/server/transport_tcp.c:474
>=20
> struct msghdr has gained several fields that in-kernel callers must zero;
> initialize the whole structure, as commit 78fbb92af27d ("nbd: always
> initialize struct msghdr completely") did for the nbd driver.
>=20
> Fixes: f94fd25cb0aa ("tcp: pass back data left in socket after receive")
> Signed-off-by: Nicholas Gould <ng.contact.secure@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228063004.2367=
56-1-ng.contact.secure@gmail.com?part=3D1
