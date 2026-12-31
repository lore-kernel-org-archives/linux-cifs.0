Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798676296;
	b=iNLAcbx5bZ76R7jVwHDxNAST/9Z8nGIpWEteAePE65S1gITj8Yj7tK6t7RfJjPZ6FwyL
	 1LERmzPDkgae2Dg8O/8Qf8/1AkzPwRnI9XPsulsY1Wv3myATzZu+dX89QhIJEkSHL84SA
	 JBT5jzVIcUDE+7IUoMUP9DXN4vTEvvqWEfn0cxwq0I+lF2la0+2DQ5oRYlY3aHUrGC247
	 BQvR3zCKfBe2/FJvOmaPmLppBGiJ2SxNGW2Om2/xVtOlqIuv3uQScKVGEIO/fCKSy05Cp
	 jmUa2x7BX2FhJ00vMnrcanQkkTkDWZmMeWT6Z7d4REU+EX7708SgAUJLrIbBRxNKt2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798676296;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ClQOhN1+WDaFdicnXSiZihf0/WLzkB8OOWDMLRxdUSk=;
	b=1fKAPuuyjpiAEsw8CHS1PE/i5wjyoisouRU7Y5L0iOOCfxz8R2J18OR1xjh8goFTPMeF
	 OMxGypJjkGWgeG0wMrrrTmHI+YqwkXCZwpv77mIupDXHETCQMcl6LiUDNlWjh3mzWMI91
	 23RtDI0sTY+MwHln/YKfPB+tMl+Aw4Hn8DxnZOuscYLC+opsAXZgbTb5soAifEBABy5fF
	 FOYtwSIAbvcAESrb7irDqBLQ0gIApiV2axdNbSkKoWtf/ch9DSuqqLd0PEugWpNXGxZHV
	 RS+IMtraRtJTtJQT/V5jvtuKAynKhe7k5brSg+r3u+ewvIYj4hRrM8MJE43VqKWNC2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DpELftfE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6B6B606A31F
	for <linux-cifs@vger.kernel.org>; Thu, 31 Dec 2026 00:18:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DpELftfE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 844D81F000DE
	for <linux-cifs@vger.kernel.org>; Thu, 31 Dec 2026 00:18:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798676295;
	bh=ClQOhN1+WDaFdicnXSiZihf0/WLzkB8OOWDMLRxdUSk=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=DpELftfERxAMUEm2iIVm1mN2EX1894vSztNgPUFxuu/gaEEQ3LWLjpOZoEst5lXsY
	 AVsHwqdFqc/OhUqwWQQObU9xSNIHPRZNtgj5zdWtXVwCuhIcIq7ee5hYw5iVpbNwJ1
	 icIWKU7gB0M86MVnVPit05byihlyUXnY9nm/n+F8YlmerTkxiXzJVaevk8MIgHoMKy
	 KBYfAE3GZm7PY6tIILCOmjprnAcmLsIaeyTk8BJXwACToHws6YVw/SPV3tqhoy4DlC
	 cbwIBCs8e1GGnpcMWJNb8QCMBcKegsXjtOrLeNXpAsKPJKfMoIv0ADk3QB+t4l56xJ
	 Y067gyEQmXTvQ==
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c559e9bf774so953020366b.2
        for <linux-cifs@vger.kernel.org>; Wed, 30 Dec 2026 16:18:15 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEzneyFQ0mFcW0hTuhnawounAlTZX68WCkRQZiCI5Z22zj1Y5koDgzTcYftAoKd+SLJkTlzDUT9cLiW@vger.kernel.org
X-Gm-Message-State: AB4q+uFqDGLwjhDlFrg+uJUkINHeAn6Uw4wXAoeA2II7PSkrPUaqtebr
	auKmStukUxRvmpcWfh+VM/+ycrw+MRdeiMHBQyU2sQ2xWunSG/OJPp27x4i4BLf1M6wc5nYf/rm
	X9IEpgSLSjgy9JZ50EZIUP2tRU5uW/os=
X-Received: by 2002:a05:6402:42d1:b0:6d1:9179:d51d with SMTP id
 4fb4d7f45d1cf-6d2ffda36e6mr13419593a12.35.1798676294208; Wed, 30 Dec 2026
 16:18:14 -0800 (PST)
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261230160306.733316-1-icb@fastmail.org>
In-Reply-To: <20261230160306.733316-1-icb@fastmail.org>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Thu, 31 Dec 2026 09:17:59 +0900
X-Gmail-Original-Message-ID: <CAKYAXd-9EhpDROeuuMDHnWYLQ=reOLkofPhYSHsjo7TRvsBTBQ@mail.gmail.com>
X-Gm-Features: Aa3M54q7xfsOzR-13jF0dcu6C4gcmHnOq_xSYNsfa2RMLSrA_dhVmNbzRnfSi0s
Message-ID: <CAKYAXd-9EhpDROeuuMDHnWYLQ=reOLkofPhYSHsjo7TRvsBTBQ@mail.gmail.com>
Subject: Re: [PATCH] ksmbd: do not use the length of an xattr that was not read
To: Ian Bridges <icb@fastmail.org>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>, Tom Talpey <tom@talpey.com>, 
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>, linux-cifs@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 31, 2026 at 1:03=E2=80=AFAM Ian Bridges <icb@fastmail.org> wrot=
e:
>
> ksmbd_vfs_getxattr() gets the length of an xattr, allocates a buffer, and
> reads the xattr with that length as the size of the buffer. If the xattr
> is empty, the size is 0. For some file systems, such as btrfs and XFS, th=
is
> asks for the length only. If the xattr has changed between the two calls,
> the function returns the new length together with a buffer of one byte th=
at
> was never written to.
>
> The callers trust the length and access memory past the end of the buffer=
:
>
>   BUG: KASAN: slab-out-of-bounds in ksmbd_vfs_write+0x6a1/0xb30
>   Write of size 14 at addr ffff888001a74e80 by task kworker/0:2/68
>   Call Trace:
>    __asan_memcpy+0x3c/0x60
>    ksmbd_vfs_write+0x6a1/0xb30
>    smb2_write+0xc94/0x1b50
>
> Return early if the xattr is empty, as nfsd_getxattr() does. There is
> nothing to read then, and the size of the second call is never 0.
>
> Fixes: f44158485826 ("cifsd: add file operations")
> Cc: stable@vger.kernel.org
> Signed-off-by: Ian Bridges <icb@fastmail.org>
Applied it to #ksmbd-for-next.
Thanks!
