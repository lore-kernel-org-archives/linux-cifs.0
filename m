Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796306078;
	b=vCCQfQ3lraTP9sd2+De4kepU/Nig7s1XEvl9T40EbGwMwWoJxpxghBh8EEl6aOO8g5Ty
	 lPiDSm9iI7ghq35ywZphvVLX9Ko66VQQvVBUi0mhZhrLTrS5H1qN+ofwmRztqoZM38Kjm
	 WUar2+ljlKKcTXuXnrq07sKxS6GOHs++VHDOmuA9op91v+srGxAS6XFulK5ci7gjMuxXX
	 OgkxmPpX9s9jVggXoevvMHIDdDqBQ3ZUl0rpP6lYTSlYFmeUBgGHHLEpT5jzVvwnfqfKY
	 pxbVqV1vouiGfv0YNSs3ckXh0dYo5p//IIw2MAnwcbZNS1prjruQioApYKuqN4HGnMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796306078;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=TqpbdiOqM6iYAUNG8v/zN9sxjkQjC7fUaWACJRo3xFE=;
	b=hu06+XYhWnXfERUtEt/gZJt+lQV/rGHHp3xsPkZQ2kD/RxD3q1awdS2IAnrTk5fDGb/c
	 XeSgtoIr5dPezZMUZ2QFiRDdA4N6Am18rHOECdIJy1m2H5NUsZquIK+7FkGLRzPs+FGwb
	 wYHix+0HfCETtuQ0tDpvcA8cCdaqmDVEOTR0quhWjoIBYdJ8LpQ1Y4tqiyQ821XvKUbPB
	 tpI1YzOEQJcQ4ceAv0TopUViYn9gF1eaEzNevu2UUwUaNCAKecQD+TgkJHZ9cyggDzHRQ
	 GIqq5RC3EAPnQR15K1v6HWM4K/549zjGcfNcpS46Jc2QbijW4JhG+AA69t/ffpSry1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EtBLEk33;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9B77606A684
	for <linux-cifs@vger.kernel.org>; Thu,  3 Dec 2026 13:54:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EtBLEk33
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 829CE1F00899
	for <linux-cifs@vger.kernel.org>; Thu,  3 Dec 2026 13:54:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796306078;
	bh=TqpbdiOqM6iYAUNG8v/zN9sxjkQjC7fUaWACJRo3xFE=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=EtBLEk33WZKw+Q47io5T4VVBKV5zS35s8GcKhNjsksDr/wLHUlWezb8u9LiCEZVOb
	 I77AsN0uHSYY/ny28w3k3dMTRvvYJPI+bFXZuYgwckwq3U1YIdo6okdWCiugNlStBn
	 n4JSocvmPkuSgpd482c6Rq+swBjoPP2pH7d2KqKAnE9qQcL/Y2gAGpSwT0g9byvhas
	 ib4cXOepF6giI5poI/4sAw6qqNqBKTBjln+FoOnoEOUzTr/MbKuir1kYHAelVR/sGt
	 vTjdPtRk+OOMC16enVCjf54Ni+Fqe2v5aFUkJlM7ibK9Tli6JRmPwkdUSeRTLHNNBI
	 o5MHpi7gJ1a2A==
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6a642495d81so22519015a12.2
        for <linux-cifs@vger.kernel.org>; Thu, 03 Dec 2026 05:54:38 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFbGKyr4oeQYD8mmOr14Xj0nlPrb/zr8sz5KILXmpSScwnpUN4ZsIJyBWcGvjD0YdyvH7rF4XNX2uAb@vger.kernel.org
X-Gm-Message-State: APuU4Z9jq8FEFMoKeREe072li1yBceSwWLRFN1zZhDYfv4xyO9nyawSH
	x4GIsjexfUTqNGFxBejzILOg9KLEDLIRuUKGbbnWKYQp8fQSwUJD8S6rM5JMZPFObMLtlZF8WhD
	6V65rX8UZy9x2PDdq+wkvWm1jzTMiNBI=
X-Received: by 2002:a05:6402:3212:b0:6b7:28f:a3ac with SMTP id
 4fb4d7f45d1cf-6ba37d18d11mr30442891a12.7.1796306077225; Thu, 03 Dec 2026
 05:54:37 -0800 (PST)
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203-fix-k2-ksmbd-get-file-ids-bound-v1-1-b8290edd7bcc@tuta.io>
In-Reply-To: <20261203-fix-k2-ksmbd-get-file-ids-bound-v1-1-b8290edd7bcc@tuta.io>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Thu, 3 Dec 2026 22:54:24 +0900
X-Gmail-Original-Message-ID: <CAKYAXd9x4rHY7ZkQ29vBiYG13SYx07EGTv6vheWfPmxF0NkBbA@mail.gmail.com>
X-Gm-Features: Aa3M54pgSrzg_ImMH27VC6L5Wo4d8YnDJ2LIAW6E9StKmzovVjnIs5DpNGRmNrI
Message-ID: <CAKYAXd9x4rHY7ZkQ29vBiYG13SYx07EGTv6vheWfPmxF0NkBbA@mail.gmail.com>
Subject: Re: [PATCH] ksmbd: bound the FileId reads of an unvalidated compound request
To: bobmcd@tuta.io
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>, Tom Talpey <tom@talpey.com>, 
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>, linux-cifs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> @@ -455,8 +455,27 @@ int smb2_set_rsp_credits(struct ksmbd_work *work)
>         return 0;
>  }
>
> -static bool smb2_get_file_ids(struct smb2_hdr *hdr, u64 *volatile_id,
> -                             u64 *persistent_id)
> +/*
> + * Return the number of bytes of the request message that follow, and include,
> + * the SMB2 header of the current (possibly compounded) request.
> + */
> +static unsigned int smb2_req_buf_next_len(struct ksmbd_work *work)
> +{
> +       unsigned int len = get_rfc1002_len(work->request_buf);
> +
> +       if (work->next_smb2_rcv_hdr_off >= len)
> +               return 0;
> +       return len - work->next_smb2_rcv_hdr_off;
> +}
Could you move smb2_current_req_len() above smb2_get_file_ids() and
reuse it at both call sites? It bounds the read to the current command
using NextCommand, and both paths already check the offset against the
PDU length.
