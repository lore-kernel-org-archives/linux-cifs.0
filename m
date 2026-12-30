Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798610437;
	b=vIWoWr+nAHRPi3FfHeHyRWfmMwcPC38WveIfCkSvHrDivi6vl9OJ+9G5UqfCTr/V1Q3i
	 DXVSLpSH8hFT9suTCR+V7eH+L2fMhD4A15HSr5uJ1wRJwgYiX+6hvcvI3td7VV0WHsspw
	 KqucJcwn9kdSJHurfArADxggYVp4kkqJ8u97Hse6sOEIApZ06iGaGVibjsmtdPGBoGa9a
	 bZAPJWtkLQYHwxGzqDFoaRNYg0ICEUfwsXz9gb+4ioynD6OYx/X46ReFstcawIP1T+LXa
	 4d0McQ3rKemcVif7esrwg263foUOK5FyhrtAo47rz13YGmuVv930bP9gDbmbjd0dFOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798610437;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=1Y+4TNXWY8dm0P5wRvR1irKGxuJ2BUNtngD1w3VBMAQ=;
	b=gJgsxcP1eXYDdU/KK7uY4q25l97eCjxRY4KekCmEZL//sdUsBgQhmBc9ZmB1X8Mb0M+e
	 xRnfhXLtSKC2rxqAZsvUxl/vcJqm0ZdRNGYvTYHhG2BxcxcQhpcfW9DTJAf239tI+TLQ6
	 buxWAYIIIcUfXIry1oNCxrZMtjt2SpCR6NrId+Ha46067m9r46xCksYCCDj+XslcEsBd5
	 tMIUDVieLUbr1UYGIMX9+904kHMDpQ3A4ZArYU6Ne/eQJEnz1IUFWs0r3wyBgh9sQ4NS/
	 J4lkeFwvC6mQ+fGeW2aCR9TINxdzjXeDcNA+Yk6Xo8f8Cdq2L3VTI5zu5NT7Y6Ev8oQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mHhoetUu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE775606A31F
	for <linux-cifs@vger.kernel.org>; Wed, 30 Dec 2026 06:00:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mHhoetUu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 85AA41F000E4
	for <linux-cifs@vger.kernel.org>; Wed, 30 Dec 2026 06:00:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798610437;
	bh=1Y+4TNXWY8dm0P5wRvR1irKGxuJ2BUNtngD1w3VBMAQ=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=mHhoetUuMDhDfJRSx0xbeo/B4KdkikpTJYyIt3SDxRQ6cn+aSVmG3NgzHBzsce2A5
	 DnIAP9hldeLSiilgyH7FmiWAeDCeYSDTFZCvH+oFhGwUUzz+2gx2eYHjyOT6FNmmug
	 W2OdDZ/ZZn/3QmPekgymlY1K+M2dbdfiukOOOjYRZV3EHm8q4oniu738z0dp8RPJlu
	 SbuxHPsAxRY8u05TZnw4hUee0+ty4fy57ADv8CCQMsJjRXjJqmQEcj/uWt91ukJ3My
	 yajBW4HZeYf0IyEkd082AHB8dLO40KN1RjKqX04xKQpzzQvihgx6/xq9YVbzs7t77j
	 kBQEvf32zT+CA==
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c5588e01920so1063538466b.0
        for <linux-cifs@vger.kernel.org>; Tue, 29 Dec 2026 22:00:37 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHXh7kKqGinIAIBkPbQ+cj3uOE1s1IQpWA7FB1tWVJRJ4ycW+nPlLEYbcI2sioDXcBynICJnXoiXfv+@vger.kernel.org
X-Gm-Message-State: AB4q+uFx+7ssBSZoRWN019OFsWxYtJ4NDDycGi1Sbew5MkDwrF7o8yOe
	YALt6c4smzACllIxh4iqz7s+i9UUp3HqP04mZTZQ70eB2A3LCqjZTXd92l6Yy9/uw0E2zAWBpVa
	rIVBiP03nIHp5RFRV3WgmVhvkt8WMXOc=
