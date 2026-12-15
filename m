Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797377660;
	b=OY6Pl6bK3ecuMRU32R3yxf32pb78BMHTsIsPup31hb86gkvaXsVb7lIX1eVufWiumMj+
	 heAXERNFPMQPu8O5QWvsPak1CwHZP5u7yg6Z45qzKQPnZ5sKaUr93LoayxAll162mnpy7
	 oSll+btNeke/xc9rjHgAQVc2fyq6I9ms597cqH7n9qT+SCXqwXha7QprBdeSs+t37K1MH
	 SSER2KPBE9CPhSnh0NUyYOesUzy6MxNIysU7mGLrfACDnY5AX62Tk7ZfSWDiGJz6P5tlJ
	 Dct48DeTQiEQRxhe3aRFOcAWY2b2LlXGnIL5IeunXWL6DXZSbg4+9/jQu10RUyuEJzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797377660;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=wYxJu4NJEoWORF/ZDsy1b6XG9n820NMidoqfmoW9Jf0=;
	b=cFibxrw9bp10hKDnd3vU5s8Tw1rPNvYkgMODxjO7cMT4uy22V2ZazHebhN5lZf7irgh+
	 HgjFXldoeGDP/uynd2V/HkJqN+v+g2DXVfxx5EPOvhZ8DSuVaNEhN3k0VIZz2FUJ/mP9R
	 tN8Dzu1ajy76pio+1K0pfch6ADke1ZjFQRVMbPyovVwOyA9+ltxV2SkkaLzLVQypT9Bdf
	 Nk4QvQ3F+8r0fZeFZA4dRRXikB7x15snxbjykaMTVWxWy7airkJvfeCx9ug7uYliFUFCQ
	 /6L1S//5TJrXPFSslgiJwP7aWvFpAh0A3TlyR24b9gcbjD6ZePVIyyeOut+zyTQLDow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MFbMjA10;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9667606A31D
	for <linux-cifs@vger.kernel.org>; Tue, 15 Dec 2026 23:34:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MFbMjA10
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4DBB31F01569
	for <linux-cifs@vger.kernel.org>; Tue, 15 Dec 2026 23:34:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797377660;
	bh=wYxJu4NJEoWORF/ZDsy1b6XG9n820NMidoqfmoW9Jf0=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=MFbMjA10vzaPGeRfJ8GPOb9ZkcW0X0Apv4L4PEojYc4NHV1YDagWfdJbE+JT6tjao
	 D4aaokgqLkh6S79VnZDxZR+WHzt4SJK7jk5akGhVJRZLqpzY2j96QrPSPjK75OaENz
	 oLuU/7g9FCt050uoYL1PiKp41Wussg0E6yDR0FoD3IzoNGRb7I3RG+PeIgIAtuJbYO
	 zpToVtYBO6jbJdAlv6GvFxO3cOJusrAMiqJs2vAhoKvm1dsGXnnQrAHGYWbk8M2Jxi
	 xBMIEyEPTduSrMPCceJ0m18TQj5xoVs0cK5CXCYPIx/7yxAm2Z0qQ2Ww/PL3ttUlQT
	 j4sMX+oEm4yGw==
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6c507d540a1so1844773a12.3
        for <linux-cifs@vger.kernel.org>; Tue, 15 Dec 2026 15:34:20 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErE9QX61awXGNH8zh9q16tLRbgPnvjph94axetiILcmNGKMfowGHrIrL/QiVipaMqDmArwrryvxQsfZc@vger.kernel.org
X-Gm-Message-State: AB4q+uEwVpGDMxvi4vFzpyU4oGhrkS4KkLtUKdaPnkK7+vGdtdeKK4lp
	xluftU3Ry23UQ9gJVappgBdZPV6s9T2bkQea1+NvdqE/0iLRlt/m1zWYH8qLFUZNynX+g7caXSF
	c+vuK4d5B5IeN8ohABbPO7PtljjoFCo4=
