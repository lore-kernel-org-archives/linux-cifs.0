Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797901554;
	b=ModT8DEQG5vtKD+TXYFv4iXzGXiQWD3PbQr/JCqSu8d86TVt1W+Qy+2Eh9k2lS4SQ9aC
	 9eHwq6ROKzO3MPcAbbGrxG+Whvvhaedn3rzb/XfdV072V8dhO/Z/OPK+hWXBsR9kaVaY9
	 1nVK/B1QDFa9783iHZ0+LsfRquIUcvM74zHZmzIsrRJZ030di4hC0ivv4B99i46HraI0Y
	 cMjnvvNwbByl9DrFllBdvLa/9PsPPJzHSu7D6tDSFKhtUrwdj/EjMtN/y7TsbPhWrglXS
	 F+rxA4OPKyXB5PtyqfrpKFmpr1UBzJC4olRsWS08L5ewqvtT8DANhkRhSGgd9GTsBqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797901554;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=T7kKVPa99H5+Co3UiDpy+iy0nO246bI1JglzHxVTYg4=;
	b=RtVHDNYN/3WO66YRoS3gXYdaM0Q7eFQXfTeNWK2j2oociy7a1tgYoaUk5jEoyVszgQVd
	 74DVQ0oe5LHJP5sxoihnQfftKm4ZNDbfHcCenmi4FdYKqB/JBvHQ4ngWRG03O5G5dDPSw
	 RTYyIFjxRQGG7Xq6VKJR6ON94hhBABEDpw8Nrf4X3XwV525nCv68FJKDG4ezmQOnEcA7z
	 H9Qy1scm1eVE5i4rQe3aRj+ghQhxzST5Q6EwmLbvf7gzYu3XFpY262vK21+JuGR1KfELR
	 2QVM2T6Xc5h7seL/VRcAGDtdeZypsR6aAwxs6JiHIRKV3ATW07mWqaKaOwLrV8pdUTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KRSHCBy7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6868C606A333
	for <linux-cifs@vger.kernel.org>; Tue, 22 Dec 2026 01:05:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KRSHCBy7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 055741F000DE
	for <linux-cifs@vger.kernel.org>; Tue, 22 Dec 2026 01:05:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797901554;
	bh=T7kKVPa99H5+Co3UiDpy+iy0nO246bI1JglzHxVTYg4=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=KRSHCBy7x3vXI1udSBds6ePQFYHxL0rkJ/gnQU49EJvzsOE4SgJVtw157Cr53E88E
	 0kDIfbwO8Q/3Ae2uv0LaD6HvQT3scqTgCFnYUeHzigFDls9o1maE4aomKBUnuAq3RD
	 o1WGD58DOw/d1dggcBFvMX+S+4/jWs65XzEcfyu30xrhMrZgWVupY5MEb/j+xA+oOr
	 EzcqeJme+gtypGiH8e3eLG69pPGeMMi37LA/jkGpI/E26tyEuaw1WaBqVoSUQWw3Rt
	 tHv1R9euNPm9/ostaW9mYYHutVZGdZIeYC+tJeSkila9amds6eD+ZQ1JG2cIn9Bzrr
	 ldn1iQ4/0ATnA==
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c566b9e2899so53729166b.0
        for <linux-cifs@vger.kernel.org>; Mon, 21 Dec 2026 17:05:53 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFNP0kCl0+bnrkyRxbvzhNkAeo8tV20LWaYn5GnNQUdAX/99XnXCnzGtptRuW474lXRxV9fqF7jPcux@vger.kernel.org
X-Gm-Message-State: AB4q+uERFY34GliDFRciKC3H21O+xJNZk8MtzIt1trImaZY756Zf86Rq
	aP6XrKc+YGzLHTOVCYps7K7xpgsDfWuusZE4t5IcH6zFhX6CTMWtdB3gfhYel1T1PweSmn7pgkA
	RYtvHoRDoF3brO3IdrEkSmb+T5MLMTFc=
X-Received: by 2002:a17:907:94cd:b0:c24:4128:c19f with SMTP id
 a640c23a62f3a-c59ea8041admr17003166b.11.1797901552671; Mon, 21 Dec 2026
 17:05:52 -0800 (PST)
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261221051409.1009-1-sid753855@gmail.com> <20261221051409.1009-2-sid753855@gmail.com>
In-Reply-To: <20261221051409.1009-2-sid753855@gmail.com>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Tue, 22 Dec 2026 10:05:39 +0900
X-Gmail-Original-Message-ID: <CAKYAXd_s0joytJ29k-REthBB_k7VE04BM+KbALmBmXMwiDEq-A@mail.gmail.com>
X-Gm-Features: Aa3M54rYVd1eRTAxKLscxe81x8eS4jOIuTSaRk9vqU9vQPd928GqpsRo7jvmc0I
Message-ID: <CAKYAXd_s0joytJ29k-REthBB_k7VE04BM+KbALmBmXMwiDEq-A@mail.gmail.com>
Subject: Re: [PATCH 1/1] ksmbd: restrict POSIX mode ACEs to actual POSIX open contexts
To: Hyeonwoo So <sid753855@gmail.com>
Cc: senozhatsky@chromium.org, tom@talpey.com, chenxiaosong@chenxiaosong.com, 
	linux-cifs@vger.kernel.org, security@kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 21, 2026 at 2:16=E2=80=AFPM Hyeonwoo So <sid753855@gmail.com> w=
rote:
>
> smb2_create_sd_buffer() unconditionally passes posix_open=3Dtrue to
> set_info_sec(), which allows any authenticated SMB2 client to set
> SUID/SGID/sticky bits on newly created files via the SD_BUFFER create
> context, even without negotiating POSIX extensions.
>
> When posix_open is true, set_info_sec() applies the full 07777 mask
> (including S_ISUID/S_ISGID/S_ISVTX) from NFS mode ACEs. This should
> only be allowed when POSIX extensions are genuinely active.
>
> Plumb the actual posix_ctxt from the POSIX extensions negotiation
> through smb2_create_file_acl() and smb2_create_sd_buffer() to
> set_info_sec(), so the 07777 mask is used only when the client has
> negotiated POSIX extensions.
>
> Cc: stable@vger.kernel.org
> Fixes: 818336c6e ("ksmbd: apply POSIX mode ACEs in security updates")
> Signed-off-by: Hyeonwoo So <sid753855@gmail.com>
This patch can not be applied. Please create the patch on the
ksmbd-for-next branch.
Thanks.
