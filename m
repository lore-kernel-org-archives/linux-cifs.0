Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798554262;
	b=Aq7kpMpJTIip8Kz5kBK69tA4ghFtWn6kZAzG7bmv64Kbv5c+9uxmSJ6RlY/wXxVn5Ruo
	 K2ZRiAKPFG7nA96SPN9xJzSIEFutBeKMcGqI9yzMVzUwN7p307WWUJUy+zo0RfgGxGsen
	 QB/EyCn7qZ/egYZuxwqrouFBfvSH9hSMkS6QYdAXehP/V56fZ7iPgMOenZ4Kx8PbdWEJQ
	 sahzqSBlRNi5ZD84FKGOVcX00rU0mS2lv5Mzlob9TtQf86zPq3nEFaluxxpzUNpUR/y99
	 xhUju/UDh+H2hDcWVkS+B196dp4m5QmRLHjgDx4fjFLsd8CTucJnlBCJhr0wOZrqu7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798554262;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=sOE8xgv29DUctllJkpMMl6WsrCKA5+UiyEAgrfRvDkY=;
	b=VV0PRm8XKVjlNQAIVOyXxuAGyKy09OqucaOxn2yHmwd5REfJxSNx1AeY3HvBRsPeuGr3
	 D8BiJxo7isGZWwBCEr79W1qQjLUYin4GkDkUeN/oJorVJUC5sMgy9VmUUPUGIvqu/TP5G
	 6QDbw0vvqlOWUpHL5y/6Rej2TSgLC1O0t3JKCGF4T1wbrKUQn/y0lv5pmqfwwm0wp5tMX
	 7G0SnRfd6ZPLelxn+yon6+vAxZxGRrx4rD0TwH5L8Jd1W67U1unBziT5octvv3MB3pOpI
	 dhKOzaCmEcztzKbqdJMr9D4i4aKFpFBJORCx7g9sGNpYRSu77CM21joKzPK1LWzFyxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gHjc04EC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1723606A31F
	for <linux-cifs@vger.kernel.org>; Tue, 29 Dec 2026 14:24:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gHjc04EC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 873AC1F000DD
	for <linux-cifs@vger.kernel.org>; Tue, 29 Dec 2026 14:24:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798554261;
	bh=sOE8xgv29DUctllJkpMMl6WsrCKA5+UiyEAgrfRvDkY=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=gHjc04EC6Ki+AgKC3wZNJr+OY3kSqxdDzQ7V+C45I6X3QDctG6LSVUbWFfSwDfWax
	 NfptcBQvdLpz4MU5ElcFOZmOnyppyv7dpaT04NOM1AzQspeGW0rypNXMHI1z1mC/4i
	 IdYjLMkfky1it+siH/pJrugC0cTKR1gOVioEBlIYz1VguJSLswLXsmJkSV50iRC6iD
	 fFIvrmokMAcfWoe6Qm1Cy3kkA4g9UBSLtfv5mha4bx5tg6D2VEabDaSOpVQiahfF5I
	 c/jsaRpce7llzc225ezHw+7CI9pEYrqCBZWDoj6+AONzMxyHclWbqnDXTJ8CB8JGqF
	 V2Y6NnBTab7Og==
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c59a3761303so954928166b.3
        for <linux-cifs@vger.kernel.org>; Tue, 29 Dec 2026 06:24:21 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErF+m+j/Wgz+5dPOQbtczI0B8pe2tCL0hDBlh+hOVJt0xZVOjn8rcDWv6KlDGYDQnFHXl8nqTBR4Kgtt@vger.kernel.org
X-Gm-Message-State: AB4q+uECZmf6wkcMbq7UxXcwBYwatqs2hmoG8Umn/WcCvmeb6Xdq1pql
	gGd//7BJH8H6Mwoa2IPm3fgy/i6SVNp2K0LAX6PEN3zHJVOVm0vc8UX2eJLAxfeGTCJ2bJrpFp0
	XqW4kH1Im6vAG7gvAD9Mu5LVNc3u14tI=
X-Received: by 2002:a17:907:2d28:b0:c59:9304:eef7 with SMTP id
 a640c23a62f3a-c59ea804388mr1375156166b.19.1798554260155; Tue, 29 Dec 2026
 06:24:20 -0800 (PST)
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261226025026.2696864-1-icb@fastmail.org> <20261228105937.482-1-choam2426@78researchlab.com>
In-Reply-To: <20261228105937.482-1-choam2426@78researchlab.com>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Tue, 29 Dec 2026 23:24:06 +0900
X-Gmail-Original-Message-ID: <CAKYAXd9h0PBO09qtCW1EaRahsot1a-H6n5j9OPYVXsjkJoTqLw@mail.gmail.com>
X-Gm-Features: Aa3M54qayfR1fleRmou3fJ-BouZtRj6v6J2s-MFqBA6sqWY8C3gQquJlY5nDbfI
Message-ID: <CAKYAXd9h0PBO09qtCW1EaRahsot1a-H6n5j9OPYVXsjkJoTqLw@mail.gmail.com>
Subject: Re: [PATCH v2] ksmbd: bound the request buffers held per connection
To: Yonghun Shin <choam2426@78researchlab.com>
Cc: Ian Bridges <icb@fastmail.org>, Sergey Senozhatsky <senozhatsky@chromium.org>, 
	Tom Talpey <tom@talpey.com>, ChenXiaoSong <chenxiaosong@chenxiaosong.com>, 
	linux-cifs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 28, 2026 at 7:59=E2=80=AFPM Yonghun Shin
