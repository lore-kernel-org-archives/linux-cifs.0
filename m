Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798457763;
	b=Q5Kj2RtFnyFG5ziugL5F68w65xYQLfzKyl9wikBGMt/jctIMDgJRVOAHLZxpZsbIZNQd
	 nEcZuhoLLvuzaddDZ9tkjBor0U08G+Xp2SYmJoPCjYe/CGeBdQB2vq5Xv/6oIRSa/dFZU
	 /Vrku05k3ug2OgoUsbFmVInv0NNHRR9ot61ZJXjoYup6OXFnRc0/fDDOalV6bg2wNbA+x
	 RzP721nXWqEskp2wJj2CLYk5pQ87jtgIBqOnD0T7cDOLoCmHnzEqXAk1gyZ7SRV9TPvD9
	 a78axNkWcLEIsTQFgIAOzc4nDQVSyVC+rJ+b3BjKilx0CC6HtIizrPnC4Y+D5+1vMhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798457763;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=OCY1M9ArWSnWuuMCMnO2Gpi71ubbIDE+J7X7Rtx6kZM=;
	b=wnuEZZQEVa5SuXUP8Z+KggHZBaUDpcqjJI0GrMdpcc/f6wKJwfQPvcPXfCsTX4vCCCu1
	 O5NIZgw12aoICEzhSab8dlKNRXx0U7ePnyPrZDXTlHyn+Hvg880l1P6uzKc5twa7V2tl8
	 6+WRBx7M9mVYReIcWVs9xwPQCurA/fbzgCM/1hGHySy9WU3uYlGKxDfST+DwiHT/Srxku
	 wDMDiswuxl1edmmG3NJ8aSHBm/FT5oWFj6ZwsrZpyr7SEdlOop0WHOJYrDkXNqRaHrqOm
	 kvT/a3hyvUvlUJ38IMm6oa6JBBXe0cwcjDf901G9vtu64oTlbOYsaa5/MtNkUPio0gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WE1cMvcH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 707E3606A682
	for <linux-cifs@vger.kernel.org>; Mon, 28 Dec 2026 11:36:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WE1cMvcH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F06B01F000DB
	for <linux-cifs@vger.kernel.org>; Mon, 28 Dec 2026 11:36:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798457763;
	bh=OCY1M9ArWSnWuuMCMnO2Gpi71ubbIDE+J7X7Rtx6kZM=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=WE1cMvcH+Mry37HWynZaRVVgkiuQA9N/9f9gp3h8/0XuBB+ZLpUx+Ktnc0ZHOl9FL
	 Y4SKo4Z4hNzVMN5ApTfGdsAbGXQkXXpkz9qJnK8kT1cBAHZK0pn3qUKWRB1fUnA4eo
	 Q54OcH6FH0llN1UEni9L+BufymC+qkbXLahcxV6MOBTaZczWTF/PQMhRXg5pf/0L//
	 V8LX80nu7fnfPtZYLzx2HnCFZYTiqmMQtwjjfkxAg+D0S64cv4+j3aVBpbmZ1t09D7
	 +Tt2YSvDLoIb4Hqieqeq5/+wClwhF9aNoN1YLQtTEciLnbvMllUeJVobsEXAIJP+S7
	 qQStp58gv8+Bw==
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c598e30a5a8so736990966b.2
        for <linux-cifs@vger.kernel.org>; Mon, 28 Dec 2026 03:36:02 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErF7q3TokBShzxq3xA7LZbLGZUGgwjJYbkuRUkW7hAef2IvX5to+Ifglf14+pV6zfXGJybJ/P13CyuHA@vger.kernel.org
X-Gm-Message-State: AB4q+uGlWJDUc94+hmGOERNnJ95pCkI+9gcVHT0l2LzsM48Ey6g+kUZR
	oxxArK0T+Q4/j0cMKEkv+vVSRz9lwwEUr4kDw7lP/i9Fl+qeOYmKp4XjRO6AJOpTp/foHwdl8dm
	gqaZwXZgtBG7D+GSWLTwoRiDJVEuo4xQ=
X-Received: by 2002:a17:907:8690:b0:c52:4f39:534d with SMTP id
 a640c23a62f3a-c59ea807cddmr1207972666b.21.1798457761644; Mon, 28 Dec 2026
 03:36:01 -0800 (PST)
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261227102438.177048-1-congnt264@gmail.com> <20261227102438.177048-2-congnt264@gmail.com>
In-Reply-To: <20261227102438.177048-2-congnt264@gmail.com>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Mon, 28 Dec 2026 20:35:48 +0900
X-Gmail-Original-Message-ID: <CAKYAXd9YbNwP33_-_7FQE5Zg9BQh40UdZY7ycZ_CBn_4LG5NDg@mail.gmail.com>
X-Gm-Features: Aa3M54pyYdk_mehPeW4LZDE8RZsIvsJ1nuByYmrs-xPqG1FUlK3PWYA5n8iCio0
Message-ID: <CAKYAXd9YbNwP33_-_7FQE5Zg9BQh40UdZY7ycZ_CBn_4LG5NDg@mail.gmail.com>
Subject: Re: [PATCH 2/3] ksmbd: unregister genl family before canceling ipc_timer_work
To: Cong Nguyen <congnt264@gmail.com>
Cc: Steve French <smfrench@gmail.com>, Sergey Senozhatsky <senozhatsky@chromium.org>, 
	Tom Talpey <tom@talpey.com>, linux-cifs@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 27, 2026 at 7:24=E2=80=AFPM Cong Nguyen <congnt264@gmail.com> w=
rote:
>
> ksmbd_ipc_release() cancels ipc_timer_work before calling
> genl_unregister_family(). Because handle_startup_event() schedules
> ipc_timer_work via ipc_server_config_on_startup(), a concurrent
> KSMBD_EVENT_STARTING_UP request that has already passed
> ksmbd_server_configurable() during ksmbd_server_shutdown(), or arrives
> during ksmbd_server_init() error unwind while server_conf.state is still
> SERVER_STATE_STARTING_UP, can re-arm ipc_timer_work after cancellation.
> ipc_timer_heartbeat() can then run after module unload.
>
> Unregister ksmbd_genl_family first so no netlink callbacks can run or
> re-arm ipc_timer_work before cancel_delayed_work_sync() completes.
>
> Fixes: 0626e6641f6b ("cifsd: add server handler for central processing an=
d tranport layers")
> Cc: stable@vger.kernel.org
> Signed-off-by: Cong Nguyen <congnt264@gmail.com>
This issue has already been fixed by commit 30cd94afaeff in #ksmbd-for-next=
.
Thanks.
