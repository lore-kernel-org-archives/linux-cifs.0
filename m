Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797377616;
	b=gdh+EdU+6uTzAdI3WnpGENcFB6sXaprYioPpfD+c9xny9nDS7Kz1l1azZToSRsgfdMYP
	 OVjkW6/uVQGOMxsF+WIiOyHNnJIEoJCEgb9GJx0Zq4P/J+ZQYCA4Iyvoq8Gdc3UUER8ow
	 NFwx+T8PGOeGa+h8F9ghKA0OmYWdRDMxB/0u/zNORCi71ENzFPWNq7c8BExk+zKIKb8LU
	 wG3nWNFJG3xeuR6bvwIYdNktZeDlOKkU2rhgx+gvbLgO+0E+RqgnXh01mnKEr6GrfRDc2
	 cY6S5tmDqKLk6M3Ix+RTAUdaIoU5zsyz4wVhluMUNFnDKg6Iq8yxpVrV/K5qBoAnLnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797377616;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=W+DXVuXfqEg3otkzvdJyMjQ8Qth7uM4RtNpMHctA3F4=;
	b=NP/MvRFWJa40MtzejADal2z4guDExlgaNz4Cy5LlyxFRoM/PLs/6nu17QJ223JgX2rZJ
	 i6RllTHDTBISLxXDbn7/RjuYdjdwPiqSTd8COkEMwEhSDom4UXxUo7NnKAtMLKhXdQ0KH
	 w1WUHLm2B0q1Rj+x9jN86diRhHyLyv7F3beP/ok8nTVcwBw6rAD2Njjt0pOBRg2z1WkAQ
	 gmHLdgVhW8u+6OaNROKA07WO8+WB878BIMY91gYlpvfk1AuMNuXjrqhUOmhJ6TLLV9Jfy
	 gxaJnLBgWmcvnn6Glyksu4u6EZtYzoMYjkpPe2MuO+F1n5GoTHI0Q8g0SEjO0p4NnUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oGWKM3nR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 845CA606A31D
	for <linux-cifs@vger.kernel.org>; Tue, 15 Dec 2026 23:33:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oGWKM3nR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5F2841F01564
	for <linux-cifs@vger.kernel.org>; Tue, 15 Dec 2026 23:33:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797377616;
	bh=W+DXVuXfqEg3otkzvdJyMjQ8Qth7uM4RtNpMHctA3F4=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=oGWKM3nRT9XnW8MVJ2HMTjuxfxR8u9U0lE8DdkxJCYQpbzvIj8PWXRv53Md05jy0w
	 zTfvnaoyTP++VBqNyvy+K9bMqhQppj8kFC4+zkh6DGmWdhf+bpgVe2pQ0zN1BUGJc7
	 auoqJVLV8YHtr3LAyXGhIq3sU5fwRRdyeWkNQd8HYK+DIv2aOK7Q1hfWEKQ/fCM0Wv
	 vi1IP9F0EsMQI0tHq0JXvAzReowOda6Ep273S0UWYKXBgdzSZUOFnPJ61kELhB5P8c
	 LBRU8AcJ0aFcFJIvSTb74WiiAKHxT4CAN2tvZNGCmaL2HVu5re3c0E+IHw6+NbWo2J
	 ngdo0EandHmSQ==
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6c2a323e1f1so1588640a12.1
        for <linux-cifs@vger.kernel.org>; Tue, 15 Dec 2026 15:33:36 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHhz6MNBMIA8aoPg29RLP7gY2Xg6mQ5O3LqmeGlvZG1dQn8DXO2QgzVRpVJpdkdNx5QERuQcCSZ93KK@vger.kernel.org
X-Gm-Message-State: AB4q+uGtd7EXJqkMmUAx8QUzicZaw9viSsxlG2g8G80LBWmbiqEHJ6ul
	gbmt0A+SSaIaK/4osMK5T3TGZ+wdQiTjlSkOJu1HvN84LXqemr640k4kdXGmj5rxTTwPdXwmtS2
	AZhyY0sQJ8WUMjkk8ydduzpIhx72CioA=
