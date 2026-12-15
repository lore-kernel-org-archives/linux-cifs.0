Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797377593;
	b=Ut4+LoTjvEwNfIYBX5de40a/LmCTS7LF61R/B9OY/yWk9fu2U/dPU5DiaAbYRFtXKy/E
	 txoTSFbSAhAok8x3ddhJfANT4T9NSPtIOd0DiJ5V0T6CEAVo8ApKg1OR4LPTQFf0dlHMg
	 xYH+Aujug89sy4MpSnyu9IdBnDstea40ApMgqRUAF4QDXIuNgCVlbrQm5SzjXFGzedRb9
	 4jxXzQ+IquWzGOM3IqPH7QhxLrNYbt1aJN2D7p/90w192ALm1JkCNoZOa0hKWZ1CKDjHk
	 Oiel4WPCsFy5vDbzUL7L1p7L4YFTsHMJQVUpfWrPUyn6WBT3u4p0HKUVIH0mrnxlOHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797377593;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=PnnE/BCiojAV4YzmDSetka3LYAGmepN4NnbK4QjHE/0=;
	b=Ef/xZGpUmEY4N6D3Ge8SMDE1IR3bm3/OUP84UAe+Us2BdURMyYlm4iRtq0z8zI7FA6vN
	 vFS5u83ZGwUANTz7PGQTjvFUqU0yZ0E5v3kL/3TlJWuZZ1rb+bFLakMBYLBs1oCCflNJ5
	 ORqb++C25twLkvGZRutU/YqUWAKfVMSMikwDLKbIPTB7S+zwZZoaaN/0uMHj2E37GLFwa
	 qhYqRZ1ZpzX0MIcZZfaCvVxszgQd8ggvVYUzps7SvGBb9A5VDDA0oMkA+kcvGdCFIDDbi
	 NyyAX1BENQI2PsywrB7R1qKquxHEF6pr+Q8WqrnqXGHeAWvFY4JeJMbqcQi7mWlaT4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P4ApQZ0L;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB85A606A31D
	for <linux-cifs@vger.kernel.org>; Tue, 15 Dec 2026 23:33:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P4ApQZ0L
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A17231F00936
	for <linux-cifs@vger.kernel.org>; Tue, 15 Dec 2026 23:33:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797377592;
	bh=PnnE/BCiojAV4YzmDSetka3LYAGmepN4NnbK4QjHE/0=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=P4ApQZ0LpzjwXjzfzFGGTrjaBfe+Yp39W/IcyTc1YGBNeHj/gXhTBLOveOp6D42zt
	 nUHot8ecl5EnKFzkB5xiGqX8eidKPeAVXw7Yur4w3NyQrSUGD/3fsO0hBB+T7/254Y
	 ZNEoCkRAr9lcFQpz6Pzcz3E4SLKrkZ5wWLDfROjGZfATACNGJfnaMduaZuahEOZd3W
	 E+GQFaosJQJjQLaf3XptiWRmvjrC2B3MweZNv7jK0FLnIobT2G1aaXtuMkRMqHKRKf
	 mf1GHS0T5XdmnXmDTFAW09EhcnT61DH+JtahyUr1XH3Fmz1+gjIwwofqBCmsIxLRMq
	 hnJoVHWemsyzA==
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6b8c60e0d39so1781830a12.2
        for <linux-cifs@vger.kernel.org>; Tue, 15 Dec 2026 15:33:12 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFtErf4QR/gawIfCGcdHr5inckTh1yoa6/9s/Ykl4jQCLpjqro+wfDGR/W+n52VKaVxrWVW5bub1Bki@vger.kernel.org
X-Gm-Message-State: AB4q+uHFuDQy7iOgiseR89ejlgCOEX3Kuty9vix9GnEeXHR4vmQUDBdh
	NWee2PHcBHZx4pgLQrD4iWBhPxuJjWBlyLN4Of4/8ajKMCNjcJiYDTAMDsa+mTlAJvMxKBDfiut
	oAtSzdnFnYJqy1GXe/mp8qwymzoc0vLo=
