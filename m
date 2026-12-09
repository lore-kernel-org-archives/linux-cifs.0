Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796797236;
	b=WVJYj1fUFlTHbywbSKpABENJPraI6l7fPYil2ykaZ5qhCBsobH9+0m6lj1LEqz3WV31A
	 4ipOxViJimf/+4jezSw2tSOPaldV9lqqS6lSzcWoUF3mC7elJcx9IKYn1SEexYaJeH4tX
	 zw5PN0K2iizzzho1RXquF9Xd8e8eHHahj2ybeOS4WSiVnhiB9xAQN/bk7IUKO24oqqNZq
	 jyPQGWrJ1EDzrtTEzASpdSL26XddOKM2cMFdjtTCCd9qMrlzZieWVh7iuR8mTsybTIXKv
	 r3S3jTtVwbcRtXoxuZVzhM+8FQaK8K49BV3BWhWevrIymO0uJK9cFyhYct9SNN00h4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796797236;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=xoNPY9O3iDKPYcnpW6TxjXyzPw2sSNHbojmTAYBlDgE=;
	b=4Cg/JVThxaRtp+l79wBMeVqvNh/uleNBLti4DlUZGXZwrLdjLHS6CfUEc1lhdQsq3PU+
	 NVXrjX8snbO+FF6wR2cE+kA879cybnSnIKCdB7B8KEgeXnNxdehqQk0M1L/6pvEKd2n6B
	 0fR08Litl6kLy/drAxQ0iLh8hmE2tguCJwNY51wszZlr5n0CKpph7Taw3ROfqgcYf+mna
	 qsPPkAU6cXUF0z9EZ9xeTJRWSRCX57M8lpXxznQYOqHFs/VZtKjfUm3GzCtXXP8q/lllW
	 MmvEVu8T1cAueGLXpYqsckmvH5KpJQkqXN14JiJ5pdFUudyqfVI4/ivy8FILptrUJng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Ww/DWnwI";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB060606A31D
	for <linux-cifs@vger.kernel.org>; Wed,  9 Dec 2026 06:20:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ww/DWnwI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B2AF81F00A10
	for <linux-cifs@vger.kernel.org>; Wed,  9 Dec 2026 06:20:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796797235;
	bh=xoNPY9O3iDKPYcnpW6TxjXyzPw2sSNHbojmTAYBlDgE=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=Ww/DWnwIIBMPCVvw3AP5ZjjcJb0lX5ljI2EFXQwV9uBw7JhVFYpxlJZ8kS5kLhEEQ
	 C+X2RpRm9Ukceis5rcWwF89XKaOXdzXHiEdvirg9sVIV6zzvglgDeMazZ0bxAbLAtK
	 BIe7fNEO7BL1ZMVyOgzI4eEM3enWfS9OKyXg8LX67D/vEcIL+SnKUOsErhiCDfRPCB
	 RfZiw5/NPj3RfcSpM8hqaTGVO5b9cQChbMSZuA/BttzWg+7Dk8kLPh52gwOilGsMc7
	 54LjFeBLsZxBmDxOLOngUm41xLQLpf/Lk7TP3TbRELE0B7L3nAits3UbHb5+m/Wlp9
	 rUgC7oDZ1GQcQ==
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6bab10842f8so1009538a12.0
        for <linux-cifs@vger.kernel.org>; Tue, 08 Dec 2026 22:20:35 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFF8+lsumHn7rUDzfd1LMjLkj68LuO3xGuVL/AVhVzBweN12b+Symb7PL5WLr+Qykddg0LTDtj64Oey@vger.kernel.org
X-Gm-Message-State: AB4q+uH1nq0Nz5NY/jjqaR2XtPz+MSM+6lznmNgI9FzmIboQ1Ox/jj1Y
	TA8jMXAiA/+crKG3D4TukY+kWzZEQbLVMB9QZcAd5Bt49d/pgN8tEMKvhLtCniQJRnfiGyc91Lx
	OwCNfqRYrCJc2g1vA6sBqJi5X26UZ21U=
X-Received: by 2002:a05:6402:c4db:10b0:6bd:6aa2:9f94 with SMTP id
 4fb4d7f45d1cf-6bd6aa2a54fmr2146141a12.16.1796797234425; Tue, 08 Dec 2026
 22:20:34 -0800 (PST)
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207170958.3058447-1-icb@fastmail.org> <20261207234003.5659-1-mike.michalo@gmail.com>
 <20261208152022.17338-1-icb@fastmail.org>
In-Reply-To: <20261208152022.17338-1-icb@fastmail.org>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Wed, 9 Dec 2026 15:20:22 +0900
X-Gmail-Original-Message-ID: <CAKYAXd9POMMmukzhMSTpSo8HbyKL4ChQdw9-dCju6w50QR8EEA@mail.gmail.com>
X-Gm-Features: Aa3M54o1rJHPvGkAUHx1a_OsIt1v8rWJ3z6K4pmjMB56xeOpFpCSkzVjDC_TvoM
Message-ID: <CAKYAXd9POMMmukzhMSTpSo8HbyKL4ChQdw9-dCju6w50QR8EEA@mail.gmail.com>
Subject: Re: [PATCH v4] ksmbd: delete only the stream whose handle has delete-on-close
To: Ian Bridges <icb@fastmail.org>
Cc: Michail Andreas Michalopoulos <mike.michalo@gmail.com>, Sergey Senozhatsky <senozhatsky@chromium.org>, 
	Tom Talpey <tom@talpey.com>, ChenXiaoSong <chenxiaosong@chenxiaosong.com>, 
	Gael Blivet <gael.blivet@gmail.com>, linux-cifs@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 12:20=E2=80=AFAM Ian Bridges <icb@fastmail.org> wrot=
e:
>
> On Tue, Dec 08, 2026 at 12:40:03AM +0100, Michail Andreas Michalopoulos w=
rote:
> > Tested-by: Michail Andreas Michalopoulos <mike.michalo@gmail.com>
>
> Thank you for testing it.
>
> > I can send a fix on top of v4 that does the rename under
> > m_stream_lock, or you can fold it into your series if you prefer.
> > Let me know which works better.
>
> I'll leave this decision to Namjae. The rename bug is older than this
> patch, so any fix should have its own Fixes tag. I will review it when
> it is on the list.
Agreed, Michail, Please send it as a separate patch to the list.
Thanks!
