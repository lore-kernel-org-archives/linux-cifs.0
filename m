Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797726025;
	b=ybXfgx4NvHQvRLyUHA5pzs+RTwT7ynJfZAos3vKHkredMrKWh32hCcXQTY2M/qG+RnO4
	 tmRTxcwfiShwAtTG4E29Rtebz+6eZ0RWzSpvdCk9A9L62afhQpd6uu0p1utP+3LGFqoUP
	 Dq9zUbVemOYr1iZVzuOqS2CraCDjLIO6lYzZYVAHldaT7ip5V6P/Qaocbsivcntgx0B7j
	 Ahk9Ckip3BgbFa/zbedtqcoxvT3ays5s+E+EO74H51SfvPNtHZhBr1z3TZR+lQluTWGv9
	 Zusqy0KTxIgaHNzjy8au8sSud4zcvF48Kzcl6weg33RlL3KgUYOcfVjfQnv4aH74aIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797726025;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=bx7Sb7YfmgfekICwrIJSsGz7yx5i+Ike7W34YbgQ2G8=;
	b=WBSWD9oWVoQt8Z4gtkfSsAj5Yv6gxXX9SVbM6W9VTpDoVmWMJ5clIoV7bAe1LKsBz/Jj
	 RQp6H6jpX+xUuQsgpy8jgEs4ykedH547HalupcQwaOiBdQptqozNhw2bGXKRBHAlxb+n4
	 ygTDaen2G87Wj0Fd6I4/hbCLhbzupc7lNcdsW200t3Nav7uIWbBURZpMXMjMoFju/50NC
	 OpC3OnRLgvm0VADtX14bTco2RiiydbCX+hB1I4in2P2eK+fA5HQ3CsLyeSVq3X74ntLw/
	 M/VQkU7IEjwGgjOEb2Pori16RRP8QLG5bbuVyebz2tiygIaDwVbISyBI8biuhrfs7mA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GnQ32+2F;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB6FB606A32F
	for <linux-cifs@vger.kernel.org>; Sun, 20 Dec 2026 00:20:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GnQ32+2F
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A1D6C1F000DA
	for <linux-cifs@vger.kernel.org>; Sun, 20 Dec 2026 00:20:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797726025;
	bh=bx7Sb7YfmgfekICwrIJSsGz7yx5i+Ike7W34YbgQ2G8=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=GnQ32+2FNkh5RkhyTRbW9as1Vo12uAqdmMk3NN0RNHWSPJEKoPxp5BE/3ZlVKdVAk
	 kRctbXlZZvzrmjhezEvNFD0H42MQoTzcE55KIaYeWYhmYGsSQVF8yEfWTKwdIY8Grq
	 ZYPZaXlcPk9MqHyZ4xLxYhX40B074GEAQuUq2wqA6GOjduLfWc5ruAIkbuRidL0vgl
	 gRaLjGhVjM5Nv9WMX+tTLt5Su5ejsWqsuler4UBrkRr6f3T9cZbF8vMkeFgMMz/mJy
	 R/cI/12L5tsek8Jway1p09ugytQ3ECPLNbexatrNWzk+qZtOLJJ3mezbHQp07N8UFx
	 6Y8FaFWlPBy0w==
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c55e785b41fso455571766b.2
        for <linux-cifs@vger.kernel.org>; Sat, 19 Dec 2026 16:20:25 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFKhx7LyErIk10k3Q0iGwE1Gz4RACwsGiQPQ7bGIEgfMoTyml1ExTlBU8XYlSgzZEbMy7lWUh5PxA4q@vger.kernel.org
X-Gm-Message-State: AB4q+uFYGZK3UfDa2WNlUa7mnCtr3b/LuxG8+HVkmkHpjC3jR339H8Wj
	g74is7VEuPT9xzci5ReE+TxzxJl0FOVmvL0xmDKu9z7qPAK+nR8MxsEcctNLwh+YPR+KGuJy4e0
	wpyG8K0U1Jf7yGOk/7IxjVvl6JMif/HI=
X-Received: by 2002:a17:907:3d56:b0:c3f:d8f2:f08e with SMTP id
 a640c23a62f3a-c599c6e204dmr129672866b.44.1797726024358; Sat, 19 Dec 2026
 16:20:24 -0800 (PST)
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261219235044.3709461-1-sashal@kernel.org>
In-Reply-To: <20261219235044.3709461-1-sashal@kernel.org>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Sun, 20 Dec 2026 09:20:10 +0900
X-Gmail-Original-Message-ID: <CAKYAXd8LCgVVrPMP-=xEqG1+TmDzALOU=NAfxxv--jSBh3JKbA@mail.gmail.com>
X-Gm-Features: Aa3M54pOylpYu_Sjblorn9txkujlEh9PHiwmHkkhH8mdGpQw4Anfwh2G9cAUOtE
Message-ID: <CAKYAXd8LCgVVrPMP-=xEqG1+TmDzALOU=NAfxxv--jSBh3JKbA@mail.gmail.com>
Subject: Re: [PATCH] ksmbd: use WRITE_ONCE() for the remaining sess->state stores
To: Sasha Levin <sashal@kernel.org>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>, Tom Talpey <tom@talpey.com>, 
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>, linux-cifs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 20, 2026 at 8:50=E2=80=AFAM Sasha Levin <sashal@kernel.org> wro=
te:
>
> smb2_session_logoff(), the error path of smb2_sess_setup() and
> destroy_previous_session() store SMB2_SESSION_EXPIRED to sess->state with
> plain stores. The procfs files read it with READ_ONCE():
> show_proc_session() reads it without a lock, and show_proc_sessions()
> holds none of the locks taken at the logoff and session setup stores. The
> other writers of a published session already use WRITE_ONCE(), cmpxchg()
> or smp_store_release(). KCSAN with KCSAN_ASSUME_PLAIN_WRITES_ATOMIC and
> KCSAN_REPORT_VALUE_CHANGE_ONLY off reports show_proc_sessions() racing
> smb2_session_logoff() and smb2_sess_setup():
>
>   read (marked) to 0xff364fa6ca1e683c of 4 bytes by task 520 on cpu 5:
>    show_proc_sessions+0x201/0x2d0 [ksmbd]
>    seq_read_iter+0x187/0x410
>
>   write to 0xff364fa6ca1e683c of 4 bytes by task 93 on cpu 0:
>    smb2_session_logoff+0x44e/0x530 [ksmbd]
>    handle_ksmbd_work+0x66a/0xc20 [ksmbd]
>
> Use WRITE_ONCE() for the three stores.
>
> Found while reviewing a fix for a report from slockdep.
>
> Signed-off-by: Sasha Levin <sashal@kernel.org>
Applied it to #ksmbd-for-next.
Thanks!
