Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797679707;
	b=cqqmjf6Pony5vZB7nAoNodWFwskYBD5wlRyC414UZYW/4PcvR2vlUVsV/babPp+PE/xj
	 GxwtLVUoWsVKOizxO9nwiQMyIuGnsTzD/wLHVC4MbJze5kMbbgUNIo+LVa6gL3lGJfeIv
	 wMWxXYyNwBU5WotJSaJZx7OKK6FEILwEz+N1TL/0rQJQCI/Lj6V7Ar0QJv9znVLJcX/Z6
	 oG+WPX6CNc6uw7jbC94NUWarbfU/e3chlqZ+kh33VoV1FGivL5VgPDfVAu0oorKV1D+mE
	 YU2tYC+7S4VBPFy6rOk/LY6TXwQlYNbzcWKxi5WWA7oz0bKWQ4KajFzcER4JMUmTi4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797679707;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=fqXTpd4PNbWlrp/yFORCG5gzFNWXFzSbKC5vxYYpz+M=;
	b=BlwGFzA+W48jAnRDKnSJJGGM24rFbamd29a+8Q2fYx4/6KdiTBHF+3b5SyQQD239o0X9
	 Zu4nwUGf0H/CsGs26ZEvQlRhUTfFt45e0RXxdqd83fSkH4aINkf3AhwfGsmBWuhXA2YCr
	 qowety7p0Bwo3CWVxWecKJnIJNbdt4xznlGGr0PeDbynADwVGyRcc55F+zrrFP3Uxf8uU
	 qfXCM9RGw//YgzMWe0kUEcxofHDVx/8bm5yClNo4tjjDLlBtqWfd796e5XjJqCHK7MziP
	 +DF74udhnW7mS21x7FnCxFP/h9LTc8Ki5CHYNUWaSMzwGgA1qeOO4RCmiT5YzzfvZ9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MnUsGegA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 114D9606A339
	for <linux-cifs@vger.kernel.org>; Sat, 19 Dec 2026 11:28:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MnUsGegA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AB7C21F000DD
	for <linux-cifs@vger.kernel.org>; Sat, 19 Dec 2026 11:28:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797679706;
	bh=fqXTpd4PNbWlrp/yFORCG5gzFNWXFzSbKC5vxYYpz+M=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=MnUsGegAi2DAzg5XJA2g7odVP8hydF5TJt+ysoRBkPLgDJntFbVMMTVHNJ3t+1U9r
	 1KCuK8ag6+R1PRAanRHiee/A3Pm3WoJVvMQXoq9QPqaj51vmUwOH5HCMPVzQWYjBVD
	 fiZQ6VlcYyiHx0UCEezMef/420daclQYwuHC2UDVOt3OQYhEHJgiM2gn3AzCHSri5S
	 XmOSpA7jQySgU9AE1nOWwQ62dRB5FFGh9wrvm7u0VzXUdq9HuV5YNNEUEvIcHl6hgE
	 /qtZ5OFlG2SdUEWbAUgiEsJcWP3coT2KuFpiCx6s2CqVtl1oT+7mcDqHTpJeSBqDkG
	 DYJ+zRh1J63Cg==
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c566b9e2899so486797866b.0
        for <linux-cifs@vger.kernel.org>; Sat, 19 Dec 2026 03:28:26 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFeDJKxa+AJm5GPvIOElDYL9uSXU3WZK57CcbWsOh5ybWs4D4CvtCquu5d2LsxrFTCiyS3Tqot4ENjL@vger.kernel.org
X-Gm-Message-State: AB4q+uFY/a9548qxHOseiVU0vVOlxqWg5pIa9o/xBcqCk6KV7NDG7QHG
	cYTpX/YQp38rTTtlSvV0sPtaXc5egI354RlU6egs0BIQass7yeEUpiwcjzBIoda1RzG8t2ksDi8
	QuJ1Mhe6T6TAEnLSjk1vV/zJs3ALPf78=
X-Received: by 2002:a17:907:7293:b0:c55:c7ee:93a2 with SMTP id
 a640c23a62f3a-c599c6835e0mr74862066b.24.1797679705391; Sat, 19 Dec 2026
 03:28:25 -0800 (PST)
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218164720.3543720-1-sashal@kernel.org> <20261218164720.3543720-2-sashal@kernel.org>
In-Reply-To: <20261218164720.3543720-2-sashal@kernel.org>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Sat, 19 Dec 2026 20:28:12 +0900
X-Gmail-Original-Message-ID: <CAKYAXd9O0oVtPe_xO+0_RsLgjZF2DeLsiABgL8XZvtRVt7UAFQ@mail.gmail.com>
X-Gm-Features: Aa3M54oZCFBnvWGk4R3cFdbFargrFBCNJVV1JT9Jb-mi9you9LF9ukSvM0fJBL0
Message-ID: <CAKYAXd9O0oVtPe_xO+0_RsLgjZF2DeLsiABgL8XZvtRVt7UAFQ@mail.gmail.com>
Subject: Re: [PATCH v3 2/3] ksmbd: drain the control work before tearing down
 the server at unload
To: Sasha Levin <sashal@kernel.org>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>, Tom Talpey <tom@talpey.com>, 
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>, Hyunchul Lee <hyc.lee@gmail.com>, 
	linux-cifs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 19, 2026 at 1:47=E2=80=AFAM Sasha Levin <sashal@kernel.org> wro=
te:
>
> A startup request from ksmbd.mountd that passed its state check just
> before rmmod set SERVER_STATE_SHUTTING_DOWN goes on after
> ksmbd_ipc_release() has cancelled the heartbeat. It can arm
> ipc_timer_work again, whose heartbeat can queue RESET control work, and
> it queues INIT control work on system_long_wq. Nothing at unload waits
> for any of them, so the timer or the work can run after the module is
> freed:
>
>   BUG: unable to handle page fault for address: fffffbfff802b626
>   RIP: 0010:__run_timer_base.part.0+0x353/0xa50
>   Call Trace:
>    run_timer_softirq+0x127/0x270
>    handle_softirqs+0x1fa/0x840
>   Modules linked in: nls_ucs2_utils smb_compress [last unloaded: ksmbd]
>
> Queue the control work on an ordered workqueue owned by ksmbd, cancel
> the heartbeat after the netlink family is unregistered, as
> genl_unregister_family() waits for a running startup handler, and
> destroy the control workqueue before the transports are stopped.
>
> Found while reading the code around a lockdep report from slockdep.
>
> Fixes: 0626e6641f6b ("cifsd: add server handler for central processing an=
d tranport layers")
> Signed-off-by: Sasha Levin <sashal@kernel.org>
Applied it to #ksmbd-for-next.
Thanks!