X-Received: by 2002:a05:6402:52db:20b0:6ba:583e:8ca6 with SMTP id
 4fb4d7f45d1cf-6c961cb0777mr213281a12.30.1797377615086; Tue, 15 Dec 2026
 15:33:35 -0800 (PST)
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215195158.1757554-1-sashal@kernel.org>
In-Reply-To: <20261215195158.1757554-1-sashal@kernel.org>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Wed, 16 Dec 2026 08:33:20 +0900
X-Gmail-Original-Message-ID: <CAKYAXd9OT-4_kTP9SQw=jxesGqLy0zskgq+3pcVN7xmPt96CYg@mail.gmail.com>
X-Gm-Features: Aa3M54qiGxMW_4V__PmMgtXodUaGSqbIwfesQCri67LhS2XIntcfsUwCreQADMg
Message-ID: <CAKYAXd9OT-4_kTP9SQw=jxesGqLy0zskgq+3pcVN7xmPt96CYg@mail.gmail.com>
Subject: Re: [PATCH] ksmbd: create the files procfs entry after the global
 file table
To: Sasha Levin <sashal@kernel.org>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>, Tom Talpey <tom@talpey.com>, 
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>, Bahubali B Gumaji <bahubali.bg@samsung.com>, 
	Hyunchul Lee <hyc.lee@gmail.com>, Sang-Soo Lee <constant.lee@samsung.com>, linux-cifs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 4:52=E2=80=AFAM Sasha Levin <sashal@kernel.org> wro=
te:
>
> /proc/fs/ksmbd/files can be read while the global file table it walks
> is not set up or already freed, during module load and on its failure
> paths. proc_show_files() then takes an uninitialised global_ft.lock and
> walks a NULL global_ft.idr, which oopses, or a freed one, which is a
> use-after-free.
>
> ksmbd_init_global_file_table() creates the entry before it allocates
> global_ft.idr and initialises global_ft.lock. If that allocation fails,
> the entry stays readable with a NULL idr until ksmbd_server_init()
> reaches ksmbd_proc_cleanup(). If a later step of ksmbd_server_init()
> fails, the unwind frees global_ft.idr with
> ksmbd_free_global_file_table() and only then removes the proc tree, so
> a read in between uses the freed idr.
>
> Reading the file in a loop while ksmbd.ko is loaded and unloaded hits
> the first window within a few hundred loads:
>
>   BUG: rwlock bad magic on CPU#2, reader/271, ffffffffc007a240
>   Oops: general protection fault, probably for non-canonical address 0xdf=
fffc000000000a: 0000 [#1] SMP KASAN NOPTI
>   KASAN: null-ptr-deref in range [0x0000000000000050-0x0000000000000057]
>   RIP: 0010:idr_get_next_ul+0x8f/0x340
>   Call Trace:
>    <TASK>
>    idr_get_next+0x90/0x140
>    proc_show_files+0x447/0x910 [ksmbd]
>    seq_read_iter+0x2e4/0x1280
>    proc_reg_read_iter+0x1ba/0x330
>    vfs_read+0x6e9/0xb20
>    ksys_read+0x111/0x250
>    do_syscall_64+0x110/0x600
>    entry_SYSCALL_64_after_hwframe+0x77/0x7f
>    </TASK>
>
> With a later init step made to fail by fault injection, the same reader
> gets:
>
>   BUG: KASAN: slab-use-after-free in idr_get_next_ul+0x244/0x340
>   Read of size 4 at addr ffff888107a3a6d0 by task reader/1900
>   Call Trace:
>    idr_get_next_ul+0x244/0x340
>    idr_get_next+0x90/0x140
>    proc_show_files+0x447/0x910 [ksmbd]
>   [...]
>   Freed by task 1914:
>    kfree+0x1d8/0x5b0
>    ksmbd_free_global_file_table+0x145/0x1a0 [ksmbd]
>    ksmbd_server_init+0x17b/0xf50 [ksmbd]
>    do_init_module+0x2b6/0x800
>
> Create the entry at the end of ksmbd_server_init(), once every step
> has succeeded. No failure path then runs while it exists, and module
> exit already removes the proc tree before it frees the table.
>
> Found while reading the code around a lockdep report from slockdep.
>
> Fixes: b38f99c1217a ("ksmbd: add procfs interface for runtime monitoring =
and statistics")
> Signed-off-by: Sasha Levin <sashal@kernel.org>
Applied it to #ksmbd-for-next.
Thanks!
