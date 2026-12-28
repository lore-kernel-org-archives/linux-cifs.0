Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798458251;
	b=r/epac1E4r0OB8HMqqNwgDW/h4G9maNxYOX9XPxdVE7n/Wp0ZDJ9Ga/G6MFRhSGE/jtT
	 H8YC2FtRBko+4x0kAVJdUwE5FYfv9d34MlFY2hbDgcnVQRQEUtoBlAmqIhEtAx0dfUnrx
	 tm0MjqRbClmZPC8nZtj4hdNuUwPQFvEREwoaNxxeJs/0lGBiVRmZgzHldLdbkpHAvRJ9e
	 zaabyBqlxBzvIKGGDTeNGbAenKVPJpyr8E/sKusRBHoA5PffrEEGbs2UGYdmriM+CvPr4
	 OQtJbMK5BkjbaNSr8mRXyP4Dj1unfHnTB9Ido3vKelZvNlkSjD32OmwO1lSCErmASiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798458251;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=s0a0iEjhdmXf8YIOCjqLai8Q42Ia8k32cmCW4mf2T2Q=;
	b=otrEC/JK0XzlnNmegCalD5n1x3bEQS2kYCf+uX4ZkP31HIm0Ifx2MHiAW7fDD/GDudVa
	 WqSw4AANROVAp6JkA3RSAPb2mTtoUgU4opmOjz3yZskgNFtw5tRSRNgxDjiQPrvHEU304
	 JvhfQGC7zUouY3WarNXuoww2cJjP+sW7UTrfTXSHTB4Bg1RnUoCtuVIJd3yDJnvn7Hwty
	 VLnj9SseD7LmJk1o5eCblTb9zGNEkojvA77IZLdSv97dXkPyiPvG0r+4zQiHdvEoLH7qC
	 ABH9k3MwE8sJC1lIfD9YQrvJd2DkLaGz0Q3EqlHwj6aM6EX/QsHoPtXKBR4RmkrUZ3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lRMFb21W;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C819606A31F
	for <linux-cifs@vger.kernel.org>; Mon, 28 Dec 2026 11:44:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lRMFb21W
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BF3501F000DB
	for <linux-cifs@vger.kernel.org>; Mon, 28 Dec 2026 11:44:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798458250;
	bh=s0a0iEjhdmXf8YIOCjqLai8Q42Ia8k32cmCW4mf2T2Q=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=lRMFb21Wwv3RfLPbA7QZcj6Oie1IGGak4FBW/QNkaEnygNqEShX55MdEDcnhe/DCc
	 Hmhs6x+28SAZ9KOZQoHO996bpaoDpw60XnWpXB1dx9UzEgH1KwC9YnONe1T9smvbDO
	 LoQvwq6c4+SGp5YQUredZhbh0K6t+CzkR6rwWuy2Bpr2XgzYRyvdL0I3Bq5jZj/1PN
	 c+V5xp0olhBpQH2RW+1vgpjfnLTMv4E6P2jbVweHk4RiGQm1c/rkwoeuK3P6gfN0pi
	 b3RceO/vOt6rlJw7dsf8bQcpHFV6WUtApcW/1sa5ROOK4fYseqBBT0HQgdruvdcqpt
	 +KqhGtrufMn/g==
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c59da68672dso823648166b.3
        for <linux-cifs@vger.kernel.org>; Mon, 28 Dec 2026 03:44:10 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEmuYZuk/NX5xWAWdEER4KltuacAFOP9HQcUR9oU/hQuHOZi4idHDX/HyRKNb0BdPSRJePtVA1P/zM6@vger.kernel.org
X-Gm-Message-State: AB4q+uFS94p885fQvM0+nIA0x5FOj5dMDkbnaVYcatHLu3/VsY+S9vOm
	3nWUzXcnwMWt+bSrzMcDmIhjIb6mOSgzxiuUAfrsMB0fM7PbnlRhnqsQWepRD1EWKYNc75FrSEm
	cUIgQL5ekK6UnDUlQqErLmAn4OfhtXO0=
