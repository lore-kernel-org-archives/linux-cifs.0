Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796135705;
	b=UWSUNDddkIth/Elq2gA4OGI+OTLOHG8ybmK7kco0HIdTw92zqc1hBJ33kPTVsZnkiUfL
	 e4iV2SS6m9VEeiXIJD75KPP7d2XAy/UYeZSdq50c9u2hivT/PxIKNNdGxlibqXLbugjS/
	 BSy5q/+55MrgjLTvqKb0QkHJ70U7UN4eAcLrJvS6N3bDinEGcrpInSMmszE/Uf97f55dJ
	 IpQu16LhmejzP31D++9MXqRx+ynhnNrCnmwxrTM2t1ic91XLnjXOCRy5PlnhXYpXeShVC
	 KI6sy6d6x3BcWVQ+4Cqh+sg0C9OHnjfrUGjwPNrzIlbQwjWClyq6yUYQBOiG+tBSG4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796135705;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=9fy1LKTLSSDpKkpTnChAeAhgPVD0aNxv4QZSiIxBmkc=;
	b=DU0eyZCpWsi9gTg/f2XXLpixmws4A7X8F+wX9l5ky/rnJvkmsrBxlox2pRFtgCERcSRC
	 pdFvgd7X3LwG3gngluNTypgw7LgDofBBHbeAmX5L6wEexIQ/wawp6P/b7bqwG4MCc8MUc
	 MJmXw67LOSATKCPwrYLVzq9eC5VmkfBCs7nir/RpGQ6uCk+8lgQwkEUgQMZAe+lHqkvmd
	 E7gLglYbHcK9eISyVUObpn8eXba/G65n/0QBewpqVBJLrW10oZMk03HIWbVj0JCvqsrx1
	 z2QawsVxOrMOiG1pA+e9mPdgQnaYvAwxslzg36GUZMBGrKTUusvPFMht4yKUjhYG42g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hYDzVTov;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0451C606A329
	for <linux-cifs@vger.kernel.org>; Tue,  1 Dec 2026 14:35:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hYDzVTov
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A294C1F0089B
	for <linux-cifs@vger.kernel.org>; Tue,  1 Dec 2026 14:35:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796135704;
	bh=9fy1LKTLSSDpKkpTnChAeAhgPVD0aNxv4QZSiIxBmkc=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=hYDzVTov9fJWVKc1Cz9Nxzk0+ABItk7vOjmmuBw7jj5alCJOlqE6AIVTnMwmhIMOQ
	 UDhY+diPHvdnKEj0vlEg8SaSiG0c6fefyZFYJktBtflKNsoW3mtSukx8+5aZeyQYFc
	 qHUNQltSutc/F/L5rYz7Bcrpbr3M/GHDjr/+eJYB+L9YjgQM20CxxPrhlQfMPEgejd
	 qdZPnWlmrSSQZsCwIk/kcDfCG7WbEIgro+DgpwfvVLBWM7RBXI9i+c+sbLO6hdDEGm
	 bNmB6rRobK6s7Z/Irsl0hRs0Xs6bpu4QzItOa9upeflYb0Ta0DZiBz+rsQ215DVm8U
	 dfTv5+2VKp70g==
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c4322d310e7so1032819366b.0
        for <linux-cifs@vger.kernel.org>; Tue, 01 Dec 2026 06:35:04 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErG702ogv/iB3IIaunFzMS/ijXk69O6mwrAjS50HKx1l5ED7W1SvGYmjq4JOdUhB58kMiUsEcPb3p3hn@vger.kernel.org
X-Gm-Message-State: APuU4Z809hVUpqaOUmLlQsraeUFgy5/Aj/qIEc1wsLgqc66YKtdSKfdV
	Ta8TN+MUtDcf6tr5CrRvY9aEdqXj4ksrYWPMBNnp1+AqvsTKDUINer1stuVJf6l0CDsej+TOW3p
	L2uLgab+nC6ff2m5PMZby8IhlWiknYx4=
X-Received: by 2002:a17:906:a099:b0:c2e:350b:7220 with SMTP id
 a640c23a62f3a-c513a99a637mr2380726166b.9.1796135703242; Tue, 01 Dec 2026
 06:35:03 -0800 (PST)
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201041029.2181504-1-icb@fastmail.org>
In-Reply-To: <20261201041029.2181504-1-icb@fastmail.org>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Tue, 1 Dec 2026 23:34:50 +0900
X-Gmail-Original-Message-ID: <CAKYAXd-Hw_kA9mQ4iYcwvqxEXofS02gkwkDVeOtBHJSV8Vh+_w@mail.gmail.com>
X-Gm-Features: Aa3M54reRB9lh78BTjLIJXWyqoGqkyVzuK7bZsDW36VO5ilYkKyw07dFgQeJGPQ
Message-ID: <CAKYAXd-Hw_kA9mQ4iYcwvqxEXofS02gkwkDVeOtBHJSV8Vh+_w@mail.gmail.com>
Subject: Re: [PATCH] ksmbd: delete only the stream whose handle has delete-on-close
To: Ian Bridges <icb@fastmail.org>
Cc: senozhatsky@chromium.org, tom@talpey.com, chenxiaosong@chenxiaosong.com, 
	gael.blivet@gmail.com, linux-cifs@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 1:10=E2=80=AFPM Ian Bridges <icb@fastmail.org> wrote=
:
>
> A delete-on-close open of a named stream sets a flag on the inode
> instead of on the handle. The next stream handle of the file to close
> takes the flag and deletes its own stream. So when another stream
> handle of the file closes first, that other stream is deleted, and the
> stream that was opened with delete-on-close is kept.
>
> The stream is removed with the credentials of the closing handle. A
> user who cannot write the file can open one stream with delete-on-close
> and make another user's handle delete a different stream on close.
>
> Record delete-on-close on the stream handle, as
> FileDispositionInformation on a stream handle already does. Deleting a
> stream never removes the file, so delete-on-close of a stream no longer
> makes a new delete-on-close open close the disconnected durable handles
> of the file.
>
> Fixes: f44158485826 ("cifsd: add file operations")
> Cc: stable@vger.kernel.org
> Signed-off-by: Ian Bridges <icb@fastmail.org>
With this patch, closing a handle opened with FILE_DELETE_ON_CLOSE
removes the stream xattr even if another handle to the same stream is
still open. The stream should be deleted only when the last handle to
that stream is closed.
Thanks.
