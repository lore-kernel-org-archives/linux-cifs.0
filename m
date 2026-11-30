Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796025693;
	b=HSlrUz6cnWzIRdW5X841XtpRmVoHwHW6adFrb6fmfcaeO+vtmL9FJIQTSvg6ZScDYVAb
	 BJXpuxtz4cwWCg0uPdCjkWsVsWSvb98FnQ97WbLI1w8M3N6egNOWmjT5Fdi/SxlauSrhk
	 WtVJgn9Hfcs/lwjCOCOxaby5VIpOvQylfZjxedPR1bnjl1f9YwfXrQBPh81IymTaj2QJc
	 dFCeMdQRJIoQdRZoygfmllOoQbOeaQ1tHhyl4hH6xCUPygEA8Ml685oOHxshM75n+GBsF
	 ikF9RtkxQ3kdyUQAu/MCSTgMAIWHCUC0JRo8Op644rTdupatukaMGF51o9zQHm4/ESQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796025693;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=nEXY8hx4kT3CD9c7TVgt8xbGXV7GmZJZOvpz2u1cGf4=;
	b=Rzu4LjSCTiJrTXnS316uIUzsxjqJU+pQo21w6F7xVQcBykNXTIjAoAWbRredZmYew4JL
	 KxgMXTuireFYz5t4Yt7iP+vnuzpbirHwxEqh5ByxF0plMVViBv+nLhUUITnFWbQcekc78
	 MaF6y2YBRlcKED/xhAFnbJTKA2CQD5qu+kp9wMoHjInZQAFExBG08h+X6E4+7pjabaz74
	 drCQhJf91FLSTzPg7YUjFkt5HvujRsP/DhWc85Yj8+BEiz6fF4ktkLA+SOg7jIsAW0A6O
	 y6wa/la19SONZweFjthyfMZ3zWSfeNTkIbRE6jmJO3Wh0XeISrUj4aHKPYM7Ck7BsOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vkll3sy4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD612606A325
	for <linux-cifs@vger.kernel.org>; Mon, 30 Nov 2026 08:01:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vkll3sy4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 52E221F0089C
	for <linux-cifs@vger.kernel.org>; Mon, 30 Nov 2026 08:01:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796025693;
	bh=nEXY8hx4kT3CD9c7TVgt8xbGXV7GmZJZOvpz2u1cGf4=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=Vkll3sy4in2cElU+BQTKEDPxS9lK4yUwtjB3pEfB6ETAFrlkKfZn6EkGetc0xx945
	 0v4O3YrGmhRei62mUuFGZfJu0cXb+SwLPwqanYV5VFpLYdjOgAJn61J1i64rfBMH+G
	 moMqZCjQD0fL0waEy1nFMURuea/2qFNWjA6W6t4BYZwHPfT4VCjSNE2pO+9sTrQ2nx
	 R+iEUPOnrIahejxzpqFOElfh0eAvMZ4wIh2Rads6KG7Dc8s5k1GLRYbr0OY4YZVR0e
	 7JixmwyNtyvopIrlm0ZS/KwFO/GdMaNC/a8N99k57s08Q+u4UplR41rRGz6E6cI8uB
	 XIeQkk/+1gUGw==
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c4d2b741ed9so1626895366b.2
        for <linux-cifs@vger.kernel.org>; Mon, 30 Nov 2026 00:01:33 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEbtVF+byjjAD/hDvc/JH1HeiCd7dWhZbNrrXNtjyT2/dY9SMZ/nSYL5MBQddS1qFsbv1rFfSAt/7lT@vger.kernel.org
X-Gm-Message-State: APuU4Z+ocacU2q04rqudfCWHsEyRV+2atQjUPiqkVxgsR1bS/UmJgG2R
	vprGQwi77vgdW1TKfUL/iU/tA0OsegAQXUsX7ZDUc6lTCru436+l2+yJ9LskH/+R4IpwJkDTNmk
	9tsgEFiXH737pNTDNnorgVN1zO0OWbR4=