X-Received: by 2002:a17:907:b410:b0:c59:eed7:309a with SMTP id
 a640c23a62f3a-c59eed734b8mr1372643066b.30.1798610436179; Tue, 29 Dec 2026
 22:00:36 -0800 (PST)
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261228105907.465-1-choam2426@78researchlab.com>
In-Reply-To: <20261228105907.465-1-choam2426@78researchlab.com>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Wed, 30 Dec 2026 15:00:23 +0900
X-Gmail-Original-Message-ID: <CAKYAXd8mPS91+oMN2ZM08RgF6GXjULnAxFHB8gZ_sRqDKkfQmQ@mail.gmail.com>
X-Gm-Features: Aa3M54qqetITsg-7ky-s38KgnYTU3ebVpEkdEK_JqsT1dD9KlsT8Pr6OsZs2tH4
Message-ID: <CAKYAXd8mPS91+oMN2ZM08RgF6GXjULnAxFHB8gZ_sRqDKkfQmQ@mail.gmail.com>
Subject: Re: [PATCH v3] ksmbd: charge RDMA writes for the data they transfer
To: Yonghun Shin <choam2426@78researchlab.com>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>, Tom Talpey <tom@talpey.com>, 
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>, Ian Bridges <icb@fastmail.org>, 
	linux-cifs@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 28, 2026 at 7:59=E2=80=AFPM Yonghun Shin
<choam2426@78researchlab.com> wrote:
>
> An SMB2 WRITE sent over an SMB Direct RDMA channel can make the server
> allocate up to the SMB Direct read/write size (8 MiB by default) while
> being charged a single credit. A client can keep many such writes in
> flight and run the server out of memory.
>
> For an RDMA write the client sets Length to 0 and puts the size of the
> data that the server reads from its buffer in RemainingBytes.
> smb2_validate_credit_charge() computes the required credits from
> Length, so any CreditCharge is accepted. smb2_write_rdma() then
> allocates a buffer of RemainingBytes bytes before it waits for the
> RDMA read, so the memory pinned by a connection is not bounded by the
> credits it was granted.
>
> Refuse an RDMA write in smb2_write() when RemainingBytes is larger
> than its CreditCharge covers, next to the max_write_size check and
> before smb2_write_rdma() allocates the buffer. work->credit_charge
> holds the charge accepted by smb2_validate_credit_charge(), which is
> at least 1, until the handler returns. The refused write fails with
> STATUS_INVALID_PARAMETER like any other failed write: its MessageId is
> consumed, its response grants credits and is signed on a signed
> session, and the rest of a compound is still processed. Writes that
> carry their data inline are not affected.
>
> MS-SMB2 3.3.5.13 tells the server to validate CreditCharge based on
> Length, which is 0 for an RDMA write, so this check is stricter than
> the spec. The Linux SMB client sets CreditCharge from the size of the
> write and is not affected. A client that sends CreditCharge 1 for an
> RDMA write larger than 64 KiB now gets STATUS_INVALID_PARAMETER. I
> could not check what Windows clients send.
>
> Tested with KASAN on ksmbd-for-next at commit 5e79ab209b4b ("smb:
> smbdirect: size send queues for RDMA I/O without MRs"), in QEMU guests
> connected with soft-RoCE (rdma_rxe). Without this patch, 250 RDMA
> writes of 8 MiB with CreditCharge 1 on a single connection drove a
> 2 GiB server out of memory in 3 of 3 runs. With it, those writes fail
> with STATUS_INVALID_PARAMETER before the server starts any RDMA read
> (3 of 3), RDMA writes whose CreditCharge covers RemainingBytes succeed
> (up to 8 MiB with CreditCharge 128), and CIFS mounts with vers=3D3.1.1
> over TCP and RDMA work as before.
>
> The issue was found with an AI-assisted code review, and the analysis,
> fix and testing were done with an AI coding assistant.
>
> Fixes: e2f34481b24d ("cifsd: add server-side procedures for SMB3")
> Cc: stable@vger.kernel.org
> Suggested-by: Ian Bridges <icb@fastmail.org>
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Yonghun Shin <choam2426@78researchlab.com>
Please check Sashiko's review comments.

https://sashiko.dev/#/patchset/20261228105907.465-1-choam2426%4078researchl=
ab.com

Thanks!
