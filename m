Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797674105;
	b=FlK5nndqq+ORtq6OmM9AwisGysIBLDB44WQSjocSrBTO96brooAp8qzGHjEiRyP1KBfY
	 4+juapeu09XCmpFXKVnX8oinVnHLrKDAaLW++1NhWxIKIbg5smGn8AIn9rK7dqxmpS04/
	 guqcybv2J5aVucc+Utiat2mpasdlid8tHn26OeKKSlwPjlD9W3HLL2jCqO/PZPez1nX1X
	 pD4r0+OwdC/y1emnDbkTyRE1EKOhytdp1XWALR6YG135/jA8j1MklVOKFX9TC3sliIiDD
	 mKSxRVfixFC0mWE88m7UY9lsyDGKC7yCb88uPwqs5uYgTEjaMBDC3o2i9Jb1MQtHPyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797674105;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=C7Slu/710Fi245tF7kfofRYGH03aRAk04VVSCTZ0wIs=;
	b=HhFNKbctUlBf/SaB0//iI0MVtM/Fh8hWLnB+W8fRNu8T1eNytdW4o4VPcokavEdP93WV
	 +dl8r8FVYTdr56v8fqx+910jLI3NsuIdTmEUsjn3K1JYyBBlDqQS20JLJQ/1Xq9PcqTam
	 WZxb6oUbjADkwOCeE24nooxjPu6i86rp2j+WS740f2+V+Zy4l8Z4dJWheoeYlb7XgshDz
	 rsqJAVL+78X13mw/PUPjtriVR0eNXTHSg6uCsN+Acx0QK4H4HRLE6U+wfO7aaXBxZ/llR
	 2gefVQNY6smch3U6jQ+qODaaNbYsOIhTGbfMh5k6mJV8ZmryVtgfZPH/t0fwWSTqnKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lIVJuMZr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D771606A331
	for <linux-cifs@vger.kernel.org>; Sat, 19 Dec 2026 09:55:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lIVJuMZr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D881E1F000DA
	for <linux-cifs@vger.kernel.org>; Sat, 19 Dec 2026 09:55:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797674104;
	bh=C7Slu/710Fi245tF7kfofRYGH03aRAk04VVSCTZ0wIs=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=lIVJuMZrcZ0vlp0FwjaJNVKDVvF3e+WndjKaMUpHCHySGWbonvwyu1zEjOB4jYymc
	 nnjjhVZmpOJZr1dkiUI2VAirnaQoVePWxZLl33AdxMIKxSgE0TTbJGVsIFWqbEh+ky
	 ZLWwBAqvWlG/XezSwO7bYs1qcuXggGqcqFWiE+fFcOaBJcdyF69xXkpEL46XYo0mUo
	 54u+TM2e9n0F/93qGJaiX+FmC76vwqDPtVXF6Zg8iu5II01SwFtYovr4BSun9K8vcB
	 l+rxSt7vnHy7LrYLzaujHMxmlZUFL9lEliWDHWQTkJw/rrUah7QSSmXxaOK/6pKibz
	 adyHfjg9ciRVA==
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c567956a12fso498098266b.2
        for <linux-cifs@vger.kernel.org>; Sat, 19 Dec 2026 01:55:04 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHaPFe/YHRX9Hb2ByattGtHpOv1VisNaylokmScrIrBW+u6xypJBjNvV9C9VVkrqbZ/Qbdp++6IKfpG@vger.kernel.org
X-Gm-Message-State: AB4q+uG7tVeD5dpgA3wqkcohYWUpCazR27GHE8+qb07C/xXZr4rBhsV+
	ZAs8g6nO6o10vgJQlcAhum8TqxVXWx96zbJCOokOdyCNzEoWnIRxdqg5+2ijATekXF0cFHWK+g2
	hGzZm63h7kVN4laLevqed2OB87lgP/Gs=
X-Received: by 2002:a17:907:96a8:b0:c55:4d56:2283 with SMTP id
 a640c23a62f3a-c599c6eaea4mr56724666b.28.1797674103494; Sat, 19 Dec 2026
 01:55:03 -0800 (PST)
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218164724.3543767-1-sashal@kernel.org>
In-Reply-To: <20261218164724.3543767-1-sashal@kernel.org>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Sat, 19 Dec 2026 18:54:51 +0900
X-Gmail-Original-Message-ID: <CAKYAXd_aS1qoW2BKBMUQ6hExf4=8EaHs0GysP-mtF_DcQkSk8A@mail.gmail.com>
X-Gm-Features: Aa3M54prQ9tUoN3Wh6bVb0lO1-_vseDtAzhS4eXY2HxxD-P1z4Y8fWmArrgMHzc
Message-ID: <CAKYAXd_aS1qoW2BKBMUQ6hExf4=8EaHs0GysP-mtF_DcQkSk8A@mail.gmail.com>
Subject: Re: [PATCH 1/3] ksmbd: end connection and scavenger threads with module_put_and_kthread_exit()
To: Sasha Levin <sashal@kernel.org>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>, Tom Talpey <tom@talpey.com>, 
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>, Hyunchul Lee <hyc.lee@gmail.com>, 
	linux-cifs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 19, 2026 at 1:47=E2=80=AFAM Sasha Levin <sashal@kernel.org> wro=
te:
>
> The connection handler thread and the durable handle scavenger thread
> hold a reference on the ksmbd module while they run. Both drop it with
> module_put() and then return from the thread function. Once the
> reference is gone, an rmmod that runs at that moment can unload the
> module and free its memory while the thread still has to execute the
> rest of the function. This can happen when the last client disconnects,
> or when the scavenger stops, while the module is being removed.
>
> End both threads with module_put_and_kthread_exit(), which drops the
> reference and ends the thread from core kernel code.
>
> Found while reviewing a fix for a report from slockdep.
>
> Fixes: 0626e6641f6b ("cifsd: add server handler for central processing an=
d tranport layers")
> Fixes: d484d621d40f ("ksmbd: add durable scavenger timer")
> Signed-off-by: Sasha Levin <sashal@kernel.org>
Applied it to #ksmbd-for-next.
Thanks!