X-Received: by 2002:a17:907:1c9d:b0:c37:8c7c:a840 with SMTP id
 a640c23a62f3a-c513a80fcb0mr2583524966b.18.1796025691921; Mon, 30 Nov 2026
 00:01:31 -0800 (PST)
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261129024641.273645-1-zhenwenliang@google.com>
In-Reply-To: <20261129024641.273645-1-zhenwenliang@google.com>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Mon, 30 Nov 2026 17:01:19 +0900
X-Gmail-Original-Message-ID: <CAKYAXd-aMfejhhuTTZbrsqr3uH1KWP2Y0UXmU-dWnp7g3c44kA@mail.gmail.com>
X-Gm-Features: Aa3M54oBiM0sTkrJLGaKgIs2SE-F2nE_y38YQRNh_KfeG_UWq0aonrXn6O81GMg
Message-ID: <CAKYAXd-aMfejhhuTTZbrsqr3uH1KWP2Y0UXmU-dWnp7g3c44kA@mail.gmail.com>
Subject: Re: [PATCH] ksmbd: add a barrier between atomic_dec() and waitqueue_active()
To: Zhenwen Liang <zhenwenliang@google.com>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>, Tom Talpey <tom@talpey.com>, 
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>, Marios Makassikis <mmakassikis@freebox.fr>, 
	linux-cifs@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Nov 29, 2026 at 11:46=E2=80=AFAM Zhenwen Liang <zhenwenliang@google=
.com> wrote:
>
> ksmbd_conn_try_dequeue_request() decrements conn->req_running with
> atomic_dec() and then calls waitqueue_active() without holding the wait
> queue lock. atomic_dec() does not return a value and is unordered, so the
> load in waitqueue_active() can be satisfied before the decrement is
> visible to other CPUs. The waiter, ksmbd_conn_wait_idle(), adds itself to
> req_running_q, sets its task state (a full barrier) and then checks
> req_running. The waker can therefore see an empty wait queue while the
> waiter still sees the old value of req_running, and the wakeup is lost.
>
> Only requests that are not on the request list, such as SMB2_CANCEL, are
> affected: for them the function returns right after the conditional
> wake_up(). Requests on the list are woken again by the wake_up_all() at
> the end of the function, which takes the wait queue lock.
>
> When the wakeup is lost, the logoff waiter blocks until another request
> on the same connection completes or the connection is aborted; if the
> client is itself waiting for the logoff reply and sends nothing else, it
> stays blocked.
>
> Add smp_mb__after_atomic() between atomic_dec() and waitqueue_active().
> The comment on waitqueue_active() in include/linux/wait.h requires a full
> barrier here, and the comment on wake_up_var() in kernel/sched/wait_bit.c
> names smp_mb__after_atomic() for a condition updated by atomic_dec(). It
> pairs with the barrier in set_current_state() in the waiter. On x86 it
> compiles to nothing, since atomic_dec() is already fully ordered there.
>
> A litmus test abstracted from a machine-checked witness execution showed
> the lost wakeup on arm64 in 145093 of 10^8 runs. The fix was checked
> with herd7 on a litmus test derived from the patched code (LKMM and
> AArch64 models: forbidden), and the outcome was not observed in 10^8
> runs of the patched litmus test on the same machine.
>
> The problem was found, and this patch prepared, with the help of a
> formal analysis tool we are developing that uses AI assistance; I have
> reviewed the analysis and the patch.
>
> Compile-tested on arm64 (clang) and x86-64 (gcc) with W=3D1; not
> runtime-tested beyond litmus7 runs of litmus tests on arm64 hardware.
>
> Fixes: 43fb7bce8866 ("ksmbd: fix broken transfers when exceeding max simu=
ltaneous operations")
> Cc: stable@vger.kernel.org
> Signed-off-by: Zhenwen Liang <zhenwenliang@google.com>
Applied it to #ksmbd-for-next.
Thanks!
