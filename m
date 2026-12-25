Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798180945;
	b=kx8DC5ThHOHl4goNyUvL4U873nx9DrF7OIhlCjg7j6N0Asii/Lvc72GbJsSabtO15Q/E
	 /3602ylKvo77X3peCUIOiztvVbctqrqHt2yb9qN3+CX53G2w0zoxDLiH2lKz1WgyjnViY
	 a9Rgc2ocBbn1uI0lKXXUjFlQM3TtGVbZ6exe2D1QrO8AHsvtyhhNu4AVeP6MgIy7+d7Hg
	 UDaSlzl9kBZKIgPnu3N0yWb6KQtfzdszb2mcFsvWcoHkEmi2lgERbCX7akgmYs4N00Jit
	 PJ2EVLtlOhgQlZ03e9fUMs+wgqHosF5vb1WOKc8t24PLpqvS4XWv6CgT55UCgEJPFSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798180945;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=be7GysIi44nh3vQmaWNKbBE22IS/sgoneo74TOZKICY=;
	b=j5CBDDqJ6xlIfDgnzz0QcvkaNPXFIJDP1gDPt16xAAFY8YqgNv0RTn2e8SmXdJRXIs9v
	 Tevhw9p03770wAvY+dh1KOUMqP6brZKta6jhil/zQEeRsKQo1YhHj2FdX3LvX/a/fb2Lz
	 WYclGzBvRtZ+yvyV3uUxSahnEXt7FEgJYjAG3iNvifJ14KwIp7cRI414QwfzLkei88MGJ
	 0FGQu8lvjxwquKcMVl0j7oEYk50tL1CYMcZwZX3NLXmNBz9+v8iapkF1f3rIo5qsulVfV
	 QuR4+HY3aQkAr/KYatbI9KoobAsDRnENJONUM7MIKYRQrkTJPCjZDbkXb4dmcoxtUnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UDgbHmAQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 799C8606A31A
	for <linux-cifs@vger.kernel.org>; Fri, 25 Dec 2026 06:42:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UDgbHmAQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 17AA81F000DE
	for <linux-cifs@vger.kernel.org>; Fri, 25 Dec 2026 06:42:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798180945;
	bh=be7GysIi44nh3vQmaWNKbBE22IS/sgoneo74TOZKICY=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=UDgbHmAQmSjxbPIv1x5AxFiKe3eriCASqQvk5jOSbJyPhxPaC9LSpXJDzA5iv60nO
	 ooLQN/69IPY7Yx5VSrSw8pn1pRcDCbUJdtryyZhjMYnNzKit9JEwllDZOnPFFuAAsV
	 REF16sPa4cV3eG4Zrq3leGWLYpWY9fSbDJmZrDG3j9VpmLZ/aOQuDHYtyoBc8WAJ6F
	 5i4h7ySAdN1xj6rvFc+ko6JfjrG8yy0cPiZd+PQUeT0J4kVyOrWrCfiGbHysYD7Bzy
	 FBO7VtbJM8+2I5nu2pT/u7h5a8lf/Gfy55X6l2jAoObr/Pirp05f+spUy3jFLH4x9R
	 lldhuFUEE+WXQ==
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c59da68672dso517585066b.3
        for <linux-cifs@vger.kernel.org>; Thu, 24 Dec 2026 22:42:25 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGw6qINodRJDXwKi5eFnsD7q8wPNHQ2HMXK0KzAz/Ob5i3WQU+zNaUqpFB9DVSn045PAkvWIh945Kwf@vger.kernel.org
X-Gm-Message-State: AB4q+uG3zbXLvJwFdzIpADPAbiUmFxPOjAddXSMm3g6TzlB/F6yLjDZc
	f7utF4M+T12M0eL4niT802wkQIVY7Mr1yrd/dKhS7kD5iZQPqsF15KYqQygyyXpdoc1+U4VCo4X
	mWhHkNMo12v2B3r8dqZGHMkt+FquTm3k=
X-Received: by 2002:a17:907:9309:b0:c55:930d:ff34 with SMTP id
 a640c23a62f3a-c59ea9363e6mr690860666b.44.1798180943762; Thu, 24 Dec 2026
 22:42:23 -0800 (PST)
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261224011903.712-1-choam2426@78researchlab.com>
 <CAKYAXd__wc15nDhF2Z9bYrTxe8HvioYkWQa0F1OUXYrB4Gu5KQ@mail.gmail.com> <20261225032055.1820744-1-icb@fastmail.org>
In-Reply-To: <20261225032055.1820744-1-icb@fastmail.org>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Fri, 25 Dec 2026 15:42:10 +0900
X-Gmail-Original-Message-ID: <CAKYAXd84n0uWZ2e0n0DTazX_MRvJxkPnXN+6yieOKYqBG-NCyQ@mail.gmail.com>
X-Gm-Features: Aa3M54o4OlYcB4ZE8WNAZB8ggGtgAFFRbUmigzUMQsoUY1GWlgBNYjposZotTl4
Message-ID: <CAKYAXd84n0uWZ2e0n0DTazX_MRvJxkPnXN+6yieOKYqBG-NCyQ@mail.gmail.com>
Subject: Re: [PATCH v2] ksmbd: apply the remaining byte-range lock checks per open
To: Ian Bridges <icb@fastmail.org>
Cc: Yonghun Shin <choam2426@78researchlab.com>, 
	Sergey Senozhatsky <senozhatsky@chromium.org>, Tom Talpey <tom@talpey.com>, 
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>, linux-cifs@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 25, 2026 at 12:21=E2=80=AFPM Ian Bridges <icb@fastmail.org> wro=
te:
>
> On Fri, 25 Dec 2026 10:26:06 +0900, Namjae Jeon wrote:
> > What about alternate data streams? check_lock_range() would pick up
> > locks on the default stream. This already happens on non-POSIX trees,
> > but this patch extends the problem to POSIX-enabled trees.
>
> I can confirm this. Client A holds an exclusive lock on bytes 0-99 of
> the default stream of "f". Client B copies bytes 0-99 of the named
> stream "f:s" to another file with FSCTL_SRV_COPYCHUNK. On a tree with
> the POSIX extensions, this works without the patch. With the patch, it
> fails with STATUS_FILE_LOCK_CONFLICT. Copying to a named stream fails
> too.
>
> I also have a question about truncate.
>
> The patch changes ftruncate() on Linux clients that mount without
> the "posix" option. I tested three cases on a cifs.ko mount. All three
> worked before the patch and now fail with -EACCES:
>
>  - Shrinking a file over a range that another client has locked.
>  - Growing a file across a range that another client has locked beyond
>    EOF.
>  - Shrinking a file over a range where the caller itself holds a shared
>    lock.
>
> MS-SMB2 does not ask for a lock check when the file size is set. ksmbd
> already did it for clients without the POSIX extensions. Is it intended
> that these cases now fail on Linux clients too?
I don't think we should extend the existing byte-range lock check to
the cases you described. [MS-FSA] sections 2.1.5.15.1 and 2.1.5.15.5
do not describe a byte-range lock check for FileAllocationInformation
or FileEndOfFileInformation.

Yonghun, could you leave ksmbd_vfs_truncate() unchanged in v3?
I think we should consider removing the existing byte-range lock check
in a separate patch.

Thanks!
>
> Thanks,
> Ian