X-Received: by 2002:a05:6402:1801:b0:6c4:faf0:111f with SMTP id
 4fb4d7f45d1cf-6c962659399mr246435a12.42.1797377591358; Tue, 15 Dec 2026
 15:33:11 -0800 (PST)
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215184623.1475736-2-sashal@kernel.org>
In-Reply-To: <20261215184623.1475736-2-sashal@kernel.org>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Wed, 16 Dec 2026 08:32:59 +0900
X-Gmail-Original-Message-ID: <CAKYAXd_OWOfQHDgxM-gzbAXzxFbTCgmbPDjMjuiW8FLY--dv1g@mail.gmail.com>
X-Gm-Features: Aa3M54pJ-F7ehhRvFaUH0J9lYInIhP4vneXlni92A6gc-0P-cLwZYdLe7TZ3yv0
Message-ID: <CAKYAXd_OWOfQHDgxM-gzbAXzxFbTCgmbPDjMjuiW8FLY--dv1g@mail.gmail.com>
Subject: Re: [PATCH] ksmbd: don't take conn->session_lock in show_proc_sessions()
To: Sasha Levin <sashal@kernel.org>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>, Tom Talpey <tom@talpey.com>, 
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>, linux-cifs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 3:46=E2=80=AFAM Sasha Levin <sashal@kernel.org> wro=
te:
>
> show_proc_sessions() takes chan->conn->session_lock for read while it
> holds session->chann_lock. destroy_previous_session() and
> ksmbd_conn_sessions_cleanup() take conn->session_lock and then a
> session's chann_lock. Lockdep reports this as a possible circular
> locking dependency once it has seen both orders, for example a read of
> /proc/fs/ksmbd/sessions/sessions followed by smbtorture's
> smb2.session.reconnect1:
>
>   WARNING: possible circular locking dependency detected
>   7.4.0-rc7-00014-g741be8d29b7e #1 Not tainted
>   ------------------------------------------------------
>   kworker/0:2/42 is trying to acquire lock:
>   ffff888109cb7100 (&sess->chann_lock){++++}-{4:4}, at: destroy_previous_=
session+0x1d6/0x4e0
>
>   but task is already holding lock:
>   ffff88810ca64168 (&conn->session_lock){++++}-{4:4}, at: destroy_previou=
s_session+0x40/0x4e0
>
>   which lock already depends on the new lock.
>
>   the existing dependency chain (in reverse order) is:
>
>   -> #1 (&conn->session_lock){++++}-{4:4}:
>          lock_acquire+0x18d/0x300
>          down_read+0x91/0x520
>          show_proc_sessions+0x2dd/0x4e0
>          seq_read_iter+0x2e4/0x1280
>          proc_reg_read_iter+0x1ba/0x330
>          vfs_read+0x6e9/0xb20
>          ksys_read+0x111/0x250
>          do_syscall_64+0x110/0x600
>          entry_SYSCALL_64_after_hwframe+0x77/0x7f
>
>   -> #0 (&sess->chann_lock){++++}-{4:4}:
>          check_prev_add+0xdb/0xea0
>          __lock_acquire+0xd89/0x1ce0
>          lock_acquire+0x18d/0x300
>          down_write+0x77/0x1c0
>          destroy_previous_session+0x1d6/0x4e0
>          smb2_sess_setup+0xde1/0x6510
>          handle_ksmbd_work+0x898/0x1d50
>          process_one_work+0x907/0x1650
>          worker_thread+0x4b5/0xd10
>          kthread+0x32f/0x420
>          ret_from_fork+0x520/0x770
>          ret_from_fork_asm+0x1a/0x30
>
>   other info that might help us debug this:
>
>    Possible unsafe locking scenario:
>
>          CPU0                    CPU1
>          ----                    ----
>     lock(&conn->session_lock);
>                                  lock(&sess->chann_lock);
>                                  lock(&conn->session_lock);
>     lock(&sess->chann_lock);
>
>    *** DEADLOCK ***
>
> It cannot deadlock. Every nesting of the two locks runs under
> sessions_table_lock, held for read in show_proc_sessions() and for write
> everywhere else, so the two orders never run at the same time. Lockdep
> does not know about such an outer lock.
>
> The session_lock acquisition is also not needed. conn->session_lock
> protects conn->sessions, which show_proc_sessions() does not read.
> chan->conn is pinned by the channel's connection reference, and
> channels are removed only with chann_lock held for write. The session
> is pinned by the table reference while sessions_table_lock is held.
> The address fields are set when the connection is created, before it
> can join a session, and sess->user is set once and freed only when the
> session is destroyed. ksmbd_session_get_channels() reads the channel
> list under the same two locks, and show_proc_session() prints the same
> connection fields under chann_lock alone.
>
> The only thing the lock excluded was the sess->state write in
> smb2_session_logoff(). destroy_previous_session() also writes it under
> conn->session_lock, but with sessions_table_lock held for write. The
> other writers do not take conn->session_lock, and show_proc_session()
> already reads the state without it, so read it with READ_ONCE() in
> session_state_string() instead.
>
> Drop the conn->session_lock acquisition. After this no path takes
> conn->session_lock while holding chann_lock.
>
> Found with slockdep.
>
> Fixes: 0080608706b3 ("ksmbd: fix missing chann_lock while iterating sessi=
on channel list")
> Signed-off-by: Sasha Levin <sashal@kernel.org>
Applied it to #ksmbd-for-next.
Thanks!