<choam2426@78researchlab.com> wrote:
>
> On Fri, Dec 25, 2026 at 08:50:26PM -0600, Ian Bridges wrote:
> > The test results below are from ksmbd-for-next at 77633aa6d1cd, with
> > and without this patch.
>
> Hi Ian,
>
> Thank you for testing v2 this carefully. None of the six behaviours
> is intended. I reran your cases on ksmbd-for-next be8a00e8dd1c (KVM
> guests, raw SMB2 client, 3 runs per case, with and without v2).
>
> > Is it intended that the limit for buffers that are already held changes
> > with the connection state?
>
> No. Reproduced: with 200 waiting CHANGE_NOTIFY requests, the second
> SESSION_SETUP of the new login got no response within 15 s, and
> ECHOs on either session got none within 10 s (3 of 3). Without v2
> all of them succeeded. The limit should not depend on the connection
> state.
>
> > Is it intended that the end of one session can now drop the WRITEs of
> > another one?
>
> No. Reproduced: two of four 4 MiB WRITEs were stored and the
> connection was closed (3 of 3). Without v2, a 4 MiB WRITE sent on
> that connection after the other session ended makes the server close
> the connection with the same "PDU length ... exceeded" message (3 of
> 3), because the PDU size check follows the connection state. v2
> widens that from WRITEs sent after the end to WRITEs not yet read.
>
> > How should the flush and the acknowledgment get through when the
> > requests at the limit are waiting for them?
>
> With v2 they cannot. Reproduced with 4 MiB WRITEs over SMB 2.1 (the
> maximum write size in my setup): the flush was done after about
> 35 s, the acknowledgment failed with STATUS_INVALID_OPLOCK_PROTOCOL
> and the first 8 KiB held the old data (3 of 3). I do not see how
> they can get through while the connection is not read.
>
> > Is the full ksmbd_conn_alive() check needed inside the condition?
>
> No. From reading the code, you are right; the condition must only
> use checks that cannot sleep. I did not get a warning on a related
> path (connections that only negotiated, older than 45 s) and did not
> try multichannel.
>
> > Does a finished request have to count while it waits to send its
> > response?
>
> Reproduced: two of nine WRITEs were stored and the connection was
> reset after about 5 s (3 of 3); without v2 all 15 requests
> succeeded. A finished request should not have to count, but with the
> reads stopped its buffer would then have to be freed before the
> send, not only uncharged.
>
> > Can this happen, or is there something that prevents it?
>
> I did not test SMB Direct. From the code I agree that it can happen:
> segments that are not read keep their receive buffers, and the send
> path can wait for credits with srv_mutex held.
>
> I had a v3 draft that counts waiting CHANGE_NOTIFY and LOCK requests
> against a separate limit. It passes the first case as tested, but
> the second, third and fifth still fail with it (3 of 3 each), and
> the fourth and sixth are unchanged. The third and the sixth come
> from the approach itself: a held request may wait for a later
> message on the same connection, and on SMB Direct the server can
> only keep sending while it keeps reading, because reading is what
> reposts its receive buffers. So I do not think that stopping the
> reads of a connection can be made to work, and I will not send v3 in
> that form.
>
> A direction that does not stop reading, which I have not written or
> tested yet:
>
> - Run the checks that the worker runs today (that the length in the
>   transport header matches the SMB2 message, the credit charge and
>   the sequence window) in the receive loop, before the request is
>   queued, and read only the SMB2 header before allocating the full
>   buffer. The requests in my tests for v2 that ran the server out
>   of memory all carried more data than their SMB2 messages describe
>   (the compressed ones after decompression). I do not know yet how
>   to handle compounds, whose later headers sit behind the earlier
>   bodies, and encrypted requests, which can only be checked after
>   decryption.
> - Keep a strict limit only for connections that have not
>   authenticated yet, where no request waits for a later message.
>
> With that, a connection could still hold 64 KiB per credit (512 MiB
> with the default smb2 max credits), and it adds no limit across
> connections.
>
> Namjae, Tom: would that direction be acceptable, or would you prefer
> another one?
Could you show how much memory in the OOM runs was held by queued
requests and how much by requests already running or waiting? Please
also check whether lower smb2 max credits and smb2 max
read/write/trans values reduce the problem, and measure pipelined I/O
if validation moves to the per-connection receive thread.
Thanks!
