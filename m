Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797679690;
	b=WzjdOzuB2qj9BnFdzgzpS69mZ8GvOPLTLJTvZevHcoh+F6rXsyvayGIgrN5V8yqnNeZs
	 X6tp2eDSr4kmVqNPHsXBi8iex58P8TwkTgcMG1Y97GwSjnm9ldwgGrKw/VaklDTYvv+3e
	 rjb4mEvEJ9ktFgWYfQ9FgkM9Dl+F4zvG39LHakhidcohh4ZcdpmRDiOSSmI/l2BBV/8ng
	 j7/geHnXSfqK5HAELez2UZJkNLg2g1GNmbRm1qRNAg88YYDeXLPyrQZoc/pVIOarDUnWN
	 kvh0IksR/OT38qqcKefRy3kBaTp+5q1BroKNv7Pcfi9sWBy91lbHiTo24SUs1iu4vDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797679690;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=OYJQhTstWyLWehzvMjFj8xY/RpUAABBWbfJrOLT4VzE=;
	b=dWAV6IbJsW8i8Adh0fKK/NYVpQzf/DBEjNNz9BiMeFVvQPHvADhdRShgvqKN1Fo6PAL3
	 blRwep20nfilIECwkQ9Gw4QaWTDywXgou3u3fD73pQGuqW6bsg7YUxgSDu5z+b0beXO7e
	 DLTbzIMn79/+i2WrgPwXV4R7ZEgBmxKHkvpy2WLBAp2pNdP8FdpzZRmuYWpp1I3pj0jiY
	 8PhyZhoSKLClX+MTp9R1TUGmVFwcMp3w7o+E32UVGSlX1jzMelEhZajswiqAzSQ5+ZXlN
	 M/jNIPaB4nnX3PXxVHuuq/YT5ZJ6cMcO3rCbcxDrN9cboyrGPX2UtDFFwHWFRFePE4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cp0NTSdn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 745DF606A33D
	for <linux-cifs@vger.kernel.org>; Sat, 19 Dec 2026 11:28:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cp0NTSdn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 097EE1F000D9
	for <linux-cifs@vger.kernel.org>; Sat, 19 Dec 2026 11:28:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797679690;
	bh=OYJQhTstWyLWehzvMjFj8xY/RpUAABBWbfJrOLT4VzE=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=cp0NTSdnUHPjdrZs+lgYMQXUjK4DO40nhP3dLUYgO39LPniLKOoA8XKQ5opJ9rxzT
	 qib3vKcAqUQ7YI6s5+uX1+t++z0wmyewIDfQ4KwtgdVp2u+7Ib8Z8ZbCqLbUWnDIpK
	 eTkNfCZDiu4Bdnpd3puzWFg/coAKScL7eiFFlHNICdgi5Y6rABDhLQKq+5uzQI9K+o
	 YNgAkudHxRENd+LcdRd4AAXtvj/esnwrSgEALhXkOjH5OYQ4fME8TC/cvnLfxnbvjR
	 hqnoaG0fRnBD7TUXClfRxZIpnv58ZMlaTJA/C2TXUFD/WBHXd7JuZrYSuF8ef781i4
	 4HYqh7bem/4IQ==
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c55ca0025c1so483519866b.0
        for <linux-cifs@vger.kernel.org>; Sat, 19 Dec 2026 03:28:09 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErF7005YlxTnLV8xn97W9xtCI/5H2K3NKQiDqE/CMN+y2V8ywx2la8cBkbGXNvC8unmGSYEb8Sa5TjFh@vger.kernel.org
X-Gm-Message-State: AB4q+uEEiQv45cyIh5HTcxZIJMRVD7mwjR0qj9bCjZfIZjWJIXPwYQ8L
	eLud2lFIccwhxxdsSH8ov2MoU9JI76PGqrHr2WQ2WokxprmEatsVPNsB+0B2G4l90q0AAaqIjQQ
	Si1FWTviZ9o38OO7EFVGcYw3j9nu/6+4=
X-Received: by 2002:a17:906:c14f:b0:c46:d493:501a with SMTP id
 a640c23a62f3a-c599c67a6b5mr70489866b.22.1797679688693; Sat, 19 Dec 2026
 03:28:08 -0800 (PST)
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218164720.3543720-1-sashal@kernel.org>
In-Reply-To: <20261218164720.3543720-1-sashal@kernel.org>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Sat, 19 Dec 2026 20:27:55 +0900
X-Gmail-Original-Message-ID: <CAKYAXd8nxmB6ph4nXxdRXxNawAs3j_K6dOdrK1bgQZNLSeq-SA@mail.gmail.com>
X-Gm-Features: Aa3M54rOr-edxySO1aRrOuJ3MR3yS-mbtU-aU1IDYwth0lD-iyegdTGVuY4w-_0
Message-ID: <CAKYAXd8nxmB6ph4nXxdRXxNawAs3j_K6dOdrK1bgQZNLSeq-SA@mail.gmail.com>
Subject: Re: [PATCH v3 1/3] ksmbd: destroy the request workqueues after the
 transports are stopped
To: Sasha Levin <sashal@kernel.org>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>, Tom Talpey <tom@talpey.com>, 
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>, Hyunchul Lee <hyc.lee@gmail.com>, 
	linux-cifs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 19, 2026 at 1:47=E2=80=AFAM Sasha Levin <sashal@kernel.org> wro=
te:
>
> ksmbd_server_shutdown() destroys the request workqueues before
> ksmbd_conn_transport_destroy() stops the connection threads. A request
> read in that window is queued on the NULL ksmbd_req_wq, and rmmod then
> waits forever in stop_sessions(). With an msleep() added at the start of
> ksmbd_server_shutdown(), so that clients can connect after the unload
> has started:
>
>   Oops: general protection fault, probably for non-canonical address 0xdf=
fffc0000000038: 0000 [#1] SMP KASAN NOPTI
>   KASAN: null-ptr-deref in range [0x00000000000001c0-0x00000000000001c7]
>   RIP: 0010:__queue_work+0x50/0xe10
>   Call Trace:
>    queue_work_on+0xc4/0x100
>    ksmbd_server_process_request+0x216/0x3b0 [ksmbd]
>    ksmbd_conn_handler_loop+0x6b6/0xe70 [ksmbd]
>    kthread+0x316/0x3e0
>
> Destroy the request workqueues after the transports are stopped. Request
> work can then run after the netlink family is unregistered, when no
> response can arrive, so mark the IPC as stopped there: waiting requests
> are woken, new ones fail at once, and an RPC_CLOSE is still sent to the
> daemon without waiting for a response.
>
> Found while reading the code around a lockdep report from slockdep.
>
> Fixes: 0626e6641f6b ("cifsd: add server handler for central processing an=
d tranport layers")
> Signed-off-by: Sasha Levin <sashal@kernel.org>
Applied it to #ksmbd-for-next.
Thanks!
