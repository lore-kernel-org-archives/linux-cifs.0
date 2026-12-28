Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798460174;
	b=HJOvzDn+THPLJUFUFXJzsYYBR75s7oKDrHH9dTMsrqIHWdMCNRN7VHnP93X6sM8jNmzI
	 iOkpsO3TeANI+FvNZ+ID7+Wej4/WkUuStYyAJLNrsObweqIvlwuuNRIvTgBQTYtPloBK1
	 M5iBCZDkuh6dEpzjXHhnMZKjo0dAMRTmlNM8293wVtCTDsk5ricBPj2JQG8Crvkqq042F
	 iGuBaa8Kd6sHKCPcpyKh7SD3Y6Qzr3Nlg02fVZi1JNRGlQJ8TnzPmm1sUQuetluMEuNR5
	 X7jqZEmGo5ZYPv+zn6CiqW00e+/gIuGjmmGg40WP8tCIKY5qeFafQNFbrRONDizOGKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798460174;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=fOfOAyViBMtxdk0IMm1geqwYVk29xzVg/61v/nQz6EY=;
	b=bI0KpRoF1G8a7h/Jyo4kVV8AuswBiw/NRp3t4K35Qh2p5YVFO6EliQezdrRiWwHFzynV
	 /RXAY3Sb+SCK8OUbEdkDccBgyGjCcJzVgF4j0xnSPF9q2bfab9a43md+OJ7b58U44zR3v
	 ZfvVLsVcp9O0R5lCoipY+CeAIiTJ+KtXB7nqSfVx++E6mTVR6KdAiVS0s8ADxpIt3ut7n
	 7kmKWpFjUvykKDP+Wnjk2UmM6w+8ulDgo8Up4t4qvP96ds0UrGdnSGFQpPsL6vpZWFFAM
	 KAj3B+YIs5qxL2w6roAwSjscjPp4wTv5qgtpkCkblTPzqpuSdCj+NKUNTF1hM5KLDTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cSZA4dyn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87B07606A682
	for <linux-cifs@vger.kernel.org>; Mon, 28 Dec 2026 12:16:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cSZA4dyn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1861A1F000E4
	for <linux-cifs@vger.kernel.org>; Mon, 28 Dec 2026 12:16:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798460174;
	bh=fOfOAyViBMtxdk0IMm1geqwYVk29xzVg/61v/nQz6EY=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=cSZA4dynajvQedZCWu3n1MKruiYMLV5jmvYvIEgWPrFwatzNYV4GDXgT75CpGIKBZ
	 Bra4cpmsdDuUimuuNUOQLiN9ztEw8LoG2Nam16k0KvOWIC+yZUDq1e+iEGeME+pSYD
	 dyEBrJgHww5JEhQuVpLPWW89xYqFryqmBt5StqtEI27N0leBfjef88fRd7yg54E5Am
	 rzL2sOdrh+J8UbXVf8wUpu5MeIyGT7Wa/FesDAs55xkhDr2SGfBmaSCXGlL46VNnJq
	 Pjeg3C6qCVosxgcKaO4OCrhdy2ThzBsbJ8gPY/6S0+GvKN+DYVKVWxZZBupF9UzRzo
	 jHVRqAgbUdfug==
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c59a3761303so800033866b.3
        for <linux-cifs@vger.kernel.org>; Mon, 28 Dec 2026 04:16:14 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGgVSnH2GOvkgGa35r3BwVukq4fo/NvmoBcA45hQjy3/Zarg4FIDJuyWnTqwg+LdISXf669ojY8pCiz@vger.kernel.org
X-Gm-Message-State: AB4q+uGjLrnzyREd8+x/zsErvrT7hMLTPJkiO/iFwMhgTLacnNN2/OR8
	u0WZsR6yznkZ/dx4p3G9mFHjATRG3k1VNoHZ2Uhen9QKNjklghae+ZOfv3Mqoj3PBfwDMcA6yoo
	iYv02qasYYKqks01CwKa9GGbTf068eeM=
X-Received: by 2002:a17:907:3d15:b0:c51:24a7:deb7 with SMTP id
 a640c23a62f3a-c59ea5e372fmr1115950566b.3.1798460172751; Mon, 28 Dec 2026
 04:16:12 -0800 (PST)
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261228061625.227764-1-ng.contact.secure@gmail.com> <20261228063004.236756-1-ng.contact.secure@gmail.com>
In-Reply-To: <20261228063004.236756-1-ng.contact.secure@gmail.com>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Mon, 28 Dec 2026 21:16:00 +0900
X-Gmail-Original-Message-ID: <CAKYAXd9ZWYTD4sKrnpoaXOaPX93cCtOsDw60mMNOFp40EHqCCw@mail.gmail.com>
X-Gm-Features: Aa3M54pW0Ha024J1KpTwER5w-sN_yaSxXg3OEa7aVWLbYKClZkK2NhvLCsfH3do
Message-ID: <CAKYAXd9ZWYTD4sKrnpoaXOaPX93cCtOsDw60mMNOFp40EHqCCw@mail.gmail.com>
Subject: Re: [PATCH v3] ksmbd: always initialize struct msghdr completely
To: Nicholas Gould <ng.contact.secure@gmail.com>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>, Tom Talpey <tom@talpey.com>, 
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>, linux-cifs@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 28, 2026 at 3:30=E2=80=AFPM Nicholas Gould
<ng.contact.secure@gmail.com> wrote:
>
> ksmbd_tcp_readv() initializes only msg_control and msg_controllen of its
> on-stack struct msghdr and hands it to kernel_recvmsg(). tcp_recvmsg()
> then reads msg->msg_get_inq, which was never initialized, so KMSAN report=
s
> an uninit-value in tcp_recvmsg. The ksmbd receive loop runs for every
> incoming SMB request, so the report fires on essentially every connection=
:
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
> Signed-off-by: Nicholas Gould <ng.contact.secure@gmail.com>
> Cc: stable@vger.kernel.org
Applied it to #ksmbd-for-next.
Thanks!