X-Received: by 2002:a05:6402:4444:b0:6c2:4f9a:6d6a with SMTP id
 4fb4d7f45d1cf-6c961ea13f2mr280409a12.22.1797377658947; Tue, 15 Dec 2026
 15:34:18 -0800 (PST)
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215203850.2196053-1-sashal@kernel.org>
In-Reply-To: <20261215203850.2196053-1-sashal@kernel.org>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Wed, 16 Dec 2026 08:34:06 +0900
X-Gmail-Original-Message-ID: <CAKYAXd9YcJ39LLkzGL_Mu67oQMJxywAB0J5QKPa-znypb9jDiA@mail.gmail.com>
X-Gm-Features: Aa3M54pACxBII1X_ctEdxXkvgKXSC7TaNtXFnJX6bVk_uYeYxJ_HORo2palJmfs
Message-ID: <CAKYAXd9YcJ39LLkzGL_Mu67oQMJxywAB0J5QKPa-znypb9jDiA@mail.gmail.com>
Subject: Re: [PATCH] ksmbd: fix use-after-free when reading /proc/fs/ksmbd/server
To: Sasha Levin <sashal@kernel.org>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>, Tom Talpey <tom@talpey.com>, 
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>, Bahubali B Gumaji <bahubali.bg@samsung.com>, 
	Sang-Soo Lee <constant.lee@samsung.com>, Hyunchul Lee <hyc.lee@gmail.com>, linux-cifs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 5:38=E2=80=AFAM Sasha Levin <sashal@kernel.org> wro=
te:
>
> Reading /proc/fs/ksmbd/server while ksmbd is reset or configured can
> print freed memory. proc_show_ksmbd_stats() prints the server string,
> netbios name and work group from server_conf.conf[] without a lock,
> while two paths free them. A reset frees all three: a write of "hard"
> to /sys/class/ksmbd-control/kill_server, a reset after the daemon stops
> answering heartbeats, or one after the transports fail to start. A
> startup request from the daemon frees the old string before it stores
> the new one, which matters when an earlier startup request failed after
> the strings were set. A reader that loaded a pointer just before the
> kfree() then reads freed memory in seq_printf().
>
> Reading the file needs root, the kill_server file is root only, and the
> startup request needs CAP_NET_ADMIN with the default
> CONFIG_SMB_SERVER_CHECK_CAP_NET_ADMIN, so this is hit by a monitoring
> tool that reads the file while ksmbd is restarted or reset. With KASAN:
>
>   BUG: KASAN: slab-use-after-free in string+0x4b2/0x5b0
>   Read of size 1 at addr ffff888006385940 by task reader/308
>   Call Trace:
>    string+0x4b2/0x5b0
>    vsnprintf+0x3aa/0x16f0
>    seq_printf+0x197/0x350
>    proc_show_ksmbd_stats+0xf6/0xb00 [ksmbd]
>    seq_read_iter+0x2e4/0x1280
>    vfs_read+0x6e9/0xb20
>    ksys_read+0x111/0x250
>   [...]
>   Allocated by task 310:
>    kstrdup+0x3f/0xb0
>    ksmbd_set_work_group+0x4e/0x80 [ksmbd]
>    handle_startup_event+0x94b/0x11d0 [ksmbd]
>   [...]
>   Freed by task 310:
>    kfree+0x1d8/0x5b0
>    kill_server_store.cold+0x6c/0x12e [ksmbd]
>    kernfs_fop_write_iter+0x374/0x590
>    vfs_write+0x4a2/0xf70
>    ksys_write+0x111/0x250
>
> Add a mutex for the three strings. Hold it while the proc file prints
> them, while server_conf_free() frees them, and while
> ___server_conf_set() swaps in the new string, which is now allocated
> before the old one is freed. A reset stops all connections before it
> frees the strings, so the request handlers that read the netbios name do
> not race with that path.
>
> Found while reading the code around a lockdep report from slockdep.
>
> Fixes: b38f99c1217a ("ksmbd: add procfs interface for runtime monitoring =
and statistics")
> Signed-off-by: Sasha Levin <sashal@kernel.org>
Applied it to #ksmbd-for-next.
Thanks!
