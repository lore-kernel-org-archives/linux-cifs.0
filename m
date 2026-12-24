Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798075459;
	b=Uyfi74GqskrIMxr6HDeg7S2N4yMsYnyvCzXtg/sig+7e8LUtNPzIhyXbH8Szp748sICg
	 fRX5ATqt4hll9SZsocAvhOP7nTTr7NSl+wKWTHy06rvvFgL5iFmN0SS2FSPTM1Yl0fIPE
	 H0gb46h+wGjyCIMaQihRzvQlmwrjlcNXqS6QPn1AD2tjYJpl6YU8CVoT1YxFkNY+fC2qw
	 Jn2bY1QQHCc8fhB+xRU+YwAqCMMF1MDT1kdNcjkyzGekOnX5qBU5ek1Nwx9kkPFzVuf0v
	 6x0SsjrxYG7Wf6x1VJmLTLL+tW386fNosNawdT+/w0K2DWAqyShO9wSZzsaXnDhUpGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798075459;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=6mP7KPR7Hxggkzs8X59BUTOxGHvZaS24Xu8MdcLWqCk=;
	b=fgQ7UG53TNpwoY/GeOIOeY19DFvRFfu84pF/9ghzw7sLbEwn/EsEz+puMUXHYtzFAZSZ
	 hYJV/0FBKiKJ7VvSrUka8wA/+kfjatKjY2Yt1/J+8fbLfWvNnPNu7+EeFtpjafVmYNis1
	 sNaKIDY8dPLGqbcFGCJ6XcWMJhTX/+Hg7sDUWno+pgeCUYWOHfigvjdF4FpIzgNxKweFv
	 LopDA2dubACfjI8ECumKTl1RWe7MpL9iL6OsiE/DrGnJVQzL5HvHJgJtKj1JC1lE0ntpM
	 J9Brhi69n+aBUrfXivjIyo41jmKtxfDaaAa40KysW0MsYKPQX6uGuQrz9z/9mapWv1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dy4B9oH3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F959606A31A
	for <linux-cifs@vger.kernel.org>; Thu, 24 Dec 2026 01:24:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dy4B9oH3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 896A01F000DC
	for <linux-cifs@vger.kernel.org>; Thu, 24 Dec 2026 01:24:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798075458;
	bh=6mP7KPR7Hxggkzs8X59BUTOxGHvZaS24Xu8MdcLWqCk=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=dy4B9oH3GLuq8E2DWYmKb9g3ckP1CE6ApHqzwdpvVF1jw9vLUW8XXOHG6WU0uqt1V
	 iofhBTTXePYIVPExHYBKYZL4657SBHvZTUU3P1MAB+VuY0uix1frBCsDxICAkf5ws2
	 0GStcic5Bp++MjpPiQAlhTUDFMPX6dLed1f7WSjECc972OHvpz4H9qkePfEDjtEXI0
	 X8FQlXjgNQ0UveEFWWHa3zWpIbbA+1/+q9bUfT85cCto7kabvPzrDHArL/mldC0Kbt
	 7i8bduw2l5UJxMIEciv0YlPimkh3MdbcK7Nu+c0kR6BK9R4RMwv4Xx+xywOE0m0sVl
	 OjEguKMvr6fYw==
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c5235be7be9so302039366b.2
        for <linux-cifs@vger.kernel.org>; Wed, 23 Dec 2026 17:24:18 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGTHA+0TqUqpJbv3FprWQuTqRNRTR3IOUwvP58gW2iKN0kEOYtyVF0XYcHA7gnIr0n++oUw455rgpIM@vger.kernel.org
X-Gm-Message-State: AB4q+uEjfdfDTAiylRwpQTnN3HtZ5U9z93gI9F67INcfGrxVTtV41hCs
	2pCdF5ddm/Mh3cUWG9fcz1RKhHUE8pYTmCZ+9gGtwjTwdNv9PU0noP3IHrE4s7z7M5PS6M/jbdz
	dtQLUH3Q2g6ddcBYftOig3HAeZpFvB7Q=
X-Received: by 2002:a17:907:9614:b0:c54:e209:58bd with SMTP id
 a640c23a62f3a-c59ea963c94mr542955866b.48.1798075457190; Wed, 23 Dec 2026
 17:24:17 -0800 (PST)
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261223161444.2826706-1-zong.carry@gmail.com>
In-Reply-To: <20261223161444.2826706-1-zong.carry@gmail.com>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Thu, 24 Dec 2026 10:24:04 +0900
X-Gmail-Original-Message-ID: <CAKYAXd8AR878RTAw9QAuzpU97XVKmmNkHTkP7w+oxC7hiTsZ2A@mail.gmail.com>
X-Gm-Features: Aa3M54raoQOPsocghDt5rDBTZ0tM-3lp2D3e6j0LblmUfDmbySoUPwT_0Z_rncY
Message-ID: <CAKYAXd8AR878RTAw9QAuzpU97XVKmmNkHTkP7w+oxC7hiTsZ2A@mail.gmail.com>
Subject: Re: [PATCH] ksmbd: allow overlapping shared locks in a single
 SMB2_LOCK request
To: Zong Cao <zong.carry@gmail.com>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>, Tom Talpey <tom@talpey.com>, 
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>, linux-cifs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> @@ -11449,7 +11449,9 @@ int smb2_lock(struct ksmbd_work *work)
>                         if (cmp_lock->start <= lock_start &&
>                             cmp_lock->end >= lock_end) {
>                                 if (cmp_lock->fl->c.flc_type != F_UNLCK &&
> -                                   flock->c.flc_type != F_UNLCK) {
> +                                   flock->c.flc_type != F_UNLCK &&
> +                                   (cmp_lock->fl->c.flc_type == F_WRLCK ||
> +                                    flock->c.flc_type == F_WRLCK)) {
The VFS merges overlapping POSIX read locks held by the same owner,
while ksmbd tracks each lock separately. With two identical shared
locks, the first UNLOCK removes one ksmbd entry and releases the
merged VFS lock, leaving the other ksmbd entry ineffective. This can
already happen across separate requests, and this patch also allows it
within one request. Could v2 patch account for the remaining shared
lock before releasing the VFS lock?

>                                         pr_err("conflict two locks in one request\n");
>                                         err = -EINVAL;
>                                         locks_free_lock(flock);
>
> base-commit: 14be9d75aaada119c6bf73595816040417a742dc
> --
> 2.49.0
>