X-Received: by 2002:a17:907:3f17:b0:c56:beaf:13d7 with SMTP id
 a640c23a62f3a-c59ea8254c2mr1143234466b.29.1798458249444; Mon, 28 Dec 2026
 03:44:09 -0800 (PST)
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261227102438.177048-1-congnt264@gmail.com>
In-Reply-To: <20261227102438.177048-1-congnt264@gmail.com>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Mon, 28 Dec 2026 20:43:56 +0900
X-Gmail-Original-Message-ID: <CAKYAXd91cph1KPEh0vjAuOr3G6b-xx__Hiv4YoEwWKeJTCWzkg@mail.gmail.com>
X-Gm-Features: Aa3M54qwYkUfr_nNtYngv3ihafmWyspWilxRsJZXHn8hXlThor55LH0xatrjcE4
Message-ID: <CAKYAXd91cph1KPEh0vjAuOr3G6b-xx__Hiv4YoEwWKeJTCWzkg@mail.gmail.com>
Subject: Re: [PATCH 1/3] ksmbd: validate startup interface list size and bound
 string parsing
To: Cong Nguyen <congnt264@gmail.com>
Cc: Steve French <smfrench@gmail.com>, Sergey Senozhatsky <senozhatsky@chromium.org>, 
	Tom Talpey <tom@talpey.com>, linux-cifs@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> @@ -307,10 +307,14 @@ static int handle_response(int type, void *payload, size_t sz)
>         return ret;
>  }
>
> -static int ipc_server_config_on_startup(struct ksmbd_startup_request *req)
> +static int ipc_server_config_on_startup(struct ksmbd_startup_request *req,
> +                                       size_t sz)
>  {
>         int ret;
>
> +       if (sz < sizeof(*req) || req->ifc_list_sz > sz - sizeof(*req))
> +               return -EINVAL;
Could you also check that the last byte of the interface list is NULL
when req->ifc_list_sz is nonzero?

> +
>         ksmbd_set_fd_limit(req->file_max);
>         server_conf.flags = req->flags;
>         server_conf.signing = req->signing;
> @@ -413,10 +417,10 @@ static int handle_startup_event(struct sk_buff *skb, struct genl_info *info)
>
>                 pr_err("Reconnect to a new user space daemon\n");
>         } else {
> -               struct ksmbd_startup_request *req;
> +               struct nlattr *attr = info->attrs[info->genlhdr->cmd];
> +               struct ksmbd_startup_request *req = nla_data(attr);
>
> -               req = nla_data(info->attrs[info->genlhdr->cmd]);
> -               ret = ipc_server_config_on_startup(req);
> +               ret = ipc_server_config_on_startup(req, nla_len(attr));
>                 if (ret)
>                         goto out;
>                 server_queue_ctrl_init_work();
> diff --git a/fs/smb/server/transport_tcp.c b/fs/smb/server/transport_tcp.c
> index 1045eca581c3..5c7f0817817a 100644
> --- a/fs/smb/server/transport_tcp.c
> +++ b/fs/smb/server/transport_tcp.c
> @@ -661,11 +661,14 @@ int ksmbd_tcp_set_interfaces(char *ifc_list, int ifc_list_sz)
>         }
>
>         while (ifc_list_sz > 0) {
> -               if (!alloc_iface(kstrdup(ifc_list, KSMBD_DEFAULT_GFP)))
> +               sz = strnlen(ifc_list, ifc_list_sz);
> +               if (!sz)
> +                       break;
> +
> +               if (!alloc_iface(kstrndup(ifc_list, sz, KSMBD_DEFAULT_GFP)))
>                         return -ENOMEM;
The string length is already known here. Please use kmemdup_nul()
instead of kstrndup() to avoid calling strnlen() twice.

>
> -               sz = strlen(ifc_list);
> -               if (!sz)
> +               if (sz == ifc_list_sz)
>                         break;
At this point, alloc_iface() has already added the unterminated
interface name to the list. This check can be dropped if we validate
the terminating NULL as suggested above.

Please also rebase this patch on #ksmbd-for-next.
Thanks.
