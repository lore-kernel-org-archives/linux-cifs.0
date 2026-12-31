Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798676326;
	b=0jVGX5jZAJjOXedtEUw3tUzEiDCjcJGsyen/AVXmvAPByJJ8Hsxma53XULG4TdRJ2zUi
	 LZlsse3a6YjrZbS0kS3lgVPTXbNUEU6bkpcaS57bRyW0fbR8MTarjs9IrgL0ZjBz4lO+x
	 5z4tq0TXgAseTLgCJ4bf3wLKboZKgN0qlL/JrT00adlO07k7ihBwgPo2HSWLIo6hm7gzP
	 uDdCsXNUE6MdABmP7Z0j5dNi0kfzN8zemdFQ7UxJq2VYqyxgxdQKETYh6Y60z/xZpSojB
	 loltz+6v47FhAmxRlSjIvrw6GW1xKUADk8OmfO8ZeGAud+zJix/5yL5zdkO/fh/ll5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798676326;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=tKYufAuAsNCDq2VIe+HsWCn/Q2zqYAnfZz7NIznZDls=;
	b=X9MYh7B59coT3oW5FyVzXminPtACeIvIadOwtRenscIYLxFutkQX/NtLrtih1J1Vr5I3
	 6ywbXesCPkYqldQsqbJ7s2YU6ySrnPcjL7ueW2B59cufoSFCZQCs3qy/bvi0oFPu1dlJS
	 DpQ1QRVZLDZjLxJqyhG6D0fC+QPHO1D70oa9CqOBs2beB8uAan4+Iuwwc7+3ozcr9CIUy
	 qRn5OFssBmYnWwdSRPhSVXoVQd07SkqZZcyvWW4QSnzQ1eLi1WzQGTPGJ1cqlt2BNq0I4
	 Wqtm9ejz4m7uVz4ogV8w4wUjUPjTyw3DBImFoeWUR1gcclhA7inOgF9U/DRD/qHzSsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=daMIsFU4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AE89606A684
	for <linux-cifs@vger.kernel.org>; Thu, 31 Dec 2026 00:18:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=daMIsFU4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B3EB71F000E4
	for <linux-cifs@vger.kernel.org>; Thu, 31 Dec 2026 00:18:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798676325;
	bh=tKYufAuAsNCDq2VIe+HsWCn/Q2zqYAnfZz7NIznZDls=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=daMIsFU49rDTus718AlxVOmhUecyRu1YEmvefMuMGE+Wj3WwBxBCp53yUZYfbf3CG
	 T1oBmfEQ1+x1pxtGcy6rL6CYL7XMTc6K9E847+i7GlCXriEozZcibysKdR+MnqSq1o
	 +RiX25LZZNdJ2D40h7dCkBeS6DlOguV0CksGmrceJiwuGTWeB//odbYYsB8bfO8B8J
	 zoxrZaLaD3zA/HdxUD/ixuPRTHsd9ftdk97Ay2jwIhjKDrjPoSb5fxsrdFUrjFbAPp
	 FLOjFGa1LW3CWeHVdkmHlR2zLMPLv2jDfBBAi/EugnIlLHskjl18y4qipCU2xAtgws
	 NLVliTbIBl8pA==
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c5a89895a1dso234033366b.2
        for <linux-cifs@vger.kernel.org>; Wed, 30 Dec 2026 16:18:45 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHOFvWQl9zJIjll6jnMtbusyZdk6oKgCJ1XQsiJFWgMHU13kSaGzxmCzM8J6dwSVf14nz8kHT/I1T7w@vger.kernel.org
X-Gm-Message-State: AB4q+uHWfoa1NkHGMQWIXiUcJRUY6BviwmMbtr92lmf8/GIjFRe4aZid
	eLGdhYPMTpnHGm7cfHCTrzPOz29iUFyv5DzXzqzOnPk+LDNw2YqFv7x/rogT530NrhMEdyrLmvb
	3b7NIbwrXvvpwaugTRThJUVsBY+0F0Ss=
X-Received: by 2002:a17:907:3f28:b0:c55:49ea:20e3 with SMTP id
 a640c23a62f3a-c59ea81621emr1608180466b.25.1798676324432; Wed, 30 Dec 2026
 16:18:44 -0800 (PST)
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261230170317.787647-1-icb@fastmail.org>
In-Reply-To: <20261230170317.787647-1-icb@fastmail.org>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Thu, 31 Dec 2026 09:18:31 +0900
X-Gmail-Original-Message-ID: <CAKYAXd_C=1yn4hxWT=ZVKzEcT-pyfYvbdzaxYtEo5B63w0_UdA@mail.gmail.com>
X-Gm-Features: Aa3M54r_ylK--qDvWNL5Tp1NlaazIk59J0i9dQlopFiHEFGB7_4ANmq8xCUikeU
Message-ID: <CAKYAXd_C=1yn4hxWT=ZVKzEcT-pyfYvbdzaxYtEo5B63w0_UdA@mail.gmail.com>
Subject: Re: [PATCH] ksmbd: fix the position after a read of a named stream
To: Ian Bridges <icb@fastmail.org>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>, Tom Talpey <tom@talpey.com>, 
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>, linux-cifs@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 31, 2026 at 2:03=E2=80=AFAM Ian Bridges <icb@fastmail.org> wrot=
e:
>
> ksmbd keeps the current position of a handle to a named stream in
> fp->stream.pos. A client can query it as CurrentByteOffset, with
> FilePositionInformation or FileAllInformation.
>
> ksmbd_vfs_stream_read() sets the position to the size of the stream,
> whatever part of it was read. After a read of the first 4 bytes of a stre=
am
> of 10 bytes, the client gets 10 as the position instead of 4.
>
> The position has to be the offset after the last byte that was read
> (MS-FSA 2.1.5.3). Set it to that, as ksmbd_vfs_read() already does for th=
e
> data of the file.
>
> Fixes: 4ea0bb8aaedf ("ksmbd: handle set/get info file for streamed file")
> Cc: stable@vger.kernel.org
> Signed-off-by: Ian Bridges <icb@fastmail.org>
Applied it to #ksmbd-for-next.
Thanks!
