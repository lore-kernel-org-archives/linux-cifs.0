Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796042524;
	b=5cwHatOGtyWMf1Qdb4NrhopL/sb0me8Vysz9y9C76tghkUvlDOspFIE+RbFFnpFq06Pg
	 +4DTaoPtE9kM82EJD8/3tZ+Vwn4ZiiC4HgrIlx3ZWGfMuRb+SViBayQxjNBxBGomVnmXi
	 fufOVMBhHRtSrXF6qfLSiKM7ilo0WiZJKVGHZaE+dXJ1Fj0Uuyp3/JKJM5uJGFvbRJo65
	 te7sXj2GB6izpTDlZpdjChmIa2ckk1O4zQhRTQvN3rCGPFdBDhLgMGf1VZjQtjuEFEZPP
	 J1YsFXO5ksHixrPMv5WpPAzbINNetDPxGzzGKx+XtEvu+iDNcqaZ6upKg0HeJxwtDlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796042524;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=VQjDbjkFTFJYTEwJ5FSc+3/33l//d+lKxUYimgxP14s=;
	b=rlJwt1MjCgIE2TcRaTSeGNfu7dkGbzp7SSDj3wpfpKGIAevSOvTgkXUCh6fyTon5RiNW
	 ym3u6G+4orWNRlAr6gXeMxvXlKMqpaCa64ChS7499vPbuH27PecEBt+tTCuqGNQxkZloE
	 Q3pYAQE/FSIK50luNAlWrR4xVygCm/iaIoR6EPcq/zpj0rPc7Bbeam5lEDOXhRhpfJ7w2
	 17hdkYsDFVnuZWbgaIjrybmvcuclbUBOTiKzLTKns5++KLnt+7hxWa0JJjtpabc8JBEb4
	 AzCtlGFy9cGmnaYvWe9jXBG8D0HW//tVVMINkI59XyJoDQpT9SMqX/G6ZG5BMTUfRCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hzudu6Qg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22CE8606A31C
	for <linux-cifs@vger.kernel.org>; Mon, 30 Nov 2026 12:42:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hzudu6Qg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 50F211F0089B
	for <linux-cifs@vger.kernel.org>; Mon, 30 Nov 2026 12:42:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796042523;
	bh=VQjDbjkFTFJYTEwJ5FSc+3/33l//d+lKxUYimgxP14s=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=hzudu6Qg3M5ru0eYndzJ2CtpOejzQJyKgh8ThwX3TUDuaU9dcnDCTzV+qqgP/xO41
	 hmI9sRmu2VGKwMrys0/+iUJDlHbMnqfGA+G/d0mb1bAIEZNGRusxGaF7rkjo2ZLfUE
	 2yUT0Izg2/ds+dmuQzmP9t10w8RPc0b8bBT4infkjfC2UtRrQ2zL9GCgVOMQmLjBX9
	 0zcx8nqgW9BYCUJJtxXc0SDe1mDvs5QJmiM++boVUe9KHSp92dYOjy7zU/zPurViWh
	 O9c5GHZ/crToOnjiaephtcNW9xLWKnpO/nSK0oBTp85uOpDvuHNleZ97aa7rQaHSXT
	 D6xm7l5mAcbQw==
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c50e26763a4so767669566b.1
        for <linux-cifs@vger.kernel.org>; Mon, 30 Nov 2026 04:42:03 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErF5lfqDelXldjxM71HzePLAxEAfF9RDvqibJ+CSpxJwUzLYLNiEP48GrIkWFmhLSSQ8D/MNtrpN07gi@vger.kernel.org
X-Gm-Message-State: APuU4Z+2m8qz/BqazB05dYphv+l1mEyVOoikKNwGvz/dPNRoSi5j4Ez2
	gqLvnKDGVYemjgxPYB07bpLXFxOCowc2U+0G5jlDu6XZoOt5XClAVWBz3jXebYLmJ1NMFDkWdRq
	hdcyI8FGpeJwDWVVNDCIInyAJiFrgXh0=
X-Received: by 2002:a17:906:7f01:b0:c4d:2867:281c with SMTP id
 a640c23a62f3a-c513a89466dmr2087689066b.1.1796042521962; Mon, 30 Nov 2026
 04:42:01 -0800 (PST)
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261129235524.676744-1-koray.fra@gmail.com>
In-Reply-To: <20261129235524.676744-1-koray.fra@gmail.com>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Mon, 30 Nov 2026 21:41:50 +0900
X-Gmail-Original-Message-ID: <CAKYAXd-f_Ai2inR34P+5o4bRqC=URb+m5eY9ivLyoYCxAyxQHw@mail.gmail.com>
X-Gm-Features: Aa3M54oQBkUu5c92w3tfySvO4bjb-r2cD1xBmaEWlPNFNRVhrh0dL4Oylyq0308
Message-ID: <CAKYAXd-f_Ai2inR34P+5o4bRqC=URb+m5eY9ivLyoYCxAyxQHw@mail.gmail.com>
Subject: Re: [PATCH v2] ksmbd: zero out file_kattr fa in __ksmbd_vfs_set_compression()
To: koraynilay <koray.fra@gmail.com>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>, Tom Talpey <tom@talpey.com>, 
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>, linux-cifs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 8:55=E2=80=AFAM koraynilay <koray.fra@gmail.com> wr=
ote:
>
> Initialize struct file_kattr fa to 0 to avoid possible stack garbage
> leaking into the vfs fileattr functions and helpers.
>
> Set flags_valid hint for vfs_fileattr_get() for FUSE, matching the other
> functions in the file.
>
> Avoid passing stale data from the previous vfs_fileattr_get() to
> vfs_fileattr_set() by clearing fa before filling it again.
>
> Fixes: 7eeb7b6772f0 ("smb/server: implement FSCTL_SET_COMPRESSION ioctl h=
andler")
> Signed-off-by: koraynilay <koray.fra@gmail.com>
Applied it with Ian's tags to #ksmbd-for-next.
Thanks!
