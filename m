Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797581142;
	b=j7xJlNs/9QSZmxgf/s9krnS2Tbgsrn4gjyqR4Ll8UigMQz1CCoZo6/CQhbXNRzxJeugN
	 rXyQP5yNdVO+WeU5plNFpK5N4Y8l0imloMrjHf0arWsihqL6KIjtty1cYJQ/jnSjtvR5j
	 aoaFHlegnyK4m51mEYiDtp2odZREWQfKJcyFCTSNW+q4el6XsZdOJ/fXND+EaiXyZyqqP
	 6DckXIIh6numu9cYSVuwH+RdIlzqZxsua6Gz6cCoMbQcSiYrksB5bgNRt3+DrW1hBQSE2
	 I3z9PvVSntFOkZnGOue3Ir179vzkIcJh68Dgz3YXIHkxe0alhPHwdJGnN0boPB2YPww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797581142;
	h=Received:DKIM-Signature:Received:X-Gm-Message-State:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=gUYKpbF0WM+5t3mFir39Yn9ClNshyyAQjQkz45b/ruk=;
	b=diPIDrttett2GzuXiZgL2CXlK7IMKmu6UuooFERQcaXjjOoRG5sUXfi0b01YnVcdH5yz
	 YS6wXOhRxhwHLEAvJ1d8NN/dS1YClDNj70kNLFuwp36/zSS0oWuOQiey7t9l3E3uNxYKl
	 fAGlMbwTdp/21A/uWUzbrX997+D50HlQlkpFtPLkQTKR3JtRsfIndqFpalH0GHNAeqKHQ
	 KJ80dzBsdp1X1u1pyXKO+OuzBI+QOkmpRE/0P4EaWHcpj5mbarEa168DeqqmW3Zrqzhv4
	 cgN3nP47v+5tfuHiemuQSileLTD7fyTQtU7If5Wq6ep3dW65YL/RStd+FaVX4svg01w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JfeyCc1t;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43B97606A685
	for <linux-cifs@vger.kernel.org>; Fri, 18 Dec 2026 08:05:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JfeyCc1t
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D215E1F000DA
	for <linux-cifs@vger.kernel.org>; Fri, 18 Dec 2026 08:05:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797581141;
	bh=gUYKpbF0WM+5t3mFir39Yn9ClNshyyAQjQkz45b/ruk=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=JfeyCc1tfb1b4k4R/2+PrUDYLilTnP3Vi8rwvs2Tp5oMzW6QMq4DQO0L+rbjqxA+M
	 AxOxbz8PT/wVR6RfpXP4e4rTlSGhqag4zluQSpXX69jQV+bA9AmRAIp3P7fDSXmYNq
	 Z7+B84XmYWn2d70HVmQ7GSngMW1kU0j7JNzUhNwmWcVE1IrMtXraJAcpqUBXkclXtC
	 qJc+tP6bu4F8fbnQTOUQ+lf6B1quEoADfClGsKdnQ5tIfC6HirRteMI+VCfwr9Bzh5
	 B/d0mSheZ0FQ0D0WUxBhpf3AOzE/v6VyjMbymkkOBPyO/AqQvmCRHfrTVHQpcuPt3L
	 4wQVHShToQoFA==
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6b7ddb99db4so2064105a12.0
        for <linux-cifs@vger.kernel.org>; Fri, 18 Dec 2026 00:05:41 -0800 (PST)
X-Gm-Message-State: AB4q+uF1IvL7ASuNEk1h8oRmYMM5ILK/1CGWnt5n8Gl/9EB9DYOsnzui
	abd7xt6uQLZB4jr0b7bmyfVcng1gNJ4Xd8m8KbAsSv4ENRtmqc82lGfSLU/mbc3NTgUq2CFRkly
	QW2voN10RI3TI5eIiGJn9ZG3AFP0jA7w=
X-Received: by 2002:a05:6402:e88:b0:6ba:201b:ca31 with SMTP id
 4fb4d7f45d1cf-6ccacabdf10mr719963a12.6.1797581140459; Fri, 18 Dec 2026
 00:05:40 -0800 (PST)
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211-ksmbd-conn-state-rsp-v6-1-1d233072e8d1@aclaesson.com> <179758094824.530085.17765057395424667545@aclaesson.com>
In-Reply-To: <179758094824.530085.17765057395424667545@aclaesson.com>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Fri, 18 Dec 2026 17:05:27 +0900
X-Gmail-Original-Message-ID: <CAKYAXd_eLvvY_rr--k2LQ9hko39hvKjU050YoAe=XfpBdDWnrQ@mail.gmail.com>
X-Gm-Features: Aa3M54qwm1TKqzHcf7M62t2HYqDkQk1mPq6x5qY4lGtEIPgH94bnTFKrj_IPyc8
Message-ID: <CAKYAXd_eLvvY_rr--k2LQ9hko39hvKjU050YoAe=XfpBdDWnrQ@mail.gmail.com>
Subject: Re: [PATCH v6] ksmbd: build a response when the connection state
 stops a request
To: Andreas Claesson <andreas@aclaesson.com>
Cc: linux-cifs@vger.kernel.org, Tom Talpey <tom@talpey.com>, 
	linux-kernel@vger.kernel.org, Ian Bridges <icb@fastmail.org>, 
	Sergey Senozhatsky <senozhatsky@chromium.org>, ChenXiaoSong <chenxiaosong@chenxiaosong.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18, 2026 at 5:02=E2=80=AFPM Andreas Claesson <andreas@aclaesson=
.com> wrote:
>
> Hi Namjae,
>
> A gentle ping on this one.
>
> The Sashiko review of v6 is right: the no-response condition checks
> only sess->sign, so a session that requires signing but negotiated
> encryption gets an unsigned reply. I have a v7 that uses
> smb2_sess_needs_protection() there instead and passes the same tests.
> I can send it now, or wait if you are already looking at v6. Whatever
> suits you better.
You can send v7 patch to the list. I will check v7 patch if Sashiko
doesn't find any issues.
Thanks!
>
> Thanks,
> Andreas
