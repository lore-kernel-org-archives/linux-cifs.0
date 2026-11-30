Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795997466;
	b=jynNDzBcLfE4xGS/3PWzdZOGLvcmylltFE/gRNcbOPLwGdogwR+xg/AM7h3SzJN+WCzx
	 YbBBtJD6ed9S6TpC+8MDXbypPMGeW7op4UBNOBOk/F5bxuh7aC/XrVYesF4RcO8huCOrB
	 p/Hg/wJ9XOwi0qoDLerrpI3FdKyHIjdAIF+O3IA2uRuri7AZ7+3H+0beGAz2IaO8vNytV
	 mnwlSnQlcRIHWX1ja2YP7bf/oTwQKuXq1C/dREgeXBNY0QCcQhcN/LO49jWlY3WuhLUja
	 DbZDebssHyqXZhGZcbKmICM5eUji98vPtzesHl1ELZa7DQbdSg8wD8v7qpJuP8jUQmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795997466;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Nz9pttsEeLHqvXREHhnzyjLRbT/47eRgMojJGDxDrfU=;
	b=pAOtI9SirML74A1OwtiXDJ8Fn7PXk0U+HqvsN+QnFP7VBtxneZSoQeLT3xuv4o4i8tJH
	 xMYv26bcbQMQ8xZlnpxn3EtL4srGOCfkfYN/ZFZyoTroWF3663Fkn6yTtGoav7CXO4C9Y
	 t+8lf5uaXrHJAJK/uoVm4cbhBZ3qkjfO02IQW6fySPj2XpbcBTqCUaKxcy1rUKSiw6VMR
	 2JuNQxmps7DbTjzPvVHFvU6z2iLJaPpx8p5dWwYLcPzEQhE9v9bTFm8gP5u6oOLQatI+2
	 A+IVzpV6w1OrO5ZzQIs0XOojebfrO9EotB0tGypQtzqxTBusHFDjsNSCAGR1tScn5pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dn+dOC+1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0399606A31C
	for <linux-cifs@vger.kernel.org>; Mon, 30 Nov 2026 00:11:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dn+dOC+1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5DEE11F00897
	for <linux-cifs@vger.kernel.org>; Mon, 30 Nov 2026 00:11:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795997466;
	bh=Nz9pttsEeLHqvXREHhnzyjLRbT/47eRgMojJGDxDrfU=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=Dn+dOC+1cvkWVD2Bg3PkNK4WvH2RNgnZ12AgjNTPdHpQvGdeF1lijhxRgeua+5L87
	 28zHKgPv35TphELjZ4/IuzrJySvT7y5g0Gf+eeltm/LKTqS4oZd2lZ6WTsZMS9bj1Z
	 GN3WAIUzD5V1cvfLaokkO29GquTPW62H7UpUNHvJXqXpSAq4HOtTGfP+7ly/z3HMAR
	 soETEUNH2Z6Rv2//fxZ3GcXrAgitH5dHUp+bXwNuTlsGoOLtMmUm4f0YHhlScQXqe1
	 cZZoSbWWIeaOxoQILycWtWd5Av22N3C3oNLbS7IIAxxDzKXHW+Hft2UapwG+4sVZ4v
	 1ZqdoDY6s3Sfw==
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c5126505cb3so1303342366b.0
        for <linux-cifs@vger.kernel.org>; Sun, 29 Nov 2026 16:11:06 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHhzfXpQrHNLHnrxlTGoDYU1jHx6aj9GuIisQyVaQ/P8MKhU4P1rRZPLIRO4fiR09KxZjci6nyRbv5Y@vger.kernel.org
X-Gm-Message-State: APuU4Z+8OCcR+pkLkWp1Vw3EgaHpIFMFnxa3Q8l79U7nMGFqIMMW0rXc
	GBo3TguyTwf/fORCU7CXlV8HQdWaZxHB1k0JSNHR++aM9Lg5bAUzG7fzPznRYnrORZlY3roO9qp
	u8dCptsOznrIz7392QVkRdyipnD/qEZo=
X-Received: by 2002:a17:906:7d42:b0:c4c:d6a3:f4bb with SMTP id
 a640c23a62f3a-c513a999e3dmr2040296066b.10.1795997465062; Sun, 29 Nov 2026
 16:11:05 -0800 (PST)
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261129143945.1922145-1-icb@fastmail.org>
In-Reply-To: <20261129143945.1922145-1-icb@fastmail.org>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Mon, 30 Nov 2026 09:10:52 +0900
X-Gmail-Original-Message-ID: <CAKYAXd-zxO_OCc+47Tc1ycBiXfddZjESNn6j-4mRHJ6Q8qejvw@mail.gmail.com>
X-Gm-Features: Aa3M54qv1OKw65pHhbEEg-jCMVYYORtJh5wnXxWglnPAa_qMKgGz2Sxlzuug9r0
Message-ID: <CAKYAXd-zxO_OCc+47Tc1ycBiXfddZjESNn6j-4mRHJ6Q8qejvw@mail.gmail.com>
Subject: Re: [PATCH] ksmbd: accept a DACL with ACL revision 3
To: Ian Bridges <icb@fastmail.org>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>, Tom Talpey <tom@talpey.com>, 
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>, linux-cifs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Nov 29, 2026 at 11:39=E2=80=AFPM Ian Bridges <icb@fastmail.org> wro=
te:
>
> The security descriptor decoder refuses an ACL whose AclRevision is not
> 2 or 4. Those are the only values that MS-DTYP 2.4.5 allows on the
> wire. smbcacls sends revision 3 when it builds a DACL from the command
> line, so a set with -S fails with STATUS_INVALID_PARAMETER.
>
> Older ksmbd versions preserved the client's DACL revision in the
> stored descriptor. A file can therefore have a stored DACL with
> revision 3. The decoder refuses that security descriptor too, and an
> open of the file then fails with STATUS_ACCESS_DENIED, for its owner as
> well.
>
> Accept revision 3 for a DACL, from a client and from the xattr. The
> ACE layouts do not depend on the revision, so no bounds check changes.
> The decoded DACL has revision 2, or revision 4 if it contains an object
> ACE, so ksmbd does not store or return revision 3. The encoder still
> refuses it.
>
> A SACL with revision 3 is still left out of the decoded security
> descriptor. smbcacls builds only a DACL that way.
>
> Signed-off-by: Ian Bridges <icb@fastmail.org>
Applied it to #ksmbd-for-next.
Thanks!
