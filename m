Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798534543;
	b=0BsCSvO16aEiHs9RsQa4+LOz7kfII+ezf+1P6lWEuQh50aLKWWw0qkagTLyq8s3zTyeI
	 sVUoZsKXB4sYzgUrB6V+O2aWbUul8j2MkYPdwPdHWlIbMYUBWxa9viiF19y5BPqnjvBSL
	 YryAFZZACGEsTIcylVTaaTF/NUBbAsMTcWXWWRI9Luw15P4Bt9xRhVdJGZ22vTygGhFkD
	 OBIUfm4bhCCT1QQiIuUkxNeMJ+oX6RJCvdHGrDlC6YWhTI7063Zvg7b0HCQsfDVqEuyA4
	 wRF4lCnu5v3X0NVmlvw2glLmzHhntdOZGPdIalrC87rch9yvqib5qApL/vTM1VXqw1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798534543;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=rqRZHYWgRflHdmj6LhNF6pc+BXumC0AZUmi2nZYx9Mw=;
	b=elWsnAvT4+rGTURtl8/fKEAsWmqKpDJMMnFrn3ouhqbZ847pnNvL0rkWbr7hjeM/aZlM
	 9qCXcF4qN9UfvhMut2uXq9JU8LNraFQfFy7YkcQ/Htfl23Ag5YKsqy1FnDSpK1Ihs/RZo
	 jJcCyiZtXrpvflyaIGykRwjVoEh0NsNKo2CKkIPYsw3iPJuY/NliscVxaY6ashJdBZ54v
	 yzLVnjRBWQ+Fxtr7miGw7stYUwoMev+MuEWEFQdqKgyoQkkkWrS/Cx469UIN2tT14rsON
	 wDiBwBEMvvgoeWN57PfU3R+4g78X0S0MNmj0akWqLzzeel/ZH/9kZk1+islRrWkdXlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d9zwzAoj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CD37606A698
	for <linux-cifs@vger.kernel.org>; Tue, 29 Dec 2026 08:55:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d9zwzAoj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0C35F1F000D9
	for <linux-cifs@vger.kernel.org>; Tue, 29 Dec 2026 08:55:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798534543;
	bh=rqRZHYWgRflHdmj6LhNF6pc+BXumC0AZUmi2nZYx9Mw=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=d9zwzAojOT8G0FPNjDBwMJDcO0rw2ji9Iy5OT2xfAf0W6ffkAsfSKkt9TFHq2yPux
	 sZ7ElQpMxuGot9otJ0HdX08FOFzfMoW4QmB+IegUdrC6ztr2Ds6tBwnYIBGgPVfy/S
	 lfgWu4pxwsumepn+pY76wbcOXOiQDbU+F8v97QAAI5KWYyVjoMCMRHlU2kcjtkgJ10
	 9kq71ytFbj8uxA54DjchILY91eTLxHFh8R8m5M3EhtlqC2QWOS3Wf2QJHYm7x29r2F
	 xNslLHPT18qST2sITsmihedB8WLhxB8ENx/rD2mWM96ZOznTboODiDufFOcqydvGcY
	 YH6e+1/btxAsg==
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c526cd606f0so772652766b.3
        for <linux-cifs@vger.kernel.org>; Tue, 29 Dec 2026 00:55:42 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEX04hmXe/eQ7w70k7Zl1uio8BaNCj+yyUT5tPA87Z544n5i8XdX/tck1UA+JfGwn1XfCmIkeMyA0ZY@vger.kernel.org
X-Gm-Message-State: AB4q+uEsCDiCbebaq5iK8H3N9kfGAKMgsv3WhYECNLR9GPxqiwtqR8JA
	YWjbnxZMx7ha+a2f3effCUZNMRVmNyQMiNbXgK8IHv3Mvf7L1YxZn6Qma8iHXw9+Cu2Dek4oWUg
	TW1SpwtPB7Pn6rGIGXwvywtfLRYC6Z/s=
X-Received: by 2002:a17:906:c10d:b0:c50:475d:980e with SMTP id
 a640c23a62f3a-c59ea82e680mr1260400666b.38.1798534541737; Tue, 29 Dec 2026
 00:55:41 -0800 (PST)
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261228234707.4104440-1-icb@fastmail.org>
In-Reply-To: <20261228234707.4104440-1-icb@fastmail.org>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Tue, 29 Dec 2026 17:55:29 +0900
X-Gmail-Original-Message-ID: <CAKYAXd9n72GTfDy-bnMX1AD2HjwgLZt2XvBPtgsOvAAnLUxy+A@mail.gmail.com>
X-Gm-Features: Aa3M54r7N2wZb8B1I4cpZ50FKrZtQAzrtsRKJDWSTZWj_N8vWOSSQrzyPPJz5sg
Message-ID: <CAKYAXd9n72GTfDy-bnMX1AD2HjwgLZt2XvBPtgsOvAAnLUxy+A@mail.gmail.com>
Subject: Re: [PATCH 0/3] smb: smbdirect: fix the error paths after ib_post_send()
To: Ian Bridges <icb@fastmail.org>
Cc: Stefan Metzmacher <metze@samba.org>, Paulo Alcantara <pc@manguebit.org>, Tom Talpey <tom@talpey.com>, 
	linux-cifs@vger.kernel.org, samba-technical@lists.samba.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 29, 2026 at 8:47=E2=80=AFAM Ian Bridges <icb@fastmail.org> wrot=
e:
>
> This series fixes what happens after ib_post_send() fails. Namjae asked
> for it in the review of the send queue sizing patch [1].
>
> Patch 1 stops ksmbd from posting RDMA READs that siw can't start, as the
> client accepts none. These led to an error for work requests that were
> queued.
>
> Patch 2 waits for the device before the memory of a chain is freed, as
> ib_post_send() can fail after it queued a part of it. It also refuses
> RDMA transfers without data, which older kernels can request.
>
> Patch 3 fixes a small race in the negotiation of the client that turned
> up in the same code.
>
> Two cases stay as they are. siw can also return an error for queued work
> requests if no CPU is left for its TX thread. And ocrdma refuses the work
> request that ib_drain_sq() posts, so nothing is drained there.
>
> This series was developed with LLM assistance.
>
> It was tested on ksmbd-for-next at 07903b99249a with KASAN, with ksmbd
> and cifs.ko in one VM. Errors were forced with test changes in rxe and
> siw, at the first work request and in the middle of a chain. The
> connection is closed then and the client reconnects. Without the series
> KASAN reports use-after-frees in the middle of a chain, and with siw for
> a client that accepts no RDMA READs. With it there are none. Writes over
> RDMA still work with siw for a client that uses MPA v1 and sends no
> depth, and with rxe for a client that sends a depth of 0. A transfer
> without data was tested on v7.2 with the new helper. The race of patch 3
> was shown with an added delay and two VMs. Parallel reads and writes
> without errors work with rxe and siw.
>
> Nothing was tested on RDMA hardware.
>
> [1] https://lore.kernel.org/linux-cifs/CAKYAXd_iVKD4nrV=3Dky6=3DTAsE4YzL3=
quG8D3KjkwukO0Vxe=3DxaA@mail.gmail.com/
>
> Ian Bridges (3):
>   smb: smbdirect: don't post RDMA READs that siw can't start
>   smb: smbdirect: drain the send queue if ib_post_send() fails
>   smb: smbdirect: arm the negotiate timer before the receive is posted
Applied it to #ksmbd-for-next.
Thanks!
