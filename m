Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796306736;
	b=YZVdcjx2xTFCh8n9mDoVS2nhua+426mYeyHpxogI9LGxxOOBqDbVgaAvxVElJcGnBTas
	 tPwgHVagypit7GeXmodiWqm6aMjJheO0QE18WwOqZuNFbnzwIuy4ApkyShbDXHrbGxwCq
	 SNml5vcUQ7V19lx+exMJADOXUVbr3jIgcEppz4y61vMbKia2BQMsTo0Yiwmy9k27nQvXq
	 T3FyGJQBzc2xcMulyViJhJqKxNff9BFoG+mjPb1EOKHfnyn2RJ+B2MB51xTyCP4UQBCiV
	 O//M/jxD22qYapKpKfCweUli1jTvRZAI7hpUqX2UwcRgNZS5ph1O1QsCpyKZ+A04siA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796306736;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=rZhfqCpJ9u61ch1C0Pzv6U1aaqp/Pkv0kqPd8mgXUQc=;
	b=kLp1/JASA9kWAyj6Dp4+yqOZJpUK+2ejNJsTP98YPYezPIqDhgoqu7OeT7n+8MV7nYeQ
	 JANr9w6buBk//UqPcpcvFShXNM1iQeGUB8GVYMsUlRLb2tsPrQhoCNunVSfUBisusMlpj
	 C32r1PCKAGwnCrdmuh0pN+0MRJKp04+BmneJm5erVds/i20KY6ZAJjKyLUWubUWCZOYT6
	 0KYye0E7PMrc/9XIzTexU5bDfOiQ9ZB+RQi/BLU4VVqNb+5RQYI0kDVfh+jF77z0rUoRd
	 Tbg7HbRGx6F++GJR2rulpGzY4fCziTU61hmCVAY/+QTAkZphyF854FxyxPQRQaq7mzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AvytFWu0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4201A606A322
	for <linux-cifs@vger.kernel.org>; Thu,  3 Dec 2026 14:05:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AvytFWu0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BD1851F0089B
	for <linux-cifs@vger.kernel.org>; Thu,  3 Dec 2026 14:05:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796306735;
	bh=rZhfqCpJ9u61ch1C0Pzv6U1aaqp/Pkv0kqPd8mgXUQc=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=AvytFWu0+D9AQ68zIAx2Mf3Y8WNjSIZH3dFv6ocjNgyftkuBjbjUQV6rFM+i3V4YR
	 HecF1XyayDn1BHDf0Z6qFAAdIYsfCo0l8rstlM4e/nbniixQiDl/gdLc+kmAM+Yfkl
	 zgQWp5QnP0ZFNnfN0cf+QYN7lUQrllNEcV09hst8n7s3mil1uOLE6ROxkeAolJgzCM
	 /VLmT1Ydr2r8l35x1dKiwnhVNrg5vGwjosu3Mk+bIPogFbPRQQ+I8+MXyKcHZLCHbc
	 S/eX3S0a+OPwwJXpLmQEj3EZvKk19FokPRl3Bn+fBnb26j78vFBVqqq/uRFb/bJja1
	 dpCZxNLkWNOaw==
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c50e26763a4so1503471366b.1
        for <linux-cifs@vger.kernel.org>; Thu, 03 Dec 2026 06:05:35 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFik84shP904fL0sz4ZCn+SXUAPwm76fzyx83gEuVoJ5eB9fO1NMKd26jfg+GxTRyaz0HpQB5jpATBV@vger.kernel.org
X-Gm-Message-State: APuU4Z8x3g70ugi+5KqaYlcfyi1nSamJgk2b4VS/xJoPDwlkkcW8NgP8
	xlh0cMsfUawFGH33u7gBTf9jIGPVHptI51C0dS42ePNshHOzgx1ylugyzX9WHaKb7KFhsGOSZg5
	wr5jHoGaBPfJ8GfufhxftfTuW9GApPR8=
X-Received: by 2002:a17:907:72c3:b0:c52:4ab5:f6b6 with SMTP id
 a640c23a62f3a-c524ab6091cmr162629566b.44.1796306734395; Thu, 03 Dec 2026
 06:05:34 -0800 (PST)
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203-fix-k1-ksmbd-fp-conn-flock-v1-1-8b9a9957e6c1@tuta.io> <20261203000334.2592162-1-icb@fastmail.org>
In-Reply-To: <20261203000334.2592162-1-icb@fastmail.org>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Thu, 3 Dec 2026 23:05:21 +0900
X-Gmail-Original-Message-ID: <CAKYAXd9-m8bRu7zArORiYOkT4dwq-dfVxASsQeCr3QSevA3MGQ@mail.gmail.com>
X-Gm-Features: Aa3M54p8pIwfRpJB_Ys4b83_E3YNOIICUuGWMgUQMHS1JQ3mWp55_JGpOZWofd0
Message-ID: <CAKYAXd9-m8bRu7zArORiYOkT4dwq-dfVxASsQeCr3QSevA3MGQ@mail.gmail.com>
Subject: Re: [PATCH] ksmbd: update fp->conn under fp->f_lock in the durable
 unbind and rebind paths
To: Ian Bridges <icb@fastmail.org>
Cc: bobmcd@tuta.io, senozhatsky@chromium.org, tom@talpey.com, 
	chenxiaosong@chenxiaosong.com, linux-cifs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 9:03=E2=80=AFAM Ian Bridges <icb@fastmail.org> wrote=
:
>
> I tested this on ksmbd-for-next 030c481c019b on x86_64 with KASAN and
> multichannel enabled.
>
> To hit the race I used a test build with two delays. One holds
> session_fd_check() after ksmbd_vfs_set_durable_owner() and before it
> clears fp->conn. The other holds ksmbd_app_instance_id_matches() after
> it has read fp->conn. A client bound a second channel to its session
> and opened a durable handle with an AppInstanceId on it. That channel
> was then reset. A LOGOFF of the session started session_fd_check(),
> and a CREATE with the same AppInstanceId from another client entered
> the matcher during the first delay. During session_fd_check(), clearing
> the oplock reference left fp->conn as the last reference to the
> connection.
>
> Without the patch KASAN reported a use-after-free of the old connection
> in ksmbd_app_instance_id_matches() in 3 of 3 runs. With the patch there
> was no report in 3 of 3 runs. session_fd_check() waited for f_lock and
> dropped the connection only after the matcher was done.
>
> The 16-byte memcmp() in the matcher is inlined as two plain loads,
> which KASAN does not check. So the test build also checks those bytes
> with kasan_check_read().
>
> smbtorture gives the same results as on the base, and KASAN reported
> nothing during those runs.
>
> Reviewed-by: Ian Bridges <icb@fastmail.org>
> Tested-by: Ian Bridges <icb@fastmail.org>
Applied it to #ksmbd-for-next.
Thanks!
