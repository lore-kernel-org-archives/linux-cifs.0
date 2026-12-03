Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796335631;
	b=tQ/BPNY42chy6u756igFXhad4Yfh8jXz5cjsrb9dY7S9IeGrgV+KI1kG6tS8FHx+0//a
	 DAZ3nxNHckYMr9LzpVtsp7wqMeW+wZVWRsf0AW37R5+p8FnyRe7zdIG7PzKGyfInSIyXR
	 Fx6KyD41FX1uEO7aPGy29Izfa1r+h0yKRCx2clPwImb/h0rhZfc3LvTJIeLGc5+oZ1N4n
	 nc4VdZzuvmoRl4eyVHq5in8MKDv+3efNhQAuH8p7rnRg88xPzphJjLI7mOeix3+yzAWWX
	 7VObUbFtb+//abeVZ1qtCmUFZKWZdtw/7QJ71FuX1bBlNO9I/KSUmSwUWH9wpcQTiEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796335631;
	h=Received:DKIM-Signature:Received:X-Gm-Message-State:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=STuaUGh53oFQQ7gIhOV3sUZtzGF0GAdWAZAQlfU5Fg0=;
	b=TTAHAJlHYM7o48EEdzFSY7rEgnpeZYVC75wgvolm5YP91GvuLNgc1e8TMMW3YXjBCQzF
	 eAIRZfHbjI1oorSJBHnSDdRYGFMzp5zVkgcEkHCcBFMLPb5+HG3KF5BcaktXCEDVaXMMu
	 Ek3BODIwctinHHPrj9iYs+iz8JjgX1TOmCtV3HkIxu0wBX1ULZNpdNCULTIlTAd1Gq0fj
	 rmOVNl000BF2A7Hf4NUiKCFGc+RgT5SBEjBuY2Zqw4KZaiqpAIbHr+6l639aX4kR3QbwL
	 ml4QwzxdwLvAvcoOU9Nl4o1xI4m986F33JvJhvcyHr/kWRTXxzi+1Kiv4gSaE+kB5NA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IYPIRPmD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFD3C606A322
	for <linux-cifs@vger.kernel.org>; Thu,  3 Dec 2026 22:07:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IYPIRPmD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4E70C1F000CE
	for <linux-cifs@vger.kernel.org>; Thu,  3 Dec 2026 22:07:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796335631;
	bh=STuaUGh53oFQQ7gIhOV3sUZtzGF0GAdWAZAQlfU5Fg0=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=IYPIRPmDbHjoZaaYJ4kzUew0i3GtoERYGLR2Puz2cxvHHM7v54+/PCP8Ifu8Srwee
	 YXQh+M9aYsZt514L4E2pTXKfVdAavpesjaZerPfzQBN/UljlWOzuA/Wi9foDO0autg
	 7/rCKk2wtyjQdgADwLe7tpAJGJUy86fqPugRqGs4laWVHEXXFvIrTWImXIWAoGVuz8
	 HTrULpF2s0Q8Veh/EhiRB22hIbRZepS93ocezAh5kQxHu7ZSJXq18kFJbzZXUErH7Q
	 2G6gINXr7pkEu+JNLv7C9vCf4xu+BvDRmujdDTQs2lbb6b3F4mCEQmEr3BIFfQM4BY
	 /cycSiHEYpWxg==
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c4cb6834eaaso59241066b.2
        for <linux-cifs@vger.kernel.org>; Thu, 03 Dec 2026 14:07:11 -0800 (PST)
X-Gm-Message-State: APuU4Z9NQz6NY2tA8CS1rUz0XGXb7n9IkNwqT/NQujwwlhrQCDBK0y1g
	+pBq8q3VBKH1VLy/3icvv7l/OQ5BnAsbb+Kw0lmTrxhbH76M/7mVJZn81vBeKxmOOymBx+jh6eE
	RBmvbMCBNrVefmA5UYHiDMs69t03TB94=
X-Received: by 2002:a17:907:9449:b0:c51:b7f3:e534 with SMTP id
 a640c23a62f3a-c51b7f3e775mr2292323766b.37.1796335630018; Thu, 03 Dec 2026
 14:07:10 -0800 (PST)
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203215013.32005-1-mike.michalo@gmail.com>
In-Reply-To: <20261203215013.32005-1-mike.michalo@gmail.com>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Fri, 4 Dec 2026 07:06:58 +0900
X-Gmail-Original-Message-ID: <CAKYAXd9NBYcEv6bDUEKG8q6kKXASQU1xYAFF7GdFKHcUZ2iZzg@mail.gmail.com>
X-Gm-Features: Aa3M54p7Z-V48bgyXz5nVFxxqqNZR9u_-DhrL2DJTZ0OmPJBZbcYqYp8J8CPyS8
Message-ID: <CAKYAXd9NBYcEv6bDUEKG8q6kKXASQU1xYAFF7GdFKHcUZ2iZzg@mail.gmail.com>
Subject: Re: [PATCH] smb: compress: fix LZ77 match length on big-endian
To: Michail Andreas Michalopoulos <mike.michalo@gmail.com>
Cc: linux-cifs@vger.kernel.org, pc@manguebit.org, ematsumiya@suse.de
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 4, 2026 at 6:50=E2=80=AFAM Michail Andreas Michalopoulos
<mike.michalo@gmail.com> wrote:
>
> lz77_match_len() XORs two 64-bit words read with get_unaligned() and
> takes count_trailing_zeros(diff) >> 3 as the number of equal leading
> bytes. That is only right when the words are read little-endian. On a
> big-endian machine the lowest bits hold the last byte of the word, so
> the result counts equal bytes from the wrong end and can be longer or
> shorter than the real match.
>
> A longer result makes the compressor emit a match that is not in the
> data. A shorter one is worse. smb_lz77_compress() only checks that the
> first four bytes match, so when one of bytes 4-7 differs,
> lz77_match_len() can return 0, 1 or 2, and lz77_encode_match() computes
> len - 3, which wraps. A length of 0 leaves @srcp where it is, the next
> lookup finds that same position, and the rest of the input is encoded
> as one match at distance 0. A length of 1 or 2 is encoded in 9 or 10
> bytes while the input advances by 1 or 2 bytes. The main loop does not
> check @dstp against the end of the buffer, because
> smb_lz77_compressed_alloc_size() is meant to cover the worst case, so
> input that hits this often writes far past the buffer.
>
> ksmbd compresses READ responses, SMB2 header included, for any client
> that negotiates LZ77 and sets SMB2_READFLAG_REQUEST_COMPRESSED. On a
> big-endian server the header alone usually produces such a match, and
> the response does not decompress to the file data. Most of the header
> fields involved are copied from the request, so a user who can write a
> file can choose them so that the compressor reaches the file data and
> overflows a kernel heap buffer. The SMB client compresses WRITE data
> with the same code.
>
> Read the words little-endian. Little-endian builds are unchanged.
>
> Fixes: 94ae8c3fee94 ("smb: client: compress: LZ77 code improvements clean=
up")
> Cc: stable@vger.kernel.org
> Signed-off-by: Michail Andreas Michalopoulos <mike.michalo@gmail.com>
Looks good to me.
Reviewed-by: Namjae Jeon <linkinjeon@kernel.org>
Thanks.
